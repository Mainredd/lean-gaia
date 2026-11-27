"""Convenciones de Markdown comprobables del protocolo de investigación."""

import re
import unicodedata


def normalizar(texto: str) -> str:
    return "".join(c for c in unicodedata.normalize("NFD", texto.casefold())
                   if not unicodedata.combining(c))


def contenido(texto: str) -> str:
    return re.sub(r"<!--.*?(?:-->|\Z)", "", texto, flags=re.S)


ETIQUETA = re.compile(r"\[([^\[\]\n·]+?)\s*·\s*(L\d+-[CR]\d+)\s*\]")


def etiquetas(texto: str, propios: dict, conocidos: dict, informe: str) -> list[str]:
    errores, vistos = [], set()
    for etiqueta, cid in ETIQUETA.findall(texto):
        if cid not in conocidos:
            errores.append(f"{informe}: etiqueta con claim inexistente {cid}")
            continue
        declarado = normalizar(etiqueta.strip()).replace("-", "_")
        if declarado != conocidos[cid].get("estatus"):
            errores.append(f"{cid}: la etiqueta [{etiqueta}] difiere del estatus {conocidos[cid].get('estatus')}")
        vistos.add(cid)
    errores.extend(f"{cid} no aparece con etiqueta en {informe}" for cid in propios if cid not in vistos)
    return errores


# Se acepta la numeración al principio del punto, o entre paréntesis al
# final de su título. Un subtítulo Pn con nombre ya cubre el punto 1.
PROPUESTA = re.compile(r"^(#{2,6})\s+(?:(?:Propuesta\s+)(?:L\d-)?P?|(?:L\d-)?P)(\d+)\b(.*)$", re.I)
PUNTO = re.compile(r"^(?:\*\*|#{2,6}\s+)?(\d{1,2})[a-z]?(?:\s*[-–—]\s*(\d{1,2}))?[.)]\s*(?=\S)", re.I)
PUNTO_FINAL = re.compile(r"^(?:\*\*|#{2,6}\s+)[^*()]+\((\d{1,2})[a-z]?\)", re.I)
CRITERIOS = ("novedad", "profundidad", "solidez", "generalizacion", "fertilidad",
             "capacidad explicativa", "capacidad predictiva", "independencia", "viabilidad")
CALIFICACION = re.compile(r"^(?:baj[ao]|medi[ao]|alt[ao]|no evaluable)\b")


def propuestas(texto: str, exigir_tabla: bool) -> list[str]:
    lineas = texto.splitlines()
    puntos = {}
    actual = None
    nivel = 0
    nivel_seccion = 0
    errores = []
    for linea in lineas:
        encabezado = re.match(r"^(#{1,6})\s", linea)
        if encabezado and len(encabezado[1]) <= nivel:
            actual = None
        if encabezado and len(encabezado[1]) <= nivel_seccion:
            nivel_seccion = 0
        if re.fullmatch(r"#{1,5}\s+Propuestas\s*", linea, re.I):
            nivel_seccion = len(encabezado[1])
        if m := PROPUESTA.match(linea):
            actual, nivel = "P" + m[2], len(m[1])
            if actual in puntos:
                errores.append(f"{actual}: identificador de propuesta repetido")
            puntos[actual] = {1} if re.search(r"\w", m[3]) else set()
        elif nivel_seccion and encabezado and len(encabezado[1]) == nivel_seccion + 1:
            errores.append("subsección de Propuestas sin identificador Pn")
        elif actual and (m := PUNTO.match(linea.strip())):
            puntos[actual].update(range(int(m[1]), int(m[2] or m[1]) + 1))
        elif actual and (m := PUNTO_FINAL.match(linea.strip())):
            puntos[actual].add(int(m[1]))
    for pid, presentes in puntos.items():
        faltan = sorted(set(range(1, 18)) - presentes)
        if faltan:
            errores.append(f"{pid}: faltan puntos de la propuesta: {faltan}")

    evaluadas, hay_tabla = set(), False
    columnas = None
    nivel_evaluacion = 0
    for linea in lineas:
        if encabezado := re.match(r"^(#{1,6})\s+(.+)", linea):
            if len(encabezado[1]) <= nivel_evaluacion:
                nivel_evaluacion = 0
            if "evaluacion" in normalizar(encabezado[2]):
                nivel_evaluacion = len(encabezado[1])
        if not linea.strip().startswith("|"):
            columnas = None
            continue
        celdas = [c.strip() for c in re.split(r"(?<!\\)\|", linea.strip().strip("|"))]
        if normalizar(celdas[0]) == "propuesta":
            nombres = [normalizar(c) for c in celdas]
            if not nivel_evaluacion and not any(c.startswith(CRITERIOS) for c in nombres):
                columnas = None
                continue
            hay_tabla = True
            columnas = {}
            for criterio in CRITERIOS:
                indices = [i for i, nombre in enumerate(nombres) if nombre.startswith(criterio)]
                if len(indices) == 1:
                    columnas[criterio] = indices[0]
                else:
                    errores.append(f"tabla de evaluación: falta una columna única para {criterio}")
            continue
        if columnas is None or all(re.fullmatch(r":?-+:?", c) for c in celdas):
            continue
        identificador = re.search(r"\b(?:P|propuesta\s+)(\d+)\b", celdas[0], re.I)
        pid = "P" + identificador[1] if identificador else ""
        if pid not in puntos:
            errores.append(f"tabla de evaluación: fila sin propuesta identificable ({celdas[0]})")
        else:
            evaluadas.add(pid)
        for criterio, i in columnas.items():
            valor = normalizar(celdas[i]).strip("*_ ") if i < len(celdas) else ""
            calif = CALIFICACION.match(valor)
            if not calif or not re.search(r"\w", valor[calif.end():]):
                errores.append(f"tabla de evaluación: {celdas[0]}, {criterio} sin calificación y justificación")
    if (exigir_tabla or puntos) and not hay_tabla:
        errores.append("falta la tabla de evaluación de las propuestas")
    for pid in sorted(puntos.keys() - evaluadas):
        errores.append(f"tabla de evaluación: falta la fila de {pid}")
    return errores
