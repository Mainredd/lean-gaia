#!/usr/bin/env python3
"""Verificación mecánica de una entrega de investigación.

Uso:
  python3 verificar_investigacion.py --fase <2|3|4|5> --rol <L1..L5|sintesis> --clon <ruta>
                                     [--base <ref>] [--parcial] [--json]

Sale con 0 sólo si no hay errores:
  - ningún archivo `.lean` agregado o modificado, ni cambios fuera de la carpeta
    del rol (respecto del commit base del clon), ni cambios sin commit;
  - los archivos TOML de registro de la fase parsean y cumplen el esquema;
  - toda referencia citada en los claims existe; todo claim aparece en el
    informe; toda referencia aparece en la vista legible;
  - en fase >= 3, los manifiestos de las fases anteriores siguen intactos;
  - CHECKPOINT.toml de la fase en `completado` (con --parcial, sólo aviso).

Base: --base, o `git config inv.base` del clon (lo pone crear_espacio.sh), o el
tag de cierre de la fase anterior.

La coordinadora corre SIEMPRE su propia copia del script (la de inv/prog-01),
no la del clon.
"""

from __future__ import annotations

import argparse
import csv
import io
import json
import re
import sys
import tomllib
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import comun as C  # noqa: E402

COLUMNAS_MATRIZ = [
    "id", "titulo", "origen", "claims", "madurez", "novedad", "profundidad", "solidez",
    "generalizacion", "fertilidad", "capacidad_explicativa", "capacidad_predictiva",
    "independencia_gaia", "viabilidad", "riesgo", "costo_formalizacion", "nota",
]


class Informe:
    def __init__(self, fase: int, rol: str, clon: Path):
        self.fase, self.rol, self.clon = fase, rol, clon
        self.secciones: list[tuple[str, list[str], list[str], list[str]]] = []
        self.base = ""
        self.head = ""

    def seccion(self, titulo: str, ok: list[str] | None = None, errores=None, avisos=None):
        self.secciones.append((titulo, ok or [], errores or [], avisos or []))

    @property
    def errores(self) -> list[str]:
        return [e for _, _, es, _ in self.secciones for e in es]

    @property
    def avisos(self) -> list[str]:
        return [a for _, _, _, av in self.secciones for a in av]

    def texto(self) -> str:
        out = [
            f"Verificación de investigación — fase {self.fase}, rol {self.rol}",
            f"Clon: {self.clon}",
            f"Base: {self.base or '?'}   HEAD: {self.head or '?'}",
            "",
        ]
        for titulo, ok, es, av in self.secciones:
            marca = "✘" if es else ("!" if av else "✔")
            out.append(f"[{marca}] {titulo}")
            out += [f"      ✔ {x}" for x in ok]
            out += [f"      ✘ {x}" for x in es]
            out += [f"      ! {x}" for x in av]
        out.append("")
        if self.errores:
            out.append(f"RESULTADO: RECHAZADO ({len(self.errores)} errores, {len(self.avisos)} avisos)")
        else:
            out.append(f"RESULTADO: OK ({len(self.avisos)} avisos)")
        return "\n".join(out)

    def json(self) -> str:
        return json.dumps({
            "fase": self.fase, "rol": self.rol, "clon": str(self.clon),
            "base": self.base, "head": self.head, "ok": not self.errores,
            "errores": self.errores, "avisos": self.avisos,
        }, ensure_ascii=False, indent=2)


def resolver_base(clon: Path, fase: int, base: str | None) -> str:
    if base:
        return C.git(clon, "rev-parse", "--verify", base + "^{commit}").strip()
    cfg = C.git(clon, "config", "--get", "inv.base", ok=(0, 1)).strip()
    if cfg:
        return C.git(clon, "rev-parse", "--verify", cfg + "^{commit}").strip()
    prog = C.git(clon, "config", "--get", "inv.programa", ok=(0, 1)).strip() or "prog-01"
    tag = C.tag_fase(prog, fase - 1)
    return C.git(clon, "rev-parse", "--verify", f"refs/tags/{tag}^{{commit}}").strip()


