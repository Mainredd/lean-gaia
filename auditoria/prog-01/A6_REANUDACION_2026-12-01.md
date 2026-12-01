# A6 — Reanudación del 1 de diciembre de 2026

## Checkpoint temprano

Rama verificada: `audit/codex`. Se leyeron únicamente las instrucciones raíz, `auditoria/AGENTS.md`, `COORDINADOR.md` y la entrega propia `A6.md` con sus dos auxiliares previos. `A6.md`, `A6_controles.py` y `A6_controles.salida.txt` se conservarán intactos. Las fuentes se consultarán exclusivamente con `git show` sobre P=`c6237d4d9c65824610f57ca6c54c71ae4ea654c8` y X=`82d21e897ca16466c0068a2c84b87e0ed24f5c55`.

Alcance de este corte: RLCT, visibilidad topológica, exploración categórica, reproducibilidad y comparación de las dos síntesis/matrices con E0–E4. No se repetirán controles previos de paso/pesos/sonda. No se ejecutarán scripts fuente, entrenamiento ni Lean. La inspección comienza por los scripts como texto; cualquier cálculo nuevo será aislado y permanecerá en esta carpeta. No se leerán A1–A5, E1–E8 ni learning-foundations, ni se publicará fuera del repositorio.

Estado inicial: pendientes de verificación documental. El checkpoint no acredita resultados nuevos.

## Corte cerrado: alcance y resultado

Este corte completa los cinco pendientes documentales de A6 y propone contrastes nuevos finitos. No acredita E4 a ninguna propuesta de P. Confirma el efecto del soporte en RLCT, cierra por derivación propia una condición técnica del ejemplo gaussiano C26, delimita la visibilidad topológica y encuentra dos sobreextensiones evitables en la lectura de los controles categóricos. No prueba la conjetura general RLCT–difusión/SGD, ni la necesidad o inutilidad universal de categorías. Los ensayos futuros quedan especificados, sin entrenamiento ni ejecución de scripts fuente.

