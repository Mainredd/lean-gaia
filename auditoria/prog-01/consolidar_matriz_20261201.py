"""Matriz de familias auditadas, construida tras congelar A1-A6; sin nueva ejecucion cientifica."""
from pathlib import Path
import csv
import io
import json

AREA = Path(__file__).resolve().parent
P = "c6237d4d9c65824610f57ca6c54c71ae4ea654c8"
X = "82d21e897ca16466c0068a2c84b87e0ed24f5c55"
DIRS = {"L1": "L1_fundamentos_categoricos", "L2": "L2_fundamentos_aprendizaje",
        "L3": "L3_ejemplos_obstrucciones", "L4": "L4_marcos_alternativos", "L5": "L5_referee"}

# claim, estado, severidad, fuente, localizador, auditor, evidencia, limite/pendiente, originalidad.
ROWS = [
 ("A1-P01/P02/P03", "condicionado", "alta", "P", "PROVENIENCIA.md:5-27", "A1", "Protocolos y commits permiten reconstruccion documental, no prompts efectivos ni efecto causal", "Obtener mensajes originales consentidos, adjuntos y registros; no inferir sesgo causal del encargo", "no_aplica"),
 ("A1-P04", "confirmado", "media", "X", "RELEVAMIENTO.md:76-91", "A1,A3", "Ambas lineas usan probabilidad y medida; la exploracion incluye simetrizacion estocastica", "Fechas Git no son fechas de ideacion; afirmacion de omision total refutada", "no_aplica"),
 ("A1-P05/P06", "condicionado", "alta", "P", "PROVENIENCIA.md:29-72", "A1", "Genealogia versionada compartida y sintesis con la misma base", "Separacion de refs no certifica ausencia de acceso a objetos o conversaciones", "no_aplica"),
 ("A1-P07/P08/P10/P11/P12", "confirmado", "alta", "P", "maquinaria/verificar_investigacion.py:93-425", "A1", "Integridad de manifiestos y controles estructurales; excepciones y objetos faltantes documentados", "Congelado, DOI valido y salida cero no equivalen a aprobacion matematica, lectura ni independencia", "no_aplica"),
 ("L5-C04", "confirmado", "alta", "P", "L5/DICTAMEN.md:97-140", "A2,A5,A6", "Derivacion de contraste continuo y reciproca con cuantificadores e inmersion", "Resultado local de flujo autonomo; Shamir-Yomdin completo y prioridad exacta pendientes", "no_establecida"),
 ("L5-C07", "confirmado", "media", "P", "L5/DICTAMEN.md:172-190", "A2,A5,A6", "Coeficiente escalar explicito y contraste de paso efectivo; calculos propios previos", "No distingue pesos relativos en dimension uno ni acredita entrenamiento general", "antecedentes_parciales_confirmados"),
 ("L3-R17/R18", "confirmado", "alta", "P", "L3/INFORME_REVISION.md:110-132", "A2,A6,coordinacion", "A2 aporta reconstruccion de resto uniforme y Gram correlacionado; revision de alcance EC-02", "No confundir extremo uniforme con tasa de convergencia; revision adicional antes de formalizar; fuente seguia abierta", "no_establecida"),
 ("Contraste discreto y corchetes", "refutado", "alta", "P", "sintesis/PROGRAMA_INVESTIGACION.md:9-18", "A2,A6", "Hay contraste con corchetes nulos y cambio de signo al variar h", "Refuta atribucion exclusiva o signo universal, no la formula al fijar observable y coeficiente completo", "no_reclamada"),
 ("L4-C40/C44/C68", "condicionado", "media", "P", "L4/INFORME_INDEPENDIENTE.md:857-955", "A2,coordinacion", "Estabilidad lineal en minimo y contraejemplos de seleccion y convergencia en una orbita", "Convergencia puntual no implica estabilidad; cota superior del Hessiano sola permite sillas", "no_establecida"),
 ("L2-C30", "confirmado", "media", "P", "L2/INFORME_INDEPENDIENTE.md:448-501", "A3,A5,A6", "Predictor afin en etiquetas da riesgo B+tV con integrabilidad", "Ruido y semillas deben condicionarse correctamente; no identifica utilidad de rasgos", "antecedente_confirmado"),
 ("L2-C31", "confirmado", "alta", "P", "L2/INFORME_INDEPENDIENTE.md:503-535", "A3,A5,A6", "Nucleo fijo de entrenamiento y prueba da regla afin; contraposicion unilateral", "Parada, perdida, algoritmo e integrabilidad forman parte del enunciado", "antecedente_linealizado_confirmado"),
 ("L2-C32", "confirmado", "media", "P", "L2/INFORME_INDEPENDIENTE.md:537-560", "A3,A5", "Identidades del calor y especializacion de Price", "Paso t=0 exige control adicional; Price no demuestra toda la reciproca estadistica", "antecedente_confirmado"),
 ("L2-C33/C34/C72", "confirmado", "alta", "P", "L2/INFORME_INDEPENDIENTE.md:571-578,674-695", "A3,A6", "Contraejemplos a equivalencia entre curvatura de riesgo y aprendizaje util de rasgos", "Regla no afin puede dar riesgo afin; rasgos fijos y parada adaptativa pueden producir curvatura", "no_establecida"),
 ("L2-C35", "confirmado", "media", "P", "L2/INFORME_INDEPENDIENTE.md:580-638", "A3", "Rigidez bajo clase rica, biarmonicidad y condiciones adicionales", "No retirar cuantificadores, medibilidad ni representacion de verdades sobre el diseno", "no_establecida"),
 ("L2-C36/L5-C05", "refutado", "alta", "P", "L5/DICTAMEN.md:142-150", "A3", "Contraejemplos a la implicacion EDP local integrada en dimension al menos dos", "No refuta la version estadistica global L5-C06", "no_establecida"),
 ("L5-C06", "confirmado", "media", "P", "L5/DICTAMEN.md:152-168", "A3,A5,A6", "Prueba global con semigrupo de calor y segundo momento, dentro de sus hipotesis", "Una sola media o promedio de semillas no verifica esos cuantificadores; prioridad exacta pendiente", "no_establecida"),
 ("L2-C37(a)", "condicionado", "alta", "P", "L2/INFORME_INDEPENDIENTE.md:646-660,717-734", "A3,A5,A6", "Antecedente NTK a etiquetas fijadas y cota de riesgo bajo convergencia L2 uniforme", "Faltan colas uniformemente integrables al intercambiar limites y ruido gaussiano", "antecedente_parcial_confirmado"),
 ("L2-C37(b)", "no_verificado", "alta", "P", "L2/INFORME_INDEPENDIENTE.md:646-660,717-734", "A3,A5,A6", "Separacion muP/campo medio por no afinidad no demostrada", "Exponente de informacion de SGD online no transfiere sin mas a flujo de diseno fijo", "no_establecida"),
 ("L2-C38", "confirmado", "media", "P", "L2/INFORME_INDEPENDIENTE.md:655-660", "A3,A5,A6", "Pendiente del predictor linealizado interpolante con Gram invertible", "A tiempo finito aparece I-exp(-TK); no afirmar exactitud a ancho finito", "antecedente_confirmado"),
 ("L3-C08/C09/C10/C13", "confirmado", "media", "P", "L3/INFORME_INDEPENDIENTE.md:77-111", "A3,coordinacion", "Riesgo minimax de fibra y consultas deterministas con condicionamiento declarado", "Orden supremo/esperanza cambia el resultado si se aleatorizan consultas", "antecedentes_y_adaptaciones_por_separar"),
 ("L3-C19", "confirmado", "media", "P", "L3/INFORME_INDEPENDIENTE.md:38-63", "coordinacion", "Cota analitica de discretizacion y programa semidefinido de coordinacion previo", "No formula cerrada de trayectorias; SLSQP flotante no es certificado por intervalos", "no_establecida"),
 ("L2-C61/C63/C64/C65", "condicionado", "alta", "P", "L2/INFORME_INDEPENDIENTE.md:1156-1228", "coordinacion", "Ley de umbrales y contraejemplo al exponente conjunto uniforme en ventana finita", "El pinchazo a d fijo no basta para el limite conjunto ni para SGD multiepoca", "no_establecida"),
 ("L4-C15/C16/C17", "confirmado", "media", "P", "L4/INFORME_INDEPENDIENTE.md:244-270,333-381", "A3", "Cierre de integrabilidad mediante positividad y meromorfia sobre el dominio real", "Existencia de polo, prior y soporte no se pueden omitir", "no_establecida"),
 ("L4-C18/C19/C24/C26", "confirmado", "media", "P", "L4/INFORME_INDEPENDIENTE.md:383-407,529-550", "A3,A5,A6", "Valores escalares RLCT y multiplicidades; condicion de momentos cerrada desde A3", "Prior uniforme y soporte deben justificarse; ancho fijo antes de n infinito; no tres hallazgos nuevos", "antecedentes_Aoyagi_confirmados_por_A5"),
 ("L4-C20/C21", "confirmado", "media", "P", "L4/INFORME_INDEPENDIENTE.md:409-488", "A3,A5", "Cotas Hessianas locales y extremos en regimen declarado", "Antecedente superior no atribuye automaticamente agudeza o version de borde", "antecedente_parcial_confirmado"),
 ("L4-C07/C08", "confirmado", "alta", "P", "L4/INFORME_INDEPENDIENTE.md:147-152", "A3,A5,A6", "Asintoticas bayesianas bajo hipotesis de Watanabe", "Predictivo posterior, KL y modelo fijo; no MSE de un estimador SGD", "antecedente_confirmado"),
 ("L4-C25(i)", "confirmado", "alta", "P", "L4/INFORME_INDEPENDIENTE.md:283-303", "A3,A6", "Exponente Gibbs bajo orden de limites y condiciones de soporte", "No inferir ley estacionaria de SGD ni elipticidad de minilotes", "no_establecida_para_formulacion_exacta"),
 ("L4-C25(ii)", "condicionado", "alta", "P", "L4/INFORME_INDEPENDIENTE.md:283-303", "A3,A6", "A3 da separacion por seleccion de pozos; A6 da control de igualdad compatible", "Singularidad de perdida no equivale a singularidad geometrica del conjunto reducido; SGD pendiente", "no_establecida"),
 ("L4-C53/C54/C55", "condicionado", "alta", "P", "L4/CLAIMS.toml:472-497", "A5,A6", "Antecedente Ferbach y modelos gausianos delimitados", "No se derivan automaticamente limites propios o barrera positiva; no extender a ReLU excluida", "antecedente_parcial_confirmado"),
 ("L4-C58/C59/C60/C61", "condicionado", "media", "P", "L4/INFORME_INDEPENDIENTE.md:1406-1450", "coordinacion", "Convexidad sobre mezclas y condicion variacional distinguida de dinamica", "Optimizacion en medidas no asegura escape de la red parametrizada", "antecedentes_por_cotejar"),
 ("L4-C64/C65", "refutado", "alta", "P", "L4/INFORME_INDEPENDIENTE.md:1552-1569", "A3,A4", "No aditividad confirmada; formula por dimension de fibra total refutada bajo lectura literal", "Descontar fibras internas en caso liso; no ley general singular", "no_establecida_para_ley_general"),
 ("L4-C74/C76", "confirmado", "alta", "P", "L4/INFORME_INDEPENDIENTE.md:464-523", "A3,A5,A6", "Soporte de borde cambia exponente; caso global liso con cero interior positivo", "Monografia 2009 y prioridad global no cerradas; cuadratura no demuestra divergencia", "no_establecida_globalmente"),
 ("L1-C17/C18/C19/C20", "confirmado", "alta", "P", "L1/INFORME_INDEPENDIENTE.md:73-103", "A4,A6", "Obstruccion y riesgo 1/(6L^4), con borde y ley fijados", "Certificado global no se deduce de una muestra; capacidad no seleccion dinamica", "no_establecida_para_formulacion_exacta"),
 ("L1-C21/C27/C29", "confirmado", "media", "P", "L1/INFORME_INDEPENDIENTE.md:105-125", "A4,A5", "Rigidez de una capa y argumento constructivo A4 para infimo a profundidad fija mayor", "La aproximacion W1-infinito propuesta por A4 merece revision adicional; no algoritmo de entrenamiento", "C27_antecedente_confirmado_otras_partes_abiertas"),
 ("L2-R14/R15_Hopf", "confirmado", "media", "P", "L2/INFORME_REVISION.md:102-111", "A4", "Hopf conserva obstruccion no detectada por la homologia considerada; brecha Lipschitz estricta en A4", "No prueba necesidad universal de categorias superiores; brecha explicita pendiente", "no_establecida"),
 ("L1-C12/C14/R18", "confirmado", "media", "P", "L1/INFORME_REVISION.md:83-89", "A4,A5", "Adquisicion finita, cotas de sincronizacion y construccion cubica propuesta por A4", "Orden extremal entre k^3 y k^4 sigue abierto; Rystsov primario ilegible para cotejo", "no_establecida_para_clase_factorizada"),
 ("L1-C13/R01", "condicionado", "media", "P", "L1/INFORME_REVISION.md:11", "A4", "Cola geometrica con ley iid de soporte completo o condicion por bloques suficiente", "Mero soporte por paso no basta; cota uniforme por letra no es necesaria", "no_establecida"),
 ("L2-C50/C51/C52/C53/C54/C55", "confirmado", "media", "P", "L2/INFORME_INDEPENDIENTE.md:936-1036", "A4", "Obstrucciones a certificados escalares multiplicativos y alcance de reescalas", "No extender a certificados con estado rico o identificar normas distintas sin prueba", "antecedentes_parciales"),
 ("L2-C56/C57/C58", "condicionado", "alta", "P", "L2/INFORME_INDEPENDIENTE.md:1038-1063", "A4", "Invariancia y codificacion necesitan clase admisible", "Un real arbitrario puede codificar toda palabra; imposibilidad requiere continuidad, precision o computo", "no_establecida"),
 ("X-C1", "confirmado", "media", "X", "comprobaciones/c1_cociente_fst.py:3-30", "A4,A6", "Contraejemplo al descenso de actualizacion euclidea al cociente indicado", "No refuta composicionalidad general ni obliga isometria para cada modelo puntual", "antecedente_confirmado"),
 ("X-C2", "confirmado", "media", "X", "comprobaciones/c2_haz_bipartito.py:19-80", "A4,A6", "Nucleo y dinamica en K2,2 con pasos estables", "Construccion usa clases para signos; hace falta aprender sin etiquetas de test", "antecedente_confirmado"),
 ("X-C3", "confirmado", "media", "X", "comprobaciones/c3_clustering_funtorial.py:14-68", "A4,A6", "Prueba por cadenas para single linkage y testigo exacto para complete", "Busqueda finita no demuestra unicidad, que requiere axiomas adicionales", "antecedente_confirmado"),
 ("X-C4", "condicionado", "media", "X", "RELEVAMIENTO.md:85-90", "A4,A6", "Suficiencia de gamma equivariante; lectura de necesidad para cada k refutada", "k ya equivariante funciona con cualquier gamma; corregir cuantificador universal", "antecedente_y_limite_confirmados"),
 ("X-C5", "condicionado", "media", "X", "comprobaciones/c5_derivada_booleana.py:45-56", "A4,A6,coordinacion", "Formalidad y evaluacion booleana distintas; representantes seguros permiten R pero falla RD5", "Prop21 y Def22 de Wilson-Zanasi no equivalen a inexistencia absoluta de operador", "antecedente_confirmado"),
 ("X-C6", "condicionado", "media", "X", "comprobaciones/c6_invariancia_optimizadores.py:39-76", "A2,A4,A5,A6,coordinacion", "GN afin sin damping de rango completo; signSGD no respeta rotacion generica", "EC-01 corrige gradiente de A4; damping fijo y pasos no lineales cambian algoritmo", "antecedentes_confirmados"),
 ("X-D1", "condicionado", "alta", "X", "DIRECCIONES.md:15-36", "A4,A5,A6", "Agenda de ablaciones falsables con antecedentes empiricos delimitados", "Igual numero de parametros no iguala informacion o coste; no prueba equivalencia estadistica", "no_establecida_para_contraste_completo"),
 ("X-D2", "condicionado", "alta", "X", "DIRECCIONES.md:40-70", "A4,A5,A6", "Clasificaciones elementales acotadas y contraejemplos de paso finito", "Separar campo, flujo, Euler, retraccion y memoria; clasificacion global abierta", "antecedentes_confirmados_prioridad_global_abierta"),
 ("X-D3", "condicionado", "alta", "X", "DIRECCIONES.md:74-97", "A4,A5,A6", "Protocolos de informacion incremental con controles de descomposicion existentes", "Tipo, presupuesto, dificultad, puntuador y agrupacion; consistencia no garantiza correccion", "prioridad_del_control_especifico_abierta"),
 ("E0-E4_y_sintesis", "confirmado", "alta", "P", "sintesis/MATRIZ_PROPUESTAS.csv:2-21", "A1,A6", "20 filas vs 17 por granularidad y tres desdoblamientos; ninguna evidencia E4 nueva", "No sumar revisiones o familias de modelos como replicas del fenomeno", "no_aplica"),
 ("Suficiencia_categorica", "condicionado", "alta", "X", "RELEVAMIENTO.md:5-15", "A4,A5,A6", "Hay codificaciones ordinarias suficientes para los observables auditados", "Traducibilidad no implica inutilidad; olvido concreto y observables deben fijarse", "no_establecida_para_tesis_universales"),
]

