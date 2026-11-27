"""C6. ¿Que optimizadores conmutan con que reparametrizaciones?  (Primera evidencia
para la direccion D2.)

En Para, una reparametrizacion f : Q -> P es una 2-celda.  Un optimizador
'conmuta con f' si dar un paso en Q y volver por f da lo mismo que dar el paso
en P.  Se prueba, con aritmetica exacta, en regresion lineal con dos parametros:
    I(p, a) = p1*a1 + p2*a2,  error cuadratico,  un dato (a, b).
Optimizadores: gradiente (SGD), signo del gradiente (signSGD, el limite de Adam
sin memoria) y Gauss-Newton (= gradiente natural para ruido gaussiano), este
ultimo con un pequeno amortiguamiento lambda*I (Levenberg-Marquardt) para que
J^T J sea invertible con un solo dato; se usan dos datos para no necesitarlo.
Reparametrizaciones: rotacion (isometria), escala diagonal positiva, y una
lineal general.
"""
from fractions import Fraction as F

data = [((F(3), F(1)), F(5)), ((F(1), F(2)), F(-1))]
eps = F(1, 10)


def matvec(M, v):
    return [sum(M[i][j] * v[j] for j in range(2)) for i in range(2)]


def transpose(M):
    return [[M[j][i] for j in range(2)] for i in range(2)]


def inv2(M):
    a, b, c, d = M[0][0], M[0][1], M[1][0], M[1][1]
    det = a * d - b * c
    return [[d / det, -b / det], [-c / det, a / det]]


def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]


def grad_and_jac(p, A):
    """Modelo en coordenadas q con p = A q.  Devuelve grad_q y J_q (filas = datos)."""
    # Jacobiano respecto de p: filas a; respecto de q: a^T A
    J = [[sum(a[k] * A[k][j] for k in range(2)) for j in range(2)] for a, _ in data]
    pq = p
    r = [sum(a[k] * pq[k] for k in range(2)) - b for a, b in data]
    g = [sum(J[i][j] * r[i] for i in range(2)) for j in range(2)]
    return g, J, r


def step(name, q, A):
    p = matvec(A, q)
    g, J, r = grad_and_jac(p, A)
    if name == "SGD":
        d = g
    elif name == "signSGD":
        d = [F((x > 0) - (x < 0)) for x in g]
    elif name == "Gauss-Newton":
        JTJ = matmul(transpose(J), J)
        d = matvec(inv2(JTJ), g)
    return [q[i] - eps * d[i] for i in range(2)]


I2 = [[F(1), F(0)], [F(0), F(1)]]
reps = {
    "rotacion 90 grados": [[F(0), F(-1)], [F(1), F(0)]],
    "escala diag (2, 1/3)": [[F(2), F(0)], [F(0), F(1, 3)]],
    "lineal general": [[F(1), F(2)], [F(0), F(1)]],
}
p0 = [F(1, 2), F(-1)]
for opt in ("SGD", "signSGD", "Gauss-Newton"):
    direct = step(opt, p0, I2)
    row = []
    for rname, A in reps.items():
        q0 = matvec(inv2(A), p0)
        back = matvec(A, step(opt, q0, A))
        row.append(f"{rname}: {'si' if back == direct else 'no'}")
    print(f"{opt:13s} conmuta con -> " + "; ".join(row))
