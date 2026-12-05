"""Reproduce the published no-zero Gini simulation and audit the current fit."""
import argparse
from collections import Counter
import csv
from datetime import datetime, timezone
import json
from pathlib import Path
import platform
import sys
from time import perf_counter

import numpy as np
import scipy
from scipy.integrate import quad
from scipy.optimize import root
from scipy.special import expit
from scipy.stats import chi2, expon

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from drm_mele import DRMNumericalError, fit_drm

SIZES = (100, 300)
DGPS = ("chi_square", "exponential")
METHODS = ("EMP", "JEL", "DRM")
TARGETS = ("Gini0", "Gini1", "difference")
SEED = 20261206


class ReplicationNumericalError(RuntimeError):
    """Known numerical failure of the independent fit."""


def specification(dgp):
    if dgp == DGPS[0]:
        return (chi2(3), chi2(4)), np.log, np.array([4/(3*np.pi), 3/8])
    return (expon(scale=2), expon(scale=1)), np.copy, np.array([.5, .5])


def paper_gini(z, weights):
    """Use the right-continuous CDF in (2.8)-(2.9), including ties."""
    values, labels = np.unique(z, return_inverse=True)
    mass = np.bincount(labels, weights)
    return 2 * np.sum(values * mass * np.cumsum(mass)) / np.sum(values * mass) - 1


def jel_point(x):
    # S.6.1 uses unordered distinct-index pairs and the empirical mean.
    x = np.sort(x)
    n = len(x)
    return np.sum((2 * np.arange(n) - n + 1) * x) / ((n-1) * np.sum(x))


def independent_fit(x0, x1, basis):
    n0, n1 = len(x0), len(x1)
    z = np.r_[x0, x1]
    design = np.column_stack((np.ones(len(z)), basis(z)))
    offset = np.log(n1 / n0)
    rho = n1 / len(z)
    label = np.r_[np.zeros(n0), np.ones(n1)]

    def linear(theta):
        return np.einsum("ij,j->i", design, theta)

    def score(theta):
        pi = expit(linear(theta) + offset)
        return np.sum((label - pi)[:, None] * design, axis=0)

    def jacobian(theta):
        pi = expit(linear(theta) + offset)
        return -np.einsum("ni,n,nj->ij", design, pi * (1 - pi), design)

    def objective(theta):
        eta = linear(theta)
        return np.sum(label * eta - log_denominator(eta))

    def log_denominator(eta):
        return np.logaddexp(np.log1p(-rho), np.log(rho) + eta)

    result = root(score, np.zeros(2), jac=jacobian, method="hybr", options={"xtol": 1e-11})
    theta = result.x
    residual = float(np.max(np.abs(score(theta))))
    if not np.all(np.isfinite(theta)) or not residual < 1e-8:
        raise ReplicationNumericalError(f"HYBR score residual={residual:.3g}: {result.message}")
    eta = linear(theta)
    log_h = log_denominator(eta)
    weights = np.exp(np.stack((-log_h, eta-log_h))) / len(z)
    if not (np.all(np.isfinite(weights) & (weights > 0))
            and np.max(np.abs(weights.sum(1)-1)) < 1e-10):
        raise ReplicationNumericalError("Independent weights violate the two constraints")
    return z, theta, weights, rho, score, objective


def compare_solvers(x0, x1, basis):
    z, theta, weights, rho, score, objective = independent_fit(x0, x1, basis)
    z_current, theta_current, weights_current, rho_current = fit_drm(x0, x1, basis)
    if rho != rho_current or not np.array_equal(z, z_current):
        raise AssertionError("Different sample pooling or rho")
    gini = np.array([paper_gini(z, w) for w in weights])
    current = np.array([paper_gini(z, w) for w in weights_current])
    diffs = {
        "theta": np.max(np.abs(theta - theta_current)),
        "objective": abs(objective(theta) - objective(theta_current)),
        "weights": np.max(np.abs(weights - weights_current)),
        "weight_sums_independent": np.max(np.abs(weights.sum(1) - 1)),
        "weight_sums_current": np.max(np.abs(weights_current.sum(1) - 1)),
        "score_independent": np.max(np.abs(score(theta))),
        "score_current": np.max(np.abs(score(theta_current))),
        "gini": np.max(np.abs(gini - current)),
    }
    return gini, current, diffs


def check_gini_formula():
    z, w = np.array([3., 1., 3., 6.]), np.array([.2, .3, .1, .4])
    mean = w @ z
    v_gini = np.sum(np.outer(w, w) * np.abs(z[:, None] - z)) / (2 * mean)
    diagonal = sum(value * w[z == value].sum() ** 2 for value in np.unique(z)) / mean
    np.testing.assert_allclose(paper_gini(z, w), v_gini + diagonal, atol=1e-14, rtol=0)
    _, _, result = compare_solvers(np.array([.8, 2, 5]), np.array([.4, 1.4, 2.8, 3.2]), np.copy)
    assert result["weights"] < 1e-10


