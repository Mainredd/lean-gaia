"""C3. Carlsson-Memoli (JMLR 2010, Teo. 18): la condicion (II) -- que una funcion
que no expande distancias tampoco expanda la ultrametrica de salida -- es la
funtorialidad.  Single linkage la cumple; complete linkage no.

Ejemplo: X = {x1, x2, x3} con d(x1,x2)=1, d(x2,x3)=1.5, d(x1,x3)=2.
Y = {y1, y2, y3, y4} con d(y1,y2)=1, d(y2,y3)=1.5, d(y1,y3)=2,
y un cuarto punto y4 cercano a y3 que cambia el orden de fusiones de complete.
Se busca por fuerza bruta un par (X, phi) que viole (II) para complete linkage.
"""
import itertools
import random


def ultrametric(points, d, link):
    clusters = [frozenset([p]) for p in points]
    u = {}
    while len(clusters) > 1:
        best = None
        for c1, c2 in itertools.combinations(clusters, 2):
            vals = [d[frozenset((a, b))] for a in c1 for b in c2]
            h = min(vals) if link == "single" else max(vals)
            if best is None or h < best[0]:
                best = (h, c1, c2)
        h, c1, c2 = best
        for a in c1:
            for b in c2:
                u[frozenset((a, b))] = h
        clusters = [c for c in clusters if c not in (c1, c2)] + [c1 | c2]
    return u


def violates(link, trials=20000, seed=0):
    rng = random.Random(seed)
    for _ in range(trials):
        # Y: 4 puntos en la recta; X: 3 puntos que se mapean inyectivamente y
        # sin expandir (tomamos X como subespacio de Y con distancias escaladas
        # por un factor >= 1, de modo que phi = inclusion no expande).
        ys = sorted(rng.sample(range(0, 20), 4))
        Y = list(range(4))
        dY = {frozenset((i, j)): abs(ys[i] - ys[j]) for i, j in itertools.combinations(Y, 2)}
        sub = sorted(rng.sample(Y, 3))
        X = list(range(3))
        dX = {frozenset((i, j)): dY[frozenset((sub[i], sub[j]))] * rng.choice([1, 1, 2])
              for i, j in itertools.combinations(X, 2)}
        # dX debe ser metrica
        ok = all(dX[frozenset((i, k))] <= dX[frozenset((i, j))] + dX[frozenset((j, k))]
                 for i, j, k in itertools.permutations(X, 3))
        if not ok:
            continue
        uX, uY = ultrametric(X, dX, link), ultrametric(Y, dY, link)
        for i, j in itertools.combinations(X, 2):
            if uX[frozenset((i, j))] < uY[frozenset((sub[i], sub[j]))]:
                return ys, sub, dX, uX, uY
    return None


for link in ("single", "complete"):
    r = violates(link)
    if r is None:
        print(link, ": ninguna violacion de (II) en la busqueda")
    else:
        ys, sub, dX, uX, uY = r
        print(link, ": violacion de (II)")
        print("   Y en la recta:", ys, " X -> Y via", sub)
        print("   dX:", {tuple(sorted(k)): v for k, v in dX.items()})
        print("   uX:", {tuple(sorted(k)): v for k, v in uX.items()})
        print("   uY sobre la imagen:", {tuple(sorted((sub[a], sub[b]))): uY[frozenset((sub[a], sub[b]))]
                                        for a, b in itertools.combinations(range(3), 2)})
