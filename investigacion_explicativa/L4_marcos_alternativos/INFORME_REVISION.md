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

## Revisión de L1

[ARGUMENTO-PARCIAL · L4-R05] L1 distingue una celda dirigida de la identidad al aprendiz compuesto de la llegada efectiva al conjunto invariante donde son correctas tanto salida como solicitud. Para L1-C13 hace falta una ley común de soporte completo o una cota inferior uniforme apropiada. Si el único ejemplo que permite entrar aparece en el paso i≥1 con probabilidad 2^{−i−1}, la probabilidad de entrar es a lo sumo 1/2. Para L1-C19 el borde identidad exige L≥1. La red de L1-C20 certifica un umbral de pérdida bajo su condición de cobertura; puede omitir el cero donde se realiza el máximo. F2-L1-astra distingue estos alcances. Falta un procedimiento de aprendizaje que produzca la calibración y la regularidad requeridas.

## Revisión de L3

[ARGUMENTO-PARCIAL · L4-R06] L3-C05 conserva la trayectoria observada al variar el bloque cruzado de la métrica. L3-C06 acota exactamente la salida oculta con espectro acotado y bloque observado fijo. Esto limita la inferencia desde los residuos, aunque se conozcan para todo tiempo. L3-C15 agrega la incertidumbre independiente de la verdad en su prueba ortogonal. Falta identificar qué métricas realiza una arquitectura dada. Según F2-L3-astra, L3-C13 requiere predictores estandarizados y submatrices de orden 2k disponibles para esa versión de la cota. En L3-C17 la unicidad requiere Dy≠0 y el umbral requiere T>0. La identidad con regresión de L3-C18 supone diseño previo vacío y R=‖q‖=1. Esas restricciones importan al elegir una etiqueta adicional tras entrenar.

## Revisión de L2

[ARGUMENTO-PARCIAL · L4-R07] L2-C41 exige un minimizador único común en la fibra para la familia de pérdidas ponderadas. L4-C34 obstruye un potencial que reproduzca todos los campos en coordenadas de salida. Una incompatibilidad diferencial para todas las pérdidas deja sin decidir la selección final para un diseño fijo. Inversamente, con Z invertible toda interpolación fija w, aunque los campos no conmuten. También funciona con una coordenada libre inerte y el regularizador cuadrático centrado en la inicialización. Por ello la necesidad de conmutar en L2-C44 exige excluir direcciones de corchete invisibles en la selección. Para suficiencia falta pasar de las predicciones ZG a G en la fibra.

[DEMOSTRADO-AQUÍ · L4-R08] En el ejemplo L2-C43 sea G(x)=(x₁,x₂,x₃+x₁x₂), Z de filas e₁,e₃, x(0)=0, y=ε(a,b), C=diag(c,1), c>0 fijo. Escribamos H=ZG, r=H−y, J=DH. Entonces r′=−JJᵀCr. En una bola fija pequeña alrededor de cero J tiene rango pleno y está acotada. La energía ‖C^{1/2}r‖² decae exponencialmente por coercividad uniforme de C^{1/2}JJᵀC^{1/2}. Así ‖x′‖≤K|ε|exp(−kt) mientras x esté en la bola. Para ε pequeño la longitud total permitida es menor que su radio, luego existe el flujo para todo tiempo y converge a un interpolador. Como JJᵀ=I+O(ε) uniformemente, variación de constantes en r′=−Cr+(I−JJᵀ)Cr da r=−ε exp(−Ct)(a,b)+e, con ‖e‖ en L¹ y en L∞ de orden ε² (convolución de exponenciales integrables). Ahora x₁=r₁+εa y x₂′=−x₁r₂. Al integrar, los productos con el error aportan O(|ε|³) por esas dos normas. Se obtiene x₂(∞)=ε²ab∫₀^∞(1−exp(−ct))exp(−t)dt+O(|ε|³)=ε²ab c/(1+c)+O(|ε|³). Las constantes pueden depender de a,b,c; si ab=0 el término cuadrático desaparece.

[REFUTADO · L4-R09] Extiéndase G de R08 con salida x₄, x(0)=0 y Z=[I₃ 0]. Para C diagonal positiva y y=ε(1,0,1), el mismo argumento local de energía y longitud se aplica porque DH(0) tiene filas ortonormales. El cuarto parámetro es constante y el límite en salida es (ε,0,ε,0) para todo C. En cero V₁=e₁, V₂=e₂, V₃=e₃ y V₃(x)=(x₂,x₁,1,0). Con la convención DVⱼ Vᵢ−DVᵢ Vⱼ se obtiene [V₁,V₃]=e₂. Los demás pares llevan η₂=0. Como DG(0)=I, al comparar c=(2,1,1) y c′=(1,1,2), L2-C45 predice una diferencia ε²e₂/3+O(|ε|³). La diferencia exacta es cero. El cuarto grado de libertad permite interpolantes distintos, aunque este flujo conserva su valor inicial.

