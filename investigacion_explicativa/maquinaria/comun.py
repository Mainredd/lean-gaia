"""Funciones comunes de la maquinaria de investigación (sólo biblioteca estándar).

Lo usan verificar_investigacion.py, congelar.py, precheck.py, checkpoint.py y
estado.py. No hace red.
"""

from __future__ import annotations

import datetime as _dt
import hashlib
import json
import os
import re
import subprocess
import tomllib
from pathlib import Path

# --- Ubicaciones -------------------------------------------------------------

MAQUINARIA = Path(__file__).resolve().parent
CARPETA = "investigacion_explicativa"  # carpeta de la investigación, relativa a la raíz del repo
ESTADO_POR_DEFECTO = MAQUINARIA.parent / "estado.toml"
CHECKPOINT_POR_DEFECTO = MAQUINARIA.parent / "CHECKPOINT.md"

# Carpeta de cada rol, relativa a CARPETA.
CARPETAS_ROL = {
    "L1": "L1_fundamentos_categoricos",
    "L2": "L2_fundamentos_aprendizaje",
    "L3": "L3_ejemplos_obstrucciones",
    "L4": "L4_marcos_alternativos",
    "L5": "L5_referee",
    "sintesis": "sintesis",
}

# Roles que trabajan en cada fase.
ROLES_FASE = {
    2: ["L1", "L2", "L3", "L4"],
    3: ["L1", "L2", "L3", "L4"],
    4: ["L5"],
    5: ["sintesis"],
}

# Archivos que se escriben en cada fase (dentro de la carpeta del rol).
# Lo que no figura acá (PROTOCOLO.md, archivos de otra fase) no se toca.
INFORME_FASE = {2: "INFORME_INDEPENDIENTE.md", 3: "INFORME_REVISION.md", 4: "DICTAMEN.md"}
CLAIMS_FASE = {2: "CLAIMS.toml", 3: "CLAIMS_REVISION.toml", 4: "CLAIMS.toml"}
REFERENCIAS_FASE = {2: "REFERENCIAS.toml", 3: "REFERENCIAS_REVISION.toml", 4: "REFERENCIAS.toml"}
# Dónde tiene que aparecer cada clave de referencia (vista legible).
VISTA_FUENTES_FASE = {2: "FUENTES.md", 3: "INFORME_REVISION.md", 4: "FUENTES.md"}
# Archivos de la fase 3 que existen como plantilla desde la fase 1 y no se tocan en la fase 2.
ARCHIVOS_FASE3 = ["INFORME_REVISION.md", "CLAIMS_REVISION.toml", "REFERENCIAS_REVISION.toml"]
# Nunca entran en un manifiesto: estado operativo, no contenido.
FUERA_DE_MANIFIESTO = {"CHECKPOINT.toml"}
PROTOCOLO_ROL = "PROTOCOLO.md"

# Etiqueta por rol al congelar cada fase.
SUFIJO_TAG_ROL = {2: "independiente", 3: "revision", 4: "dictamen", 5: "final"}

ESTATUS = [
    "establecido",
    "demostrado_aqui",
    "argumento_parcial",
    "conjetura",
    "hipotesis_de_trabajo",
    "intuicion",
    "analogia",
    "refutado",
]
MADUREZ = ["M0", "M1", "M2", "M3"]
VERIFICACION_REF = ["verificada", "pendiente"]
ESTADOS_CHECKPOINT = ["en_progreso", "completado", "bloqueado"]

ESTADOS_TAREA = [
    "pendiente",    # no lanzada
    "en_curso",     # hay un agente trabajando
    "entregado",    # el agente terminó; la coordinadora tiene que actuar
    "verificando",  # pasó la verificación mecánica; espera la verificación cruzada
    "corregir",     # devuelta al autor con observaciones
    "congelado",    # integrada y etiquetada (investigación, revisión, dictamen, síntesis)
    "cerrado",      # verificación cruzada terminada
    "bloqueado",    # necesita decisión humana
]
TERMINALES = {"congelado", "cerrado"}
TIPOS_TAREA = ["investigacion", "revision", "referee", "sintesis", "verificacion", "verificacion_secundaria"]

RE_CLAVE = re.compile(r"^[A-Za-z][A-Za-z0-9_.:-]*$")
RE_ARXIV = re.compile(r"^(\d{4}\.\d{4,5}|[a-z-]+(\.[A-Z]{2})?/\d{7})(v\d+)?$")
RE_DOI = re.compile(r"^10\.\d{4,9}/\S+$")


