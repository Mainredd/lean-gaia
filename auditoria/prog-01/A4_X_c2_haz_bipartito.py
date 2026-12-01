"""C2. Neural Sheaf Diffusion (Bodnar et al. 2022), Proposiciones 9 y 10.

Grafo bipartito completo K_{2,2} (clases A = {0,1}, B = {2,3}), tallos de dimension 1.
- Haz simetrico con pesos positivos (= laplaciano de grafo con pesos): el nucleo
  es la recta de los vectores constantes, asi que la difusion lleva todo a un
  multiplo de (1,1,1,1) y no separa las clases (Prop. 9).
- Haz con F_{v<e} = -alpha si v en A y F_{u<e} = +alpha si u en B (Prop. 10): el
  nucleo es la recta de (1,1,-1,-1) y la difusion separa por signo.
Se calcula el nucleo con aritmetica exacta (eliminacion gaussiana con Fraction)
y se itera la difusion x <- x - h L x.
"""
from fractions import Fraction as F

A, B = [0, 1], [2, 3]
edges = [(u, v) for u in A for v in B]
n = 4


def laplacian(rest):
    """rest[(v, e)] = escalar F_{v<e}. L = delta^T delta."""
    L = [[F(0)] * n for _ in range(n)]
    for e, (u, v) in enumerate(edges):
        fu, fv = rest[(u, e)], rest[(v, e)]
        # fila de delta para la arista e: fu*x_u - fv*x_v
        row = {u: fu, v: -fv}
        for i, ci in row.items():
            for j, cj in row.items():
                L[i][j] += ci * cj
    return L


def kernel(M):
    M = [r[:] for r in M]
    rows, cols = len(M), len(M[0])
    piv, r = [], 0
    for c in range(cols):
        pr = next((i for i in range(r, rows) if M[i][c] != 0), None)
        if pr is None:
            continue
        M[r], M[pr] = M[pr], M[r]
        M[r] = [x / M[r][c] for x in M[r]]
        for i in range(rows):
            if i != r and M[i][c] != 0:
                M[i] = [x - M[i][c] * y for x, y in zip(M[i], M[r])]
        piv.append(c)
        r += 1
    free = [c for c in range(cols) if c not in piv]
    basis = []
    for f in free:
        v = [F(0)] * cols
        v[f] = F(1)
        for i, c in enumerate(piv):
            v[c] = -M[i][f]
        basis.append(v)
    return basis


def diffuse(L, x, h=F(1, 8), steps=200):
    x = [float(t) for t in x]
    Lf = [[float(t) for t in r] for r in L]
    for _ in range(steps):
        Lx = [sum(Lf[i][j] * x[j] for j in range(n)) for i in range(n)]
        x = [x[i] - float(h) * Lx[i] for i in range(n)]
    return x


x0 = [0.3, 0.9, 0.5, 0.1]  # condicion inicial generica

sym = {(v, e): F(1) for e, (u, w) in enumerate(edges) for v in (u, w)}
L1 = laplacian(sym)
print("Prop. 9  nucleo:", [[str(t) for t in v] for v in kernel(L1)])
print("         limite:", [round(t, 4) for t in diffuse(L1, x0)])

pol = {}
for e, (u, w) in enumerate(edges):
    pol[(u, e)] = F(-1)  # u en A
    pol[(w, e)] = F(1)   # w en B
L2 = laplacian(pol)
print("Prop. 10 nucleo:", [[str(t) for t in v] for v in kernel(L2)])
print("         limite:", [round(t, 4) for t in diffuse(L2, x0)])
