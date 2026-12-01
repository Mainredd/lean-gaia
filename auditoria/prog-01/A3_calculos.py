from fractions import Fraction
from math import fsum


def multiply(left, right):
    product = [0] * (len(left) + len(right) - 1)
    for i, a in enumerate(left):
        for j, b in enumerate(right):
            product[i + j] += a * b
    return product


def derivative(coefficients):
    return [i * coefficient for i, coefficient in enumerate(coefficients) if i]


def evaluate(coefficients, x):
    value = 0.0
    for coefficient in reversed(coefficients):
        value = value * x + coefficient
    return value


def simpson(function, intervals=10_000):
    step = 1.0 / intervals
    interior = fsum((4 if i % 2 else 2) * function(i * step)
                    for i in range(1, intervals))
    return (function(0.0) + interior + function(1.0)) * step / 3


def main():
    # F(x) = x^4 (x - 1)^2.
    first = derivative([0, 0, 0, 0, 1, -2, 1])
    second = derivative(first)
    integrand = multiply(first, multiply(second, second))
    integral = sum(Fraction(value, i + 1) for i, value in enumerate(integrand))
    assert integral == Fraction(-8, 1155)
    print(f"Integral exacta de F' (F'')^2: {integral}")

    # Los dos órdenes inferiores se anulan por los valores de F y F' en los extremos.
    # Se integra directamente la brecha dividida por κ^3 para evitar cancelación.
    for kappa in (1e-4, 1e-5, 1e-6, 1e-8):
        def normalized_integrand(x):
            second_value = evaluate(second, x)
            return evaluate(first, x) * second_value ** 2 / (1 + kappa * second_value)

        gap = simpson(normalized_integrand)
        assert gap < 0
        print(f"kappa={kappa:g}, brecha/kappa^3={gap:.12f}")


if __name__ == "__main__":
    main()
