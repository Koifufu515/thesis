"""Two independent positive samples, one draw per DGP. NumPy and SciPy."""
import argparse
import json

import numpy as np
from scipy.integrate import quad
from scipy.optimize import minimize
from scipy.special import expit, gammaln
from scipy.stats import gamma

CUTS = (0.4, 0.9)
DEFAULT_SEED = 20261205
WEIGHT_SUM_TOLERANCE = 1e-10


class DRMNumericalError(RuntimeError):
    """The optimizer or its probability-constraint check failed."""


def fit_drm(x0, x1, basis):
    """Adapt the archived paired-Gini damped Newton solver to independent groups."""
    groups = tuple(np.asarray(x, dtype=float) for x in (x0, x1))
    if any(x.ndim != 1 or not x.size or not np.all(np.isfinite(x) & (x > 0))
           for x in groups):
        raise ValueError("Expected two nonempty vectors of finite positive incomes")
    n0, n1 = map(len, groups)
    z = np.concatenate(groups)
    q = basis(z)
    center, scale = q.mean(), q.std()
    if not np.isfinite(scale) or scale <= 0:
        raise ValueError("Density ratio basis has no usable variation")
    design = np.column_stack((np.ones(len(z)), (q - center) / scale))
    rho = n1 / len(z)
    offset = np.log(n1 / n0)
    signed = np.r_[np.ones(n0), -np.ones(n1)]
    beta = np.zeros(2)

    def loss(eta):
        return np.logaddexp(0, signed * eta).sum()

    for _ in range(60):
        # The unoptimized contraction avoids spurious floating-point flags
        # from Accelerate's matrix-vector path on some array sizes.
        eta = offset + np.einsum("ij,j->i", design, beta)
        pi0, pi1 = expit(-eta), expit(eta)
        residual = np.r_[pi1[:n0], -pi0[n0:]]
        score = design.T @ residual
        if np.max(np.abs(score)) < 1e-10:
            break
        hessian = (design.T * (pi0 * pi1)) @ design
        step = np.linalg.solve(hessian, score)
        current = loss(eta)
        for j in range(25):
            trial = beta - 0.5**j * step
            if loss(offset + np.einsum("ij,j->i", design, trial)) <= current + 1e-13:
                beta = trial
                break
        else:
            raise DRMNumericalError("DRM line search failed")
    else:
        raise DRMNumericalError("DRM score did not converge")

    slope = beta[1] / scale
    theta = np.array([beta[0] - center * slope, slope])
    weights = np.stack((pi0 / n0, pi1 / n1))
    if not np.allclose(weights.sum(axis=1), 1, atol=WEIGHT_SUM_TOLERANCE, rtol=0):
        raise DRMNumericalError("Raw DRM weights violate probability constraints")
    return z, theta, weights, rho


def income_shares(values, weights, cuts=CUTS):
    """Integrate the steps of the weighted empirical quantile function."""
    weights = np.asarray(weights, dtype=float)
    values = np.asarray(values, dtype=float)
    if (values.ndim != 1 or not values.size or values.shape != weights.shape
            or not np.all(np.isfinite(values) & (values > 0))):
        raise ValueError("Expected a nonempty vector of positive finite incomes and matching weights")
    if not np.all(np.isfinite(weights) & (weights >= 0)):
        raise ValueError("Weights must be finite and nonnegative")
    with np.errstate(over="ignore"):
        total_weight = weights.sum()
    if not np.isfinite(total_weight) or total_weight <= 0:
        raise ValueError("Weight sum must be finite and positive")
    if not np.isclose(total_weight, 1, atol=WEIGHT_SUM_TOLERANCE, rtol=0):
        raise ValueError("Probability weights must sum to one within tolerance")
    weights = weights / total_weight
    cuts = np.asarray(cuts, dtype=float)
    if cuts.ndim != 1 or not np.all((cuts >= 0) & (cuts <= 1)):
        raise ValueError("Cutoffs must be a vector in [0, 1]")
    order = np.argsort(values)
    x, w = values[order], weights[order]
    left = np.r_[0.0, np.cumsum(w[:-1])]
    mass = np.clip(cuts[:, None] - left, 0.0, w)
    mean = w @ x
    if not np.isfinite(mean) or mean <= 0:
        raise ValueError("Weighted mean income must be finite and positive")
    shares = np.clip((mass @ x) / mean, 0.0, 1.0)
    # At p=1 the entire numerator equals the denominator exactly.
    return np.where(cuts == 1, 1.0, shares)


