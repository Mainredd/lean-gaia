# L2 — Informe independiente (Fase II)

- Rol: L2 — Fundamentos matemáticos del aprendizaje
- Agente / modelo / esfuerzo: claude-code / claude-opus-5-5 / esfuerzo por defecto (no fijado por la coordinadora)
- Commit base: `43d89e211bf16d66c8bcf62c95a628a05dbea226` (tag `inv/prog-01-fase1-base`)
- Registro: claims en `CLAIMS.toml` (L2-C01, …), referencias en `REFERENCIAS.toml` (vista: `FUENTES.md`), avance en `CHECKPOINT.toml`.

Convenciones. Cada afirmación sustantiva lleva su etiqueta y su id, con la forma «[ETIQUETA · L2-Cnn]». Las
referencias se citan por clave (`zhang2017rethinking`); su estado (verificada / pendiente) está en
`FUENTES.md`. Cuando un claim `[ESTABLECIDO]` se apoya sólo en una referencia pendiente, se dice
explícitamente. Las demostraciones marcadas `[DEMOSTRADO-AQUÍ]` están completas en el texto; varias
reproducen resultados conocidos (se indica cuál) y no se atribuye originalidad a ninguna.

## Resumen

**Qué se investigó.** Qué significa comprender matemáticamente por qué aprende un sistema, sin suponer
un marco. Se propone un criterio explícito (escalera E0–E4: descripción, validez, no vacuidad,
seguimiento de intervenciones, mecanismo; §0) y con él se recorre la teoría existente de generalización,
expresividad, selección de soluciones, regímenes de entrenamiento, dinámica, límites computacionales,
emergencia de representaciones, leyes de escala y transferencia (§1), leyendo en la fuente primaria las
ubicaciones citadas (53 referencias verificadas, 7 pendientes).

**Qué se encontró.** (1) Las explicaciones satisfactorias existen, pero en clases acotadas: modelos
lineales y de núcleo, redes diagonales u homogéneas, redes de dos capas con datos isotrópicos
sintéticos (§1.8). (2) Tres principios unifican fenómenos distintos: el régimen de suavizador lineal
(U1), la cadena simetría–conservación–sesgo implícito (U2) y la aprendibilidad relativa a una clase de
algoritmos (U3) (§2.1). (3) Las limitaciones son de fondo: ninguna cota que dependa sólo de la
arquitectura y del tamaño de muestra puede explicar la generalización en régimen interpolante (Lema
0.1, demostrado), y toda explicación satisfactoria traslada la carga a hipótesis sobre los datos que
ninguna teoría justifica (§2.3). (4) Cuatro propuestas con resultados parciales demostrados: P1, una
sonda de caja negra del régimen lineal en las etiquetas (la curva riesgo–varianza del ruido es afín para
reglas afines, con pendiente calculable sin etiquetas; recíproca parcial y contraejemplo de la ingenua);
P2, un criterio para saber si el sesgo implícito admite *algún* potencial (sensibilidad a la ponderación
de las muestras) y un ejemplo no conmutativo donde no lo admite, con una fórmula conjetural «corchete
de Lie × orden de ajuste»; P3, la incompatibilidad entre certificados estrictamente composicionales y
solidez, y el papel de las simetrías de interfaz de las redes ReLU (2-celdas de Para), que eliminan
cancelaciones de escala pero no de signo; P4, que en el modelo de cuantos el exponente de escala mide el
acoplamiento entre frecuencia y dificultad de las subtareas, con predicciones sobre qué intervenciones lo
cambian.

**Qué queda abierto.** La recíproca de P1 para $n\ge2$ (rigidez de funciones biarmónicas), el control
del resto en el ejemplo de P2 y la conjetura P2.A, la versión de P3 con constantes restringidas a los
datos, la hipótesis P4.H, y en general el aprendizaje de rasgos en redes profundas con datos reales y la
transferencia, que siguen sin explicación de nivel E2. Sobre las preguntas 6–8 del programa: en lo que
este informe examinó, el lenguaje categórico organiza la composición y el origen de las simetrías, pero
no aportó una consecuencia nueva que no dé la geometría clásica de órbitas (§«Respuestas»).

## 0. Qué cuenta como explicación

### 0.1 Modelizar, predecir, explicar

Un *escenario de aprendizaje* es una tupla $s = (\mathcal{F}, \pi_0, A, D, n)$: una familia
parametrizada de funciones $\mathcal{F} = \{f_\theta\}$ (arquitectura), una distribución de
inicialización $\pi_0$, un algoritmo $A$ (pérdida, optimizador, cronograma, regularización), una
distribución de datos $D$ y un tamaño de muestra $n$. Un *fenómeno* es un funcional $\Phi(s)$ (riesgo
de prueba, brecha de generalización, tiempo hasta aprender, exponente de una ley de escala, rango de
una representación…). Una *intervención* es un cambio controlado de una componente de $s$ (aleatorizar
las etiquetas, cambiar el ancho, la escala de inicialización, el paso, $n$, el orden de los datos).

Propongo la siguiente escalera para juzgar una teoría $T$ que pretende explicar $\Phi$
[HIPÓTESIS-DE-TRABAJO · L2-C01]:

| Nivel | Exige | Ejemplo típico |
|---|---|---|
| E0 descripción | un modelo que reproduce $\Phi$ a posteriori (ajuste de curva) | ajuste de una ley de potencia |
| E1 validez | un funcional $I(s)$ y un teorema $\Phi(s) \le I(s)$ (o $\Phi = I$) para todo $s$ de una clase declarada | cota VC |
| E2 no vacuidad | E1 y además $I$ informativo en el régimen donde ocurre el fenómeno | PAC-Bayes optimizado |
| E3 seguimiento de intervenciones | E2 y además $I$ responde a las intervenciones relevantes en el mismo sentido que $\Phi$ | (raro) |
| E4 mecanismo | E3 con $I$ deducido de la dinámica bajo hipótesis verificables en ese régimen, y con al menos una predicción contrafáctica no usada para construir $I$ | interpolador de norma mínima en regresión lineal |

El nivel E3 tiene antecedentes empíricos: Jiang et al. evalúan más de cuarenta medidas de complejidad
sobre más de diez mil redes convolucionales, variando hiperparámetros de forma controlada para buscar
relaciones potencialmente causales (`jiang2020fantastic`), y Dziugaite et al. proponen evaluar esas
medidas en el marco de la robustez distribucional, preguntando explícitamente qué significa explicar la
generalización (`dziugaite2020robust`). La escalera agrega a esa idea el requisito de mecanismo (E4).

La escalera separa tres cosas que el programa pide no confundir: *modelizar* (E0), *acotar* (E1–E2) y
*explicar* (E3–E4). Llamo **satisfactoria** a una explicación de nivel E4 en su clase de escenarios,
**parcial** a una de nivel E2–E3, o a una E4 cuya clase de escenarios no contiene los casos de interés,
y **abierto** a un fenómeno sin explicación de nivel E2 en los casos de interés.

### 0.2 Predecir el riesgo no es explicarlo

El riesgo de prueba de un predictor ya entrenado se estima con una muestra reservada: con $m$ ejemplos
nuevos y pérdida en $[0,1]$, la desigualdad de Hoeffding da un intervalo de ancho $O(\sqrt{\log(1/\delta)/m})$
sin ninguna hipótesis sobre la arquitectura. Por lo tanto, «predecir el error de prueba» no es el
problema abierto: lo abierto es *factorizar* $\Phi$ a través de un estadístico estructural $I$ del
escenario, definido sin usar la pérdida sobre datos nuevos, que siga las intervenciones (E3) y venga de
un mecanismo (E4) [ARGUMENTO-PARCIAL · L2-C02]. Falta para cerrar el argumento una definición formal de
«estadístico estructural» que excluya trivialidades (por ejemplo, el riesgo estimado codificado dentro
de $I$); en este informe se usa como criterio operativo: $I$ puede depender de $(\mathcal F,\pi_0,A)$, de
la muestra de entrenamiento y de datos *sin etiquetar*, pero no de etiquetas no vistas.

### 0.3 Un límite elemental: los certificados que sólo miran la clase

**Lema 0.1.** Sea $\mathcal X$ un conjunto con $|\mathcal X| = 2n$ y $H \subseteq \{0,1\}^{\mathcal X}$
una clase que lo pulveriza (realiza todos los etiquetados). Sea $A$ cualquier algoritmo que, dada una
muestra de $n$ pares, devuelve una función $\mathcal X \to \{0,1\}$. Existe un etiquetado
$f: \mathcal X \to \{0,1\}$ tal que, si $D_f$ es la distribución uniforme en $\mathcal X$ etiquetada
por $f$, entonces $\mathbb E_{S \sim D_f^n}[L_{D_f}(A(S))] \ge 1/4$. En particular, si $A$ interpola
(error de entrenamiento nulo), la brecha esperada es $\ge 1/4$; y cualquier cota de la brecha que
dependa sólo de $(H, n)$ y valga para todas las distribuciones es $\ge 1/4$
[DEMOSTRADO-AQUÍ · L2-C03].

*Demostración.* Elegimos $f$ uniformemente entre los $2^{2n}$ etiquetados. Fijada la sucesión de
puntos $x_1,\dots,x_n$ de la muestra, el conjunto $U$ de puntos no vistos tiene $|U| \ge n$, y para
$x \in U$ el valor $f(x)$ es independiente de $(S, A(S))$ (incluida la aleatoriedad interna de $A$), de
modo que $\Pr[A(S)(x) \ne f(x)] = 1/2$. Entonces
$\mathbb E_f \mathbb E_S L_{D_f}(A(S)) \ge \mathbb E \big[\tfrac{1}{2n}\sum_{x\in U} \tfrac12\big] \ge \tfrac14$,
y algún $f$ alcanza al menos el promedio. Si $A$ interpola, el riesgo empírico es $0$ y la brecha es el
riesgo. Una cota $B(H,n)$ válida para toda distribución debe valer para $D_f$, luego $B(H,n) \ge 1/4$. ∎

Es una reformulación del teorema *No-Free-Lunch* (`shalev2014understanding`, Teorema 5.1, referencia
pendiente; la demostración de arriba es completa y no depende de ella). Su relevancia aquí: las redes
usadas en la práctica realizan cualquier etiquetado de sus muestras de entrenamiento —empíricamente y
por construcción explícita— (ver L2-C04), así que **ninguna explicación de la generalización en ese
régimen puede depender sólo de la arquitectura y de $n$**: tiene que usar $D$, la muestra o el
algoritmo. Esto es lo que vuelve inevitable la «regresión explicativa» de §2.3.

## 1. Mapa del terreno

### 1.1 Generalización

**Hechos que delimitan el problema.**

- Las redes profundas estándar ajustan etiquetas aleatorias de CIFAR-10 hasta error de entrenamiento
  nulo con las mismas arquitecturas e hiperparámetros con que generalizan; la regularización explícita
  no es necesaria ni suficiente para generalizar; y una red ReLU de dos capas con $2n+d$ pesos realiza
  cualquier etiquetado de $n$ puntos en $\mathbb R^d$ (`zhang2017rethinking`, §1–2, Teorema 1)
  [ESTABLECIDO · L2-C04].
- En un clasificador lineal sobreparametrizado con dimensiones de ruido, el error de generalización es
  $\le \varepsilon$ pero **cualquier** cota de convergencia uniforme bilateral, incluso restringida a las
  hipótesis que el algoritmo efectivamente produce con probabilidad alta, es $\ge 1-\varepsilon$
  (`nagarajan2019uniform`, Teorema 3.1); los autores reproducen el mismo mecanismo empíricamente en una
  red ReLU de dos capas entrenada por SGD sobre esferas concéntricas (§3, mismo artículo)
  [ESTABLECIDO · L2-C05].
- Optimizando directamente una cota PAC-Bayes sobre una red estocástica se obtienen cotas numéricas no
  vacías en MNIST (`dziugaite2017nonvacuous`); las cotas por compresión de la red entrenada dan otra vía
  no vacía o casi (`arora2018compression`). Ambas certifican un predictor *modificado* (estocástico o
  comprimido), no el entrenado [ESTABLECIDO · L2-C06].
- La estabilidad uniforme implica generalización en esperanza; SGD sobre pérdidas convexas, suaves y
  Lipschitz es uniformemente estable con constante proporcional a la suma de los pasos dividida por
  $n$, y en el caso no convexo la constante crece con el número de pasos (`hardt2016train`, Teoremas
  2.2, 3.8 y 3.12; antecedente: `bousquet2002stability`, pendiente) [ESTABLECIDO · L2-C07].
