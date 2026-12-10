"""Control numérico (no demostración) de L2-R03 y L2-R05.
G(x) = (x1, x2, x3 + x1 x2); flujo gradiente de L_c(w) = sum_i c_i (<z_i,w> - y_i)^2 / 2
en x, desde x0, integrado con Runge-Kutta 4 de paso fijo h hasta T (sólo biblioteca estándar).
Caso A: datos e1, e3 (campos no conmutativos): se compara w2_inf/(eps^2 a b) con c/(1+c).
Caso B: datos e1, e2 (campos conmutativos): w_inf no depende de c y w3 = x0_3 + y1 y2.
Uso: python3 scratch/p2_ponderacion.py > scratch/p2_ponderacion.salida.txt
"""

def G(x):
    return [x[0], x[1], x[2] + x[0] * x[1]]

def campo(x, Z, y, c):
    w = G(x)
    r = [sum(Z[k][j] * w[j] for j in range(3)) - y[k] for k in range(len(Z))]
    g = [sum(c[k] * r[k] * Z[k][j] for k in range(len(Z))) for j in range(3)]  # grad_w L
    # -DG(x)^T g, con DG = [[1,0,0],[0,1,0],[x2,x1,1]]
    return [-(g[0] + x[1] * g[2]), -(g[1] + x[0] * g[2]), -g[2]]

def flujo(Z, y, c, x0, T=200.0, h=0.01):
    x = list(x0)
    for _ in range(int(T / h)):
        k1 = campo(x, Z, y, c)
        k2 = campo([x[i] + h / 2 * k1[i] for i in range(3)], Z, y, c)
        k3 = campo([x[i] + h / 2 * k2[i] for i in range(3)], Z, y, c)
        k4 = campo([x[i] + h * k3[i] for i in range(3)], Z, y, c)
        x = [x[i] + h / 6 * (k1[i] + 2 * k2[i] + 2 * k3[i] + k4[i]) for i in range(3)]
    return G(x)

a, b = 1.0, 1.0
Z = [[1.0, 0, 0], [0, 0, 1.0]]
print("Caso A (datos e1, e3), x0 = 0, a = b = 1")
for eps in (0.1, 0.03, 0.01):
    for c in (0.25, 1.0, 4.0):
        y = [eps * a, eps * b]
        w = flujo(Z, y, [c, 1.0], [0.0, 0.0, 0.0])
        res = max(abs(w[0] - y[0]), abs(w[2] - y[1]))
        print(f"  eps={eps:5.2f} c={c:4.2f}  w2/(eps^2 ab)={w[1] / (eps**2 * a * b):.6f}"
              f"  c/(1+c)={c / (1 + c):.6f}  residuo={res:.1e}")
print("Caso A con a = 0 (ab = 0), eps = 0.1")
for c in (0.25, 4.0):
    w = flujo(Z, [0.0, 0.1 * b], [c, 1.0], [0.0, 0.0, 0.0])
    print(f"  c={c}: w2={w[1]:.3e}")
print("Caso B (datos e1, e2), x0 = (0.3, -0.2, 0.5), y = (0.7, 0.4)")
Z = [[1.0, 0, 0], [0, 1.0, 0]]
x0, y = [0.3, -0.2, 0.5], [0.7, 0.4]
for c in ([1.0, 1.0], [0.1, 5.0], [7.0, 0.3]):
    w = flujo(Z, y, c, x0, T=300.0)
    print(f"  c={c}: w=({w[0]:.9f}, {w[1]:.9f}, {w[2]:.9f})  predicho w3={x0[2] + y[0] * y[1]:.9f}")
