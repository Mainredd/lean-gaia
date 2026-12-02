#!/usr/bin/env python3
"""Cálculos reproducibles de verificación independiente para L5 (Fase IV).

Comprueba numéricamente y algebraicamente:
  (1) Fórmula de Lyapunov para Gram correlacionado K0 != I (recíproca de L1-P3 / L1-R25),
      en dimensiones n=2 y n=3, más un caso involutivo no conmutativo correlacionado.
  (2) Unificación de proyecciones Pi_obl DG = DG P en caso sobreparametrizado (D=4, d=3, n=2).
  (3) Contraste de errores/contraejemplos de F3-consolidada y V4-L5:
      - bloques diádicos contra necesidad en L1-R01;
      - contraejemplo de Astra a L2-P5.A (G(p,q,s)=(p, q+log cosh(p+s), 0));
      - contraejemplo a L2-R22 sin factibilidad y in im Z;
      - orden cuarto s^2 (G(p,q,s)=(p, q+ps, s^2)) donde DG P[V1,V2]=0 en 0 pero B_c depende de c.
  (4) GD discreto en n=1 (L5-C07): extremo continuo exacto s^2-u^2=1 (independiente de c)
      frente a sensibilidad al paso efectivo alpha = h*c in (0,2) en GD discreto
      (cambio de signo en alpha = 1; distinto del contraste normalizado de L3-R17).
  (5) Chequeo numérico de L2-R14 (constante de Lipschitz de la aplicación de Hopf = 2)
      y de L4-C74 (RLCT = 3/4 en el disco tangente con cuadratura adaptada).
  (6) Chequeo algebraico sobre polinomios cúbicos homogéneos en R^2 y R^3 para L2-C36:
      positividad definida de la forma cuadrática Delta^3(h^2) (sólo cúbicas homogéneas).
  (7) Verificación numérica de los contraejemplos locales a L2-C36:
      - testigo escalar h(y)=||y|| en R^3 frente al semigrupo global P_t h(mu);
      - testigo integrado en R^2 (h1=cos(2 theta), h2=sin(2 theta) en un disco fuera del origen).

Uso (desde investigacion_explicativa/):
  python3 L5_referee/scratch/verificacion_l5.py > L5_referee/scratch/verificacion_l5.salida.txt

Requisitos: Python 3 + NumPy. Determinista (semillas fijadas).
"""

import math
import platform
import numpy as np


def solve_lyapunov(A, Q):
    """Resuelve A X + X A^T = Q mediante suma de Kronecker."""
    n = A.shape[0]
    I = np.eye(n)
    M = np.kron(I, A) + np.kron(A, I)
    return np.linalg.solve(M, Q.reshape(-1)).reshape(n, n)


def rk4_flow(G, DG, Z, y, c, x0, T=80.0, h=0.005):
    C = np.diag(c)

    def f(x):
        return -DG(x).T @ (Z.T @ (C @ (Z @ G(x) - y)))

    x = np.array(x0, dtype=float)
    steps = int(round(T / h))
    for _ in range(steps):
        k1 = f(x)
        k2 = f(x + 0.5 * h * k1)
        k3 = f(x + 0.5 * h * k2)
        k4 = f(x + h * k3)
        x = x + (h / 6.0) * (k1 + 2.0 * k2 + 2.0 * k3 + k4)
    w = G(x)
    return x, w, float(np.linalg.norm(Z @ w - y))


def lie_bracket(DG, Z, i, j, x, d=1e-6):
    def V(k, z):
        return DG(z).T @ Z[k]

    dim = len(x)

    def jac(k):
        J = np.zeros((dim, dim))
        for m in range(dim):
            e = np.zeros(dim)
            e[m] = d
            J[:, m] = (V(k, x + e) - V(k, x - e)) / (2.0 * d)
        return J

    return jac(j) @ V(i, x) - jac(i) @ V(j, x)


def lyapunov_prediction(DG, Z, x0, c1, c2, eta):
    J_G = DG(x0)
    J = Z @ J_G
    K0 = J @ J.T
    P = np.eye(len(x0)) - J.T @ np.linalg.solve(K0, J)
    gamma = np.linalg.solve(K0, eta)

    def M_mat(c):
        A = np.diag(c) @ K0
        X = solve_lyapunov(A, np.outer(gamma, gamma))
        return A @ X

    dM = M_mat(c1) - M_mat(c2)
    n = len(eta)
    out = np.zeros(J_G.shape[0])
    for k in range(n):
        for j in range(k + 1, n):
            br = lie_bracket(DG, Z, k, j, x0)
            out += dM[k, j] * (J_G @ (P @ br))
    return out