Convención de citas: `P:ruta:Lx–Ly` significa el archivo bajo `investigacion_explicativa/` en el SHA completo P indicado arriba; `X:ruta:Lx–Ly`, bajo `exploracion_categorica/` en X. Cada localizador corresponde a numeración de `git show`, no al archivo de una rama móvil. Enlaces base al árbol privado congelado: [P](https://github.com/Mainredd/lean-gaia/tree/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa) y [X](https://github.com/Mainredd/lean-gaia/tree/82d21e897ca16466c0068a2c84b87e0ed24f5c55/exploracion_categorica). Sólo se consultaron fuentes públicas ya identificadas para el cotejo bibliográfico; no se enviaron documentos privados a esas fuentes.

Estados usados: **confirmado** para una comprobación documental, derivación o contraejemplo efectivamente presentado aquí; **condicionado** cuando el alcance exige hipótesis o un puente pendiente; **refutado** para la lectura universal concreta que encuentra un contraejemplo; **no verificado** cuando no se obtuvo evidencia suficiente. El estado de una fila de matriz no equivale a una nueva auditoría de todas sus demostraciones.

## A6-R01 — Las matrices no son dos conjuntos independientes de resultados

**Severidad: media, por riesgo de agregación. Estado: confirmado documentalmente.** La matriz principal tiene 20 filas de datos; Astra tiene 17, esto es, 16 propuestas y una pregunta derivada. La diferencia es exactamente tres desdoblamientos: topología/ReLU, contraste normalizado/paso efectivo y núcleo RLCT/cota pendiente. No aparecen tres confirmaciones nuevas. Los encabezados también difieren: la primera usa una etiqueta escalar E y una nota; la segunda incorpora explícitamente el régimen en la columna E. Un parser que busque sólo `nivel_explicativo` pierde toda la información E de Astra. Nuestro auxiliar leyó cada esquema por su nombre real, comprobó identificadores únicos y ausencia de E4; no ejecutó el verificador fuente.

Fuentes: [matriz principal, filas 2–21](https://github.com/Mainredd/lean-gaia/blob/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa/sintesis/MATRIZ_PROPUESTAS.csv#L2) y [matriz Astra, filas 2–18](https://github.com/Mainredd/lean-gaia/blob/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa/sintesis_astra/MATRIZ_PROPUESTAS.csv#L2). La tabla siguiente cubre **todas** las filas, agrupando los tres desdoblamientos. E indicado es el alcance que las fuentes permiten evaluar, no una promoción de madurez M.

| Propuesta común | Principal: línea, E | Astra: línea, E por régimen | Lectura A6 |
|---|---|---|---|
| L1-P1 | 2, E1 | 2, E1; E3 interno finito | E1 hacia aprendizaje continuo; la predicción combinatoria interna no acredita ese puente. |
| L1-P2 | 3–4, E2 top / E2 ReLU | 3, E2; E3 sintético | Dos mecanismos distintos. E3 para contraste de capacidad con borde certificado; E0 respecto de selección dinámica sin algoritmo especificado. |
| L1-P3 | 5, E3 | 4, E3 continuo / E1 redes | Coinciden bajo régimen local y cuantificadores expresos. |
| L2-P1 | 6, E3 | 5, E3 linealizado / E2 delimitado | E3 para afinidad/predicción de pendiente con algoritmo fijado. Separación NTK/rasgos condicionada; no es E4. |
| L2-P2 | 7, E2 | 6, E2 histórica | Propuesta sustituida; no contabilizarla como segundo respaldo del mecanismo de P5. |
| L2-P3 | 8, E2 | 7, E2 | Mecanismo negativo de certificados bajo clase concreta; E1 para una explicación positiva de redes entrenadas. |
| L2-P4 | 9, E2 | 8, E2 lineal / E1 rasgos | La etiqueta única de la principal corresponde al núcleo espectral, no a las conjeturas sobre rasgos. |
| L2-P5 | 10, E3 | 9, E3 continuo / E1 redes | Mismo núcleo de L1-P3; no línea independiente. |
| L3-P1 | 11, E3 | 10, E3 lineal / E1 redes | Contraste exacto condicionado al modelo lineal precondicionado. |
| L3-P2 | 12, E3 | 11, E3 lineal / E1 profundo | Contraste exacto condicionado a recuperación lineal sin ruido y diccionario fijo. |
| L3-P3 y L5-C07 | 13, E1; 14, E2 | 12, E2–E3 para C07 / E1 general | La principal separa mejor el resultado probado de la expansión uniforme pendiente; Astra los separa en el texto. A6 previo identifica E3 local para C07, sin transferirlo a R17. |
| L4-P1 | 15, E3 núcleo; 16, E1 cota/SGD | 13, E3 Bayes / E1 SGD | C74/C76 y el puente C25 tienen estados distintos. La cota matemática pendiente y el puente empírico tampoco son una sola cuestión. |
| L4-P2 | 17, E2 | 14, E2 difeomorfismos / E1 sobreparametrización | Coinciden; la longitud finita y el régimen cuadrado limitan el mecanismo. |
| L4-P3 | 18, E2 | 15, E2 a parametrización fija | Explica estabilidad lineal local, no selección universal de mínimos. |
| L4-P4 | 19, E2 | 16, E2 lineal/gaussiano / E1 no lineal | Modelo cerrado y conjetura C53 no tienen la misma evidencia. |
| L4-P5 | 20, E2 | 17, E2 campo medio | Marco asintótico externo; su exposición en dos síntesis no añade réplica. |
| L4-R13 | 21, E2 | 18, E2 local / E1 redes | Identidad y expansión subordinadas al núcleo compartido L5-C04. |

La escala común exige E0 sin vínculo identificado, E1 descriptivo, E2 mecanismo delimitado, E3 observable/condiciones/alternativa y E4 contraste independiente (`P:PROTOCOLO_FASES_III_V.md:L23–L31`). Por ello, discrepar entre E2 y E3 para un mismo modelo con predicción explícita puede ser una diferencia de calibración editorial. No demuestra discrepancia empírica. Tampoco es obligatorio salir del modelo sintético para alcanzar E4: hace falta un contraste independiente en **ese** régimen.

La principal prioriza líneas A/B y presenta Línea B como la ruta más corta a E4 (`P:sintesis/PROGRAMA_INVESTIGACION.md:L9–L29`); Astra presenta opciones por intervención y reclama calcular el coeficiente antes de simular, controlar restos y medir distancia a la linealización (`P:sintesis_astra/PROGRAMA_INVESTIGACION.md:L5–L15`). La primera ofrece una agenda y separación de filas más explícita; la segunda evita inferir una confirmación de una sola curva o una sola masa estacionaria. Ambas conservan el puente RLCT–SGD y los problemas de borde (`P:sintesis/CONJETURAS.md:L25–L32`, `P:sintesis/PROBLEMAS_ABIERTOS.md:L29–L38`; `P:sintesis_astra/CONJETURAS.md:L10`, `PROBLEMAS_ABIERTOS.md:L6–L18`, `DISCREPANCIAS.md:L6–L8`). La objeción al hito de signo de la primera ya quedó derivada en A6 original y no se recalculó aquí.

**Independencia.** Las propias síntesis declaran la genealogía compartida, el solapamiento de autores y que reproducir los mismos juguetes no acredita E4 (`P:sintesis/RESUMEN_EJECUTIVO.md:L5–L17`; `P:sintesis_astra/RESUMEN_EJECUTIVO.md:L23–L27`; acuerdo común L3). Una familia de modelos distinta puede detectar un error de argumento, pero su acuerdo no constituye por sí solo una nueva observación del fenómeno. El conteo útil distingue: prueba matemática; implementación del mismo ejemplo; prueba adversa con familia reservada; observación externa de aprendizaje con protocolo compatible. Ninguna de las dos matrices documenta este último contraste para sus propuestas. **Recomendación:** conservar una clave de mecanismo y otra de régimen; enlazar cada fila a una evidencia identificada y registrar si comparte diseño, datos, implementación o autores.

## A6-R02 — RLCT de borde: exponente confirmado, transferencia limitada

**Severidad: alta si se omite el soporte. Estado: confirmado para C74 y condicionado para su uso explicativo.** En el disco tangente `W={(x−1)²+y²≤1}`, con `K=x²` y prior uniforme, la sección mide `2√(2x−x²)`. Por tanto la masa de subnivel no normalizada satisface

\[
V(u)=\int_0^{\sqrt u}2\sqrt{2x-x^2}\,dx
 =\frac{4\sqrt2}{3}u^{3/4}(1+O(\sqrt u)).
\]

La integral de `K^{-s}` converge exactamente para `s<3/4`. Con soporte que contiene un rectángulo alrededor de un cero de `x`, el exponente es `1/2`. La pérdida y su rango diferencial pueden ser iguales; cambia el soporte. Esa es la alternativa discriminante. Fuente y demostración: [P:L4/INFORME_INDEPENDIENTE.md:L509–L523](https://github.com/Mainredd/lean-gaia/blob/c6237d4d9c65824610f57ca6c54c71ae4ea654c8/investigacion_explicativa/L4_marcos_alternativos/INFORME_INDEPENDIENTE.md#L509).

El control nuevo integra el volumen después de `x=s²` y obtiene pendiente logarítmica `0,7499959423` entre `u=10^{-8}` y `u/16`, y cociente `V(u)/u^{3/4}=1,8855897986`, frente al límite `4√2/3=1,8856180832`. Es cuadratura determinista del mismo problema, no contraste independiente E4 ni estimación de posterior entrenada. El script fuente L5 calcula una integral Beta y una cuadratura para `s=0,5;0,7;0,74`, todos **por debajo** del umbral (`P:L5_referee/scratch/verificacion_l5.py:L320–L331` y salida L36–L38). Esos tres valores finitos no comprueban por sí solos divergencia en el umbral; ésta la acredita el argumento de integrabilidad.

C76 conserva la conclusión global `λ=d_F/2`, polo simple, si **cada** cero es una submersión hacia la imagen lisa y **algún** cero interior tiene prior positivo; la prueba compara integrales por arriba y por abajo sin recurrir a los lemas pendientes (`P:L4_marcos_alternativos/INFORME_INDEPENDIENTE.md:L464–L507`). Un cero de borde tangente no refuta ese enunciado, porque elimina la condición de soporte interior. C74/C76 no justifican que el rango del hessiano determine siempre RLCT ni que éste prediga SGD. Tampoco la aditividad universal de RLCT queda rehabilitada: ambas síntesis conservan su refutación y dejan abierta cualquier desigualdad general (`P:sintesis/RESULTADOS_NEGATIVOS.md:L38–L48`; `P:sintesis_astra/RESULTADOS_NEGATIVOS.md:L11`). No se reauditaron todos los ejemplos de agudeza ni se cerró el cotejo bibliográfico de C76.

Fuente primaria externa cotejada: Watanabe, [WBIC, JMLR 2013](https://www.jmlr.org/papers/volume14/watanabe13a/watanabe13a.pdf), §3, condiciones fundamentales y Teorema 1, pp. 872–873; Teorema 2, p. 876. El resultado presupone soporte, prior, analiticidad y una condición de momentos. La expansión es bayesiana con modelo fijo; no identifica automáticamente un estimador SGD. No se cotejó el libro de 2009 completo.

## A6-R03 — Se cierra la condición (4) del ejemplo gaussiano de C26

**Severidad: media, por pendiente técnico evitable. Estado: confirmado por derivación propia en el modelo declarado.** Las dos síntesis conservan como pendiente la condición (4) de Watanabe para C26 (`P:sintesis/PROGRAMA_INVESTIGACION.md:L62–L65`, `P:sintesis/MATRIZ_PROPUESTAS.csv:L16`; `P:sintesis_astra/MATRIZ_PROPUESTAS.csv:L13`). La fuente fija `X∼N(0,1)`, `Y=cX+ε`, `ε∼N(0,1)` independiente, predictor `sX`, `s=⟨a,b⟩`, ruido de varianza uno y ancho fijo (`P:L4_marcos_alternativos/INFORME_INDEPENDIENTE.md:L529–L550`).

Sea `δ=s−c` y `f=log(q/p_s)` para la densidad conjunta; la marginal de X se cancela. Directamente,

\[
f=-\delta X\varepsilon+\frac{\delta^2X^2}{2},\qquad
K=\mathbb E f=\frac{\delta^2}{2},\qquad
\mathbb E f^2=\delta^2+\frac34\delta^4.
\]

En `K≤r`, con cualquier `r>0`, se obtiene

\[
K\ge\frac{1}{2+3r}\,\mathbb E f^2.
\]

Es exactamente la desigualdad requerida en la condición (4); no depende de h. Además `f` es polinomial en `(a,b)` con coeficientes aleatorios que tienen todos los momentos gaussianos; por ello la aplicación al espacio `L^s(q)`, para `s≥6` finito, es analítica. En una bola compacta con prior uniforme, las condiciones de dominio y prior son explícitas; si `ρ²>2|c|` y `c≠0`, hay un cero interior y el diferencial `(b,a)` no se anula en toda la fibra. C76 da entonces `λ=1/2`, `m=1`. La constante `1/2` en K no cambia el polo. Esta derivación resuelve el pendiente identificado para **ese** modelo; no es un cierre general del Lema 1.1 ni del RLCT de tanh, ni una edición del registro fuente. Para `c=0`, los momentos siguen verificando (4), pero no se rederivaron aquí todas las afirmaciones sobre multiplicidad.

La fuente primaria de la condición exacta es [Watanabe 2013, §3](https://www.jmlr.org/papers/volume14/watanabe13a/watanabe13a.pdf), p. 872, ec. (12). La implicación hacia `E[B_g(n)]=λ/n+o(1/n)` en Bayes estricto `β=1` está en [Watanabe 2010](https://www.jmlr.org/papers/volume11/watanabe10a/watanabe10a.pdf), §4.3, Lema 3 ec. (31), Teorema 2 y ec. (34), pp. 3584–3585. `B_g` es **exceso de pérdida logarítmica de la distribución predictiva bayesiana**, no MSE sin normalizar ni pérdida de un único punto estimado. No confundir esa predicción con `1/(2n)` para cualquier métrica de test. La novedad reclamada aquí es sólo haber verificado la hipótesis pendiente del informe, no un nuevo teorema de estadística.

## A6-R04 — RLCT frente a difusión: control positivo sin falsa refutación existencial

**Severidad: alta para una atribución a SGD. Estado: condicionado; conjetura general no verificada.** C25 fija reflexión, elipticidad uniforme, estacionariedad única y el límite de `η→0` **antes** del de `t→0`. Afirma igualdad para identidad y existencia de algún ejemplo singular con desigualdad para `Σ=σ₀²I+∇²L` (`P:L4_marcos_alternativos/INFORME_INDEPENDIENTE.md:L283–L303`; ambas síntesis, conjeturas localizadas arriba). Ver igualdad en varios ejemplos no refuta la existencia. Observar exponentes distintos a temperatura finita tampoco la confirma.

Nuevo control adverso delimitado: `W=[−1,1]`, `L(x)=x⁴`, `Σ(x)=a+12x²`, `a>0`. El conjunto cero singular está en el interior y `λ=1/4`. Para la SDE de Itô reflejada, el flujo estacionario nulo satisface

\[
\rho_\eta(x)\propto\frac1{a+12x^2}\exp[-V(x)/\eta],\quad
V(x)=\frac{x^2}{6}-\frac a{72}\log(1+12x^2/a)
      =\frac{x^4}{a}+O(x^6).
\]

Se obtiene integrando `V'=L'/Σ`; la ecuación de flujo es `L'ρ+η(Σρ)'=0`. Reescalar `x=η^{1/4}v` da densidad límite proporcional a `exp(−v⁴/a)`. La masa `L<tη` tiene entonces exponente `1/4` al hacer después `t→0`. La contribución fuera de un entorno de cero es exponencialmente pequeña porque V tiene mínimo único allí. Así `λ'(Σ)=λ` en este ejemplo, aunque la ley límite y sus constantes dependen de a. Es un control positivo de la igualdad, **no** refutación de C25(ii).

Con `a=1`, la cuadratura propia da pendiente de masas entre t y t/16 de `0,2499921556` para `η=10^{-8}`, `t=10^{-4}`. La derivación establece el límite; los números sólo comprueban la implementación. El intervalo de integración transformado se trunca a `v≤12`, y Simpson usa 12.000 subintervalos: no se presenta una cota rigurosa del error de cuadratura ni se simuló la SDE.

Controles necesarios para pasar al fenómeno: especificar Itô/Stratonovich y reflexión; medir mezcla desde varias condiciones iniciales antes de estimar masa; mantener t fijo al reducir η y sólo después variar t; separar error temporal, error de muestreo y temperatura finita; comprobar que la matriz propuesta es positiva definida en todo W. La covarianza empírica de minilotes debe medirse, no suponerse igual al hessiano más ruido. En interpolación realizable con pérdidas individuales cero, sus gradientes pueden anularse y la elipticidad impuesta por C25 deja de describir SGD sin ruido añadido. Ésta es una distinción de modelos, no una refutación de la difusión definida.

## A6-R05 — Visibilidad topológica: existencia, certificado y medición son estimandos distintos

**Severidad: alta si se interpreta un test pequeño como ausencia de obstrucción. Estado: confirmado en su régimen y condicionado para entrenamiento.** No se repitió la cuenta de probabilidades de A6 original. La fuente fija bola D⁴, salida de cuatro coordenadas, pérdida `(1−||h||²)²`, ley uniforme y borde vectorial identidad. Comparar con borde constante cambia una condición de supervisión y permite riesgo cero (`P:L3_ejemplos_obstrucciones/INFORME_REVISION.md:L20,L75`; `P:L1_fundamentos_categoricos/INFORME_REVISION.md:L19,L31,L77,L110`).

Un test aleatorio produce una estimación de riesgo o frecuencia de pérdidas grandes. Una malla **certificada** produce un umbral puntual: si el borde tiene radio de cobertura δ, error máximo η y `η+(L+1)δ<1`, existe un cero; una ε-red de volumen con `Lε<1` contiene un punto de pérdida al menos `(1−L²ε²)²` (`P:L1_fundamentos_categoricos/INFORME_REVISION.md:L13`). Una colección aleatoria de puntos no acredita esos radios ni la constante Lipschitz. El mapa radial concentra el defecto; la identidad es otro realizador admisible con visibilidad diferente. Las dos síntesis ya conservan esta salvedad (`P:sintesis/RESUMEN_EJECUTIVO.md:L26`; `P:sintesis_astra/DISCREPANCIAS.md:L6`).

Para una red entrenada, baja pérdida observada admite al menos tres explicaciones: test sin potencia espacial, borde no certificado o salida/clase distinta. Un promedio de errores de borde tampoco controla su máximo. La norma espectral multiplicada por capas es una cota superior de L, útil si está certificada, pero puede ser tan holgada que el umbral pierda utilidad. No sustituirla por un máximo de jacobianos muestreados sin garantía global. Además el óptimo entre todas las extensiones Lipschitz no implica que una red a profundidad fija lo alcance; el bloque ReLU es un problema separado. El observable de capacidad tampoco predice qué mínimo seleccionará el entrenamiento: para esa selección, el propio informe L1 declara E0 (revisión L110).

La topología detecta pérdida de información de un **olvido especificado**. Identidad/constante se distinguen ya por H₃; el ejemplo de Hopf pide otra información. Esa diferencia no establece necesidad universal de categorías superiores ni su inutilidad universal. Haría falta un par indistinguible para una descripción reducida fijada y una consecuencia medible que la estructura adicional determine.

## A6-R06 — Qué acreditan C1–C6 de la exploración categórica

**Severidad: media. Estado: mixto, explícito por control.** Se inspeccionaron los seis programas completos como texto, sus salidas congeladas y las direcciones D1–D3. No se ejecutaron esas fuentes. La conclusión de X está rotulada como intuición basada en un relevamiento parcial; no es un teorema de ausencia (`X:RELEVAMIENTO.md:L5–L15`; `X:FUENTES.md:L3–L10,L51–L69`).

| Control y localizador en X | Estado auditado y límite |
|---|---|
| C1, `comprobaciones/c1_cociente_fst.py:L13–L30` | **Confirmado por cuenta exacta:** `U=8/5`, actualización devuelta `23/20` bajo q=2p; la implementación para todo a fuerza esa misma identificación de parámetros. Refuta el descenso de esa actualización euclídea al cociente por biyecciones diferenciables, no la regla de la cadena ni todos los enfoques categóricos. |
| C2, `c2_haz_bipartito.py:L19–L29,L58–L80` | **Confirmado algebraicamente:** los núcleos son las rectas constante y de signos. El signo de las restricciones usa las clases A/B; es una construcción de capacidad. Para inferencia en datos nuevos hay que mostrar cómo se obtienen esos mapas sin etiquetas de test. La difusión usa flotantes, 200 pasos y h=1/8; sólo el núcleo se calcula con fracciones. |
| C3, `c3_clustering_funtorial.py:L32–L68` | **Confirmado para el testigo publicado en la salida:** X tiene distancias 4,12,10; su inclusión en Y=(0,2,12,15) no expande; complete linkage eleva dos ultradistancias de 12 a 15. Ausencia de violaciones de single linkage en 20.000 ensayos no prueba universalidad. |
| C4, `c4_simetrizacion_estocastica.py:L18–L52` | **Confirmado para el núcleo finito fijado:** promediado uniforme produce equivariancia y delta identidad no la produce para ese k. **Refutada** la lectura universal «si γ no es equivariante, la salida falla» de `RELEVAMIENTO.md:L90`: con k uniforme en Z₈, cualquier γ normalizada devuelve el mismo núcleo uniforme equivariante. La condición es suficiente general; no necesaria para cada k. |
| C5, `c5_derivada_booleana.py:L45–L56` | **Confirmado:** x y x² tienen igual función booleana y derivadas formales distintas. El bucle verifica cadena evaluando sólo en 0 y 1, no igualdad coeficiente a coeficiente ni la totalidad de circuitos seguros. No prueba por sí solo la Prop. 21. |
| C6, `c6_invariancia_optimizadores.py:L17–L18,L39–L76` | **Confirmado en el caso lineal invertible:** dos observaciones de rango completo, paso determinista de lote completo, GN sin amortiguamiento. El rótulo SGD no aporta muestreo; no se ejecuta Adam. El docstring menciona damping, pero el código usa la inversa de JᵀJ sin añadir λI. La tabla no cubre rango deficiente, damping ni reparametrización no lineal. El contraejemplo de signSGD bajo rotación genérica ya está en A6 original y no se repitió. |

Fuentes primarias públicas cotejadas para ese alcance: [Fong–Spivak–Tuyéras v3](https://arxiv.org/html/1711.10455v3), §II ecuaciones de equivalencia, §III Def. III.1 y Teo. III.2 (la biyección diferenciable sí figura en el texto); [Bodnar et al. v4](https://arxiv.org/html/2202.04579v4), §3.2, Props. 9–10 (separación en el límite, casi toda condición inicial para el haz de signos); [Carlsson–Mémoli 2010](https://jmlr.org/papers/volume11/carlsson10a/carlsson10a.pdf), Teo. 18 p. 1451 y Observación 20 p. 1452 (la caracterización exige tres axiomas); [Wilson–Zanasi](https://arxiv.org/html/2101.10488v1), §3.1, Prop. 21 (buena definición en circuitos seguros módulo su relación). Se cotejaron esos pasajes, no todas las pruebas de esos artículos. [Cornish v5](https://arxiv.org/pdf/2406.11814v5) se pudo abrir como PDF tras fallar el HTML; no se cotejó aquí el detalle de todas las hipótesis del Teorema 5.1. La contraobservación de C4 se deriva directamente de su receta finita.

## A6-R07 — D2 necesita distinguir invariancia del campo y del paso finito

**Severidad: alta para una clasificación universal; estado: confirmado el límite, refutada la extensión amplia.** D2 pide clasificar optimizadores por conmutación con reparametrizaciones y reconoce pendientes bibliográficos y axiomáticos (`X:DIRECCIONES.md:L40–L70`). C6 sólo trata cambios lineales invertibles sin damping. La afirmación «GN conmuta» se conserva en ese régimen; extenderla a todo difeomorfismo y paso aditivo finito es falso.

Nuevo testigo exacto: `L(p)=(p−1)²/2`, `p=f(q)=q+q²` en un entorno de q=0, con p₀=q₀=0. El gradiente natural/GN en p vale −1 y su dirección transformada en q también vale −1 en cero. Un paso de tamaño h da `p₁=h`, mientras que volver desde `q₁=h` da `f(q₁)=h+h²`. El defecto es **exactamente h²**. Para h=1/10,1/20,1/40, el auxiliar obtiene 1/100,1/400,1/1600 y cociente defecto/h² igual a uno. No invalida la invariancia de la trayectoria infinitesimal.

También el damping euclídeo modifica la tabla lineal: con `p=2q`, el mismo objetivo y término `+I` en ambas coordenadas, el paso directo es `h/2` y el devuelto `4h/5`, defecto `3h/10`. Para conservar la métrica al reparametrizar, el término regularizador debe transformarse como tensor; añadir la misma matriz identidad en ambas cartas no lo hace. Son cuentas propias, sin entrenar modelo alguno. Antecedente primario: [Martens, v11 / JMLR 2020](https://arxiv.org/html/1412.1193v11), §12, en especial Teorema 1 y la discusión del paso finito; el artículo distingue invariancia exacta bajo cambio afín y aproximada bajo cambio no lineal. No se afirma novedad ni unicidad de optimizador. Una clasificación precisa deberá fijar si compara campos, mapas discretos, retracciones, métrica, damping y estados internos.

## A6-R08 — Reproducibilidad disponible y controles que faltan

**Severidad: media. Estado: confirmado para inspección estática; reproducción de las corridas fuente no verificada.** Los diez programas de cálculos P/X parsean con AST en Python 3.11.0rc2. Sus hashes y dependencias de importación se guardaron en la salida del auxiliar. AST válido no acredita corrección, resultados numéricos ni compatibilidad de bibliotecas.

- P/L2: RK4 estándar con T y h fijos, reporta residuo pero no versión de Python en su salida (`scratch/p2_ponderacion.py:L19–L27,L29–L48`). P/L3: Python y semilla explícitos, refinamiento simultáneo de h y T y un control de residuo (`scratch/confrontacion_f3.py:L54–L71`); cambiar ambos a la vez no separa error de discretización de error de horizonte.
- P/L4: NumPy, semilla fija en su bloque E3 y diferencias centrales de tamaño 10⁻⁶ para corchetes (`scratch/sesgo_ponderacion.py:L18,L41–L71,L124–L147`); su bloque E3 no imprime residuos. Debe controlar también sensibilidad al tamaño de diferencia y condicionamiento de las inversas. P/L5 imprime Python/NumPy, integra a horizonte fijo y usa diferencias centrales (`scratch/verificacion_l5.py:L43–L75,L427–L435`). No son certificados de extremo infinito ni cotas rigurosas de error.
- Salidas P/L3 y P/L5 declaran Python 3.14.8; P/L4 y P/L5 declaran NumPy 2.5.4 (primera línea de cada salida). Son metadatos congelados, no versiones instaladas por A6. Los scripts .py no fijan por sí solos un ambiente instalable. Para réplica: registrar intérprete, NumPy, BLAS, plataforma y tolerancias; conservar código y salida asociados al mismo SHA.
- X/C1–C6 usa sólo biblioteca estándar; C2 mezcla núcleo exacto con difusión flotante, C3 y C4 tienen semillas, y las salidas no imprimen versión del intérprete. Muchos controles sólo imprimen booleanos: una regresión que produzca False aún termina con código cero. C3 informa ausencia de testigo sin dar cuenta de cuántos ensayos quedaron descartados por no ser métricos; conviene registrar ese denominador y cualquier empate del clustering.

La maquinaria de P se inspeccionó de manera selectiva como texto. `maquinaria/verificar_investigacion.py:L8–L15,L303–L350` valida rutas, estructura, referencias y esquema de una matriz; exige el encabezado de la plantilla principal. No demuestra claims ni evalúa la potencia de un ensayo. El esquema Astra no coincide con esa plantilla; no afirmar que pasó ese mismo control sin un comando y salida específicos. `maquinaria/verificar_referencias.py:L8–L23` coteja existencia de identificadores/título/año y archivos, deja ISBN/URL sin verificar automáticamente; cero incidencias no acredita lectura o fidelidad de teoremas. `maquinaria/congelar.py` puede realizar merges/tags/push: se inspeccionaron sus firmas y operaciones, **no se ejecutó**. No se extendió este corte a una auditoría integral de la maquinaria.

## Predicciones y protocolos nuevos, listos para revisión

Estas propuestas son trabajo futuro, no evidencia observada. Los márgenes numéricos siguientes son decisiones de protocolo sugeridas: deben congelarse antes de obtener el conjunto confirmatorio; un piloto sirve para estimar varianza y tamaño muestral y se excluye de la confirmación.

**A6-N1 — Masa y soporte RLCT.** Fijar K=x² y comparar disco tangente con un soporte rectangular que contenga ceros interiores, priors constantes normalizados y u=10⁻²,10⁻³,…,10⁻⁸. Observable: pendientes de log V frente a log u y, por separado, pendiente de log Z(n) frente a log n para `Z(n)=∫e^{−nK}φ`. Predicción: 3/4 en disco, 1/2 con ceros interiores. Usar integración de otra implementación y estimar errores con refinamiento independiente, no ajustar el soporte después. Un exponente límite incompatible bajo esos controles refutaría el cálculo o la implementación. No estudiar SGD para esta primera validación; no atribuir E4 de una red a una integral de población.

**A6-N2 — Predicción bayesiana de C26 con métrica correcta.** Fijar c=1, h∈{1,4,16} antes de n→∞, prior uniforme en bola de radio 2 por cada h y ruido gaussiano de varianza uno. Todos los modelos realizan la misma pendiente verdadera y contienen un cero interior. Observable primario: `n E_D[KL(q||p_predictiva,D)]`, no pérdida de entrenamiento ni MSE de la media. Predicción: límite 1/2 para cada h fijo. Usar n geométricos, diseños de entrenamiento independientes, test independiente y posterior con diagnóstico de mezcla; puede reducirse el cálculo a la pendiente con el prior inducido correcto. No sustituir éste por un prior arbitrario sobre la pendiente. Separar error de integración posterior de varianza entre datasets. Alternativa: una corrección dependiente de h que persista al aumentar n. Las diferencias finitas no refutan por sí solas el límite. Para una prueba de equivalencia práctica, predefinir un margen, por ejemplo ±0,05 sobre el coeficiente, y exigir intervalos simultáneos contenidos en él en una ventana confirmatoria fijada; esto evalúa esa ventana, no demuestra el asintótico.

**A6-N3 — Control positivo de difusión, anterior a C25(ii).** Fijar L=x⁴, W=[−1,1], a∈{1,2}, Σ identidad y `a+12x²`. Para cada t de una malla reservada, extrapolar primero η→0 y después t→0. Predicción de exponente: 1/4 en los brazos; cambian las constantes y la distribución reescalada. Usar la densidad estacionaria exacta de R04 como control del integrador reflejado; reducir el paso temporal a temperatura fija y verificar mezcla desde x₀=−1,0,1. Un desacuerdo persistente con esa densidad es primero un fallo de aproximación o muestreo. La búsqueda de un ejemplo **con** desigualdad requiere otra L y debe registrar singularidad, elipticidad y orden de límites; no llamar refutación existencial al resultado nulo de este control.

**A6-N4 — Visibilidad con localización reservada.** Construir un mapa Lipschitz con borde identidad certificado y localizar el defecto en una región no revelada al procedimiento de prueba. Comparar test iid uniforme con cobertura ε certificada y mismo número de evaluaciones, reportando tanto media de pérdida como máximo y el costo de certificar borde/L. Predicción geométrica: cualquier malla que satisfaga las hipótesis de R05 detecta el umbral; el test iid sólo tiene la probabilidad inducida por el volumen de esa región. No usar el centro conocido del mapa radial como único punto de test. En un brazo de borde constante, el realizador constante tiene pérdida cero. Un mapa certificado que viole el umbral de malla refutaría la garantía; un test iid sin detección no la refuta. En redes entrenadas, registrar exceso sobre el ínfimo y factibilidad de la clase antes de atribuir el resultado a topología.

**A6-N5 — D1: contribución de estructura, separada de presupuesto e información.** D1 de X (`DIRECCIONES.md:L15–L36`) es E1 como agenda y puede convertirse en E3 al fijar tarea y estimando. Comparar estructura aprendida, identidad y restricciones aleatorias apareadas por dimensión, norma, conectividad, parámetros activos y costo. Mantener el mismo acceso a datos, máscara causal, tokens y presupuesto de ajuste; un control con menos parámetros necesita un brazo adicional que iguale capacidad, porque son estimandos distintos. Reservar grafos/tareas para confirmación, usar semillas apareadas y reportar diferencia de error de test con intervalo sobre unidades independientes. Predicción concreta sugerida: ventaja de al menos 1 punto porcentual de exactitud sobre **ambos** controles, o equivalencia dentro de ±1 punto en la familia fijada; dimensionar replicación por potencia en piloto. Cinco semillas son un mínimo sugerido por X, no garantía de potencia. El resultado nulo acota ese régimen; no prueba inutilidad general de categorías.

La evidencia externa próxima sí existe, pero no debe sumarse a P como validación del mismo claim. [Hernández Caralt et al. 2026](https://arxiv.org/html/2603.05395v1), §§3–5, Tabla 1 y Apéndices B–C, informa comparación de haz identidad y variantes en cinco benchmarks. Es una ablación pertinente; los autores originales de NSD y la crítica comparten un coautor y las implementaciones/configuraciones requieren cotejo. No constituye réplica totalmente independiente ni refutación de la Prop. 10, que habla de difusión límite. [Khatri et al. 2024](https://arxiv.org/html/2407.02423v2), §5 y Apéndice C, observa variación entre mecanismos menor que durante ajuste de hiperparámetros en su tarea. No es una prueba formal de equivalencia ni una ablación universal de toda estructura categórica.

**A6-N6 — D3: información incremental de diagramas válidos.** La comparación sugerida con diagramas mal tipados (`X:DIRECCIONES.md:L74–L97`) mezcla estructura con validez semántica. Usar tres brazos: descomposición válida original, descomposición válida alternativa apareada por longitud/tipo/dificultad, y permutación inválida como control de estrés. Congelar la generación sin mirar aciertos; controlar información de contexto, llamadas, tokens y temperatura. Observable primario: ganancia de AUROC fuera de muestra de la señal de consistencia sobre un modelo que ya usa autoconsistencia, longitud y dificultad; margen sugerido ΔAUROC≥0,02. Reportar correlación entre modelos por separado. Reservar familias de preguntas y familias de modelos; agrupar intervalos por pregunta y por modelo para no convertir respuestas del mismo modelo en réplicas independientes.

Fuente primaria: [Bottman–Liu–Richardson v1](https://arxiv.org/html/2606.13649v1), §3.1, App. A.6, A.9 y A.11. Incluye controles de descomposición, calibración dejando un modelo fuera y errores de predicción; por ello la crítica no debe presentarse como ausencia de todo control. Esa validación interna no demuestra necesidad del lenguaje operádico ni transferencia a otras familias. D3 agrega el contraste entre descomposiciones válidas apareadas; el resumen X sólo había leído parte del anexo. No se buscó una inexistencia universal de ese control en toda la literatura. Predicción: la señal del diagrama válido aporta al menos el margen fijado respecto de su alternativa válida; si la cota superior queda por debajo, falla esa hipótesis en la familia reservada. Una caída sólo con permutación inválida puede explicarse por coherencia semántica general.

**A6-N7 — D2: distinguir clase de morfismos y discretización.** Añadir al test de C6 reparametrizaciones no lineales locales y damping transformado frente a identidad fija. Predicciones exactas del testigo R07: defecto h² sin damping para `p=q+q²`, y 3h/10 con damping I bajo `p=2q`. Medir igualdad de direcciones transformadas por separado del mapa de un paso. Reducir h y reportar defecto/h² o defecto/h según el brazo. Una igualdad exacta del mapa exigiría una actualización transportada o retracción compatible, que define otro algoritmo. Esto discrimina axiomas concretos; no adjudica unicidad ni necesidad del formalismo categórico.

## Comandos, resultados y preservación

Comandos realmente ejecutados desde `C:\Users\carinita\lean-gaia-auditoria`:

```powershell
git branch --show-current
Get-Content -LiteralPath AGENTS.md, auditoria/AGENTS.md, auditoria/prog-01/COORDINADOR.md, auditoria/prog-01/A6.md, auditoria/prog-01/A6_controles.py, auditoria/prog-01/A6_controles.salida.txt
git ls-tree -r --name-only c6237d4d9c65824610f57ca6c54c71ae4ea654c8 investigacion_explicativa
git ls-tree -r --name-only 82d21e897ca16466c0068a2c84b87e0ed24f5c55 exploracion_categorica
$env:PYTHONIOENCODING='utf-8'
python -B auditoria/prog-01/A6_reanudacion_controles.py | Tee-Object -FilePath auditoria/prog-01/A6_reanudacion_controles.salida.txt
```

También se ejecutaron bucles PowerShell de `git show SHA:ruta`, numeración con `ForEach-Object`, selección de rangos y `Select-String` sobre los archivos aquí citados; `ConvertFrom-Csv` sobre ambas matrices; lectura selectiva de las cuatro salidas P y de `maquinaria/verificar_investigacion.py`, `verificar_referencias.py`, `congelar.py`, `precheck.py`. El primer intento de extracción conjunta fue truncado por el límite de salida; se releyeron por separado los scripts L4/L5 y C1–C3 de X y los documentos pertinentes. No se cuenta la parte truncada como lectura completa. El auxiliar documenta exactamente sus `git show` en código: diez scripts y dos matrices. `git config --get remote.origin.url` se leyó sólo para construir enlaces al SHA, eliminando posibles credenciales al mostrar host/ruta.

Se escribieron checkpoint, continuación y auxiliar con herramientas de edición; sólo se ejecutó el auxiliar nuevo. Se consultaron por web las URLs públicas enlazadas y sus pasajes mediante open/find. El HTML de Cornish devolvió timeout y se abrió el PDF. No se ejecutaron scripts de maquinaria, scripts fuente, el auxiliar A6 previo, Lean ni entrenamiento. No hubo commit, push, PR, issue ni modificación de ramas originales.

Resultado local: Python **3.11.0rc2**, biblioteca estándar, salida cero. Diez AST válidos; 20 y 17 filas de matrices con identificadores únicos y sin E4; cuadraturas y controles racionales nuevos completados. La salida contiene hashes SHA-256 de los tres originales:

Al cierre se repitió `git branch --show-current`, se ejecutó `git diff --check` para los dos archivos nuevos de código/prosa y `git diff --name-only` restringido a los tres originales (salida vacía). `git status --short` y `Get-Item` se limitaron a los tres entregables nuevos. Como los entregables aún son untracked, `git diff --check` no certifica su contenido; se añade una lectura local de sintaxis del auxiliar y de espacios finales en prosa/código. La salida de `Tee-Object` se convirtió explícitamente a UTF-8 con `Get-Content -Raw` y `Set-Content -Encoding UTF8 -NoNewline`, sin volver a ejecutar los cálculos.

| Original conservado | SHA-256 |
|---|---|
| A6.md | `616c6feb5fe41cf09d89e1655252b3e72789a05dfd79aaf2463ff7b4d2a63ae6` |
| A6_controles.py | `71568ee76f92904646507aab8eb4be8bc3ed69b183e5c1ea76e9e785c3ade626` |
| A6_controles.salida.txt | `9f6106e23229bb38a304517d7c855c8ade1dbfb85317ac767d3d7a1132ee60f5` |

## Entrega finita y siguientes decisiones

Se entregan `A6_REANUDACION_2026-12-01.md`, `A6_reanudacion_controles.py` y `A6_reanudacion_controles.salida.txt`. El pendiente documental de comparación de matrices, RLCT, visibilidad topológica, exploración categórica y reproducibilidad queda cubierto en este corte. Sigue **no verificado** el contraste E4, la reproducción exacta de fuentes, el cierre bibliográfico de C76, C25(ii), RLCT no lineal y cualquier afirmación universal de necesidad/inutilidad categórica.

Próximos pasos concretos para revisión del coordinador: comprobar la derivación gaussiana R03 y decidir si se actualiza el estado del pendiente C26; incorporar los regímenes de la tabla R01 a la matriz consolidada sin duplicar mecanismos; corregir la necesidad universal atribuida a γ en X; fijar axiomas de D2 antes de clasificar optimizadores; escoger uno de N1–N7 y congelar datos, márgenes, unidades de replicación y artefactos antes del ensayo. Esta entrega no inicia formalizaciones ni publica cambios.