def re_claim(rol: str, fase: int) -> re.Pattern:
    """Formato de id de claim: L1-C01 (fase 2 y L5), L1-R01 (fase 3)."""
    letra = "R" if fase == 3 else "C"
    return re.compile(rf"^{re.escape(rol)}-{letra}\d{{2,3}}$")


RE_CLAIM_CUALQUIERA = re.compile(r"^L[1-5]-[CR]\d{2,3}$")


def ahora_iso() -> str:
    return _dt.datetime.now(_dt.timezone.utc).astimezone().replace(microsecond=0).isoformat()


def leer_iso(texto: str) -> _dt.datetime | None:
    if not texto:
        return None
    try:
        d = _dt.datetime.fromisoformat(texto)
    except ValueError:
        return None
    if d.tzinfo is None:
        d = d.astimezone()
    return d


# --- TOML --------------------------------------------------------------------

def leer_toml(ruta: Path) -> dict:
    with open(ruta, "rb") as f:
        return tomllib.load(f)


def _valor_toml(v) -> str:
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, int):
        return str(v)
    if isinstance(v, str):
        return json.dumps(v, ensure_ascii=False)
    if isinstance(v, list):
        return "[" + ", ".join(_valor_toml(x) for x in v) + "]"
    raise TypeError(f"tipo no soportado en estado.toml: {type(v).__name__}")


CABECERA_ESTADO = """\
# Estado del programa de investigación.
#
# Lo escriben sólo la coordinadora o los scripts de maquinaria/ (estado.py,
# congelar.py). Los investigadores no lo editan. CHECKPOINT.md se genera desde
# acá con `python3 investigacion_explicativa/maquinaria/checkpoint.py`.
#
# Estados de tarea: pendiente | en_curso | entregado | verificando | corregir |
#                   congelado | cerrado | bloqueado
#   pendiente   -> en_curso     al lanzar (estado.py marcar ID en_curso)
#   en_curso    -> entregado    el agente terminó (CHECKPOINT.toml estado = completado)
#   entregado   -> verificando  pasó verificar_investigacion.py (investigación/revisión/...)
#   entregado   -> corregir     no pasó, o la verificación cruzada pidió cambios
#   verificando -> congelado    congelar.py, con la verificación cruzada aprobada
#   verificación: pendiente -> en_curso -> entregado -> cerrado (veredicto aprobado)
#                 o vuelve a pendiente si el autor tiene que corregir
# Una tarea está lista si está pendiente o en corregir, su fase <= fase_actual y
# todo lo de depende_de está congelado o cerrado. Una verificación está lista si
# sus entregas pasaron a `verificando`; una secundaria espera al congelamiento.
# La auditoría consolidada recibe las cuatro revisiones y se cierra al congelar la última.
"""

ORDEN_CLAVES_TAREA = [
    "id", "fase", "tipo", "rol", "lote", "agente", "modelo", "esfuerzo", "estado",
    "depende_de", "verifica", "clon", "rama", "intentos", "inicio", "ultimo_commit",
    "tag", "veredicto", "salida", "nota",
]


def escribir_estado(estado: dict, ruta: Path) -> None:
    """Escribe estado.toml con formato fijo (los comentarios a mano se pierden)."""
    lineas = [CABECERA_ESTADO]
    for seccion in [k for k, v in estado.items() if isinstance(v, dict)]:
        lineas.append(f"[{seccion}]")
        for k, v in estado[seccion].items():
            lineas.append(f"{k} = {_valor_toml(v)}")
        lineas.append("")
    for t in estado.get("tarea", []):
        lineas.append("[[tarea]]")
        claves = [k for k in ORDEN_CLAVES_TAREA if k in t] + [k for k in t if k not in ORDEN_CLAVES_TAREA]
        for k in claves:
            lineas.append(f"{k} = {_valor_toml(t[k])}")
        lineas.append("")
    texto = "\n".join(lineas).rstrip("\n") + "\n"
    tomllib.loads(texto)  # nunca escribir algo que no se pueda volver a leer
    tmp = ruta.with_suffix(".toml.tmp")
    tmp.write_text(texto, encoding="utf-8")
    os.replace(tmp, ruta)


def objetivos_verificacion(t: dict) -> list[str]:
    valor = t.get("verifica")
    if isinstance(valor, list):
        return valor
    return [valor] if valor else []


def es_verificacion(t: dict) -> bool:
    return t.get("tipo") in ("verificacion", "verificacion_secundaria")