- En regresión lineal con ruido, el interpolador de norma mínima tiene riesgo cercano al óptimo si y
  sólo si la covarianza tiene dos rangos efectivos adecuados (muchas direcciones de varianza pequeña que
  absorben el ruido sin dañar la predicción) (`bartlett2020benign`, Teorema 4). La curva riesgo-versus-
  capacidad tiene un segundo descenso después del umbral de interpolación (`belkin2019reconciling`,
  `nakkiran2020deep`), con asintótica exacta para el interpolador de norma mínima
  (`hastie2022surprises`, Teoremas 1–3) [ESTABLECIDO · L2-C08].
- Para distribuciones de cola larga, memorizar ejemplos raros —incluso mal etiquetados— es necesario
  para un error casi óptimo (`feldman2020memorization`), lo que muestra que interpolar no es en sí un
  defecto [ESTABLECIDO · L2-C09].

**Evaluación con el criterio de §0.** Las cotas de capacidad uniforme (VC, Rademacher sobre la clase)
están confinadas a E1 en el régimen interpolante por el Lema 0.1 y por L2-C05. Las cotas PAC-Bayes y de
compresión llegan a E2 pero no a E3/E4: certifican otro predictor y la cota se obtiene optimizándola,
no deduciéndola de la dinámica. La estabilidad es E4 en el caso convexo y E1–E2 en el no convexo. El
sobreajuste benigno en regresión lineal (y por extensión en núcleos) es E4 dentro de su clase: predice
cuándo interpolar daña y cuándo no, y lo deduce de la geometría espectral de la covarianza.

### 1.2 Capacidad de representación

La expresividad está esencialmente resuelta en el sentido que importa para este mapa: hay
aproximadores universales con tasas (Barron: tasa $O(1/\sqrt{m})$ con $m$ neuronas para funciones de
primer momento de Fourier finito, `barron1993universal`, pendiente), separaciones por profundidad
(funciones realizables con profundidad $\Theta(k^3)$ que requieren ancho exponencial con profundidad
$O(k)$, `telgarsky2016depth`, Teorema 1.1) y expresividad de muestra finita con $O(n)$ parámetros
(L2-C04) [ESTABLECIDO · L2-C10]. Lo que la expresividad no explica es *cuál* de las funciones
expresables se encuentra: la clase expresada es la misma con etiquetas verdaderas o aleatorias. La
pregunta explicativa no es de aproximación sino de selección.

### 1.3 Selección de soluciones y sesgo implícito

- Resultados exactos: la regresión logística por descenso de gradiente sobre datos separables converge
  en dirección al separador de margen máximo $\ell_2$, con $w(t) = \hat w \log t + \rho(t)$
  (`soudry2018implicit`, Teorema 3); en redes homogéneas, los puntos límite de $\theta/\lVert\theta\rVert$ son
  direcciones KKT del problema de margen máximo (`lyu2020margin`, Teorema 4.1); en redes diagonales
  $w = u^{\odot 2} - v^{\odot 2}$ con inicialización de escala $\alpha$, el flujo gradiente interpola
  minimizando una «hiperentropía» $Q_\alpha$ que pasa de $\ell_2$ ($\alpha\to\infty$, régimen de núcleo) a
  $\ell_1$ ($\alpha\to 0$, régimen rico) (`woodworth2020kernel`, Teorema 1); y, en general, el flujo
  gradiente sobre una reparametrización $w = G(x)$ es un flujo espejo en $w$ cuando los campos
  $\nabla G_i$ conmutan, con una condición necesaria parcial recíproca (`li2022mirror`, Def. 4.1,
  Teoremas 4.9–4.10) [ESTABLECIDO · L2-C11].
- La hipótesis «el sesgo implícito es minimizar una norma» es falsa en general: Gunasekar et al.
  conjeturaron norma nuclear mínima para factorizaciones (`gunasekar2017implicit`, §3); Arora et al.
  dieron evidencia en contra para factorizaciones profundas (`arora2019deepmf`); Razin y Cohen
  construyen problemas de completamiento de matrices donde la regularización implícita lleva *todas* las
  normas y casi-normas a infinito (`razin2020norms`, Teorema 1) [REFUTADO · L2-C12]. La refutación es el
  contraejemplo de Razin–Cohen: con probabilidad al menos 1/2 sobre la inicialización (arbitrariamente
  chica), al ajustar las observaciones todas las normas y casi-normas crecen hacia infinito mientras el
  rango baja hacia su mínimo; como hay completamientos exactos de norma finita, ninguna norma describe la
  selección.
- La «planitud» del mínimo no es invariante por reparametrización: en redes rectificadas hay
  reparametrizaciones que vuelven un mínimo arbitrariamente agudo sin cambiar la función
  (`dinh2017sharp`, Teoremas 2–5); la correlación empírica entre lotes grandes, mínimos agudos y peor
  generalización (`keskar2017large`) no puede por lo tanto ser una explicación en términos de la
  geometría del parámetro sin fijar una parametrización canónica [ESTABLECIDO · L2-C13].

Evaluación: E4 para modelos lineales, diagonales y homogéneos con pérdida de cola exponencial; abierto
para redes profundas no homogéneas con pérdida cuadrática y para factorizaciones donde fallan las
normas. La pregunta precisa que abre L2-C12 se retoma en P2.

### 1.4 Regímenes de entrenamiento: núcleo, campo medio, rasgos

- En el límite de ancho infinito con parametrización NTK, el núcleo tangente es determinista y
  constante durante el entrenamiento, de modo que la red entrenada es una regresión por núcleo
  (`jacot2018ntk`, Teoremas 1–2); a ancho finito, con paso suficientemente chico, las trayectorias quedan
  a distancia $O(n^{-1/2})$ de la red linealizada (`lee2019wide`, Teorema 2.1). Este régimen
  («perezoso») se debe a una elección de escala y no es exclusivo de las redes, y las redes
  convolucionales entrenadas en él rinden peor que las estándar (`chizat2019lazy`)
  [ESTABLECIDO · L2-C14].
- En la escala de campo medio, la dinámica de una red de dos capas converge a un flujo gradiente de
  Wasserstein sobre la distribución de neuronas (`mei2018meanfield`, Teorema 3; `chizat2018global`,
  Teoremas 2.6 y 3.3); Yang y Hu identifican una parametrización (μP) que conserva aprendizaje de rasgos
  en ancho infinito para profundidad arbitraria y muestran que las parametrizaciones de ese espacio o
  aprenden rasgos o tienen límite de núcleo (`yang2021feature`) [ESTABLECIDO · L2-C15].
- Hay separaciones rigurosas entre ambos regímenes: en alta dimensión los modelos linealizados (rasgos
  aleatorios y núcleo tangente) necesitan muchas más muestras o neuronas que una red entrenada para
  ciertos objetivos (`ghorbani2021linearized`, Teorema 1), y redes de dos capas entrenadas por descenso de
  gradiente aprenden representaciones de bajo rango y superan a todo método de núcleo en esos objetivos
  (`damian2022representations`, Teorema 1) [ESTABLECIDO · L2-C16].

Evaluación: el régimen de núcleo es E4 pero no es el régimen de la práctica (L2-C14); el campo medio
es E4 en dos capas y parcial en profundidad. No existe todavía un *observable* barato y teórico que
diga en qué régimen está una red concreta: P1 propone uno.

### 1.5 Dinámica y estabilidad del entrenamiento

- El descenso de gradiente con paso $\eta$ sobre redes opera típicamente en el «borde de estabilidad»:
  la agudeza (mayor autovalor del hessiano) sube hasta $\approx 2/\eta$ y se queda ahí mientras la pérdida
  baja de forma no monótona (`cohen2021eos`, §3); un mecanismo de autoestabilización por acoplamiento
  cúbico lo explica en un modelo (`damian2023selfstab`) [ESTABLECIDO · L2-C17].
- En redes lineales profundas la dinámica es exactamente resoluble y reproduce mesetas largas seguidas
  de transiciones rápidas, una por modo singular de los datos (`saxe2014exact`) [ESTABLECIDO · L2-C18].

### 1.6 Límites computacionales del aprendizaje por gradiente

Para familias de objetivos ortogonales (p. ej. paridades) la varianza del gradiente respecto del
objetivo es exponencialmente pequeña, y el descenso de gradiente no las aprende en tiempo razonable
(`shalev2017failures`, Teorema 1); el aprendizaje por consultas estadísticas no aprende paridades
(`kearns1998sq`, pendiente); SGD con red y ruido polinomiales es universal en tiempo polinomial, pero el
GD completo y los algoritmos SQ no, lo que separa los dos modelos (`abbe2020universality`); en modelos de
índice único, el número de muestras de SGD en línea para salir de la fase de búsqueda es lineal en $d$ si el
exponente de información es $k^*=1$, casi lineal si $k^*=2$ y del orden de $d^{k^*-1}$ (salvo factores
logarítmicos) si $k^*\ge 3$ (`benarous2021online`, Teorema 1.3); para funciones
dispersas sobre el hipercubo, la propiedad de «escalera fusionada» es necesaria y casi suficiente para
SGD en dos capas (`abbe2022staircase`), y la «complejidad de salto» conjetura un tiempo de
cómputo $\tilde\Theta(d^{\max(\mathrm{Leap},2)})$, probado para una clase con datos gaussianos, con
complejidad de muestras de SGD en línea $\tilde\Theta(d^{\max(\mathrm{Leap}-1,1)})$ (`abbe2023leap`; ver
L2-C62)
[ESTABLECIDO · L2-C19].

Consecuencia para el programa: «qué arquitecturas aprenden» no está bien planteado sin fijar el
algoritmo, la inicialización, la precisión y el ruido: con la misma arquitectura, SGD con ruido
polinomial es universal y GD completo no.

### 1.7 Emergencia de representaciones, leyes de escala y transferencia

- Fenómenos documentados con explicación sólo en modelos: colapso neuronal en la fase terminal del
  entrenamiento (`papyan2020collapse`); *grokking* (`power2022grokking`), explicado en un modelo como
  transición de dinámica perezosa a rica (`kumar2023grokking`); aprendizaje en contexto de clases simples
  de funciones por transformers (`garg2022incontext`) [ESTABLECIDO · L2-C20].
- Leyes de escala: la pérdida baja como ley de potencia en tamaño de modelo, datos y cómputo
  (`kaplan2020scaling`); hay explicaciones parciales que separan regímenes limitados por varianza y por
  resolución con exponentes ligados al espectro de un núcleo (`bahri2021explaining`), un modelo resoluble
  donde el exponente se hereda de la ley de potencia espectral de los datos (`maloney2022solvable`) y un
  modelo de «cuantos» con frecuencias zipfianas que deduce $\alpha_D = \alpha/(\alpha+1)$
  (`michaud2023quantization`, §2) [ESTABLECIDO · L2-C21].
- Transferencia: la teoría clásica de adaptación de dominio acota el riesgo en el destino por el riesgo
  en el origen más una divergencia entre distribuciones y un término de error conjunto
  (`bendavid2010domains`, pendiente). Esa cota describe *cuándo* una hipótesis transfiere, pero no
  explica *por qué* el preentrenamiento a gran escala produce representaciones que transfieren a tareas
  no vistas: el término de error conjunto es justamente lo que habría que explicar. Lo clasifico como
  abierto [ARGUMENTO-PARCIAL · L2-C22]; falta comprobar en la fuente la forma exacta de la cota (pendiente)
  y una revisión de la literatura reciente de preentrenamiento que no hice.

### 1.8 Estado por fenómeno

Según el criterio de §0 [ARGUMENTO-PARCIAL · L2-C23] (lo que falta: una revisión más amplia de cada
fila; las calificaciones son mías y discutibles):

| Fenómeno | Explicación disponible | Estado |
|---|---|---|
| Generalización con interpolación, modelos lineales y núcleos | rangos efectivos, asintótica exacta (L2-C08) | satisfactoria (E4) en su clase |
| Generalización de redes profundas reales | PAC-Bayes, compresión (L2-C06); convergencia uniforme refutada como vía general (L2-C05) | parcial (E2) |
| Selección de soluciones en modelos lineales, diagonales, homogéneos | sesgo implícito exacto (L2-C11) | satisfactoria en su clase |
| Selección de soluciones en factorizaciones y redes no homogéneas | normas refutadas (L2-C12) | abierto |
| Ventaja de entrenar rasgos sobre núcleos | separaciones en dos capas y datos sintéticos (L2-C16) | parcial |
| Dinámica con paso grande (borde de estabilidad) | autoestabilización en modelos (L2-C17) | parcial |
| Qué objetivos aprende SGD | exponentes de información/salto (L2-C19) | satisfactoria en datos isotrópicos sintéticos; abierto en datos reales |
| Leyes de escala | modelos espectrales y de cuantos (L2-C21) | parcial (E0–E2 en redes reales) |
| Emergencia de representaciones (colapso, grokking, en contexto) | modelos específicos (L2-C20) | parcial / abierto |
| Transferencia | cotas de divergencia (L2-C22) | abierto |

