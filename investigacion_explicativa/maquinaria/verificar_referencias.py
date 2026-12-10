#!/usr/bin/env python3
"""Verifica que las referencias de un REFERENCIAS*.toml existan.

Uso:
  python3 verificar_referencias.py <REFERENCIAS.toml> [--raiz <repo>] [--sin-red]
                                   [--timeout S] [--salida <archivo.json>]

Para cada referencia:
  - `arxiv`: consulta la API de export de arXiv y compara título y año;
  - `doi`: consulta la API de Crossref y compara título y año;
  - `archivo`: comprueba que exista (ruta relativa a la raíz del repositorio,
    normalmente `fuentes/...`).
Resultado por referencia: encontrada | no_encontrada | discrepancia | sin_verificar.
Sin red (o con --sin-red) los identificadores remotos quedan `sin_verificar`:
no es un fallo. `isbn` y `url` no se verifican automáticamente.

Salida: JSON por stdout (y en --salida si se pide). Exit 1 si alguna referencia
queda `no_encontrada` o `discrepancia`; 2 si el archivo no se puede leer.

Comparación: título normalizado (minúsculas, sin acentos ni puntuación) con
similitud >= 0,90; año igual al de la primera versión de arXiv o al de su última
actualización, o, en Crossref, a alguno de los años de publicación (issued,
impresa, en línea).
"""

from __future__ import annotations

import argparse
import difflib
import json
import re
import sys
import time
import tomllib
import unicodedata
import urllib.error
import urllib.parse
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path

AGENTE = "lean-gaia-verificar-referencias/1.0"
UMBRAL_TITULO = 0.90
ATOM = "{http://www.w3.org/2005/Atom}"


class SinRed(Exception):
    """No se pudo consultar el servicio (red, tiempo, 5xx)."""


class NoEncontrado(Exception):
    pass


def _get(url: str, timeout: float) -> bytes:
    req = urllib.request.Request(url, headers={"User-Agent": AGENTE})
    try:
        with urllib.request.urlopen(req, timeout=timeout) as r:
            return r.read()
    except urllib.error.HTTPError as e:
        if e.code == 404:
            raise NoEncontrado(url) from e
        raise SinRed(f"HTTP {e.code}") from e
    except (urllib.error.URLError, TimeoutError, OSError) as e:
        raise SinRed(str(e)) from e


def normalizar(t: str) -> str:
    t = unicodedata.normalize("NFKD", t)
    t = "".join(c for c in t if not unicodedata.combining(c)).lower()
    t = re.sub(r"\$[^$]*\$", " ", t)  # fórmulas LaTeX
    return " ".join(re.findall(r"[a-z0-9]+", t))


def similitud(a: str, b: str) -> float:
    return difflib.SequenceMatcher(None, normalizar(a), normalizar(b)).ratio()


def _arxiv_base(i: str) -> str:
    return re.sub(r"v\d+$", "", i)


def consultar_arxiv(ids: list[str], timeout: float) -> dict[str, dict]:
    """{id_sin_version: {"titulo", "anios"}} para los que existen."""
    salida: dict[str, dict] = {}
    for k in range(0, len(ids), 50):
        lote = ids[k:k + 50]
        q = urllib.parse.urlencode({"id_list": ",".join(lote), "max_results": len(lote)})
        datos = _get(f"https://export.arxiv.org/api/query?{q}", timeout)
        raiz = ET.fromstring(datos)
        for e in raiz.findall(f"{ATOM}entry"):
            idurl = (e.findtext(f"{ATOM}id") or "").strip()
            titulo = " ".join((e.findtext(f"{ATOM}title") or "").split())
            if not idurl or titulo == "Error":
                continue
            aid = _arxiv_base(idurl.split("/abs/")[-1])
            anios = set()
            for etiqueta in ("published", "updated"):
                v = e.findtext(f"{ATOM}{etiqueta}") or ""
                if v[:4].isdigit():
                    anios.add(int(v[:4]))
            salida[aid] = {"titulo": titulo, "anios": sorted(anios)}
        if k + 50 < len(ids):
            time.sleep(3)  # pedido de la API de arXiv
    return salida


def consultar_crossref(doi: str, timeout: float) -> dict:
    datos = json.loads(_get("https://api.crossref.org/works/" + urllib.parse.quote(doi, safe="/:;()"), timeout))
    m = datos.get("message", {})
    titulo = " ".join((m.get("title") or [""])[0].split())
    anios = set()
    for k in ("issued", "published-print", "published-online", "published"):
        partes = (m.get(k) or {}).get("date-parts") or [[None]]
        if partes and partes[0] and isinstance(partes[0][0], int):
            anios.add(partes[0][0])
    return {"titulo": titulo, "anios": sorted(anios)}