def validar_estado(estado: dict) -> list[str]:
    errores = []
    prog = estado.get("programa")
    if not isinstance(prog, dict):
        return ["falta la tabla [programa]"]
    for k in ["id", "rama", "tag_base", "commit_base", "fase_actual", "concurrencia_max"]:
        if k not in prog:
            errores.append(f"[programa] sin `{k}`")
    limite = prog.get("max_rondas_correccion", 1)
    if type(limite) is not int or limite < 0:
        errores.append("max_rondas_correccion debe ser un entero no negativo")
    tareas = estado.get("tarea", [])
    ids = [t.get("id") for t in tareas]
    for i in {x for x in ids if ids.count(x) > 1}:
        errores.append(f"id de tarea repetido: {i}")
    conocidos = set(ids)
    for t in tareas:
        tid = t.get("id", "?")
        if t.get("estado") not in ESTADOS_TAREA:
            errores.append(f"{tid}: estado inválido {t.get('estado')!r}")
        if t.get("tipo") not in TIPOS_TAREA:
            errores.append(f"{tid}: tipo inválido {t.get('tipo')!r}")
        if not isinstance(t.get("fase"), int):
            errores.append(f"{tid}: `fase` tiene que ser entero")
        for d in t.get("depende_de", []):
            if d not in conocidos:
                errores.append(f"{tid}: depende de una tarea inexistente {d}")
        if es_verificacion(t):
            objetivos = objetivos_verificacion(t)
            if not objetivos or any(not isinstance(d, str) or d not in conocidos for d in objetivos):
                errores.append(f"{tid}: `verifica` debe nombrar tareas existentes")
        rondas = t.get("rondas_correccion", 0)
        if type(rondas) is not int or rondas < 0:
            errores.append(f"{tid}: número inválido de rondas")
    return errores


def cargar_estado(ruta: Path | None = None) -> dict:
    ruta = Path(ruta) if ruta else ESTADO_POR_DEFECTO
    estado = leer_toml(ruta)
    errores = validar_estado(estado)
    if errores:
        raise ValueError("estado.toml inválido:\n  " + "\n  ".join(errores))
    return estado


def tarea(estado: dict, tid: str) -> dict:
    for t in estado.get("tarea", []):
        if t["id"] == tid:
            return t
    raise KeyError(f"no hay tarea {tid} en estado.toml")


def ruta_clon(estado: dict, t: dict, ruta_estado: Path) -> Path | None:
    """Ruta del clon de una tarea: `clon` si está, si no <rutas.clones>/<id>."""
    if t.get("clon"):
        p = Path(os.path.expanduser(t["clon"]))
    else:
        base = estado.get("rutas", {}).get("clones", "")
        if not base:
            return None
        p = Path(os.path.expanduser(base)) / t["id"]
    if not p.is_absolute():
        p = (Path(ruta_estado).resolve().parent / p).resolve()
    return p


def tag_rol(prog: str, rol: str, fase: int) -> str:
    return f"inv/{prog}/{rol}-{SUFIJO_TAG_ROL[fase]}"


def tag_fase(prog: str, fase: int) -> str:
    if fase == 1:
        return f"inv/{prog}-fase1-base"
    return f"inv/{prog}-fase{fase}-congelada"


def rama_trabajo(prog: str, fase: int, rol: str) -> str:
    return f"inv/{prog}/fase{fase}-{rol}"


def ruta_manifiesto(fase: int) -> str:
    return f"{CARPETA}/verificacion/MANIFEST_FASE{fase}.sha256"


def carpeta_rol(rol: str) -> str:
    return f"{CARPETA}/{CARPETAS_ROL[rol]}"


# --- git ---------------------------------------------------------------------

class ErrorGit(RuntimeError):
    pass


def git(repo: Path, *args: str, entrada: bytes | None = None, ok=(0,)) -> str:
    p = subprocess.run(["git", "-C", str(repo), *args], input=entrada, capture_output=True)
    if p.returncode not in ok:
        raise ErrorGit(f"git {' '.join(args)}: {p.stderr.decode(errors='replace').strip()}")
    return p.stdout.decode(errors="replace")


def es_ancestro(repo: Path, a: str, b: str) -> bool:
    p = subprocess.run(["git", "-C", str(repo), "merge-base", "--is-ancestor", a, b], capture_output=True)
    return p.returncode == 0


def git_lista_z(repo: Path, *args: str) -> list[str]:
    return [x for x in git(repo, *args).split("\0") if x]


# --- Manifiestos -------------------------------------------------------------

def sha256_archivo(p: Path) -> str:
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for bloque in iter(lambda: f.read(1 << 16), b""):
            h.update(bloque)
    return h.hexdigest()