## 2. Principios unificadores y limitaciones

### 2.1 Tres principios que unifican fenómenos distintos

**U1. El régimen de suavizador lineal.** Cuando el predictor entrenado es una función afín de las
etiquetas (regresión por núcleo, red linealizada, rasgos aleatorios, mínimos cuadrados con o sin
cresta), el sobreajuste benigno, el doble descenso y las leyes de escala limitadas por resolución
resultan ser funcionales espectrales del mismo operador (covarianza o núcleo) evaluado en la muestra
(`bartlett2020benign`, `hastie2022surprises`, `bahri2021explaining`, `maloney2022solvable`)
[ARGUMENTO-PARCIAL · L2-C24]. Falta: un único teorema que deduzca los tres fenómenos en un mismo modelo
con las mismas hipótesis espectrales; las fuentes los tratan por separado. U1 es valioso precisamente
porque tiene un borde nítido —la afinidad en las etiquetas— y P1 convierte ese borde en un observable.

**U2. Simetría → conservación → sesgo implícito.** Las simetrías continuas de la parametrización dan
leyes de conservación del flujo gradiente (`kunin2021mechanics`; balance entre capas, `du2018balanced`,
Teorema 2.1; conteo de leyes independientes, `marcotte2023conservation`); las cantidades conservadas
fijan la «hoja» en la que se mueve el flujo, y cuando además la parametrización es conmutativa el sesgo
implícito es un potencial de Bregman (`li2022mirror`, Teorema 4.9), como en el caso diagonal
(`woodworth2020kernel`) [ARGUMENTO-PARCIAL · L2-C25]. Falta: la recíproca para pérdidas no dependientes
del tiempo (Li et al. la dan para familias de pérdidas dependientes del tiempo, Teorema 4.10) y una
explicación de qué reemplaza al potencial cuando la conmutatividad falla. P2 formula esa pregunta.

**U3. Aprendibilidad relativa a una clase de algoritmos.** El exponente de información, la escalera
fusionada y la complejidad de salto son versiones de un mismo principio: el tiempo (o número de
muestras) de un método de gradiente está gobernado por el orden del primer término no nulo de la
correlación entre el objetivo y lo que el gradiente puede «ver» en la inicialización; las mesetas de
las redes lineales profundas y del grokking son instancias del mismo tipo de escape de una región de
señal pequeña (`benarous2021online`, `abbe2022staircase`, `abbe2023leap`, `saxe2014exact`,
`kumar2023grokking`) [ARGUMENTO-PARCIAL · L2-C26]. Falta: los resultados rigurosos son para datos
isotrópicos sintéticos y redes de dos capas; la extensión a mesetas de redes reales es conjetural. P4
lo usa para una predicción sobre exponentes de escala.

### 2.2 Limitaciones fundamentales de las teorías actuales

1. **Peor caso contra distribución.** Las herramientas uniformes sobre la clase están bloqueadas por
   el Lema 0.1 y por L2-C05: no es un problema técnico de constantes sino de qué información usa la cota.
2. **Límites que linealizan.** Los límites de ancho infinito rigurosos o linealizan (NTK, E4 pero fuera
   del régimen práctico, L2-C14) o se restringen a dos capas o a datos sintéticos (L2-C15, L2-C16). No hay
   un límite tratable que combine profundidad finita, aprendizaje de rasgos y datos estructurados no
   sintéticos [ARGUMENTO-PARCIAL · L2-C28]. Falta una revisión de los límites de profundidad y ancho
   conjuntos, que no hice.
3. **Optimización no es aprendizaje.** El borde de estabilidad (L2-C17) muestra que el régimen práctico
   viola las hipótesis de la teoría clásica de convergencia ($\eta < 2/L$); un teorema de convergencia a
   un mínimo, aun válido, no dice cuál mínimo ni por qué generaliza [INTUICIÓN · L2-C29].

### 2.3 La regresión explicativa

Todas las explicaciones satisfactorias (E4) del mapa trasladan la carga explicativa a una hipótesis
sobre la distribución de datos: rangos efectivos grandes, espectros en ley de potencia, objetivos de
índice único con exponente de información bajo, funciones dispersas con escalera, frecuencias
zipfianas. El Lema 0.1 muestra que alguna hipótesis de ese tipo es inevitable; pero ninguna teoría
explica por qué los datos reales la satisfacen ni permite verificarla antes de entrenar
[ARGUMENTO-PARCIAL · L2-C27]. Falta para cerrar el argumento: (a) una formulación de «hipótesis
distribucional verificable a partir de datos sin etiquetar», que en U1 existe (la covarianza se estima
sin etiquetas) y en U3 no (el exponente de información depende del objetivo); (b) una revisión de
trabajos que intenten medir estas hipótesis en datos reales. Esta asimetría —lo que puede certificarse
sin etiquetas y lo que no— atraviesa las propuestas P1 y P4.

## Propuestas

### P1. La curva de respuesta al ruido de etiquetas como sonda del régimen de aprendizaje

**1. Título.** Afinidad del riesgo en la varianza del ruido: un observable que separa el régimen de
suavizador lineal (U1) del aprendizaje no lineal en las etiquetas.

**2. Fenómeno o problema de origen.** La teoría mejor entendida del mapa (U1: núcleos, redes
linealizadas, sobreajuste benigno) vale sólo cuando el predictor es afín en las etiquetas (L2-C14,
L2-C24), y no hay un observable de caja negra, barato y con respaldo teórico, que diga si una red
concreta está o no en ese régimen. Los diagnósticos usuales (distancia del núcleo tangente a su valor
inicial) exigen acceso a los parámetros y no se conectan con una predicción sobre el riesgo.

**3. Motivación matemática.** Si el predictor es afín en $y$, el riesgo medio es un polinomio de grado
uno en la varianza del ruido; la ecuación del calor convierte las derivadas de la curva en promedios de
laplacianos iterados de la pérdida como función de las etiquetas. La no afinidad es entonces un testigo
cuantitativo de no linealidad, observable con una sola intervención (inyectar ruido gaussiano).

**4. Definiciones y estructuras.** Diseño fijo $X = (x_1,\dots,x_n)$, objetivo $f^*$,
$\mu = f^*(X) \in \mathbb R^n$, etiquetas $y = \mu + \sqrt t\, Z$ con $Z \sim N(0, I_n)$. Una *regla de
aprendizaje* es $A: (X, y, \xi) \mapsto \hat f_{y,\xi}$, con $\xi$ la aleatoriedad interna
(inicialización, orden de los datos). Para una distribución de prueba $P$ sobre entradas,

$$g(y) := \mathbb E_\xi\, \mathbb E_{x\sim P}\big(\hat f_{y,\xi}(x) - f^*(x)\big)^2, \qquad R(t) := \mathbb E_Z\, g(\mu + \sqrt t Z).$$

$R$ es la *curva de respuesta al ruido*. La regla es *afín* si
$\hat f_{y,\xi}(x) = a_\xi(x) + \langle s_\xi(x), y\rangle$ para todo $y$, con $a_\xi, s_\xi$ que no
dependen de $y$. El *índice de no afinidad* en $[t_0,t_1]$ es
$N(R) := \inf_{a,b}\sup_{t\in[t_0,t_1]} |R(t) - a - bt|$.

*Observabilidad.* Si las etiquetas de entrenamiento ya tienen ruido de varianza desconocida $\sigma_0^2$
y se inyecta ruido gaussiano independiente de varianza $\delta$, la curva observada es
$\delta \mapsto R(\sigma_0^2 + \delta)$, que es afín en $\delta$ si y sólo si $R$ lo es en
$[\sigma_0^2, \infty)$; si el riesgo se mide contra etiquetas de prueba con ruido independiente de
varianza $\sigma_0^2$, la curva sólo se desplaza en la constante $\sigma_0^2$. No hace falta conocer
$f^*$.

**5. Hipótesis.** (H1) $\mathbb E\,\hat f_{y,\xi}(x)^2 < \infty$ uniformemente en $y$ sobre compactos y
con crecimiento polinomial en $y$. (H2) Para las identidades diferenciales, $g \in C^4$ con derivadas de
crecimiento polinomial.

**6. Preguntas y conjeturas.**

*Teorema P1.1.* Si la regla es afín, entonces $R(t) = B + tV$ con
$B = \mathbb E_\xi \mathbb E_x (a_\xi(x) + \langle s_\xi(x),\mu\rangle - f^*(x))^2$ y
$V = \mathbb E_\xi \mathbb E_x \lVert s_\xi(x)\rVert^2$. La pendiente $V$ se calcula con datos sin
etiquetar (las entradas de entrenamiento y de prueba) y la regla. Además las afirmaciones de
*Observabilidad* valen [DEMOSTRADO-AQUÍ · L2-C30].

*Demostración.* Para $\xi$ y $x$ fijos, $\hat f_{y,\xi}(x) - f^*(x) = e + \sqrt t\langle s, Z\rangle$
con $e = a_\xi(x) + \langle s_\xi(x),\mu\rangle - f^*(x)$ y $s = s_\xi(x)$. Como $\mathbb E Z = 0$ y
$\mathbb E ZZ^\top = I$, $\mathbb E_Z(e + \sqrt t\langle s,Z\rangle)^2 = e^2 + t\lVert s\rVert^2$;
integrando en $x$ y $\xi$ (Fubini, por H1) sale la fórmula. $s_\xi$ depende sólo de $X$, $\xi$ y la
regla. Observabilidad: la suma de dos gaussianas independientes centradas de varianzas $\sigma_0^2$ y
$\delta$ es gaussiana de varianza $\sigma_0^2+\delta$; y con ruido de prueba independiente
$\varepsilon'$, $\mathbb E(\hat f - f^* - \varepsilon')^2 = \mathbb E(\hat f - f^*)^2 + \sigma_0^2$. ∎

*Teorema P1.2 (núcleo constante ⇒ afinidad).* (a) Sea $f(x;\theta)$ un modelo diferenciable entrenado
por flujo gradiente sobre $\tfrac12\lVert f(X;\theta) - y\rVert^2$ desde $\theta_0$ fijo. Sea
$K_t(x,x') = \langle \nabla_\theta f(x;\theta_t), \nabla_\theta f(x';\theta_t)\rangle$ el núcleo tangente
a lo largo de la trayectoria. Si para todo $y$ en un conjunto $E \subseteq \mathbb R^n$ se cumple
$K_t(x, x_j) = K_0(x, x_j)$ para todo $t \ge 0$, todo $j$, todo $x_i$ y $P$-casi todo $x$, entonces
existe una regla afín que coincide con $\hat f_{y,T}$ para todo $y \in E$ y todo tiempo de parada $T$
fijo (incluido $T = \infty$ si $K_0(X,X) \succ 0$). (b) Para el modelo linealizado
$f_0(x) + \langle\nabla f_0(x), \theta - \theta_0\rangle$ entrenado por descenso de gradiente discreto con
cualquier cronograma de pasos, momento o decaimiento de pesos fijados de antemano, la regla es afín.
(c) En consecuencia, si $N(R) > 0$ para una regla del tipo (a) con $\theta_0$ fijo, el conjunto de
etiquetas para las que el núcleo tangente se mueve durante el entrenamiento tiene medida gaussiana
positiva [DEMOSTRADO-AQUÍ · L2-C31].

*Demostración.* (a) Con $r_t = f(X;\theta_t) - y$ y $J_t = \nabla_\theta f(X;\theta_t)$,
$\tfrac{d}{dt} f(x;\theta_t) = -\nabla_\theta f(x;\theta_t)^\top J_t^\top r_t = -K_t(x,X)\, r_t$. Si el
núcleo es constante, $\dot r_t = -K_0(X,X) r_t$, luego $r_t = e^{-tK_0(X,X)} r_0$ con
$r_0 = f_0(X) - y$, y
$f(x;\theta_T) = f_0(x) - K_0(x,X)\int_0^T e^{-sK_0(X,X)}ds\,(f_0(X) - y)$, afín en $y$ con
coeficientes que dependen sólo de $\theta_0$ y $X$; si $K_0(X,X) \succ 0$ la integral converge cuando
$T\to\infty$. (b) La actualización es
$\theta_{k+1} = \theta_k - \eta_k J_0^\top(f_0(X) + J_0(\theta_k - \theta_0) - y) + (\text{términos lineales fijados})$,
una recurrencia afín en $(\theta_k, y)$; por inducción $\theta_k$ es afín en $y$ y también la predicción.
(c) Si el conjunto $E$ de etiquetas con núcleo constante tuviera medida gaussiana completa, por (a)
$\hat f_y$ coincidiría en casi todo $y$ con una regla afín y, por el Teorema P1.1 (las esperanzas no ven
conjuntos de medida nula), $R$ sería afín, contra $N(R) > 0$. ∎