def problemas_de_rutas(rutas: list[str], fase: int, rol: str) -> list[str]:
    """Errores por rutas cambiadas que el rol no puede tocar en esta fase."""
    errores = []
    pref = C.carpeta_rol(rol) + "/"
    for p in rutas:
        if p.endswith(".lean"):
            errores.append(f"archivo Lean: {p}")
        if not p.startswith(pref):
            errores.append(f"fuera de la carpeta del rol: {p}")
            continue
        nombre = p[len(pref):]
        if nombre == C.PROTOCOLO_ROL:
            errores.append(f"el mandato no se modifica: {p}")
        if fase == 2 and nombre in C.ARCHIVOS_FASE3:
            errores.append(f"archivo de la fase 3, no se toca en la fase 2: {p}")
    return errores


def rutas_cambiadas(repo: Path, base: str, head: str) -> list[str]:
    return C.git_lista_z(repo, "diff", "--name-only", "--no-renames", "-z", base, head)


def _leer(ruta: Path, nombre: str, errores: list[str]) -> dict | None:
    if not ruta.exists():
        errores.append(f"falta {nombre}")
        return None
    try:
        return C.leer_toml(ruta)
    except tomllib.TOMLDecodeError as e:
        errores.append(f"{nombre} no parsea como TOML: {e}")
        return None


def _ids_claims(clon: Path, rol: str, archivo: str) -> set[str]:
    p = clon / C.carpeta_rol(rol) / archivo
    try:
        return {c.get("id") for c in C.leer_toml(p).get("claim", []) if isinstance(c, dict)}
    except (OSError, tomllib.TOMLDecodeError):
        return set()


def _hay_ciclo(claims: list[dict]) -> str | None:
    grafo = {c.get("id"): [d for d in c.get("depende_de", []) if isinstance(d, str)] for c in claims}
    color: dict[str, int] = {}

    def dfs(n: str) -> str | None:
        color[n] = 1
        for m in grafo.get(n, []):
            if m not in grafo:
                continue
            if color.get(m) == 1:
                return m
            if color.get(m) is None and (r := dfs(m)):
                return r
        color[n] = 2
        return None

    for n in grafo:
        if color.get(n) is None and (r := dfs(n)):
            return r
    return None


