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
ubicaciones citadas (56 referencias verificadas, 4 pendientes).

**Qué se encontró.** (1) Las explicaciones satisfactorias existen, pero en clases acotadas: modelos
lineales y de núcleo, redes diagonales u homogéneas, redes de dos capas con datos isotrópicos
sintéticos (§1.8). (2) Tres principios unifican fenómenos distintos: el régimen de suavizador lineal
(U1), la cadena simetría–conservación–sesgo implícito (U2) y la aprendibilidad relativa a una clase de
algoritmos (U3) (§2.1). (3) Las limitaciones son de fondo: ninguna cota que dependa sólo de la
arquitectura y del tamaño de muestra puede explicar la generalización en régimen interpolante: sobre
una clase que pulveriza $2n$ puntos, toda cota de la brecha esperada de un algoritmo interpolante que
valga para todas las distribuciones es $\ge 1/4$ (Lema 0.1, demostrado), y toda explicación satisfactoria traslada la carga a hipótesis sobre los datos que
ninguna teoría justifica (§2.3). (4) Cuatro propuestas con resultados parciales demostrados: P1, una
sonda de caja negra del régimen lineal en las etiquetas (la curva riesgo–varianza del ruido es afín para
reglas afines, con pendiente calculable sin etiquetas; recíproca parcial y contraejemplo de la ingenua);
P2, un criterio para saber si el sesgo implícito admite *algún* potencial (sensibilidad a la ponderación
de las muestras) y un ejemplo no conmutativo donde, si se prueban la existencia del
límite interpolante y una cota del resto integrable en el tiempo, no lo admite (sin esas dos piezas,
L2-C43 sigue parcial), con una fórmula conjetural «corchete de Lie × orden de ajuste»; P3, la incompatibilidad entre certificados estrictamente composicionales y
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
por $f$, entonces $\mathbb E_{S \sim D_f^n}[L_{D_f}(A(S))] \ge 1/4$ (cota del *riesgo* esperado, para
cualquier algoritmo). Si además $A$ interpola (error de entrenamiento nulo en toda muestra), la
*brecha* esperada $\mathbb E_S[L_{D_f}(A(S)) - L_S(A(S))]$ es $\ge 1/4$; y cualquier cota $B(H,n)$ de la
brecha esperada de los algoritmos interpolantes que dependa sólo de $(H, n)$ y valga para todas las
distribuciones es $\ge 1/4$ [DEMOSTRADO-AQUÍ · L2-C03]. La hipótesis de interpolación es necesaria para
la parte sobre la brecha: un predictor fijo, independiente de la muestra, tiene brecha esperada nula.

*Demostración.* Elegimos $f$ uniformemente entre los $2^{2n}$ etiquetados. Fijada la sucesión de
puntos $x_1,\dots,x_n$ de la muestra, el conjunto $U$ de puntos no vistos tiene $|U| \ge n$, y para
$x \in U$ el valor $f(x)$ es independiente de $(S, A(S))$ (incluida la aleatoriedad interna de $A$), de
modo que $\Pr[A(S)(x) \ne f(x)] = 1/2$. Entonces
$\mathbb E_f \mathbb E_S L_{D_f}(A(S)) \ge \mathbb E \big[\tfrac{1}{2n}\sum_{x\in U} \tfrac12\big] \ge \tfrac14$,
y algún $f$ alcanza al menos el promedio. Si $A$ interpola, el riesgo empírico es $0$ y la brecha es el
riesgo, de modo que la brecha esperada en $D_f$ es $\ge 1/4$. Una cota $B(H,n)$ de la brecha esperada de
algoritmos interpolantes, válida para toda distribución, debe valer para $D_f$, luego $B(H,n) \ge 1/4$. ∎

Es una reformulación del teorema *No-Free-Lunch* (`shalev2014understanding`, Teorema 5.1, referencia
pendiente; la demostración de arriba es completa y no depende de ella). Su relevancia aquí: al
aplicarlo hay que comprobar por separado sus dos hipótesis. *Pulverizar $2n$ puntos* es una propiedad
de la clase: por la construcción explícita de L2-C04, una red ReLU de dos capas con $4n+d$ pesos realiza
cualquier etiquetado de $2n$ puntos en $\mathbb R^d$. *Interpolar* es una propiedad del algoritmo sobre
cada muestra concreta de $n$ pares: los experimentos de L2-C04 muestran que el entrenamiento estándar
ajusta las $n$ etiquetas de la muestra, incluso aleatorias, pero eso es evidencia empírica y no un
teorema sobre el algoritmo. En la medida en que ambas valgan, **ninguna cota de la brecha que dependa
sólo de la arquitectura y de $n$ puede explicar la generalización en ese régimen**: tiene que usar $D$,
la muestra o el algoritmo. Esto es lo que vuelve inevitable la «regresión explicativa» de §2.3.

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
- Optimizando directamente una cota PAC-Bayes sobre una red *estocástica* se obtiene un certificado
  numérico no vacío en una variante binaria de MNIST (`dziugaite2017nonvacuous`, resumen e
  introducción). El certificado vale para la red estocástica, no para la red entrenada
  [ESTABLECIDO · L2-C06].
- Las cotas por compresión se aplican a la red *comprimida*, no a la entrenada, y en la evaluación de
  `arora2018compression` (§6) resultan mucho menores que las cotas previas basadas en normas; esa
  comparación ignora explícitamente factores de profundidad y logarítmicos, de modo que no constituye un
  certificado numérico no vacío [ESTABLECIDO · L2-C76].
- La estabilidad uniforme implica generalización en esperanza (`hardt2016train`, Def. 2.1 y Teorema
  2.2). SGD con pasos $\eta_t\le 2/\beta$ sobre pérdidas convexas, $\beta$-suaves y $L$-Lipschitz es
  uniformemente estable con constante $\le (2L^2/n)\sum_t\eta_t$ (Teorema 3.8). En el caso no convexo,
  con pérdida acotada en $[0,1]$, $L$-Lipschitz y $\beta$-suave, y pasos no crecientes $\eta_t\le c/t$,
  la *cota superior* de estabilidad crece como $T^{\beta c/(\beta c+1)}/n$ con el número de pasos $T$
  (Teorema 3.12); el teorema no dice que crezca la constante de estabilidad óptima. Antecedente:
  `bousquet2002stability`, pendiente [ESTABLECIDO · L2-C07].
- En regresión lineal con ruido, el Teorema 4 de `bartlett2020benign` acota el riesgo del interpolador
  de norma mínima en términos de $k^* = \min\{k : r_k(\Sigma)\ge bn\}$ (con $k^*=\infty$ si el conjunto
  es vacío) y de dos rangos efectivos $r_k, R_k$ (Def. 3). El teorema distingue dos casos. Si
  $k^*\ge n/c_1$ (incluido $k^*=\infty$), la conclusión es sólo $\mathbb E R\ge\sigma^2/c$. Si
  $k^*<n/c_1$, valen dos cotas en términos de $k^*/n + n/R_{k^*}(\Sigma)$: la superior, con probabilidad
  $\ge 1-\delta$ bajo la hipótesis del teorema sobre $\delta$, suma un término de sesgo (proporcional a
  $\lVert\theta^*\rVert^2\lVert\Sigma\rVert$) y un término de ruido de ese orden (salvo constantes y un
  factor que depende de $\delta$); la inferior es $\mathbb E R \ge (\sigma^2/c)(k^*/n + n/R_{k^*}(\Sigma))$
  y controla sólo el término de ruido. Aparte, el teorema da un peor caso sobre la señal en el modelo
  gaussiano que especifica al final ($x\sim N(0,\Sigma)$ y ruido gaussiano de varianza
  $\lVert\theta^*\rVert^2\lVert\Sigma\rVert$): para cada norma de $\theta^*$ hay un $\theta^*$ con riesgo
  $\gtrsim\lVert\theta^*\rVert^2\lVert\Sigma\rVert$, con probabilidad $\ge 1/4$,
cuando $r_0(\Sigma)\ge a_2\,n\log(1+r_0(\Sigma))$. A partir
  de esas cotas, los autores llaman *benigna* a una sucesión de covarianzas $\Sigma_n$ con
  $r_0(\Sigma_n)/n \to 0$, $k^*_n/n\to 0$ y $n/R_{k^*_n}(\Sigma_n)\to 0$ (§3.1). No es un «si y sólo
  si» para un riesgo individual. La curva riesgo-versus-capacidad tiene un segundo descenso después del
  umbral de interpolación (`belkin2019reconciling`, `nakkiran2020deep`), con asintótica exacta para el
  interpolador de norma mínima (`hastie2022surprises`, Teoremas 1–3) [ESTABLECIDO · L2-C08].
- Para distribuciones de cola larga, memorizar ejemplos raros —incluso mal etiquetados— es necesario
  para un error casi óptimo (`feldman2020memorization`), lo que muestra que interpolar no es en sí un
  defecto [ESTABLECIDO · L2-C09].

**Evaluación con el criterio de §0.** Las cotas de capacidad uniforme (VC, Rademacher sobre la clase)
están confinadas a E1 en el régimen interpolante por el Lema 0.1 y por L2-C05. La cota PAC-Bayes
optimizada llega a E2, pero no a E3/E4: certifica otro predictor y se obtiene optimizándola, no
deduciéndola de la dinámica. Las cotas por compresión, sin certificado numérico no vacío en la fuente,
quedan en E1 para la red comprimida. La estabilidad es E4 en el caso convexo y E1–E2 en el no convexo. El
sobreajuste benigno en regresión lineal (y por extensión en núcleos) es E4 dentro de su clase: predice
cuándo interpolar daña y cuándo no, y lo deduce de la geometría espectral de la covarianza.

### 1.2 Capacidad de representación

La expresividad está esencialmente resuelta en el sentido que importa para este mapa: hay
aproximadores universales con tasas (Barron: error en norma $L^2(\mu)$ sobre una bola acotada $B_r$,
para cualquier medida de probabilidad $\mu$ en $B_r$, de orden $2rC_f/\sqrt{m}$ con $m$ neuronas
sigmoidales, para funciones con primer momento de Fourier $C_f$ finito, `barron1993universal`, §III,
Teorema 1), separaciones por profundidad
(funciones realizables con profundidad $\Theta(k^3)$ que requieren ancho exponencial con profundidad
$O(k)$, `telgarsky2016depth`, Teorema 1.1) y expresividad de muestra finita con $O(n)$ parámetros
(L2-C04) [ESTABLECIDO · L2-C10]. Lo que la expresividad no explica es *cuál* de las funciones
expresables se encuentra: la clase expresada es la misma con etiquetas verdaderas o aleatorias. La
pregunta explicativa no es de aproximación sino de selección.

### 1.3 Selección de soluciones y sesgo implícito

- Resultados exactos (cada uno bajo las hipótesis de su teorema): la regresión logística por descenso de gradiente sobre datos separables converge
  en dirección al separador de margen máximo $\ell_2$, con $w(t) = \hat w \log t + \rho(t)$
  (`soudry2018implicit`, Teorema 3); en redes homogéneas, bajo las hipótesis de flujo gradiente o de descenso de
  gradiente del teorema, los puntos límite de $\theta/\lVert\theta\rVert$ son direcciones KKT del
  problema de margen máximo (`lyu2020margin`, Teorema 4.4); en redes diagonales
  $w = u^{\odot 2} - v^{\odot 2}$ con inicialización de escala $\alpha$, el flujo gradiente interpola
  minimizando una «hiperentropía» $Q_\alpha$ que pasa de $\ell_2$ ($\alpha\to\infty$, régimen de núcleo) a
  $\ell_1$ ($\alpha\to 0$, régimen rico) (`woodworth2020kernel`, Teorema 1); y, en general, el flujo
  gradiente sobre una reparametrización $w = G(x)$ es un flujo espejo en $w$, para toda pérdida
  dependiente del tiempo, cuando $G$ es una parametrización regular y conmutativa (los campos
  $\nabla G_i$ conmutan) que cumple el Supuesto 3.5 de la fuente, con una condición necesaria parcial
  recíproca (`li2022mirror`, Def. 3.4, Def. 4.1, Teoremas 4.9–4.10) [ESTABLECIDO · L2-C11].