[CONJETURA · L4-R10] El cálculo de Opus en scratch compara el coeficiente del corchete con su proyección a ker Z paralela a im(PZᵀ), P=DG DGᵀ en x₀. Reproducción desde scratch con Python 3.14.8 y NumPy 2.5.4: `python3 sesgo_ponderacion.py`; salida en el .txt homónimo. RK4, h=.005; E1 usa T=80/min(c,1), a=1, b=1 o −2, ε=.2,.1,.05, c=.5,1,2,4. E2 usa ε=.05,T=80 y las variantes impresas. E3 usa x₀=(.6,−.4,.2), dos filas construidas por QR (semilla 20261127), η=(1,1), T=80 y referencia c=(1,1). Con (3,1) al bajar ε de .08 a .02 la segunda componente de la diferencia dividida por ε² pasa de .116754 a .111884; la proyección oblicua da .110268 y la ortogonal .136370. E1 y E2 controlan signos y la dirección observable. Es evidencia numérica de un ejemplo a tiempo finito. No se midió riesgo poblacional.

## Convergencias y discrepancias

[HIPÓTESIS-DE-TRABAJO · L4-R11] **A.** L1 pregunta qué información sobrevive al olvido del borde marcado o a la truncación; el grado en π₃(S³) distingue extensiones que el 2-tipo identifica. L2 pregunta por certificados invariantes bajo cambios de escala entre capas; para un escalar constante en órbitas basta el cociente, aunque éste olvida estabilizadores. L4 pregunta qué función selecciona un algoritmo; un cambio de parametrización preserva la realización y puede cambiar el gradiente euclídeo. Las tres posiciones coinciden al exigir un observable. Discrepan sobre el costo de omitir coherencias porque sus observables son distintos. Ensayo discriminante: entrenar con dos marcas de frontera, una constante y otra identidad, igual cota Lipschitz L≥1, lectura radial y datos uniformes en la bola de dimensión cuatro. Medir pérdida volumétrica y calibración en borde. L1 predice una barrera para identidad aun con optimización perfecta; el mapa constante unitario permite pérdida cero para la otra marca. Cambiar a continuación la métrica manteniendo fija la marca separaría pérdida alcanzable de pérdida alcanzada. La diferencia de grados discrimina al 2-tipo desnudo; una descripción ordinaria enriquecida con el grado sigue disponible. El experimento no establece necesidad universal de categorías superiores.

[HIPÓTESIS-DE-TRABAJO · L4-R12] **B y C.** L4-P2 aporta una pregunta de integrabilidad y estabilidad aproximada de un potencial sobre K. Puede controlar una trayectoria si se controla el error de los campos y el tiempo de integración. Para identificar el interpolante a tiempo infinito falta una estimación uniforme de las colas. L2-P2 aporta la intervención c→c′ con datos e inicialización fijos. En R08, medir la coordenada libre discrimina entre c=1 y c=2 para ab≠0 y ε pequeño. Con una métrica constante positiva el flujo lineal sale de cero por im(PZᵀ), que corta cada fibra interpolante accesible en un único punto: cambiar pesos positivos preserva el límite. Cambiar P puede moverlo manteniendo el mismo bloque observado, como en L3-C05. La cota de L3-C06 concierne a ese segundo experimento. En el primero cambian las velocidades aun con clase y P(x) fijados. Ninguna de las dos intervenciones identifica la etiqueta de prueba. Se mantienen M3/E3 para el ejemplo de ponderación de R08, M1/E1 para la estabilidad aproximada general de C35 y M3/E2 para el radio bajo las restricciones de L3. Falta contrastar el mecanismo con un entrenamiento independiente en el régimen que se quiera explicar.

[CONJETURA · L4-R13] **Pregunta derivada (C).**

1. Respuesta de una predicción fuera de muestra a la ponderación.
2. Dos ajustes con idénticas etiquetas pueden extrapolar de manera distinta.
3. La fibra de interpolación obliga a proyectar cualquier diferencia.
4. Sean G:ℝᵖ→ℝᵈ, H=ZG, J=DG(x₀), P=JJᵀ, Vᵢ=∇Hᵢ y Π=I−PZᵀ(ZPZᵀ)⁻¹Z. Sea B(c) el límite en salida del flujo cuadrático con pesos c desde x₀.
5. G de clase C⁴ cerca de x₀ interior, DH(x₀)DH(x₀)ᵀ=I, y=H(x₀)+εη, pesos positivos fijos.
6. ¿Es B(c)−B(1)=ε²ΠJΣᵢ<ⱼ[Vᵢ,Vⱼ](x₀)ηᵢηⱼ(cᵢ−cⱼ)/(2(cᵢ+cⱼ))+O(|ε|³) para ε→0?
7. Li et al. tratan parametrizaciones conmutativas y equivalencia de flujos.
8. En R08 el corchete cae en la dirección libre; en R09 la proyección lo anula. Si los pesos son todos iguales sólo cambia el reloj.
9. R08 resuelve un modelo triangular; E3 distingue dos proyecciones numéricamente.
10. La variación de segundo orden de los residuos también realimenta los campos.
11. Expandir las integrales en tiempo en una bola de rango pleno y controlar en L¹ los restos mediante decaimiento exponencial como en R08.
12. Una respuesta positiva predice signo y magnitud del cambio cuadrático para una sonda lineal q aplicando qᵀ al coeficiente.
13. Un contraejemplo con filas ortonormales y límite interpolante identificaría información de segundo orden ausente del corchete proyectado.
14. El problema caracteriza la dependencia del punto final de un flujo sobre una fibra regular.
15. Permitiría anticipar qué etiquetas de entrenamiento reponderar para mover una predicción libre. El riesgo requiere además la verdad en esa dirección.
16. Antecedentes parciales en R14.
17. M2/E3. Hay un coeficiente falsable frente a invariancia o proyección ortogonal y falta la prueba general.

