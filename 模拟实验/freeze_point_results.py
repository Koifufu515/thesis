"""Build the final point-estimate tables and plots from the frozen estimates."""
import argparse
import csv
import json
from pathlib import Path

import matplotlib as mpl
from matplotlib.backends.backend_agg import FigureCanvasAgg
from matplotlib.figure import Figure
from matplotlib.ticker import ScalarFormatter
import numpy as np

from drm_mele import CUTS, WEIGHT_SUM_TOLERANCE, dgp_spec, metrics, theoretical_shares
from run_monte_carlo import METHODS, SCENARIOS, TARGETS

LABELS = (r"$S_0(0.4)$", r"$S_0(0.9)$", r"$S_1(0.4)$", r"$S_1(0.9)$", r"$PR_0$", r"$PR_1$")
TICKS = ("Chi-square\n100", "Chi-square\n300", "Exponential\n100", "Exponential\n300")
COLORS = ("#5e7185", "#00706d")


def read_csv(path):
    with path.open(encoding="utf-8", newline="") as stream:
        return list(csv.DictReader(stream))


def mass_only_bounds(a, truth):
    """Bound the change from normalization in exact arithmetic, without raw weights."""
    eps = WEIGHT_SUM_TOLERANCE
    e04, e09 = [p*eps/(1-eps-p) for p in CUTS]
    bounds = np.broadcast_to([e04, e09, e04, e09, 0., 0.], a.shape).copy()
    minimum_bottom = a[..., [0, 2]] - e04
    if np.any(minimum_bottom <= 0):
        raise ValueError("Cannot bound the perturbation to the ratio")
    bounds[..., 4:] = (e09 + np.abs(a[..., 4:])*e04)/minimum_bottom
    e = a - truth
    bias, sd, mse = e.mean(0), a.std(0, ddof=1), (e**2).mean(0)
    re = mse[0]/mse[1]
    bias_bound = bounds.mean(0)
    sd_bound = np.sqrt((bounds**2).sum(0)/(len(a)-1))
    mse_bound = (2*np.abs(e)*bounds + bounds**2).mean(0)
    lower_mse, upper_mse = mse-mse_bound, mse+mse_bound
    if np.any(lower_mse <= 0):
        raise ValueError("Cannot bound the change in relative efficiency")
    re_bound = np.maximum(re - lower_mse[0]/upper_mse[1], upper_mse[0]/lower_mse[1] - re)
    if not (np.all(np.abs(np.abs(bias[0])-np.abs(bias[1])) > bias_bound.sum(0))
            and np.all(np.abs(sd[0]-sd[1]) > sd_bound.sum(0))
            and np.all(np.abs(mse[0]-mse[1]) > mse_bound.sum(0))):
        raise AssertionError("At least one observed ordering is within the perturbation bound")
    return {name: (float(b.max()), float((b/np.abs(x)).max()))
            for name, b, x in (
                ("S(0.4)", bounds[..., [0, 2]], a[..., [0, 2]]),
                ("S(0.9)", bounds[..., [1, 3]], a[..., [1, 3]]),
                ("PR0", bounds[..., 4], a[..., 4]), ("PR1", bounds[..., 5], a[..., 5]),
                ("Bias", bias_bound, bias), ("SD", sd_bound, sd), ("MSE", mse_bound, mse),
                ("RE", re_bound, re))}