def leer_manifiesto(ruta: Path) -> list[tuple[str, str]]:
    """Formato de `sha256sum`: «<hash>  <ruta>», rutas relativas a la raíz."""
    filas = []
    for linea in ruta.read_text(encoding="utf-8").splitlines():
        if not linea.strip() or linea.startswith("#"):
            continue
        h, _, p = linea.partition("  ")
        filas.append((h.strip(), p.lstrip("*")))
    return filas


def comprobar_manifiesto(raiz: Path, fase: int) -> list[str]:
    """Errores si el manifiesto de `fase` falta o algún archivo cambió."""
    m = raiz / ruta_manifiesto(fase)
    if not m.exists():
        return [f"falta {ruta_manifiesto(fase)}"]
    errores = []
    for h, p in leer_manifiesto(m):
        f = raiz / p
        if not f.exists():
            errores.append(f"{p}: listado en MANIFEST_FASE{fase} pero no existe")
        elif sha256_archivo(f) != h:
            errores.append(f"{p}: cambió desde el congelamiento de la fase {fase}")
    return errores


def archivos_manifiesto(raiz: Path, fase: int) -> list[str]:
    """Archivos versionados que congela el cierre de `fase`."""
    previos = set()
    for f in range(2, fase):
        m = raiz / ruta_manifiesto(f)
        if m.exists():
            previos |= {p for _, p in leer_manifiesto(m)}
    versionados = git_lista_z(raiz, "ls-files", "-z")
    salida = []
    for rol in ROLES_FASE[fase]:
        pref = carpeta_rol(rol) + "/"
        for p in versionados:
            if not p.startswith(pref) or p in previos:
                continue
            nombre = p[len(pref):]
            if nombre in FUERA_DE_MANIFIESTO:
                continue
            if fase == 2 and nombre in ARCHIVOS_FASE3:
                continue
            salida.append(p)
    return sorted(salida)


def escribir_manifiesto(raiz: Path, fase: int) -> Path:
    destino = raiz / ruta_manifiesto(fase)
    destino.parent.mkdir(parents=True, exist_ok=True)
    lineas = [f"{sha256_archivo(raiz / p)}  {p}" for p in archivos_manifiesto(raiz, fase)]
    destino.write_text("\n".join(lineas) + "\n", encoding="utf-8")
    return destino


# --- Esquemas de los archivos de registro --------------------------------------

def _str_no_vacio(x) -> bool:
    return isinstance(x, str) and x.strip() != ""


def _lista_str(x) -> bool:
    return isinstance(x, list) and all(isinstance(e, str) for e in x)


def validar_referencias(datos: dict, nombre: str, raiz: Path | None = None) -> tuple[list[str], list[str], set[str]]:
    """Devuelve (errores, advertencias, claves)."""
    errores, avisos, claves = [], [], set()
    permitidas = {"referencia"}
    for k in datos:
        if k not in permitidas:
            errores.append(f"{nombre}: clave de primer nivel desconocida `{k}` (se espera [[referencia]])")
    refs = datos.get("referencia", [])
    if not isinstance(refs, list):
        return [f"{nombre}: `referencia` tiene que ser un arreglo de tablas [[referencia]]"], avisos, claves
    for i, r in enumerate(refs, 1):
        donde = f"{nombre} referencia #{i}"
        if not isinstance(r, dict):
            errores.append(f"{donde}: se espera una tabla de referencia")
            continue
        c = r.get("clave")
        if not (isinstance(c, str) and RE_CLAVE.match(c)):
            errores.append(f"{donde}: `clave` falta o no tiene formato válido")
        else:
            donde = f"{nombre} [{c}]"
            if c in claves:
                errores.append(f"{donde}: clave repetida")
            claves.add(c)
        a = r.get("autores")
        if not (_lista_str(a) and a and all(_str_no_vacio(x) for x in a)):
            errores.append(f"{donde}: `autores` tiene que ser una lista no vacía de textos")
        if not _str_no_vacio(r.get("titulo")):
            errores.append(f"{donde}: falta `titulo`")
        anio = r.get("anio")
        if not (isinstance(anio, int) and not isinstance(anio, bool) and 1500 <= anio <= 2100):
            errores.append(f"{donde}: `anio` tiene que ser un entero (año)")
        ids = {k: r.get(k) for k in ("arxiv", "doi", "archivo", "isbn", "url") if r.get(k)}
        for k, v in ids.items():
            if not isinstance(v, str):
                errores.append(f"{donde}: `{k}` tiene que ser texto")
        if isinstance(ids.get("arxiv"), str) and not RE_ARXIV.match(ids["arxiv"]):
            errores.append(f"{donde}: `arxiv` no tiene formato de identificador arXiv ({ids['arxiv']!r})")
        if isinstance(ids.get("doi"), str) and not RE_DOI.match(ids["doi"]):
            errores.append(f"{donde}: `doi` no tiene formato de DOI ({ids['doi']!r})")
        if isinstance(ids.get("archivo"), str):
            arch = ids["archivo"]
            if Path(arch).is_absolute() or ".." in Path(arch).parts:
                errores.append(f"{donde}: `archivo` tiene que ser una ruta relativa a la raíz del repositorio")
            elif raiz is not None and not (raiz / arch).exists():
                errores.append(f"{donde}: `archivo` no existe: {arch}")
        if not any(k in ids for k in ("arxiv", "doi", "archivo", "isbn", "url")):
            errores.append(f"{donde}: hace falta `arxiv`, `doi` o `archivo` (o, si no hay, `isbn`/`url`)")
        elif not any(k in ids for k in ("arxiv", "doi", "archivo")):
            avisos.append(f"{donde}: sólo tiene `isbn`/`url`; no se puede verificar automáticamente")
        v = r.get("verificacion")
        if v not in VERIFICACION_REF:
            errores.append(f"{donde}: `verificacion` tiene que ser {' | '.join(VERIFICACION_REF)}")
        ub = r.get("ubicacion")
        if ub is not None and not isinstance(ub, str):
            errores.append(f"{donde}: `ubicacion` tiene que ser texto")
        if v == "verificada" and not _str_no_vacio(ub):
            errores.append(f"{donde}: una referencia `verificada` necesita `ubicacion` (sección, teorema o página)")
    return errores, avisos, claves