def metrics(shares):
    shares = np.asarray(shares)
    return np.r_[shares.ravel(), (1 - shares[:, 1]) / shares[:, 0]]


def theoretical_shares(distributions):
    # A Gamma(shape, scale) first moment truncated at t, divided by its mean,
    # is the Gamma(shape+1, scale) CDF at t. Exponential is Gamma(shape=1).
    return np.array([
        gamma.cdf(gamma.ppf(CUTS, shape, scale=scale), shape + 1, scale=scale)
        for shape, scale in distributions
    ])


def check(condition, label):
    if not condition:
        raise AssertionError(label)


def check_integral():
    # Sort, merge ties in effect, ignore zero mass, and use only part of last atom.
    values = [5, 1, 12, 2, 2]
    weights = [0.5, 0.2, 0.0, 0.1, 0.2]
    actual = income_shares(values, weights, [0, 0.2, 0.4, 0.5, 0.9, 1])
    expected = np.array([0, 0.2, 0.6, 0.8, 2.8, 3.3]) / 3.3
    np.testing.assert_allclose(actual, expected, atol=1e-14, rtol=0)
    return float(np.max(np.abs(actual - expected)))


def check_primal():
    # Independently solve the original constrained problem on fixed data.
    x0, x1 = [0.8, 2, 5], [0.4, 1.4, 2.8, 3.2]
    z, theta, w, _ = fit_drm(x0, x1, np.copy)

    def negative_loglik(par):
        return -np.log(par[2:]).sum() - (par[0] + par[1] * z[len(x0):]).sum()

    def gradient(par):
        return np.r_[-len(x1), -z[len(x0):].sum(), -1 / par[2:]]

    def constraints(par):
        omega = np.exp(par[0] + par[1] * z)
        return np.array([par[2:].sum() - 1, par[2:] @ omega - 1])

    def constraint_jacobian(par):
        omega = np.exp(par[0] + par[1] * z)
        tilted = par[2:] * omega
        return np.array([np.r_[0, 0, np.ones(len(z))],
                         np.r_[tilted.sum(), tilted @ z, omega]])

    initial = np.r_[0, 0, np.full(len(z), 1 / len(z))]
    result = minimize(negative_loglik, initial, method="SLSQP", jac=gradient,
                      bounds=[(None, None)] * 2 + [(1e-10, 1)] * len(z),
                      constraints=[{"type": "eq", "fun": constraints,
                                    "jac": constraint_jacobian}],
                      options={"ftol": 1e-12, "maxiter": 300})
    check(result.success, result.message)
    dual_solution = np.r_[theta, w[0]]
    np.testing.assert_allclose(constraints(result.x), 0, atol=1e-10, rtol=0)
    np.testing.assert_allclose(result.x, dual_solution, atol=2e-6, rtol=0)
    return float(np.max(np.abs(result.x - dual_solution)))


def dgp_spec(dgp):
    if dgp == 1:
        return ((1.5, 2), (2, 2)), np.log, np.array([
            gammaln(1.5) - gammaln(2) - 0.5 * np.log(2), 0.5
        ])
    if dgp == 2:
        return ((1, 2), (1, 1)), np.copy, np.array([np.log(2), -0.5])
    raise ValueError(f"Unknown DGP: {dgp}")


def draw_samples(dgp, rng, n0, n1):
    if dgp == 1:
        return rng.chisquare(3, n0), rng.chisquare(4, n1)
    if dgp == 2:
        return rng.exponential(2, n0), rng.exponential(1, n1)
    raise ValueError(f"Unknown DGP: {dgp}")


def emp_estimates(x0, x1):
    return metrics([income_shares(x, np.full(len(x), 1 / len(x))) for x in (x0, x1)])


