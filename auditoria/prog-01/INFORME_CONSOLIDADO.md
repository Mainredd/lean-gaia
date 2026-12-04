# Auditoría PROG-01: informe consolidado del corte del 1 de diciembre de 2026

## Dictamen y alcance

La recuperación y la continuación acotada de A1–A6 están completas. Se preservaron los informes originales y se completaron los pendientes documentales asignados a A4–A6. Hay resultados matemáticos sólidos en modelos expresamente delimitados, errores o sobreextensiones que requieren corrección y preguntas abiertas que no se resuelven mediante una nueva etiqueta de madurez. **Ninguna propuesta queda promovida a E4 por esta auditoría.** No se ejecutó Lean, no se entrenaron redes y no se inició una formalización.

Fuentes auditadas: P=`c6237d4d9c65824610f57ca6c54c71ae4ea654c8` para el programa explicativo y X=`82d21e897ca16466c0068a2c84b87e0ed24f5c55` para la exploración categórica. Se leyeron sus objetos con `git show`, sin mover ramas originales. Las entregas originales están congeladas en el historial hasta `fc473c3`; las continuaciones independientes y sus auxiliares, en [`4fc6253`](https://github.com/Mainredd/lean-gaia/commit/4fc6253e98eacc737eb03941674d898a66000dad). Su integridad se registra en [CONGELACION_ENTREGAS](CONGELACION_ENTREGAS_2026-12-01.json). No se consultó `learning-foundations` ni informes E1–E8, y no se compararon los resultados con ese otro equipo.

La [matriz consolidada](MATRIZ_CONSOLIDADA.csv) agrupa las familias prioritarias, con SHA, ruta y líneas, auditores, evidencia, alcance, originalidad y estado de Lean separados. Agrupar no equivale a una lectura exhaustiva de todos los claims o de las 143 fichas históricas. Los informes individuales conservan derivaciones y localizadores más finos.

## Estado recuperado y nuevos cortes

| Auditor | Corte recuperado | Continuación de esta etapa | Límite que permanece |
|---|---|---|---|
| A1 | Proveniencia, cronología, manifiestos, genealogía y verificadores. | Se conserva su entrega; no se repite la investigación documental. | Prompts efectivos, accesos y objetos históricos faltantes requieren nueva evidencia. |
| A2 | Fórmulas y pruebas propuestas para flujo, GD y R17/R18 uniforme; cálculos propios. | Se revisa su alcance al consolidar; no se repiten simulaciones. | Revisión adicional de la reconstrucción uniforme, bibliografía exacta y regímenes fuera de sus hipótesis. |
| A3 | Rigidez, riesgo, NTK/μP, RLCT y contraste Bayes–difusión. | Se conserva su entrega y se identifica el solapamiento con cotejos posteriores. | Separación μP y traslado a SGD siguen abiertos. |
| A4 | Borde, ReLU, Hopf, autómatas y certificados. | [C1–C6 y D1–D3](A4_REANUDACION_2026-12-01.md): seis reproducciones y comprobación adversa propia. | Clasificaciones generales, entrenamientos y algunos textos de referencia no se cierran. |
| A5 | Bibliografía de flujo, paso finito, cota Hessiana, conectividad y rigidez ReLU. | [Once hallazgos y cobertura de 18 familias](A5_REANUDACION_2026-12-01.md), con lecturas primarias y límites explícitos. | Shamir–Yomdin íntegro y lectura legible de Rystsov; otros cotejos pendientes no son bloqueos de acceso demostrados. |
| A6 | Controles de paso/pesos y sonda de ruido. | [Comparación completa de matrices y protocolos N1–N7](A6_REANUDACION_2026-12-01.md), con controles aislados nuevos. | Contrastes confirmatorios, condiciones de mezcla y puentes a entrenamiento real. |

La indicación histórica «en ejecución» no se usó para afirmar actividad presente. Se relanzaron únicamente A4–A6 en sesiones nuevas sin historial del coordinador, leyendo cada cual su informe y las fuentes fijadas. Esta separación es procedimental; no se afirma una barrera de filesystem. Las entregas se congelaron antes de compararlas.

## Qué cambió entre las líneas de investigación

Los dos trabajos comparten el ancestro `52e9c8a` y tienen historias Git separadas. El contraste entre exploración categórica y programa explicativo es conceptual. El primer commit propio de la exploración (`a063aa9`, 20:29:31 del 27 de noviembre de 2026) es posterior a la integración de la síntesis Astra del programa. El historial fecha las entregas, con incertidumbre sobre cuándo se concibió, inició o comunicó cada trabajo. La base compartida y el corpus común de ambas síntesis delimitan el alcance de la separación documentada. [A1, cronología y genealogía](A1.md).

La **exploración categórica** dedica su relevamiento a estructuras como `Para`, lentes y composiciones, haces y categorías de Markov. Sus primeros cálculos ya usan núcleos y distribuciones finitas en la simetrización C4. El relevamiento F5 explicita el vínculo con teoría de la medida. Las direcciones D1–D3 plantean ablaciones, invariancia de optimizadores y residuos de diagramas. Son intervenciones verificables, con comparaciones de estructura todavía abiertas. La consigna efectiva de esa sesión sólo se conoce de manera parcial. [A1, P03–P04](A1.md), [A4, C1–C6 y D1–D3](A4_REANUDACION_2026-12-01.md).

El **programa explicativo** formula en su protocolo preguntas sobre generalización, dinámica y necesidad categórica, asigna a L1 un foco categórico e invita a reexaminar P30. Las misiones de L2–L4 abren otros caminos. Probabilidad y medida aparecen desde los primeros borradores como instrumentos para resolver problemas específicos. En L1-C13 la ley i.i.d. permite acotar el tiempo de sincronización y en L1-C19 la medida de volumen convierte la obstrucción de borde en riesgo medio. Los otros informes usan leyes de prueba para el riesgo condicional, corchetes y métricas para la selección del interpolante, y la geometría singular para distinguir complejidad bayesiana de dinámica. Esas elecciones concretas exceden las instrucciones explícitas registradas. Su aparición en el historial acredita selección dentro del encargo. Para identificar un efecto causal del prompt harían falta los mensajes efectivos, materiales de contexto y una comparación controlada. [A1, P01–P06](A1.md).

## De una descripción matemática a una explicación

Un formalismo puede representar correctamente la composición de capas o la actualización del optimizador. El paso explicativo exige una consecuencia que distinga dos mecanismos en condiciones definidas. El contraste de reponderación identifica cambios de interpolante en los modelos analizados si se fija el paso y se controla la estabilidad. El riesgo de prueba exige además una ley y una verdad o clase de verdades. De modo análogo, el resultado topológico acota lo que cualquier predictor admisible puede lograr con un borde dado. Una explicación del entrenamiento además tendría que predecir qué mapas realiza el algoritmo y bajo qué distribución esa diferencia se observa. La sonda de etiquetas caracteriza un aspecto de la regla de actualización, mientras la adquisición útil de rasgos exige un observable adicional. Estas distinciones mantienen la evidencia del programa en los regímenes concretos en que se obtuvo.

## Hallazgos sólidos y límites explicativos

### Dinámica, geometría y pesos

A2 reconstruye el contraste continuo local de L5-C04 con rango completo, regularidad, inmersión y pesos separadores donde corresponden. La conclusión observada es una diferencia del predictor fuera del diseño, no una mejora universal del error de prueba. El ejemplo escalar de paso efectivo de L5-C07 y el contraste a pesos normalizados son preguntas distintas.

El corte A2 contiene además una prueba propuesta para el resto uniforme de R17/R18, incluso con Gram correlacionado. El control modal de la suma de `F^m hC` evita que aparezca el número de condición de `C^{-1/2}`; la convolución controla longitud y error sumable. La coordinación revisó ese mecanismo, sin convertirlo en compilación Lean o validación bibliográfica completa. El comentario condicionado de A6 describe el estado de la fuente y su revisión propia; no elimina la derivación de A2. Véase [EC-02](ERRATAS_COORDINACION_2026-12-01.md).

Un contraste discreto puede aparecer con corchetes nulos. Su signo también puede cambiar con el paso estable si el coeficiente completo cambia. Por tanto, un efecto de reponderación no identifica por sí solo un mecanismo geométrico exclusivo. La tasa de entrenamiento puede deteriorarse al reducir un peso aun cuando el resto del **extremo** sea uniforme. El criterio de parada no puede ocultar los residuos de esas modalidades.

### Sonda de ruido y rigidez

La regla afín en etiquetas, bajo integrabilidad, produce riesgo `B+tV`. Las fórmulas de derivadas gaussianas tienen antecedentes precisos; A5 compara Price y Lee en sus regímenes. El diagnóstico es unilateral: curvatura puede descartar la regla afín bajo un algoritmo fijado, pero no identifica por sí sola aprendizaje útil de rasgos. Las reglas de umbral, SignGD, parada adaptativa y cancelación sobre semillas delimitan interpretaciones más fuertes.

A3 distingue la EDP local integrada refutada de la recíproca estadística global con clase rica de verdades, regularidad y crecimiento global. Una curva para una verdad o una media de etiquetas no verifica esos cuantificadores. El paso de resultados NTK puntuales al riesgo integrado exige colas o integrabilidad uniforme; la separación μP/campo medio todavía necesita una afirmación y un contraste para el algoritmo concreto, no sólo el exponente de información de otro régimen.

### RLCT, Bayes, soporte y SGD

Se conservan el cierre de integrabilidad propuesto por A3, los ejemplos de multiplicidad y la importancia de soporte/prior. El disco tangente da un exponente distinto al de un cero interior liso; la cuadratura ilustra el argumento, pero no demuestra la divergencia crítica.

En el modelo gaussiano escalar de C26, `E f²=2K+3K²` verifica la condición local de momentos. **Esto ya estaba en A3**; A5 y A6 lo cotejan por separado y no se cuentan como tres resultados nuevos. La coordinación volvió a comprobar que la condición exigida es la ecuación (12) de [Watanabe 2013, §3, p. 872](https://www.jmlr.org/papers/volume14/watanabe13a/watanabe13a.pdf#page=6). A5 aporta ahora pasajes efectivos de los originales de Aoyagi y Aoyagi–Watanabe, separando sus priors de la bola uniforme utilizada en P. La conclusión bayesiana es sobre el predictivo posterior y su pérdida declarada, con ancho fijo; no sobre el MSE de cualquier estimador.

A3 presenta un ejemplo de separación de exponentes mediante selección de pozos; A6 un control positivo de igualdad para una pérdida cuártica. No son resultados opuestos. La singularidad del mínimo y la singularidad geométrica del conjunto reducido requieren una distinción adicional. La covarianza de minilotes no puede identificarse con una difusión uniformemente elíptica por decreto; en interpolación puede anularse. El puente a SGD permanece sin verificar.

La fórmula basada en la **dimensión total** de la fibra de composición falla bajo la lectura literal examinada por A3/A4: en el caso liso deben descontarse las fibras internas. Esto no establece una ley singular universal alternativa.

### Topología, ReLU y sincronización

A4 da argumentos para obstrucción de borde, riesgo exacto en la clase Lipschitz, rigidez de una capa y una construcción aproximante a profundidad fija mayor. Estos últimos argumentos se conservan como contribuciones de la auditoría que requieren revisión adicional de su prueba y precedencia antes de formalizar, no como resultados ya compilados. El óptimo funcional no garantiza que un entrenamiento encuentre sus realizadores.

Una muestra pequeña sin pérdidas grandes no refuta una obstrucción global. Borde, constante Lipschitz, ley de volumen y radio de cobertura son hipótesis, no mediciones automáticamente certificadas. El caso de Hopf delimita el olvido homológico considerado; no demuestra necesidad universal de categorías superiores.

La cota cúbica de sincronización factorizada que A4 ya había dejado escrita se conserva sin repetirla. El orden extremal entre las cotas disponibles sigue abierto y no lo determina el umbral de un autómata sin la restricción factorizada.

## Resultados nuevos al cerrar la exploración

1. **C1–C3:** las cuentas quedan reproducidas y delimitadas. Para C3, A4 aporta argumentos generales por cadenas y un testigo sin empates para complete linkage; una búsqueda finita no prueba por sí sola un teorema universal.
2. **C4:** la equivariancia de `gamma` es suficiente para la garantía general, pero no necesaria para cada núcleo `k`. Si `k` ya es equivariante, cualquier mezcla normalizada de sus términos simetrizados devuelve `k`. Se debe corregir ese cuantificador al resumir X.
3. **C5:** evaluar polinomios en los dos puntos booleanos no prueba igualdad de coeficientes. Además, [Wilson–Zanasi, §3.1, Definición 22](https://arxiv.org/html/2101.10488v1#S3.SS1) define un operador sobre clases mediante representantes seguros, aunque la seguridad no sea composicional y falle RD.5. La imposibilidad de descender la derivación formal no es imposibilidad de definir cualquier operador.
4. **C6/D2:** Gauss–Newton de rango completo sin damping respeta cambios afines; el campo tangente, el flujo y un paso aditivo finito tienen invariancias distintas. El damping identidad fijado de nuevo en cada carta rompe covariancia incluso bajo un reescalado lineal. La tabla de X sólo usa una rotación de 90° para signSGD, no todas las rotaciones. La coordinación detectó y corrigió en una nota separada un valor numérico del gradiente usado en la continuación A4; el contraejemplo y sus conclusiones se conservan ([EC-01](ERRATAS_COORDINACION_2026-12-01.md)).
5. **D1/D3:** hay propuestas falsables útiles cuando se fijan intervención, tipos, métrica, información y presupuesto. Igual tamaño no iguala capacidad o coste. Consistencia no implica corrección. Los antecedentes consultados ya incluyen controles de descomposición, por lo que un control futuro debe precisar qué información adicional aporta.

Las codificaciones ordinarias bastan para varios observables auditados. Eso no demuestra inutilidad de la formulación categórica, ni que cualquier estructura reducida conserve esos observables. Una afirmación de minimalidad requiere un olvido específico, una clase admisible de codificaciones y una consecuencia que deba recuperarse.

## Discrepancias, independencia y reproducibilidad

La matriz principal tiene 20 filas y Astra 17; A6 identifica tres desdoblamientos de mecanismos, no tres resultados adicionales. Coincidencia editorial sobre el mismo corpus no es evidencia empírica independiente. Las calificaciones E deben acompañar un régimen, y las de madurez matemática, originalidad y relevancia se registran por separado.

Las [precisiones EC-01–EC-05](ERRATAS_COORDINACION_2026-12-01.md) dejan trazabilidad de diferencias entre auditores y de la corrección numérica, sin sobrescribir entregas congeladas. En particular, no se oculta el estado más fuerte propuesto por A2 ni se presenta una verificación independiente del mismo cálculo como un descubrimiento nuevo.

A4 reprodujo seis scripts inspeccionados de X y conservó copias y salida idénticas; además ejecutó un auxiliar adverso propio. A6 inspeccionó diez AST y ejecutó sólo controles propios nuevos. La coordinación verificó los hashes de diez originales y catorce artefactos nuevos, las seis copias exactas y la discrepancia numérica EC-01 mediante extracción restringida del AST y fracciones. El [resultado del control](VERIFICACION_COORDINACION_2026-12-01.json) y su [script](verificacion_coordinacion_20261201.py) son persistentes. No se declara una ejecución general del código de P, ni compilación Lean.

## Bibliografía y bloqueos efectivos

A5 distingue pasajes leídos, pruebas cotejadas, textos consultables y lecturas no realizadas. No afirma una búsqueda exhaustiva de prioridad. El texto íntegro de Shamir–Yomdin sigue sin conseguirse por las vías utilizadas; Rystsov se localizó pero no resultó legible para el cotejo. Esos límites no refutan los teoremas ni acreditan novedad de una adaptación. Watanabe 2009, Press, partes del libro de 2026, KET y otros elementos quedan como cotejos pendientes, no como inaccesibilidad demostrada por defecto.

No faltan archivos científicos locales por rescatar al cierre de este corte. Sí faltan piezas históricas que sólo pueden aportar sus responsables, nuevas lecturas primarias y decisiones sobre qué experimento realizar. Los controles sobre el mismo ejemplo quedan por debajo de E4 en ausencia de un contraste independiente compatible.

## Próximas decisiones

Las [preguntas y recomendaciones previas](PREGUNTAS_Y_RECOMENDACIONES.md) se conservan; A6 añade siete protocolos concretos. Antes de emprender nueva investigación, corresponde elegir el observable prioritario y el régimen, aportar si se desea los registros históricos faltantes y decidir si se revisan/formalizan las nuevas derivaciones. Para un ensayo, deben congelarse predicción, controles, tolerancias, unidades independientes y datos confirmatorios antes de observarlos.

La continuación científica futura puede centrarse en un cotejo primario pendiente o en uno de esos protocolos; no requiere rehacer A1–A6 ni confundir las preguntas abiertas con un fallo operativo. Ninguna formalización o entrenamiento se inicia automáticamente con este informe.

## Conservación y publicación

Sólo se escribieron archivos bajo `auditoria/prog-01/`. El intento de escribir el índice Git local fue denegado; no se cambiaron permisos ni se forzó el historial. Los commits de recuperación y congelación se publicaron mediante el conector autorizado de GitHub con padre esperado, revisión de diffs y actualización sin fuerza de `audit/codex`. Este consolidado se publica en un corte incremental posterior sobre `4fc6253`.

El clon local conserva `HEAD=fc473c3` y los nuevos archivos en disco porque no se pudo escribir su índice/refs. La ref local `origin/audit/codex` no representa por sí sola el estado actual de GitHub. El [checkpoint de reanudación](CHECKPOINT_2026-12-01.md) y el comprobante local de publicación distinguen esos estados; no debe usarse una operación que borre los archivos locales para sincronizarlos.