def consolidate(source):
    raw = read_csv(source)
    if len(raw) != 8000:
        raise ValueError("Expected the 8,000 frozen simulation rows")
    summary, effects = [], []
    max_ratio_difference = 0.
    for dgp, n in SCENARIOS:
        group = [row for row in raw if tuple(int(row[k]) for k in ("dgp", "n0", "n1")) == (dgp,n,n)]
        if [int(r["replicate"]) for r in group] != list(range(1, 2001)):
            raise ValueError("Unexpected replicate IDs")
        if any(r[f"{m}_failure"] for r in group for m in METHODS):
            raise ValueError("Unexpected failed replicate in the frozen input")
        a = np.array([[[float(r[f"{m}_{t}"]) for t in TARGETS] for m in METHODS] for r in group])
        bottoms, uppers = a[..., [0, 2]], a[..., [1, 3]]
        assert np.all((0 < bottoms) & (bottoms < uppers) & (uppers < 1))
        updated = (1-uppers)/bottoms
        stored = a[..., 4:].copy()
        max_ratio_difference = max(max_ratio_difference, float(np.abs(updated-stored).max()))
        np.testing.assert_allclose(updated, stored, atol=1e-14, rtol=0)
        truth = metrics(theoretical_shares(dgp_spec(dgp)[0]))
        e = a - truth
        bias, sd, mse = e.mean(0), a.std(0, ddof=1), (e**2).mean(0)
        variance = sd**2 * (len(a)-1)/len(a)
        np.testing.assert_allclose(mse, bias**2 + variance, rtol=1e-12, atol=1e-15)
        effects.append(mass_only_bounds(a, truth))
        for j, target in enumerate(TARGETS):
            row = dict(dgp=dgp, n0=n, n1=n, target=target, truth=truth[j], paired_n=len(a))
            for i, method in enumerate(METHODS):
                row.update({f"{method}_bias": bias[i,j], f"{method}_abs_bias": abs(bias[i,j]),
                            f"{method}_sd": sd[i,j], f"{method}_mse": mse[i,j]})
            row.update(RE=mse[0,j]/mse[1,j],
                       bias_squared_reduction=bias[0,j]**2-bias[1,j]**2,
                       variance_reduction=variance[0,j]-variance[1,j])
            summary.append(row)
    maxima = {key: [max(e[key][i] for e in effects) for i in (0,1)] for key in effects[0]}
    return summary, maxima, max_ratio_difference


def plot(summary, statistic, path):
    y_label = {"bias": "Bias", "sd": "Monte Carlo SD", "mse": "MSE",
               "RE": r"$\mathrm{MSE}_{\mathrm{EMP}}/\mathrm{MSE}_{\mathrm{DRM\!\! -\!\! MELE}}$"}
    with mpl.rc_context({"font.family": "DejaVu Serif", "font.size": 9,
                         "mathtext.fontset": "dejavuserif", "axes.linewidth": .7,
                         "xtick.major.width": .7, "ytick.major.width": .7}):
        fig = Figure(figsize=(10.6, 6.5), layout="constrained")
        FigureCanvasAgg(fig)
        axes = fig.subplots(2, 3).ravel()
        x = np.arange(4)
        for ax, target, label in zip(axes, TARGETS, LABELS):
            block = [r for r in summary if r["target"] == target]
            ax.set_title(label, loc="left", fontsize=11)
            ax.set_xticks(x, TICKS, fontsize=8)
            ax.set_ylabel(y_label[statistic])
            ax.spines[["right", "top"]].set_visible(False)
            ax.grid(axis="y", color="#e3e6e8", linewidth=.55, zorder=0)
            if statistic == "RE":
                ax.axhline(1, color="#333333", lw=.7, ls="--", label="Equal MSE")
                ax.plot(x, [r["RE"] for r in block], "o", color=COLORS[1],
                        markersize=5, label="Relative efficiency")
                ax.set_ylim(.8, 3.35)
            else:
                if statistic == "bias":
                    ax.axhline(0, color="#333333", lw=.7)
                for i, (method, color) in enumerate(zip(METHODS, COLORS)):
                    ax.bar(x+(i-.5)*.35, [r[f"{method}_{statistic}"] for r in block],
                           width=.35, color=color, label=method, zorder=3)
                formatter = ScalarFormatter(useMathText=True)
                formatter.set_powerlimits((-3, 3))
                ax.yaxis.set_major_formatter(formatter)
        handles, labels = axes[0].get_legend_handles_labels()
        fig.legend(handles, labels, loc="outside upper center", frameon=False, ncols=2)
        fig.supxlabel("Data-generating distribution and sample size per group", fontsize=9)
        fig.savefig(path, dpi=250)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    if any(args.output.iterdir()):
        parser.error("Output directory must be empty")
    source = Path(__file__).with_name("results")/"replicates.csv"
    summary, bounds, ratio_diff = consolidate(source)
    with (args.output/"point_summary.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(summary[0]))
        writer.writeheader()
        writer.writerows(summary)
    for stat, filename in (("bias", "bias_comparison.png"), ("sd", "sd_comparison.png"),
                           ("mse", "mse_comparison.png"), ("RE", "relative_efficiency.png")):
        plot(summary, stat, args.output/filename)
    print(json.dumps({"max_recomputed_PR_difference": ratio_diff, "mass_bounds_abs_and_relative": bounds},
                     indent=2))


if __name__ == "__main__":
    main()
