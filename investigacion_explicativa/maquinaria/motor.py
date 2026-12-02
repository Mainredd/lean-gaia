"""Reglas del motor: qué tarea está lista, qué necesita a la coordinadora.

Lo usan precheck.py (con inspección de clones) y checkpoint.py (sin ella, para
que CHECKPOINT.md dependa sólo de estado.toml).
"""

from __future__ import annotations

import datetime as _dt
import subprocess
import tomllib
from pathlib import Path

import comun as C


def deps_cerradas(estado: dict, t: dict) -> list[str]:
    """Dependencias que todavía no están congeladas o cerradas."""
    por_id = {x["id"]: x for x in estado.get("tarea", [])}
    return [d for d in t.get("depende_de", []) if por_id[d]["estado"] not in C.TERMINALES]


def limite_correcciones(estado: dict, t: dict) -> int:
    if t.get("sin_rondas"):
        return 0
    return estado["programa"].get("max_rondas_correccion", 1)


def agotada(estado: dict, t: dict) -> bool:
    return t.get("rondas_correccion", 0) >= limite_correcciones(estado, t)


def lista(estado: dict, t: dict) -> bool:
    if t["fase"] > estado["programa"]["fase_actual"]:
        return False
    if C.es_verificacion(t):
        objetivos = C.objetivos_verificacion(t)
        # En una auditoría conjunta los informes ya pasaron la mecánica,
        # pero aún no se pueden congelar hasta que se entregue la auditoría.
        pendientes = set(deps_cerradas(estado, t)) - set(objetivos)
        admitidos = C.TERMINALES if t["tipo"] == "verificacion_secundaria" else {"verificando"}
        return (t["estado"] == "pendiente" and not pendientes and
                all(C.tarea(estado, d)["estado"] in admitidos for d in objetivos))
    if t["tipo"] == "revision" and t["estado"] == "pendiente":
        anteriores = [a for a in estado["tarea"] if a["fase"] == t["fase"] and a["tipo"] == "revision"
                      and a["lote"] < t["lote"]]
        if any(a["estado"] not in C.TERMINALES | {"verificando"} for a in anteriores):
            return False
    if t["estado"] == "corregir" and agotada(estado, t):
        return False
    return t["estado"] in ("pendiente", "corregir") and not deps_cerradas(estado, t)


def listas(estado: dict) -> list[dict]:
    ls = [t for t in estado.get("tarea", []) if lista(estado, t)]
    return sorted(ls, key=lambda t: (not (C.es_verificacion(t) or t["estado"] == "corregir"),
                                     t["fase"], t.get("lote", 0)))


def en_curso(estado: dict) -> list[dict]:
    return [t for t in estado.get("tarea", []) if t["estado"] == "en_curso"]


def fase_completa(estado: dict) -> bool:
    f = estado["programa"]["fase_actual"]
    de_fase = [t for t in estado.get("tarea", []) if t["fase"] == f]
    hay_siguiente = any(t["fase"] > f for t in estado.get("tarea", []))
    return bool(de_fase) and all(t["estado"] in C.TERMINALES for t in de_fase) and hay_siguiente


def _head(clon: Path) -> str:
    r = subprocess.run(["git", "-C", str(clon), "rev-parse", "HEAD"], capture_output=True, text=True)
    return r.stdout.strip() if r.returncode == 0 else ""


def ultimo_commit(clon: Path) -> int | None:
    p = subprocess.run(["git", "-C", str(clon), "log", "-1", "--format=%ct"], capture_output=True, text=True)
    if p.returncode != 0 or not p.stdout.strip():
        return None
    return int(p.stdout.strip())


def checkpoint_clon(clon: Path, t: dict) -> dict | None:
    rol = t["rol"]
    if rol not in C.CARPETAS_ROL:
        return None
    p = clon / C.carpeta_rol(rol) / "CHECKPOINT.toml"
    try:
        d = C.leer_toml(p)
    except (OSError, tomllib.TOMLDecodeError):
        return None
    return d if d.get("fase") == t["fase"] else None


