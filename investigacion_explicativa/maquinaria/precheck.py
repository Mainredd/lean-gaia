#!/usr/bin/env python3
"""Precheck del motor de investigación: ¿hay trabajo para la coordinadora?

Uso: python3 precheck.py [--estado <estado.toml>] [--json]

Sale con 0 sólo si hay trabajo:
  - una tarea bloqueada que requiere decisión de la coordinadora;
  - verificaciones y correcciones listas, con prioridad sobre tareas nuevas;
  - una tarea lista (pendiente o en corregir, dependencias cerradas, fase
    alcanzada) y un hueco de concurrencia (programa.concurrencia_max);
  - una tarea en_curso cuyo clon lleva más de programa.minutos_sin_commit sin
    commit (contando desde el último commit o desde `inicio`), cuyo clon no
    existe, o cuyo CHECKPOINT.toml dice completado o bloqueado;
  - una tarea `entregado` esperando verificación;
  - la fase actual completa y lista para avanzar.
Sale con 1 si no hay nada que hacer, o si el programa está en una compuerta
humana (programa.compuerta no vacío).
Si estado.toml no se puede leer, sale con 0 (hay que despertar a alguien).

Sin red; sólo lee estado.toml y corre `git log -1` en los clones en curso.
Las rutas de los clones salen de estado.toml (rutas.clones o tarea.clon).
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import comun as C  # noqa: E402
import motor  # noqa: E402


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--estado", type=Path, default=C.ESTADO_POR_DEFECTO)
    ap.add_argument("--json", action="store_true")
    a = ap.parse_args(argv)
    try:
        estado = C.cargar_estado(a.estado)
    except Exception as e:  # noqa: BLE001 — cualquier falla de lectura despierta
        print(f"ERROR leyendo {a.estado}: {e}")
        return 0
    compuerta = estado["programa"].get("compuerta", "")
    if compuerta:
        if a.json:
            print(json.dumps({"trabajo": False, "compuerta": compuerta}, ensure_ascii=False))
        else:
            print(f"En compuerta humana: {compuerta}. Nada que hacer.")
        return 1
    acc = motor.acciones(estado, a.estado, inspeccionar_clones=True)
    if a.json:
        print(json.dumps({"trabajo": bool(acc),
                          "acciones": [{"motivo": m, "tarea": t, "mensaje": s} for m, t, s in acc]},
                         ensure_ascii=False, indent=2))
    elif acc:
        print("Hay trabajo para la coordinadora:")
        for m, t, s in acc:
            print(f"  - [{m}] {t + ': ' if t else ''}{s}")
    else:
        print("Nada que hacer.")
    return 0 if acc else 1


if __name__ == "__main__":
    sys.exit(main())
