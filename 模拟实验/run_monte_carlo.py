"""Run the prespecified independent-sample DRM-MELE point-estimation experiment."""
import argparse
from collections import Counter
import csv
from datetime import datetime, timezone
import json
from pathlib import Path
import platform
from time import perf_counter

import matplotlib
from matplotlib.backends.backend_agg import FigureCanvasAgg
from matplotlib.figure import Figure
import numpy as np
import scipy

from drm_mele import (
    DRMNumericalError, dgp_spec, draw_samples, drm_estimates, emp_estimates,
    fit_drm, metrics, theoretical_shares,
)

TARGETS = ("S0(0.4)", "S0(0.9)", "S1(0.4)", "S1(0.9)", "PR0", "PR1")
METHODS = ("EMP", "DRM-MELE")
SCENARIOS = ((1, 100), (1, 300), (2, 100), (2, 300))
SEED = 20261205


def validate(values):
    if not (np.all(np.isfinite(values))
            and 0 < values[0] < values[1] < 1
            and 0 < values[2] < values[3] < 1
            and np.all(values[4:] > 0)):
        raise DRMNumericalError("Nonfinite or out-of-range point estimate")


def estimate_pair(dgp, basis, rng, size):
    x0, x1 = draw_samples(dgp, rng, size, size)
    estimates = np.full((2, len(TARGETS)), np.nan)
    reasons = ["", ""]
    for i, method in enumerate((emp_estimates, drm_estimates)):
        try:
            with np.errstate(over="raise", divide="raise", invalid="raise"):
                if i == 0:
                    result = method(x0, x1)
                else:
                    z, _, weights, _ = fit_drm(x0, x1, basis)
                    result = method(z, weights)
                validate(result)
                estimates[i] = result
        except (DRMNumericalError, np.linalg.LinAlgError, FloatingPointError) as exc:
            reasons[i] = f"{type(exc).__name__}: {exc}"
    return estimates, reasons


def summarize(estimates, truth):
    paired = estimates[np.isfinite(estimates).all(axis=(1, 2))]
    if len(paired) < 2:
        raise RuntimeError("Fewer than two jointly successful repetitions")
    errors = paired - truth
    bias = errors.mean(axis=0)
    sd = paired.std(axis=0, ddof=1)
    mse = (errors ** 2).mean(axis=0)
    return len(paired), bias, sd, mse, mse[0] / mse[1], paired


def plot_mse(rows, output):
    fig = Figure(figsize=(12, 7), layout="constrained")
    FigureCanvasAgg(fig)
    axes = fig.subplots(2, 3).ravel()
    x = np.arange(len(SCENARIOS))
    labels = ["Chi-square\n100", "Chi-square\n300", "Exponential\n100", "Exponential\n300"]
    for ax, target in zip(axes, TARGETS):
        part = [row for row in rows if row["target"] == target]
        for i, (method, color) in enumerate(zip(METHODS, ("#68788a", "#006b68"))):
            ax.bar(x + (i - 0.5) * 0.36, [row[f"{method}_mse"] for row in part],
                   width=0.36, color=color, label=method, zorder=3)
        ax.set_title(target, loc="left", fontweight="bold")
        ax.set_xticks(x, labels, fontsize=8)
        ax.set_ylabel("Mean squared error", fontsize=9)
        ax.spines[["right", "top"]].set_visible(False)
        ax.grid(axis="y", alpha=0.25, zorder=0)
    handles, labels = axes[0].get_legend_handles_labels()
    fig.legend(handles, labels, loc="outside upper center", ncols=2, frameon=False)
    fig.savefig(output, dpi=170)