def test_1_lyapunov_correlated():
    print("== 1. Fórmula de Lyapunov con Gram correlacionado (L1-P3 / L5) ==")

    def G(x):
        return np.array([
            x[0] + 0.3 * x[1] ** 2,
            x[1] + 0.2 * x[0] * x[2],
            x[2] + 0.5 * x[0] * x[1] + 0.1 * x[0] ** 3,
        ])

    def DG(x):
        return np.array([
            [1.0, 0.6 * x[1], 0.0],
            [0.2 * x[2], 1.0, 0.2 * x[0]],
            [0.5 * x[1] + 0.3 * x[0] ** 2, 0.5 * x[0], 1.0],
        ])

    Z = np.array([[1.0, 0.4, 0.2], [0.3, 0.9, -0.5]])
    x0 = np.array([0.2, -0.3, 0.1])
    eta = np.array([0.7, -1.1])
    c1, c2 = np.array([2.0, 1.0]), np.array([1.0, 1.0])
    K0 = (Z @ DG(x0)) @ (Z @ DG(x0)).T
    pred = lyapunov_prediction(DG, Z, x0, c1, c2, eta)
    print(f"  1a (n=2, d=3, no involutivo) K0 off-diag={K0[0,1]:.4f}, pred={np.round(pred, 6)}")
    for eps in (0.04, 0.02, 0.01):
        y = Z @ G(x0) + eps * eta
        _, w1, r1 = rk4_flow(G, DG, Z, y, c1, x0, T=80.0, h=0.005)
        _, w2, r2 = rk4_flow(G, DG, Z, y, c2, x0, T=80.0, h=0.005)
        obs = (w1 - w2) / eps ** 2
        print(f"     eps={eps:.2f}: err_norm={np.linalg.norm(obs - pred):.3e}  res={max(r1, r2):.1e}")

    def G4(x):
        return np.array([
            x[0] + 0.2 * x[1] ** 2,
            x[1] + 0.3 * x[0] * x[2],
            x[2] + 0.4 * x[1] * x[3],
            x[3] + 0.5 * x[0] * x[1] - 0.2 * x[2] ** 2,
        ])

    def DG4(x):
        return np.array([
            [1.0, 0.4 * x[1], 0.0, 0.0],
            [0.3 * x[2], 1.0, 0.3 * x[0], 0.0],
            [0.0, 0.4 * x[3], 1.0, 0.4 * x[1]],
            [0.5 * x[1], 0.5 * x[0], -0.4 * x[2], 1.0],
        ])

    Z4 = np.array([
        [1.0, 0.3, -0.2, 0.1],
        [-0.2, 1.0, 0.4, 0.2],
        [0.1, -0.3, 1.0, 0.5],
    ])
    x0_4 = np.array([0.1, -0.2, 0.15, -0.1])
    eta4 = np.array([0.6, -0.8, 0.9])
    c1_4, c2_4 = np.array([2.0, 1.0, 1.0]), np.array([1.0, 1.0, 1.0])
    pred4 = lyapunov_prediction(DG4, Z4, x0_4, c1_4, c2_4, eta4)
    print(f"  1b (n=3, d=4, no involutivo) pred={np.round(pred4, 6)}")
    for eps in (0.04, 0.02, 0.01):
        y = Z4 @ G4(x0_4) + eps * eta4
        _, w1, r1 = rk4_flow(G4, DG4, Z4, y, c1_4, x0_4, T=80.0, h=0.005)
        _, w2, r2 = rk4_flow(G4, DG4, Z4, y, c2_4, x0_4, T=80.0, h=0.005)
        obs = (w1 - w2) / eps ** 2
        print(f"     eps={eps:.2f}: err_norm={np.linalg.norm(obs - pred4):.3e}  res={max(r1, r2):.1e}")

    def Gs(x):
        return np.array([x[0], x[1] + 0.5 * x[0] ** 2, x[2]])

    def DGs(x):
        return np.array([[1.0, 0.0, 0.0], [x[0], 1.0, 0.0], [0.0, 0.0, 1.0]])

    Zs = np.array([[1.0, 0.5, 0.0], [0.4, 1.0, 0.0]])
    x0s = np.array([0.3, -0.2, 0.7])
    pred_s = lyapunov_prediction(DGs, Zs, x0s, np.array([3.0, 1.0]), np.array([1.0, 1.0]), np.array([1.0, -0.5]))
    y = Zs @ Gs(x0s) + 0.05 * np.array([1.0, -0.5])
    _, w1, r1 = rk4_flow(Gs, DGs, Zs, y, np.array([3.0, 1.0]), x0s, T=120.0, h=0.005)
    _, w2, r2 = rk4_flow(Gs, DGs, Zs, y, np.array([1.0, 1.0]), x0s, T=120.0, h=0.005)
    print(f"  1c (involutivo no conmutativo, K0!=I): |pred|={np.linalg.norm(pred_s):.2e}  "
          f"|w1-w2|={np.linalg.norm(w1-w2):.2e}  res={max(r1, r2):.1e}")


