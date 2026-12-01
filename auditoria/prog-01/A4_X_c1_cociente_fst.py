"""C1. Backprop as Functor (Fong-Spivak-Tuyeras 2019, Def. III.1 y Teo. III.2).

Para identifica (P, I) con (P', I') si hay una biyeccion diferenciable f : P -> P'
con I'(f(p), a) = I(p, a). Si el funtor L_{eps,e} estuviera bien definido sobre
clases, el paso de gradiente deberia conmutar con f. Lo probamos con f(p) = 2p,
que es un difeomorfismo lineal.

Modelo: I(p, a) = p*a.  Reparametrizado: I'(q, a) = (q/2)*a, con q = 2p.
Error cuadratico, paso eps.  Aritmetica exacta con Fraction.
"""
from fractions import Fraction as F

eps = F(1, 10)
p, a, b = F(1), F(3), F(5)

# Paso de gradiente en P:   U(p,a,b) = p - eps * dE/dp,  E = 1/2 (p a - b)^2
U = p - eps * a * (p * a - b)

# Paso de gradiente en P' con q = 2p:  E' = 1/2 ((q/2) a - b)^2
q = 2 * p
Uq = q - eps * (a / 2) * ((q / 2) * a - b)

print("U(p)            =", U)
print("f^{-1}(U'(f p)) =", Uq / 2)
print("conmutan:", U == Uq / 2)

# Con una isometria (f(p) = -p) si conmutan:
q = -p
Uq = q - eps * (-a) * ((-q) * a - b)
print("isometria f(p)=-p, conmutan:", U == -Uq)