def triplet(pair):
    return [*map(float, pair), float(pair[0] - pair[1])]


def simulate(dgp, n, repetitions, seed, writer):
    started = perf_counter()
    distributions, basis, truth = specification(dgp)
    for dist, gini in zip(distributions, truth):
        integral, _ = quad(lambda x: dist.sf(x)**2, 0, np.inf, epsabs=1e-13, epsrel=1e-13)
        np.testing.assert_allclose(1-integral/dist.mean(), gini, atol=1e-13, rtol=0)
    rng = np.random.default_rng(np.random.SeedSequence(seed, spawn_key=(DGPS.index(dgp), n)))
    values, failures, maxima = [], Counter(), Counter()
    for rep in range(1, repetitions+1):
        x0, x1 = [dist.rvs(size=n, random_state=rng) for dist in distributions]
        emp = triplet([paper_gini(x, np.full(n, 1/n)) for x in (x0, x1)])
        jel = triplet([jel_point(x) for x in (x0, x1)])
        try:
            drm, current, errors = compare_solvers(x0, x1, basis)
        except (ReplicationNumericalError, DRMNumericalError, np.linalg.LinAlgError) as exc:
            reason = f"{type(exc).__name__}: {exc}"
            failures[reason] += 1
            writer.writerow([dgp, n, n, rep, "numerical_failure", reason, *emp, *jel, *[""]*6])
        else:
            for name, error in errors.items():
                maxima[name] = max(maxima[name], float(error))
            estimates = [emp, jel, triplet(drm), triplet(current)]
            values.append(estimates[:3])
            writer.writerow([dgp, n, n, rep, "ok", "", *np.ravel(estimates)])
    count = len(values)
    print(f"{dgp}, {n}: {count}/{repetitions} successful", flush=True)
    if count < 2:
        raise RuntimeError(f"Fewer than two valid fits for {dgp}, {n}: {failures}")
    err = np.asarray(values) - np.asarray(triplet(truth))
    groups = []
    for method, points in zip(METHODS, err.transpose(1, 0, 2)):
        row = dict(dgp=dgp, n0=n, n1=n, method=method, valid=count, failed=repetitions-count)
        for j, target in enumerate(TARGETS):
            e = points[:, j]
            row.update({f"{target}_bias": float(e.mean()), f"{target}_mse": float((e**2).mean()),
                        f"{target}_bias_mcse": float(e.std(ddof=1)/np.sqrt(count)),
                        f"{target}_mse_mcse": float((e**2).std(ddof=1)/np.sqrt(count))})
        groups.append(row)
    diagnostic = dict(dgp=dgp, n0=n, n1=n, truth=triplet(truth), valid=count,
                      failure_reasons=dict(failures), max_abs=dict(maxima),
                      elapsed_seconds=perf_counter()-started)
    return groups, diagnostic


def run(output, repetitions, seed):
    output.mkdir(parents=True, exist_ok=False)
    started = perf_counter()
    start = datetime.now(timezone.utc)
    check_gini_formula()
    groups, diagnostics = [], []
    columns = [f"{m}_{t}" for m in (*METHODS, "DRM_current") for t in TARGETS]
    with (output/"replication_raw.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(["dgp", "n0", "n1", "replicate", "status", "reason", *columns])
        for dgp in DGPS:
            for n in SIZES:
                rows, diagnostic = simulate(dgp, n, repetitions, seed, writer)
                groups.extend(rows)
                diagnostics.append(diagnostic)
                stream.flush()
    with (output/"replication_results.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(groups[0]))
        writer.writeheader()
        writer.writerows(groups)
    metadata = dict(seed=seed, rng="NumPy PCG64; SeedSequence(seed, spawn_key=(dgp_index,n))",
                    repetitions=repetitions, start_utc=start.isoformat(),
                    end_utc=datetime.now(timezone.utc).isoformat(), elapsed_seconds=perf_counter()-started,
                    environment=dict(python=platform.python_version(), platform=platform.platform(),
                                     numpy=np.__version__, scipy=scipy.__version__),
                    solver=dict(method="HYBR", xtol=1e-11, max_score=1e-8, max_weight_sum_error=1e-10),
                    scenarios=diagnostics)
    (output/"run_metadata.json").write_text(json.dumps(metadata, indent=2)+"\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True, help="new output directory")
    parser.add_argument("--repetitions", type=int, default=2000)
    parser.add_argument("--seed", type=int, default=SEED)
    args = parser.parse_args()
    if args.repetitions < 2 or args.seed < 0:
        parser.error("At least two repetitions and a nonnegative seed are required")
    run(args.output, args.repetitions, args.seed)


if __name__ == "__main__":
    main()
