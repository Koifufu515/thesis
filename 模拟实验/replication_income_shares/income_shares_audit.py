"""Audit the published outputs without generating samples or fitting a model."""
import argparse
import csv
from fractions import Fraction
from itertools import accumulate
from pathlib import Path
import sys

import mpmath as mp
import numpy as np
from scipy.integrate import quad
from scipy.stats import chi2, expon

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from drm_mele import (drm_estimates, emp_estimates, income_shares, metrics,
                      theoretical_shares)

CUTS = (.4, .9)
TARGETS = ("S0(0.4)", "S0(0.9)", "S1(0.4)", "S1(0.9)", "PR0", "PR1")
METHODS = ("EMP", "DRM-MELE")
SCENARIOS = ((1, 100), (1, 300), (2, 100), (2, 300))
MASS_TOLERANCE = 1e-10


def empirical_quantile_integral(values, weights, p):
    """Construct Q(u) by CDF inversion, then integrate across its jumps."""
    mass = {}
    for x, w in zip(values, weights):
        if w:
            mass[x] = mass.get(x, 0.) + float(w)
    support = sorted(mass)
    cdf = np.cumsum([mass[x] for x in support])
    np.testing.assert_allclose(cdf[-1], 1, rtol=0, atol=1e-14)
    cdf[-1] = 1.

    def quantile(u):
        return support[np.searchsorted(cdf, u, side="left")]

    def integral(upper):
        breaks = [c for c in cdf if 0 < c < upper]
        return quad(quantile, 0, upper, points=breaks, epsabs=1e-12, epsrel=1e-12)[0]

    return integral(p) / integral(1)


def piecewise_exact(values, weights, cuts):
    """Direct formula using exact rational arithmetic for the fixed fixtures."""
    ordered = sorted(zip(values, weights))
    lefts = [Fraction(0), *accumulate(w for _, w in ordered[:-1])]
    total = sum(x*w for x, w in ordered)
    return [float(sum(x*min(w, max(p-left, 0)) for (x, w), left in zip(ordered, lefts))/total)
            for p in cuts]


def palma(shares):
    bottom, cumulative = shares
    return (1-cumulative)/bottom