def validar_claims(datos: dict, nombre: str, rol: str, fase: int) -> tuple[list[str], list[str], list[dict]]:
    """Esquema de CLAIMS*.toml. Devuelve (errores, advertencias, claims)."""
    errores, avisos = [], []
    for k in datos:
        if k != "claim":
            errores.append(f"{nombre}: clave de primer nivel desconocida `{k}` (se espera [[claim]])")
    claims = datos.get("claim", [])
    if not isinstance(claims, list):
        return [f"{nombre}: `claim` tiene que ser un arreglo de tablas [[claim]]"], avisos, []
    patron = re_claim(rol, fase)
    vistos = set()
    for i, c in enumerate(claims, 1):
        if not isinstance(c, dict):
            errores.append(f"{nombre} claim #{i}: se espera una tabla")
            continue
        cid = c.get("id")
        donde = f"{nombre} claim #{i}"
        if not (isinstance(cid, str) and patron.match(cid)):
            ej = f"{rol}-{'R' if fase == 3 else 'C'}01"
            errores.append(f"{donde}: `id` falta o no tiene el formato {ej}")
        else:
            donde = f"{nombre} [{cid}]"
            if cid in vistos:
                errores.append(f"{donde}: id repetido")
            vistos.add(cid)
        if not _str_no_vacio(c.get("resumen")):
            errores.append(f"{donde}: falta `resumen`")
        if c.get("estatus") not in ESTATUS:
            errores.append(f"{donde}: `estatus` tiene que ser uno de {', '.join(ESTATUS)}")
        if c.get("madurez") not in MADUREZ:
            errores.append(f"{donde}: `madurez` tiene que ser M0, M1, M2 o M3")
        for k in ("depende_de", "referencias"):
            if not _lista_str(c.get(k, None)):
                errores.append(f"{donde}: `{k}` tiene que ser una lista de textos (puede ser vacía)")
        if not _str_no_vacio(c.get("seccion")):
            errores.append(f"{donde}: falta `seccion` (dónde está en el informe)")
        if c.get("estatus") == "establecido" and not c.get("referencias"):
            errores.append(f"{donde}: un claim `establecido` necesita al menos una referencia")
    return errores, avisos, [c for c in claims if isinstance(c, dict)]


def validar_checkpoint(datos: dict, nombre: str) -> list[str]:
    errores = []
    if not isinstance(datos.get("fase"), int):
        errores.append(f"{nombre}: `fase` tiene que ser entero")
    if datos.get("estado") not in ESTADOS_CHECKPOINT:
        errores.append(f"{nombre}: `estado` tiene que ser {' | '.join(ESTADOS_CHECKPOINT)}")
    if not _lista_str(datos.get("bloques_completos")):
        errores.append(f"{nombre}: `bloques_completos` tiene que ser una lista de textos")
    if not isinstance(datos.get("bloque_actual"), str):
        errores.append(f"{nombre}: `bloque_actual` tiene que ser texto")
    if not _lista_str(datos.get("pendientes")):
        errores.append(f"{nombre}: `pendientes` tiene que ser una lista de textos")
    return errores