- La hipótesis «el sesgo implícito es minimizar una norma» es falsa en general: Gunasekar et al.
  conjeturaron norma nuclear mínima para factorizaciones en el límite de pasos chicos e inicialización
  que tiende a cero (`gunasekar2017implicit`, §3); Arora et al.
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
  constante durante el entrenamiento, y la red sigue un descenso de gradiente *por núcleo* respecto de
  ese núcleo para una función de costo general (`jacot2018ntk`, Teoremas 1–2); con costo de mínimos
  cuadrados esa dinámica es lineal y tiene solución explícita $f_t = f^* + e^{-t\Pi}(f_0 - f^*)$ (§5 de
  la misma fuente). A ancho $m$ grande, suponiendo que el núcleo límite es definido positivo
  ($\lambda_{\min}(\Theta)>0$) y con paso menor que un umbral crítico, con probabilidad
  arbitrariamente cercana a 1 respecto de la inicialización las trayectorias quedan a distancia
  $O(m^{-1/2})$ de la red linealizada (`lee2019wide`, Teorema 2.1, enunciado informal con prueba en el
  suplemento). Este régimen
  («perezoso») se debe a una elección de escala y no es exclusivo de las redes, y las redes
  convolucionales entrenadas en él rinden peor que las estándar (`chizat2019lazy`)
  [ESTABLECIDO · L2-C14].
- En la escala de campo medio, la dinámica de una red de dos capas converge a un flujo gradiente de
  Wasserstein sobre la distribución de neuronas (`mei2018meanfield`, Teorema 3; `chizat2018global`,
  Teorema 2.6); si ese flujo converge y el soporte inicial separa dos esferas, el límite es un
  minimizador global (`chizat2018global`, Teorema 3.3, condicional a la convergencia); Yang y Hu identifican una parametrización (μP) que conserva aprendizaje de rasgos
  en ancho infinito para profundidad arbitraria y muestran que las parametrizaciones de ese espacio o
  aprenden rasgos o tienen límite de núcleo (`yang2021feature`) [ESTABLECIDO · L2-C15].
- Hay separaciones rigurosas entre ambos regímenes. En alta dimensión, con $N$ neuronas, el modelo de
  rasgos aleatorios con $N\le d^{\ell+1-\delta}$ sólo ajusta la proyección del objetivo sobre los
  polinomios de grado $\le\ell$ (`ghorbani2021linearized`, Teorema 1), y el de núcleo tangente con
  $N = o(d^{\ell+1})$ sólo la de grado $\le\ell+1$ (Teorema 2). Para polinomios de grado $p$ que dependen
  de $r$ direcciones y cuyo Hessiano esperado tiene rango completo en ellas,
  $\operatorname{rank}(\mathbb E\nabla^2 f^*) = r$ (Supuesto 2; depender de $r$ direcciones no basta), el
  Algoritmo 1 de `damian2022representations` (una red de dos capas entrenada por descenso de gradiente)
  aprende con $n\gtrsim d^2r + dr^p$ muestras (Teorema 1, cota superior; la tasa abreviada omite
  factores logarítmicos y presupone controlado el condicionamiento de ese Hessiano); los
  autores la contrastan con la cota inferior $d^p$ para rasgos aleatorios y núcleo tangente que citan de
  la literatura. La comparación cubre esos modelos linealizados, no cualquier núcleo: un núcleo
  diseñado con las direcciones relevantes conocidas queda fuera del argumento [ESTABLECIDO · L2-C16].

Evaluación: el régimen de núcleo es E4 pero no es el régimen de la práctica (L2-C14); el campo medio
es E4 en dos capas y parcial en profundidad. En las fuentes revisadas para este mapa no encontré un
*observable* barato, de caja negra y con respaldo teórico que diga en qué régimen está una red
concreta; los diagnósticos que aparecen en ellas (distancia del núcleo tangente empírico a su valor
inicial, como en `lee2019wide`) exigen acceso a los parámetros [ARGUMENTO-PARCIAL · L2-C74]. Falta una
búsqueda bibliográfica sistemática, que no hice; el alcance de la afirmación es el de las fuentes de
`FUENTES.md`. P1 propone un observable de ese tipo.

### 1.5 Dinámica y estabilidad del entrenamiento

- El descenso de gradiente con paso $\eta$ sobre redes opera típicamente en el «borde de estabilidad»:
  la agudeza (mayor autovalor del hessiano) sube (afilado progresivo, `cohen2021eos`, §3.1) hasta
  $\approx 2/\eta$ y se queda ahí mientras la pérdida baja de forma no monótona (§3.2); un mecanismo de autoestabilización por acoplamiento
  cúbico lo explica en un modelo (`damian2023selfstab`) [ESTABLECIDO · L2-C17].
- En redes lineales profundas, con entradas blanqueadas ($\Sigma_{11} = I$) y condiciones iniciales
  desacopladas (alineadas con los modos singulares de la correlación entrada-salida), la dinámica se
  separa en modos con soluciones exactas que reproducen mesetas largas seguidas de transiciones
  rápidas, una por modo singular (`saxe2014exact`, §§1–2). Lo que se afirma aquí se restringe a esas
  condiciones [ESTABLECIDO · L2-C18].

### 1.6 Límites computacionales del aprendizaje por gradiente

Para una familia $H$ de objetivos ortogonales en $L^2$, la varianza del gradiente respecto de la
elección del objetivo es $\le G(w)^2/|H|$, donde $G(w)$ acota la norma del gradiente del predictor
(`shalev2017failures`, Teorema 1, con objetivos normalizados y las pérdidas allí consideradas). Para paridades sobre $d$ bits, $|H| = 2^d$; si además $G(w)$ está
controlado polinomialmente, la varianza es exponencialmente pequeña en $d$, y los autores argumentan y
observan experimentalmente (§2) que el gradiente casi no lleva información sobre el objetivo. Las
paridades no son *eficientemente* aprendibles por consultas estadísticas, ni siquiera bajo la
distribución uniforme (`kearns1998sq`, §7, Teorema 5). Abbe y Sandon prueban dos resultados
(`abbe2020universality`, resumen, resultados (1)–(2)). Por un lado, toda distribución de funciones
aprendible en tiempo polinomial a partir de muestras lo es también por una red de tamaño polinomial
entrenada con SGD, con red e inicialización construidas en tiempo polinomial, número de pasos y tasa
polinomiales y, posiblemente, ruido polinomial. Por otro, GD con gradientes completos o lotes grandes,
con pasos y rango polinomiales y al menos ruido polinomial, no aprende distribuciones de
«predictibilidad cruzada» que decrece más rápido que cualquier potencia inversa de $d$ (como las
paridades). Esas restricciones de recursos y ruido
delimitan la separación entre SGD y GD/SQ. En modelos de índice único, el número de muestras de SGD en
línea para salir de la fase de búsqueda es lineal en $d$ si el exponente de información es $k^*=1$,
casi lineal si $k^*=2$ y del orden de $d^{k^*-1}$ (salvo factores logarítmicos) si $k^*\ge 3$
(`benarous2021online`, Teorema 1.3). Para funciones dispersas sobre el hipercubo, la propiedad de
«escalera fusionada» es necesaria y casi suficiente para SGD en dos capas en el régimen considerado
(`abbe2022staircase`). Abbe, Boix-Adserà y Misiakiewicz conjeturan, en general, que SGD en línea
sobre redes de tamaño polinomial alcanza riesgo $\le\varepsilon$ *si y sólo si* el número de pasos es
$\tilde\Omega(d^{\max(\mathrm{Leap}-1,1)})$, con tiempo total $\tilde\Omega(d^{\max(\mathrm{Leap},2)})$
(`abbe2023leap`, Conjetura 1). Lo que prueban es una garantía de éxito para su Algoritmo 1 (SGD en
línea por capas sobre una red de dos capas, datos gaussianos isotrópicos): con
$\tilde\Theta(d^{\mathrm{Leap}-1})$ pasos de entrenamiento de la primera capa, el Teorema 1 prueba la
alineación de la primera capa; el riesgo final pequeño se prueba para familias concretas: $z_1\cdots z_D$
o $\mathrm{He}_D(z_1)$ con $D\ge2$ (Corolario 1) y las sumas multilineales anidadas de su ecuación (12)
con una activación adecuada (Teorema 2, Corolario 2, enunciado informal). Las
cotas inferiores con las que lo comparan son para modelos CSQ o GD poblacional con ruido, no para SGD
en línea (Observación 2). Ver L2-C62
[ESTABLECIDO · L2-C19].

Consecuencia para el programa: «qué arquitecturas aprenden» no está bien planteado sin fijar el
algoritmo, la inicialización, la precisión y el ruido: con redes de tamaño polinomial, SGD con
inicialización construida es universal en tiempo polinomial y GD completo con ruido no.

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
| Generalización de redes profundas reales | PAC-Bayes optimizado (L2-C06), compresión (L2-C76); convergencia uniforme refutada como vía general (L2-C05) | parcial (E2) |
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

**U2. Simetría → conservación → sesgo implícito.** Una simetría diferenciable $\psi(\alpha,\theta)$ de
la pérdida que cumple la condición adicional $\langle\theta, [\partial_\alpha\partial_\theta\psi|_{\alpha=I}]\,g(\theta)\rangle = 0$
sobre la derivada de su generador da una ley de conservación del flujo gradiente
(`kunin2021mechanics`, §4, Teorema 1); los autores la aplican a las simetrías de traslación, escala y
reescalamiento, que son las que se usan aquí. Otros resultados del mismo tipo: balance entre capas
(`du2018balanced`, Teorema 2.1) y conteo de leyes independientes (`marcotte2023conservation`). Las
cantidades conservadas fijan la «hoja» en la que se mueve el flujo. Cuando además la parametrización es
regular, conmutativa y cumple el Supuesto 3.5 de Li et al., el flujo es un flujo espejo y el sesgo
implícito es la minimización de una divergencia de Bregman (`li2022mirror`, Teorema 4.9), como en el caso diagonal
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
L2-C24). En las fuentes revisadas no encontré un observable de caja negra, barato y con respaldo
teórico, que diga si una red concreta está o no en ese régimen; el diagnóstico que aparece en ellas
(distancia del núcleo tangente empírico a su valor inicial) exige acceso a los parámetros y no se
conecta con una predicción sobre el riesgo (L2-C74, con el alcance bibliográfico allí declarado).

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