def test_2_overparam_projection():
    print("\n== 2. Unificación de proyecciones en D=4 > d=3, n=2 ==")

    def G(x):
        return np.array([
            x[0] + 0.4 * x[3],
            x[1] + 0.3 * x[0] * x[3],
            x[2] + 0.6 * x[0] * x[1] + 0.2 * x[3] ** 2,
        ])

    def DG(x):
        return np.array([
            [1.0, 0.0, 0.0, 0.4],
            [0.3 * x[3], 1.0, 0.0, 0.3 * x[0]],
            [0.6 * x[1], 0.6 * x[0], 1.0, 0.4 * x[3]],
        ])

    Z = np.array([[1.0, 0.2, -0.3], [0.1, -0.4, 1.0]])
    x0 = np.array([0.2, -0.1, 0.3, 0.4])
    J_G = DG(x0)
    P0 = J_G @ J_G.T
    J = Z @ J_G
    K0 = J @ J.T
    P_param = np.eye(4) - J.T @ np.linalg.solve(K0, J)
    Pi_obl = np.eye(3) - P0 @ Z.T @ np.linalg.solve(Z @ P0 @ Z.T, Z)
    ident_err = np.linalg.norm(Pi_obl @ J_G - J_G @ P_param)
    print(f"  ||Pi_obl DG - DG P_param|| = {ident_err:.2e}")
    eta = np.array([0.8, 0.6])
    c1, c2 = np.array([2.5, 1.0]), np.array([1.0, 1.0])
    pred = lyapunov_prediction(DG, Z, x0, c1, c2, eta)
    for eps in (0.04, 0.02, 0.01):
        y = Z @ G(x0) + eps * eta
        _, w1, r1 = rk4_flow(G, DG, Z, y, c1, x0, T=80.0, h=0.005)
        _, w2, r2 = rk4_flow(G, DG, Z, y, c2, x0, T=80.0, h=0.005)
        obs = (w1 - w2) / eps ** 2
        print(f"  eps={eps:.2f}: err_norm={np.linalg.norm(obs - pred):.3e}  res={max(r1, r2):.1e}")


