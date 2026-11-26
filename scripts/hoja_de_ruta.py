#!/usr/bin/env python3
"""Genera la sección «Hoja de ruta» del README a partir de hoja-de-ruta.toml.

El estado de cada objetivo se deduce del código Lean (ver el encabezado de
hoja-de-ruta.toml). Uso:

    python3 scripts/hoja_de_ruta.py          # reescribe el README
    python3 scripts/hoja_de_ruta.py --check  # falla si el README está desactualizado
"""
import re
import sys
import tomllib
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
REPO = "https://github.com/Mainredd/lean-gaia"
INICIO = "<!-- hoja-de-ruta:inicio (generado por scripts/hoja_de_ruta.py; no editar a mano) -->"
FIN = "<!-- hoja-de-ruta:fin -->"

ESTADOS = {
    # clave: (emoji, texto, estilo mermaid)
    "probado": ("✅", "Probado", "fill:#1a7f37,stroke:#1a7f37,color:#ffffff"),
    "aprobado": ("📝", "Enunciado aprobado, falta la prueba", "fill:#0969da,stroke:#0969da,color:#ffffff"),
    "discusion": ("💬", "Enunciado en discusión", "fill:#bf8700,stroke:#bf8700,color:#ffffff"),
    "pendiente": ("⬜", "Pendiente", "fill:#f6f8fa,stroke:#8c959f,color:#24292f"),
}


def declaraciones(carpeta: str, patron: str) -> list[tuple[str, str]]:
    """(espacio de nombres, captura) de cada línea que cumple `patron`."""
    salida = []
    for archivo in sorted((RAIZ / carpeta).rglob("*.lean")):
        pila: list[str] = []
        for linea in archivo.read_text(encoding="utf-8").splitlines():
            if m := re.match(r"\s*namespace\s+([\w.]+)", linea):
                pila.append(m.group(1))
            elif re.match(r"\s*end\s+([\w.]+)\s*$", linea) and pila:
                pila.pop()
            elif m := re.match(patron, linea):
                salida.append((".".join(pila), m.group(1)))
    return salida


def nombres_completos(ns: str, nombre: str) -> set[str]:
    return {f"{ns}.{nombre}" if ns else nombre, nombre}


def estados(objetivos: list[dict]) -> dict[str, str]:
    enunciados: set[str] = set()
    for ns, n in declaraciones("LeanGaia/Enunciados", r"\s*def\s+([\w']+)(?:\.\{[^}]*\})?\s*:\s*Prop\b"):
        enunciados |= nombres_completos(ns, n)
    probados: set[str] = set()
    for ns, n in declaraciones("LeanGaia/Pruebas", r"\s*theorem\s+[\w'.]+\s*:\s*([\w'.]+?)(?:\.\{[^}]*\})?\s*:="):
        probados |= nombres_completos(ns, n)
        # `theorem t : X` dentro de `namespace A.B` puede referirse a A.X o A.B.X
        partes = ns.split(".")
        for i in range(len(partes)):
            probados.add(".".join(partes[:i] + [n]))
    resultado = {}
    for o in objetivos:
        lean = o.get("lean", "")
        if lean and lean in probados:
            resultado[o["id"]] = "probado"
        elif lean and lean in enunciados:
            resultado[o["id"]] = "aprobado"
        elif o.get("issue"):
            resultado[o["id"]] = "discusion"
        else:
            resultado[o["id"]] = "pendiente"
    return resultado


def sin_latex(texto: str) -> str:
    texto = re.sub(r"\\math\w+\s*", "", texto)
    return texto.replace("$", "").replace("\\", "").replace('"', "'")


def barra(hechos: int, total: int, ancho: int = 10) -> str:
    llenos = round(ancho * hechos / total) if total else 0
    return "█" * llenos + "░" * (ancho - llenos)


