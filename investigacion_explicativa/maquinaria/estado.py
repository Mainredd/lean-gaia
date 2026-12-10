#!/usr/bin/env python3
"""Cambia estado.toml sin editarlo a mano y regenera CHECKPOINT.md.

Uso:
  estado.py marcar <tarea> <estado> [--commit SHA] [--veredicto TEXTO] [--nota TEXTO] [--clon RUTA] [--dispatch ID] [--base SHA]
  estado.py fase <n> [--forzar]          avanza programa.fase_actual
  estado.py compuerta <texto>            abre una compuerta humana (el precheck se detiene)
  estado.py compuerta --limpiar          la cierra
  estado.py validar                      sólo valida
Opción global: --estado <estado.toml>

Al pasar a en_curso se anota `inicio` y se suma un intento. No se commitea:
eso lo hace la coordinadora (o congelar.py).
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import motor
import checkpoint  # noqa: E402
import comun as C  # noqa: E402


def guardar(estado: dict, ruta: Path) -> None:
    estado["programa"]["actualizado"] = C.ahora_iso()
    errores = C.validar_estado(estado)
    if errores:
        raise SystemExit("estado inválido, no se guarda:\n  " + "\n  ".join(errores))
    C.escribir_estado(estado, ruta)
    (ruta.resolve().parent / "CHECKPOINT.md").write_text(checkpoint.generar(estado), encoding="utf-8")


def marcar(estado: dict, tid: str, nuevo: str, commit=None, veredicto=None, nota=None, clon=None) -> dict:
    if nuevo not in C.ESTADOS_TAREA:
        raise SystemExit(f"estado desconocido: {nuevo} (válidos: {', '.join(C.ESTADOS_TAREA)})")
    t = C.tarea(estado, tid)
    if nuevo == "en_curso" and t["estado"] not in {"pendiente", "corregir", "en_curso"}:
        raise SystemExit(f"{tid}: para relanzar desde {t['estado']} hace falta resolver la entrega o el bloqueo")
    if t.get("sin_rondas") and t["estado"] in {"entregado", "cerrado"} and nuevo in {"pendiente", "en_curso", "corregir"}:
        raise SystemExit(f"{tid}: la auditoría no abre rondas; trasladar los hallazgos a L5")
    if nuevo == "corregir" and t["estado"] == "verificando":
        auditorias = [v for v in estado["tarea"] if v["tipo"] == "verificacion"
                      and tid in C.objetivos_verificacion(v)]
        if any(v.get("sin_rondas") for v in auditorias):
            raise SystemExit(f"{tid}: la auditoría consolidada no abre rondas")
        if auditorias and not any(v.get("veredicto") == "observaciones" for v in auditorias):
            raise SystemExit(f"{tid}: sólo los errores con veredicto observaciones abren una ronda")
    if nuevo == "corregir" or (nuevo == "en_curso" and t["estado"] == "corregir"):
        if motor.agotada(estado, t):
            nuevo = "bloqueado"
            detalle = nota or t.get("nota", "")
            nota = f"Tope de correcciones alcanzado. La coordinadora debe decidir. {detalle}".strip()
        elif nuevo == "en_curso":
            t["rondas_correccion"] = t.get("rondas_correccion", 0) + 1
            for v in estado["tarea"]:
                if v["tipo"] == "verificacion" and C.objetivos_verificacion(v) == [tid]:
                    v.update(estado="pendiente", veredicto="")
    if nuevo == "en_curso" and t["estado"] != "en_curso":
        t["inicio"] = C.ahora_iso()
        t["intentos"] = int(t.get("intentos", 0)) + 1
    t["estado"] = nuevo
    if commit is not None:
        t["ultimo_commit"] = commit
    if veredicto is not None:
        t["veredicto"] = veredicto
    if nota is not None:
        t["nota"] = nota
    if clon is not None:
        t["clon"] = clon
    if nuevo == "entregado" and veredicto == "observaciones" and t["tipo"] == "verificacion" and not t.get("sin_rondas"):
        for objetivo in C.objetivos_verificacion(t):
            autor = C.tarea(estado, objetivo)
            if autor["estado"] == "verificando" and motor.agotada(estado, autor):
                autor.update(estado="bloqueado", nota=f"Persisten errores en {tid} tras agotar las rondas. "
                            "La coordinadora debe decidir.")
    return t


def registrar_lanzamiento(ruta: Path, tarea: dict) -> None:
    encabezado = "## Registro de lanzamientos"
    texto = ruta.read_text(encoding="utf-8") if ruta.exists() else "# PROVENIENCIA\n"
    if encabezado not in texto:
        texto += ("\n" + encabezado + "\n\n| Fecha | Tarea | Agente | Modelo | Esfuerzo | Dispatch | Commit base |\n"
                  "|---|---|---|---|---|---|---|\n")
    antes, tabla = texto.split(encabezado, 1)
    tabla, separador, resto = tabla.partition("\n## ")
    valores = [tarea[k] for k in ("inicio", "id", "agente", "modelo", "esfuerzo", "dispatch", "base_lanzamiento")]
    fila = "| " + " | ".join(str(v or "—").replace("|", r"\|").replace("\n", " ") for v in valores) + " |"
    if fila not in tabla.splitlines():
        tmp = ruta.with_suffix(".md.tmp")
        tmp.write_text(antes + encabezado + tabla.rstrip() + "\n" + fila + "\n" + separador + resto, encoding="utf-8")
        tmp.replace(ruta)


def datos_lanzamiento(estado: dict, t: dict, args) -> tuple[str, str]:
    dispatch = args.dispatch
    if not dispatch and args.nota:
        m = re.search(r"\bdispatch[: ]+([\w-]+)", args.nota)
        dispatch = m[1] if m else None
    if t["estado"] == "en_curso" and not dispatch:
        dispatch = t.get("dispatch")
    if not dispatch:
        raise SystemExit("indicar --dispatch ID para registrar el lanzamiento")
    if t["estado"] == "en_curso" and t.get("dispatch") == dispatch:
        return dispatch, t["base_lanzamiento"]
    clon = C.ruta_clon(estado, {**t, "clon": args.clon or t.get("clon")}, args.estado)
    if args.base:
        repo = clon if clon and clon.is_dir() else args.estado.resolve().parent
        return dispatch, C.git(repo, "rev-parse", "--verify", args.base + "^{commit}").strip()
    if clon and (clon / ".git").exists():
        return dispatch, C.git(clon, "rev-parse", "HEAD").strip()
    raise SystemExit("indicar el clon del lanzamiento (--clon) o su commit (--base)")


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--estado", type=Path, default=C.ESTADO_POR_DEFECTO)
    sub = ap.add_subparsers(dest="orden", required=True)
    m = sub.add_parser("marcar")
    m.add_argument("tarea")
    m.add_argument("nuevo")
    m.add_argument("--commit")
    m.add_argument("--veredicto")
    m.add_argument("--nota")
    m.add_argument("--clon")
    m.add_argument("--dispatch")
    m.add_argument("--base", help="commit de partida del lanzamiento, por defecto HEAD del clon")
    f = sub.add_parser("fase")
    f.add_argument("n", type=int)
    f.add_argument("--forzar", action="store_true")
    c = sub.add_parser("compuerta")
    c.add_argument("texto", nargs="?")
    c.add_argument("--limpiar", action="store_true")
    sub.add_parser("validar")
    a = ap.parse_args(argv)

    estado = C.leer_toml(a.estado)
    errores = C.validar_estado(estado)
    if a.orden == "validar":
        print("estado.toml válido" if not errores else "\n".join(errores))
        return 0 if not errores else 1
    if errores:
        raise SystemExit("estado.toml inválido:\n  " + "\n  ".join(errores))

    lanzamiento = None
    if a.orden == "marcar":
        t = C.tarea(estado, a.tarea)
        if a.nuevo == "en_curso" and not (t["estado"] == "corregir" and motor.agotada(estado, t)):
            lanzamiento = datos_lanzamiento(estado, t, a)
            if t["estado"] == "en_curso" and lanzamiento[0] != t.get("dispatch"):
                # Retomar un worker cortado también es un lanzamiento, pero no una corrección.
                t["estado"] = "pendiente"
        t = marcar(estado, a.tarea, a.nuevo, a.commit, a.veredicto, a.nota, a.clon)
        if lanzamiento:
            t["dispatch"], t["base_lanzamiento"] = lanzamiento
        print(f"{t['id']} -> {t['estado']}")
    elif a.orden == "fase":
        actual = estado["programa"]["fase_actual"]
        abiertas = [t["id"] for t in estado["tarea"] if t["fase"] <= actual and t["estado"] not in C.TERMINALES]
        if abiertas and not a.forzar:
            raise SystemExit(f"la fase {actual} tiene tareas abiertas: {', '.join(abiertas)} (usar --forzar)")
        estado["programa"]["fase_actual"] = a.n
        print(f"fase_actual = {a.n}")
    elif a.orden == "compuerta":
        if a.limpiar == bool(a.texto):
            raise SystemExit("dar un texto o --limpiar")
        estado["programa"]["compuerta"] = "" if a.limpiar else a.texto
        print("compuerta cerrada" if a.limpiar else f"compuerta: {a.texto}")
    guardar(estado, a.estado)
    if a.orden == "marcar" and lanzamiento:
        registrar_lanzamiento(a.estado.resolve().parent / "PROVENIENCIA.md", t)
    return 0


if __name__ == "__main__":
    sys.exit(main())
