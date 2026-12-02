#!/usr/bin/env python3
"""Genera, a partir de hoja-de-ruta.toml y del código Lean, todo lo que se
puede deducir sin escribir prosa:

- la sección «Hoja de ruta» del README,
- CONTENTS.md (catálogo navegable de resultados),
- formalization.yaml (catálogo formal, esquema mathlib-initiative v0.4),
- history.md (enunciados y pruebas integrados, por fecha),
- paper/generado/*.tex (estado y resultados para el paper).

El estado de cada objetivo se deduce del código Lean (ver el encabezado de
hoja-de-ruta.toml). Uso:

    python3 scripts/hoja_de_ruta.py          # reescribe todos los archivos
    python3 scripts/hoja_de_ruta.py --check  # falla si alguno está desactualizado
"""
import json
import os
import re
import subprocess
import sys
import tomllib
from dataclasses import dataclass
from graphlib import CycleError, TopologicalSorter
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
REPO = "https://github.com/Mainredd/lean-gaia"
BLOB = f"{REPO}/blob/main"
INICIO = "<!-- hoja-de-ruta:inicio (generado por scripts/hoja_de_ruta.py; no editar a mano) -->"
FIN = "<!-- hoja-de-ruta:fin -->"
AVISO_MD = "<!-- Generado por scripts/hoja_de_ruta.py; no editar a mano. -->"
AVISO_TEX = "% Generado por scripts/hoja_de_ruta.py; no editar a mano."

ESTADOS = {
    # clave: (emoji, texto, estilo mermaid, texto en inglés para el paper)
    "probado": ("✅", "Probado", "fill:#1a7f37,stroke:#1a7f37,color:#ffffff", "Proved"),
    "refutado": ("❌", "Refutado", "fill:#cf222e,stroke:#cf222e,color:#ffffff", "Disproved"),
    "aprobado": ("📝", "Enunciado aprobado, falta la prueba", "fill:#0969da,stroke:#0969da,color:#ffffff", "Stated"),
    "discusion": ("💬", "Enunciado en discusión", "fill:#bf8700,stroke:#bf8700,color:#ffffff", "Under discussion"),
    "pendiente": ("⬜", "Pendiente", "fill:#f6f8fa,stroke:#8c959f,color:#24292f", "Not started"),
}


# ---------------------------------------------------------------- Lean


@dataclass
class Decl:
    nombre: str  # nombre completo
    archivo: str  # ruta relativa a la raíz
    refutacion: bool = False


def cargar_inventario() -> dict:
    fuentes = [p for carpeta in ("Enunciados", "Pruebas")
               for p in (RAIZ / "LeanGaia" / carpeta).rglob("*.lean")]
    compilados = RAIZ / ".lake/build/lib/lean"
    for fuente in [RAIZ / "LeanGaia.lean", *fuentes]:
        olean = compilados / fuente.relative_to(RAIZ).with_suffix(".olean")
        if not olean.exists() or fuente.stat().st_mtime_ns > olean.stat().st_mtime_ns:
            subprocess.run(["lake", "build", "LeanGaia"], cwd=RAIZ, check=True)
            break
    lean = subprocess.run(
        ["lake", "env", "lean", "scripts/Verificar.lean"], cwd=RAIZ,
        env={**os.environ, "LEAN_GAIA_INVENTARIO": "1"}, stdout=subprocess.PIPE, text=True)
    if lean.returncode:
        sys.exit(lean.stdout.strip() or "Falló la verificación de Lean.")

    inventario = json.loads(lean.stdout)
    disco = {p.relative_to(RAIZ).as_posix() for p in fuentes}
    importados = {archivo_modulo(m) for m in inventario["modulos"]}
    errores = []
    if faltan := sorted(disco - importados):
        errores.append("Módulos sin importar en LeanGaia: " + ", ".join(faltan))
    if sobran := sorted(importados - disco):
        errores.append("Módulos importados sin archivo: " + ", ".join(sobran))
    if errores:
        sys.exit("\n".join(errores))
    return inventario


def archivo_modulo(modulo: str) -> str:
    return modulo.replace(".", "/") + ".lean"


