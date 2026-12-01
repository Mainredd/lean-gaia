"""A6: lectura estatica y controles nuevos; no importa ni ejecuta fuentes P/X.

Solo biblioteca estandar. Escribe exclusivamente por stdout; el llamador guarda
la salida en auditoria/prog-01. No entrena redes ni inicia Lean.
"""
import ast
import csv
import hashlib
import io
import math
import platform
import subprocess
from fractions import Fraction as F
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
P = "c6237d4d9c65824610f57ca6c54c71ae4ea654c8"
X = "82d21e897ca16466c0068a2c84b87e0ed24f5c55"


def source(sha, path):
    return subprocess.check_output(
        ["git", "show", f"{sha}:{path}"], cwd=ROOT
    ).decode("utf-8")


def static_checks():
    branch = subprocess.check_output(
        ["git", "branch", "--show-current"], cwd=ROOT, text=True
    ).strip()
    assert branch == "audit/codex", branch
    print("Rama:", branch)
    scripts = [
        (P, "investigacion_explicativa/L2_fundamentos_aprendizaje/scratch/p2_ponderacion.py"),
        (P, "investigacion_explicativa/L3_ejemplos_obstrucciones/scratch/confrontacion_f3.py"),
        (P, "investigacion_explicativa/L4_marcos_alternativos/scratch/sesgo_ponderacion.py"),
        (P, "investigacion_explicativa/L5_referee/scratch/verificacion_l5.py"),
    ] + [(X, f"exploracion_categorica/comprobaciones/{name}.py") for name in (
        "c1_cociente_fst", "c2_haz_bipartito", "c3_clustering_funtorial",
        "c4_simetrizacion_estocastica", "c5_derivada_booleana", "c6_invariancia_optimizadores",
    )]
    for sha, path in scripts:
        code = source(sha, path)
        tree = ast.parse(code, filename=path)
        imports = sorted({
            (n.module or "") if isinstance(n, ast.ImportFrom) else a.name
            for n in ast.walk(tree) if isinstance(n, (ast.Import, ast.ImportFrom))
            for a in (n.names if isinstance(n, ast.Import) else [None])
        })
        print(f"AST OK {sha}:{path}; lineas={len(code.splitlines())}; imports={imports}; sha256={hashlib.sha256(code.encode()).hexdigest()}")
    for folder in ("sintesis", "sintesis_astra"):
        path = f"investigacion_explicativa/{folder}/MATRIZ_PROPUESTAS.csv"
        code = source(P, path)
        rows = list(csv.DictReader(io.StringIO(code)))
        key = "nivel_explicativo" if folder == "sintesis" else "nivel_explicativo_por_régimen"
        assert len({r["id"] for r in rows}) == len(rows)
        assert all("E4" not in r[key] for r in rows)
        print(f"Matriz {folder}: filas={len(rows)}, ids unicos; ninguna fila E4")
        for line, row in enumerate(rows, 2):
            print(f"  {line}: {row['id']} | {row[key]}")
    for name in ("A6.md", "A6_controles.py", "A6_controles.salida.txt"):
        data = (ROOT / "auditoria" / "prog-01" / name).read_bytes()
        print(f"Original preservado {name}: sha256={hashlib.sha256(data).hexdigest()}")


def simpson(fn, lo, hi, n=12000):
    assert n % 2 == 0
    h = (hi - lo) / n
    return h / 3 * math.fsum(
        (1 if k in (0, n) else (4 if k % 2 else 2)) * fn(lo + k * h)
        for k in range(n + 1)
    )


def disk_volume(u):
    # W={(x-1)^2+y^2<=1}, K=x^2. x=s^2 elimina la raiz en 0.
    return simpson(lambda s: 4 * s*s * math.sqrt(2 - s*s), 0, u**0.25)


def rlct_checks():
    print("RLCT disco tangente: u, volumen/u^(3/4), pendiente entre u y u/16")
    expected = 4 * math.sqrt(2) / 3
    for u in (1e-2, 1e-4, 1e-6, 1e-8):
        v = disk_volume(u)
        slope = math.log(v / disk_volume(u / 16)) / math.log(16)
        print(f"  {u:.0e} {v/u**0.75:.10f} {slope:.10f}; limite={expected:.10f}")
    assert abs(math.log(disk_volume(1e-8) / disk_volume(1e-8/16))/math.log(16)-0.75) < 1e-5

    def potential(x):
        z = 12 * x*x
        if z < 0.1:
            return math.fsum(((-1)**n) * z**n/n for n in range(2, 32))/72
        return (z - math.log1p(z))/72

    print("Difusion 1D L=x^4, Sigma=1+12x^2, W=[-1,1]: eta, t, masa; exponente t vs t/16")
    for eta in (1e-4, 1e-8):
        scale = eta**0.25
        density = lambda v: math.exp(-potential(scale*v)/eta)/(1+12*(scale*v)**2)
        den = simpson(density, 0, min(12, 1/scale))
        for t in (1e-2, 1e-4):
            mass = simpson(density, 0, t**0.25)/den
            mass_small = simpson(density, 0, (t/16)**0.25)/den
            exponent = math.log(mass/mass_small)/math.log(16)
            print(f"  {eta:.0e} {t:.0e} {mass:.10f} {exponent:.10f}; limite iterado=0.25")


def nonlinear_coordinate_check():
    # p=q+q^2 en q=0; L=(p-1)^2/2. GN sin damping: dp=dq=-1.
    print("X-D2: un paso Gauss-Newton en p=q+q^2, p0=q0=0, L=(p-1)^2/2")
    for h in (F(1, 10), F(1, 20), F(1, 40)):
        direct_p = h
        back_p = h + h*h
        defect = back_p-direct_p
        assert defect == h*h
        print(f"  h={h}, defecto={defect}, defecto/h^2={defect/(h*h)}")
    # Con p=2q y damping lambda I=I, el paso directo es h/2 y el devuelto 4h/5.
    h = F(1, 10)
    defect = 4*h/5-h/2
    assert defect == 3*h/10
    print(f"  damping I, p=2q: defecto={defect}; defecto/h={defect/h}")


if __name__ == "__main__":
    print("Python", platform.python_version(), "biblioteca estandar; calculos nuevos deterministas")
    static_checks()
    rlct_checks()
    nonlinear_coordinate_check()