Corolario cuantitativo trivial: si se sabe que $\sup_{t\in[t_0,t_1]}|R_{\rm red}(t) - R_{\rm lin}(t)| \le \varepsilon$
para la red y su linealización, entonces $N(R_{\rm red}) \le \varepsilon$; un índice observado mayor que
$\varepsilon$ certifica que la red salió del régimen linealizado en ese rango de ruido (incluido en L2-C31).

*Proposición P1.3 (identidades del calor).* Bajo H2,
$R'(t) = \tfrac12\mathbb E\,\Delta g(\mu+\sqrt t Z)$ y $R''(t) = \tfrac14\mathbb E\,\Delta^2 g(\mu+\sqrt tZ)$;
y para una regla determinista
$\tfrac12\Delta g(y) = \mathbb E_x\big[\lVert\nabla_y \hat f_y(x)\rVert^2 + (\hat f_y(x) - f^*(x))\,\Delta_y \hat f_y(x)\big]$
[DEMOSTRADO-AQUÍ · L2-C32].

*Demostración.* La densidad $\varphi_t$ de $N(\mu, tI)$ cumple $\partial_t\varphi_t = \tfrac12\Delta\varphi_t$.
Entonces $R'(t) = \int g\,\partial_t\varphi_t = \tfrac12\int g\,\Delta\varphi_t = \tfrac12\int \Delta g\,\varphi_t$
integrando por partes dos veces (los términos de borde se anulan porque $\varphi_t$ decae como
gaussiana y $g$ y sus derivadas crecen polinomialmente; derivar bajo la integral está justificado por
convergencia dominada). Aplicando lo mismo a $\Delta g$ se obtiene $R''$. Para la última identidad,
$\partial_i g = 2\mathbb E_x(\hat f - f^*)\partial_i\hat f$ y
$\partial_i^2 g = 2\mathbb E_x[(\partial_i \hat f)^2 + (\hat f - f^*)\partial_i^2\hat f]$; se suma en $i$. ∎

Lectura: $R'(0^+) = \tfrac12\Delta g(\mu)$ separa una *sensibilidad a las etiquetas*
$\mathbb E_x\lVert\nabla_y\hat f\rVert^2$ (para una regla afín es exactamente $V$; es la versión
funcional de los grados de libertad de Stein y Efron, `stein1981estimation`, `efron2004estimation`,
pendientes) de un *término de curvatura* $\mathbb E_x(\hat f - f^*)\Delta_y\hat f$ que sólo existe fuera
de U1; y $R''$ mide el bilaplaciano de la pérdida como función de las etiquetas.

*Pregunta P1.A (recíproca).* ¿Una curva afín implica una regla afín? En general no:

*Contraejemplo (oráculo).* Sea $\psi$ con $\mathbb E_x\psi(x)^2 = 1$, $c > 0$ y la regla determinista
$\hat f_y(x) = f^*(x) + \sqrt{1 + c\lVert y - \mu\rVert^2}\,\psi(x)$. Entonces
$g(y) = 1 + c\lVert y-\mu\rVert^2$ y $R(t) = 1 + cnt$ es afín, pero $y \mapsto \hat f_y(x)$ no es afín
(el cuadrado de una función afín tiene parte cuadrática de rango $\le 1$, y $c\lVert y-\mu\rVert^2$ tiene
rango $n$; para $n=1$, $\sqrt{1+cu^2}$ no es afín). La recíproca ingenua queda refutada
[REFUTADO · L2-C34]. La regla usa $f^*$: es un oráculo, no un aprendiz.

*Proposición P1.4 (recíproca parcial para aprendices que no conocen el objetivo).* Sea una regla
determinista que no depende de $f^*$, con $m(y)(x) := \hat f_y(x)$. Supongamos que $P$ no tiene átomos
en los puntos de $X$, que $R_{f^*}$ es afín en $[0,T]$ para todo objetivo $f^*$ de una clase
$\mathcal T$ cerrada por $f^* \mapsto f^* + \lambda h$ para todo $\lambda\in\mathbb R$ y todo $h \in L^2(P)$
nulo en $X$, cuyos valores $\mu = f^*(X)$ cubren un abierto $U$, y que vale H2 para
$m(\cdot)(x)$ y $\int m(\cdot)(x)^2 dP$. Entonces (i) $y \mapsto m(y)(x)$ es biarmónica en $U$ para
$P$-casi todo $x$, y $y\mapsto\int m(y)(x)^2dP(x)$ también; (ii) si además para $P$-casi todo $x$ la
función $m(\cdot)(x)$ es armónica o un polinomio de grado $\le 2$, entonces es afín en $U$; (iii) si
$n = 1$, la conclusión de (ii) vale sin hipótesis adicional [DEMOSTRADO-AQUÍ · L2-C35].