def generar(datos: dict) -> str:
    etapas, objetivos = datos["etapa"], datos["objetivo"]
    est = estados(objetivos)
    total = len(objetivos)
    probados = sum(1 for e in est.values() if e == "probado")
    l: list[str] = [INICIO, "", "## Hoja de ruta", ""]
    l.append(
        "Los objetivos T1–T10 son los del informe «GAIA: estado del arte, problemas abiertos y "
        "programa de formalización» (`fuentes/`), agrupados por su orden de prioridades (§10). "
        "Los A1–A5 son propuestas de este repositorio a partir del libro. El estado se calcula "
        "solo a partir del código Lean; los datos están en [`hoja-de-ruta.toml`](hoja-de-ruta.toml)."
    )
    l += ["", f"**Progreso: {probados} de {total} objetivos probados** `{barra(probados, total, 20)}`", ""]
    l.append(" · ".join(f"{e} {t}" for e, t, _ in ESTADOS.values()))
    l += ["", "```mermaid", "flowchart LR"]
    for et in etapas:
        de_etapa = [o for o in objetivos if o["etapa"] == et["id"]]
        nombre = f"{et['id'][1:]}. {et['titulo']}" + (" ✅" if et.get("hecha") else "")
        l.append(f'  subgraph {et["id"]}["{sin_latex(nombre)}"]')
        if not de_etapa:
            l.append(f'    {et["id"]}x["{sin_latex(et["descripcion"])}"]')
        for o in de_etapa:
            l.append(f'    {o["id"]}["{o["id"]} · {sin_latex(o["titulo"])}"]:::{est[o["id"]]}')
        l.append("  end")
    for o in objetivos:
        for d in o.get("depende", []):
            l.append(f"  {d} --> {o['id']}")
    for clave, (_, _, estilo) in ESTADOS.items():
        l.append(f"  classDef {clave} {estilo}")
    for o in objetivos:
        if o.get("issue"):
            l.append(f'  click {o["id"]} "{REPO}/issues/{o["issue"]}"')
    l += ["```", ""]
    for et in etapas:
        de_etapa = [o for o in objetivos if o["etapa"] == et["id"]]
        hechos = sum(1 for o in de_etapa if est[o["id"]] == "probado")
        if et.get("hecha"):
            cab = f"### {et['id'][1:]}. {et['titulo']} ✅"
        else:
            cab = f"### {et['id'][1:]}. {et['titulo']} — {hechos}/{len(de_etapa)} `{barra(hechos, len(de_etapa))}`"
        l += [cab, "", et["descripcion"], ""]
        if not de_etapa:
            continue
        l += ["| | Objetivo | Enunciado | Mathlib | Issue | Lean |", "|---|---|---|---|---|---|"]
        for o in de_etapa:
            emoji = ESTADOS[est[o["id"]]][0]
            issue = f"[#{o['issue']}]({REPO}/issues/{o['issue']})" if o.get("issue") else "—"
            lean = f"`{o['lean'].removeprefix('LeanGaia.')}`" if o.get("lean") else "—"
            enun = o["enunciado"].replace("|", "\\|")
            l.append(f"| {emoji} | **{o['id']}** {o['titulo']} | {enun} | {o['mathlib']} | {issue} | {lean} |")
        l.append("")
    l.append(FIN)
    return "\n".join(l)


def main() -> int:
    datos = tomllib.loads((RAIZ / "hoja-de-ruta.toml").read_text(encoding="utf-8"))
    ids = {o["id"] for o in datos["objetivo"]}
    for o in datos["objetivo"]:
        for d in o.get("depende", []):
            if d not in ids:
                sys.exit(f"{o['id']} depende de {d}, que no existe")
    readme = RAIZ / "README.md"
    texto = readme.read_text(encoding="utf-8")
    if INICIO not in texto or FIN not in texto:
        sys.exit("El README no tiene los marcadores de la hoja de ruta.")
    antes, resto = texto.split(INICIO, 1)
    _, despues = resto.split(FIN, 1)
    nuevo = antes + generar(datos) + despues
    if "--check" in sys.argv:
        if nuevo != texto:
            print("El README está desactualizado: correr `python3 scripts/hoja_de_ruta.py` y commitear.")
            return 1
        print("Hoja de ruta al día.")
        return 0
    readme.write_text(nuevo, encoding="utf-8")
    print("README actualizado.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