def test_3_f3_consolidada_checks():
    print("\n== 3. Comprobación de errores y contraejemplos de F3-consolidada ==")

    def is_active(i):
        j = 0
        while 4 ** j <= i:
            if 4 ** j <= i < 2 * 4 ** j:
                return True
            j += 1
        return False

    min_ratio = min(sum(is_active(i) for i in range(1, t + 1)) / t for t in range(1, 2000))
    win_prob = sum(2.0 ** (-i) for i in range(2 * 4 ** 3, 2 * 4 ** 3 + 10))
    print(f"  3a (L1-R01): min(#activos/t, t<2000)={min_ratio:.6f} (exacto 1/3); "
          f"prob ventana m=10 en j=3 (i>=128): {win_prob:.3e}")

    def Ga(x):
        return np.array([x[0], x[1] + math.log(math.cosh(x[0] + x[2])), 0.0])

    def DGa(x):
        t = math.tanh(x[0] + x[2])
        return np.array([[1.0, 0.0, 0.0], [t, 1.0, t], [0.0, 0.0, 0.0]])

    Za = np.array([[1.0, 0.0, 0.0], [0.0, 1.0, 0.0]])
    x0 = np.array([0.3, -0.2, 0.5])
    y = np.array([1.1, -0.7])
    x1, w1, r1 = rk4_flow(Ga, DGa, Za, y, np.array([1.0, 1.0]), x0, T=120.0, h=0.005)
    x2, w2, r2 = rk4_flow(Ga, DGa, Za, y, np.array([4.0, 0.5]), x0, T=120.0, h=0.005)
    J_a = Za @ DGa(x0)
    lam_min = np.linalg.eigvalsh(J_a @ J_a.T)[0]
    br_a = lie_bracket(DGa, Za, 0, 1, x0)
    P_a = np.eye(3) - J_a.T @ np.linalg.solve(J_a @ J_a.T, J_a)
    print(f"  3b (P5.A Astra): lam_min(Gram)={lam_min:.4f}, ||P[V1,V2]||={np.linalg.norm(P_a @ br_a):.4f}, "
          f"||DG P[V1,V2]||={np.linalg.norm(DGa(x0) @ P_a @ br_a):.2e}")
    print(f"     ||x_inf(c1)-x_inf(c2)||={np.linalg.norm(x1-x2):.4f}, ||G(x1)-G(x2)||={np.linalg.norm(w1-w2):.2e} (res={max(r1,r2):.1e})")

    Z_inf = np.array([[1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [1.0, 0.0, 0.0]])
    y_inf = np.array([0.0, 0.0, 1.0])
    def G3(x): return np.array([x[0], x[1], x[2] + x[0] * x[1]])
    def DG3(x): return np.array([[1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [x[1], x[0], 1.0]])
    _, wa, _ = rk4_flow(G3, DG3, Z_inf, y_inf, np.array([1.0, 1.0, 1.0]), np.zeros(3), T=60.0, h=0.005)
    _, wb, _ = rk4_flow(G3, DG3, Z_inf, y_inf, np.array([1.0, 1.0, 3.0]), np.zeros(3), T=60.0, h=0.005)
    print(f"  3c (L2-R22 infactible): w1(1,1,1)={wa[0]:.6f} (0.5), w1(1,1,3)={wb[0]:.6f} (0.75)")

    def Gs2(x): return np.array([x[0], x[1] + x[0] * x[2], x[2] ** 2])
    def DGs2(x): return np.array([[1.0, 0.0, 0.0], [x[2], 1.0, x[0]], [0.0, 0.0, 2.0 * x[2]]])
    Zs2 = np.array([[1.0, 0.0, 0.0], [0.0, 1.0, 0.0]])
    eps_s2 = 0.02
    x0_s2 = np.zeros(3)
    J_s2 = Zs2 @ DGs2(x0_s2)
    P_s2 = np.eye(3) - J_s2.T @ np.linalg.solve(J_s2 @ J_s2.T, J_s2)
    br_s2 = lie_bracket(DGs2, Zs2, 0, 1, x0_s2)
    _, ws1, _ = rk4_flow(Gs2, DGs2, Zs2, np.array([eps_s2, eps_s2]), np.array([1.0, 1.0]), x0_s2, T=80.0, h=0.005)
    _, ws2, _ = rk4_flow(Gs2, DGs2, Zs2, np.array([eps_s2, eps_s2]), np.array([2.0, 1.0]), x0_s2, T=80.0, h=0.005)
    print(f"  3d (orden 4, s^2 en 0): ||DG P[V1,V2]||={np.linalg.norm(DGs2(x0_s2) @ P_s2 @ br_s2):.2e}, "
          f"G3(1,1)/eps^4={ws1[2]/eps_s2**4:.6f} (1/4=0.25), G3(2,1)/eps^4={ws2[2]/eps_s2**4:.6f} (4/9=0.444444)")


def test_4_discrete_gd_breaks_involutivity():
    print("\n== 4. GD discreto vs flujo continuo en n=1 (L5-C07, paso efectivo alpha=h*c) ==")
    def G1(x): return np.array([x[0] * (1.0 + x[1]), x[1]])
    def DG1(x): return np.array([[1.0 + x[1], x[0]], [0.0, 1.0]])
    Z1 = np.array([[1.0, 0.0]])
    for eps_c in (0.5, 0.004):
        s_exact = math.sqrt(0.5 * (1.0 + math.sqrt(1.0 + 4.0 * eps_c ** 2)))
        x2_exact = s_exact - 1.0
        _, wc1, r1 = rk4_flow(G1, DG1, Z1, np.array([eps_c]), np.array([0.5]), np.zeros(2), T=80.0, h=0.005)
        _, wc2, r2 = rk4_flow(G1, DG1, Z1, np.array([eps_c]), np.array([1.0]), np.zeros(2), T=80.0, h=0.005)
        print(f"  continuo eps={eps_c:5.3f}: exacto={x2_exact:.10f}, "
              f"RK4(c=0.5)={wc1[1]:.10f}, RK4(c=1.0)={wc2[1]:.10f}, res={max(r1, r2):.1e}")
    eps = 0.004
    for h in (0.1, 0.5, 1.0, 1.5):
        vals = []
        for c in (0.5, 1.0):
            x = np.zeros(2)
            for _ in range(12000):
                r = eps - (x[0] + x[0] * x[1])
                x = x + h * c * r * np.array([1.0 + x[1], x[0]])
            pred = (1.0 - h * c) / (2.0 - h * c)
            vals.append((c, x[1] / eps ** 2, pred))
        print(f"  discreto n=1 h={h:3.1f}: c=0.5 -> {vals[0][1]:+.6f} (pred {vals[0][2]:+.6f}) | "
              f"c=1.0 -> {vals[1][1]:+.6f} (pred {vals[1][2]:+.6f}) | diff={vals[1][1]-vals[0][1]:+.6f}")


def test_5_hopf_and_rlct_checks():
    print("\n== 5. Chequeo de constante de Lipschitz de Hopf (L2-R14) y disco de L4-C74 ==")
    rng = np.random.default_rng(20261127)
    U = rng.standard_normal((2000, 4))
    U /= np.linalg.norm(U, axis=1, keepdims=True)

    def hopf(u):
        a, b, c, d = u[:, 0], u[:, 1], u[:, 2], u[:, 3]
        return np.stack([2 * (a * c + b * d), 2 * (b * c - a * d), a ** 2 + b ** 2 - c ** 2 - d ** 2], axis=1)

    H = hopf(U)
    max_lip = 0.0
    for i in range(400):
        du = np.linalg.norm(U[i + 1:] - U[i], axis=1)
        dh = np.linalg.norm(H[i + 1:] - H[i], axis=1)
        max_lip = max(max_lip, float(np.max(dh / du)))
    print(f"  Hopf Lip empírico (muestra 2000 pts S^3): {max_lip:.6f} (exacto en T S^3 = 2.0)")

    # Cuadratura adaptada en u = t^p con p = 3 - 4s > 0 => t = u^{1/p}, dt = (1/p) u^{1/p - 1} du
    for s in (0.5, 0.7, 0.74):
        val_exact = 8.0 * (2.0 ** (-2 * s)) * math.gamma(1.5 - 2 * s) * math.gamma(1.5) / math.gamma(3.0 - 2 * s)
        p = 3.0 - 4.0 * s
        umax = (0.5 * math.pi) ** p
        us = (np.arange(10000) + 0.5) * (umax / 10000)
        du = umax / 10000
        ts = us ** (1.0 / p)
        # (sin t)^{2-4s} * (1/p) u^{1/p - 1} = (sin t / t)^{2-4s} / p
        integrand = 16.0 * (2.0 ** (-2 * s)) * ((np.sin(ts) / ts) ** (2.0 - 4.0 * s)) * (np.cos(ts) ** 2) / p
        val_num = float(np.sum(integrand) * du)
        print(f"  L4-C74 s={s:.2f}: exacta(Beta)={val_exact:.6f}, cuadratura_adaptada={val_num:.6f}")


def test_6_biharmonic_cubics():
    print("\n== 6. Chequeo algebraico de L2-C36: Delta^3(h^2) para cúbicas homogéneas en R^2 y R^3 ==")
    for n in (2, 3):
        monoms = []
        if n == 2:
            for a in range(4):
                monoms.append((a, 3 - a))
        else:
            for a in range(4):
                for b in range(4 - a):
                    monoms.append((a, b, 3 - a - b))

        def delta3_monom(alpha):
            if any(a % 2 != 0 for a in alpha):
                return 0.0
            p = [a // 2 for a in alpha]
            if sum(p) != 3:
                return 0.0
            coeff = math.factorial(3)
            val = 1
            for pi, ai in zip(p, alpha):
                coeff //= math.factorial(pi)
                val *= math.factorial(ai)
            return float(coeff * val)

        m = len(monoms)
        Q = np.zeros((m, m))
        for i, a in enumerate(monoms):
            for j, b in enumerate(monoms):
                prod = tuple(ai + bi for ai, bi in zip(a, b))
                Q[i, j] = delta3_monom(prod)
        eigs = np.linalg.eigvalsh(Q)
        print(f"  n={n} ({m} monomios cúbicos): min_eig(Delta^3(h^2)) = {eigs[0]:.2f}, max_eig = {eigs[-1]:.2f}")


def test_7_p1a_counterexample_and_global():
    print("\n== 7. L2-C36 (P1.A): contraejemplo local h(y)=||y|| en R^3 vs semigrupo global P_t ==")
    # En R^3, para h(y)=||y||, E[||mu + sqrt(t) Z||] tiene fórmula cerrada en r = ||mu||:
    # Sea s = sqrt(t), alpha = r/s. E[||mu + s Z||] = s * [sqrt(2/pi)*exp(-alpha^2/2) + (alpha + 1/alpha)*erf(alpha/sqrt(2))]
    # Derivada segunda en t es estrictamente negativa (>0? veamos) por la delta en 0:
    def Pt_norm3(r, t):
        s = math.sqrt(t)
        a = r / s
        return s * (math.sqrt(2.0 / math.pi) * math.exp(-0.5 * a * a) + (a + 1.0 / a) * math.erf(a / math.sqrt(2.0)))

    r = 1.5
    # Comparar P_t h(r) con la recta h(r) + (t/2) Delta h(r) = r + t/r:
    for t in (0.1, 0.5, 1.0, 2.0):
        val = Pt_norm3(r, t)
        lin = r + t / r
        print(f"  r={r}, t={t:3.1f}: P_t||y||(r)={val:.10f}, r+t/r={lin:.10f}, diff={val - lin:+.3e}")
    # Chequeo por diferencias finitas de orden 2 (d=1e-4) de Delta(||y||)=2/||y|| y Delta(2/||y||)=0:
    y0 = np.array([1.2, -0.7, 0.6])
    d = 1e-4

    def lap3(fn, y):
        acc = -6.0 * fn(y)
        for i in range(3):
            e = np.zeros(3)
            e[i] = d
            acc += fn(y + e) + fn(y - e)
        return acc / (d * d)

    r0 = float(np.linalg.norm(y0))
    lap_norm = lap3(lambda z: float(np.linalg.norm(z)), y0)
    lap_inv = lap3(lambda z: 2.0 / float(np.linalg.norm(z)), y0)
    lap_sq = lap3(lambda z: float(np.dot(z, z)), y0)
    print(f"  En y0={y0}: |Delta(||y||)-2/||y|||={abs(lap_norm - 2.0/r0):.2e}, "
          f"|Delta(2/||y||)|={abs(lap_inv):.2e}, |Delta(||y||^2)-6|={abs(lap_sq - 6.0):.2e}")

    # Testigo integrado en R^2 (disco fuera del origen): h1=cos(2 theta), h2=sin(2 theta)
    def lap2(fn, y):
        acc = -4.0 * fn(y)
        for i in range(2):
            e = np.zeros(2)
            e[i] = d
            acc += fn(y + e) + fn(y - e)
        return acc / (d * d)

    y2 = np.array([2.1, 0.4])
    r2_sq = float(np.dot(y2, y2))
    h1 = lambda z: math.cos(2.0 * math.atan2(z[1], z[0]))
    h2 = lambda z: math.sin(2.0 * math.atan2(z[1], z[0]))
    lap_h1 = lap2(h1, y2)
    lap2_h1 = lap2(lambda z: -4.0 * h1(z) / float(np.dot(z, z)), y2)
    lap_h2 = lap2(h2, y2)
    lap2_h2 = lap2(lambda z: -4.0 * h2(z) / float(np.dot(z, z)), y2)
    m2_val = 0.5 * (h1(y2) ** 2 + h2(y2) ** 2)
    print(f"  R^2 integrado en y2={y2}: |Delta(h1)+4r^-2 h1|={abs(lap_h1 + 4.0*h1(y2)/r2_sq):.2e}, "
          f"|Delta^2(h1)|={abs(lap2_h1):.2e}, |Delta(h2)+4r^-2 h2|={abs(lap_h2 + 4.0*h2(y2)/r2_sq):.2e}, "
          f"|Delta^2(h2)|={abs(lap2_h2):.2e}, m2={m2_val:.6f}")


if __name__ == "__main__":
    print(f"Python {platform.python_version()}, NumPy {np.__version__}")
    test_1_lyapunov_correlated()
    test_2_overparam_projection()
    test_3_f3_consolidada_checks()
    test_4_discrete_gd_breaks_involutivity()
    test_5_hopf_and_rlct_checks()
    test_6_biharmonic_cubics()
    test_7_p1a_counterexample_and_global()
