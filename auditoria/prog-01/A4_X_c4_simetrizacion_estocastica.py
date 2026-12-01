"""C4. Cornish (2024), Ejemplo 5.11, ecuacion (43): simetrizacion estocastica.

Caso G = Z_4 actuando sobre X = Y = Z_8 por g.x = x + 2g (mod 8).  gamma(dg|x)
uniforme (que es equivariante), H trivial.  Procedimiento (43) con H trivial:
    G ~ gamma(.|x),  Y ~ k(.|G^{-1} x),  devolver G . Y
Se calcula la distribucion exacta y se verifica la equivariancia estocastica
k_sym(.|g x) = g_* k_sym(.|x) para todo g, x, con un nucleo k arbitrario y
no equivariante.  Luego se repite con gamma NO equivariante para ver que la
hipotesis hace falta.
"""
from fractions import Fraction as F
import random

N, ORD = 8, 4
act = lambda g, x: (x + 2 * g) % N
inv = lambda g: (-g) % ORD

rng = random.Random(1)
k = {}
for x in range(N):
    w = [rng.randint(0, 5) for _ in range(N)]
    s = sum(w)
    k[x] = [F(t, s) for t in w]


def ksym(gamma):
    out = {}
    for x in range(N):
        dist = [F(0)] * N
        for g in range(ORD):
            pg = gamma(g, x)
            for y in range(N):
                dist[act(g, y)] += pg * k[act(inv(g), x)][y]
        out[x] = dist
    return out


def equivariant(K):
    for g in range(ORD):
        for x in range(N):
            push = [F(0)] * N
            for y in range(N):
                push[act(g, y)] += K[x][y]
            if push != K[act(g, x)]:
                return False
    return True


print("k original equivariante:", equivariant(k))
print("k_sym con gamma uniforme equivariante:", equivariant(ksym(lambda g, x: F(1, ORD))))
bad = lambda g, x: F(1) if g == 0 else F(0)  # gamma = delta_e, no equivariante
print("k_sym con gamma = delta_e (no equivariante):", equivariant(ksym(bad)))