def fixed_tests():
    f = Fraction
    fixtures = {
        "equal": ([8, 1, 5, 2, 3], [f(1, 5)]*5),
        "unequal": ([8, 1, 4], [f(1, 2), f(2, 5), f(1, 10)]),
        "ties_zero": ([5, 1, 12, 2, 2], [f(1, 2), f(1, 5), f(0), f(1, 10), f(1, 5)]),
        "interior": ([10, 1, 4], [f(1, 5), f(3, 10), f(1, 2)]),
    }
    cuts = tuple(map(f, ("0", "0.4", "0.9", "1")))
    rows, audited = [], {}
    for name, (values, weights) in fixtures.items():
        exact = piecewise_exact(values, weights, cuts)
        numeric = [empirical_quantile_integral(values, weights, float(p)) for p in cuts]
        current = income_shares(values, list(map(float, weights)), list(map(float, cuts)))
        assert exact[0] == 0 < exact[1] < exact[2] < exact[3] == 1
        np.testing.assert_allclose([numeric, current], [exact, exact], rtol=0, atol=1e-14)
        for p, a, b, c in zip(cuts, exact, numeric, current):
            rows.append(dict(case=name, target=f"S({float(p):g})", piecewise=a,
                             quantile_quadrature=b, current=c, status="pass"))
        audited[name] = (exact[1:3], numeric[1:3])

    for method, pair in (("EMP", ("equal", "interior")), ("DRM-MELE", ("ties_zero", "unequal"))):
        x0, x1 = [fixtures[q][0] for q in pair]
        if method == "EMP":
            # The three observations here carry equal mass for EMP.
            w1 = [f(1, 3)]*len(x1)
            exact = [audited[pair[0]][0], piecewise_exact(x1, w1, cuts[1:3])]
            numeric = [audited[pair[0]][1],
                       [empirical_quantile_integral(x1, w1, p) for p in CUTS]]
            current = emp_estimates(x0, x1)
        else:
            z = x0 + x1
            w0 = fixtures[pair[0]][1] + [f(0)]*len(x1)
            w1 = [f(0)]*len(x0) + fixtures[pair[1]][1]
            exact = [piecewise_exact(z, w, cuts[1:3]) for w in (w0, w1)]
            numeric = [[empirical_quantile_integral(z, w, p) for p in CUTS] for w in (w0, w1)]
            current = drm_estimates(z, np.array([w0, w1], dtype=float))

        def vector(shares):
            return [*shares[0], *shares[1], *[palma(s) for s in shares]]

        a, b = vector(exact), vector(numeric)
        np.testing.assert_allclose([b, current, metrics(numeric)], [a, a, a], rtol=0, atol=1e-14)
        for target, va, vb, vc in zip(TARGETS, a, b, current):
            rows.append(dict(case=f"{method}_unequal_n_{len(x0)}_{len(x1)}", target=target,
                             piecewise=va, quantile_quadrature=vb, current=vc, status="pass"))

    # Regression case: a tiny excess probability on a very high income.
    x = [1, 10**14]
    weights = [Fraction(1), Fraction(1, 20_000_000_000)]
    total = sum(weights)
    normalized = [w/total for w in weights]
    exact = piecewise_exact(x, normalized, [Fraction(1)])[0]
    numeric = empirical_quantile_integral(x, normalized, 1.)
    current = float(income_shares(x, list(map(float, weights)), [1.])[0])
    assert exact == numeric == current == 1.
    rows.append(dict(case="accepted_overweight_extreme_tail", target="S(1)", piecewise=exact,
                     quantile_quadrature=numeric, current=current, status="pass"))
    # Subnormalized inputs inside tolerance also use the same probability measure.
    weights = [Fraction(2, 5), Fraction(3, 5) - Fraction(1, 20_000_000_000)]
    normalized = [w/sum(weights) for w in weights]
    p = [Fraction(0), *map(Fraction, (".4", ".9")), Fraction(1)]
    x = [1, 3]
    current = income_shares(x, list(map(float, weights)), list(map(float, p)))
    exact = piecewise_exact(x, normalized, p)
    numeric = [empirical_quantile_integral(x, normalized, float(cut)) for cut in p]
    np.testing.assert_allclose([current, numeric], [exact, exact], atol=1e-14, rtol=0)
    assert current[0] == 0 < current[1] <= current[2] < current[3] == 1
    for cut, a, b, c in zip(p, exact, numeric, current):
        rows.append(dict(case="accepted_underweight", target=f"S({float(cut):g})",
                         piecewise=a, quantile_quadrature=b, current=c, status="pass"))
    for name, invalid in (
        ("negative_weight", [-.1, 1.1]), ("nan_weight", [np.nan, 1.]),
        ("infinite_weight", [0., np.inf]), ("zero_total", [0., 0.]),
        ("overflow_total", [1e308, 1e308]), ("outside_tolerance", [.4, .5]),
        ("shape_mismatch", [1.]),
    ):
        try:
            income_shares([1, 2], invalid)
        except ValueError:
            rows.append(dict(case=name, target="weight_validation", piecewise="",
                             quantile_quadrature="", current="", status="rejected_as_expected"))
        else:
            raise AssertionError(f"Weights should have been rejected: {name}")
    return rows


def high_precision_share(shape, scale, p):
    """Invert the Gamma CDF in high precision and integrate its survival on [0,q]."""
    a, b, cut = mp.mpf(str(shape)), mp.mpf(str(scale)), mp.mpf(str(p))

    def cdf(x):
        return mp.gammainc(a, 0, x/b, regularized=True)

    lo, hi = mp.mpf(0), a*b
    while cdf(hi) < cut:
        hi *= 2
    for _ in range(4*mp.mp.dps):
        q = (lo+hi)/2
        if cdf(q) < cut:
            lo = q
        else:
            hi = q
    q = (lo+hi)/2
    # E[min(X,q)] - q P(X>q) = E[X 1(X<=q)].
    return (mp.quad(lambda x: 1-cdf(x), [0, q]) - q*(1-cut))/(a*b)


def theoretical_tests():
    specs = {1: ((chi2(3), chi2(4)), ((1.5, 2), (2, 2))),
             2: ((expon(scale=2), expon(scale=1)), ((1, 2), (1, 1)))}
    rows, truth = [], {}
    for dgp, (distributions, gamma_params) in specs.items():
        methods = [[], [], []]
        for distribution, (shape, scale) in zip(distributions, gamma_params):
            mean_quantile = quad(distribution.ppf, 0., 1., epsabs=1e-11, epsrel=1e-11)[0]
            means = [[], [], []]
            for p in CUTS:
                q = distribution.ppf(p)
                means[0].append(quad(distribution.ppf, 0., p, epsabs=1e-12, epsrel=1e-12)[0]
                                / mean_quantile)
                means[1].append(quad(lambda x: x*distribution.pdf(x), 0., q,
                                     epsabs=1e-12, epsrel=1e-12)[0]/distribution.mean())
                with mp.workdps(50):
                    high = high_precision_share(shape, scale, p)
                with mp.workdps(70):
                    high_check = high_precision_share(shape, scale, p)
                    assert abs(high-high_check) < mp.mpf("1e-45")
                means[2].append(float(high_check))
            for method, share in zip(methods, means):
                method.append(share)

        references = [[*s[0], *s[1], *[palma(t) for t in s]] for s in methods]
        current = metrics(theoretical_shares(gamma_params))
        np.testing.assert_allclose([*references[:2], current], [references[2]]*3, rtol=0, atol=1e-10)
        truth[dgp] = np.asarray(references[2])
        if dgp == 2:
            exponential = [p+(1-p)*np.log1p(-p) for p in CUTS]
            np.testing.assert_allclose(references[2], [*exponential, *exponential, *[palma(exponential)]*2],
                                       rtol=0, atol=1e-14)
        for target, q, t, h, c in zip(TARGETS, *references, current):
            rows.append(dict(dgp=dgp, target=target, quantile_integral=q,
                             truncated_moment=t, high_precision=h, production_truth=c,
                             max_abs_difference=max(abs(q-h), abs(t-h), abs(c-h))))
    return rows, truth


