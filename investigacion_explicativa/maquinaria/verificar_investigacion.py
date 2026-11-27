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
import json
import re
import sys
import tomllib
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import formato
import comun as C  # noqa: E402

NIVELES = ("E0", "E1", "E2", "E3", "E4")
COLUMNAS_MATRIZ = [
    "id", "titulo", "origen", "claims", "madurez", "nivel_explicativo", "antecedentes_verificados",
    "novedad", "profundidad", "solidez",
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


def catalogo_disponible(clon: Path, fase: int) -> dict:
    catalogo = {}
    # En revisiones también se admiten otras revisiones ya presentes en el clon.
    for f in range(2, min(fase + (fase == 3), 5)):
        for rol in C.ROLES_FASE[f]:
            ruta = clon / C.carpeta_rol(rol) / C.CLAIMS_FASE[f]
            datos = _leer(ruta, ruta.name, []) or {}
            for c in datos.get("claim", []) if isinstance(datos.get("claim"), list) else []:
                if isinstance(c, dict) and isinstance(c.get("id"), str):
                    catalogo[c["id"]] = c
    return catalogo


DEBILES = ("argumento_parcial", "conjetura", "intuicion", "hipotesis_de_trabajo", "analogia")


def madurez_dependencias(propios: dict, catalogo: dict, texto: str) -> list[str]:
    errores = []
    for cid, claim in propios.items():
        if (claim.get("estatus"), claim.get("madurez")) != ("demostrado_aqui", "M3"):
            continue
        for dep in claim["depende_de"]:
            if dep not in catalogo:
                continue
            base = catalogo[dep]
            if base.get("estatus") in DEBILES or base.get("madurez") in C.MADUREZ[:-1]:
                patron = rf"^Dependencia declarada:[ \t]*{re.escape(cid)}[ \t]*(?:<-|←)[ \t]*"
                patron += rf"{re.escape(dep)}[ \t]*[—:][^\n]*\w"
                if not re.search(patron, texto, re.M | re.I):
                    errores.append(f"{cid}: dependencia {dep} ({base.get('estatus')}, {base.get('madurez')}) sin declaración")
    return errores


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
        verificar_checkpoint(inf, carpeta, fase, parcial)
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
        # Las etapas de análisis usan ids y listas como claves de diccionario;
        # los errores de tipo ya quedaron en la sección de esquema.
        claims = [c for c in claims if isinstance(c.get("id"), str)
                  and all(isinstance(c.get(k), list) and all(isinstance(v, str) for v in c[k])
                          for k in ("referencias", "depende_de"))]
        if not claims:
            avisos.append(f"{nc} no tiene ningún claim")
    inf.seccion("Esquema de claims y referencias", ok, errores, avisos)

    # --- Referencias citadas y dependencias ---
    errores, ok = [], []
    refs = {}
    registros = [dr]
    if fase == 3:
        registros.insert(0, _leer(carpeta / "REFERENCIAS.toml", "REFERENCIAS.toml", errores))
    for registro in registros:
        if registro and isinstance(registro.get("referencia"), list):
            refs.update({r["clave"]: r.get("verificacion") for r in registro["referencia"]
                         if isinstance(r, dict) and isinstance(r.get("clave"), str)})
    propios = {c["id"]: c for c in claims}
    catalogo = catalogo_disponible(clon, fase) | propios
    citadas = 0
    for c in claims:
        cid = c.get("id", "?")
        for k in c.get("referencias", []) or []:
            citadas += 1
            if k not in refs:
                errores.append(f"{cid}: cita `{k}`, que no está en {nr}")
        if c.get("estatus") == "establecido" and c.get("referencias") and all(
                refs.get(k) == "pendiente" for k in c["referencias"]):
            errores.append(f"{cid}: establecido sólo con referencias pendientes")
        for d in c.get("depende_de", []) or []:
            if d in propios:
                continue
            m = re.match(r"^(L[1-5])-[CR]\d+$", str(d))
            if not m:
                errores.append(f"{cid}: `depende_de` contiene {d!r}, que no es un id de claim")
            elif fase == 2:
                errores.append(f"{cid}: depende de {d}, ajeno o inexistente (en la fase 2 sólo se depende de claims propios)")
            elif d not in catalogo:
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
    texto_i = formato.contenido(pi.read_text(encoding="utf-8")) if pi.exists() else ""
    texto_v = formato.contenido(pv.read_text(encoding="utf-8")) if pv.exists() else ""
    if not pi.exists():
        errores.append(f"falta {ni}")
    errores += formato.etiquetas(texto_i, propios, catalogo, ni)
    errores += madurez_dependencias(propios, catalogo, texto_i)
    if fase in (2, 3):
        errores += formato.propuestas(texto_i, exigir_tabla=(fase == 2 and (not parcial or bool(claims))))
    for k in sorted(claves):
        if not re.search(rf"(?<![\w.:-]){re.escape(k)}(?![\w:-])", texto_v):
            errores.append(f"la referencia `{k}` no aparece en {nv}")
    if not errores:
        ok.append(f"cada claim aparece en {ni}; cada referencia aparece en {nv}")
    inf.seccion("Trazabilidad", ok, errores)

    verificar_checkpoint(inf, carpeta, fase, parcial)


def verificar_checkpoint(inf: Informe, carpeta: Path, fase: int, parcial: bool) -> None:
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
    carpeta = clon / C.carpeta_rol("sintesis")
    for nombre in ("PROBLEMAS_ABIERTOS", "CONJETURAS", "DISCREPANCIAS", "RESULTADOS_NEGATIVOS",
                   "PROGRAMA_INVESTIGACION", "RESUMEN_EJECUTIVO"):
        ruta = carpeta / (nombre + ".md")
        if not ruta.is_file():
            errores.append(f"falta {ruta.name}")
            continue
        lineas = formato.contenido(ruta.read_text(encoding="utf-8")).splitlines()
        if not any(re.search(r"\w", l) and not l.lstrip().startswith("#")
                   and not l.rstrip().endswith(":") for l in lineas):
            errores.append(f"{ruta.name}: falta contenido además de la plantilla")
    p = carpeta / "MATRIZ_PROPUESTAS.csv"
    if not p.is_file():
        errores.append(f"falta {p.name}")
    else:
        catalogo = catalogo_disponible(clon, 5)
        try:
            with p.open(encoding="utf-8", newline="") as archivo:
                lector = csv.DictReader(archivo, strict=True)
                if lector.fieldnames != COLUMNAS_MATRIZ:
                    errores.append(f"{p.name}: el encabezado no es el de la plantilla")
                else:
                    n = 0
                    for n, fila in enumerate(lector, 1):
                        donde = f"{p.name} fila {n + 1}"
                        if None in fila or None in fila.values():
                            errores.append(f"{donde}: cantidad incorrecta de columnas")
                            continue
                        for col in ("id", "titulo", "origen"):
                            if not fila[col].strip():
                                errores.append(f"{donde}: falta {col}")
                        for col, valores in (("madurez", C.MADUREZ), ("nivel_explicativo", NIVELES),
                                             ("antecedentes_verificados", ("sí", "no", "parcial"))):
                            if fila[col].strip() not in valores:
                                errores.append(f"{donde}: {col} inválido")
                        ids = re.split(r"[\s,;]+", fila["claims"].strip())
                        for cid in ids:
                            if cid not in catalogo:
                                errores.append(f"{donde}: claim vacío o inexistente {cid!r}")
                    if not n:
                        errores.append(f"{p.name}: falta al menos una propuesta")
                    else:
                        ok.append(f"{p.name}: {n} propuestas")
        except csv.Error as exc:
            errores.append(f"{p.name}: CSV inválido: {exc}")
    inf.seccion("Síntesis", ok, errores)


def verificar(fase: int, rol: str, clon: Path, base: str | None = None, parcial: bool = False,
              verificador: bool = False) -> Informe:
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
    if verificador:
        ajenas = [r for r in ajenas if not r.startswith("refs/remotes/origin/")]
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
    if verificador:
        prefijo = C.carpeta_rol(rol) + "/"
        sucio = [s for s in sucio if not s.startswith("?? ") or s[3:].startswith(prefijo)]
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
    ap.add_argument("--verificador", action="store_true", help="aceptar refs de origin y archivos sueltos fuera del rol")
    ap.add_argument("--parcial", action="store_true", help="no exigir CHECKPOINT.toml completado")
    ap.add_argument("--json", action="store_true", help="salida JSON")
    a = ap.parse_args(argv)
    inf = verificar(a.fase, a.rol, a.clon, a.base, a.parcial, a.verificador)
    print(inf.json() if a.json else inf.texto())
    return 0 if not inf.errores else 1


if __name__ == "__main__":
    sys.exit(main())