@dataclass
class Objetivo:
    datos: dict
    estado: str = "pendiente"
    enunciado: Decl | None = None
    prueba: Decl | None = None

    def __getitem__(self, k):
        return self.datos[k]

    def get(self, k, d=None):
        return self.datos.get(k, d)


def analizar(datos: dict) -> list[Objetivo]:
    inventario = cargar_inventario()
    enunciados = {n: Decl(n, archivo_modulo(m)) for n, m in inventario["enunciados"]}
    pruebas = {}
    for t in inventario["pruebas"]:
        pruebas.setdefault(t["enunciado"], Decl(t["nombre"], archivo_modulo(t["modulo"]), t["refutacion"]))
    objetivos = []
    for o in datos["objetivo"]:
        lean = o.get("lean")
        obj = Objetivo(o, enunciado=enunciados.get(lean), prueba=pruebas.get(lean))
        if obj.prueba:
            obj.estado = "refutado" if obj.prueba.refutacion else "probado"
        elif obj.enunciado:
            obj.estado = "aprobado"
        elif o.get("issue"):
            obj.estado = "discusion"
        objetivos.append(obj)
    return objetivos


# ---------------------------------------------------------------- utilidades


def sin_latex(texto: str) -> str:
    texto = re.sub(r"\\math\w+\s*", "", texto)
    return texto.replace("$", "").replace("\\", "").replace('"', "'")


def nodo(i: str) -> str:
    """Id válido para Mermaid (no admite puntos)."""
    return re.sub(r"[^A-Za-z0-9_]", "_", i)


def barra(hechos: int, total: int, ancho: int = 10) -> str:
    llenos = round(ancho * hechos / total) if total else 0
    return "█" * llenos + "░" * (ancho - llenos)


def link_lean(decl: Decl | None) -> str:
    if not decl:
        return "—"
    return f"[`{decl.nombre.removeprefix('LeanGaia.')}`]({decl.archivo})"


def tex(texto: str) -> str:
    """Escapa texto plano (no matemático) para LaTeX."""
    for a, b in [("\\", r"\textbackslash{}"), ("&", r"\&"), ("%", r"\%"), ("#", r"\#"),
                 ("_", r"\_"), ("{", r"\{"), ("}", r"\}")]:
        texto = texto.replace(a, b)
    return texto


# ---------------------------------------------------------------- README


def generar_readme(datos: dict, objs: list[Objetivo]) -> str:
    etapas = datos["etapa"]
    total = len(objs)
    probados = sum(1 for o in objs if o.estado == "probado")
    l: list[str] = [INICIO, "", "## Hoja de ruta", ""]
    l.append(
        "Los objetivos T1–T10 son los del informe «GAIA: estado del arte, problemas abiertos y "
        "programa de formalización» (`fuentes/`), agrupados por su orden de prioridades (§10). "
        "Los A1–A5 estudian el Transformer y los aprendices de Fong–Spivak–Tuyéras. El estado se calcula "
        "solo a partir del código Lean; los datos están en [`hoja-de-ruta.toml`](hoja-de-ruta.toml). "
        "Resultados en detalle: [`CONTENTS.md`](CONTENTS.md); paper: [`paper/paper.pdf`](paper/paper.pdf)."
    )
    refutados = sum(o.estado == "refutado" for o in objs)
    progreso = f"{probados} de {total} objetivos probados"
    if refutados:
        progreso += f" · {refutados} refutados"
    l += ["", f"**Progreso: {progreso}** `{barra(probados + refutados, total, 20)}`", ""]
    l.append(" · ".join(f"{e[0]} {e[1]}" for e in ESTADOS.values()))
    l += ["", "```mermaid", "flowchart LR"]
    for et in etapas:
        de_etapa = [o for o in objs if o["etapa"] == et["id"]]
        nombre = f"{et['id'][1:]}. {et['titulo']}" + (" ✅" if et.get("hecha") else "")
        l.append(f'  subgraph {et["id"]}["{sin_latex(nombre)}"]')
        if not de_etapa:
            l.append(f'    {et["id"]}x["{sin_latex(et["descripcion"])}"]')
        for o in de_etapa:
            l.append(f'    {nodo(o["id"])}["{o["id"]} · {sin_latex(o["titulo"])}"]:::{o.estado}')
        l.append("  end")
    for o in objs:
        for d in o.get("depende", []):
            l.append(f"  {nodo(d)} --> {nodo(o['id'])}")
    for clave, e in ESTADOS.items():
        l.append(f"  classDef {clave} {e[2]}")
    for o in objs:
        if o.get("issue"):
            l.append(f'  click {nodo(o["id"])} "{REPO}/issues/{o["issue"]}"')
    l += ["```", ""]
    for et in etapas:
        de_etapa = [o for o in objs if o["etapa"] == et["id"]]
        hechos = sum(1 for o in de_etapa if o.prueba)
        if et.get("hecha"):
            cab = f"### {et['id'][1:]}. {et['titulo']} ✅"
        else:
            cab = f"### {et['id'][1:]}. {et['titulo']} — {hechos}/{len(de_etapa)} `{barra(hechos, len(de_etapa))}`"
        l += [cab, "", et["descripcion"], ""]
        if not de_etapa:
            continue
        l += ["| | Objetivo | Enunciado | Mathlib | Issue | Lean |", "|---|---|---|---|---|---|"]
        for o in de_etapa:
            issue = f"[#{o['issue']}]({REPO}/issues/{o['issue']})" if o.get("issue") else "—"
            lean = f"`{o['lean'].removeprefix('LeanGaia.')}`" if o.get("lean") else "—"
            enun = o["enunciado"].replace("|", "\\|")
            l.append(f"| {ESTADOS[o.estado][0]} | **{o['id']}** {o['titulo']} | {enun} | {o['mathlib']} | {issue} | {lean} |")
        l.append("")
    l.append(FIN)
    return "\n".join(l)


