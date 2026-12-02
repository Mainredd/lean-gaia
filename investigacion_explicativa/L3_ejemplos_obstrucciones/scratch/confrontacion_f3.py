"""Tres contrastes de F3-L3. Ejecutar con Python 3 y la biblioteca estándar."""
import math
import platform
import random


def control_borde():
    # R tiene CDF r**4 en el disco uniforme de dimensión cuatro.
    rng = random.Random(31819)
    lotes, por_lote = 4000, 256
    # Un mismo conjunto de pruebas para todos los brazos y presupuestos.
    suma = {L: 0.0 for L in (1, 2, 4)}
    exitos = dict.fromkeys(suma, 0)
    for _ in range(lotes):
        radios = [rng.random() ** 0.25 for _ in range(por_lote)]
        for L in suma:
            perdidas = [(1 - min(L * r, 1.0) ** 2) ** 2 for r in radios]
            suma[L] += math.fsum(perdidas) / por_lote
            exitos[L] += max(perdidas) >= 9 / 16
    print("Borde identidad; control constante: riesgo y detección cero")
    print("L media_MC media_exacta deteccion_MC deteccion_exacta")
    for L in suma:
        prob = 1 - (1 - (2 * L) ** -4) ** por_lote
        print(f"{L} {suma[L]/lotes:.8f} {1/(6*L**4):.8f} {exitos[L]/lotes:.5f} {prob:.5f}")


def salida(x, beta):
    u, v, s = x
    return (u, v, s + u * v + beta * u**2 / 2)


def integrar(eps, peso, beta, paso, horizonte):
    """RK4 en parámetros para observaciones w1 y w3 de G_beta."""
    def campo(x):
        u, v, _ = x
        w1, _, w3 = salida(x, beta)
        r1, r3 = eps - w1, eps - w3
        return (peso * r1 + (v + beta * u) * r3, u * r3, r3)

    def avanzar(x, derivada, h):
        return tuple(v + h * dv for v, dv in zip(x, derivada))

    x = (0.0, 0.0, 0.0)
    for _ in range(round(horizonte / paso)):
        k1 = campo(x)
        k2 = campo(avanzar(x, k1, paso / 2))
        k3 = campo(avanzar(x, k2, paso / 2))
        k4 = campo(avanzar(x, k3, paso))
        x = tuple(v + paso * (a + 2*b + 2*c + d) / 6
                  for v, a, b, c, d in zip(x, k1, k2, k3, k4))
    return salida(x, beta)


def comparar_pesos(beta):
    print(f"G_beta, beta={beta}, pesos (3,1) y (1,1), eta=(1,1)")
    print("eps w2(3)/eps^2 delta_w1/eps^2 delta_w2/eps^2 residuo_max cambio_refinado/eps^2")
    for eps in (0.16, 0.08, 0.04, 0.02):
        principal = [integrar(eps, c, beta, 1/64, 48) for c in (3, 1)]
        control = [integrar(eps, c, beta, 1/128, 64) for c in (3, 1)]
        a, b = control
        residuo = max(abs(w[j] - eps) for w in control for j in (0, 2))
        cambio = max(abs(v - u) for p, q in zip(principal, control) for u, v in zip(p, q))
        print(f"{eps:.2f} {a[1]/eps**2:.8f} {(a[0]-b[0])/eps**2:.3e} "
              f"{(a[1]-b[1])/eps**2:.8f} {residuo:.3e} {cambio/eps**2:.3e}")


if __name__ == "__main__":
    print("Python", platform.python_version(), "biblioteca estándar; semilla del muestreo 31819")
    control_borde()
    comparar_pesos(0)
    comparar_pesos(1)