def verificar_registro(inf: Informe, clon: Path, fase: int, rol: str, parcial: bool) -> None:
    carpeta = clon / C.carpeta_rol(rol)
    if fase == 5:
        verificar_sintesis(inf, clon)
        return

    # --- TOML y esquema ---
    errores, avisos, ok = [], [], []
    nc, nr = C.CLAIMS_FASE[fase], C.REFERENCIAS_FASE[fase]
    dc = _leer(carpeta / nc, nc, errores)
    dr = _leer(carpeta / nr, nr, errores)
    claims, claves = [], set()
    if dr is not None:
        e, a, claves = C.validar_referencias(dr, nr, raiz=clon)
        errores += e
        avisos += a
        if not e:
            ok.append(f"{nr}: {len(claves)} referencias, esquema válido")
    if dc is not None:
        e, a, claims = C.validar_claims(dc, nc, rol, fase)
        errores += e
        avisos += a
        if not e:
            ok.append(f"{nc}: {len(claims)} claims, esquema válido")
        if not claims:
            avisos.append(f"{nc} no tiene ningún claim")
    inf.seccion("Esquema de claims y referencias", ok, errores, avisos)

    # --- Referencias citadas y dependencias ---
    errores, ok = [], []
    disponibles = set(claves)
    if fase == 3:  # en la revisión valen también las referencias propias de la fase 2
        d2 = _leer(carpeta / "REFERENCIAS.toml", "REFERENCIAS.toml", [])
        if d2:
            disponibles |= {r.get("clave") for r in d2.get("referencia", []) if isinstance(r, dict)}
    propios = {c.get("id") for c in claims}
    otros: dict[str, set[str]] = {}
    if fase >= 3:
        for r in ["L1", "L2", "L3", "L4"]:
            otros[r] = _ids_claims(clon, r, "CLAIMS.toml") | _ids_claims(clon, r, "CLAIMS_REVISION.toml")
    citadas = 0
    for c in claims:
        cid = c.get("id", "?")
        for k in c.get("referencias", []) or []:
            citadas += 1
            if k not in disponibles:
                errores.append(f"{cid}: cita `{k}`, que no está en {nr}")
        for d in c.get("depende_de", []) or []:
            if d in propios:
                continue
            m = re.match(r"^(L[1-5])-[CR]\d+$", str(d))
            if not m:
                errores.append(f"{cid}: `depende_de` contiene {d!r}, que no es un id de claim")
            elif fase == 2:
                errores.append(f"{cid}: depende de {d}, ajeno o inexistente (en la fase 2 sólo se depende de claims propios)")
            elif d not in otros.get(m.group(1), set()):
                errores.append(f"{cid}: depende de {d}, que no existe")
    ciclo = _hay_ciclo(claims)
    if ciclo:
        errores.append(f"dependencias circulares entre claims (pasa por {ciclo})")
    if not errores:
        ok.append(f"{citadas} citas resueltas; dependencias sin ciclos")
    inf.seccion("Referencias citadas y dependencias", ok, errores)

    # --- Trazabilidad con el informe y la vista legible ---
    errores, ok = [], []
    ni, nv = C.INFORME_FASE[fase], C.VISTA_FUENTES_FASE[fase]
    pi, pv = carpeta / ni, carpeta / nv
    # Los comentarios HTML de las plantillas no cuentan como mención.
    sin_coment = lambda s: re.sub(r"<!--.*?-->", " ", s, flags=re.S)  # noqa: E731
    texto_i = sin_coment(pi.read_text(encoding="utf-8")) if pi.exists() else ""
    texto_v = sin_coment(pv.read_text(encoding="utf-8")) if pv.exists() else ""
    if not pi.exists():
        errores.append(f"falta {ni}")
    for c in claims:
        cid = c.get("id")
        if isinstance(cid, str) and not re.search(rf"(?<![\w-]){re.escape(cid)}(?![\w])", texto_i):
            errores.append(f"{cid} no aparece en {ni}")
    for k in sorted(claves):
        if not re.search(rf"(?<![\w.:-]){re.escape(k)}(?![\w:-])", texto_v):
            errores.append(f"la referencia `{k}` no aparece en {nv}")
    if not errores:
        ok.append(f"cada claim aparece en {ni}; cada referencia aparece en {nv}")
    inf.seccion("Trazabilidad", ok, errores)

    # --- CHECKPOINT.toml ---
    errores, avisos, ok = [], [], []
    ck = _leer(carpeta / "CHECKPOINT.toml", "CHECKPOINT.toml", errores)
    if ck is not None:
        errores += C.validar_checkpoint(ck, "CHECKPOINT.toml")
        if ck.get("fase") != fase:
            errores.append(f"CHECKPOINT.toml dice fase {ck.get('fase')}, se verifica la fase {fase}")
        if ck.get("estado") != "completado":
            msg = f"CHECKPOINT.toml en estado `{ck.get('estado')}`: la entrega no está completada"
            (avisos if parcial else errores).append(msg)
        if not errores:
            ok.append(f"bloques completos: {', '.join(ck.get('bloques_completos', [])) or '—'}")
    inf.seccion("Checkpoint", ok, errores, avisos)


def verificar_sintesis(inf: Informe, clon: Path) -> None:
    errores, ok = [], []
    p = clon / C.carpeta_rol("sintesis") / "MATRIZ_PROPUESTAS.csv"
    if not p.exists():
        errores.append("falta MATRIZ_PROPUESTAS.csv")
    else:
        filas = list(csv.reader(io.StringIO(p.read_text(encoding="utf-8"))))
        if not filas or filas[0] != COLUMNAS_MATRIZ:
            errores.append("MATRIZ_PROPUESTAS.csv: el encabezado no es el de la plantilla")
        else:
            malas = [i for i, f in enumerate(filas[1:], 2) if len(f) != len(COLUMNAS_MATRIZ)]
            if malas:
                errores.append(f"MATRIZ_PROPUESTAS.csv: filas con cantidad de columnas incorrecta: {malas}")
            else:
                ok.append(f"MATRIZ_PROPUESTAS.csv: {len(filas) - 1} filas")
    inf.seccion("Síntesis", ok, errores)


