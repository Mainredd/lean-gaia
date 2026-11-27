# L4 — Informe de revisión (Fase III)

El informe independiente de L4 y B1 de esta revisión fueron escritos por Claude Opus 5.5. Desde B2 escribe Codex, GPT-6.2 Astra, esfuerzo medio. Material recibido: cuatro informes congelados con sus registros, verificaciones de Fase II (incluidos F2-L4, r1 y cierre) y el cálculo preliminar de Opus. L2 comparte familia con el autor de L4; L1, L3 y la segunda lectura Astra de esos dos informes comparten familia con el revisor actual. Las comprobaciones se identifican por argumento o cálculo.

## Resumen

La comparación se centra en la componente de la predicción que queda libre al interpolar. El contraste por ponderación, la pregunta revisada y sus límites aparecen en R08–R13.

## Revisión del propio informe

### Fe de erratas

[ARGUMENTO-PARCIAL · L4-R01] **P1 y precisión del cierre.** En C21 y en el resumen de C76 exigir dimensión funcional d_F>0. En dimensión cero se excluye el germen idénticamente nulo. Para d_F=d el factor tangencial vale uno. En C76 las cartas ambientales dan la mayoración y un cero interior con densidad positiva da la minoración del mismo polo. C15 no garantiza un sector de volumen suficiente en el dominio transformado. Por eso C17, la regla de C20 y el argumento general de C21 quedan parciales. C74 integra directamente las secciones del disco tangente y obtiene 3/4. C25 sigue como conjetura sobre una difusión particular. Para verdad no nula C26, C64 y C65 pueden usar C76; para verdad cero C64 usa el cálculo explícito de C18. **P2.** El término condicional de C26 es 1/(2n)+o(1/n). La multiplicidad dos de C19 en h=1 requiere el soporte allí fijado; alejando a de cero sólo contribuye la rama b=0. **P4.** La condición fundamental 3 exige analiticidad del cociente logarítmico con valores en L^s(q), s≥6. Falta verificar las hipótesis probabilísticas antes de inferir generalización.

[ESTABLECIDO · L4-R02] **P3.** En C36 con q=1 coincide el criterio ℓ₁. Para w₁−2w₂=1 el óptimo positivo en el ortante cerrado es (1,0), mientras que el firmado es (0,−1/2). **P5.** Chizat–Bach, hipótesis 3.2(i), acota el diferencial en subniveles. **P6.** Li et al., supuesto 3.5, incluye escape de la norma a infinito en cada extremo finito del intervalo maximal. **P8.** La actualización de Fong et al., III.2, usa el gradiente paramétrico del error compuesto E_I.

[DEMOSTRADO-AQUÍ · L4-R03] **P7.** Para dos polinomios cúbicos homogéneos sus gradientes son cuadráticos homogéneos. Cada sumando de D(∇g)∇f−D(∇f)∇g es producto de una forma lineal por una cuadrática, luego el corchete es homogéneo de grado tres o idénticamente cero. Para cúbicas inhomogéneas sólo se deduce grado a lo sumo tres.

[HIPÓTESIS-DE-TRABAJO · L4-R04] **P9.** La transitividad de C50 se restringe a la fibra c≠0 y al grupo indicado. En h=1 los escalares positivos conservan las dos ramas y el grupo multiplicativo completo las intercambia. En c=0 el origen queda fijo. **P10.** En el problema aproximado C35 exigir un potencial C² en un abierto especificado que contenga K y medir allí su hessiano, restringiendo después el supremo a K. Una traza sobre un segmento no fija las derivadas transversales. **P11.** En dos capas el transporte de la medida de neuronas puede identificar un minimizador global bajo las condiciones de separación inicial y convergencia de C05. La justificación profunda necesita controlar las dependencias entre capas y la convergencia del flujo límite; C72 ofrece una vía condicional. El resultado de tiempo finito de C56 por sí solo deja abierto el paso a tiempo infinito.

