#!/usr/bin/env python3
"""Cálculo de control (no demostración) para la revisión de L4, Fase III.

Pregunta: en la parametrización G(x) = (x1, x2, x3 + x1 x2) del ejemplo P2.8(b)
de L2 (y en dos variantes), ¿cómo depende el límite del flujo de gradiente de
la pérdida cuadrática ponderada de los pesos c? Se contrasta con
  (E1) la fórmula w2(c) = eps^2 a b c/(1+c) de L2-C43 (demostrada en L4-R08);
  (E2) la fórmula conjetural L2-C45 (P2.B) cuando I_y es un punto (n = d) y
       cuando sobra una coordenada inerte (d = 4, n = 3): L4-R09;
  (E3) la versión proyectada de P2.B (L4-R10) con inicialización x0 != 0,
       donde la proyección ortogonal y la oblicua (métrica P) difieren.

Uso:  python3 sesgo_ponderacion.py > sesgo_ponderacion.salida.txt
Sólo usa numpy. Determinista (la semilla de E3 está fijada).
Integrador: Runge-Kutta 4 de paso fijo h hasta tiempo T (ver cada bloque).
"""

import numpy as np

np.set_printoptions(precision=6, suppress=False)


def G3(x):
    return np.array([x[0], x[1], x[2] + x[0] * x[1]])