def comparar(ref: dict, remoto: dict) -> tuple[str, str]:
    s = similitud(ref.get("titulo", ""), remoto["titulo"])
    problemas = []
    if s < UMBRAL_TITULO:
        problemas.append(f"título distinto (similitud {s:.2f}): «{remoto['titulo']}»")
    if remoto["anios"] and ref.get("anio") not in remoto["anios"]:
        problemas.append(f"año {ref.get('anio')} no coincide con {remoto['anios']}")
    if problemas:
        return "discrepancia", "; ".join(problemas)
    return "encontrada", f"título y año coinciden (similitud {s:.2f})"


PEOR = ["no_encontrada", "discrepancia", "sin_verificar", "encontrada"]


def combinar(resultados: list[str]) -> str:
    if not resultados:
        return "sin_verificar"
    return min(resultados, key=PEOR.index)


def verificar(refs: list[dict], raiz: Path, sin_red: bool, timeout: float) -> list[dict]:
    arxiv_remoto: dict[str, dict] | None = None
    arxiv_err = ""
    ids = sorted({_arxiv_base(r["arxiv"]) for r in refs if isinstance(r.get("arxiv"), str)})
    if ids and not sin_red:
        try:
            arxiv_remoto = consultar_arxiv(ids, timeout)
        except SinRed as e:
            arxiv_err = str(e)
        except (ET.ParseError, NoEncontrado) as e:
            arxiv_err = f"respuesta inesperada de arXiv: {e}"
    salida = []
    for r in refs:
        detalle = {}
        if isinstance(r.get("arxiv"), str):
            aid = _arxiv_base(r["arxiv"])
            if sin_red:
                detalle["arxiv"] = {"resultado": "sin_verificar", "nota": "sin red"}
            elif arxiv_remoto is None:
                detalle["arxiv"] = {"resultado": "sin_verificar", "nota": arxiv_err}
            elif aid not in arxiv_remoto:
                detalle["arxiv"] = {"resultado": "no_encontrada", "nota": f"arXiv no tiene {aid}"}
            else:
                res, nota = comparar(r, arxiv_remoto[aid])
                detalle["arxiv"] = {"resultado": res, "nota": nota}
        if isinstance(r.get("doi"), str):
            if sin_red:
                detalle["doi"] = {"resultado": "sin_verificar", "nota": "sin red"}
            else:
                try:
                    res, nota = comparar(r, consultar_crossref(r["doi"], timeout))
                    detalle["doi"] = {"resultado": res, "nota": nota}
                except NoEncontrado:
                    detalle["doi"] = {"resultado": "no_encontrada", "nota": "Crossref no tiene ese DOI"}
                except SinRed as e:
                    detalle["doi"] = {"resultado": "sin_verificar", "nota": str(e)}
                except (ValueError, KeyError) as e:
                    detalle["doi"] = {"resultado": "sin_verificar", "nota": f"respuesta inesperada: {e}"}
        if isinstance(r.get("archivo"), str):
            p = raiz / r["archivo"]
            ok = p.is_file() and ".." not in Path(r["archivo"]).parts
            detalle["archivo"] = {"resultado": "encontrada" if ok else "no_encontrada", "nota": str(p)}
        for k in ("isbn", "url"):
            if isinstance(r.get(k), str):
                detalle[k] = {"resultado": "sin_verificar", "nota": "no se verifica automáticamente"}
        salida.append({
            "clave": r.get("clave"),
            "resultado": combinar([d["resultado"] for d in detalle.values()]),
            "detalle": detalle,
        })
    return salida


def _raiz_de(ruta: Path) -> Path:
    for p in [ruta.resolve().parent, *ruta.resolve().parents]:
        if (p / ".git").exists():
            return p
    return ruta.resolve().parent


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("referencias", type=Path)
    ap.add_argument("--raiz", type=Path, help="raíz del repositorio (por defecto, la del archivo)")
    ap.add_argument("--sin-red", action="store_true")
    ap.add_argument("--timeout", type=float, default=15.0)
    ap.add_argument("--salida", type=Path)
    a = ap.parse_args(argv)
    try:
        datos = tomllib.loads(a.referencias.read_text(encoding="utf-8"))
    except (OSError, tomllib.TOMLDecodeError) as e:
        print(json.dumps({"error": str(e)}, ensure_ascii=False))
        return 2
    refs = [r for r in datos.get("referencia", []) if isinstance(r, dict)]
    raiz = a.raiz or _raiz_de(a.referencias)
    res = verificar(refs, raiz, a.sin_red, a.timeout)
    resumen = {k: sum(1 for x in res if x["resultado"] == k) for k in PEOR}
    out = json.dumps({"archivo": str(a.referencias), "resumen": resumen, "referencias": res},
                     ensure_ascii=False, indent=2)
    print(out)
    if a.salida:
        a.salida.write_text(out + "\n", encoding="utf-8")
    return 1 if resumen["no_encontrada"] or resumen["discrepancia"] else 0


if __name__ == "__main__":
    sys.exit(main())
