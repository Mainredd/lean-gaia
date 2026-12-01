"""Auditoría PROG-01: ejemplos independientes para L3-C11 y C19."""

from fractions import Fraction

import numpy as np
from scipy.integrate import quad_vec
from scipy.optimize import minimize, nnls


def check_dictionary_example():
    a = np.array([1, 0, 1])
    b = np.array([1, 2, 0])
    c = np.array([1, -2, 0])
    target = np.array([1, 0, 0])

    def single_risk(direction):
        return 1 - Fraction(int(direction @ target) ** 2, int(direction @ direction))

    def pair_risk(left, right):
        kernel = np.cross(left, right)
        return Fraction(int(kernel @ target) ** 2, int(kernel @ kernel))

    assert [single_risk(direction) for direction in (a, b, c)] == [
        Fraction(1, 2), Fraction(4, 5), Fraction(4, 5)
    ]
    residual = [pair_risk(a, b), pair_risk(a, c), pair_risk(b, c)]
    assert residual == [Fraction(4, 9), Fraction(4, 9), 0]
    print("C11: residuals after pairs", [str(value) for value in residual])


def check_intermediate_speed():
    lower_spectrum, upper_spectrum = 0.5, 3.5
    eigenvalues = np.array([1.0, 3.0])
    horizon, speed = 1.0, 0.6
    nodes = np.linspace(0, horizon, 9)
    step = nodes[1] - nodes[0]
    spectral_radius = np.sqrt((eigenvalues - lower_spectrum)
                              * (upper_spectrum - eigenvalues))
    midpoint = (lower_spectrum + upper_spectrum) / 2
    origin = np.tile([0.0, 0.0, midpoint], (len(nodes), 1))

    def node_weights(time):
        return np.maximum(1 - abs(time - nodes) / step, 0)

    weights, _ = quad_vec(
        lambda time: np.outer(node_weights(time), np.exp(-eigenvalues * time)),
        0, horizon, points=nodes
    )
    objective = np.column_stack([weights, np.zeros(len(nodes))]).ravel()

    max_change = speed * step

    def constraints(flat):
        values = flat.reshape(-1, 3)
        cross, scalar = values[:, :2], values[:, 2]
        cross_change = np.diff(cross, axis=0)
        scalar_change = np.diff(scalar)
        cross_change_square = np.sum(cross_change ** 2, axis=1)
        return np.concatenate([
            scalar - lower_spectrum - (cross ** 2) @ (1 / (eigenvalues - lower_spectrum)),
            upper_spectrum - scalar - (cross ** 2) @ (1 / (upper_spectrum - eigenvalues)),
            max_change * (max_change + scalar_change) - cross_change_square,
            max_change * (max_change - scalar_change) - cross_change_square,
        ])

    fit = minimize(lambda x: -objective @ x, origin.ravel(),
                   jac=lambda x: -objective, constraints={"type": "ineq", "fun": constraints},
                   method="SLSQP", options={"ftol": 1e-12, "maxiter": 500})
    assert fit.success, fit.message
    candidate = origin.ravel() + (1 - 1e-6) * (fit.x - origin.ravel())
    assert constraints(candidate).min() > 1e-10

    # The constraints are quadratic. A symmetric difference gives their derivative
    # up to floating-point roundoff. The supporting hyperplane yields an upper bound
    # using any nonnegative dual multipliers, even if the optimizer stopped early.
    basis = np.eye(candidate.size) * 0.01
    jacobian = np.column_stack([
        (constraints(fit.x + direction) - constraints(fit.x - direction)) / 0.02
        for direction in basis
    ])
    active = constraints(fit.x) < 1e-7
    dual = np.zeros(len(active))
    dual[active], _ = nnls(jacobian[active].T, -objective)
    lagrangian = objective @ fit.x + dual @ constraints(fit.x)
    gradient = objective + dual @ jacobian
    cross_bounds = np.tile([spectral_radius[0], spectral_radius[1], 0.0], len(nodes))
    radius = cross_bounds + abs(fit.x)
    radius[2::3] = np.maximum(abs(fit.x[2::3] - lower_spectrum),
                             abs(fit.x[2::3] - upper_spectrum))
    mesh_upper = lagrangian + abs(gradient) @ radius
    quadrature_margin = 1e-8
    mesh_lower = objective @ candidate - quadrature_margin
    mesh_upper += quadrature_margin
    discretization = speed * step * np.sqrt(2) * (
        1 - np.exp(-lower_spectrum * horizon)
    ) / (2 * lower_spectrum)
    constant = np.linalg.norm(spectral_radius * (1 - np.exp(-eigenvalues)) / eigenvalues)
    unrestricted, _ = quad_vec(
        lambda time: np.linalg.norm(spectral_radius * np.exp(-eigenvalues * time)), 0, horizon
    )
    assert constant < mesh_lower <= mesh_upper < unrestricted
    print(f"C19: constant={constant:.9f}, unrestricted={unrestricted:.9f}")
    print(f"C19: mesh objective bounds [{mesh_lower:.9f}, {mesh_upper:.9f}] (floating point)")
    print(f"C19: a priori discretization bound {discretization:.9f}")


if __name__ == "__main__":
    check_dictionary_example()
    check_intermediate_speed()
