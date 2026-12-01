"""Autocontenido. Extremos de GD, integración RK4 y coeficientes de Stein."""

from fractions import Fraction
from math import sqrt


def shear(x, rho=0, power=1):
    u, v, w = x
    return (u, v + rho * u + u**power * w), (
        (1, 0, 0),
        (rho + power * u ** (power - 1) * w, 1, u**power),
    )


def separable(x):
    u, v, w = x
    return (u, v * (1 + w)), ((1, 0, 0), (0, 1 + w, v))


def residual(model, x, target):
    values, jacobian = model(x)
    return tuple(y - value for y, value in zip(target, values)), jacobian


def direction(model, x, target, weights):
    r, j = residual(model, x, target)
    a, b = (weight * ri for weight, ri in zip(weights, r))
    return tuple(a * p + b * q for p, q in zip(*j))


def advance(x, velocity, step):
    return tuple(p + step * v for p, v in zip(x, velocity))


def gd(model, target, weights, step):
    x = (0.0, 0.0, 0.0)
    for k in range(2_000_000):
        r, j = residual(model, x, target)
        if max(map(abs, r)) <= 1e-14:
            return x[2], k
        a, b = (step * weight * ri for weight, ri in zip(weights, r))
        x = tuple(p + a * v + b * w for p, v, w in zip(x, *j))
    raise RuntimeError("El residuo sin ponderar no alcanzó la tolerancia")


def flow(model, target, weights, step=0.02):
    x = (0.0, 0.0, 0.0)
    for _ in range(20_000):
        r, _ = residual(model, x, target)
        if max(map(abs, r)) <= 1e-14:
            return x[2]
        k1 = direction(model, x, target, weights)
        k2 = direction(model, advance(x, k1, step / 2), target, weights)
        k3 = direction(model, advance(x, k2, step / 2), target, weights)
        k4 = direction(model, advance(x, k3, step), target, weights)
        average = tuple((a + 2 * b + 2 * c + d) / 6 for a, b, c, d in zip(k1, k2, k3, k4))
        x = advance(x, average, step)
    raise RuntimeError("El flujo no alcanzó la tolerancia")


def solve_exact(matrix, right):
    rows = [list(map(Fraction, row)) + [Fraction(y)] for row, y in zip(matrix, right)]
    for col in range(len(rows)):
        pivot = next(i for i in range(col, len(rows)) if rows[i][col])
        rows[col], rows[pivot] = rows[pivot], rows[col]
        divisor = rows[col][col]
        rows[col] = [entry / divisor for entry in rows[col]]
        for i, row in enumerate(rows):
            if i != col:
                multiplier = row[col]
                rows[i] = [value - multiplier * entry for value, entry in zip(row, rows[col])]
    return tuple(row[-1] for row in rows)


def coefficient_gram(step, weights, rho, eta):
    # K=[[1,rho],[rho,1+rho^2]] y det(K)=1 para este modelo.
    g0 = (1 + rho**2) * eta[0] - rho * eta[1]
    g1 = eta[1] - rho * eta[0]
    a, b = step * weights[0], step * weights[0] * rho
    c, d = step * weights[1] * rho, step * weights[1] * (1 + rho**2)
    p, q, r, s = 1 - a, -b, -c, 1 - d
    matrix = (
        (1 - p**2, -2 * p * q, -q**2),
        (-p * r, 1 - p * s - q * r, -q * s),
        (-r**2, -2 * r * s, 1 - s**2),
    )
    x, z, y = solve_exact(matrix, (g0**2, g0 * g1, g1**2))
    m21 = c * x + d * z
    m22 = c * z + d * y
    return g1 * (g0 + rho * g1) - m21 - rho * m22


def effective(alpha):
    return (1 - alpha) / (2 - alpha)


def show(name, prediction, samples, power, tolerance):
    epsilon = 0.01
    observed, steps = samples(epsilon)
    observed_half, steps_half = samples(epsilon / 2)
    ratio = observed / epsilon**power
    ratio_half = observed_half / (epsilon / 2) ** power
    print(
        f"{name:28} pred={float(prediction): .8f}  "
        f"eps=.01 {ratio: .8f}  eps=.005 {ratio_half: .8f}  pasos={steps}/{steps_half}"
    )
    assert abs(ratio_half - prediction) < tolerance, name


def contrast(model, eta, weights, step, epsilon):
    target = tuple(epsilon * e for e in eta)
    weighted, k_weighted = gd(model, target, weights, step)
    baseline, k_baseline = gd(model, target, (1, 1), step)
    return weighted - baseline, max(k_weighted, k_baseline)


def main():
    epsilon = 0.25
    expected = sqrt((1 + sqrt(1 + 4 * epsilon**2)) / 2) - 1
    for c in (0.5, 2.0):
        observed = flow(separable, (0, epsilon), (1, c), step=0.01)
        print(f"C07 continuo c={c}          pred={expected: .10f}  RK4={observed: .10f}")
        assert abs(expected - observed) < 1e-8
    for alpha in (0.2, 1.0, 1.5, 1.8):
        show(
            f"C07 alpha={alpha}",
            effective(alpha),
            lambda e: gd(separable, (0, e), (1, alpha), 1),
            2,
            0.007,
        )
    for epsilon in (0.01, 0.005, 0.0025):
        observed, steps = gd(separable, (0, epsilon), (1, 2), 1)
        print(f"C07 borde, eps={epsilon:<7}  w/eps={observed / epsilon: .8f}  pasos={steps}")
    eta = (0.5, 0.5)
    c = 0.25
    step = 0.8
    show(
        "R17 conmutativo",
        (effective(step * c) - effective(step)) / 4,
        lambda e: contrast(separable, eta, (1, c), step, e),
        2,
        5e-5,
    )
    for step in (0.5, 1.0, 1.5):
        predicted = (1 - c) * (step - 1) / ((2 - step) * (c + 1 - step * c)) / 4
        show(
            f"R17 corchete h={step}",
            predicted,
            lambda e: contrast(shear, eta, (c, 1), step, e),
            2,
            5e-5,
        )
    rho, step = Fraction(1, 2), Fraction(3, 5)
    eta = (Fraction(1, 2), Fraction(-1, 2))
    for c in (Fraction(1, 5), Fraction(1, 1000)):
        weights = (1, c)
        model = lambda x: shear(x, rho=float(rho))
        predicted = coefficient_gram(step, weights, rho, eta) - coefficient_gram(
            step, (1, 1), rho, eta
        )
        show(
            f"R17 Gram c={c}",
            predicted,
            lambda e: contrast(model, eta, tuple(map(float, weights)), float(step), e),
            2,
            5e-5,
        )
    cubic = lambda x: shear(x, power=2)
    for c1, predicted in ((1, Fraction(1, 3)), (2, Fraction(8, 15))):
        show(
            f"C04 cubico c1={c1}",
            predicted,
            lambda e: (flow(cubic, (e, e), (c1, 1)), "RK4"),
            3,
            5e-5,
        )


if __name__ == "__main__":
    main()