def write_csv(path, rows):
    with path.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def run(output, repetitions, seed):
    # Refuse an existing directory so a smoke run cannot overwrite final results.
    output.mkdir(parents=True, exist_ok=False)
    start_time = datetime.now(timezone.utc)
    started = perf_counter()
    columns = [f"{method}_{target}" for method in METHODS for target in TARGETS]
    summary, matrices, diagnostics = [], [], []
    with (output / "replicates.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(["dgp", "n0", "n1", "replicate", "EMP_failure", "DRM-MELE_failure", *columns])
        for dgp, size in SCENARIOS:
            scenario_start = perf_counter()
            distributions, basis, _ = dgp_spec(dgp)
            truth = metrics(theoretical_shares(distributions))
            rng = np.random.default_rng(np.random.SeedSequence(seed, spawn_key=(dgp, size, size)))
            estimates = np.full((repetitions, 2, len(TARGETS)), np.nan)
            failure_counts = [Counter(), Counter()]
            for rep in range(1, repetitions + 1):
                try:
                    values, reasons = estimate_pair(dgp, basis, rng, size)
                except Exception as exc:
                    raise RuntimeError(f"Unexpected program error: DGP={dgp}, n={size}, rep={rep}") from exc
                estimates[rep - 1] = values
                writer.writerow([dgp, size, size, rep, *reasons,
                                 *[value if np.isfinite(value) else "" for value in values.ravel()]])
                for counts, reason in zip(failure_counts, reasons):
                    if reason:
                        counts[reason] += 1
            stream.flush()

            count, bias, sd, mse, re, paired = summarize(estimates, truth)
            for j, target in enumerate(TARGETS):
                row = dict(dgp=dgp, n0=size, n1=size, target=target, truth=truth[j], paired_n=count)
                for i, method in enumerate(METHODS):
                    row.update({f"{method}_bias": bias[i, j], f"{method}_sd": sd[i, j],
                                f"{method}_mse": mse[i, j]})
                summary.append({**row, "RE": re[j]})
            for i, method in enumerate(METHODS):
                shares = paired[:, i, :4]
                for matrix_type, matrix in (("covariance", np.cov(shares, rowvar=False, ddof=1)),
                                            ("correlation", np.corrcoef(shares, rowvar=False))):
                    for name, row in zip(TARGETS[:4], matrix):
                        matrices.append(dict(dgp=dgp, n0=size, n1=size, method=method,
                                             matrix=matrix_type, paired_n=count, row=name,
                                             **dict(zip(TARGETS[:4], row))))
            diagnostics.append(dict(
                dgp=dgp, n0=size, n1=size, requested=repetitions, paired=count,
                successful={method: repetitions - sum(c.values())
                            for method, c in zip(METHODS, failure_counts)},
                failure_reasons={method: dict(c) for method, c in zip(METHODS, failure_counts)},
                elapsed_seconds=perf_counter() - scenario_start,
            ))
            print(f"DGP {dgp}, ({size}, {size}): {count}/{repetitions} paired successes", flush=True)

    write_csv(output / "point_summary.csv", summary)
    write_csv(output / "joint_matrices.csv", matrices)
    plot_mse(summary, output / "mse_comparison.png")
    metadata = dict(
        seed=seed, random_generator="NumPy PCG64; SeedSequence(seed, spawn_key=(dgp,n0,n1))",
        repetitions_per_scenario=repetitions, started_utc=start_time.isoformat(),
        ended_utc=datetime.now(timezone.utc).isoformat(), elapsed_seconds=perf_counter() - started,
        environment={"python": platform.python_version(), "platform": platform.platform(),
                     "numpy": np.__version__, "scipy": scipy.__version__,
                     "matplotlib": matplotlib.__version__},
        scenarios=diagnostics,
    )
    (output / "run_metadata.json").write_text(json.dumps(metadata, indent=2) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seed", type=int, default=SEED)
    parser.add_argument("--repetitions", type=int, default=2000)
    parser.add_argument("--output", type=Path, default=Path(__file__).with_name("results"))
    args = parser.parse_args()
    if args.repetitions < 2 or args.seed < 0:
        parser.error("At least two repetitions and a nonnegative seed are required")
    run(args.output, args.repetitions, args.seed)


if __name__ == "__main__":
    main()