def locator(source, location):
    path, lines = location.rsplit(":", 1)
    if source == "P":
        first, sep, rest = path.partition("/")
        if first in DIRS:
            path = DIRS[first] + sep + rest
        return P, "investigacion_explicativa/" + path, lines
    return X, "exploracion_categorica/" + path, lines

def main():
    fields = ["id_familia", "claims", "estado_en_alcance", "severidad", "fuente_sha", "ruta_fuente", "lineas_fuente",
              "auditores", "evidencia_y_dictamen", "limite_o_pendiente", "originalidad", "verificacion_lean"]
    result = []
    for index, row in enumerate(ROWS, 1):
        claim, state, severity, source, location, auditor, evidence, limit, novelty = row
        sha, path, lines = locator(source, location)
        result.append(dict(zip(fields, [f"PROG01-{index:03d}", claim, state, severity, sha, path, lines,
                                       auditor, evidence, limit, novelty, "no_ejecutada"])))
    assert len({r["id_familia"] for r in result}) == len(result)
    assert all(r["estado_en_alcance"] in {"confirmado", "condicionado", "refutado", "no_verificado"} for r in result)
    buffer = io.StringIO(newline="")
    writer = csv.DictWriter(buffer, fieldnames=fields, lineterminator="\n")
    writer.writeheader()
    writer.writerows(result)
    output = AREA / "MATRIZ_CONSOLIDADA.csv"
    output.write_text(buffer.getvalue(), encoding="utf-8")
    with output.open(encoding="utf-8", newline="") as stream:
        assert list(csv.DictReader(stream)) == result
    print(json.dumps({"familias": len(result), "ids_unicos": True, "csv_releido": True, "promociones_E4": 0}))

if __name__ == "__main__":
    main()
