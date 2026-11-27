# L2 — Informe independiente (Fase II)

- Rol: L2 — Fundamentos matemáticos del aprendizaje
- Agente / modelo / esfuerzo: claude-code / claude-opus-5-5 / esfuerzo por defecto (no fijado por la coordinadora)
- Commit base: `43d89e211bf16d66c8bcf62c95a628a05dbea226` (tag `inv/prog-01-fase1-base`)
- Registro: claims en `CLAIMS.toml` (L2-C01, …), referencias en `REFERENCIAS.toml` (vista: `FUENTES.md`), avance en `CHECKPOINT.toml`.

Convenciones. Cada afirmación sustantiva lleva su etiqueta y su id: «[ESTABLECIDO · L2-C04]». Las
referencias se citan por clave (`zhang2017rethinking`); su estado (verificada / pendiente) está en
`FUENTES.md`. Cuando un claim `[ESTABLECIDO]` se apoya sólo en una referencia pendiente, se dice
explícitamente. Las demostraciones marcadas `[DEMOSTRADO-AQUÍ]` están completas en el texto; varias
reproducen resultados conocidos (se indica cuál) y no se atribuye originalidad a ninguna.

## Resumen

*(Se completa en B5.)*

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

## Mapa del terreno

### 1.1 Generalización

**Hechos que delimitan el problema.**

- Las redes profundas estándar ajustan etiquetas aleatorias de CIFAR-10 hasta error de entrenamiento
  nulo con las mismas arquitecturas e hiperparámetros con que generalizan; la regularización explícita
  no es necesaria ni suficiente para generalizar; y una red ReLU de dos capas con $2n+d$ pesos realiza
  cualquier etiquetado de $n$ puntos en $\mathbb R^d$ (`zhang2017rethinking`, §1–2, Teorema 1)
  [ESTABLECIDO · L2-C04].
- Hay escenarios sobreparametrizados (clasificadores lineales con ruido de alta dimensión y redes
  entrenadas por SGD) en los que el error de generalización es $\le \varepsilon$ pero **cualquier** cota de
  convergencia uniforme bilateral, incluso restringida a las hipótesis que el algoritmo efectivamente
  produce con probabilidad alta, es $\ge 1-\varepsilon$ (`nagarajan2019uniform`, Teorema 3.1)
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
  contraejemplo de Razin–Cohen: en su escenario la solución alcanzada tiene norma no acotada mientras
  existen soluciones de norma acotada, de modo que ninguna norma la selecciona.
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
índice único, el número de muestras de SGD en línea es, salvo factores logarítmicos, del orden de $d$, $d$ o
$d^{k^*-1}$ según el exponente de información $k^*$ sea 1, 2 o $\ge 3$ (el umbral es lineal, casi lineal
o polinomial) (`benarous2021online`, Teorema 1.3); para funciones
dispersas sobre el hipercubo, la propiedad de «escalera fusionada» es necesaria y casi suficiente para
SGD en dos capas (`abbe2022staircase`), y la «complejidad de salto» conjetura tiempo
$\tilde\Theta(d^{\max(\mathrm{Leap},2)})$, probado para una clase con datos gaussianos (`abbe2023leap`)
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

*(B2–B3.)*

## Evaluación de las propuestas

*(B4.)*

## Abandonado y negativo

*(B4.)*
