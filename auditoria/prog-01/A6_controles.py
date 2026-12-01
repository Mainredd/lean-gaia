"""Controles de A6 con Python estándar y sin cargar código de las fuentes."""

from decimal import Decimal, localcontext
from fractions import Fraction
from math import ceil, erfc, exp, expm1, log, log1p, pi, sqrt
from platform import python_version


def escalar(paso, peso, senal, tolerancia):
    alfa = paso * peso
    u = z = Decimal(0)
    for _ in range(50_000):
        residuo = senal - u * (1 + z)
        if abs(residuo) <= tolerancia:
            return z, abs(residuo)
        u, z = u + alfa * residuo * (1 + z), z + alfa * residuo * u
    raise RuntimeError("El control escalar no alcanzó la tolerancia")


def dos_datos(paso, peso_u, senal, tolerancia):
    # Se observan los dos primeros componentes de G(u, v, z)=(u, v+u*z, z).
    u = v = z = Decimal(0)
    etiqueta = senal / 2
    for pasos in range(50_000):
        r_u, r_v = etiqueta - u, etiqueta - v - u * z
        residuo = max(abs(r_u), abs(r_v))
        if residuo <= tolerancia:
            return z, residuo, pasos
        u, v, z = (
            u + paso * (peso_u * r_u + z * r_v),
            v + paso * r_v,
            z + paso * u * r_v,
        )
    raise RuntimeError("El control con dos datos no alcanzó la tolerancia")


def comparar_pasos_y_pesos():
    with localcontext() as contexto:
        contexto.prec = 60
        senal, tolerancia = Decimal("0.002"), Decimal("1e-45")
        print("L5-C07, control escalar. alfa, observado/epsilon^2, previsto, residuo")
        for alfa in map(Decimal, ("0.5", "1", "1.5")):
            z, residuo = escalar(alfa, Decimal(1), senal, tolerancia)
            pred = (1 - alfa) / (2 - alfa)
            print(f"  {alfa} {z / senal**2:+.10f} {pred:+.10f} {residuo:.1E}")
        assert escalar(Decimal(1), Decimal("0.75"), senal, tolerancia) == escalar(
            Decimal("1.5"), Decimal("0.5"), senal, tolerancia
        )
        print("  igualdad exacta entre (h,c)=(1,0.75) y (1.5,0.5)")
        print("L3-R17/R18, dos datos. h, c1, epsilon, (z_C-z_I)/epsilon^2, previsto, error absoluto, max residuo, max pasos")
        for paso in map(Decimal, ("0.5", "1", "1.5")):
            c = Decimal("0.25")
            for senal in map(Decimal, ("0.02", "0.01", "0.005")):
                z_c, r_c, k_c = dos_datos(paso, c, senal, tolerancia)
                z_i, r_i, k_i = dos_datos(paso, Decimal(1), senal, tolerancia)
                coef = (z_c - z_i) / senal**2
                pred = (1 - c) * (paso - 1) / (4 * (2 - paso) * (1 + c - paso * c))
                assert (coef > 0) - (coef < 0) == (pred > 0) - (pred < 0)
                print(
                    f"  {paso} {c} {senal} {coef:+.10f} {pred:+.10f} "
                    f"{abs(coef - pred):.2E} {max(r_c, r_i):.1E} {max(k_c, k_i)}"
                )
        print("  pérdida de velocidad cuando c1 es pequeño, al mismo paso h=0.5")
        for c in map(Decimal, ("0.25", "0.025", "0.005")):
            _, residuo, pasos = dos_datos(Decimal("0.5"), c, senal, tolerancia)
            print(f"  c1={c}, pasos={pasos}, residuo={residuo:.1E}")


def riesgo_umbral(varianza):
    umbral_normalizado = 1 / sqrt(varianza)
    cola = erfc(umbral_normalizado / sqrt(2)) / 2
    densidad = exp(-(umbral_normalizado**2) / 2) / sqrt(2 * pi)
    return 2 * varianza * (umbral_normalizado * densidad + cola)


def comparar_riesgos():
    # En tres varianzas equiespaciadas, la distancia máxima a una recta es |κ|/4.
    varianzas = (0.25, 0.50, 0.75)
    reglas = {
        "afín (V=1)": lambda t: t,
        "umbral tau=1 sobre un rasgo fijo": riesgo_umbral,
        "predicción rotada, verdad cero": lambda t: t,
        "predicción rotada, verdad no nula en la segunda salida": lambda t: t + 0.5 - sqrt(2) * t * exp(-t / 2),
        "GD lineal a paso 1/2, parada adaptativa": lambda t: t / 4 + 5 * riesgo_umbral(t) / 16,
    }
    print("L2-C30/C33/C37/C72, valores analíticos, t=(0.25,0.50,0.75)")
    for nombre, riesgo in reglas.items():
        a, b, c = map(riesgo, varianzas)
        contraste = a - 2 * b + c
        print(f"  {nombre}: {a:.8f}, {b:.8f}, {c:.8f}; κ={contraste:+.8f}; N_malla={abs(contraste) / 4:.8f}")


def deteccion_borde():
    print("L3-R12, probabilidad de al menos una pérdida >=9/16 y tamaño para al menos 95%")
    for lip in (1, 2, 4):
        p = (2 * lip) ** -4
        prob = -expm1(256 * log1p(-p))
        min_muestra = ceil(log(0.05) / log1p(-p))
        print(f"  L={lip} p_un_punto={p:.10f} p_lote={prob:.10f} m_95={min_muestra}")
    print(f"  identidad: p_lote={-expm1(256 * log1p(-1 / 16)):.10f}")


def invariancia_signo():
    # Gradiente g=(1,2) y rotación ortogonal con coseno 3/5 y seno 4/5.
    c, s = Fraction(3, 5), Fraction(4, 5)
    g_rotado = (c + 2 * s, -s + 2 * c)
    assert all(k > 0 for k in g_rotado)
    print(f"X-C6, g={1, 2}, A^Tg={tuple(map(str, g_rotado))}")
    print(f"  sign(g)=(1,1), A sign(A^Tg)=({c - s},{c + s})")


if __name__ == "__main__":
    print(f"Python {python_version()}; cálculos deterministas; Decimal usa 60 cifras")
    comparar_pasos_y_pesos()
    comparar_riesgos()
    deteccion_borde()
    invariancia_signo()
