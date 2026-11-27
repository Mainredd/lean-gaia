#!/usr/bin/env python3
"""Regenera CHECKPOINT.md desde estado.toml.

Uso: python3 checkpoint.py [--estado <estado.toml>] [--salida <CHECKPOINT.md>] [--stdout]

No inspecciona clones ni mira la hora: el resultado depende sólo de estado.toml.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import comun as C  # noqa: E402
import motor  # noqa: E402

NOMBRE_FASE = {1: "I — Preparación", 2: "II — Informes independientes", 3: "III — Revisión cruzada",
               4: "IV — Dictamen del referee", 5: "V — Síntesis"}


def _celda(x) -> str:
    return str(x).replace("|", "\\|").replace("\n", " ") if x not in ("", None) else "—"


def generar(estado: dict) -> str:
    p = estado["programa"]
    f = p["fase_actual"]
    out = [
        "# CHECKPOINT — Investigación explicativa",
        "",
        "<!-- GENERADO por maquinaria/checkpoint.py desde estado.toml. No editar a mano. -->",
        "",
        f"Programa `{p['id']}` · actualizado: {p.get('actualizado') or '—'}",
        "",
        "## Referencia",
        f"- Repositorio: {p.get('repositorio', '—')}",
        f"- Commit base (de `main`): `{p['commit_base']}`",
        f"- Rama de integración: `{p['rama']}` · tag base: `{p['tag_base']}`",
        f"- Concurrencia máxima: {p['concurrencia_max']} · alarma sin commit: {p.get('minutos_sin_commit', 45)} min",
        "",
        f"## Fase actual: {NOMBRE_FASE.get(f, f)}",
        "",
    ]
    if p.get("compuerta"):
        out += [f"**Compuerta humana:** {p['compuerta']}", ""]
    out += ["## Próximo paso", ""]
    if p.get("compuerta"):
        out.append("- Esperar la decisión humana de la compuerta; después, `estado.py compuerta --limpiar`.")
    acc = motor.acciones(estado, inspeccionar_clones=False)
    for m, t, s in acc:
        out.append(f"- {t + ': ' if t else ''}{s}")
    if not acc and not p.get("compuerta"):
        out.append("- Nada pendiente de la coordinadora; esperar a los agentes en curso.")
    out += [
        "",
        "## Tareas",
        "",
        "| Tarea | Fase | Tipo | Rol | Lote | Agente / modelo / esfuerzo | Estado | Intentos | Último commit | Próximo paso |",
        "|---|---|---|---|---|---|---|---|---|---|",
    ]
    for t in estado.get("tarea", []):
        modelo = f"{t.get('agente', '')} / {t.get('modelo', '')} / {t.get('esfuerzo', '')}"
        out.append("| " + " | ".join(_celda(x) for x in [
            t["id"], t["fase"], t["tipo"], t["rol"], t.get("lote", ""), modelo, t["estado"],
            t.get("intentos", 0), t.get("ultimo_commit", ""), motor.proximo_paso(estado, t),
        ]) + " |")
    notas = [t for t in estado.get("tarea", []) if t.get("nota")]
    if notas:
        out += ["", "## Notas", ""]
        out += [f"- {t['id']}: {t['nota']}" for t in notas]
    return "\n".join(out) + "\n"


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--estado", type=Path, default=C.ESTADO_POR_DEFECTO)
    ap.add_argument("--salida", type=Path)
    ap.add_argument("--stdout", action="store_true")
    a = ap.parse_args(argv)
    estado = C.cargar_estado(a.estado)
    texto = generar(estado)
    if a.stdout:
        print(texto, end="")
        return 0
    destino = a.salida or a.estado.resolve().parent / "CHECKPOINT.md"
    destino.write_text(texto, encoding="utf-8")
    print(f"CHECKPOINT.md regenerado: {destino}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
