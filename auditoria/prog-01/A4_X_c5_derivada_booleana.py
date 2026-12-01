"""C5. Reverse Derivative Ascent (Wilson-Zanasi 2021), Prop. 21: la derivada
reversa de un circuito booleano solo esta bien definida sobre circuitos 'seguros'.

Sobre Z_2, x^2 = x como funciones, pero la derivada formal de x^2 es 2x = 0 y la
de x es 1.  Entonces 'la derivada de una funcion booleana' no esta determinada
por la funcion: depende del polinomio que la presenta.  Se verifica eso y se
verifica la regla de la cadena para derivadas formales de polinomios (que vale
sobre cualquier anillo conmutativo, sin categorias).
Polinomios en una variable sobre Z_2 como listas de coeficientes.
"""
import itertools


def ev(p, x):
    return sum(c * x ** i for i, c in enumerate(p)) % 2


def deriv(p):
    return [(i * c) % 2 for i, c in enumerate(p)][1:] or [0]


def compose(p, q):  # p(q(x)) como polinomio, coeficientes en Z_2
    res = [0]
    power = [1]
    for c in p:
        if c:
            res = add(res, power)
        power = mul(power, q)
    return res


def add(p, q):
    n = max(len(p), len(q))
    return [((p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0)) % 2 for i in range(n)]


def mul(p, q):
    r = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i + j] = (r[i + j] + a * b) % 2
    return r


x, x2 = [0, 1], [0, 0, 1]
print("x y x^2 son la misma funcion en Z_2:", all(ev(x, t) == ev(x2, t) for t in (0, 1)))
print("derivadas formales: d(x) =", deriv(x), " d(x^2) =", deriv(x2))

ok = True
for p in itertools.product((0, 1), repeat=4):
    for q in itertools.product((0, 1), repeat=4):
        lhs = deriv(compose(list(p), list(q)))
        rhs = mul(compose(deriv(list(p)), list(q)), deriv(list(q)))
        if any(ev(lhs, t) != ev(rhs, t) for t in (0, 1)):
            ok = False
print("regla de la cadena para derivadas formales (todos los grados <= 3):", ok)