def drm_estimates(z, weights):
    return metrics([income_shares(z, row) for row in weights])


def run_once(dgp, rng, n0, n1):
    distributions, basis, truth_theta = dgp_spec(dgp)
    x0, x1 = draw_samples(dgp, rng, n0, n1)
    emp = emp_estimates(x0, x1)
    z, theta, w, rho = fit_drm(x0, x1, basis)
    log_density_ratio = theta[0] + theta[1] * basis(z)
    omega = np.exp(log_density_ratio)
    formula = np.stack((1 / (len(z) * (1 - rho + rho * omega)),
                        omega / (len(z) * (1 - rho + rho * omega))))
    score = np.column_stack((np.ones(len(z)), basis(z))).T @ (
        np.r_[np.zeros(n0), np.ones(n1)] - n1 * w[1]
    )
    np.testing.assert_allclose(w, formula, atol=1e-14, rtol=1e-12)
    np.testing.assert_allclose(w.sum(axis=1), 1, atol=1e-10, rtol=0)
    check(np.all(w > 0), "strictly positive weights in the pilot")
    check(np.max(np.abs(score)) < 1e-8, "dual score in original basis")

    fitted = drm_estimates(z, w)
    shares = theoretical_shares(distributions)
    truth = metrics(shares)
    points = np.array([0.2, 1, 5, 12])
    logpdf_ratio = (gamma.logpdf(points, distributions[1][0], scale=distributions[1][1])
                    - gamma.logpdf(points, distributions[0][0], scale=distributions[0][1]))
    np.testing.assert_allclose(truth_theta[0] + truth_theta[1] * basis(points),
                               logpdf_ratio, atol=1e-13, rtol=0)
    integral_truth = [
        [quad(lambda x: x * gamma.pdf(x, shape, scale=scale),
              0, gamma.ppf(p, shape, scale=scale), epsabs=1e-12, epsrel=1e-12)[0]
          / (shape * scale)
         for p in CUTS] for shape, scale in distributions
    ]
    np.testing.assert_allclose(shares, integral_truth, atol=1e-11, rtol=0)
    if dgp == 2:
        exp_shares = np.array(CUTS) + (1 - np.array(CUTS)) * np.log1p(-np.array(CUTS))
        np.testing.assert_allclose(truth, metrics([exp_shares, exp_shares]), atol=1e-14, rtol=0)
    for result in (emp, fitted, truth):
        check(0 < result[0] < result[1] < 1 and 0 < result[2] < result[3] < 1
              and np.all(result[4:] > 0), "valid income shares and Palma ratios")

    return {
        "dgp": dgp, "truth": truth.tolist(), "EMP": emp.tolist(),
        "DRM-MELE": fitted.tolist(), "true_theta": truth_theta.tolist(),
        "estimated_theta": theta.tolist(), "raw_weight_sums": w.sum(axis=1).tolist(),
        "max_weight_formula_error": float(np.max(np.abs(w - formula))),
        "max_dual_score": float(np.max(np.abs(score))),
        "max_theoretical_share_quadrature_error": float(np.max(np.abs(shares - integral_truth))),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--n0", type=int, default=100)
    parser.add_argument("--n1", type=int, default=100)
    parser.add_argument("--seed", type=int, default=DEFAULT_SEED)
    args = parser.parse_args()
    if min(args.n0, args.n1) < 1:
        parser.error("sample sizes must be positive")
    rng1, rng2 = [np.random.default_rng(s) for s in np.random.SeedSequence(args.seed).spawn(2)]
    print(json.dumps({
        "n0": args.n0, "n1": args.n1, "seed": args.seed,
        "order": ["S0(0.4)", "S0(0.9)", "S1(0.4)", "S1(0.9)", "PR0", "PR1"],
        "max_manual_quantile_integral_error": check_integral(),
        "max_primal_dual_parameter_and_weight_difference": check_primal(),
        "runs": [run_once(1, rng1, args.n0, args.n1), run_once(2, rng2, args.n0, args.n1)],
    }, indent=2))


if __name__ == "__main__":
    main()