def verificar(fase: int, rol: str, clon: Path, base: str | None = None, parcial: bool = False) -> Informe:
    clon = Path(clon).resolve()
    inf = Informe(fase, rol, clon)
    if fase not in C.ROLES_FASE or rol not in C.ROLES_FASE[fase]:
        inf.seccion("Parámetros", errores=[f"el rol {rol} no trabaja en la fase {fase}"])
        return inf
    try:
        C.git(clon, "rev-parse", "--git-dir")
    except (C.ErrorGit, FileNotFoundError, NotADirectoryError):
        inf.seccion("Clon", errores=[f"{clon} no es un repositorio git"])
        return inf
    try:
        inf.base = resolver_base(clon, fase, base)
    except C.ErrorGit as e:
        inf.seccion("Clon", errores=[f"no se pudo determinar el commit base: {e}"])
        return inf
    inf.head = C.git(clon, "rev-parse", "HEAD").strip()

    # --- Rama, aislamiento y push ---
    errores, avisos, ok = [], [], []
    prog = C.git(clon, "config", "--get", "inv.programa", ok=(0, 1)).strip() or "prog-01"
    rama = C.rama_trabajo(prog, fase, rol)
    actual = C.git(clon, "symbolic-ref", "-q", "HEAD", ok=(0, 1)).strip()
    if actual != f"refs/heads/{rama}":
        errores.append(f"HEAD está en {actual or 'un commit suelto'}, se espera refs/heads/{rama}")
    else:
        ok.append(f"rama {rama}")
    if not C.es_ancestro(clon, inf.base, "HEAD"):
        errores.append("la rama no desciende del commit base")
    refs = C.git(clon, "for-each-ref", "--format=%(refname)").split()
    tag_cfg = C.git(clon, "config", "--get", "inv.base-tag", ok=(0, 1)).strip()
    tag_base = f"refs/tags/{tag_cfg or C.tag_fase(prog, fase - 1)}"
    ajenas = [r for r in refs if r not in (f"refs/heads/{rama}", tag_base, "refs/stash")]
    if ajenas:
        msg = "el clon tiene refs ajenas: " + ", ".join(ajenas)
        (errores if fase == 2 else avisos).append(msg)
    else:
        ok.append("el clon sólo tiene su rama y el tag base")
    push = C.git(clon, "remote", "get-url", "--push", "origin", ok=(0, 2, 128)).strip()
    if push and push != "no-push":
        avisos.append(f"el push de origin no está desactivado ({push})")
    inf.seccion("Rama y aislamiento", ok, errores, avisos)

    # --- Cambios ---
    errores, ok = [], []
    cambiadas = rutas_cambiadas(clon, inf.base, "HEAD")
    errores += problemas_de_rutas(cambiadas, fase, rol)
    sucio = C.git_lista_z(clon, "status", "--porcelain=v1", "-z", "--untracked-files=all")
    sucio = [s for s in sucio if len(s) > 3]
    if sucio:
        errores.append("cambios sin commit: " + ", ".join(s[3:] for s in sucio[:10])
                       + (" …" if len(sucio) > 10 else ""))
    if not errores:
        ok.append(f"{len(cambiadas)} archivos cambiados, todos en {C.carpeta_rol(rol)}/; ningún .lean")
    inf.seccion("Cambios respecto de la base", ok, errores)

    # --- Manifiestos de fases anteriores ---
    if fase >= 3:
        errores, ok = [], []
        for f in range(2, fase):
            e = C.comprobar_manifiesto(clon, f)
            errores += e
            if not e:
                ok.append(f"MANIFEST_FASE{f}.sha256 intacto")
        inf.seccion("Congelamiento de fases anteriores", ok, errores)

    verificar_registro(inf, clon, fase, rol, parcial)
    return inf


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--fase", type=int, required=True, choices=[2, 3, 4, 5])
    ap.add_argument("--rol", required=True)
    ap.add_argument("--clon", required=True, type=Path)
    ap.add_argument("--base", help="commit o ref base (por defecto, inv.base del clon)")
    ap.add_argument("--parcial", action="store_true", help="no exigir CHECKPOINT.toml completado")
    ap.add_argument("--json", action="store_true", help="salida JSON")
    a = ap.parse_args(argv)
    inf = verificar(a.fase, a.rol, a.clon, a.base, a.parcial)
    print(inf.json() if a.json else inf.texto())
    return 0 if not inf.errores else 1


if __name__ == "__main__":
    sys.exit(main())