def diagnostics(source, truth):
    with source.open(encoding="utf-8", newline="") as stream:
        raw = list(csv.DictReader(stream))
    assert len(raw) == 8000
    rows = []
    for dgp, n in SCENARIOS:
        group = [r for r in raw if (int(r["dgp"]), int(r["n0"]), int(r["n1"])) == (dgp, n, n)]
        assert [int(r["replicate"]) for r in group] == list(range(1, 2001))
        assert all(not r[m+"_failure"] for m in METHODS for r in group)
        values = {m: np.array([[float(r[f"{m}_{t}"]) for t in TARGETS] for r in group])
                  for m in METHODS}
        paired_mcse = (values["DRM-MELE"]-values["EMP"]).std(axis=0, ddof=1)/np.sqrt(len(group))
        for method, a in values.items():
            bottoms, uppers = a[:, [0, 2]], a[:, [1, 3]]
            numerator = 1-uppers
            assert np.all((0 < bottoms) & (bottoms < uppers) & (uppers < 1))
            computed = numerator/bottoms
            np.testing.assert_allclose(a[:, 4:], computed, rtol=0, atol=1e-13)
            means = a.mean(axis=0)
            # Decompose the ratio gap as a reciprocal-curvature term plus covariance.
            avg_inverse = (1/bottoms).mean(0)
            curvature = numerator.mean(0)*(avg_inverse-1/bottoms.mean(0))
            covariance = ((numerator-numerator.mean(0))*(1/bottoms-avg_inverse)).mean(0)
            plug_in = numerator.mean(0)/bottoms.mean(0)
            np.testing.assert_allclose(means[4:]-plug_in, curvature+covariance, rtol=0, atol=1e-13)
            # For probability mass T near one, raw S(p)=normalized S(p/T).
            # Its cutoff perturbation is bounded using Q(u)/mean <= 1/(1-u).
            eps = MASS_TOLERANCE
            e_bottom, e_upper = [p*eps/(1-eps-p) for p in CUTS]
            ratio_bound = (e_upper+np.abs(computed)*e_bottom)/(bottoms-e_bottom)
            for j, target in enumerate(TARGETS):
                row = dict(dgp=dgp, n0=n, n1=n, method=method, target=target, valid=len(a),
                           truth=truth[dgp][j], mean=means[j], bias=means[j]-truth[dgp][j],
                           mcse=a[:, j].std(ddof=1)/np.sqrt(len(a)), paired_difference_mcse=paired_mcse[j],
                           mean_bottom="", mean_upper="", ratio_of_means="", share_mean_component="",
                           nonlinear_gap="", reciprocal_curvature="", numerator_inverse_covariance="",
                           max_normalization_only_pr_bound="")
                if j >= 4:
                    g = j-4
                    row.update(mean_bottom=means[2*g], mean_upper=means[2*g+1],
                               ratio_of_means=plug_in[g], share_mean_component=plug_in[g]-truth[dgp][j],
                               nonlinear_gap=means[j]-plug_in[g], reciprocal_curvature=curvature[g],
                               numerator_inverse_covariance=covariance[g],
                               max_normalization_only_pr_bound=ratio_bound[:, g].max())
                rows.append(row)
    return rows


def write_csv(path, rows):
    with path.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True, help="new or empty audit directory")
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    if any(args.output.iterdir()):
        parser.error("output directory must be empty")
    fixed = fixed_tests()
    theoretical, truth = theoretical_tests()
    original = diagnostics(Path(__file__).resolve().parents[1]/"results"/"replicates.csv", truth)
    write_csv(args.output/"fixed_sample_tests.csv", fixed)
    write_csv(args.output/"theoretical_truth.csv", theoretical)
    write_csv(args.output/"original_results_diagnostics.csv", original)
    print(f"{len(fixed)} fixed sample and input checks passed")
    print(f"{len(theoretical)} theoretical targets and {len(original)} diagnostic rows verified")


if __name__ == "__main__":
    main()