def acciones(estado: dict, ruta_estado: Path | None = None, inspeccionar_clones: bool = True,
             ahora: _dt.datetime | None = None) -> list[tuple[str, str, str]]:
    """Lista de (motivo, id de tarea, mensaje) que requieren a la coordinadora."""
    prog = estado["programa"]
    salida: list[tuple[str, str, str]] = []
    ahora = ahora or _dt.datetime.now(_dt.timezone.utc)
    limite_min = prog.get("minutos_sin_commit", 45)

    for t in estado.get("tarea", []):
        if t["estado"] == "bloqueado":
            salida.append(("bloqueada", t["id"], t.get("nota") or "requiere decisión de la coordinadora"))
        if t["estado"] == "entregado":
            if C.es_verificacion(t):
                msg = f"verificación terminada: leer el veredicto en {t.get('salida') or '?'}"
            else:
                msg = "entrega terminada: correr verificar_investigacion.py"
            salida.append(("entregado", t["id"], msg))

    if inspeccionar_clones:
        for t in en_curso(estado):
            if C.es_verificacion(t):
                # Las verificaciones no tienen clon propio: sólo se vigila el tiempo.
                ini = C.leer_iso(t.get("inicio", ""))
                if ini and (ahora - ini).total_seconds() > 3 * limite_min * 60:
                    salida.append(("estancada", t["id"], f"verificación en curso hace más de {3 * limite_min} min"))
                continue
            clon = C.ruta_clon(estado, t, ruta_estado or C.ESTADO_POR_DEFECTO)
            if clon is None or not (clon / ".git").exists():
                salida.append(("sin_clon", t["id"], f"en curso pero no hay clon en {clon}"))
                continue
            ck = checkpoint_clon(clon, t)
            previo = (t.get("ultimo_commit") or "").strip()
            if ck and ck.get("estado") == "completado" and previo and _head(clon).startswith(previo):
                # Ronda de corrección: el completado es de la entrega anterior.
                ck = None
            if ck and ck.get("estado") == "completado":
                salida.append(("terminada", t["id"], "CHECKPOINT.toml del clon dice completado: marcar entregado"))
                continue
            if ck and ck.get("estado") == "bloqueado":
                salida.append(("bloqueada", t["id"], "CHECKPOINT.toml del clon dice bloqueado"))
                continue
            marcas = [x for x in (ultimo_commit(clon),) if x]
            ini = C.leer_iso(t.get("inicio", ""))
            if ini:
                marcas.append(int(ini.timestamp()))
            if marcas:
                minutos = (ahora.timestamp() - max(marcas)) / 60
                if minutos > limite_min:
                    salida.append(("estancada", t["id"], f"{int(minutos)} min sin commit (límite {limite_min})"))

    libres = prog["concurrencia_max"] - len(en_curso(estado))
    ls = listas(estado)
    if libres > 0 and ls:
        for t in ls[:libres]:
            perfil = " / ".join(x for x in (t["agente"], t["modelo"], t.get("esfuerzo")) if x)
            salida.append(("lanzar", t["id"], f"lista para lanzar ({perfil})"))

    if fase_completa(estado):
        salida.append(("fase", "", f"la fase {prog['fase_actual']} está completa: avanzar a la siguiente"))
    return salida


def proximo_paso(estado: dict, t: dict) -> str:
    e = t["estado"]
    maxr = limite_correcciones(estado, t)
    if e == "pendiente":
        if C.es_verificacion(t):
            if lista(estado, t):
                return "lanzar la verificación"
            return "esperar las entregas de " + ", ".join(C.objetivos_verificacion(t))
        if t["fase"] > estado["programa"]["fase_actual"]:
            return f"esperar la fase {t['fase']}"
        faltan = deps_cerradas(estado, t)
        if faltan:
            return "esperar " + ", ".join(faltan)
        if not lista(estado, t):
            return "esperar que el lote anterior pase la verificación mecánica"
        return "lanzar (crear_espacio.sh)"
    if e == "en_curso":
        return f"en curso desde {t.get('inicio') or '?'}"
    if e == "entregado":
        if C.es_verificacion(t):
            if t["tipo"] == "verificacion_secundaria":
                return "registrar hallazgos para la fase siguiente y cerrar la auditoría"
            if t.get("sin_rondas"):
                return "registrar hallazgos para L5 y congelar las revisiones"
            return f"leer veredicto ({t.get('salida') or '?'}): aprobado -> congelar; si no -> corregir"
        return "verificar_investigacion.py: pasa -> verificando; no pasa -> corregir"
    if e == "verificando":
        vs = [x["id"] for x in estado.get("tarea", []) if t["id"] in C.objetivos_verificacion(x)]
        return "esperar la verificación cruzada " + ", ".join(vs)
    if e == "corregir":
        return f"relanzar al autor (ronda {t.get('rondas_correccion', 0) + 1} de {maxr})"
    if e == "congelado":
        return f"congelado en {t.get('tag') or '?'}"
    if e == "cerrado":
        return f"cerrado (veredicto: {t.get('veredicto') or '—'})"
    if e == "bloqueado":
        return "decisión humana: " + (t.get("nota") or "ver nota")
    return "?"