# ---------------------------------------------------------------- CONTENTS.md


def generar_contents(datos: dict, objs: list[Objetivo]) -> str:
    probados = sum(1 for o in objs if o.estado == "probado")
    refutados = sum(o.estado == "refutado" for o in objs)
    aprobados = sum(o.estado == "aprobado" for o in objs)
    resueltos = f"{probados} probados" + (f", {refutados} refutados" if refutados else "")
    l = [AVISO_MD, "", "# Catálogo de resultados", ""]
    l.append(f"**{resueltos} y {aprobados} enunciados sin prueba, de {len(objs)} objetivos.** "
             "Para cada objetivo: el enunciado informal, su enunciado y su prueba en Lean, la fuente y el issue. "
             "Lo probado está verificado por Lean (ver `scripts/Verificar.lean`); que el enunciado diga lo que "
             "se quiere lo deciden personas (los marcados *sin revisar* se integraron en modo noche).")
    l += ["", "- Paper (inglés, acumulativo): [`paper/paper.pdf`](paper/paper.pdf)",
          "- Catálogo formal: [`formalization.yaml`](formalization.yaml)",
          "- Historial: [`history.md`](history.md) · Hoja de ruta visual: [README](README.md#hoja-de-ruta)", ""]
    for et in datos["etapa"]:
        de_etapa = [o for o in objs if o["etapa"] == et["id"]]
        if not de_etapa:
            continue
        l += [f"## {et['id'][1:]}. {et['titulo']}", "", et["descripcion"], ""]
        for o in de_etapa:
            e = ESTADOS[o.estado]
            l += [f"### {e[0]} {o['id']}. {o['titulo']}", "", o["enunciado"], ""]
            l.append(f"- **Estado:** {e[1]}")
            l.append(f"- **Enunciado en Lean:** {link_lean(o.enunciado)}")
            l.append(f"- **Prueba en Lean:** {link_lean(o.prueba)}")
            tex_res = RAIZ / "paper" / "resultados" / f"{o['id']}.tex"
            if tex_res.exists():
                l.append(f"- **En el paper:** [`paper/resultados/{o['id']}.tex`](paper/resultados/{o['id']}.tex)")
            l.append(f"- **Fuente:** {o['fuente']}")
            l.append(f"- **Mathlib:** {o['mathlib']}")
            if o.get("depende"):
                l.append(f"- **Depende de:** {', '.join(o['depende'])}")
            if o.get("issue"):
                l.append(f"- **Issue:** [#{o['issue']}]({REPO}/issues/{o['issue']})")
            l.append("")
    return "\n".join(l).rstrip() + "\n"


# ---------------------------------------------------------------- formalization.yaml