*Demostración.* Escribimos $P_t h(\mu) = \mathbb E\,h(\mu+\sqrt tZ)$. Desarrollando el cuadrado,
$R_{f^*}(t) = P_t m_2(\mu) - 2\int f^*(x)\,P_t m(\cdot)(x)(\mu)\,dP(x) + \int f^{*2}dP$ con
$m_2 = \int m(\cdot)(x)^2dP$. Reemplazando $f^*$ por $f^* + \lambda h$ con $h$ nulo en $X$ (lo que no
cambia $\mu$ ni la regla), el coeficiente de $\lambda$ es $-2\int h(x)P_tm(\cdot)(x)(\mu)dP$, que debe
ser afín en $t$ para todo $h$; como los $h$ nulos en $X$ son densos en $L^2(P)$ ($P$ sin átomos en $X$),
$t \mapsto P_tm(\cdot)(x)(\mu)$ es afín para $P$-casi todo $x$, y entonces también $P_tm_2(\mu)$. Por
la Proposición P1.3 aplicada a cada función, $\partial_t^2 P_th = \tfrac14 P_t\Delta^2 h = 0$ en
$(0,T)$; haciendo $t\to 0^+$ (continuidad), $\Delta^2 h(\mu) = 0$ para todo $\mu \in U$. Esto da (i).
Para (ii), un cálculo directo da, para $h$ de clase $C^4$,
$\Delta^2(h^2) = 2h\Delta^2h + 8\nabla h\cdot\nabla\Delta h + 2(\Delta h)^2 + 4\lVert\nabla^2 h\rVert_F^2$.
Si $h$ es armónica, $\Delta^2(h^2) = 4\lVert\nabla^2h\rVert_F^2$; si $h$ es cuadrática,
$\nabla\Delta h = 0$ y $\Delta^2(h^2) = 2(\Delta h)^2 + 4\lVert\nabla^2 h\rVert_F^2$. En ambos casos
$\Delta^2(h^2) \ge 0$ con igualdad sólo si $\nabla^2 h \equiv 0$. Como
$0 = \Delta^2 m_2 = \int \Delta^2(m(\cdot)(x)^2)\,dP$ (derivación bajo la integral por H2), el
integrando nulo casi seguro da $\nabla^2_y m(\cdot)(x) = 0$ en $U$, es decir, $m(\cdot)(x)$ afín.
(iii) Con $n=1$, $U$ es un intervalo y biarmónica significa $h'''' = 0$: cada $h_x = m(\cdot)(x)$ es un
polinomio $\sum_{j\le3}a_{j}(x)y^j$. El coeficiente de $y^6$ en $m_2 = \int h_x^2dP$ es
$\int a_3^2dP$, que debe anularse porque $m_2$ también es cúbica; luego $a_3 = 0$ casi seguro, y
entonces el coeficiente de $y^4$ es $\int a_2^2dP = 0$. Queda $h_x$ afín. ∎

*Conjetura P1.A.* En la Proposición P1.4 la hipótesis «armónica o cuadrática» sobra también para
$n\ge2$: si $h_x$ es biarmónica en $U$ para $P$-casi todo $x$ y $\int h_x^2\,dP$ también, entonces $h_x$
es afín. Consecuencia: para una regla determinista que no conoce el objetivo, la afinidad de la curva
para una clase rica de objetivos caracterizaría a las reglas afines [CONJETURA · L2-C36]. El obstáculo es el término cruzado
$8\nabla h\cdot\nabla\Delta h$, que puede ser negativo.

*Conjetura P1.B (separación de regímenes).* Para redes de dos capas de ancho $m$ entrenadas por flujo
gradiente sobre pérdida cuadrática con objetivo de índice único de exponente de información $k^*\ge 2$:
(a) en parametrización NTK, $N(R)\to 0$ cuando $m\to\infty$ para todo intervalo fijo de ruido; (b) en
parametrización de campo medio o μP, con $n$ en la ventana del umbral de muestras de L2-C19, $N(R)$
queda acotado inferiormente cuando $m\to\infty$ [CONJETURA · L2-C37]. Heurística para (b): el ruido de
etiquetas baja la relación señal-ruido del gradiente y desplaza el umbral de muestras de la fase de
búsqueda; a $n$ fijo cerca del umbral, aumentar el ruido hace pasar el problema de «aprendido» a «no
aprendido», y el riesgo salta en vez de crecer linealmente.

*Predicción P1.C (pendiente de la curva).* Para una red en el régimen NTK entrenada hasta interpolar,
la pendiente observada de la curva debe coincidir con $V = \mathbb E_x\lVert K_0(X,X)^{-1}K_0(X,x)\rVert^2$
calculada con el núcleo tangente empírico en la inicialización, sin usar etiquetas
[ARGUMENTO-PARCIAL · L2-C38]. Es exacta para el modelo linealizado (Teoremas P1.1–P1.2); para la red de
ancho finito falta una cota de aproximación red-linealización uniforme sobre etiquetas gaussianas no
acotadas (los teoremas de `lee2019wide` están formulados para etiquetas fijas).

**7. Resultados existentes relacionados.** La descomposición sesgo-varianza de suavizadores lineales y
su uso en interpolación (`bartlett2020benign`, `hastie2022surprises`); el lema de Stein, SURE y los
grados de libertad como covarianza entre ajuste y etiquetas (`stein1981estimation`,
`efron2004estimation`, pendientes); el régimen de núcleo y su aproximación a ancho finito
(`jacot2018ntk`, `lee2019wide`, `chizat2019lazy`); la transición núcleo–rico (`woodworth2020kernel`,
`kumar2023grokking`); los experimentos de aleatorización de etiquetas (`zhang2017rethinking`), que
miden el extremo $t\to\infty$ de esta curva para clasificación. No encontré el uso de la afinidad de
$R$ en la varianza del ruido como prueba de régimen, pero no hice una búsqueda sistemática: no se
atribuye originalidad.

**8. Ejemplos y contraejemplos.** (a) *Afines:* mínimos cuadrados, cresta, regresión por núcleo con o sin
cresta, rasgos aleatorios, $k$ vecinos (promedio de etiquetas), modelos linealizados: $R$ afín por
P1.1–P1.2, con $V$ explícito; para regresión por núcleo con cresta $\lambda$,
$s(x) = (K(X,X)+\lambda I)^{-1}K(X,x)$. (b) *Umbralización (selección de rasgos mínima):* en el modelo
de secuencias con $n=1$ y evaluación en el mismo punto, $\hat f_y = y\,\mathbf 1\{|y|>\tau\}$ y $\mu = 0$:
$R(t) = t\,\mathbb E[Z^2\mathbf 1\{|Z|>\tau/\sqrt t\}] = 2t\,[a\varphi(a) + 1 - \Phi(a)]$ con
$a = \tau/\sqrt t$ (usando $\int_a^\infty z^2\varphi = a\varphi(a) + 1 - \Phi(a)$). $R(t)/t \to 1$ cuando
$t\to\infty$ y $R(t) < t$ para todo $t>0$; si $R$ fuera afín, $R(0^+)=0$ y $R(t)/t\to 1$ forzarían
$R(t) = t$. Luego no es afín. (c) *Optimizador no lineal sobre un modelo lineal:* descenso por signo
(Adam con $\beta_1=\beta_2=0$ y $\varepsilon\to 0$) sobre $\tfrac12(\theta - y)^2$ desde $\theta_0=0$
con paso $\eta$ y $T$ pasos: $|\theta_T| \le \eta T$ para todo $y$ y $\theta_T$ no es constante en $y$;
una función afín acotada en $\mathbb R$ es constante, luego la regla no es afín
[DEMOSTRADO-AQUÍ · L2-C33]. (b) y (c) muestran el alcance real de la sonda: detecta *no linealidad en
las etiquetas*, que puede venir de aprendizaje de rasgos, de selección adaptativa, del optimizador o de
una parada dependiente de los datos. Para atribuirla al aprendizaje de rasgos hay que fijar pérdida
cuadrática, descenso de gradiente simple y cronograma fijo (Teorema P1.2). (d) El oráculo de L2-C34.

**9. Resultados parciales obtenidos.** L2-C30, L2-C31, L2-C32, L2-C33, L2-C35 (demostrados), L2-C34
(refutación de la recíproca ingenua), L2-C38 (argumento parcial).

**10. Dificultades.** Clasificación: el ruido natural es el volteo de etiquetas y la pérdida 0-1 no es
suave. Para volteos independientes con probabilidad $p$ sobre etiquetas $\mu_i\in\{\pm1\}$ y pérdida
cuadrática, una regla afín da
$\mathbb E(a + \langle s,y\rangle - f^*)^2 = (e_0 - 2p\langle s,\mu\rangle)^2 + 4p(1-p)\lVert s\rVert^2$
con $e_0 = a + \langle s,\mu\rangle - f^*$ (la media de las etiquetas también cambia): el criterio
pasa a ser «polinomio de grado $\le 2$ en $p$», más débil que la afinidad. La entropía cruzada rompe
incluso esa forma en modelos lineales. Costo: cada punto de la curva exige reentrenar con varias semillas de ruido. Varianza de
Monte Carlo: estimar $N(R)$ con precisión exige controlar la varianza de las estimaciones de $R$.
Tiempo discreto: P1.2(a) es para flujo continuo; en tiempo discreto la red no linealizada no es afín
aunque el núcleo cambie poco.

**11. Estrategias de demostración o refutación.** Para P1.A: estudiar funciones biarmónicas con
cuadrado biarmónico (son analíticas reales; el caso $n=1$ ya está, P1.4(iii); para polinomios en
$n\ge2$ el término de grado máximo de $\int\Delta^2(h_x^2)dP$ debe anularse, lo que para grado 2 ya
fuerza afinidad, P1.4(ii)); falta el caso no polinomial, donde el término cruzado no tiene signo. Para P1.B(a): cotas de aproximación red-linealización con
dependencia polinomial en $\lVert y\rVert$, integrables contra la gaussiana. Para P1.B(b): usar el
análisis de fase de búsqueda de `benarous2021online` con la relación señal-ruido como parámetro.
Refutación: exhibir una red de ancho grande en μP cuya curva sea afín en un objetivo que exige
aprender rasgos.

**12. Consecuencias de una respuesta positiva.** Un test de caja negra, con una sola intervención, del
dominio de validez de U1; un índice cuantitativo de «no linealidad en las etiquetas» conectado por
P1.3 con cantidades de la teoría (sensibilidad y curvatura); y una predicción contrafáctica nivel E3
(la pendiente $V$ se calcula sin etiquetas y se contrasta con la medida).

**13. Consecuencias de una respuesta negativa.** Si P1.A es falsa, la sonda es unilateral: certifica
salir de U1 pero no estar en él. Si P1.B(a) es falsa (no afinidad persistente en ancho grande con
parametrización NTK), la cercanía red-linealización de `lee2019wide` no se extiende al riesgo
promediado sobre ruido, lo que sería en sí un resultado sobre los límites de U1.

**14. Relevancia matemática independiente.** Caracterizar aplicaciones afines por propiedades del
semigrupo del calor (una forma de «prueba de linealidad» gaussiana) y la rigidez de funciones
biarmónicas con cuadrado biarmónico.

**15. Relevancia explicativa para el aprendizaje.** Convierte la frontera de la teoría mejor entendida
en un observable, separa sensibilidad (efecto varianza) de curvatura (efecto no lineal) en $R'(0)$ y
permite preguntar empíricamente *dónde* falla U1 en vez de suponerlo.

**16. Referencias.** Verificadas: `bartlett2020benign`, `hastie2022surprises`, `jacot2018ntk`,
`lee2019wide`, `chizat2019lazy`, `woodworth2020kernel`, `kumar2023grokking`, `zhang2017rethinking`,
`benarous2021online`. Pendientes: `stein1981estimation`, `efron2004estimation`.

**17. Madurez.** M3 para el núcleo (P1.1–P1.4 demostrados); M1–M2 para P1.A, P1.B y P1.C.

### P2. ¿Cuándo el sesgo implícito es variacional? Conmutatividad restringida a los datos y sensibilidad a la ponderación

**1. Título.** Sesgo implícito variacional contra dependiente del camino: corchetes de Lie de los
campos de los datos y dependencia de la solución respecto de los pesos de las muestras.

**2. Fenómeno o problema de origen.** El sesgo implícito se explica bien cuando es la minimización de
un potencial (L2-C11), y la explicación por normas falla en factorizaciones (L2-C12). Falta un criterio
que diga cuándo existe *algún* potencial —no necesariamente una norma— que seleccione la solución, y qué
reemplaza al potencial cuando no existe.

**3. Motivación matemática.** Li et al. muestran que la conmutatividad de los campos $\nabla G_i$ da un
flujo espejo y, recíprocamente, que si el flujo es espejo para toda familia de pérdidas *dependientes
del tiempo* entonces vale una condición de tipo conmutativo (`li2022mirror`, Teoremas 4.9 y 4.10). En la
práctica las pérdidas no dependen del tiempo, pero sí se puede cambiar el peso de cada muestra (o el
orden, o el paso por muestra) sin cambiar el conjunto de interpolantes. Si un potencial explica la
selección, esos cambios no pueden mover la solución.

**4. Definiciones y estructuras.** Parametrización $G:\mathbb R^D\to\mathbb R^d$, $w = G(x)$; datos
$z_1,\dots,z_n \in\mathbb R^d$ con predicciones $\langle z_i, w\rangle$; pérdidas ponderadas
$L_c(w) = \sum_i c_i\,\ell(\langle z_i,w\rangle - y_i)$ con $c\in(0,\infty)^n$ y $\ell$ convexa con mínimo
único en $0$; interpolantes $I_y = \{w : \langle z_i, w\rangle = y_i\ \forall i\}$. Flujo
$\dot x = -\nabla_x(L_c\circ G)(x)$, $x(0) = x_0$, y *aplicación de sesgo implícito*
$B(x_0, c, y) = \lim_{t\to\infty}G(x(t))$ cuando existe y está en $I_y$. El sesgo es *variacional* en una
familia $\mathcal C$ de pesos si existe $Q_{x_0}:\mathbb R^d\to\mathbb R\cup\{\infty\}$ con
$B(x_0,c,y) = \arg\min_{I_y} Q_{x_0}$ (único) para todo $c\in\mathcal C$. *Campos de los datos:*
$V_i(x) = \nabla_x\langle z_i, G(x)\rangle = DG(x)^\top z_i$. La parametrización es *conmutativa
restringida a los datos* si $[V_i, V_j] = 0$ para todo $i,j$, con $[X,Y] = DY\cdot X - DX\cdot Y$ (la
convención de `li2022mirror`, Def. 4.1).

**5. Hipótesis.** Existencia del límite e interpolación ($B \in I_y$), lo que se verifica en los ejemplos.

**6. Preguntas y conjeturas.**

*Lema P2.1.* Si el sesgo es variacional en una familia $\mathcal C$ cerrada por cambios de peso,
entonces $c\mapsto B(x_0,c,y)$ es constante en $\mathcal C$ [DEMOSTRADO-AQUÍ · L2-C41].
*Demostración.* $I_y$ no depende de $c$ (cada término se anula exactamente en
$\langle z_i,w\rangle = y_i$ y los pesos son positivos), y $\arg\min_{I_y}Q_{x_0}$ tampoco. ∎

La *sensibilidad a la ponderación* $S(x_0,y) = \sup_{c,c'}\lVert B(x_0,c,y) - B(x_0,c',y)\rVert$ es por lo
tanto un testigo observable de sesgo no variacional.

*Conjetura P2.A.* Para $G$ analítica e inicialización genérica, el sesgo es variacional en
$\mathcal C = (0,\infty)^n$ para todo $y$ en un entorno de $\langle z, G(x_0)\rangle$ si y sólo si los
campos de los datos conmutan en el conjunto alcanzable desde $x_0$ [CONJETURA · L2-C44]. La dirección
«si» se sigue de `li2022mirror` (Teorema 4.9) aplicado a la parametrización
$x \mapsto (\langle z_i, G(x)\rangle)_i$ cuando ésta es regular; lo nuevo es la recíproca para pérdidas
que no dependen del tiempo.

*Conjetura P2.B (fórmula de segundo orden).* Con objetivos pequeños $y = \langle z, G(x_0)\rangle + \varepsilon\eta$,
pérdida cuadrática y campos ortonormales en $x_0$ ($\langle V_i(x_0),V_j(x_0)\rangle = \delta_{ij}$), la
parte de $B(x_0,c,y)$ que depende de los pesos es, hasta orden $\varepsilon^2$,
$$\tfrac{\varepsilon^2}{2}\sum_{i<j}\eta_i\eta_j\,\frac{c_i - c_j}{c_i + c_j}\,DG(x_0)\,[V_i,V_j](x_0) + O(\varepsilon^3).$$
El factor $(c_i - c_j)/(c_i+c_j)$ es $\Pr[T_j > T_i] - \Pr[T_i > T_j]$ para tiempos exponenciales
independientes de tasas $c_i, c_j$: la parte no variacional del sesgo es *corchete × asimetría en el
orden en que se ajustan las muestras* [CONJETURA · L2-C45]. Origen: expansión de tipo
Baker–Campbell–Hausdorff del flujo no autónomo $\dot x = -\sum_i a_i(t)V_i(x)$ con
$a_i(t) \approx c_i\varepsilon\eta_i e^{-c_it}$ (residuo de primer orden); se contrasta con el ejemplo de
abajo.

*Conjetura P2.C.* Los escenarios de Razin–Cohen (`razin2020norms`) no son conmutativos restringidos a los
datos y exhiben $S > 0$; la sensibilidad a la ponderación, al orden de los datos o al paso por muestra es
el observable adecuado del sesgo no variacional en redes profundas [CONJETURA · L2-C46].

**7. Resultados existentes relacionados.** `li2022mirror` (Def. 4.1, Teoremas 4.2, 4.9, 4.10);
`woodworth2020kernel` (Teorema 1); leyes de conservación (`kunin2021mechanics`, `du2018balanced`,
`marcotte2023conservation`); normas refutadas (`razin2020norms`, `gunasekar2017implicit`,
`arora2019deepmf`); el principio U2 (L2-C25).

**8. Ejemplos y contraejemplos.**

*(a) Redes diagonales (reproduce `woodworth2020kernel`, Teorema 1, caso $w_0 = 1$).* $x = (u,v)$,
$G(u,v) = u^{\odot2} - v^{\odot2}$, $u(0)=v(0)=\alpha\mathbf 1$, $L(w) = \tfrac{1}{2}\lVert Zw - y\rVert^2$.
Entonces $u_iv_i$ se conserva, $w(t) = -2\alpha^2\sinh(4r(t))$ coordenada a coordenada con
$r(t) = \int_0^t\nabla L(w(s))ds \in \mathrm{fila}(Z)$, y si el límite interpola es el minimizador de
$Q_\alpha(w) = \alpha^2\sum_i q(w_i/\alpha^2)$, $q(z) = 2 - \sqrt{4+z^2} + z\,\mathrm{arcsinh}(z/2)$,
sobre $I_y$ [DEMOSTRADO-AQUÍ · L2-C40].
*Demostración.* $\dot u = -2u\odot\nabla L(w)$, $\dot v = 2v\odot\nabla L(w)$, luego
$\tfrac{d}{dt}(u_iv_i) = 0$, $u = \alpha e^{-2r}$, $v = \alpha e^{2r}$ y
$w = \alpha^2(e^{-4r}-e^{4r}) = -2\alpha^2\sinh(4r)$. Como $\nabla L(w) = Z^\top(Zw-y)$, $r(t)$ está en
el espacio fila de $Z$ (cerrado). En el límite, $\mathrm{arcsinh}(w_\infty/(2\alpha^2)) = -4r_\infty$
está en el espacio fila: es la condición KKT de $\min Q_\alpha$ sobre $I_y$, porque
$\nabla Q_\alpha(w)_i = \alpha^2 q'(w_i/\alpha^2)/\alpha^2 = \mathrm{arcsinh}(w_i/(2\alpha^2))$. $Q_\alpha$ es
estrictamente convexa ($q'' > 0$), así que KKT basta y el minimizador es único. ∎
Los campos de los datos $V_z = \sum_i z_i\nabla G_i$ conmutan porque cada $\nabla G_i$ actúa en las
coordenadas $(u_i,v_i)$ y es lineal en ellas: es el caso variacional. Coherente con el Lema P2.1: con
pesos $c$, $\nabla L_c(w) = Z^\top C(Zw - y)$ ($C = \mathrm{diag}(c)$) sigue en el espacio fila de $Z$,
así que la misma condición KKT vale y el límite no depende de $c$.

*(b) Un ejemplo no conmutativo mínimo.* $G(x) = (x_1, x_2, x_3 + x_1x_2)$ (un difeomorfismo de
$\mathbb R^3$ con una interacción multiplicativa, como en una red de dos capas de una neurona).
Con datos $z_1 = e_1$, $z_2 = e_2$: $V_1 = e_1$, $V_2 = e_2$ son constantes y conmutan. Con datos
$z_1 = e_1$, $z_3 = e_3$: $V_1 = e_1$, $V_3 = (x_2, x_1, 1)$ y $[V_1,V_3] = DV_3\cdot V_1 = e_2 \ne 0$
[DEMOSTRADO-AQUÍ · L2-C42]. En el segundo caso, con $x_0 = 0$, pérdida cuadrática y pesos $(c, 1)$,
$y_1 = \varepsilon a$, $y_3 = \varepsilon b$, el conjunto de interpolantes es
$\{w_1 = \varepsilon a, w_3 = \varepsilon b\}$ y la coordenada libre del límite es
$$w_{2,\infty}(c) = \varepsilon^2 ab\,\frac{c}{1+c} + O(\varepsilon^3)$$
[ARGUMENTO-PARCIAL · L2-C43]. Cálculo: el flujo es $\dot x_1 = -c\,r_1 - r_3x_2$, $\dot x_2 = -r_3x_1$,
$\dot x_3 = -r_3$ con $r_1 = x_1 - \varepsilon a$, $r_3 = x_3 + x_1x_2 - \varepsilon b$. A primer orden,
$x_1 = \varepsilon a(1 - e^{-ct})$ y $r_3 = -\varepsilon b e^{-t}$; entonces
$\dot x_2 = \varepsilon^2ab\,e^{-t}(1-e^{-ct}) + O(\varepsilon^3)$ e integrando,
$x_2(\infty) = \varepsilon^2ab(1 - \tfrac{1}{1+c})$. Falta el control riguroso del resto $O(\varepsilon^3)$
uniforme en $t\in[0,\infty)$: la dirección $x_2$ es neutra (no hay contracción que lo dé gratis). Una
integración numérica de control, hecha fuera del repositorio y no presentada como evidencia (el
protocolo reserva el cálculo numérico a L3), fue consistente con que $w_{2,\infty}$ varía con $c$. Si el
resto se controla, por el Lema P2.1 **ningún potencial** $Q_{x_0}$ explica la selección en esta familia
de pesos, aunque el modelo es un difeomorfismo suave con una sola interacción. Contraste con P2.B: allí
$c_1 = c$, $c_3 = 1$, $DG(0) = I$, $[V_1,V_3] = e_2$, y la parte dependiente de $c$ predicha es
$\tfrac{\varepsilon^2}{2}ab\,\tfrac{c-1}{c+1}$, que coincide con $\varepsilon^2ab\big(\tfrac{c}{1+c} - \tfrac12\big)$.
El ejemplo es una comprobación de la fórmula, no una prueba.

**9. Resultados parciales obtenidos.** L2-C40, L2-C41, L2-C42 (demostrados); L2-C43 (argumento parcial).

**10. Dificultades.** El resto de las expansiones en un sistema con direcciones neutras; la existencia
del límite (con pérdidas de cola exponencial no hay punto límite sino dirección, y el análogo es la
dependencia de la dirección límite respecto de los pesos); en redes no lineales la «$w$» natural es el
vector de valores de la función, de dimensión infinita, y los campos de los datos son los gradientes de
las predicciones, cuyo corchete es un objeto de segundo orden en los parámetros.

**11. Estrategias de demostración o refutación.** Para P2.A: teorema de Frobenius y de Chow–Rashevskii
sobre el álgebra de Lie generada por los $V_i$ para describir el conjunto alcanzable, y la expansión
de P2.B para mostrar que un corchete no nulo da $S > 0$ a segundo orden. Para P2.B: serie de Chen–Fliess
o Magnus del flujo no autónomo, con los residuos a primer orden como controles. Refutación de P2.A:
una parametrización no conmutativa con $S = 0$ (corchetes que caen en el núcleo de $DG$ o se cancelan
en la suma, en línea con la condición $\mathrm{Lie}^{\ge2}\subseteq\ker\partial G$ de Li et al.).

**12. Consecuencias de una respuesta positiva.** Un criterio para decidir si una explicación
variacional del sesgo implícito es siquiera posible, y una fórmula para la parte no variacional que
predice el efecto de la ponderación, el currículo y el orden de los datos sobre la solución alcanzada
(no sólo sobre la velocidad), con signo determinado por qué muestras se ajustan primero.

**13. Consecuencias de una respuesta negativa.** Si hubiera sesgo variacional sin conmutatividad para
pérdidas autónomas, la recíproca de Li et al. sería un fenómeno de las pérdidas dependientes del
tiempo, y el sesgo implícito sería «más variacional» de lo que sugieren las normas refutadas: habría
que buscar potenciales no normados para los escenarios de Razin–Cohen.

**14. Relevancia matemática independiente.** Holonomía de flujos gradiente con varios potenciales,
expansiones de flujos no autónomos guiados por residuos y geometría subriemanniana de sistemas
gradiente.

**15. Relevancia explicativa para el aprendizaje.** Separa dos tipos de selección de soluciones: la
variacional, donde una explicación E4 por un potencial es posible, y la dependiente del camino, donde
la explicación tiene que ser dinámica (orden de ajuste). Reinterpreta la refutación de las normas
(L2-C12) como pregunta sobre corchetes.

**16. Referencias.** Verificadas: `li2022mirror`, `woodworth2020kernel`, `razin2020norms`,
`gunasekar2017implicit`, `arora2019deepmf`, `kunin2021mechanics`, `du2018balanced`,
`marcotte2023conservation`.

**17. Madurez.** M3 para L2-C40–C42; M2 para P2.B (conjetura con un ejemplo no trivial que la
reproduce); M1 para P2.A y P2.C.

### P3. El costo explicativo de la composicionalidad: certificados por capas, cancelaciones y simetrías de interfaz

**1. Título.** Funtorialidad estricta contra solidez: por qué los certificados calculados capa por capa
no pueden ver las cancelaciones, y qué estructura las captura.

**2. Fenómeno o problema de origen.** Las cotas de generalización que se calculan componiendo
cantidades por capa (producto de normas espectrales, `bartlett2017spectral`, Teorema 1.1) crecen con la
profundidad aunque la red generalice. Las preguntas 6–8 del programa preguntan qué aporta la
composicionalidad categórica y si hace falta estructura de dimensión superior. Esta propuesta
convierte ambas preguntas en enunciados demostrables sobre un caso concreto: la constante de Lipschitz,
ingrediente de casi todas las cotas por márgenes.

**3. Motivación matemática.** Una regla «por capas» es un funtor estricto desde la categoría libre de
caminos de capas hacia el monoide $(\mathbb R_{>0},\times)$; la constante de Lipschitz de la función
compuesta es sólo submultiplicativa (un funtor laxo). La diferencia entre ambas es exactamente el
fenómeno de cancelación, y las simetrías de reparametrización de las redes ReLU (2-celdas en el
lenguaje de `cruttwell2022categorical`) explican parte de ella.

**4. Definiciones y estructuras.** $\mathcal L$: un conjunto de capas $\ell:\mathbb R^a\to\mathbb R^b$.
$\mathcal P$: la categoría libre de caminos componibles $p = (\ell_k,\dots,\ell_1)$, con evaluación
$F(p) = \ell_k\circ\dots\circ\ell_1$. $\mathrm{Lip}(f)$: constante de Lipschitz euclídea. Un *certificado*
es $C:\mathrm{Mor}(\mathcal P)\to[0,\infty]$, *sólido* si $C(p) \ge \mathrm{Lip}(F(p))$; es *por capas* si
$C(p) = \prod_i c(\ell_i)$ para una función $c$ en las capas (equivalentemente, un funtor monoidal
estricto $\mathcal P \to (\mathbb R_{\ge0},\times)$). *Razón de cancelación:*
$\kappa(p) = \prod_i\mathrm{Lip}(\ell_i)/\mathrm{Lip}(F(p))$. Para una red ReLU de dos capas
$f_W(x) = W_2\sigma(W_1x)$ con $W = (W_2, W_1)$ y $\sigma$ coordenada a coordenada, y $D$ diagonal con
entradas positivas, la *simetría de interfaz* es $\alpha_D(W_2, W_1) = (W_2D^{-1}, DW_1)$.

**5. Hipótesis.** Ninguna adicional para los enunciados demostrados.

**6. Preguntas, resultados y conjeturas.**

*Proposición P3.1.* Si $C$ es sólido y por capas, entonces $C(p)/\mathrm{Lip}(F(p)) \ge \kappa(p)$ para todo
camino. Si $\mathcal L$ contiene una matriz invertible $A$ y su inversa, con
$\mathrm{cond}(A) = \lVert A\rVert\lVert A^{-1}\rVert > 1$, el camino $p_k = (A^{-1},A,\dots,A^{-1},A)$ de
longitud $2k$ evalúa a la identidad y $C(p_k) \ge \mathrm{cond}(A)^k$: la sobreestimación crece
exponencialmente con la profundidad para la función más simple [DEMOSTRADO-AQUÍ · L2-C50].
*Demostración.* La solidez aplicada a caminos de longitud uno da $c(\ell)\ge\mathrm{Lip}(\ell)$; se
multiplica. Para $p_k$, $F(p_k) = \mathrm{id}$, $\mathrm{Lip} = 1$ y
$C(p_k)\ge(\lVert A\rVert\lVert A^{-1}\rVert)^k$. ∎

*Proposición P3.2.* Sea $\mathcal M$ una categoría de aplicaciones Lipschitz que contiene una matriz
invertible $A$ con $\mathrm{cond}(A)>1$ y su inversa. No existe un funtor
$\hat C:\mathcal M\to(\mathbb R_{>0},\times)$ con $\hat C(f)\ge\mathrm{Lip}(f)$ para todo $f$
[DEMOSTRADO-AQUÍ · L2-C51].
*Demostración.* $1 = \hat C(\mathrm{id}) = \hat C(A^{-1})\hat C(A) \ge \lVert A^{-1}\rVert\lVert A\rVert > 1$. ∎

Juntas: un certificado sólido y estrictamente composicional sólo puede vivir en la *sintaxis* (los
caminos de capas), y entonces paga la razón de cancelación; sobre la *semántica* (la función) la
composicionalidad sólo puede ser laxa ($\mathrm{Lip}(g\circ f)\le\mathrm{Lip}(g)\mathrm{Lip}(f)$), y
la laxitud es justamente lo que una explicación de la generalización en profundidad tendría que
controlar.

*Proposición P3.3 (simetrías de interfaz).* (a) $f_{\alpha_D(W)} = f_W$ para toda $D$ diagonal
positiva. (b) La transformación de la primera capa $W_1\mapsto DW_1$ cambia la función de esa capa
($x\mapsto\sigma(DW_1x) = D\sigma(W_1x)$) salvo que $D = I$ o $\sigma(W_1\cdot)\equiv 0$: el grupo de
simetrías de la red compuesta contiene simetrías que no provienen de simetrías de sus capas. (c) Si
$C$ es sólido para cada parámetro, $C^\sharp(W) = \inf_D C(\alpha_D(W))$ es sólido e invariante por
simetrías de interfaz. (d) Ejemplo: $W_1 = \mathrm{diag}(M,1)$, $W_2 = \mathrm{diag}(1/M,1)$, $M\ge1$, de
$\mathbb R^2$ a $\mathbb R^2$; $f_W = \sigma$, $\mathrm{Lip}(f_W) = 1$,
$\lVert W_2\rVert\lVert W_1\rVert = M$ y con $D = \mathrm{diag}(1/M,1)$ el producto vale $1$
[DEMOSTRADO-AQUÍ · L2-C52].
*Demostración.* (a) Homogeneidad positiva: $\sigma(Dz) = D\sigma(z)$ para $D$ diagonal positiva, luego
$W_2D^{-1}\sigma(DW_1x) = W_2\sigma(W_1x)$. (b) Inmediato de la misma identidad. (c) Para cada $D$,
$C(\alpha_D(W))\ge\mathrm{Lip}(f_{\alpha_D(W)}) = \mathrm{Lip}(f_W)$; se toma ínfimo; la invariancia
sale de que las $\alpha_D$ forman un grupo ($\alpha_D\alpha_{D'} = \alpha_{DD'}$). (d) Cálculo directo:
$f_W(x) = (\sigma(Mx_1)/M, \sigma(x_2)) = \sigma(x)$, $\lVert\mathrm{diag}(M,1)\rVert = M$,
$\lVert\mathrm{diag}(1/M,1)\rVert = 1$, y $DW_1 = W_2D^{-1} = I$. ∎

*Ejemplo P3.4 (cancelación por signo).* $W_1 = (1,1)^\top$, $W_2 = (1,-1)$: $f_W\equiv 0$, de modo que
$\mathrm{Lip}(f_W) = 0$, pero
$\inf_{d_1,d_2>0}\lVert(1/d_1,-1/d_2)\rVert\,\lVert(d_1,d_2)\rVert \ge 1 + 1 = 2$ por Cauchy–Schwarz
(con igualdad en $d_1 = d_2$). Las simetrías de interfaz eliminan las cancelaciones de *escala*, no las
de *signo* [DEMOSTRADO-AQUÍ · L2-C53].

*Hecho conocido.* Para grafos por capas, el regularizador inducido por la norma de caminos coincide con
el inducido por el producto por capas de normas por unidad, y la prueba balancea los pesos por
reescalamiento (`neyshabur2015norm`, Teorema 5 y Ap. C.1): la norma de caminos es la versión
«simetrizada por interfaz» del producto por capas [ESTABLECIDO · L2-C54].

*Proposición P3.5 (lectura en Para).* En `Para(C)`, una reparametrización de $(P,f):A\to B$ por
$\alpha:Q\to P$ es una 2-celda $(Q, f\circ(\alpha\times 1))\Rightarrow(P,f)$
(`cruttwell2022categorical`, Def. 2.3). Llamemos *simetría* a una 2-celda con $Q = P$ y
$f\circ(\alpha\times 1) = f$. Entonces $\alpha_D = \alpha_{2,D}\times\alpha_{1,D}$ es una simetría de la
composición $(P_2\times P_1, g\circ(1\times f))$ cuyos factores no son simetrías de los componentes: las
simetrías de un compuesto no se generan con las de sus partes [DEMOSTRADO-AQUÍ · L2-C55].
*Demostración.* Es la Proposición P3.3(a)–(b) escrita en la notación de Para. ∎

*Evaluación del aporte categórico.* Para 2-celdas *invertibles* que preservan la función, un
certificado invariante por 2-celdas es exactamente una función sobre el espacio de órbitas
$\Theta/G$ del grupo de simetrías; la estructura 2-categórica registra *de dónde* viene cada simetría
(componente o interfaz) pero no agrega contenido explicativo más allá de la geometría clásica de
órbitas [ARGUMENTO-PARCIAL · L2-C56]. Falta: examinar 2-celdas no invertibles (inclusiones de
parámetros, poda, optimizadores como reparametrizaciones, `cruttwell2022categorical` §3.4), donde el
cociente no está disponible y la 2-estructura podría sí aportar.

*Conjetura P3.A.* En redes ReLU profundas entrenadas, la razón de cancelación de escala
$\prod_i\lVert W_i\rVert\big/\inf_{D_1,\dots,D_{L-1}}\prod_i\lVert D_iW_iD_{i-1}^{-1}\rVert$ crece con
la profundidad, y después del ínfimo queda una razón residual (por signos, como en P3.4) que también
crece; en consecuencia, tanto las cotas por producto de normas como las de norma de caminos son flojas
por factores que crecen con la profundidad [CONJETURA · L2-C57]. Es empírica y se contrasta midiendo
las tres cantidades.

*Pregunta P3.B (formalizada como conjetura).* Una regla composicional *decorada* asigna a cada
interfaz un dato $\delta_i$ de dimensión $r$ y compone laxamente. Con $\delta_i$ igual al producto
parcial de matrices en una región lineal fija ($r = h\times d$), el certificado es exacto en esa región.
Conjetura: para redes ReLU de ancho $h$, toda regla sólida decorada con $r = o(h)$ tiene razón de
cancelación no acotada en la profundidad sobre redes que computan la identidad
[CONJETURA · L2-C58]. Para $r = 1$ (sin decoración efectiva) es la Proposición P3.1.

**7. Resultados existentes relacionados.** `bartlett2017spectral` (Teorema 1.1); `neyshabur2015norm`
(Teorema 5); `dinh2017sharp` (la misma simetría de reescalamiento destruye la invariancia de la
agudeza); `du2018balanced` y `kunin2021mechanics` (la misma simetría da leyes de conservación del flujo);
`fong2019backprop` y `cruttwell2022categorical` (marcos composicionales para el aprendizaje por
gradiente).

**8. Ejemplos y contraejemplos.** Los de P3.1 (identidad mal condicionada), P3.3(d) (cancelación de
escala resuelta por la simetría de interfaz) y P3.4 (cancelación de signo no resuelta).

**9. Resultados parciales obtenidos.** L2-C50 a L2-C53 y L2-C55 (demostrados); L2-C56 (argumento
parcial).

**10. Dificultades.** La constante de Lipschitz global no es la cantidad que entra en las mejores cotas
(se usan constantes en los datos, márgenes, normas relativas a una referencia); los enunciados de
arriba son para la versión global, y su traducción a constantes restringidas a la muestra exige otra
noción de solidez. Calcular el ínfimo sobre la órbita en redes profundas es un problema no convexo en
las $D_i$ (en escala logarítmica es convexo para normas por unidad, lo que sugiere tratabilidad).

**11. Estrategias de demostración o refutación.** Para P3.B: argumentos de rango (una decoración de
dimensión $r$ no puede distinguir productos parciales cuya información relevante tiene rango mayor) y
construcciones de identidades con cancelaciones en $h$ direcciones independientes. Para P3.A:
medición directa en redes entrenadas de distintas profundidades.

**12. Consecuencias de una respuesta positiva.** Una cota inferior a lo que puede lograr *cualquier*
explicación composicional de la generalización en profundidad, y una medida (la dimensión de
decoración necesaria) de cuánta información no local hace falta. Para el programa: un enunciado
preciso de lo que la composicionalidad categórica no puede dar sin decoraciones.

**13. Consecuencias de una respuesta negativa.** Si bastan decoraciones pequeñas, existe una teoría
composicional (laxa, decorada) de certificados que no pierde por profundidad: sería un aporte concreto
de la mirada composicional.

**14. Relevancia matemática independiente.** Funtores laxos hacia monoides ordenados y su defecto de
estrictez; geometría del espacio de órbitas de las simetrías de interfaz; complejidad de comunicación
de productos de matrices (la decoración como mensaje entre capas).

**15. Relevancia explicativa para el aprendizaje.** Ubica con precisión dónde se pierde la
explicación de la generalización en profundidad: en la laxitud de la composición, no en la falta de
lenguaje composicional. Responde de forma acotada a las preguntas 6–8 (ver §«Respuestas»).

**16. Referencias.** Verificadas: `bartlett2017spectral`, `neyshabur2015norm`, `dinh2017sharp`,
`du2018balanced`, `kunin2021mechanics`, `fong2019backprop`, `cruttwell2022categorical`.

**17. Madurez.** M3 para L2-C50–C55; M1 para P3.A y P3.B.

### P4. El exponente de escala de datos como medida del acoplamiento entre frecuencia y dificultad

**1. Título.** Exponentes de leyes de escala, umbrales por subtarea y complejidad de salto: qué
intervenciones cambian el exponente y cuáles sólo lo desplazan.

**2. Fenómeno o problema de origen.** Las leyes de escala (L2-C21) se describen con exponentes, pero
no está claro qué propiedad del escenario fija el exponente; a la vez, U3 (L2-C26) dice que la
dificultad de aprender una subtarea por gradiente depende de su exponente de salto y de la dimensión.

**3. Motivación matemática.** El modelo de cuantos (`michaud2023quantization`, §2) deduce
$\alpha_D = \alpha/(\alpha+1)$ suponiendo un umbral de muestras $\tau$ *igual para todas* las
subtareas. Si los umbrales vienen de la complejidad de salto, son heterogéneos y dependen de $d$. La
pregunta es cuánto de esa heterogeneidad llega al exponente.

**4. Definiciones y estructuras.** Cuantos $k = 1,2,\dots$ con frecuencias
$p_k = k^{-(\alpha+1)}/\zeta(\alpha+1)$, $\alpha>0$; umbrales $\tau_k>0$; con $D$ muestras el cuanto
$k$ está aprendido si y sólo si $Dp_k\ge\tau_k$; exceso de pérdida
$\mathcal E(D) = b\sum_{k\ \text{no aprendido}}p_k$ con $b>0$ (muestras «monogénicas», como en la fuente).

**5. Hipótesis.** (H-ind) Independencia: aprender un cuanto no cambia el umbral de otro. (H-umb) La
regla de umbral anterior.

**6. Resultados y conjeturas.**

*Hecho conocido.* Con $\tau_k\equiv\tau$, el modelo de cuantos da $\alpha_N = \alpha$ y
$\alpha_D = \alpha/(\alpha+1)$ en datos multiépoca, y la fuente reporta que las relaciones medidas entre
exponentes no coinciden exactamente con las predichas (`michaud2023quantization`, §2 y apéndice de
comparación empírica) [ESTABLECIDO · L2-C60].

*Proposición P4.1.* (i) Si $\tau_-\le\tau_k\le\tau_+$ para todo $k$, entonces
$\mathcal E(D) = \Theta(D^{-\alpha/(\alpha+1)})$. (ii) Si $\tau_-k^\beta\le\tau_k\le\tau_+k^\beta$ con
$\beta\ge0$, entonces $\mathcal E(D) = \Theta(D^{-\alpha/(\alpha+1+\beta)})$. (iii) Si $\tau_k = \tau\,u_k$
con $u_k$ fijo, $\mathcal E$ depende de $(D,\tau)$ sólo a través de $D/\tau$. Las constantes de
$\Theta$ dependen de $\alpha$, $\beta$, $b$, $\tau_\pm$ [DEMOSTRADO-AQUÍ · L2-C61].
*Demostración.* Para $K\ge1$,
$\frac{(K+1)^{-\alpha}}{\alpha} = \int_{K+1}^\infty x^{-(\alpha+1)}dx \le \sum_{k>K}k^{-(\alpha+1)} \le \int_K^\infty x^{-(\alpha+1)}dx = \frac{K^{-\alpha}}{\alpha}$.
(ii) contiene a (i) con $\beta = 0$. La condición $Dp_k\ge\tau_+k^\beta$ equivale a
$k\le K_+ := (D/(\zeta\tau_+))^{1/(\alpha+1+\beta)}$ y $Dp_k\ge\tau_-k^\beta$ a
$k\le K_- := (D/(\zeta\tau_-))^{1/(\alpha+1+\beta)}$, con $\zeta = \zeta(\alpha+1)$. Luego todo
$k\le K_+$ está aprendido y todo $k>K_-$ no lo está, de modo que
$\tfrac{b}{\zeta}\sum_{k>\lfloor K_-\rfloor}k^{-(\alpha+1)}\le\mathcal E(D)\le\tfrac{b}{\zeta}\sum_{k>\lfloor K_+\rfloor}k^{-(\alpha+1)}$,
y ambas cotas son $\Theta(D^{-\alpha/(\alpha+1+\beta)})$ por la desigualdad integral (para $D$ grande,
$\lfloor K_\pm\rfloor\ge1$). (iii) La condición $Dp_k\ge\tau u_k$ es $(D/\tau)p_k\ge u_k$. ∎

*Hecho conocido.* Para SGD en línea sobre redes de dos capas con datos isotrópicos, la complejidad de
muestras de aprender una función de salto $\mathrm{Leap}$ es $\tilde\Theta(d^{\max(\mathrm{Leap}-1,1)})$
(probado para una clase de funciones con datos gaussianos), y se conjetura
$\tilde\Theta(d^{\max(\mathrm{Leap}/2,1)})$ para minimización del riesgo empírico con muestras reusadas
(`abbe2023leap`, resumen y discusión de SGD en línea frente a ERM) [ESTABLECIDO · L2-C62].

*Hipótesis de trabajo P4.H.* En la tarea *multitask sparse parity* (`michaud2023quantization`, §3) con
entrenamiento multiépoca, si el cuanto $k$ es una paridad de $\ell_k$ bits entre $d$, entonces
$\tau_k\asymp d^{\max(\ell_k/2,1)}$ salvo factores logarítmicos, y vale H-ind
[HIPÓTESIS-DE-TRABAJO · L2-C63].

*Conjetura P4.A (colapso e invariancia del exponente).* Bajo P4.H con $\ell_k\equiv\ell$, las curvas
$\mathcal E(D)$ para distintos $d$ colapsan al graficarlas contra $D/d^{\max(\ell/2,1)}$, y el exponente
es $\alpha/(\alpha+1)$ independiente de $d$ y de $\ell$ [CONJETURA · L2-C64]. Se sigue de P4.1(i) y
(iii) si P4.H vale; lo conjetural es P4.H.

*Conjetura P4.B (el exponente mide el acoplamiento).* Si la dificultad se acopla al rango, por ejemplo
$\ell_k = 2\lceil\gamma\log_dk\rceil$ (subtareas más raras con paridades más largas), entonces
$\tau_k\asymp k^\gamma$ salvo un factor acotado y el exponente pasa a ser $\alpha/(\alpha+1+\gamma)$
[CONJETURA · L2-C65]. Con P4.H es P4.1(ii) ($d^{\lceil\gamma\log_dk\rceil}\in[k^\gamma, d\,k^\gamma]$).
Moraleja: las intervenciones que cambian la dificultad *uniformemente* (dimensión, cambios de
arquitectura que afectan igual a todas las subtareas) desplazan la curva sin cambiar el exponente; sólo
cambian el exponente las que alteran la relación entre frecuencia y dificultad.

**7. Resultados existentes relacionados.** `michaud2023quantization` (§2–3); `abbe2023leap`,
`abbe2022staircase`, `benarous2021online` (umbrales por exponente); `bahri2021explaining` y
`maloney2022solvable` (exponentes espectrales en el régimen de núcleo: otra fuente de exponentes, que
P4 no cubre).

**8. Ejemplos y contraejemplos.** Ejemplo: umbrales uniformes (Michaud). Contraejemplo a la
invariancia sin H-ind: si los cuantos comparten bits en escalera (la paridad $k+1$ extiende la $k$), el
umbral del cuanto $k+1$ cae una vez aprendido el $k$ (`abbe2022staircase`), la regla de umbral deja de
ser independiente y el exponente puede ser mayor que $\alpha/(\alpha+1)$; P4.1 no se aplica.

**9. Resultados parciales obtenidos.** L2-C61 (demostrado, dentro del modelo).

**10. Dificultades.** H-ind es fuerte; el modelo de umbral duro ignora el aprendizaje parcial; la
conjetura ERM de la fuente no está probada; en lenguaje natural no hay una noción operativa de
«salto» de una subtarea.

**11. Estrategias de demostración o refutación.** Experimento sintético directo (multitask sparse
parity variando $d$ y $\ell$): lo debería hacer quien tenga mandato de cálculo numérico; L2 no lo
corre. Teórico: probar P4.H en el modelo de dos capas de `abbe2023leap` con mezcla de subtareas y
frecuencias desiguales, controlando la interacción entre subtareas.

**12. Consecuencias de una respuesta positiva.** Un diccionario entre el exponente de escala y la ley
conjunta frecuencia–dificultad de los datos, con predicciones contrafácticas: qué intervenciones
deberían dejar fijo el exponente.

**13. Consecuencias de una respuesta negativa.** Si el exponente depende de $d$ con $\ell$ uniforme, la
independencia de los cuantos falla aun en la tarea sintética diseñada para cumplirla, y el modelo de
cuantos no es la explicación del exponente siquiera allí.

**14. Relevancia matemática independiente.** Baja: la Proposición P4.1 es elemental. El interés está en
la combinación de dos teorías independientes.

**15. Relevancia explicativa para el aprendizaje.** Desplaza la pregunta «¿por qué ese exponente?» a
una propiedad medible de los datos (cómo se acoplan frecuencia y dificultad), en línea con la regresión
explicativa de §2.3: el exponente no es propiedad de la arquitectura sola.

**16. Referencias.** Verificadas: `michaud2023quantization`, `abbe2023leap`, `abbe2022staircase`,
`benarous2021online`, `bahri2021explaining`, `maloney2022solvable`.

**17. Madurez.** M3 para L2-C61 (dentro del modelo); M1 para P4.A y P4.B (dependen de P4.H).

## Respuestas provisionales a las preguntas de partida

Breves, y sólo en lo que este informe sostiene.

1. *Modelización contra explicación.* La escalera E0–E4 (L2-C01) y la observación de que predecir el
   riesgo está resuelto por una muestra reservada (L2-C02): explicar es factorizar el fenómeno por un
   estadístico estructural que siga intervenciones y venga de un mecanismo.
2. *Fenómenos que piden explicación más profunda.* Las filas «abierto» y «parcial» de §1.8 (L2-C23):
   aprendizaje de rasgos en redes profundas con datos reales, selección de soluciones donde fallan las
   normas, transferencia, emergencia de representaciones y el origen de los exponentes de escala.
3. *Estructuras que permiten abordarlos.* Las que aparecen en los resultados de este informe son
   clásicas: teoría espectral de operadores (U1), geometría de flujos y álgebras de Lie de campos (U2,
   P2), análisis armónico en el hipercubo y consultas estadísticas (U3), el semigrupo del calor (P1) y
   funtores laxos hacia monoides ordenados (P3).
4. *Por qué ciertas arquitecturas aprenden.* Sin fijar algoritmo, inicialización, precisión y ruido la
   pregunta está mal planteada (§1.6, L2-C19); con eso fijado, U3 da respuestas en datos sintéticos.
5. *Relaciones entre arquitectura, parametrización, dinámica, datos y generalización.* P1 relaciona
   algoritmo y etiquetas (afinidad), P2 parametrización y dinámica (corchetes y orden de ajuste), P4
   datos y exponentes (acoplamiento frecuencia–dificultad); §2.3 explica por qué los datos terminan
   cargando con la explicación (L2-C27).
6. *Qué aporta la teoría de categorías.* En este mapa, un lenguaje preciso para distinguir composición
   estricta (sintáctica) y laxa (semántica) y para registrar el origen de las simetrías (componente o
   interfaz). Los obstáculos explicativos encontrados —cancelaciones, dependencia de la distribución,
   sesgo no variacional— son justamente lo que no es estrictamente composicional o lo que depende de
   los datos; no encontré una consecuencia nueva, sobre estos fenómenos, que se obtenga sólo con el
   lenguaje categórico [ARGUMENTO-PARCIAL · L2-C80]. Falta: examinar 2-celdas no invertibles (L2-C56) y
   marcos categóricos que incorporen la distribución de datos, que no revisé.
7. *Estructura categórica mínima.* Para lo que P3 trata: una categoría con una norma laxa (enriquecida
   en el monoide ordenado de los reales no negativos con el producto) y la acción de un grupoide de
   simetrías sobre los parámetros (L2-C52, L2-C55, L2-C56).
8. *Fenómenos genuinamente superiores.* Ninguno de los fenómenos del mapa exigió estructura más allá de
   2-celdas invertibles (grupoides de simetría); la estructura superior importaría si importaran
   «simetrías entre simetrías» (redundancias de la propia acción), y no encontré un fenómeno de
   aprendizaje donde eso ocurra [INTUICIÓN · L2-C81].
9. *Propiedades deducibles o predecibles.* Las predicciones contrafácticas P1.C (pendiente sin
   etiquetas), P2.B (signo y tamaño de la sensibilidad a la ponderación) y P4.A–B (qué intervenciones
   cambian un exponente).
10. *Preguntas que se dejan de formular.* Qué hipótesis sobre los datos pueden certificarse sin
    etiquetas (§2.3); cuál es la parte no variacional del sesgo implícito (P2); qué fija un exponente de
    escala y qué sólo lo desplaza (P4); dónde termina, de hecho, el régimen lineal en las etiquetas (P1)
    [HIPÓTESIS-DE-TRABAJO · L2-C82].

## Evaluación de las propuestas

Escala: baja / media / alta / no evaluable. Cada celda: nivel y una línea de justificación. Sin puntaje
global.

| Propuesta | Novedad potencial | Profundidad | Solidez | Generalización | Fertilidad | Capacidad explicativa | Capacidad predictiva | Independencia respecto de GAIA | Viabilidad |
|---|---|---|---|---|---|---|---|---|---|
| P1. Curva de respuesta al ruido | media — no encontré el uso de la afinidad en la varianza como prueba de régimen, pero no hice búsqueda sistemática y las herramientas (Stein, calor) son clásicas | media — la recíproca toca la rigidez de funciones biarmónicas | alta — el núcleo (P1.1–P1.4) está demostrado y las conjeturas están separadas | media — regresión con pérdida cuadrática; clasificación y entropía cruzada quedan fuera | alta — abre pruebas empíricas baratas y una pregunta analítica precisa | media — delimita el dominio de U1 pero no explica el régimen rico | alta — predice la pendiente sin etiquetas (P1.C) y la forma de la curva en ambos regímenes | alta — no usa nada de GAIA | alta — experimentos de pocas corridas; P1.A parece abordable |
| P2. Sesgo implícito variacional | media — Li et al. cubren lo esencial para pérdidas dependientes del tiempo; lo propio es la ponderación y la fórmula de segundo orden | alta — holonomía y expansiones de flujos no autónomos | media — el ejemplo central tiene el resto sin controlar | media — modelos lineales en w = G(x); redes no lineales piden dimensión infinita | alta — conecta corchetes, currículo, orden de datos y fallas de las normas | alta — separa selección variacional de selección dependiente del camino | media — signo y tamaño de la sensibilidad a la ponderación a segundo orden, si P2.B vale | alta — no usa nada de GAIA | media — el resto riguroso es estándar pero no inmediato; P2.A es difícil |
| P3. Certificados composicionales | baja — cancelaciones y norma de caminos son conocidas; lo propio es la formulación funtorial y las simetrías de interfaz | media — conecta funtores laxos, órbitas y cotas por márgenes | alta — resultados elementales y completos | media — constante de Lipschitz global; falta la versión restringida a los datos | media — P3.B es una pregunta precisa con varias rutas | media — ubica dónde se pierde la explicación en profundidad | baja — P3.A es empírica y cualitativa | alta — dialoga con marcos composicionales (Para) sin depender de GAIA | alta — P3.A es una medición directa; P3.B media |
| P4. Exponentes de escala | baja — combinación directa de dos teorías existentes | baja — la proposición es elemental | media — demostrado dentro del modelo; todo depende de P4.H | baja — tarea sintética específica | media — conecta U3 con leyes de escala | media — traslada el exponente a una propiedad medible de los datos | alta — predicciones nítidas y falsables (colapso, invariancia, cambio de exponente) | alta — no usa nada de GAIA | alta — un experimento sintético estándar |

## Abandonado y negativo

1. **Explicar la selección de soluciones por una norma.** Resultado negativo establecido (L2-C12). No se
   insiste: P2 reemplaza la pregunta «¿qué norma?» por «¿existe algún potencial?».
2. **Recíproca de P1 por un teorema de Liouville.** La primera idea fue usar un teorema de tipo Liouville
   para funciones poliarmónicas no negativas aplicado a $g$. Se abandonó por dos motivos: no verifiqué el
   enunciado que recordaba, y el contraejemplo del oráculo (L2-C34) muestra que el objeto equivocado es
   $g$ (ahí $g$ es cuadrática y la curva afín, pero la regla no es afín). La Proposición P1.4 trabaja con
   las predicciones, no con la pérdida.
3. **Dependencia del camino por entrenamiento secuencial.** Para P2 probé primero comparar «ajustar la
   muestra 1 y después la 2» contra el orden inverso. En el ejemplo de P2(b) la segunda fase rompe el
   ajuste de la primera ($x_1$ se mueve), así que no se comparan interpolantes del mismo conjunto. Se
   reemplazó por la ponderación, que conserva $I_y$ (Lema P2.1).
4. **Invariancia del exponente sin independencia.** P4.1 no se extiende a cuantos que comparten
   estructura en escalera: el umbral del cuanto siguiente cae al aprender el anterior y el exponente
   puede aumentar [ARGUMENTO-PARCIAL · L2-C70]. Falta calcular el exponente en un modelo de escalera
   con frecuencias zipfianas.
5. **Planitud en el espacio de órbitas.** La objeción de Dinh et al. (L2-C13) usa reescalamientos que
   son simetrías de interfaz (P3.3); una agudeza definida sobre el espacio de órbitas (o con una métrica
   invariante por esas simetrías) la esquivaría [INTUICIÓN · L2-C71]. No la desarrollé ni revisé la
   literatura de medidas de agudeza invariantes por escala, así que queda como pista sin propuesta.
6. **Enriquecimiento 2-categórico como explicación.** Para simetrías invertibles se reduce a geometría
   de órbitas (L2-C56). Se conserva como resultado negativo parcial.
7. **Una propuesta sobre transferencia.** La intenté y la abandoné: no logré formular una pregunta precisa
   con algún resultado parcial demostrable; el estado del tema queda en L2-C22.
8. **Teoría del cuello de botella de información.** No la examiné; no se cita ni se evalúa.