[HIPÓTESIS-DE-TRABAJO · L4-R14] **D.** El 27-11-2026 se buscó en índice web «implicit bias sample weighting gradient flow Lie bracket mirror descent data reweighting interpolation second order oblique projection implicit regularization» y «gradient flow reparametrizing mirror descent commuting parametrizations Lie bracket implicit bias Li Wang Lee Arora». Se cotejaron resultados de arXiv y NeurIPS. Li et al., teorema 4.9, ya proporcionan la identificación espejo bajo el supuesto 3.5 y conmutatividad; Woodworth et al., teorema 1, ya caracterizan un sesgo diagonal dependiente de la escala inicial. Chou, Maly y Stöger estudian elección de reparametrización y regularizadores inducidos; se leyó el resumen primario. La pregunta residual de R13 compara dos pesos con el mismo G no conmutativo. Antecedentes verificados parcialmente: queda cotejar expansiones de sensibilidad del punto final en flujos de mínimos cuadrados. La búsqueda no permite atribuir prioridad.

## Abandonado y negativo

Se retira la fórmula universal sin proyección por el contraejemplo de R09. Se conserva la discrepancia de R11 sobre qué información debe retener una descripción categórica y la de R12 sobre qué intervención identifica la geometría.

## Fuentes

`chou2023induce` — Hung-Hsu Chou, Johannes Maly y Dominik Stöger, *How to induce regularization in linear models: A guide to reparametrizing gradient flow* (2023, v3 de 2026), resumen verificado; comparación técnica pendiente. [arXiv](https://arxiv.org/abs/2308.04921)

Las claves ya registradas por L4 se localizan en FUENTES.md.
## Balance de propuestas

[HIPÓTESIS-DE-TRABAJO · L4-R15] Para las cinco propuestas del informe de L4 se conserva la evaluación bibliográfica de Fase II con los siguientes ajustes de alcance. Los niveles M se refieren a los resultados parciales citados y los E a su consecuencia para el aprendizaje.

| Propuesta | M × E | Fundamento y límite |
|---|---|---|
| L4-P1 | M3 × E1 | C76 caracteriza el polo con cero regular interior. R01 deja condicionado el paso al error predictivo y abierta la extensión a soportes tangentes. |
| L4-P2 | M3 × E2 | C36 caracteriza el criterio límite en el ortante bajo interpolación positiva para cada escala. La versión aproximada de C35 queda en M1/E1. |
| L4-P3 | M3 × E2 | C70 distingue estabilidad local y comportamiento de las iteraciones en el ejemplo escalar. La suficiencia funcional de C43 queda conjetural incluso restringiendo el paso. |
| L4-P4 | M3 × E1 | C48 y C50 permiten comparar componentes y simetrías en el modelo bilineal. La existencia de caminos no determina qué cuenca alcanza el entrenamiento. |
| L4-P5 | M3 × E2 en el régimen de dos capas | La conclusión condicional sobre el óptimo usa la dinámica de medidas de R04. La extensión profunda propuesta sigue en E1. |

Para la pregunta nueva de R13 se desglosa el juicio cualitativo del protocolo.

| Dimensión | Valor y motivo |
|---|---|
| Novedad potencial | No evaluable con prioridad bibliográfica, según la búsqueda parcial R14. |
| Profundidad | Media. El término cuadrático requiere estimar el flujo hasta su límite. |
| Solidez | Media. R08 resuelve un ejemplo y R09 excluye una fórmula rival. |
| Generalización | Baja. Se fijan régimen local, pérdida cuadrática y ortonormalidad inicial. |
| Fertilidad | Alta. Permite variar la métrica, el diseño o la sonda de prueba por separado. |
| Capacidad explicativa | Media. Relaciona el orden de ajuste con la componente libre en el ejemplo triangular. |
| Capacidad predictiva | Alta dentro del ejemplo. Se puede medir el coeficiente con dos ponderaciones y una sonda. |
| Independencia respecto de GAIA | Alta. El cálculo usa únicamente la ecuación de flujo. |
| Viabilidad | Alta para la pregunta local. La coercividad del gramiano permite controlar las colas temporales. |