*Observabilidad.* Supongamos que las etiquetas de entrenamiento son $\mu + \sigma_0Z_0$, con ruido
original $Z_0\sim N(0,I_n)$ gaussiano, centrado e isotrópico, de varianza $\sigma_0^2$ desconocida; que
se inyecta $\sqrt\delta\,Z_1$ con $Z_1\sim N(0,I_n)$ independiente de $Z_0$; que la semilla $\xi$ es
independiente del par $(Z_0, Z_1)$ (independencia conjunta: si $\xi$ dependiera de $Z_0$, por ejemplo
$\xi = \mathrm{sign}\,Z_0$, la curva observada dejaría de ser $R(\sigma_0^2+\delta)$); y que se promedia
sobre *ambos* ruidos. Entonces la curva observada es $\delta \mapsto R(\sigma_0^2 + \delta)$, que es afín
en $\delta\ge0$ si y sólo si $R$ lo es en $[\sigma_0^2, \infty)$. Si en cambio las etiquetas originales
están ya fijadas en un vector observado $y_{\rm obs}$ y sólo se promedia sobre la inyección, la curva
es $\delta\mapsto\mathbb E\,g(y_{\rm obs}+\sqrt\delta Z_1)$: su centro es $y_{\rm obs}$, no $\mu$. Si el
riesgo se mide contra etiquetas de prueba $f^*(x) + \varepsilon'$ con
$\mathbb E[\varepsilon'\mid x,\text{entrenamiento}] = 0$ y $\mathbb E[\varepsilon'^2] = \sigma_1^2$ (lo que
vale, por ejemplo, si el par de prueba $(x,\varepsilon')$ es independiente del entrenamiento, incluida
$\xi$, y $\mathbb E[\varepsilon'\mid x] = 0$), la curva sólo se desplaza en la constante $\sigma_1^2$. En ningún caso hace falta conocer
$f^*$.

**5. Hipótesis.** (H1) $\mathbb E_\xi\mathbb E_x\,\hat f_{y,\xi}(x)^2 < \infty$ uniformemente en $y$
sobre compactos y con crecimiento polinomial en $y$, y $\mathbb E_P f^*(x)^2 < \infty$. (H2) Para las
identidades diferenciales de $R$, $g \in C^4$ con derivadas de crecimiento polinomial. (H3) Para la
identidad que deriva el predictor (regla determinista): para $P$-casi todo $x$, $y\mapsto\hat f_y(x)$ es
de clase $C^2$, y para cada compacto $K\subset\mathbb R^n$ existe $M_K\in L^2(P)$ con
$|\hat f_y(x)| + \lVert\nabla_y\hat f_y(x)\rVert + \lVert\nabla^2_y\hat f_y(x)\rVert_F \le M_K(x)$ para
todo $y\in K$ y $P$-casi todo $x$.

**6. Preguntas y conjeturas.**

*Teorema P1.1.* Si la regla es afín, entonces $R(t) = B + tV$ con
$B = \mathbb E_\xi \mathbb E_x (a_\xi(x) + \langle s_\xi(x),\mu\rangle - f^*(x))^2$ y
$V = \mathbb E_\xi \mathbb E_x \lVert s_\xi(x)\rVert^2$. La pendiente $V$ se calcula con datos sin
etiquetar (las entradas de entrenamiento y de prueba) y la regla. Además las afirmaciones de
*Observabilidad* valen, con las condiciones allí declaradas [DEMOSTRADO-AQUÍ · L2-C30].

*Demostración.* Para $\xi$ y $x$ fijos, $\hat f_{y,\xi}(x) - f^*(x) = e + \sqrt t\langle s, Z\rangle$
con $e = a_\xi(x) + \langle s_\xi(x),\mu\rangle - f^*(x)$ y $s = s_\xi(x)$. Como $\mathbb E Z = 0$ y
$\mathbb E ZZ^\top = I$, $\mathbb E_Z(e + \sqrt t\langle s,Z\rangle)^2 = e^2 + t\lVert s\rVert^2$;
integrando en $x$ y $\xi$ (Fubini) sale la fórmula; los segundos momentos necesarios son finitos porque
H1 en $y = 0$ y en $y = e_i$ da $a_\xi, s_{\xi,i}\in L^2$, y $f^*\in L^2(P)$ por H1. $s_\xi$ depende
sólo de $X$, $\xi$ y la regla. Observabilidad: $\sigma_0Z_0 + \sqrt\delta Z_1$ es gaussiana centrada
isotrópica de varianza $\sigma_0^2+\delta$, y promediar sobre ambos ruidos es evaluar $R$ en
$\sigma_0^2+\delta$; con etiquetas fijadas, el mismo cálculo se hace con centro $y_{\rm obs}$. Con ruido
de prueba como el declarado, $\mathbb E(\hat f - f^* - \varepsilon')^2 = \mathbb E(\hat f - f^*)^2 -
2\,\mathbb E[(\hat f - f^*)\,\mathbb E(\varepsilon'\mid x,\text{entrenamiento})] + \sigma_1^2 =
\mathbb E(\hat f - f^*)^2 + \sigma_1^2$. ∎

*Teorema P1.2 (núcleo constante ⇒ afinidad).* (a) Sea $f(x;\theta)$ un modelo diferenciable entrenado
por flujo gradiente sobre $\tfrac12\lVert f(X;\theta) - y\rVert^2$ desde $\theta_0$ fijo. Sea
$K_t(x,x') = \langle \nabla_\theta f(x;\theta_t), \nabla_\theta f(x';\theta_t)\rangle$ el núcleo tangente
a lo largo de la trayectoria. Si para todo $y$ en un conjunto $E \subseteq \mathbb R^n$ se cumple
$K_t(x, x_j) = K_0(x, x_j)$ para todo $t \ge 0$, todo $j$, todo $x_i$ y $P$-casi todo $x$, entonces,
fijado primero un tiempo de parada $T\in[0,\infty)$ (o $T = \infty$ si $K_0(X,X) \succ 0$), existe una
regla afín, que depende de $T$, que coincide con $\hat f_{y,T}$ para todo $y \in E$. (b) Para el modelo linealizado
$f_0(x) + \langle\nabla f_0(x), \theta - \theta_0\rangle$ entrenado por descenso de gradiente discreto con
cualquier cronograma de pasos, momento o decaimiento de pesos fijados de antemano, y un número de
pasos fijado, la regla es afín. (c) En consecuencia, si $N(R) > 0$ en un intervalo $[t_0,t_1]$ con
$t_0 > 0$ para una regla del tipo (a) con $\theta_0$ y $T$ fijos, el conjunto de etiquetas para las que
el núcleo tangente se mueve durante el entrenamiento tiene medida gaussiana positiva; si además $R$ es
continua en $0$, vale también con $t_0 = 0$ [DEMOSTRADO-AQUÍ · L2-C31].

*Demostración.* (a) Con $r_t = f(X;\theta_t) - y$ y $J_t = \nabla_\theta f(X;\theta_t)$,
$\tfrac{d}{dt} f(x;\theta_t) = -\nabla_\theta f(x;\theta_t)^\top J_t^\top r_t = -K_t(x,X)\, r_t$. Si el
núcleo es constante, $\dot r_t = -K_0(X,X) r_t$, luego $r_t = e^{-tK_0(X,X)} r_0$ con
$r_0 = f_0(X) - y$, y
$f(x;\theta_T) = f_0(x) - K_0(x,X)\int_0^T e^{-sK_0(X,X)}ds\,(f_0(X) - y)$, afín en $y$ con
coeficientes que dependen sólo de $\theta_0$ y $X$; si $K_0(X,X) \succ 0$ la integral converge cuando
$T\to\infty$. (b) La actualización es
$\theta_{k+1} = \theta_k - \eta_k J_0^\top(f_0(X) + J_0(\theta_k - \theta_0) - y) + (\text{términos lineales fijados})$,
una recurrencia afín en $(\theta_k, y)$ con coeficientes fijados antes de ver $y$; por inducción en $k$,
hasta el número de pasos fijado, $\theta_k$ es afín en $y$ y también la predicción. (c) Para $t>0$ las
leyes $N(\mu,tI)$ son todas equivalentes a la medida de Lebesgue. Si el conjunto $E$ de etiquetas con
núcleo constante tuviera medida gaussiana completa, por (a) $\hat f_{y,T}$ coincidiría, para casi todo
$y$, con una regla afín fija, y por el Teorema P1.1 (las esperanzas no ven conjuntos de medida nula)
$R(t) = B + tV$ para todo $t>0$, de modo que $N(R) = 0$ en $[t_0,t_1]$ si $t_0>0$, contra la hipótesis.
Si $R$ es continua en $0$, $R(0) = B$ y la conclusión se extiende a $t_0 = 0$. ∎

Corolario cuantitativo trivial: si se sabe que $\sup_{t\in[t_0,t_1]}|R_{\rm red}(t) - R_{\rm lin}(t)| \le \varepsilon$
para la red y su linealización, entonces $N(R_{\rm red}) \le \varepsilon$; un índice observado mayor que
$\varepsilon$ certifica que la red salió del régimen linealizado en ese rango de ruido (incluido en L2-C31).

*Proposición P1.3 (identidades del calor).* Bajo H2, para $t>0$,
$R'(t) = \tfrac12\mathbb E\,\Delta g(\mu+\sqrt t Z)$ y $R''(t) = \tfrac14\mathbb E\,\Delta^2 g(\mu+\sqrt tZ)$;
y, si además vale H3, para una regla determinista
$\tfrac12\Delta g(y) = \mathbb E_x\big[\lVert\nabla_y \hat f_y(x)\rVert^2 + (\hat f_y(x) - f^*(x))\,\Delta_y \hat f_y(x)\big]$
[DEMOSTRADO-AQUÍ · L2-C32].

*Demostración.* La densidad $\varphi_t$ de $N(\mu, tI)$ cumple $\partial_t\varphi_t = \tfrac12\Delta\varphi_t$.
Entonces $R'(t) = \int g\,\partial_t\varphi_t = \tfrac12\int g\,\Delta\varphi_t = \tfrac12\int \Delta g\,\varphi_t$
integrando por partes dos veces (los términos de borde se anulan porque $\varphi_t$ decae como
gaussiana y $g$ y sus derivadas crecen polinomialmente; derivar bajo la integral está justificado por
convergencia dominada). Aplicando lo mismo a $\Delta g$ se obtiene $R''$. Estas dos identidades sólo
usan H2, que controla $g$ y no el predictor. Para la última identidad hace falta derivar dos veces
bajo $\mathbb E_x$, y eso lo da H3: en un compacto $K$, el integrando $(\hat f_y - f^*)^2$ y sus
derivadas primeras y segundas en $y$ están acotados por $2(M_K + |f^*|)^2$, $2(M_K+|f^*|)M_K$ y
$2[M_K^2 + (M_K+|f^*|)M_K]$, que son integrables porque $M_K, f^*\in L^2(P)$; por convergencia
dominada (con el teorema del valor medio) se deriva bajo la integral y se obtienen
$\partial_i g = 2\mathbb E_x(\hat f - f^*)\partial_i\hat f$ y
$\partial_i^2 g = 2\mathbb E_x[(\partial_i \hat f)^2 + (\hat f - f^*)\partial_i^2\hat f]$; se suma en $i$. Sin
H3 la identidad puede no tener sentido: con $f^* = 0$ y la regla $\hat f_y = 1$ si $y\ge0$, $-1$ si
$y<0$ ($n = 1$), $g\equiv1$ cumple H2 pero $\nabla_y\hat f_y$ no existe en $y = 0$. ∎

Lectura: $R'(0^+) = \tfrac12\Delta g(\mu)$ separa una *sensibilidad a las etiquetas*
$\mathbb E_x\lVert\nabla_y\hat f\rVert^2$ (para una regla afín es exactamente $V$) de un *término de
curvatura* $\mathbb E_x(\hat f - f^*)\Delta_y\hat f$ que sólo existe fuera de U1; y $R''$ mide el
bilaplaciano de la pérdida como función de las etiquetas. La sensibilidad recuerda a los grados de
libertad de Efron, $\mathrm{df} = \sum_i\mathrm{cov}(\hat\mu_i, y_i)/\sigma^2$, con
$\mathrm{cov}(\hat\mu_i,y_i) = \sigma^2\,\mathbb E\,\partial\hat\mu_i/\partial y_i$ bajo ruido gaussiano
(`efron2004estimation`, §2, ecs. (2.8), (2.10) y (2.12); el lema de Stein de fondo,
`stein1981estimation`, pendiente), pero no es la misma cantidad: para un suavizador lineal
$\hat\mu = Sy$ en el diseño, $\mathrm{df} = \mathrm{tr}(S)$, mientras que la sensibilidad cuadrática
sumada en el diseño es $\sum_i\lVert\nabla_y\hat\mu_i\rVert^2 = \mathrm{tr}(S^\top S)$. Ambas miden la
respuesta del ajuste a las etiquetas por derivadas respecto de ellas; la primera es una traza y la
segunda una norma de Frobenius al cuadrado [ANALOGÍA · L2-C39].

*Pregunta P1.A (recíproca).* ¿Una curva afín implica una regla afín? En general no:

*Contraejemplo (oráculo).* Sea $\psi$ con $\mathbb E_x\psi(x)^2 = 1$, $c > 0$ y la regla determinista
$\hat f_y(x) = f^*(x) + \sqrt{1 + c\lVert y - \mu\rVert^2}\,\psi(x)$. Entonces
$g(y) = 1 + c\lVert y-\mu\rVert^2$ y $R(t) = 1 + cnt$ es afín, pero $y \mapsto \hat f_y(x)$ no es afín
(el cuadrado de una función afín tiene parte cuadrática de rango $\le 1$, y $c\lVert y-\mu\rVert^2$ tiene
rango $n$; para $n=1$, $\sqrt{1+cu^2}$ no es afín). La recíproca ingenua queda refutada
[REFUTADO · L2-C34]. La regla usa $f^*$: es un oráculo, no un aprendiz.

*Proposición P1.4 (recíproca parcial para aprendices que no conocen el objetivo).* Sea una regla
determinista que no depende de $f^*$, con $m(y)(x) := \hat f_y(x)$. Supongamos que $P$ no tiene átomos
en los puntos de $X$; que, para algún $T>0$, $R_{f^*}$ es afín en $[0,T]$ para todo objetivo $f^*$ de una
clase $\mathcal T\subseteq L^2(P)$ cerrada por $f^* \mapsto f^* + \lambda h$ para todo $\lambda\in\mathbb R$
y todo $h \in L^2(P)$ nulo en $X$, cuyos valores $\mu = f^*(X)$ cubren un abierto **conexo** $U$; que
vale H1; y que vale H2 para $h_x := m(\cdot)(x)$, para $P$-casi todo $x$, y para
$m_2 := \int m(\cdot)(x)^2 dP$. Entonces (i) $h_x$ es biarmónica en $U$ para $P$-casi todo $x$, y $m_2$
también; (ii) si además para $P$-casi todo $x$ la función $h_x$ es armónica en $U$ o un polinomio de
grado $\le 2$, entonces $h_x$ es afín en $U$ para $P$-casi todo $x$; (iii) si $n = 1$, la conclusión de
(ii) vale sin hipótesis adicional [DEMOSTRADO-AQUÍ · L2-C35].

*Demostración.* Escribimos $P_t h(\mu) = \mathbb E\,h(\mu+\sqrt tZ)$ y
$\varphi_{t,\mu}(x) := P_t h_x(\mu)$; por Jensen y Fubini, $\int\varphi_{t,\mu}^2dP \le P_tm_2(\mu) < \infty$.
(i) Para $f^*\in\mathcal T$ con $f^*(X) = \mu$, desarrollando el cuadrado,
$R_{f^*}(t) = P_t m_2(\mu) - 2\int f^*\varphi_{t,\mu}\,dP + \int f^{*2}dP$. Reemplazando $f^*$ por
$f^* + \lambda h$ con $h$ nulo en $X$ (lo que no cambia $\mu$ ni la regla),
$R_{f^*+\lambda h}(t) = R_{f^*}(t) - 2\lambda\int h\,\varphi_{t,\mu}dP + 2\lambda\int hf^*dP + \lambda^2\int h^2dP$;
la afinidad en $t$ para $\lambda = \pm1$ da que $t\mapsto\int h\,\varphi_{t,\mu}\,dP$ es afín en $[0,T]$
para todo $h\in L^2(P)$ nulo en $X$. Como $P$ no tiene átomos en $X$, todo elemento de $L^2(P)$ tiene un
representante nulo en $X$; luego, para cada terna $s<t<u$ en $[0,T]$ con $t = \theta s + (1-\theta)u$,
$\varphi_{t,\mu} = \theta\varphi_{s,\mu} + (1-\theta)\varphi_{u,\mu}$ en $L^2(P)$, es decir, fuera de un
conjunto $P$-nulo $N(s,t,u,\mu)$. *Paso a un único conjunto nulo:* sea $N$ la unión de los
$N(s,t,u,\mu)$ con $s,t,u$ racionales en $[0,T]$ y $\mu\in U\cap\mathbb Q^n$; es una unión numerable, luego
$P(N) = 0$, y podemos suponer además que $h_x$ cumple H2 para $x\notin N$. Para $x\notin N$ y
$\mu\in U\cap\mathbb Q^n$, $t\mapsto\varphi_{t,\mu}(x)$ es afín sobre los racionales de $[0,T]$ y continua
en $[0,T]$ (convergencia dominada, por el crecimiento polinomial de H2), luego afín en $[0,T]$. Por la
primera parte de la Proposición P1.3 aplicada a $h_x$ (que sólo usa H2),
$\partial_t^2 P_th_x(\mu) = \tfrac14 P_t\Delta^2 h_x(\mu) = 0$ en $(0,T)$; haciendo $t\to 0^+$
(convergencia dominada), $\Delta^2 h_x(\mu) = 0$ para todo $\mu \in U\cap\mathbb Q^n$, y por continuidad de
$\Delta^2h_x$, en todo $U$. Para $m_2$: la identidad en $L^2(P)$ de cada terna, integrada contra
$f^*\in L^2(P)$, da que $t\mapsto\int f^*\varphi_{t,\mu}dP$ es afín, luego también
$t\mapsto P_tm_2(\mu)$, para cada $\mu\in U$; el mismo argumento (sin conjunto excepcional) da
$\Delta^2 m_2 = 0$ en $U$. Esto da (i).

(ii) Un cálculo directo da, para $h$ de clase $C^4$,
$\Delta^2(h^2) = 2h\Delta^2h + 8\nabla h\cdot\nabla\Delta h + 2(\Delta h)^2 + 4\lVert\nabla^2 h\rVert_F^2$.
Si $h$ es armónica, $\Delta^2(h^2) = 4\lVert\nabla^2h\rVert_F^2$; si $h$ es un polinomio de grado
$\le 2$, $\nabla\Delta h = 0$ y $\Delta^2(h^2) = 2(\Delta h)^2 + 4\lVert\nabla^2 h\rVert_F^2$. En ambos casos
$\Delta^2(h^2) \ge 0$ con igualdad sólo donde $\nabla^2 h = 0$. Pasamos la información de $m_2$ a cada
$h_x$ en forma débil, sin derivar bajo $\int dP$. Sea $\psi\in C_c^\infty(U)$ con $\psi\ge0$. Integrando
por partes y por Fubini (justificado porque $\int_U\!\int h_x(y)^2|\Delta^2\psi(y)|\,dP\,dy =
\int_U m_2|\Delta^2\psi|\,dy < \infty$),
$$0 = \int_U \Delta^2 m_2\,\psi\,dy = \int_U m_2\,\Delta^2\psi\,dy = \int\Big[\int_U h_x^2\,\Delta^2\psi\,dy\Big]dP(x) = \int\Big[\int_U \Delta^2(h_x^2)\,\psi\,dy\Big]dP(x),$$
donde la última igualdad es la integración por partes en $y$ para cada $x$ fijo ($h_x\in C^4$, $\psi$ de
soporte compacto). El corchete es $\ge0$ para $P$-casi todo $x$, así que se anula para $P$-casi todo
$x$. Tomando una familia numerable $\{\psi_k\}\subset C_c^\infty(U)$, $\psi_k\ge0$, con
$\bigcup_k\{\psi_k>0\} = U$ (funciones meseta sobre bolas racionales de clausura contenida en $U$),
fuera de un conjunto $P$-nulo $\int_U\Delta^2(h_x^2)\psi_k\,dy = 0$ para todo $k$; como $\Delta^2(h_x^2)$
es continua y $\ge0$, se anula en $U$, luego $\nabla^2 h_x \equiv 0$ en $U$. Como $U$ es conexo, $h_x$ es
afín en $U$.

(iii) Con $n=1$, $U$ es un intervalo abierto y biarmónica significa $h'''' = 0$: cada $h_x$ es, en $U$,
un polinomio $\sum_{j\le3}a_{j}(x)y^j$. Fijados cuatro puntos distintos $y_1,\dots,y_4\in U$, los
coeficientes $a_j(x)$ son combinaciones lineales fijas (inversa de Vandermonde) de
$h_x(y_1),\dots,h_x(y_4)$, que están en $L^2(P)$ porque $m_2(y_k)<\infty$; luego $a_j\in L^2(P)$ y
$m_2(y) = \sum_{j,k\le 3}y^{j+k}\int a_ja_k\,dP$ en $U$. Como $m_2$ es biarmónica, es cúbica en el
intervalo $U$, y una identidad polinomial en un intervalo fija los coeficientes: el de $y^6$,
$\int a_3^2dP$, se anula, luego $a_3 = 0$ casi seguro; entonces el de $y^4$ es $\int a_2^2dP = 0$. Queda
$h_x$ afín en $U$. ∎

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
grados de libertad como covarianza entre ajuste y etiquetas normalizada por $\sigma^2$
(`stein1981estimation`, pendiente; `efron2004estimation`, §2; relación con P1 sólo por analogía,
L2-C39); el régimen de núcleo y su aproximación a ancho finito
(`jacot2018ntk`, `lee2019wide`, `chizat2019lazy`); la transición núcleo–rico (`woodworth2020kernel`,
`kumar2023grokking`); los experimentos de aleatorización de etiquetas de clase
(`zhang2017rethinking`), que son una intervención análoga en clasificación, no una medición del límite
de ruido gaussiano de esta curva en regresión cuadrática. No encontré el uso de la afinidad de
$R$ en la varianza del ruido como prueba de régimen, pero no hice una búsqueda sistemática: no se
atribuye originalidad.

**8. Ejemplos y contraejemplos.** (a) *Afines:* mínimos cuadrados, cresta, regresión por núcleo con o sin
cresta, rasgos aleatorios, $k$ vecinos (promedio de etiquetas), modelos linealizados: $R$ afín por
P1.1–P1.2, con $V$ explícito; para regresión por núcleo con cresta $\lambda$,
$s(x) = (K(X,X)+\lambda I)^{-1}K(X,x)$. (b) *Umbralización (selección de rasgos mínima):* en el modelo
de secuencias con $n=1$ y evaluación en el mismo punto, $\hat f_y = y\,\mathbf 1\{|y|>\tau\}$ con umbral $\tau>0$ y $\mu = 0$:
$R(t) = t\,\mathbb E[Z^2\mathbf 1\{|Z|>\tau/\sqrt t\}] = 2t\,[a\varphi(a) + 1 - \Phi(a)]$ con
$a = \tau/\sqrt t$ (usando $\int_a^\infty z^2\varphi = a\varphi(a) + 1 - \Phi(a)$). $R(t)/t \to 1$ cuando
$t\to\infty$ y, como $\tau>0$, $R(t) < t$ para todo $t>0$ (con $\tau = 0$ la salida es $y$ y $R(t) = t$); si $R$ fuera afín, $R(0^+)=0$ y $R(t)/t\to 1$ forzarían
$R(t) = t$. Luego la *curva* no es afín [DEMOSTRADO-AQUÍ · L2-C33]. (c) *Optimizador no lineal sobre un
modelo lineal:* descenso por signo (Adam con $\beta_1=\beta_2=0$ y $\varepsilon\to 0$) sobre
$\tfrac12(\theta - y)^2$ desde $\theta_0=0$ con paso $\eta>0$ y $T\ge1$ pasos: $|\theta_T| \le \eta T$
para todo $y$ y $\theta_T$ no es constante en $y$: si $y>\eta T$, cada paso suma $\eta$ y $\theta_T = \eta T$;
si $y<-\eta T$, $\theta_T = -\eta T$; una función afín
acotada en $\mathbb R$ es constante, luego la *regla* no es afín. La curva, en cambio, puede ser afín:
con un paso, $\mu = f^* = 0$ y evaluación en el mismo punto, la salida es
$\eta\,\mathrm{sign}(\sqrt t Z)$ y $R(t) = \eta^2$ para todo $t>0$, constante en cualquier intervalo
positivo [DEMOSTRADO-AQUÍ · L2-C72]. (b) y (c) muestran el alcance real de la sonda. Una curva no afín
certifica *no linealidad en las etiquetas*, que puede venir de aprendizaje de rasgos, de selección
adaptativa (b), del optimizador o de una parada dependiente de los datos; y una regla no afín puede dar
una curva afín (c, y el oráculo de L2-C34), de modo que la sonda es unilateral. La regla de (c) no es
continua en $y$, así que la Proposición P1.4 no se le aplica. Para atribuir la no afinidad al aprendizaje
de rasgos hay que fijar pérdida cuadrática, descenso de gradiente simple y cronograma fijo (Teorema
P1.2). (d) El oráculo de L2-C34.

**9. Resultados parciales obtenidos.** L2-C30, L2-C31, L2-C32, L2-C33, L2-C35, L2-C72, L2-C73
(demostrados), L2-C34 (refutación de la recíproca ingenua), L2-C38 (argumento parcial), L2-C39
(analogía).

**10. Dificultades.** Clasificación: el ruido natural es el volteo de etiquetas y la pérdida 0-1 no es
suave. Para volteos independientes con probabilidad $p$ sobre etiquetas $\mu_i\in\{\pm1\}$ y pérdida
cuadrática, una regla afín da
$\mathbb E(a + \langle s,y\rangle - f^*)^2 = (e_0 - 2p\langle s,\mu\rangle)^2 + 4p(1-p)\lVert s\rVert^2$
con $e_0 = a + \langle s,\mu\rangle - f^*$ (la media de las etiquetas también cambia)
[DEMOSTRADO-AQUÍ · L2-C73]. *Demostración:* con $y_i = \mu_i(1-2B_i)$ y $B_i$ de Bernoulli($p$)
independientes, $\mathbb E y = (1-2p)\mu$ y $\mathrm{Cov}\,y = 4p(1-p)I$ (porque $\mu_i^2 = 1$); entonces
$a + \langle s,y\rangle - f^* = (e_0 - 2p\langle s,\mu\rangle) + \langle s, y - \mathbb Ey\rangle$, y el
cuadrado medio es el cuadrado del primer término más $\langle s,\mathrm{Cov}\,y\,s\rangle$. ∎ El
criterio pasa a ser «polinomio de grado $\le 2$ en $p$», más débil que la afinidad. Para entropía
cruzada no derivé una forma análoga. Costo: cada punto de la curva exige reentrenar con varias semillas de ruido. Varianza de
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
`benarous2021online`, `efron2004estimation`. Pendiente: `stein1981estimation`.

**17. Madurez.** M3 para el núcleo (P1.1–P1.4 demostrados, con las hipótesis H1–H3 y la conexión de
$U$ que se agregaron tras la verificación cruzada); M1–M2 para P1.A, P1.B y P1.C.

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

**5. Hipótesis.** Existencia del límite e interpolación ($B \in I_y$). Es una hipótesis, no un
resultado: en el ejemplo (a) se usa como tal («si el límite interpola»), y en el ejemplo (b) no está
demostrada (L2-C43 sigue siendo un argumento parcial).

**6. Preguntas y conjeturas.**

*Lema P2.1.* Si el sesgo es variacional en una familia $\mathcal C$ cerrada por cambios de peso,
entonces $c\mapsto B(x_0,c,y)$ es constante en $\mathcal C$ [DEMOSTRADO-AQUÍ · L2-C41].
*Demostración.* $I_y$ no depende de $c$ (cada término se anula exactamente en
$\langle z_i,w\rangle = y_i$ y los pesos son positivos), y $\arg\min_{I_y}Q_{x_0}$ tampoco. ∎

La *sensibilidad a la ponderación* $S(x_0,y) = \sup_{c,c'}\lVert B(x_0,c,y) - B(x_0,c',y)\rVert$ es por lo
tanto un testigo observable de sesgo no variacional.

*Conjetura P2.A.* Para $G$ analítica e inicialización genérica, el sesgo es variacional en
$\mathcal C = (0,\infty)^n$ para todo $y$ en un entorno de $\langle z, G(x_0)\rangle$ si y sólo si los
campos de los datos conmutan en el conjunto alcanzable desde $x_0$ [CONJETURA · L2-C44]. Ninguna de las
dos direcciones está demostrada. Sobre la dirección «si»: el Teorema 4.9 de `li2022mirror` exige una
parametrización regular y conmutativa que cumpla su Supuesto 3.5. Aplicado a la parametrización de las
predicciones $H(x) = ZG(x) = (\langle z_i, G(x)\rangle)_i$ (cuyos campos son los $V_i$), da un flujo espejo
para las *predicciones* $u = ZG(x)$; la interpolación fija esas predicciones en $u = y$, pero deja libre
la componente de $G(x)$ en el núcleo de $Z$, de modo que no da el minimizador único en $w$ que pide la
definición de sesgo variacional. Si en cambio la propia $G$ (todos los campos $\nabla G_i$, no sólo los de
los datos) es regular, conmutativa y cumple el Supuesto 3.5, el mismo teorema aplicado a $G$ da un flujo
espejo en $w$ con potencial $R$ que no depende de la pérdida, y como
$\nabla_w L_c(w) = Z^\top(c_i\ell'(\langle z_i,w\rangle - y_i))_i$ está en la imagen de $Z^\top$, el
argumento KKT del ejemplo (a) indica que un límite interpolante minimiza la divergencia de Bregman de
$R$ a $G(x_0)$ sobre $I_y$, independientemente de $c$; no verifiqué los detalles (convexidad estricta y
dominio de $R$, existencia del límite), así que también esto queda pendiente. Con sólo conmutatividad
restringida a los datos, la dirección «si» queda abierta. Lo que motiva la conjetura es la recíproca
para pérdidas que no dependen del tiempo.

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
$x_2(\infty) = \varepsilon^2ab(1 - \tfrac{1}{1+c})$. Falta el control riguroso del resto, y por eso
L2-C43 sigue siendo parcial: para integrar $\dot x_2$ hasta $t = \infty$ hace falta una cota del resto
$O(\varepsilon^3)$ *integrable en el tiempo*, además de la existencia del límite. Una cota uniforme
constante en $t\in[0,\infty)$ no basta, porque integrada sobre un intervalo infinito no da nada. La
dirección $x_2$ es neutra (no hay contracción que dé esa cota gratis). Una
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

**3. Motivación matemática.** Una regla «por capas» es un funtor desde la categoría libre de
caminos de capas hacia el monoide $(\mathbb R_{\ge0},\times)$ visto como categoría de un objeto; la constante de Lipschitz de la función
compuesta es sólo submultiplicativa (un funtor laxo). La diferencia entre ambas es exactamente el
fenómeno de cancelación, y las simetrías de reparametrización de las redes ReLU (2-celdas en el
lenguaje de `cruttwell2022categorical`) explican parte de ella.

**4. Definiciones y estructuras.** $\mathcal L$: un conjunto de capas $\ell:\mathbb R^a\to\mathbb R^b$.
$\mathcal P$: la categoría libre de caminos componibles $p = (\ell_k,\dots,\ell_1)$, con evaluación
$F(p) = \ell_k\circ\dots\circ\ell_1$. $\mathrm{Lip}(f)$: constante de Lipschitz euclídea. Un *certificado*
es $C:\mathrm{Mor}(\mathcal P)\to[0,\infty]$, *sólido* si $C(p) \ge \mathrm{Lip}(F(p))$; es *por capas* si
$C(p) = \prod_i c(\ell_i)$ para una función $c$ en las capas, con la convención $0\cdot\infty = 0$
(equivalentemente, un funtor ordinario de $\mathcal P$ a la categoría de un objeto
$\mathbf B(\mathbb R_{\ge0}\cup\{\infty\},\times)$, que manda cada capa a $c(\ell)$ y el camino vacío a
$1$; la multiplicatividad por concatenación es la funtorialidad y no hace falta estructura monoidal,
que exigiría fijar además un producto tensorial en $\mathcal P$). *Razón de cancelación:*
$\kappa(p) = \prod_i\mathrm{Lip}(\ell_i)/\mathrm{Lip}(F(p))$, definida sólo cuando
$0<\mathrm{Lip}(F(p))$ y $\prod_i\mathrm{Lip}(\ell_i)<\infty$. Para una red ReLU de dos capas
$f_W(x) = W_2\sigma(W_1x)$ con $W = (W_2, W_1)$ y $\sigma$ coordenada a coordenada, y $D$ diagonal con
entradas positivas, la *simetría de interfaz* es $\alpha_D(W_2, W_1) = (W_2D^{-1}, DW_1)$.

**5. Hipótesis.** Ninguna adicional para los enunciados demostrados.

**6. Preguntas, resultados y conjeturas.**

*Proposición P3.1.* Si $C$ es sólido y por capas, entonces $C(p) \ge \prod_i\mathrm{Lip}(\ell_i)$ para
todo camino $p = (\ell_k,\dots,\ell_1)$; en particular, cuando $0<\mathrm{Lip}(F(p))<\infty$ y
$\prod_i\mathrm{Lip}(\ell_i)<\infty$, $C(p)/\mathrm{Lip}(F(p)) \ge \kappa(p)$. Si $\mathcal L$ contiene una matriz invertible $A$ y su inversa, con
$\mathrm{cond}(A) = \lVert A\rVert\lVert A^{-1}\rVert > 1$, el camino $p_k = (A^{-1},A,\dots,A^{-1},A)$ de
longitud $2k$ evalúa a la identidad y $C(p_k) \ge \mathrm{cond}(A)^k$: la sobreestimación crece
exponencialmente con la profundidad para la función más simple [DEMOSTRADO-AQUÍ · L2-C50].
*Demostración.* La solidez aplicada a caminos de longitud uno da $c(\ell)\ge\mathrm{Lip}(\ell)$; se
multiplica (con $0\cdot\infty = 0$ la desigualdad entre productos de factores en $[0,\infty]$ se
conserva), y la forma con cociente se obtiene dividiendo cuando el denominador es positivo y finito. Para $p_k$, $F(p_k) = \mathrm{id}$, $\mathrm{Lip} = 1$ y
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
positiva. (b) Para pesos fijos, $W_1\mapsto DW_1$ cambia la función de la primera capa
($x\mapsto\sigma(DW_1x) = D\sigma(W_1x)$) si y sólo si la imagen de $\sigma(W_1\cdot)$ no está contenida
en el subespacio fijo $\{z: Dz = z\}$ de $D$, es decir, si y sólo si alguna fila no nula $j$ de $W_1$
tiene $D_{jj}\ne1$; análogamente, $W_2\mapsto W_2D^{-1}$ cambia la segunda capa si y sólo si alguna
columna no nula $j$ de $W_2$ tiene $D_{jj}\ne1$. Como *familias parametrizadas*, en cambio, ni
$\alpha_{1,D}: W_1\mapsto DW_1$ ni $\alpha_{2,D}: W_2\mapsto W_2D^{-1}$ son simetrías de su capa si
$D\ne I$, mientras que $\alpha_D = \alpha_{2,D}\times\alpha_{1,D}$ es simetría del compuesto para todos
los pesos: el grupo de simetrías de la red compuesta contiene simetrías que no provienen de simetrías
de sus capas. Ejemplo explícito: $W_1 = W_2 = I_2$, $D = \mathrm{diag}(2,1)$ y la entrada $x = e_1$; la
primera capa pasa de $e_1$ a $2e_1$ y la segunda, en la entrada $z = e_1$, de $e_1$ a $\tfrac12 e_1$, y
el compuesto no cambia. (c) Si
$C$ es sólido para cada parámetro, $C^\sharp(W) = \inf_D C(\alpha_D(W))$ es sólido e invariante por
simetrías de interfaz. (d) Ejemplo: $W_1 = \mathrm{diag}(M,1)$, $W_2 = \mathrm{diag}(1/M,1)$, $M\ge1$, de
$\mathbb R^2$ a $\mathbb R^2$; $f_W = \sigma$, $\mathrm{Lip}(f_W) = 1$,
$\lVert W_2\rVert\lVert W_1\rVert = M$ y con $D = \mathrm{diag}(1/M,1)$ el producto vale $1$
[DEMOSTRADO-AQUÍ · L2-C52].
*Demostración.* (a) Homogeneidad positiva: $\sigma(Dz) = D\sigma(z)$ para $D$ diagonal positiva, luego
$W_2D^{-1}\sigma(DW_1x) = W_2\sigma(W_1x)$. (b) Por la misma identidad, la primera capa no cambia si y
sólo si $D\sigma(W_1x) = \sigma(W_1x)$ para todo $x$, es decir, si la imagen de $\sigma(W_1\cdot)$ está en
el subespacio fijo de $D$. La coordenada $j$ de esa imagen es $\sigma(w_j\cdot x)$, que es idénticamente
nula si y sólo si $w_j = 0$ (si $w_j\ne0$, vale $\lVert w_j\rVert^2>0$ en $x = w_j$); de ahí la condición
por filas. Para la segunda capa, $W_2D^{-1} = W_2$ si y sólo si cada columna $j$ con $D_{jj}\ne1$ es nula.
Como familias: si $D_{jj}\ne1$, tomando $W_1 = I$ (respectivamente $W_2 = I$) y la entrada $e_j$ se
obtiene un cambio, así que $\alpha_{1,D}$ y $\alpha_{2,D}$ no preservan la función de su capa para todos
los pesos; en cambio $\alpha_D$ preserva $f_W$ para todo $W$ por (a). El ejemplo es el cálculo directo
$\sigma(De_1) = 2e_1$ y $D^{-1}e_1 = \tfrac12e_1$. (c) Para cada $D$,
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

*Proposición P3.5 (lectura en Para).* En `Para(C)`, la reparametrización de $(P,f):A\to B$ por
$\alpha:Q\to P$ es el morfismo $(Q, f\circ(\alpha\times 1)):A\to B$ (`cruttwell2022categorical`, Def.
2.3), y las reparametrizaciones son las 2-celdas de `Para(C)` (Observación 2.1). Adopto la orientación de
la discusión final de la fuente (§6), donde una 2-celda de $(P,f)$ a $(Q,g)$ tiene componente
$\alpha:Q\to P$: la reparametrización da una 2-celda $(P,f)\Rightarrow(Q, f\circ(\alpha\times 1))$ con
componente $\alpha$. (En el entorno de lentes de esa discusión la 2-celda tiene además una segunda
componente, que aquí no se usa.) Llamemos *simetría* de $(P,f)$ a una 2-celda con $Q = P$ y
$f\circ(\alpha\times 1) = f$, es decir, una que preserva la *familia parametrizada* (para todos los
parámetros), no la función en un peso particular. Sean las capas $(P_1, f_1)$ con $f_1(W_1,x) =
\sigma(W_1x)$ y $(P_2, f_2)$ con $f_2(W_2,z) = W_2z$, y su composición
$(P_2\times P_1, f_2\circ(1\times f_1))$. Para $D\ne I$ diagonal positiva, $\alpha_D =
\alpha_{2,D}\times\alpha_{1,D}$ es una simetría del compuesto y ninguno de sus factores es una simetría
de su componente: las simetrías de un compuesto no se generan con las de sus partes
[DEMOSTRADO-AQUÍ · L2-C55].
*Demostración.* $f_2\circ(1\times f_1)\circ(\alpha_D\times1) = f_2\circ(1\times f_1)$ para todos los pesos es
la Proposición P3.3(a); que $f_1\circ(\alpha_{1,D}\times1)\ne f_1$ y $f_2\circ(\alpha_{2,D}\times1)\ne f_2$
cuando $D\ne I$ es la parte «como familias» de P3.3(b), con los pesos y entradas allí exhibidos. ∎

*Evaluación del aporte categórico.* Para 2-celdas *invertibles* que preservan la función, un
certificado invariante por 2-celdas es exactamente una función sobre el espacio de órbitas
$\Theta/G$ del grupo de simetrías; la estructura 2-categórica registra *de dónde* viene cada simetría
(componente o interfaz) pero no agrega contenido explicativo más allá de la geometría clásica de
órbitas [ARGUMENTO-PARCIAL · L2-C56]. Falta: examinar 2-celdas no invertibles (inclusiones de
parámetros, poda, optimizadores como reparametrizaciones, `cruttwell2022categorical` §3.4), donde el
cociente no está disponible y la 2-estructura podría sí aportar.

*Conjetura P3.A.* En redes ReLU profundas entrenadas, la razón de cancelación de escala
$\prod_i\lVert W_i\rVert\big/\inf_{D_1,\dots,D_{L-1}}\prod_i\lVert D_iW_iD_{i-1}^{-1}\rVert$ ($D_0 = D_L = I$;
definida cuando el denominador es positivo) crece con la profundidad, y después del ínfimo queda una razón residual (por signos, como en P3.4) que también
crece; en consecuencia, tanto las cotas por producto de normas como las de norma de caminos son flojas
por factores que crecen con la profundidad [CONJETURA · L2-C57]. Es empírica y se contrasta midiendo
las tres cantidades.

*Pregunta P3.B (formalizada como conjetura).* Una regla composicional *decorada* asigna a cada
interfaz un dato $\delta_i$ de dimensión $r$ y compone laxamente. Con $\delta_i$ igual al producto
parcial de matrices en una región lineal fija ($r = h\times d$), el certificado es exacto en esa región.
Conjetura: para redes ReLU de ancho $h$, toda regla sólida decorada con $r = o(h)$ tiene razón de
cancelación no acotada en la profundidad sobre redes que computan la identidad
[CONJETURA · L2-C58]. Tal como está, el enunciado no es preciso: un dato real de dimensión $1$ puede ya
codificar información arbitraria sobre el producto parcial, así que la conjetura sólo tiene contenido
para una clase de reglas *admisibles* (por ejemplo, decoraciones que dependan continuamente de las
capas y se compongan por una ley fija), cuya definición queda pendiente. Retiro la identificación del
caso $r = 1$ con la Proposición P3.1: esa proposición sólo trata productos escalares de certificados
por capa, no reglas decoradas en general.

**7. Resultados existentes relacionados.** `bartlett2017spectral` (Teorema 1.1); `neyshabur2015norm`
(Teorema 5); `dinh2017sharp` (la misma simetría de reescalamiento destruye la invariancia de la
agudeza); `du2018balanced` y `kunin2021mechanics` (la misma simetría da leyes de conservación del flujo);
`fong2019backprop` y `cruttwell2022categorical` (marcos composicionales para el aprendizaje por
gradiente).

**8. Ejemplos y contraejemplos.** Los de P3.1 (identidad mal condicionada), P3.3(d) (cancelación de
escala resuelta por la simetría de interfaz) y P3.4 (cancelación de signo no resuelta).

**9. Resultados parciales obtenidos.** L2-C50 a L2-C53, L2-C55 y L2-C75 (demostrados); L2-C56
(argumento parcial).

**10. Dificultades.** La constante de Lipschitz global no es la cantidad que entra en las mejores cotas
(se usan constantes en los datos, márgenes, normas relativas a una referencia); los enunciados de
arriba son para la versión global, y su traducción a constantes restringidas a la muestra exige otra
noción de solidez. Calcular el ínfimo sobre la órbita en redes profundas es un problema de
optimización en las $D_i$; la función objetivo no es convexa en las $D_i$, pero su logaritmo es
convexo en $\log D_i$ para normas de entradas o por unidad [DEMOSTRADO-AQUÍ · L2-C75]:
sea $\Phi(D_1,\dots,D_{L-1}) = \prod_{i=1}^L\lVert D_iW_iD_{i-1}^{-1}\rVert$ con $D_0 = D_L = I$, $D_i$
diagonales positivas, todos los $W_i\ne0$, y $\lVert\cdot\rVert$ la norma $\ell_p$ de las entradas
($p\ge1$) o el máximo sobre unidades de la norma $\ell_p$ de los pesos entrantes de cada unidad. *Convexidad en $u_i = \log D_i$:*
la entrada $(j,k)$ de $D_iW_iD_{i-1}^{-1}$ es $(W_i)_{jk}e^{u_{i,j} - u_{i-1,k}}$, así que $\log$ de la
norma de entradas es $\tfrac1p\log\sum_{j,k}|W_i|_{jk}^pe^{p(u_{i,j}-u_{i-1,k})}$, un log-suma-exp de
funciones afines de $u$, convexo; el máximo sobre unidades de funciones convexas es convexo; y
$\log\Phi$ es la suma de esos términos. *No convexidad en las $D_i$:* reemplazar $D_i$ por $\lambda D_i$
($\lambda>0$) multiplica un factor por $\lambda$ y el siguiente por $1/\lambda$, así que $\Phi$ es
homogénea de grado $0$ en cada $D_i$. Una función convexa en un cono abierto convexo y homogénea de
grado $0$ es constante (si $a,b$ están en el cono, $\lambda\mapsto\Phi(a+\lambda b)$ es convexa en
$[0,\infty)$ y tiende a $\Phi(b)$, luego $\Phi(a)\ge\Phi(b)$, y por simetría vale la igualdad). Como
$\Phi$ no es constante en general (en el ejemplo P3.4 con norma de Frobenius,
$\Phi(\mathrm{diag}(1,s)) = s + 1/s$), no es convexa en las $D_i$; su logaritmo tampoco lo es, por el
mismo argumento. La convexidad en $\log D_i$ sugiere tratabilidad.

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

**17. Madurez.** M3 para L2-C50–C55 y L2-C75 (el enunciado (b) de P3.3 y la orientación de P3.5 se
corrigieron tras la verificación cruzada); M1 para P3.A; M0 para P3.B, hasta definir las reglas
admisibles.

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

*Proposición P4.1.* Sean $0<\tau_-\le\tau_+<\infty$ constantes que no dependen de $k$. (i) Si
$\tau_-\le\tau_k\le\tau_+$ para todo $k$, entonces $\mathcal E(D) = \Theta(D^{-\alpha/(\alpha+1)})$. (ii) Si
$\tau_-k^\beta\le\tau_k\le\tau_+k^\beta$ para todo $k$, con $\beta\ge0$, entonces
$\mathcal E(D) = \Theta(D^{-\alpha/(\alpha+1+\beta)})$. Más precisamente, con
$\gamma = \alpha/(\alpha+1+\beta)$ y $\zeta = \zeta(\alpha+1)$, para $D\ge\zeta\tau_+$,
$c_1(D/\tau_-)^{-\gamma}\le\mathcal E(D)\le c_2(D/\tau_+)^{-\gamma}$ con $c_1,c_2>0$ que dependen sólo de
$\alpha$, $\beta$ y $b$. (iii) Si $\tau_k = \tau\,u_k$ con $\tau>0$ y $u_k>0$ fijos, $\mathcal E$ depende de
$(D,\tau)$ sólo a través de $D/\tau$ [DEMOSTRADO-AQUÍ · L2-C61].
*Demostración.* Para $K\ge1$,
$\frac{(K+1)^{-\alpha}}{\alpha} = \int_{K+1}^\infty x^{-(\alpha+1)}dx \le \sum_{k>K}k^{-(\alpha+1)} \le \int_K^\infty x^{-(\alpha+1)}dx = \frac{K^{-\alpha}}{\alpha}$.
(ii) contiene a (i) con $\beta = 0$. La condición $Dp_k\ge\tau_+k^\beta$ equivale a
$k\le K_+ := (D/(\zeta\tau_+))^{1/(\alpha+1+\beta)}$ y $Dp_k\ge\tau_-k^\beta$ a
$k\le K_- := (D/(\zeta\tau_-))^{1/(\alpha+1+\beta)}$, con $\zeta = \zeta(\alpha+1)$. Luego todo
$k\le K_+$ está aprendido y todo $k>K_-$ no lo está, de modo que
$\tfrac{b}{\zeta}\sum_{k>\lfloor K_-\rfloor}k^{-(\alpha+1)}\le\mathcal E(D)\le\tfrac{b}{\zeta}\sum_{k>\lfloor K_+\rfloor}k^{-(\alpha+1)}$,
donde la división por $\tau_\pm$ es legítima porque $0<\tau_-\le\tau_+<\infty$. Si $D\ge\zeta\tau_+$,
entonces $K_-\ge K_+\ge1$, de modo que $\lfloor K_+\rfloor\ge K_+/2$ y $\lfloor K_-\rfloor + 1\le 2K_-$; por
la desigualdad integral,
$\mathcal E(D)\le\tfrac{b}{\zeta\alpha}\lfloor K_+\rfloor^{-\alpha}\le\tfrac{b\,2^\alpha}{\zeta\alpha}K_+^{-\alpha}$ y
$\mathcal E(D)\ge\tfrac{b}{\zeta\alpha}(\lfloor K_-\rfloor+1)^{-\alpha}\ge\tfrac{b\,2^{-\alpha}}{\zeta\alpha}K_-^{-\alpha}$, con
$K_\pm^{-\alpha} = (D/(\zeta\tau_\pm))^{-\gamma}$; eso da la forma precisa y, con ella, los $\Theta$. (iii) Con
$\tau>0$, la condición $Dp_k\ge\tau u_k$ es $(D/\tau)p_k\ge u_k$. ∎

*Hecho conocido.* Para el Algoritmo 1 de `abbe2023leap` (SGD en línea por capas sobre una red de dos
capas, datos gaussianos isotrópicos), $\tilde\Theta(d^{\mathrm{Leap}-1})$ pasos, y por lo tanto otras
tantas muestras, bastan para alinear la primera capa (Teorema 1) y para riesgo final pequeño en
familias concretas de salto $\mathrm{Leap}$: $z_1\cdots z_D$ o $\mathrm{He}_D(z_1)$ con $D\ge2$
(Corolario 1) y las sumas multilineales anidadas de su ecuación (12) con una activación adecuada
(Teorema 2, Corolario 2). Que $\tilde\Theta(d^{\max(\mathrm{Leap}-1,1)})$ sea
además necesario para SGD en línea es parte de su Conjetura 1; las cotas inferiores que prueban son
para modelos CSQ o GD poblacional con ruido (Observación 2). Para minimización del riesgo empírico con
muestras reusadas conjeturan que $n = \tilde\Theta(d^{\max(\mathrm{Leap}/2,1)})$ es óptimo (§4,
discusión) [ESTABLECIDO · L2-C62]. Lo establecido es la garantía para su algoritmo; el exponente ERM es
una conjetura de la fuente.

*Hipótesis de trabajo P4.H.* En la tarea *multitask sparse parity* (`michaud2023quantization`, §3) con
entrenamiento multiépoca, si el cuanto $k$ es una paridad de $\ell_k$ bits entre $d$, entonces existen constantes $0<c_-\le c_+$ y $q\ge0$, que no dependen de $k$ ni de $d$, con
$c_-\,d^{\max(\ell_k/2,1)}\le\tau_k(d)\le c_+\,d^{\max(\ell_k/2,1)}(\log d)^q$, y vale H-ind
[HIPÓTESIS-DE-TRABAJO · L2-C63].

*Conjetura P4.A (colapso e invariancia del exponente).* Bajo P4.H con $\ell_k\equiv\ell$, y con
$s(d) = d^{\max(\ell/2,1)}$: (a) para cada $d$, el exponente de $\mathcal E(D)$ en $D$ es
$\alpha/(\alpha+1)$, independiente de $d$ y de $\ell$; (b) para $D\ge\zeta c_+s(d)(\log d)^q$, las curvas
$\mathcal E(D)$ para distintos $d$, graficadas contra $D/s(d)$, quedan entre dos múltiplos de la misma ley
de potencia $(D/s(d))^{-\alpha/(\alpha+1)}$, cuyo cociente está acotado por $C(\log d)^{q\alpha/(\alpha+1)}$
con $C$ independiente de $d$ [CONJETURA · L2-C64]. Qué se sigue de P4.1 y qué no: (a) sale de P4.1(i) a $d$ fijo;
(b) sale de la forma precisa de P4.1(i) con $\tau_- = c_-s(d)$ y $\tau_+ = c_+s(d)(\log d)^q$. Lo conjetural
es P4.H. Un *colapso exacto* exigiría además una factorización $\tau_k(d) = s(d)\,u_k$ con $u_k$ independiente
de $d$, para aplicar P4.1(iii); P4.H no la da: si el prefactor del primer umbral cambia con $d$, el primer
escalón de $\mathcal E$ se desplaza aun después de reescalar $D$. Hay entonces tres afirmaciones
distintas: exponente de potencia (a), colapso salvo factores logarítmicos (b) y colapso exacto (que no
se afirma).

*Conjetura P4.B (el exponente mide el acoplamiento).* Si la dificultad se acopla al rango, por ejemplo
$\ell_k = 2\lceil\gamma\log_dk\rceil$ para $k\ge2$ (subtareas más raras con paridades más largas),
entonces, en la ventana de $D$ descrita abajo, el exponente pasa a ser $\alpha/(\alpha+1+\gamma)$
[CONJETURA · L2-C65]. Truncación: una paridad entre $d$ bits tiene $\ell_k\le d$, así que a $d$ fijo la
regla sólo vale para $k\le k_{\max}(d)$, con $k_{\max}(d)$ el mayor $k$ con $2\lceil\gamma\log_dk\rceil\le d$;
el modelo tiene entonces finitos cuantos con esa regla y P4.1, que es asintótico en $D\to\infty$ sobre
infinitos cuantos, no se aplica tal cual. Lo que se conjetura es el exponente efectivo en la ventana de
$D$ en que los índices de frontera $K_\pm(D)$ de la prueba de P4.1 cumplen $K_+\ge1$ y $2K_-\le k_{\max}(d)$.
La condición $K_-<k_{\max}(d)$ sola no basta para la cota inferior: con $\lfloor K_-\rfloor = k_{\max}-1$
la cola inferior del modelo truncado tiene un solo término, de orden $k_{\max}^{-(\alpha+1)}$. Con
$2K_-\le k_{\max}$, en cambio, se suma sólo sobre $K_-<k\le2K_-$ (al menos $\lfloor K_-\rfloor\ge K_-/2$
términos, cada uno $\ge(2K_-)^{-(\alpha+1)}$), lo que da una cota inferior $\gtrsim K_-^{-\alpha}$; la cota
superior usa la cola truncada, mayorada por la infinita. Con
P4.H, en esa ventana se aplica así el argumento de P4.1(ii) con $\beta = \gamma$, porque
$d^{\lceil\gamma\log_dk\rceil}\in[k^\gamma, d\,k^\gamma]$ (las constantes dependen de $d$ por el factor $d$ y
por el factor logarítmico de P4.H). La ventana se ensancha cuando $d\to\infty$; la formulación precisa
del límite conjunto en $(d, D)$ queda pendiente.
Moraleja: las intervenciones que cambian la dificultad *uniformemente* (dimensión, cambios de
arquitectura que afectan igual a todas las subtareas) desplazan la curva sin cambiar el exponente; sólo
cambian el exponente las que alteran la relación entre frecuencia y dificultad.

**7. Resultados existentes relacionados.** `michaud2023quantization` (§2–3); `abbe2023leap`,
`abbe2022staircase`, `benarous2021online` (umbrales por exponente); `bahri2021explaining` y
`maloney2022solvable` (exponentes espectrales en el régimen de núcleo: otra fuente de exponentes, que
P4 no cubre).

**8. Ejemplos y contraejemplos.** Ejemplo: umbrales uniformes (Michaud). Posible contraejemplo a la
invariancia sin H-ind: si los cuantos comparten bits en escalera (la paridad $k+1$ extiende la $k$), el
umbral del cuanto $k+1$ cae una vez aprendido el $k$ (`abbe2022staircase`), la regla de umbral deja de
ser independiente y P4.1 no se aplica. Que el exponente cambie (y que pueda ser mayor que
$\alpha/(\alpha+1)$) no está calculado: es el argumento parcial L2-C70 de «Abandonado y negativo», punto 4.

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
| P1. Curva de respuesta al ruido | media — no encontré el uso de la afinidad en la varianza como prueba de régimen, pero no hice búsqueda sistemática y las herramientas (Stein, calor) son clásicas | media — la recíproca toca la rigidez de funciones biarmónicas | alta — el núcleo (P1.1–P1.4) está demostrado y las conjeturas están separadas; la verificación cruzada obligó a agregar hipótesis (H3, conexión de $U$, $t_0>0$) y a cerrar pasos de P1.4, hechos en esta versión | media — regresión con pérdida cuadrática; clasificación y entropía cruzada quedan fuera | alta — abre pruebas empíricas baratas y una pregunta analítica precisa | media — delimita el dominio de U1 pero no explica el régimen rico | alta — predice la pendiente sin etiquetas (P1.C) y la forma de la curva en ambos regímenes | alta — no usa nada de GAIA | alta — experimentos de pocas corridas; P1.A parece abordable |
| P2. Sesgo implícito variacional | media — Li et al. cubren lo esencial para pérdidas dependientes del tiempo; lo propio es la ponderación y la fórmula de segundo orden | alta — holonomía y expansiones de flujos no autónomos | media — el ejemplo central tiene el resto sin controlar | media — modelos lineales en w = G(x); redes no lineales piden dimensión infinita | alta — conecta corchetes, currículo, orden de datos y fallas de las normas | alta — separa selección variacional de selección dependiente del camino | media — signo y tamaño de la sensibilidad a la ponderación a segundo orden, si P2.B vale | alta — no usa nada de GAIA | media — el resto riguroso es estándar pero no inmediato; P2.A es difícil |
| P3. Certificados composicionales | baja — cancelaciones y norma de caminos son conocidas; lo propio es la formulación funtorial y las simetrías de interfaz | media — conecta funtores laxos, órbitas y cotas por márgenes | alta — resultados elementales y completos; el enunciado (b) de P3.3 era falso tal como estaba y se corrigió, y P3.B bajó a M0 por falta de definición | media — constante de Lipschitz global; falta la versión restringida a los datos | media — P3.B todavía no es una pregunta precisa (falta definir las reglas admisibles; M0, P3, puntos 6 y 17); una vez definidas hay varias rutas | media — ubica dónde se pierde la explicación en profundidad | baja — P3.A es empírica y cualitativa | alta — dialoga con marcos composicionales (Para) sin depender de GAIA | alta — P3.A es una medición directa; P3.B media |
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

## Respuesta a la verificación

Respuesta a las 15 observaciones de la verificación cruzada de la Fase II. Todas se aplicaron; no hay
observaciones rechazadas. Para corregir localizadores se releyeron las fuentes primarias citadas por el
verificador. Como consecuencia, `kearns1998sq`, `barron1993universal` y `efron2004estimation` pasan a
verificadas.

1. **P3.3(b) y P3.5 (L2-C52, C55).** Aplicada. El paso era falso tal como estaba; (b) se reemplazó por la
   condición exacta (imagen de la capa en el subespacio fijo de $D$), con la distinción entre familia y
   peso particular, el ejemplo $W_1 = W_2 = I_2$, $D = \mathrm{diag}(2,1)$ y su prueba. P3.5 adopta la
   orientación de Cruttwell et al. §6 (componente $Q\to P$ para una celda de $(P,f)$ a $(Q,g)$), declarada
   en el texto. (a), (c) y (d) no cambian. Dónde: P3, punto 6; `CLAIMS.toml` C52 y C55.
2. **P1.3 (L2-C32).** Aplicada. Se agregó la hipótesis H3 (predictor $C^2$ con mayorante local en $L^2$),
   con la justificación de derivar bajo la integral y el contraejemplo sin H3. El vínculo con Efron se
   presenta como analogía en un claim propio ($\mathrm{tr}(S)$ frente a $\mathrm{tr}(S^\top S)$, factor
   $1/\sigma^2$). Dónde: P1, puntos 5 y 6; L2-C39 nuevo.
3. **P1.4 (L2-C35).** Aplicada. (i) se cierra con un paso explícito a un único conjunto nulo
   (racionales y continuidad); (ii) con un argumento débil con funciones de prueba no negativas, sin
   mayorante; se exige $U$ conexo. Dónde: P1, punto 6; `CLAIMS.toml` C35.
4. **Ejemplo 8(c) de P1 (L2-C33).** Aplicada. C33 queda sólo para la umbralización (curva no afín); el
   descenso por signo va como L2-C72 (regla no afín, curva posiblemente afín, con el cálculo de un paso).
   Dónde: P1, punto 8.
5. **P1.1–P1.2 (L2-C30, C31).** Aplicada. Se declaran el ruido original gaussiano centrado e
   isotrópico, independiente, y el promedio sobre ambos ruidos; el centro $y_{\rm obs}$ con etiquetas
   fijadas; la media condicional nula del ruido de prueba; y $f^*\in L^2(P)$ en H1. En P1.2 se fija $T$
   primero, y en (c) se pide $t_0>0$ (o continuidad en $0$). Dónde: P1, puntos 4–6.
6. **P3.1 (L2-C50).** Aplicada. Hay desigualdad multiplicativa sin división, y $\kappa$ y el cociente sólo
   con denominador positivo y finito; también en P3.A. Dónde: P3, puntos 4 y 6.
7. **P4.1 (L2-C61).** Aplicada. Constantes uniformes $0<\tau_-\le\tau_+<\infty$ y escala $\tau>0$ en
   (iii). Además hay una forma cuantitativa con constantes explícitas, usada en P4.A. Dónde: P4, punto 6.
8. **§0.3, resumen y L2-C03.** Aplicada. Se separan la cota del riesgo (cualquier algoritmo) y la de la
   brecha esperada (algoritmos interpolantes), con el ejemplo del predictor fijo. Al aplicar el lema se
   distinguen la pulverización de $2n$ puntos y la interpolación de una muestra concreta. Dónde: Resumen,
   §0.3, `CLAIMS.toml` C03.
9. **§1.1 (L2-C06 a C08).** Aplicada. El certificado PAC-Bayes (MNIST binario, C06) queda separado de
   la compresión (C76 nuevo, sin certificado no vacío). Se reponen las condiciones de los T. 3.8 y 3.12
   de Hardt et al. («crece la cota superior»). C08 se reescribe con los cuantificadores del T. 4 y la
   definición de sucesión benigna. En la versión de arXiv leída, esa definición no está numerada; se
   cita como §3.1 en lugar de «Def. 5». Dónde: §1.1, §1.8; `CLAIMS.toml`.
10. **§§1.3, 2.1 y P2.A (L2-C11, C25, C44).** Aplicada. Lyu–Li pasa a T. 4.4 en el informe,
    `REFERENCIAS.toml` y `FUENTES.md`. Se agregan las hipótesis del T. 4.9 de Li et al. La dirección «si»
    de P2.A se registra como no demostrada, con la explicación del problema del núcleo de $Z$. En P2,
    puntos 5 y 8(b), se aclara que C43 sigue parcial y que hace falta un resto integrable en el tiempo. Se
    cita la condición del T. 1 de Kunin et al. Dónde: §1.3, §2.1, P2.
11. **§§1.4–1.5 (L2-C14 a C18).** Aplicada. Jacot et al.: dinámica de núcleo frente a §5. Lee et al.:
    ancho $m$, probabilidad sobre la inicialización, $\lambda_{\min}>0$. Chizat–Bach T. 3.3: condicional a
    la convergencia y a la separación inicial. Ghorbani T. 1 (RF) y T. 2 (NT). Damian et al.: cota
    superior para su algoritmo, comparación con la cota inferior para RF/NTK y exclusión de núcleos
    diseñados. Saxe et al.: restricción a entradas blanqueadas y condiciones desacopladas. Dónde: §1.4,
    §1.5.
12. **§1.6 y P4, punto 6 (L2-C19, C62).** Aplicada. Cota $G(w)^2/|H|$; Kearns T. 5 (aprendizaje
    eficiente por SQ); recursos, inicialización y ruido en Abbe–Sandon. En Abbe et al. se distinguen
    Conj. 1, T. 1–2, Cor. 1–2 y Obs. 2, y el exponente ERM se mantiene como conjetura. Dónde: §1.6, P4.
13. **P4.A–B y ejemplo 8 (L2-C63 a C65, C70).** Aplicada. Se separan exponente, colapso salvo factores
    logarítmicos y colapso exacto (que exige factorización y no se afirma). P4.H tiene constantes
    explícitas. P4.B queda truncada ($\ell_k\le d$), con ventana de $D$ y límite conjunto pendiente. El
    ejemplo de escalera se identifica con L2-C70 (cambio de exponente sin calcular). Dónde: P4, puntos
    6 y 8.
14. **Trazabilidad y evaluación.** Aplicada. Registrados: fórmula de volteos (L2-C73, con prueba),
    ausencia de diagnósticos baratos con alcance bibliográfico explícito (L2-C74, argumento parcial) y
    convexidad en $\log D_i$ / no convexidad en $D_i$ con variables y normas especificadas (L2-C75, con
    prueba). En P3.B se retira la identificación de $r=1$ con P3.1 y se declara pendiente la definición de
    reglas admisibles (C58 baja a M0). En P3, punto 4, «funtor monoidal» pasa a «funtor ordinario a la
    categoría de un objeto». Se revisaron las calificaciones de solidez y madurez de P1 y P3. Dónde: P1,
    P3, tabla de evaluación.
15. **Localizadores y alcance bibliográfico.** Aplicada. Zhang et al. como intervención análoga
    (etiquetas de clase); Cohen et al. §§3.1–3.2; Fong et al. T. III.2; Gunasekar et al. con
    inicialización que tiende a cero; factor $1/\sigma^2$ de Efron; «Ben Arous» en `REFERENCIAS.toml` y
    `FUENTES.md`; norma $L^2(\mu)$ y bola acotada en la tasa de Barron (C10). Dónde: §§1.2–1.5, P1, P3;
    `REFERENCIAS.toml`, `FUENTES.md`.

### Ronda 2

Respuesta a las 9 observaciones que la re-verificación dejó pendientes. Todas se aplicaron como
precisiones de alcance; no se agregaron demostraciones nuevas largas ni se rechazó ninguna.

- **3 (L2-C35).** Aplicada: la ficha separa (i) biarmonicidad de $h_x$ y de $m_2$ y (ii)–(iii) afinidad sólo de las predicciones $h_x$, con el ejemplo $m_2(y)=y^2$; el enunciado de P1.4 ya lo decía.
- **4 (L2-C33, L2-C72).** Aplicada: P1, punto 8(b), exige $\tau>0$ y anota el caso $\tau=0$; en 8(c) la no constancia de la regla se prueba para todo $T\ge1$ con $y>\eta T$ e $y<-\eta T$; fichas actualizadas.
- **5 (L2-C30).** Aplicada: P1, punto 4, declara la semilla $\xi$ independiente del par $(Z_0,Z_1)$, con el contraejemplo $\xi=\mathrm{sign}\,Z_0$, y la condición de prueba $\mathbb E[\varepsilon'\mid x,\text{entrenamiento}]=0$, garantizada por un par de prueba independiente.
- **9 (L2-C08).** Aplicada: §1.1 separa los casos $k^*\ge n/c_1$ (incluido $k^*=\infty$, sólo $\mathbb E R\ge\sigma^2/c$) y $k^*<n/c_1$ (cotas en $k^*/n+n/R_{k^*}$, la superior con la hipótesis sobre $\delta$), y sitúa el peor caso en el modelo gaussiano del final del teorema; ficha y `bartlett2020benign` actualizadas.
- **10 (Resumen).** Aplicada: el ejemplo no conmutativo de P2 se anuncia con las dos condiciones de P2, punto 8(b) (existencia del límite interpolante y resto integrable en el tiempo).
- **11 (L2-C16).** Aplicada: §1.4, la ficha y `damian2022representations` agregan $\operatorname{rank}(\mathbb E\nabla^2f^*)=r$ (Supuesto 2), la omisión de factores logarítmicos y la dependencia del condicionamiento.
- **12 (L2-C19, L2-C62).** Aplicada: «aprende monomios» se restringe a la alineación (T. 1) y a las familias de los Cor. 1 ($z_1\cdots z_D$, $\mathrm{He}_D(z_1)$, $D\ge2$) y Cor. 2 (sumas anidadas de (12)); la cota de Shalev-Shwartz et al. lleva objetivos normalizados y sus pérdidas; en Abbe–Sandon, predictibilidad cruzada que decrece más rápido que cualquier potencia inversa. Fichas y referencias actualizadas.
- **13 (L2-C65).** Aplicada: la ventana de P4.B exige $K_+\ge1$ y $2K_-\le k_{\max}(d)$, con la cota inferior sumada entre $K_-$ y $2K_-$ y la explicación de por qué $K_-<k_{\max}$ no basta; el exponente en el límite conjunto sigue como conjetura.
- **14 (Evaluación de P3).** Aplicada: la fila de P3 ya no llama a P3.B «pregunta precisa»; dice que falta definir las reglas admisibles (M0), en concordancia con P3, puntos 6 y 17.

### Ronda 3

- Ronda 3: observación 10 aplicada (se suprime «a primer orden y» en el resumen; la ficha de L2-C43 dice «cálculo a segundo orden en ε», porque la primera dependencia de $c$ aparece en $\varepsilon^2ab\,c/(1+c)$).