def DG3(x):
    return np.array([[1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [x[1], x[0], 1.0]])


def G4(x):
    return np.array([x[0], x[1], x[2] + x[0] * x[1], x[3]])


def DG4(x):
    J = np.eye(4)
    J[2, 0], J[2, 1] = x[1], x[0]
    return J


def flujo(G, DG, Z, y, c, x0, h=0.01, T=60.0):
    """RK4 para x' = -DG(x)^T Z^T C (Z G(x) - y). Devuelve G(x(T)) y el residuo."""
    C = np.diag(c)

    def f(x):
        return -DG(x).T @ (Z.T @ (C @ (Z @ G(x) - y)))

    x = np.array(x0, dtype=float)
    for _ in range(int(round(T / h))):
        k1 = f(x)
        k2 = f(x + 0.5 * h * k1)
        k3 = f(x + 0.5 * h * k2)
        k4 = f(x + h * k3)
        x = x + (h / 6.0) * (k1 + 2 * k2 + 2 * k3 + k4)
    w = G(x)
    return w, np.linalg.norm(Z @ w - y)


def corchete(V, i, j, x, d=1e-6):
    """[V_i, V_j](x) = DV_j(x) V_i(x) - DV_i(x) V_j(x), con diferencias centrales."""
    n = len(x)

    def jac(k):
        J = np.zeros((n, n))
        for m in range(n):
            e = np.zeros(n)
            e[m] = d
            J[:, m] = (V(k, x + e) - V(k, x - e)) / (2 * d)
        return J

    return jac(j) @ V(i, x) - jac(i) @ V(j, x)


def bloque_E1():
    print("== E1: ejemplo de L2 (z1 = e1, z3 = e3, x0 = 0, pesos (c, 1))")
    print("   w2 = coordenada libre del límite; predicción eps^2 a b c/(1+c)")
    Z = np.array([[1.0, 0, 0], [0, 0, 1.0]])
    for (a, b) in [(1.0, 1.0), (1.0, -2.0)]:
        for eps in [0.2, 0.1, 0.05]:
            for c in [0.5, 1.0, 2.0, 4.0]:
                y = eps * np.array([a, b])
                w, res = flujo(G3, DG3, Z, y, np.array([c, 1.0]), np.zeros(3),
                               h=0.005, T=80.0 / min(c, 1.0))
                pred = eps**2 * a * b * c / (1 + c)
                print(f"   a={a:+.0f} b={b:+.0f} eps={eps:.3f} c={c:.1f}  w2={w[1]:+.6e}"
                      f"  pred={pred:+.6e}  (w2-pred)/eps^3={(w[1]-pred)/eps**3:+.4f}"
                      f"  residuo={res:.1e}")


def P2B(Vs, DGx0, eta, c, x0):
    """Parte dependiente de los pesos según L2-C45 (sin proyectar)."""
    out = np.zeros(DGx0.shape[0])
    n = len(eta)
    for i in range(n):
        for j in range(i + 1, n):
            out += 0.5 * eta[i] * eta[j] * (c[i] - c[j]) / (c[i] + c[j]) * (DGx0 @ corchete(Vs, i, j, x0))
    return out


def bloque_E2():
    print("== E2: P2.B cuando el conjunto de interpolantes no deja libre la dirección del corchete")
    eps = 0.05
    for nombre, G, DG, Z, eta in [
        ("d=n=3, Z=I", G3, DG3, np.eye(3), np.array([1.0, 0.0, 1.0])),
        ("d=n=3, Z=I", G3, DG3, np.eye(3), np.array([1.0, 1.0, 1.0])),
        ("d=4, n=3, Z=[e1;e2;e3]", G4, DG4, np.eye(4)[:3], np.array([1.0, 1.0, 1.0])),
    ]:
        D = Z.shape[1]
        x0 = np.zeros(D)
        Vs = lambda k, x, Z=Z, DG=DG: DG(x).T @ Z[k]
        y = Z @ G(x0) + eps * eta
        c1, c2 = np.array([2.0, 1.0, 1.0]), np.array([1.0, 1.0, 2.0])
        wa, ra = flujo(G, DG, Z, y, c1, x0, h=0.005, T=80.0)
        wb, rb = flujo(G, DG, Z, y, c2, x0, h=0.005, T=80.0)
        pa = P2B(Vs, DG(x0), eta, c1, x0)
        pb = P2B(Vs, DG(x0), eta, c2, x0)
        print(f"   {nombre}, eta={eta}:")
        print(f"     B(c1)-B(c2) medido   = {wa - wb}   (residuos {ra:.1e}, {rb:.1e})")
        print(f"     P2.B predice         = {pa - pb}")


def bloque_E3():
    print("== E3: versión proyectada de P2.B con x0 != 0 (proyección ortogonal frente a oblicua)")
    rng = np.random.default_rng(20261127)
    x0 = np.array([0.6, -0.4, 0.2])
    J0 = DG3(x0)
    P0 = J0 @ J0.T
    Q, _ = np.linalg.qr(rng.standard_normal((3, 2)))
    q = Q.T  # filas ortonormales: V_i(x0) = q_i
    Z = np.linalg.solve(J0.T, q.T).T  # z_i = J0^{-T} q_i  =>  J0^T z_i = q_i
    Vs = lambda k, x: DG3(x).T @ Z[k]
    eta = np.array([1.0, 1.0])
    Pi_ort = np.eye(3) - Z.T @ np.linalg.solve(Z @ Z.T, Z)
    Pi_obl = np.eye(3) - P0 @ Z.T @ np.linalg.solve(Z @ P0 @ Z.T, Z)
    cs = [np.array([1.0, 1.0]), np.array([3.0, 1.0]), np.array([1.0, 3.0])]
    for eps in [0.08, 0.04, 0.02]:
        y = Z @ G3(x0) + eps * eta
        Ws = [flujo(G3, DG3, Z, y, c, x0, h=0.005, T=80.0)[0] for c in cs]
        for k in (1, 2):
            med = (Ws[k] - Ws[0]) / eps**2
            # P2B devuelve el coeficiente de eps^2 (eta sin escalar)
            p = P2B(Vs, J0, eta, cs[k], x0) - P2B(Vs, J0, eta, cs[0], x0)
            ortn = np.max(np.abs(np.array([Vs(i, x0) for i in range(2)]) @ np.array([Vs(i, x0) for i in range(2)]).T - np.eye(2)))
            print(f"   eps={eps:.2f} c={cs[k]}: medido/eps^2 = {med}   (desvío de ortonormalidad {ortn:.1e})")
            print(f"        sin proyectar = {p}")
            print(f"        Pi ortogonal  = {Pi_ort @ p}")
            print(f"        Pi oblicua(P) = {Pi_obl @ p}")


if __name__ == "__main__":
    print("numpy", np.__version__)
    bloque_E1()
    bloque_E2()
    bloque_E3()