def comillas(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def generar_yaml(datos: dict, objs: list[Objetivo]) -> str:
    resueltos = [o for o in objs if o.prueba]
    probados = sum(o.estado == "probado" for o in resueltos)
    refutados = len(resueltos) - probados
    alcance = f"Partial progress: {probados} of {len(objs)} targets proved"
    if refutados:
        alcance += f", {refutados} disproved"
    l = [
        "# yaml-language-server: $schema=https://raw.githubusercontent.com/mathlib-initiative/formalization.yaml/main/schema/formalization.schema.json",
        "# Generado por scripts/hoja_de_ruta.py; no editar a mano.",
        'version: "v0.4"',
        "",
        "project:",
        '  name: "lean-gaia"',
        '  authors: ["The lean-gaia project"]',
        '  license: "NOASSERTION"',
        '  description: "Lean 4 formalization of results on GAIA (Mahadevan 2024), Categories for AGI (Mahadevan 2026) and the Transformer."',
        "  repository: " + comillas(REPO),
        "",
        "sources:",
    ]
    for s in datos.get("fuente", []):
        l += [f"  - title: {comillas(s['titulo'])}",
              f"    authors: [{', '.join(comillas(a) for a in s['autores'])}]",
              f"    id: {comillas(s['id'])}",
              f"    type: {s['tipo']}", ""]
    l += ["related_formalizations:",
          "  - id: https://github.com/leanprover-community/mathlib4",
          "    relationship: builds-on", "",
          "  - id: https://github.com/leanprover/lean4",
          "    relationship: builds-on", "",
          "status:",
          f"  scope: {comillas(alcance + '.')}",
          "  main_results:"]
    if not resueltos:
        l[-1] += " []"
    for o in resueltos:
        l += [f"    - declaration: {o.prueba.nombre}",
              f"      statement: {o['lean']}",
              f"      status: {'DISPROVED' if o.prueba.refutacion else 'PROVED'}",
              f"      file: {o.prueba.archivo}",
              f"      target: {o['id']}", ""]
    l += ["automation:", "  methods:", "    - method: agent", "",
          "review:", "  status: unchecked", ""]
    return "\n".join(l)


# ---------------------------------------------------------------- history.md


def generar_history() -> str:
    try:
        salida = subprocess.run(
            ["git", "log", "--merges", "--first-parent", "--diff-merges=first-parent", "--no-patch",
             "--format=%as%x00%s%x00%b", "-z", "HEAD", "--", "LeanGaia/Enunciados", "LeanGaia/Pruebas"],
            cwd=RAIZ, capture_output=True, text=True, check=True).stdout
    except (subprocess.CalledProcessError, FileNotFoundError):
        salida = ""
    por_fecha: dict[str, list[str]] = {}
    campos = iter(salida.split("\0"))
    for fecha, asunto, cuerpo in zip(campos, campos, campos):
        titulo = cuerpo.strip().splitlines()[0] if cuerpo.strip() and asunto.startswith("Merge pull request") else asunto
        por_fecha.setdefault(fecha, []).append(titulo)
    l = [AVISO_MD, "", "# Historial", "",
         "Enunciados y pruebas integrados en `main`, del más reciente al más viejo "
         "(sale de los merges de los pull requests).", ""]
    for fecha, titulos in por_fecha.items():
        l += [f"## {fecha}", ""] + [f"- {t}" for t in titulos] + [""]
    return "\n".join(l).rstrip() + "\n"


# ---------------------------------------------------------------- paper


def generar_paper(datos: dict, objs: list[Objetivo]) -> dict[str, str]:
    resultados = [AVISO_TEX, ""]
    faltan = []
    for et in datos["etapa"]:
        de_etapa = [o for o in objs if o["etapa"] == et["id"]]
        if not de_etapa:
            continue
        con_texto = [o for o in de_etapa if o.prueba and (RAIZ / "paper" / "resultados" / f"{o['id']}.tex").exists()]
        faltan += [o for o in de_etapa if o.prueba and o not in con_texto]
        if not con_texto:
            continue
        resultados.append(f"\\section{{{tex(et.get('titulo_en', et['titulo']))}}}")
        resultados.append(f"\\label{{sec:{et['id']}}}")
        resultados += [f"\\input{{resultados/{o['id']}}}" for o in con_texto] + [""]
    if faltan:
        resultados += ["\\section*{Verified results awaiting a write-up}", "\\begin{itemize}"]
        resultados += [f"  \\item {o['id']}: \\leanref{{{o.prueba.nombre}}}{{{o.prueba.archivo}}}" for o in faltan]
        resultados += ["\\end{itemize}", ""]
    estado = [AVISO_TEX, "", "{\\small", "\\begin{longtable}{@{}lp{4.6cm}lp{5.4cm}@{}}", "\\toprule",
              "Id & Target & Status & Lean statement \\\\", "\\midrule", "\\endhead"]
    for o in objs:
        lean = (f"\\leanlink{{{o.enunciado.nombre.removeprefix('LeanGaia.')}}}{{{o.enunciado.archivo}}}"
                if o.enunciado else "---")
        titulo = o.get("titulo_en", o["titulo"])
        estado.append(f"{o['id']} & {titulo if '$' in titulo else tex(titulo)} & {ESTADOS[o.estado][3]} & {lean} \\\\")
    estado += ["\\bottomrule", "\\end{longtable}", "}", ""]
    return {"paper/generado/resultados.tex": "\n".join(resultados),
            "paper/generado/estado.tex": "\n".join(estado)}



# ---------------------------------------------------------------- preguntas abiertas

ESTADOS_PREGUNTA = {"abierta": "❓", "en curso": "🔄", "resuelta": "✅", "descartada": "✖️"}
PRIORIDAD = {1: "alta", 2: "media", 3: "baja"}


def cargar_preguntas() -> dict:
    ruta = RAIZ / "preguntas-abiertas.toml"
    if not ruta.exists():
        return {"linea": [], "pregunta": []}
    return tomllib.loads(ruta.read_text(encoding="utf-8"))


def derivados(objs: list[Objetivo], pid: str) -> list[Objetivo]:
    return [o for o in objs if o.get("pregunta") == pid]


def generar_preguntas(preg: dict, objs: list[Objetivo]) -> str:
    ps = preg["pregunta"]
    l = [AVISO_MD, "", "# Preguntas abiertas", ""]
    l.append(f"**{len(ps)} preguntas** · " + " · ".join(
        f"{e} {sum(1 for p in ps if p['estado'] == k)} {k}" for k, e in ESTADOS_PREGUNTA.items()) + ".")
    l += ["", "Salen de [`preguntas-abiertas.toml`](preguntas-abiertas.toml). Las de origen *informe* las "
          "formularon Leonardo y Carina (reconstruidas en el informe de `fuentes/`); las de origen *agente* "
          "las propuso un agente y no se trabajan hasta que una persona las aprueba. Cuando la cola de "
          "objetivos se vacía, el agente investigador toma la pregunta aprobada de mayor prioridad y la "
          "desarma en objetivos (los «pasos»), que entran al ciclo normal.", ""]
    for ln in preg["linea"]:
        de_linea = [p for p in ps if p["linea"] == ln["id"]]
        if not de_linea:
            continue
        l += [f"## {ln['titulo']}", "", "| | Id | Pregunta | Prioridad | Tipo | Origen | Pasos | Issue |",
              "|---|---|---|---|---|---|---|---|"]
        for p in de_linea:
            pasos = derivados(objs, p["id"])
            txt_pasos = ", ".join(f"{ESTADOS[o.estado][0]} {o['id']}" for o in pasos) or "—"
            issue = f"[#{p['issue']}]({REPO}/issues/{p['issue']})" if p.get("issue") else "—"
            origen = p["origen"] + ("" if p.get("aprobada") else " (sin aprobar)")
            texto = p["pregunta"].replace("|", "\\|")
            if p.get("notas"):
                texto += f"<br>*{p['notas']}*"
            l.append(f"| {ESTADOS_PREGUNTA.get(p['estado'], '?')} | **{p['id']}** | {texto} | "
                     f"{PRIORIDAD.get(p['prioridad'], '?')} | {p['tipo']} | {origen} | {txt_pasos} | {issue} |")
        l.append("")
    return "\n".join(l).rstrip() + "\n"


def resumen_preguntas_readme(preg: dict) -> str:
    ps = preg["pregunta"]
    if not ps:
        return ""
    abiertas = [p for p in ps if p["estado"] in ("abierta", "en curso") and p.get("aprobada")]
    abiertas.sort(key=lambda p: (p["prioridad"], int(p["id"][1:])))
    l = ["### Preguntas abiertas", "",
         f"{len(ps)} preguntas en [`PREGUNTAS.md`](PREGUNTAS.md) · " + " · ".join(
             f"{e} {sum(1 for p in ps if p['estado'] == k)} {k}" for k, e in ESTADOS_PREGUNTA.items())
         + ". Las próximas que toma el agente investigador:", ""]
    for p in abiertas[:5]:
        l.append(f"- {ESTADOS_PREGUNTA[p['estado']]} **{p['id']}** {p['pregunta']}")
    return "\n".join(l) + "\n\n"


# ---------------------------------------------------------------- main


def validar_catalogos(datos: dict, preg: dict) -> None:
    ids = set()
    for tabla in (datos.get("fuente", []), datos["etapa"], datos["objetivo"], preg["linea"], preg["pregunta"]):
        for fila in tabla:
            if fila["id"] in ids:
                sys.exit(f"ID duplicado: {fila['id']}")
            ids.add(fila["id"])
    etapas = {e["id"] for e in datos["etapa"]}
    preguntas = {p["id"] for p in preg["pregunta"]}
    lineas = {linea["id"] for linea in preg["linea"]}
    grafo = {o["id"]: o.get("depende", []) for o in datos["objetivo"]}
    for o in datos["objetivo"]:
        if o.get("etapa") not in etapas:
            sys.exit(f"{o['id']}: etapa inexistente: {o.get('etapa')}")
        if "pregunta" in o and o["pregunta"] not in preguntas:
            sys.exit(f"{o['id']}: pregunta inexistente: {o['pregunta']}")
        for d in grafo[o["id"]]:
            if d not in grafo:
                sys.exit(f"{o['id']} depende de {d}, que no existe")
    try:
        TopologicalSorter(grafo).prepare()
    except CycleError as e:
        sys.exit("Ciclo en depende: " + " → ".join(e.args[1]))
    for p in preg["pregunta"]:
        if p["linea"] not in lineas:
            sys.exit(f"{p['id']}: línea inexistente: {p['linea']}")
        for r in p.get("relacion", []):
            if r not in grafo:
                sys.exit(f"{p['id']} se relaciona con {r}, que no existe")


def main() -> int:
    datos = tomllib.loads((RAIZ / "hoja-de-ruta.toml").read_text(encoding="utf-8"))
    preg = cargar_preguntas()
    validar_catalogos(datos, preg)
    objs = analizar(datos)

    archivos: dict[str, str] = {}
    readme = (RAIZ / "README.md").read_bytes().decode("utf-8")
    if readme.count(INICIO) != 1 or readme.count(FIN) != 1 or readme.index(INICIO) > readme.index(FIN):
        sys.exit("El README debe tener un par de marcadores ordenados de la hoja de ruta.")
    antes, resto = readme.split(INICIO)
    _, despues = resto.split(FIN)
    bloque = generar_readme(datos, objs).removesuffix(FIN) + resumen_preguntas_readme(preg) + FIN
    archivos["README.md"] = antes + bloque + despues
    archivos["CONTENTS.md"] = generar_contents(datos, objs)
    archivos["formalization.yaml"] = generar_yaml(datos, objs)
    archivos["history.md"] = generar_history()
    archivos.update(generar_paper(datos, objs))
    archivos["PREGUNTAS.md"] = generar_preguntas(preg, objs)

    desactualizados = []
    for ruta, contenido in archivos.items():
        p = RAIZ / ruta
        nuevo = contenido.encode("utf-8")
        if not p.exists() or p.read_bytes() != nuevo:
            desactualizados.append(ruta)
            if "--check" not in sys.argv:
                p.parent.mkdir(parents=True, exist_ok=True)
                p.write_bytes(nuevo)
    if "--check" in sys.argv:
        if desactualizados:
            print("Desactualizados: " + ", ".join(desactualizados) + ". Correr `python3 scripts/hoja_de_ruta.py`.")
            return 1
        print("Todo al día.")
        return 0
    print("Actualizados: " + (", ".join(desactualizados) or "nada"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
