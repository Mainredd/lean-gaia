# L4 — Informe independiente (Fase II)

- Rol: L4 — Marcos matemáticos alternativos
- Agente / modelo / esfuerzo: Claude Code / Claude Opus 5.5 (`claude-opus-5-5`) / high
- Commit base: `43d89e211bf16d66c8bcf62c95a628a05dbea226`
- Registro: claims en `CLAIMS.toml` (L4-C01, …), referencias en `REFERENCIAS.toml` (vista: `FUENTES.md`), avance en `CHECKPOINT.toml`.

Convenciones. Las etiquetas siguen `../PROTOCOLO.md`: cada afirmación sustantiva
lleva `[ETIQUETA · L4-Cnn]`. Las citas van por clave de `REFERENCIAS.toml`
entre corchetes, p. ej. `[watanabe2012wbic]`. «Verificada» quiere decir que se
leyó el PDF de arXiv o el archivo de `fuentes/` y se anotó la ubicación. Ninguna
afirmación de originalidad se apoya en no haber encontrado antecedentes. Este
informe no contiene cálculos numéricos: todo lo que se afirma como resultado
propio se demuestra a mano en el texto.

## Resumen

**Qué se investigó.** Cinco marcos no categóricos para fenómenos del aprendizaje
con enunciado matemático preciso: geometría singular (umbral log-canónico real,
P1), geometría de la parametrización y descenso espejo (P2), estabilidad del
descenso discreto (P3), topología del paisaje módulo simetrías (P4) y campo
medio (P5). Para compararlos fijé un criterio operativo de explicación
(invariante, teorema, predicción contrafáctica e invariancia ante cambios de
descripción; C01). Resultó que los cinco estudian la misma aplicación de
realización $R:\Theta\to\mathcal F$ desde ángulos distintos (C10).

**Qué se encontró.** Todos los resultados propios se demuestran en modelos chicos,
sobre todo redes lineales escalares, y ninguno se presenta como original.
(P1) El RLCT local quedaría entre $r/2$ y $r/2+(d-r)/4$, con $r$ el rango del
hessiano, y las dos cotas se alcanzan; el argumento queda parcial porque usa
una caracterización por la abscisa de convergencia cuya mitad de divergencia no
está probada (C15, C20). En $\langle a,b\rangle x$ el
RLCT es $\tfrac12$ para todo ancho; con verdad nula, el ancho cambia sólo la
multiplicidad (C19, C26). El RLCT no es aditivo bajo composición en serie (C64).
(P2) En el caso cuadrado, que el flujo de gradiente reparametrizado sea un
descenso espejo equivale a una simetría de Codazzi de la métrica empujada
(C27). Eso da un criterio para precondicionadores (C33) y muestra que las
únicas parametrizaciones cuadráticas conmutantes son redes diagonales salvo
rotación (C67). (P3) La agudeza mínima sobre la fibra de una función es
invariante por simetrías, a diferencia de la agudeza de un punto (C40). En
$\langle a,b\rangle x$, si el descenso converge a un mínimo global, la función
aprendida es la misma para todo paso; el paso sólo decide si existen mínimos
linealmente estables que la realicen (C42). Además es falso que el límite del descenso minimice la pérdida
sobre la región linealmente estable (C44, refutado). (P4) En
$\langle a,b\rangle x$, los subniveles $S_t$ con $0\le t<c^2$ son conexos si y
sólo si $h\ge2$ (C48).
La conexión lineal módulo permutaciones con signo aparece sólo cuando
$h\to\infty$, por concentración de medidas empíricas, y es independiente de la
conexión topológica (C54). (P5) La convexidad por levantamiento lineal está
disponible para cualquier arquitectura (C58). Lo que explica la convergencia
global en dos capas es una condición de optimalidad cónica más homogeneidad
(C60, C61).

**Qué queda abierto.** El puente entre el RLCT y SGD (C25), el RLCT de redes no
lineales (Pregunta 1.A), el control cuantitativo del sesgo implícito por el
tensor de Codazzi (C35), la descripción en el espacio de funciones del borde de
estabilidad (Pregunta 3.A), la suficiencia de la condición de estabilidad en
ReLU (C43), la versión no lineal de la conexión lineal módulo permutaciones
(C53) y un levantamiento convexo útil para redes profundas (Pregunta 5.A). La
limitación principal de P1 es que es asintótica en $n$ con el modelo fijo
(C28).

## Mapa del terreno

### M0. Qué se toma por «explicación» en este informe

La pregunta de partida 1 (modelización frente a explicación) admite muchas
respuestas filosóficas. Para que la evaluación de las propuestas sea comparable
fijo un criterio operativo, que es una decisión de trabajo y no un resultado.

[HIPÓTESIS-DE-TRABAJO · L4-C01] Un marco matemático *explica* un fenómeno de
aprendizaje cuando provee (E1) un invariante $I$ definido a partir de la
arquitectura/parametrización, el algoritmo y la distribución de datos; (E2) un
teorema que liga $I$ con un observable (error de generalización, convergencia,
solución elegida, tiempo); (E3) una predicción contrafáctica: si se cambia $I$ de
tal modo, el observable cambia de tal otro; y (E4) invariancia de $I$ frente a
cambios de descripción que no cambian el observable (por ejemplo, una
reparametrización que no cambia la función implementada ni la dinámica en el
espacio de funciones). Un marco que sólo reescribe el sistema en otro lenguaje,
sin (E2) y (E3), es una modelización.

El requisito (E4) no es decorativo. Dinh, Pascanu, Bengio y Bengio muestran que
para redes ReLU de una capa oculta la transformación $T_\alpha:(\theta_1,\theta_2)\mapsto(\alpha\theta_1,\alpha^{-1}\theta_2)$
no cambia la función y, en un mínimo cuyo hessiano no es nulo, vuelve
arbitrariamente grande la norma espectral del hessiano
[ESTABLECIDO · L4-C02] [dinh2017sharp] (§3, definición 5, y §4.2, teorema 4). Por lo tanto la
«agudeza» medida por el hessiano no satisface (E4) y no puede ser, sin más, el
invariante de una explicación de la generalización. Este hecho reaparece en P1 y
P3.

### M1. Fenómenos que piden explicación

Se listan sólo fenómenos con un enunciado matemático preciso en la literatura
leída; la lista no es exhaustiva.

- **F1. Generalización con sobreparametrización e interpolación (doble descenso).**
  La curva de riesgo en función de la capacidad tiene un pico en el umbral de
  interpolación y vuelve a bajar después [belkin2018reconciling]. En el modelo
  lineal bien especificado $y=x^\top\beta+\varepsilon$, con entradas $x$ de
  coordenadas i.i.d. centradas, de varianza uno y con momento de orden
  $4+\eta$ finito para algún $\eta>0$, $\|\beta\|=r$, ruido de varianza
  $\sigma^2$ y estimador de mínima norma, cuando $p/n\to\gamma$ el riesgo de
  predicción en exceso $R_X=\mathbb E[(x_0^\top\hat\beta-x_0^\top\beta)^2\mid X]$
  converge casi seguramente a $\sigma^2\gamma/(1-\gamma)$ para $\gamma<1$ y a
  $r^2(1-1/\gamma)+\sigma^2/(\gamma-1)$ para $\gamma>1$
  [ESTABLECIDO · L4-C03] [hastie2019surprises] (teorema 1, proposición 2 y
  ec. (8)). La divergencia en $\gamma=1$ se lee en la fórmula: es una
  explicación completa en el sentido de M0, pero sólo para modelos lineales en
  los parámetros y bajo esas hipótesis de diseño.
- **F2. Sesgo implícito de la optimización.** Entre los infinitos interpoladores,
  el algoritmo elige uno determinado. Para la parametrización
  $\beta=u_+^{2}-u_-^{2}$ con inicialización $u_+(0)=u_-(0)=\alpha\mathbf 1$, si
  el límite del flujo de gradiente de la pérdida cuadrática interpola
  ($X\beta_\infty=y$), ese límite es el minimizador de una «hiperentropía»
  $Q_\alpha$ sujeto a $X\beta=y$, que interpola entre la norma $\ell_2$
  ($\alpha\to\infty$) y la $\ell_1$ ($\alpha\to 0$)
  [ESTABLECIDO · L4-C04] [woodworth2020kernel] (teorema 1, caso $w_0=\mathbf 1$;
  la interpolación es una premisa del teorema).
- **F3. Éxito de la optimización no convexa.** En el límite de campo medio de
  redes de dos capas, el flujo de gradiente es un flujo de Wasserstein. Bajo las
  hipótesis 3.2 de Chizat y Bach (dominio $\mathbb R^d$ con $d\ge2$; $\Phi$ y
  $V$ positivamente homogéneos de grado dos, $d\Phi$ localmente Lipschitz y $V$
  semiconvexa; pérdida convexa y diferenciable con diferencial Lipschitz en
  acotados y acotada en subniveles; una regularidad de tipo Sard), si el
  soporte de la inicialización está en una bola $B(0,r_b)$ y separa las esferas
  $r_aS^{d-1}$ y $r_bS^{d-1}$, y el flujo converge en $W_2$, el límite es un
  minimizador global sobre las medidas positivas
  [ESTABLECIDO · L4-C05] [chizat2018global] (teorema 3.3).
- **F4. Conectividad del paisaje.** Mínimos obtenidos por separado se conectan
  empíricamente por caminos de pérdida baja (curvas polinomiales, caminos
  elásticos) [garipov2018loss] [draxler2018essentially]. Para redes lineales cuyas
  capas ocultas son más anchas que $\min(n_1,n_K)$, todos los conjuntos de
  subnivel del riesgo cuadrático son conexos [ESTABLECIDO · L4-C12]
  [freeman2016topology]. Entezari et al. conjeturan, con apoyo empírico y un
  resultado para una capa oculta ancha en la inicialización, que módulo
  permutaciones de neuronas no hay barrera en la interpolación lineal entre
  soluciones de SGD [ESTABLECIDO · L4-C13] [entezari2021role] (lo establecido es
  que la conjetura fue formulada y apoyada así; la conjetura sigue abierta).
- **F5. Efecto del paso de aprendizaje.** El descenso por gradiente con paso
  $\eta$ suele operar en el «borde de estabilidad»: la agudeza sube hasta
  $\approx 2/\eta$ y se queda ahí [ESTABLECIDO · L4-C06] [cohen2021gradient].
  Hay un mecanismo propuesto de autoestabilización [damian2022selfstabilization]
  y, en la factorización escalar $\min\frac12(\mu-xy^\top)^2$, el descenso con
  paso $h$ grande (hasta $h\le\min\{4/(\|x_0\|^2+\|y_0\|^2+4\mu),\,1/(3\mu)\}$,
  para casi toda inicialización) converge a un mínimo global con
  $\|x\|^2+\|y\|^2\le 2/h$ [ESTABLECIDO · L4-C14] [wang2021large].
- **F6. Complejidad bayesiana de modelos singulares.** En modelos donde la
  información de Fisher degenera, la energía libre bayesiana es
  $F_n=nL_n(w_0)+\lambda\log n-(m-1)\log\log n+O_p(1)$, con $\lambda$ el umbral
  log-canónico real (RLCT) y $m$ su multiplicidad [ESTABLECIDO · L4-C07]
  [watanabe2012wbic], y el error de generalización bayesiano esperado es
  $\lambda/n+o(1/n)$ [ESTABLECIDO · L4-C08] [watanabe2010asymptotic].

### M2. Marcos considerados y decisión

| Marco | Estructuras | Fenómeno que toca | Decisión |
|---|---|---|---|
| Geometría algebraica real (teoría singular del aprendizaje) | ceros de la divergencia $K$, resolución de singularidades, función zeta $\int K^z\varphi$ | F6, F1 en versión bayesiana | **P1** |
| Geometría riemanniana/hessiana de la parametrización | métrica empujada $\partial G\,\partial G^\top$, potenciales de Legendre, divergencias de Bregman | F2 | **P2** |
| Sistemas dinámicos discretos | estabilidad lineal de puntos fijos de $\theta\mapsto\theta-\eta\nabla L$ | F5, F2 | **P3** |
| Topología (Morse, componentes conexas, cocientes por grupos) | conjuntos de subnivel, acción del grupo de simetrías de la parametrización | F4 | **P4** |
| Transporte óptimo / campo medio | flujos de Wasserstein en $\mathcal P(\Theta)$, convexidad en la estructura lineal | F3 | **P5** |
| Matrices aleatorias | ley de Marchenko–Pastur, resolventes | F1 | mapa (C03); no hay propuesta nueva propia |
| Teoría de la información | información mutua $I(S;W)$ | F1 | mapa; ver C09 |
| Geometría tropical | polinomios tropicales, regiones lineales | expresividad | abandonado (ver «Abandonado y negativo») |
| Dualidad convexa finita | programas cónicos equivalentes a redes ReLU de dos capas | F3 | absorbido en P5 |

Sobre teoría de la información: si la pérdida es $\sigma$-subgaussiana, el
error de generalización esperado está acotado por $\sqrt{2\sigma^2 I(S;W)/n}$
[ESTABLECIDO · L4-C09] [xu2017information]. Es un invariante (E1) con su
teorema (E2), pero la cota no distingue arquitecturas a menos que se calcule
$I(S;W)$ para cada algoritmo, y ese cálculo es el problema entero; no se
desarrolla acá.

### M3. Hilo común: la aplicación de realización

Las cinco propuestas resultaron ser estudios de un mismo objeto desde cinco
ángulos, y conviene decirlo de entrada. Sea $\Theta$ el espacio de parámetros,
$\mathcal F$ un espacio de funciones y $R:\Theta\to\mathcal F$ la *aplicación de
realización* (el parámetro $\theta$ va a la función que la red implementa).

[HIPÓTESIS-DE-TRABAJO · L4-C10] Una parte importante de lo que se sabe explicar
del aprendizaje profundo es geometría de $R$: sus fibras y el grupo de simetrías
que las recorre (P4), sus puntos singulares, donde $dR$ pierde rango (P1), la
métrica que induce en la imagen al empujar el flujo de gradiente (P2) y el
hessiano normal a las fibras, que gobierna la estabilidad del descenso discreto
(P3); el campo medio (P5) es la elección de un $\Theta$ en el que $R$ se vuelve
lineal. Cada propuesta estudia un invariante de $R$ y pregunta qué teorema lo
liga a un observable.

Lo que sigue es lectura directa de [fong2017backprop]. En `Para` (definición
III.1) los morfismos son clases de funciones parametrizadas diferenciables
$I:\mathbb R^p\times\mathbb R^n\to\mathbb R^m$, y el funtor
$L_{\varepsilon,e}:\texttt{Para}\to\texttt{Learn}$ (teorema III.2) construye la
actualización con el gradiente euclídeo de $I$. En `Learn` (§II, proposición
II.4) un aprendiz es una cuaterna $(P,I,U,r)$ con $P$ un conjunto, y dos
aprendices se identifican si una biyección de conjuntos $f:P\to P'$ entrelaza
$I$, $U$ y $r$ [ESTABLECIDO · L4-C75] [fong2017backprop].

[INTUICIÓN · L4-C11] Interpretación, no resultado: como esa biyección no tiene
por qué ser continua, un morfismo de `Learn` conserva la clase de conjugación
de la dinámica $U$ y las fibras de $p\mapsto I(p,\cdot)$ como conjuntos, pero
no la topología ni la estructura diferenciable de $P$; por lo tanto no
conserva como invariantes del morfismo la métrica, el rango de $dR$, el
espectro de la linealización de $U$ en un punto fijo ni la estructura analítica
de las fibras, que es la información que usan los resultados explicativos de
este informe. De GAIA [mahadevan2024gaia] leí el resumen (organización
simplicial de módulos, llenado de cuernos, coálgebras, extensiones de Kan) y no
encontré allí esa información. No afirmo que una categoría enriquecida no pueda
registrarla. Es una respuesta parcial a la pregunta de partida 6.

### M4. Fuentes

Las fuentes primarias usadas están en `FUENTES.md`. Se leyeron los PDF de arXiv
de todas las referencias marcadas como verificadas; las que no se pudieron leer
completas (libros, artículos de revista sin versión abierta) van como
pendientes y en ningún caso sostienen solas un resultado de este informe.

## Propuestas

### P1. Geometría singular de la realización: el umbral log-canónico como complejidad invariante y su relación con el hessiano

**1. Título.** El umbral log-canónico real (RLCT) como invariante de complejidad
efectiva; cotas por el rango del hessiano y ejemplos en redes lineales.

**2. Fenómeno de origen.** Dos hechos que no encajan con la teoría regular. (a)
En un modelo regular el coeficiente de $\log n$ en la energía libre es
$\lambda=\tfrac d2$, el del BIC (C07; también lo daría el Teorema 1.3 con
$r=d$, cuyo argumento queda parcial); en modelos
singulares es el RLCT, que puede ser mucho menor: $\lambda=\tfrac12$ con $d=2h$
parámetros en el ejemplo de C19. (b) Las medidas de
«planitud» basadas en el hessiano, usadas para explicar por qué ciertos mínimos
generalizan, no son invariantes (C02). Se busca un invariante que mida la
complejidad efectiva de un mínimo, que no dependa de la parametrización y que
tenga un teorema que lo ligue al error.

**3. Motivación matemática.** Cuando la información de Fisher degenera, el
conjunto de parámetros óptimos $W_0=\{K=0\}$ es una variedad analítica singular y
la aproximación de Laplace falla. La teoría singular del aprendizaje
reemplaza «número de parámetros» por el polo mayor de la función zeta
$\zeta(z)=\int K(w)^z\varphi(w)\,dw$, que se calcula resolviendo las
singularidades de $W_0$.

**4. Definiciones y estructuras.** Modelo $p(y\mid x,w)$, verdad $q$,
$w\in W\subset\mathbb R^d$ compacto, prior $\varphi$ suave, $K(w)\ge 0$ la
divergencia de Kullback–Leibler, analítica. $\zeta(z)$ se extiende a una función
meromorfa con polos reales negativos racionales; $-\lambda$ es el polo mayor
(el RLCT) y $m$ su orden [watanabe2010asymptotic]. Convención: $K$ no es
idénticamente nula (en ningún entorno de los puntos considerados); si
$K\equiv0$, $\zeta$ es constante en $\operatorname{Re}z>0$ y no hay polo mayor,
así que $\lambda$ no está definido. Teorema de forma estándar: bajo las
condiciones fundamentales (1)–(4) de Watanabe (en particular, (1) $W$ compacto
de interior no vacío y semianalítico, $W=\{\pi_1\ge0,\dots,\pi_k\ge0\}$ con
$\pi_j$ analíticas; (2) $\varphi=\varphi_1\varphi_2$ con $\varphi_1\ge0$
analítica y $\varphi_2>0$ de clase $C^\infty$; (3) el modelo es analítico en un
abierto $W'\supset W$; (4) la condición (15) del artículo), existe una
aplicación analítica propia $g:M\to W'_\epsilon$ tal que en cada carta local
$K(g(u))=u_1^{2k_1}\cdots u_d^{2k_d}$, con algún $k_j\ne0$, y
$\varphi(g(u))|g'(u)|=b(u)\,|u_1^{h_1}\cdots u_d^{h_d}|$ con $b>0$, y entonces
$\lambda=\min_\alpha\min_j\frac{h_j+1}{2k_j}$ y $m$ es la mayor cantidad de
índices que realizan el mínimo [ESTABLECIDO · L4-C16] [watanabe2012wbic]
(§3, teorema 1, ecs. (18)–(19)). Para la afirmación global hace falta la
condición (1) sobre el dominio; en los puntos interiores con $\varphi>0$ uso la
misma forma monomial restringida a un entorno. El
*RLCT local* $\lambda(w^*)$ es el de $K$ con el prior restringido a un entorno
chico de $w^*$ (en un punto del borde de $W$, el entorno se interseca con $W$);
el RLCT global es el mínimo de los locales sobre $W_0$
[ESTABLECIDO · L4-C22] [lau2023local]. Notación: para $K\ge 0$ analítica, no
idénticamente nula cerca de un punto interior, y $\varphi>0$ cerca de él,
escribo $\lambda(K)$ y $m(K)$ para los valores locales.

**5. Hipótesis.** Verdad realizable ($\min K=0$), modelo analítico, prior
positivo en un entorno de los puntos considerados. Para trasladar a error de
generalización: las condiciones fundamentales de Watanabe, que no reviso caso
por caso.

**6. Preguntas y conjeturas.**

- *Pregunta 1.A.* Para $f_w(x)=\sum_{i=1}^h a_i\tanh(b_ix)$ con ruido gaussiano,
  $x\sim N(0,1)$ y verdad $f^*$ realizable con $h^*<h$ neuronas, calcular
  $\lambda(h,h^*)$ y $m(h,h^*)$. Es el primer caso no lineal en el que (E3) daría
  una predicción cuantitativa de cuánto cuesta cada neurona sobrante.
- *Conjetura 1.B.* Proceso: sea $W\subset\mathbb R^d$ una bola cerrada,
  $L\ge0$ analítica en un entorno de $W$, no idénticamente nula, con
  $W_0=\{L=0\}$ no vacío y contenido en el interior de $W$, y sea
  $\Sigma:W\to\mathbb R^{d\times d}$ suave, simétrica, con
  $\Sigma\succeq\sigma_0I$ para algún $\sigma_0>0$. Para $\eta>0$ considero la
  aproximación por difusión de SGD, reflejada en $\partial W$:
  $d\theta_t=-\nabla L(\theta_t)\,dt+\sqrt{2\eta}\,\Sigma(\theta_t)^{1/2}dB_t$.
  Medida estacionaria: supongo que es única y la llamo $\mu_\eta$; la cota
  $\Sigma\succeq\sigma_0I$ excluye las medidas concentradas en un mínimo exacto,
  que darían probabilidad uno a todo subnivel. Exponente, con este orden de
  límites (primero el reescalado en $\eta$, después $t$):
  $\lambda'(\Sigma)=\lim_{t\downarrow0}\lim_{\eta\downarrow0}\log\mu_\eta(\{L<t\eta\})/\log t$,
  cuando los límites existen. Conjeturo que (i) $\lambda'(I)=\lambda$, el RLCT de
  $L$ con prior uniforme en $W$ (con $\Sigma=I$ la medida estacionaria es la de
  Gibbs $\propto e^{-L/\eta}$), y (ii) existen $L$ con $W_0$ singular y
  $\Sigma=\sigma_0^2I+\nabla^2L$ (ruido isótropo más un término proporcional al
  hessiano) con $\lambda'(\Sigma)\neq\lambda$ [CONJETURA · L4-C25]. Refutaría
  (ii) probar que $\lambda'(\Sigma)=\lambda$ para toda $\Sigma$ de esa forma; un
  ejemplo explícito con $\lambda'\ne\lambda$ la confirmaría. Si
  $\lambda'\neq\lambda$, la complejidad relevante para SGD no es la bayesiana y
  P1 explicaría sólo el aprendizaje bayesiano.

**7. Resultados existentes.** La energía libre y el error bayesiano están
gobernados por $\lambda$ (C07, C08). El RLCT es un invariante birracional
[watanabe2010asymptotic] y el coeficiente de aprendizaje local es invariante por
difeomorfismos locales del espacio de parámetros [ESTABLECIDO · L4-C23]
[lau2023local]; esto es exactamente (E4) de M0, que el hessiano no cumple (C02).
Para redes lineales profundas hay una fórmula cerrada de $\lambda$ en función de
los anchos y del rango de la verdad, debida a Aoyagi, y $\lambda$ decrece con la
profundidad en los experimentos reportados [ESTABLECIDO · L4-C24]
[lau2023local] [aoyagi2024consideration]; para regresión de rango reducido, el
antecedente es [aoyagi2005stochastic]. El libro de referencia es
[watanabe2009algebraic].

**8. Ejemplos y contraejemplos.** Están en 9 (Proposiciones 1.4 y 1.5). El
contraejemplo de Dinh et al. queda así: en $f(x)=\langle a,b\rangle x$ la
transformación $(a,b)\mapsto(\alpha a,\alpha^{-1}b)$ deja $K$ exactamente igual,
luego deja $\lambda$ y $m$ iguales, mientras el autovalor no nulo del hessiano
en un mínimo, $\|a\|^2+\|b\|^2$ (ver P3), recorre a lo largo de la órbita de un
par fijo: $[2\|a\|\|b\|,\infty)$ si $a\ne0$ y $b\ne0$ (el extremo se alcanza en
$\alpha^2=\|b\|/\|a\|$); $(0,\infty)$, sin alcanzar el extremo, si exactamente
uno de los dos es nulo (por ejemplo $h=1$, $c=0$, $(a,b)=(0,1)$, donde el
autovalor es $\alpha^{-2}$); y en el origen la órbita es un punto y el hessiano
es nulo. Para $a,b\ne0$ el extremo $2\|a\|\|b\|$ puede superar $2|c|$ y sólo es
$2|c|$ si $a$ y $b$ son paralelos. Sobre la fibra $\{\langle a,b\rangle=c\}$ el
autovalor recorre $[2|c|,\infty)$ si $c\ne0$, y $(0,\infty)$ fuera del origen si
$c=0$.

**9. Resultados parciales.**

*Lema 1.1 (abscisa de convergencia).* Con las hipótesis de 5 y $K$ no
idénticamente nula,
$\lambda=\sup\{s\ge0:\int K^{-s}\varphi<\infty\}$, y $\int K^{-\lambda}\varphi=\infty$
[ARGUMENTO-PARCIAL · L4-C15]. Está demostrada sólo la mitad de finitud:
$\int K^{-s}\varphi<\infty$ para $s<\lambda$. Falta la divergencia para
$s\ge\lambda$ (ver el final de la demostración).

*Demostración.* Por C16, tras una partición de la unidad subordinada a las
cartas, $\int K^{-s}\varphi$ es una suma finita de integrales
$\int_{[-\delta,\delta]^d}\prod_j |u_j|^{h_j-2k_js}\,b(u)\chi(u)\,du$, con $b>0$ y
$\chi\ge0$ la función de corte. Como $b\chi$ es acotada, cada integral es finita
si $h_j-2k_js>-1$ para todo $j$, es decir si $s<\frac{h_j+1}{2k_j}$ para todo $j$
con $k_j>0$; luego $\int K^{-s}\varphi<\infty$ para $s<\lambda$. Para la
divergencia no hace falta la partición: como $g$ es un difeomorfismo fuera de un
conjunto de medida nula,
$\int K^{-s}\varphi=\int_M(K\circ g)^{-s}(\varphi\circ g)|g'|\,du$ es mayor o igual
que la integral sobre un cubo chico alrededor del origen de una carta que
realiza el mínimo, donde $b\ge c>0$, y esa integral diverge para $s\ge\lambda$.
*Hueco (señalado en la re-verificación).* El dominio de integración
transformado es $g^{-1}(W)$, no $M$, y no está justificado que el cubo de una
carta que realiza el mínimo (o algún sector suyo que realice el mismo
exponente) esté contenido en $g^{-1}(W)$. Globalmente el paso es falso tal como
está escrito: en el disco de C74, con $K=x^2$ ya monomial, la integral sobre el
cubo diverge en $s=\tfrac12$ y la del disco es finita. En el caso local (punto
interior con $\varphi>0$ cerca) la inclusión tampoco está probada en este
informe. Hasta cerrarla, la caracterización queda como argumento parcial y
arrastra a los resultados que la usan (Lema 1.2, Teorema 1.3, Proposición
1.5(a)). □

*Lema 1.2 (comparación).* Sean $K_1,K_2\ge0$ analíticas cerca de un punto
interior $w^*$, no idénticamente nulas cerca de él, con ceros en $w^*$. (a) Si $K_2\le CK_1$ cerca de $w^*$, entonces
$\lambda(K_2)\le\lambda(K_1)$. (b) Si $c\,K_1\le K_2\le C K_1$, entonces
$(\lambda,m)(K_1)=(\lambda,m)(K_2)$. (c) Si $\Phi$ es un difeomorfismo analítico
local con $\Phi(w^*)=v^*$ y $K'$ es analítica cerca de $v^*$ con
$K=K'\circ\Phi$, entonces $(\lambda,m)(K)=(\lambda,m)(K')$
[ARGUMENTO-PARCIAL · L4-C17]. Lo que falta es la mitad de divergencia del Lema
1.1, que (a) usa para pasar de la comparación de integrales a la de
$\lambda$; (b) y (c) dependen de (a).

*Demostración.* (a) Para $s>0$, $K_2^{-s}\ge C^{-s}K_1^{-s}$; si
$\int K_2^{-s}\varphi<\infty$ entonces $\int K_1^{-s}\varphi<\infty$, y se aplica el
Lema 1.1. (b) Por (a) en los dos sentidos, $\lambda$ coincide. Para $z$ real en
$(-\lambda,0)$, $\zeta_{K_2}(z)$ queda entre $C^{z}\zeta_{K_1}(z)$ y
$c^{z}\zeta_{K_1}(z)$; como $\zeta_{K_i}(z)\sim c_i(z+\lambda)^{-m_i}$ cuando
$z\downarrow-\lambda$ y $c^z,C^z$ quedan acotadas entre constantes positivas,
$m_1=m_2$. (c) El cambio de variables da
$\int K^{z}\varphi\,dw=\int K'^{z}\,(\varphi\circ\Phi^{-1})\,|\det D\Phi^{-1}|\,dv$, y
el nuevo prior es suave y positivo cerca de $v^*$; $\lambda$ y $m$ no dependen
del prior positivo elegido, por el mismo argumento que (b). ∎

*Proposición 1.4 (redes lineales escalares).* Prior uniforme.
(a) Para $K(w)=(w_1\cdots w_k)^2$ en $[-1,1]^k$: $\lambda=\tfrac12$, $m=k$
[DEMOSTRADO-AQUÍ · L4-C18].
(b) Para $f(x)=\langle a,b\rangle x$ con $a,b\in\mathbb R^h$, verdad $0$ y
$K=\langle a,b\rangle^2$ (salvo constante) en la bola unidad de $\mathbb R^{2h}$:
$\lambda=\tfrac12$ para todo $h$; $m=2$ si $h=1$ y $m=1$ si $h\ge2$
[DEMOSTRADO-AQUÍ · L4-C19].

*Demostración.* (a) $\zeta(z)=\big(\int_{-1}^1|t|^{2z}dt\big)^k=\big(\tfrac{2}{2z+1}\big)^k$,
con un único polo, de orden $k$, en $z=-\tfrac12$.
(b) Con $u=(a+b)/\sqrt2$, $v=(a-b)/\sqrt2$ (cambio ortogonal),
$\langle a,b\rangle=\tfrac12(|u|^2-|v|^2)$ y la bola se conserva. En coordenadas
polares en cada factor ($|u|=r$, $|v|=s$) y luego $r=\rho\cos\theta$,
$s=\rho\sin\theta$ con $\theta\in[0,\pi/2]$:
$$\zeta(z)=c_h\,4^{-z}\int_0^1\rho^{4z+2h-1}d\rho\int_0^{\pi/2}|\cos2\theta|^{2z}(\cos\theta\sin\theta)^{h-1}d\theta=\frac{c_h\,4^{-z}}{4z+2h}\,I(z),$$
con $c_h>0$ el producto de las áreas de las esferas ($c_1=4$). El integrando de
$I$ sólo es singular en $\theta=\pi/4$, donde $|\cos2\theta|=2|t|\,g(t)$ con
$t=\theta-\pi/4$ y $g$ analítica, $g(0)=1$; así
$I(z)=\int_{-\varepsilon}^{\varepsilon}|t|^{2z}G(t,z)\,dt+(\text{entera})$ con
$G(0,z)=4^{z}2^{1-h}>0$, y como $G(t,z)-G(0,z)=O(|t|)$, $I$ tiene en
$z=-\tfrac12$ un polo simple de residuo $G(0,-\tfrac12)\neq0$ y es holomorfa en
$\operatorname{Re}z>-1$ fuera de ese punto. El factor $1/(4z+2h)$ tiene un polo
simple en $z=-h/2$. Si $h=1$, los dos polos caen en $-\tfrac12$: polo doble,
$m=2$. Si $h\ge2$, $-h/2\le-1<-\tfrac12$ y en $-\tfrac12$ el factor
$1/(4z+2h)=1/(2h-2)$ es finito y no nulo: polo simple, $m=1$. ∎

*Teorema 1.3 (cota por el rango del hessiano).* Sea $K\ge0$ analítica cerca de
$w^*\in\mathbb R^d$, no idénticamente nula cerca de $w^*$, con $K(w^*)=0$, y sea $r=\operatorname{rango}\nabla^2K(w^*)$.
Entonces
$$\frac r2\;\le\;\lambda(w^*)\;\le\;\frac r2+\frac{d-r}4,$$
y las dos cotas se alcanzan [ARGUMENTO-PARCIAL · L4-C20]. Los pasos 1–2
(escisión y orden 4) son completos, y el ejemplo $(ab)^2$ del paso 4 es la
cuenta explícita de la Proposición 1.4(a); el paso 3 y los otros dos ejemplos
del paso 4 usan los Lemas 1.1–1.2, que quedan parciales.

*Demostración.* Paso 1 (escisión). $w^*$ es mínimo, así que
$H=\nabla^2K(w^*)\succeq0$. En coordenadas lineales $(x,y)\in\mathbb R^r\times\mathbb R^{d-r}$
centradas en $w^*$, $H=\operatorname{diag}(H_x,0)$ con $H_x\succ0$. Como
$\partial_x^2K(0,0)=H_x$ es invertible, el teorema de la función implícita
analítico da $\xi(y)$ analítica con $\xi(0)=0$ y $\partial_xK(\xi(y),y)=0$. La
fórmula de Taylor con resto integral en $x$ alrededor de $\xi(y)$ da
$K(x,y)=K(\xi(y),y)+(x-\xi(y))^\top A(x,y)(x-\xi(y))$ con
$A=\int_0^1(1-t)\,\partial_x^2K(\xi(y)+t(x-\xi(y)),y)\,dt$ analítica y
$A(0,0)=H_x/2\succ0$. Con $x'=A(x,y)^{1/2}(x-\xi(y))$ (la raíz cuadrada es
analítica cerca de una matriz definida positiva), $\Phi:(x,y)\mapsto(x',y)$ es un
difeomorfismo analítico local y $K\circ\Phi^{-1}(x',y)=|x'|^2+g(y)$ con
$g(y)=K(\xi(y),y)\ge0$.
Paso 2 ($g$ es de orden 4). El hessiano de $g$ en $0$ es el complemento de
Schur $H_{yy}-H_{yx}H_{xx}^{-1}H_{xy}=0$, y $g(0)=0$, $\nabla g(0)=0$. Si la parte
cúbica $c(y)$ de $g$ no fuera nula, como $c(-y)=-c(y)$ habría $y_0$ con
$c(y_0)<0$, y $g(ty_0)=t^3c(y_0)+O(t^4)<0$ para $t>0$ chico, absurdo. Luego
$g(y)\le C|y|^4$ cerca de $0$.
Paso 3 (comparación). Por el Lema 1.2(c) basta acotar $\lambda(|x'|^2+g)$;
$|x'|^2+g$ no es idénticamente nula porque $K$ no lo es y $\Phi$ es un
difeomorfismo. Cota superior: $|x'|^2+g\le C'(|x'|^2+|y|^4)$, y
$|x|^2+|y|^4$ es un germen no nulo en $\mathbb R^d$ ($d\ge1$), así que el Lema
1.2(a) da $\lambda\le\lambda(|x|^2+|y|^4)$. Cota inferior: si $r=0$, la cota
$\lambda\ge0$ vale por el Lema 1.1, porque $\lambda$ es un supremo sobre
$s\ge0$ (no se usa la comparación: con $r=0$, $|x|^2$ en cero variables es el
germen nulo, excluido por la convención de 4). Si $r\ge1$,
$|x'|^2\le|x'|^2+g$ y el Lema 1.2(a) da $\lambda(|x|^2)\le\lambda$; por el
Lema 1.1, $\int_{|x|,|y|\le1}|x|^{-2s}dx\,dy<\infty$ sii
$s<r/2$, luego $\lambda(|x|^2)=r/2$. Para la otra, con polares en $x$ (radio
$\rho$) y en $y$ (radio $\sigma$), $\tau=\sigma^2$ y luego
$(\rho,\tau)=R(\cos\alpha,\sin\alpha)$, la integral
$\int(|x|^2+|y|^4)^{-s}$ es, salvo una constante y un factor angular finito,
$\int_0^1R^{-2s+r+\frac{d-r}2-1}dR$, finita sii $s<\frac r2+\frac{d-r}4$ (los
casos $r=0$ y $r=d$ se tratan igual con una sola polar).
Paso 4 (se alcanzan). $K=(x-y^2)^2$ en $\mathbb R^2$ tiene $r=1$ y, con
$x'=x-y^2$, $\lambda=\tfrac12=r/2$. $K=x^2+y^4$ tiene $r=1$ y
$\lambda=\tfrac12+\tfrac14$, la cota superior; $K=(ab)^2$ tiene $r=0$, $d=2$ y
$\lambda=\tfrac12$ (Proposición 1.4(a)), también la superior. ∎

El rango del hessiano en un punto crítico es invariante por difeomorfismos
($H\mapsto J^\top HJ$), pero sus autovalores no lo son. El teorema dice entonces
qué parte de la «planitud» de segundo orden es intrínseca: el rango, y sólo
acota $\lambda$. La diferencia entre las cotas, $(d-r)/4$, mide lo que el
hessiano no ve. Por ejemplo, $f=\langle a,b\rangle x$ en el origen con $h\ge2$
tiene $r=0$ y cota superior $h/2$, pero $\lambda=\tfrac12$: la degeneración real
es mucho mayor que la que permite el segundo orden.

*Proposición 1.5 (verdad en un punto liso de la imagen).* Sea
$K(w)=\|R(w)-f^*\|^2_{L^2(q_X)}$ con $R$ analítica en un abierto $W'$. Digo que
un cero $w^*\in W'$ de $K$ es *liso de dimensión $d_F$* si, cerca de $w^*$,
$R$ es una submersión sobre una subvariedad analítica encajada
$\mathcal M\ni f^*$ de dimensión $d_F$.
(a) Local. Si $w^*$ es liso de dimensión $d_F$, es interior a $W$ y
$\varphi>0$ cerca de $w^*$, entonces $\lambda(w^*)=d_F/2$ y $m(w^*)=1$
[ARGUMENTO-PARCIAL · L4-C21]. La prueba de (a) pasa por el Lema 1.2(b),(c), que
queda parcial.
(b) Global. Supongamos además que $W\subset W'$ cumple la condición (1) de
C16 (compacto, de interior no vacío, semianalítico) y que $K$ y $\varphi$ cumplen
las demás condiciones de C16, de modo que $\zeta$ es meromorfa; que $\varphi$ es
acotada en $W$; que todo punto de $W_0=\{w\in W:K(w)=0\}$ es liso de dimensión
$d_F$ (como punto de $W'$, también los del borde de $W$); y que algún
$w^*\in W_0$ es interior a $W$ con $\varphi>0$ cerca de él (condición de
soporte). Entonces el RLCT global es $d_F/2$ y su multiplicidad es $1$
[DEMOSTRADO-AQUÍ · L4-C76]. La prueba de (b) no usa los Lemas 1.1–1.2: usa
sólo las coordenadas locales del primer paso de (a) y sus propias cotas de dos
lados.

*Demostración.* (a) Con una carta $\psi$ de $\mathcal M$ en $f^*$, la distancia en
$L^2$ restringida a $\mathcal M$ es comparable a $|\psi(\cdot)-\psi(f^*)|$
(encaje). $\psi\circ R$ es una submersión, así que en coordenadas analíticas
locales $(x,y)\in\mathbb R^{d_F}\times\mathbb R^{d-d_F}$ es $(x,y)\mapsto x$. Luego
$K$ es comparable a $|x|^2$, y por el Lema 1.2(b),(c) $(\lambda,m)=(d_F/2,1)$.
(b) Sea $s\in(0,d_F/2)$. Por el primer paso de (a) (submersión y encaje, sin
el Lema 1.2), cada punto de $W_0$ tiene un entorno abierto
$U\subset W'$ (un entorno en $W'$, sin intersecarlo con $W$) con coordenadas analíticas
$(x,y)$, $|x|,|y|<\delta$, de jacobiano acotado, en las que
$c_U|x|^2\le K\le C_U|x|^2$. Como $W_0$ es compacto, lo cubren finitos
$U_1,\dots,U_N$, y en $W\setminus\bigcup_iU_i$ vale $K\ge\kappa>0$. Entonces
$$\int_WK^{-s}\varphi\le\sup_W\varphi\Big(\sum_i\int_{U_i}K^{-s}\,dw+\kappa^{-s}\operatorname{vol}W\Big)\le\frac{C}{d_F-2s}+C',$$
porque $\int_{|x|,|y|<\delta}|x|^{-2s}dx\,dy=c\,\delta^{d_F-2s}/(d_F-2s)\cdot\delta^{d-d_F}$.
Integrar sobre $U_i\cap W$ en lugar de $U_i$ sólo achica la integral; ahí entran
los puntos del borde. Por otro lado, si $U^*\subset W$ es un entorno de ese
tipo del punto interior $w^*$ con $\varphi\ge\varphi_0>0$ en $U^*$,
$\int_WK^{-s}\varphi\ge\varphi_0\int_{U^*}K^{-s}\ge c/(d_F-2s)-c'$. Con
$z=-s$ y $d_F-2s=2(z+d_F/2)$, para $z$ real
$$\frac{c}{2(z+d_F/2)}-c'\le\zeta(z)\le\frac{C}{2(z+d_F/2)}+C'\qquad(-d_F/2<z<0).$$
$\zeta$ es holomorfa en $\operatorname{Re}z>-d_F/2$, donde la integral
converge absolutamente ($|K^z|=K^{\operatorname{Re}z}$), y diverge cuando
$z\downarrow-d_F/2$: el polo mayor es $-d_F/2$. Si su orden fuera $m$,
$\zeta(z)(z+d_F/2)^m$ tendería a una constante no nula, y las dos cotas fuerzan
$m=1$. ∎

Sin la condición de soporte, (b) puede fallar aunque $W$ tenga borde liso y
$R$ sea una submersión en todo $W_0$. El enunciado de la versión anterior de
este informe («en los puntos del borde de $W$ la integral es sobre medio
entorno, con los mismos exponentes») es falso [REFUTADO · L4-C74].
Contraejemplo (de la verificación cruzada): $W=\{(x-1)^2+y^2\le1\}$, prior
uniforme, $R(x,y)=x$ y verdad $0$, de modo que $K=x^2$, $d_F=1$ y
$W_0=\{(0,0)\}$ es un punto del borde. La sección de $W$ a altura $x$ tiene
longitud $2\sqrt{2x-x^2}$, así que
$\int_WK^{-s}=\int_0^2x^{-2s}\,2\sqrt{2x-x^2}\,dx$, que cerca de $0$ se comporta
como $\int_0x^{1/2-2s}dx$ y converge si y sólo si $s<3/4$. Sin pasar por el
Lema 1.1: $\zeta(z)=\int_0^2x^{2z}\,2\sqrt{2x-x^2}\,dx$ converge absolutamente,
y es holomorfa, en $\operatorname{Re}z>-3/4$, así que $-\tfrac12$ no es un polo,
y como $\zeta$ es meromorfa (C16) y diverge cuando $z\downarrow-3/4$, el polo
mayor es $-3/4$: el RLCT es $3/4\ne d_F/2=1/2$. La prueba de (b) muestra en general que en un
punto del borde el RLCT es $\ge d_F/2$.

No afirmo que la Proposición 1.5 sea nueva: es el caso que Watanabe llama, si
recuerdo bien, «mínimamente singular»; no localicé el enunciado en las fuentes
leídas, y queda como pendiente de cotejo con [watanabe2009algebraic].

*Corolario 1.6 (el ancho no cuesta).* Para $f(x)=\langle a,b\rangle x+N(0,1)$,
$x\sim N(0,1)$, verdad $c\neq0$ y un prior que cumpla las hipótesis de la
Proposición 1.5(b) (por ejemplo, uniforme en una bola cerrada de radio
$\rho$ con $\rho^2>2|c|$, que contiene en su interior el punto
$a=\pm b=\sqrt{|c|}\,e_1$ de la fibra): el conjunto $\{\langle a,b\rangle=c\}$ es
liso y $R$ es una submersión sobre la recta de pendientes ($d_F=1$; su
diferencial $(b,a)$ no se anula en la fibra), luego
$\lambda=\tfrac12$ y $m=1$ para todo ancho $h$, y por C08 el error de
generalización bayesiano esperado es $1/(2n)+o(1/n)$, igual para $h=1$ que para
$h=1000$, frente a $h/n$ de un modelo regular con $2h$ parámetros. Con verdad
$c=0$ y prior uniforme en la bola unidad centrada en el origen (el caso de la
Proposición 1.4(b), no el prior general de arriba), $\lambda=\tfrac12$ sigue sin
depender de $h$ y lo único que cambia es la multiplicidad, que pasa de $2$
($h=1$) a $1$ ($h\ge2$) y sólo afecta el término $\log\log n$ de la energía
libre [ARGUMENTO-PARCIAL · L4-C26]. Con un prior cuyo soporte no contiene el
origen la multiplicidad puede ser otra: con $h=1$ y prior uniforme en
$[1,2]\times[-1,1]$, la única rama de la fibra en el soporte es $b=0$ con $a$
separado de cero, y el polo en $-\tfrac12$ es simple. Falta verificar
para este modelo las condiciones fundamentales de Watanabe que exige C08, en
particular la condición (4). El corte de la fibra con el borde del soporte ya
no es un hueco: lo resuelve la Proposición 1.5(b) (C76), cuya prueba no
depende de los Lemas 1.1–1.2.

**10. Dificultades.** (i) Calcular $\lambda$ para redes no lineales exige
resolver singularidades, y los casos conocidos son pocos. (ii) Toda la teoría es
asintótica en $n\to\infty$ con el modelo fijo, mientras que el régimen
interesante tiene $d\gg n$ [INTUICIÓN · L4-C28]: el Corolario 1.6 es un
resultado de $n$ grande y no dice nada del régimen de interpolación. (iii) La
teoría es bayesiana; el puente con SGD es la Conjetura 1.B.

**11. Estrategias.** Para la Pregunta 1.A: poliedros de Newton. Uso como
hipótesis de trabajo, sin fuente leída ni referencia registrada, que en el caso
no degenerado respecto del poliedro de Newton $\lambda$ es el inverso de la
distancia de Newton [HIPÓTESIS-DE-TRABAJO · L4-C73]. También, explosiones
sucesivas a lo largo de los conjuntos donde neuronas se anulan o se
duplican. Para la Conjetura 1.B: comparar la medida estacionaria de la
aproximación por difusión de SGD con la de Gibbs en coordenadas de forma estándar
(C16), donde ambas se escriben como monomios.

**12. Si la respuesta es positiva.** Un invariante que cumple E1–E4 con una
predicción cuantitativa: el costo de una neurona sobrante es el incremento de
$\lambda$, no $\tfrac12$.

**13. Si es negativa.** Si $\lambda'\ne\lambda$ (Conjetura 1.B), la geometría
singular explica el aprendizaje bayesiano y no la práctica; el invariante
relevante para SGD sería otro exponente de volumen, ponderado por el ruido.

**14. Relevancia matemática independiente.** RLCT de variedades determinantales
y cuádricas; el Teorema 1.3 es un enunciado de geometría analítica real
(umbrales de funciones no negativas en términos de su 2-jet).

**15. Relevancia explicativa.** Alta en el sentido de M0 para aprendices
bayesianos: invariante (E1), teorema (E2: C07, C08), predicción (E3: Corolario
1.6) e invariancia (E4: C23). Para SGD, abierta.

**16. Referencias.** Verificadas: watanabe2010asymptotic, watanabe2012wbic,
lau2023local, dinh2017sharp. Pendientes: watanabe2009algebraic,
aoyagi2024consideration, aoyagi2005stochastic.

**17. Madurez.** M3 para la Proposición 1.4 y la Proposición 1.5(b) (C76),
con la condición de soporte; M2 para los Lemas 1.1–1.2, el Teorema 1.3 y la
Proposición 1.5(a), que quedan como argumento parcial hasta cerrar la mitad de
divergencia del Lema 1.1; M2 para el Corolario 1.6; M1 para la
Pregunta 1.A y la Conjetura 1.B. La versión de borde de 1.5 queda refutada
(C74).

### P2. Geometría de la parametrización: cuándo el flujo de gradiente es un descenso espejo

**1. Título.** Métrica empujada, simetría de Codazzi y sesgo implícito de las
reparametrizaciones.

**2. Fenómeno de origen.** F2: la misma pérdida, minimizada con la misma regla
(flujo de gradiente) en dos parametrizaciones del mismo espacio de funciones,
elige interpoladores distintos (C04). Se busca saber qué propiedad de la
parametrización decide si el interpolador elegido es el minimizador de una
divergencia fija, y cuál.

**3. Motivación matemática.** Si $w=G(u)$ y $u'=-\nabla(L\circ G)(u)$, entonces
$w'=-\partial G\,\partial G^\top\,\nabla L(w)$: en $w$ se ve un flujo de gradiente
riemanniano para la métrica $g=(\partial G\,\partial G^\top)^{-1}$. El descenso
espejo con potencial $\psi$ es $\tfrac{d}{dt}\nabla\psi(w)=-\nabla L(w)$, es decir
un flujo riemanniano para la métrica hessiana $\nabla^2\psi$. La pregunta es
cuándo $g$ es hessiana en las coordenadas $w$.

**4. Definiciones.** $G:U\subset\mathbb R^D\to\mathbb R^d$ suave. Caso cuadrado:
$D=d$ y $G$ difeomorfismo de $U$ sobre un abierto convexo $V$; entonces
$P(w):=\partial G\,\partial G^\top|_{G^{-1}(w)}$ es un campo de matrices
simétricas definidas positivas en $V$ y $g=P^{-1}$. *Conmutante* (Li, Wang, Lee,
Arora): los campos $\nabla G_i$ conmutan, $[\nabla G_i,\nabla G_j]=0$
[li2022implicit]. Tensor de Codazzi de $g$ en las coordenadas $w$:
$T_{ijk}=\partial_kg_{ij}-\partial_jg_{ik}$.

**5. Hipótesis.** Suavidad; para el sesgo implícito, pérdida de la forma
$L(w)=\widetilde L(Zw)$ y convergencia del flujo a un interpolador interior.

**6. Preguntas y conjeturas.**

- *Conjetura 2.A (desviación cuantitativa).* Caso cuadrado, con
  $L(w)=\tfrac12|Zw-Y|^2$, $Z\in\mathbb R^{n\times d}$ de rango $n<d$. Sea
  $K\subset V$ compacto y convexo que contiene $w_0$, la trayectoria y su límite
  $w_\infty$, con $Zw_\infty=Y$; sean $D=\operatorname{diam}K$, $\Lambda\ge1$ con
  $\Lambda^{-1}I\preceq g\preceq\Lambda I$ en $K$,
  $\varepsilon=\sup_{w\in K}\big(|T(w)|+|\partial T(w)|\big)$ (normas de
  Frobenius del tensor y de su derivada en las coordenadas $w$) y
  $\ell=\int_0^\infty|w'(t)|\,dt$. Conjeturo que existen $c_0,C>0$ que dependen
  sólo de $d$, $\Lambda$ y $D$ (no de $Z$, $Y$ ni de la trayectoria) tales que,
  si $\varepsilon\le c_0$, hay $\tilde\psi$ estrictamente convexa en $K$ con
  $\sup_K\|\nabla^2\tilde\psi-g\|_{op}\le C\varepsilon$ y
  $|w_\infty-\tilde w|\le C\varepsilon\,\ell$, donde $\tilde w$ minimiza
  $D_{\tilde\psi}(\cdot,w_0)$ sobre $\{Zw=Y\}\cap K$ [CONJETURA · L4-C35]. La
  refutaría una familia de parametrizaciones con $\varepsilon\to0$ y $\Lambda$,
  $D$ acotados en la que $|w_\infty-\tilde w|/(\varepsilon\ell)$ no quede acotado
  para ninguna elección admisible de $\tilde\psi$. El tensor $T$ sería así una
  medida de cuánto se aparta el sesgo implícito de ser «un regularizador».
- *Pregunta 2.B.* Qué elementos de arquitectura producen parametrizaciones
  conmutantes. En grado 2 homogéneo la respuesta es la Proposición 2.4: sólo las
  redes diagonales, salvo rotación. ¿Vale lo mismo en grado $\ge3$ con $d\ge2$
  salidas, es decir, toda parametrización polinomial homogénea conmutante es,
  salvo un cambio lineal de coordenadas, una red diagonal?

**7. Resultados existentes.** Si $G$ es conmutante y regular y cumple la
hipótesis 3.5 de Li et al. (los flujos de los campos $\nabla G_i$ están
definidos en intervalos maximales y sus dominios de composición son simétricos),
el flujo empujado, para toda pérdida dependiente del tiempo de su clase
$\mathcal L$, es un flujo espejo con un potencial de Legendre que depende sólo de
$G$ y de la inicialización, no de la pérdida [ESTABLECIDO · L4-C29]
[li2022implicit] (teorema 4.9). Recíprocamente, si $G$ es regular y para cada
inicialización el conjunto alcanzable es una subvariedad de dimensión $d$ y
existe un potencial de Legendre con el que el flujo es un flujo espejo para
toda pérdida dependiente del tiempo de $\mathcal L$, entonces $G$ es conmutante
(corolario 4.13); y para $U\mapsto UU^\top$ hay una inicialización y una pérdida
dependiente del tiempo para las que el flujo no es un flujo espejo respecto de
ningún potencial de Legendre (corolario 4.12) [ESTABLECIDO · L4-C30]
[li2022implicit]. Si la pérdida factoriza como $L(w)=\widetilde L(Zw)$ y el
flujo espejo converge a un interpolador $Zw_\infty=Y$, $w_\infty$ minimiza
$D_\psi(w,w_0)$ sobre $\{Zw=Y\}$ (teorema 3.9 de Li et al.; el teorema 1 de
Gunasekar et al. es la versión para el descenso espejo discreto, con pérdida
de predicciones lineales realizable y potencial fuertemente convexo)
[ESTABLECIDO · L4-C31] [li2022implicit] [gunasekar2018characterizing]. La
condición suficiente $\nabla^2F(w)^{-1}=J_qJ_q^\top$ de Amid–Warmuth
reparametriza el descenso espejo como descenso por gradiente; su ejemplo
$q(u)=\tfrac14u^2$ es el EG no normalizado [ESTABLECIDO · L4-C32]
[amid2020reparameterizing]. Para el modelo firmado
$\beta=w_+^D-w_-^D$ con $D\ge3$ e inicialización $w_\pm(0)=\alpha\mathbf 1$, si
el límite interpola, es el minimizador de un potencial explícito $Q^D_\alpha$
[woodworth2020kernel] (§5, ec. (10), teorema 3).

**8. Ejemplos y contraejemplos.** En 9: $u\mapsto u\odot u$ (Hessiano, entropía),
$u\mapsto(u_1,u_1u_2)$ (no Hessiano) y precondicionadores.

**9. Resultados parciales.**

*Proposición 2.1 (caso cuadrado).* Sea $G:U\to V$ un difeomorfismo, $V$ convexo.
Son equivalentes: (i) $G$ es conmutante; (ii) $T\equiv0$ en $V$, es decir
$\partial_kg_{ij}=\partial_jg_{ik}$; (iii) existe $\psi$ estrictamente convexa en
$V$ con $\nabla^2\psi=g$; (iv) existe una $\psi$ fija tal que para *toda*
pérdida $L$ el flujo empujado es el flujo espejo de $\psi$. Además $\psi$ queda
determinada por $G$ salvo una función afín, y la divergencia $D_\psi$ no depende
de esa función afín: en el caso cuadrado el sesgo implícito depende de la
inicialización sólo a través de $w_0$ [DEMOSTRADO-AQUÍ · L4-C27].

*Demostración.* (ii)⇒(iii): para cada $i$, la 1-forma $\sum_jg_{ij}dw_j$ es
cerrada por (ii); por el lema de Poincaré en $V$ convexo, $g_{ij}=\partial_jh_i$.
La 1-forma $\sum_ih_idw_i$ es cerrada porque $\partial_jh_i=g_{ij}=g_{ji}=\partial_ih_j$,
así que $h_i=\partial_i\psi$ y $g=\nabla^2\psi$; $g\succ0$ en $V$ convexo da
convexidad estricta. (iii)⇒(ii): las terceras derivadas de $\psi$ son simétricas.
(iii)⇔(iv): $w'=-P\nabla L$ equivale a $\tfrac{d}{dt}\nabla\psi(w)=\nabla^2\psi\,w'=-\nabla L$
si $\nabla^2\psi=P^{-1}$; recíprocamente, si para toda $L$ vale
$(\nabla^2\psi)^{-1}\nabla L=P\nabla L$, tomando $L$ lineales con gradiente
arbitrario se obtiene $P=(\nabla^2\psi)^{-1}$. (i)⇔(ii): el empuje de
$\nabla G_i$ es $X_i:=G_*\nabla G_i=\sum_kP_{ki}\partial_k$, y $G_*$ conserva
corchetes, así que (i) equivale a $[X_i,X_j]=0$. El co-marco dual de
$\{X_i\}$ es $\theta^i=\sum_jg_{ij}dw_j$ ($\theta^i(X_l)=\sum_jg_{ij}P_{jl}=\delta_{il}$).
Por la fórmula de Cartan, con $\theta^i(X_l)$ constantes,
$d\theta^i(X_j,X_l)=-\theta^i([X_j,X_l])$; como $\{X_j\}$ es un marco,
$d\theta^i=0$ para todo $i$ si y sólo si todos los corchetes se anulan, y
$d\theta^i=\sum_{j<k}(\partial_jg_{ik}-\partial_kg_{ij})\,dw_j\wedge dw_k$, que se
anula exactamente bajo (ii). Lo último: dos soluciones de $\nabla^2\psi=g$
difieren en una función afín $\ell$, y $D_{\psi+\ell}=D_\psi$. ∎

La equivalencia (i)⇔(iv) en el caso cuadrado es consistente con el Corolario
4.13 de [li2022implicit]; lo que agrega la Proposición 2.1 es el criterio (ii),
que se verifica en las coordenadas $w$ sin conocer $G$, y por eso se aplica a
cualquier precondicionador.

*Corolario 2.2 (precondicionadores).* Si $P(w)$ es un campo suave de matrices
simétricas definidas positivas en $V$ convexo, el flujo $w'=-P(w)\nabla L(w)$ es
un flujo espejo con un potencial independiente de $L$ si y sólo si $g=P^{-1}$
cumple $T\equiv0$. Si $P=\operatorname{diag}(p_1,\dots,p_d)$, esto ocurre si y
sólo si cada $p_i$ depende sólo de $w_i$, y entonces
$\psi(w)=\sum_i\iint 1/p_i$. En particular $P(w)=I/|w|$ no es un flujo espejo
para $d\ge2$ [DEMOSTRADO-AQUÍ · L4-C33].

*Demostración.* La primera parte es (ii)⇔(iv) de la Proposición 2.1, cuya
prueba no usa $G$. Diagonal: con $i=j\neq k$, (ii) dice
$\partial_kg_{ii}=\partial_ig_{ik}=0$; las demás combinaciones de índices son
triviales o la misma. Para $P=I/|w|$, $g=|w|I$ y $\partial_kg_{ii}=w_k/|w|\neq0$
si $k\neq i$ y $w_k\neq0$. ∎

*Ejemplo 2.3.* (a) $G(u)=u\odot u$ en $u>0$: $P=\operatorname{diag}(4w)$,
$\psi(w)=\tfrac14\sum_i(w_i\log w_i-w_i)$ y
$D_\psi(w,w_0)=\tfrac14\sum_i\big(w_i\log\tfrac{w_i}{w_{0,i}}-w_i+w_{0,i}\big)$, la
divergencia de Kullback–Leibler generalizada; si $L(w)=\widetilde L(Zw)$ y el
flujo converge a un interpolador interior, ese interpolador minimiza esta
divergencia (C31).
(b) $G(u)=(u_1,u_1u_2)$, $u_1\neq0$: $g_{11}=1+w_2^2/w_1^4$,
$g_{12}=-w_2/w_1^3$, $g_{22}=1/w_1^2$, y $\partial_2g_{12}=-1/w_1^3\neq-2/w_1^3=\partial_1g_{22}$.
Ningún abierto con $w_1\neq0$ admite potencial hessiano: no hay un potencial
espejo $\psi$, fijo e independiente de la pérdida, cuyo flujo espejo reproduzca
estos campos para toda pérdida (Proposición 2.1, (ii)⇔(iv)). Coincide con que
$[\nabla G_1,\nabla G_2]=\partial_{u_1}(u_2,u_1)=(0,1)\neq0$
[DEMOSTRADO-AQUÍ · L4-C34]. Esto no dice, por sí solo, si los límites de
interpolación de una pérdida particular minimizan algún regularizador; eso no
lo pruebo.
(c) Red diagonal profunda con inicialización equilibrada: $w=u_1\odot\cdots\odot u_p$
(profundidad $p\ge2$) con $u_1(0)=\dots=u_p(0)=v_0\in(0,\infty)^d$, pérdida
$L(w)=\widetilde L(Zw)$ y $C=\{w\ge0:Zw=Y\}$, que supongo con un punto de
coordenadas positivas. Por la simetría de la EDO ante permutaciones de las
capas y la unicidad de soluciones, el flujo conserva $u_1=\dots=u_p=:v$ (lo
mismo sale de la conservación de $u_k^2-u_l^2$ coordenada a coordenada
[du2018algorithmic]). Como $u_k'=-v^{p-1}\odot\nabla L$,
$w'=-p\,w^{2-2/p}\odot\nabla L(w)$, que por el Corolario 2.2 es un flujo espejo
en $(0,\infty)^d$ con $g_{ii}=p^{-1}w_i^{2/p-2}$; integrando dos veces,
$\psi_p(w)=-\frac{p}{2(p-2)}\sum_iw_i^{2/p}$ para $p\ge3$ y
$\psi_2(w)=\tfrac12\sum_i(w_i\log w_i-w_i)$. Sea $w_0=v_0^p=\delta q$ con
$q\in(0,\infty)^d$ fijo y $\delta\to0$, y supongamos que para cada $\delta$ el
flujo converge a un interpolador $w_\infty(\delta)$ de coordenadas positivas.
Entonces todo punto límite de $w_\infty(\delta)$ cuando $\delta\to0$ minimiza
sobre $C$ el $\ell_1$ ponderado $\sum_iq_i^{2/p-1}w_i$ si $p\ge3$, y $\sum_iw_i$ si
$p=2$; en particular, con inicialización uniforme entre coordenadas ($q=\mathbf 1$)
el sesgo es $\ell_1$ para toda profundidad. Para $p\ge3$ y $q$ no constante el
sesgo es un $\ell_1$ ponderado, no el $\ell_1$ [DEMOSTRADO-AQUÍ · L4-C36].

*Demostración de (c).* Por C31, $w_\infty(\delta)$ minimiza $D_{\psi_p}(\cdot,w_0)$ sobre
$C\cap(0,\infty)^d$. $D_{\psi_p}(\cdot,w_0)$ se extiende con continuidad a
$[0,\infty)^d$ y es convexa; como $C$ es convexo y tiene puntos interiores al
ortante, todo punto de $C$ es límite de puntos de $C\cap(0,\infty)^d$ por un
segmento, y $w_\infty(\delta)$ minimiza también sobre $C$. Quitando las
constantes en $w$, para $p\ge3$ (con $\psi_p'(t)=t^{2/p-1}/(2-p)$) y
multiplicando por $(p-2)\delta^{1-2/p}>0$, $w_\infty(\delta)$ minimiza sobre $C$
$$F_\delta(w)=\sum_iq_i^{2/p-1}w_i-\tfrac p2\,\delta^{1-2/p}\sum_iw_i^{2/p}.$$
Para $p=2$, $D_{\psi_2}(w,w_0)=\tfrac12\sum_i\big(w_i\log\tfrac{w_i}{\delta q_i}-w_i+\delta q_i\big)$,
y multiplicando por $2/\log(1/\delta)$, $w_\infty(\delta)$ minimiza
$F_\delta(w)=\sum_iw_i+\frac{1}{\log(1/\delta)}\sum_i\big(w_i\log w_i-w_i\log q_i-w_i\big)$.
En los dos casos $F_\delta\to F_0$ uniformemente en los acotados de
$[0,\infty)^d$, con $F_0(w)=\sum_ic_iw_i$, $c_i=q_i^{2/p-1}$ ($p\ge3$) o $c_i=1$
($p=2$). Además $F_\delta(w)\ge\sum_i(c_i-\epsilon_\delta)w_i-M$ con
$\epsilon_\delta\to0$ y $M$ fijo (usar $t^{2/p}\le1+t$ y $t\log t\ge-1/e$), y
$F_\delta(w_\infty(\delta))\le F_\delta(\bar w)$ para un $\bar w\in C$ fijo, que
está acotado; luego $w_\infty(\delta)$ queda acotado. Si
$w_\infty(\delta_k)\to w^\dagger$, para todo $w\in C$,
$F_0(w^\dagger)=\lim F_{\delta_k}(w_\infty(\delta_k))\le\lim F_{\delta_k}(w)=F_0(w)$. ∎

La verificación cruzada señaló que la versión anterior de este ejemplo
reemplazaba el vector $\psi_p'(w_0)$ por un escalar. El Teorema 3 de
[woodworth2020kernel] trata el modelo firmado $w_+^D-w_-^D$ con inicialización
simétrica $\alpha\mathbf 1$, distinto de esta rama positiva. (c) no es un caso
particular de él; con $q=\mathbf 1$ llega al mismo límite $\ell_1$ y sirve como
control de la Proposición 2.1.

*Proposición 2.4 (conmutantes cuadráticas).* Sea $G_i(x)=\tfrac12x^\top A_ix$,
$i=1,\dots,d$, con $A_i$ simétricas. $G$ es conmutante si y sólo si existe $Q$
ortogonal tal que, en las coordenadas $y=Qx$, cada $G_i$ es combinación lineal
de los cuadrados $y_k^2$; es decir, $G=C\circ(y\mapsto y\odot y)\circ Q$ con $C$
lineal: una red diagonal de dos capas compuesta con una rotación y una
aplicación lineal [DEMOSTRADO-AQUÍ · L4-C67].

*Demostración.* $\nabla G_i(x)=A_ix$, y
$[\nabla G_i,\nabla G_j](x)=A_jA_ix-A_iA_jx$, como observan
[li2022implicit] (§4.1); se anula para todo $x$ si y sólo si $A_iA_j=A_jA_i$. Una
familia de matrices simétricas que conmutan dos a dos se diagonaliza
simultáneamente con una $Q$ ortogonal (teorema espectral), y entonces
$G_i=\tfrac12\sum_k\lambda_{ik}y_k^2$. La recíproca es la misma cuenta. ∎

La proposición explica por qué los ejemplos conocidos de sesgo implícito
«con potencial» son redes diagonales: en grado 2 no hay otros.

**10. Dificultades.** El caso cuadrado es restrictivo: las redes reales son
sobreparametrizadas ($D\gg d$), y entonces el potencial depende de la
inicialización completa (C29), no sólo de $w_0$. Para parametrizaciones no
conmutantes (matrices, C30) no hay potencial, y no hay todavía un objeto que lo
reemplace.

**11. Estrategias.** Para la Conjetura 2.A: escribir el flujo como flujo espejo
de $\tilde\psi$ más un término de corrección proporcional a $T$ y acotar su
integral a lo largo de la trayectoria (Grönwall). Para la Pregunta 2.B: en
grado 3 los gradientes $\nabla G_i$ son cuadráticos en $x$ y su corchete es
homogéneo de grado 3 cuando no se anula, y la condición es un sistema de
identidades polinomiales entre tensores simétricos de orden 3;
la pregunta es si fuerza una diagonalización simultánea, como en grado 2.

**12. Si la respuesta es positiva.** El tensor $T$ sería un invariante
calculable (E1) con un teorema (E2) que dice cuánto se aparta el sesgo implícito
del de un regularizador, y una predicción (E3): parametrizaciones con $T$ chico
deberían comportarse como regularización explícita.

**13. Si es negativa.** Si no hay control cuantitativo por $T$, el sesgo
implícito de las parametrizaciones no conmutantes depende de la trayectoria de
un modo que no se resume en una divergencia, y la búsqueda del «regularizador
implícito» de las redes profundas estaría mal planteada.

**14. Relevancia matemática independiente.** Geometría hessiana: el criterio (ii)
es la condición clásica de que una métrica sea hessiana en un sistema de
coordenadas dado (pendiente de cotejo con [shima2007geometry]).

**15. Relevancia explicativa.** Explica el sesgo implícito de una clase de
modelos en el sentido de M0 (invariante $\psi$, teorema C31, predicción del
interpolador). La invariancia (E4) es parcial: $\psi$ depende de la elección de
coordenadas $w$ en el espacio de funciones, no sólo de la función.

**16. Referencias.** Verificadas: li2022implicit, gunasekar2018characterizing,
amid2020reparameterizing, woodworth2020kernel, du2018algorithmic. Pendiente:
shima2007geometry.

**17. Madurez.** M3 para las Proposiciones 2.1 y 2.4, el Corolario 2.2 y el
Ejemplo 2.3 (con (c) en su forma ponderada); M1 para la Conjetura 2.A y la
Pregunta 2.B.

### P3. Estabilidad dinámica del descenso discreto, leída en el espacio de funciones

**1. Título.** Agudeza mínima de la fibra: qué selecciona el paso de aprendizaje
y qué no.

**2. Fenómeno de origen.** F5 y el argumento, muy difundido, de que «el
descenso con paso grande prefiere mínimos planos, y los mínimos planos
generalizan». El argumento choca con C02: la planitud de un mínimo no es
invariante.

**3. Motivación matemática.** Un mínimo $\theta^*$ de $L$ es punto fijo de
$\Phi_\eta(\theta)=\theta-\eta\nabla L(\theta)$, y su linealización
$I-\eta\nabla^2L(\theta^*)$ tiene radio espectral $\le1$ si y sólo si
$\lambda_{\max}(\nabla^2L(\theta^*))\le2/\eta$ (en un mínimo
$\nabla^2L\succeq0$). Nacson et al. definen la estabilidad lineal para el
sistema linealizado de SGD, en esperanza: $\theta^*$ es $\varepsilon$-linealmente
estable si para todo $\theta_0$ en la bola $B_\varepsilon(\theta^*)$ la
dinámica linealizada cumple $\limsup_t\mathbb E\|\theta_t-\theta^*\|\le\varepsilon$
(definición 1). Su lema 1 (tomado de Mulayoff et al., 2021) da, para SGD con
lotes extraídos uniformemente e independientes entre iteraciones,
$\lambda_{\max}(\nabla^2L(\theta^*))\le2/\eta$ como condición *necesaria*
[ESTABLECIDO · L4-C37] [nacson2023implicit]. Para GD (lote completo) el sistema
linealizado es determinista,
$\theta_{t+1}-\theta^*=(I-\eta H)(\theta_t-\theta^*)$ con $H=\nabla^2L(\theta^*)$,
y la definición 1 equivale a $\lambda_{\max}(H)\le2/\eta$
[DEMOSTRADO-AQUÍ · L4-C68]: si $\lambda_{\max}(H)\le2/\eta$, $I-\eta H$ es
simétrica con autovalores en $[-1,1]$, su norma es $\le1$ y
$\|\theta_t-\theta^*\|\le\|\theta_0-\theta^*\|\le\varepsilon$; si
$\lambda_{\max}(H)>2/\eta$, desde $\theta_0=\theta^*+\tfrac\varepsilon2v$, con $v$
autovector unitario de $\lambda_{\max}$, la distancia se multiplica en cada paso
por $|1-\eta\lambda_{\max}|>1$. La estabilidad es una propiedad de puntos de
$\Theta$; lo que interesa es qué restricción impone sobre las funciones.

**4. Definiciones.** Con $R:\Theta\to\mathcal F$ y $\Theta^*=\operatorname{argmin}L$,
la *agudeza de fibra* de una función $f$ realizable como mínimo es
$$s(f)=\inf\{\lambda_{\max}(\nabla^2L(\theta)):\ \theta\in\Theta^*,\ R(\theta)=f\}.$$
Llamo *linealmente estable (para GD)* a un mínimo con
$\lambda_{\max}(\nabla^2L)\le2/\eta$; por C68 es la definición 1 de Nacson et
al. con lote completo. Para SGD la misma desigualdad es sólo necesaria (C37).
Nacson et al. llaman a $f$ *solución estable* para el paso $\eta$ si algún
mínimo que la realiza es linealmente estable para SGD (definición 3)
[nacson2023implicit]. Con mi criterio, $f$ es estable para GD con paso $\eta$
si y sólo si algún mínimo de la fibra tiene $\lambda_{\max}\le2/\eta$, lo que
ocurre si $s(f)<2/\eta$ y sólo si $s(f)\le2/\eta$ (con igualdad hace falta que
el ínfimo se alcance).

**5. Hipótesis.** $L$ de clase $C^2$; dinámica determinista salvo que se diga.

**6. Preguntas y conjeturas.**

- *Pregunta 3.A.* La Proposición 3.4 muestra que el límite del descenso no es el
  minimizador de $L$ sobre la región estable $\mathcal S_\eta$. ¿Qué objeto en el espacio de
  funciones describe entonces el régimen de borde de estabilidad (C06): un
  promedio temporal, una medida invariante de $\Phi_\eta$ empujada por $R$, o el
  flujo proyectado de [damian2022selfstabilization]?
- *Conjetura 3.B.* Para redes ReLU de dos capas e interpoladores de $n$ puntos
  cuyos nudos no coinciden con datos de entrenamiento, la condición necesaria
  del teorema 1 de Nacson et al. ($\|f\|_{\mathcal R,g}\le\frac1\eta-\frac12$,
  una cota superior sobre la norma de estabilidad de las soluciones estables
  para SGD) es también suficiente para GD salvo constantes que no dependen de
  $n$: existe $c\in(0,1]$ universal tal que, para $\eta<2$, todo interpolador
  así con $\|f\|_{\mathcal R,g}\le c\,(\frac1\eta-\frac12)$ es una solución
  estable para GD con paso $\eta$ [CONJETURA · L4-C43]. El término
  $-\tfrac12$ y la restricción $\eta<2$ conservan el umbral absoluto del paso;
  la versión anterior, con $c/\eta$, era falsa para todo $c>0$: con $\eta=3$ y
  todas las etiquetas nulas, $f=0$ interpola, no tiene nudos y tiene norma cero,
  pero la entrada diagonal del hessiano correspondiente al sesgo de salida vale
  $1>2/\eta$ en todo interpolador diferenciable, así que por C68 ningún
  representante es estable para GD. Su teorema 3 da una condición suficiente para
  GD que contiene, además de una norma de estabilidad, términos adicionales
  que dependen de los datos [nacson2023implicit]; la conjetura dice que esos
  términos no son necesarios salvo constantes.

**7. Resultados existentes.** C37; para redes ReLU de una capa oculta, si $f$
es una solución estable para SGD con paso $\eta$ y sus nudos no coinciden con
ningún dato de entrenamiento, su norma de estabilidad (una norma ponderada de
$\Delta f$ en el dominio de Radon) cumple $\|f\|_{\mathcal R,g}\le1/\eta-1/2$:
es una condición necesaria, una cota superior, y no calcula $s(f)$
[ESTABLECIDO · L4-C38] [nacson2023implicit] (teorema 1); su teorema 3 da una
condición suficiente para GD con términos adicionales. La agudeza de los mínimos
más planos de redes lineales profundas de $m$ capas, bajo las hipótesis A1 (la
red puede realizar cualquier aplicación lineal entre entrada y salida) y A2
(covarianza empírica de la entrada igual a la identidad), es
$\lambda_{\max}=2m\,\sigma_{\max}(T)^{2(1-1/m)}$, con su normalización de la
pérdida y $T$ la aplicación lineal de extremo a extremo
[ESTABLECIDO · L4-C39] [mulayoff2020unique] (§4, teorema 1, ec. (17)). La
fórmula no es monótona en $m$ para todo $T$: con $\sigma=\sigma_{\max}(T)>0$, la
función $m\mapsto2m\sigma^{2-2/m}$ (con $m$ real) tiene derivada logarítmica
$1/m+(2/m^2)\log\sigma$, así que es creciente exactamente para
$m\ge2\log(1/\sigma)$ (para todo $m\ge1$ si $\sigma\ge e^{-1/2}$), y para $T\ne0$
fijo crece linealmente cuando $m\to\infty$, porque $\sigma^{2-2/m}\to\sigma^2$.
Con $\sigma=10^{-2}$ da $0{,}04$ para $m=2$ y $6\cdot10^{-8/3}\approx0{,}0129$
para $m=3$ [DEMOSTRADO-AQUÍ · L4-C69]. El equilibrio por paso grande (C14); la
conservación del desequilibrio en el flujo continuo [du2018algorithmic].

**8. Ejemplos y contraejemplos.** Los de 9.

**9. Resultados parciales.**

*Proposición 3.1 (la agudeza de fibra es invariante).* Si $\gamma:\Theta\to\Theta$
es una biyección con $R\circ\gamma=R$ y $L\circ\gamma=L$, entonces $s$ no cambia
al reemplazar $\theta$ por $\gamma(\theta)$ en la definición; en particular $s$
es invariante por las transformaciones $\alpha$-scale de Dinh et al. Además, si
$\Phi_\eta$ converge a un mínimo linealmente estable que realiza $f$, entonces
$s(f)\le2/\eta$ [DEMOSTRADO-AQUÍ · L4-C40].

*Demostración.* $\gamma$ manda la fibra $R^{-1}(f)\cap\Theta^*$ sobre sí misma,
así que el ínfimo es el mismo. La última frase es C37 aplicada al mínimo
límite. ∎

La agudeza de un mínimo (C02) no es invariante; la agudeza de fibra sí lo es, y
es exactamente lo que la estabilidad restringe. La objeción de Dinh et al. se
dirige a la primera y no toca a la segunda.

*Proposición 3.2 (redes lineales escalares).* Con $x\sim$ distribución de
$\mathbb E x^2=1$, pérdida poblacional $L=\tfrac12(\text{pendiente}-c)^2$ y
$c\ne0$ en (a) y (b):
(a) para $f=\langle a,b\rangle x$, $a,b\in\mathbb R^h$: en todo mínimo
$\nabla^2L=vv^\top$ con $v=(b,a)$, el único autovalor no nulo es
$\|a\|^2+\|b\|^2\ge2|c|$, con igualdad sólo en $a=\pm b$, $\|a\|^2=|c|$; luego
$s(cx)=2|c|$, hay mínimos linealmente estables si y sólo si $\eta\le1/|c|$, y
son $\{\langle a,b\rangle=c,\ \|a\|^2+\|b\|^2\le2/\eta\}$;
(b) para $f=a_1\cdots a_px$ (profundidad $p$): $s(cx)=p|c|^{2-2/p}$;
(c) para (a), el descenso con paso $\eta$ cumple exactamente
$D_{t+1}=\big(1-\eta^2e_t^2\big)D_t$ (paso $t$) con $D=\|a\|^2-\|b\|^2$ y
$e=\langle a,b\rangle-c$ [DEMOSTRADO-AQUÍ · L4-C41].

*Demostración.* (a) $\nabla_aL=e\,b$, $\nabla_bL=e\,a$, y en $e=0$ el término de
segundo orden con $e$ se anula, así que $\nabla^2L=vv^\top$. Por Cauchy–Schwarz y
AM-GM, $\|a\|^2+\|b\|^2\ge2\|a\|\|b\|\ge2|\langle a,b\rangle|=2|c|$, con igualdad
sii $\|a\|=\|b\|$ y $a,b$ paralelos con el signo de $c$. (b) $\nabla_iL=e\prod_{j\ne i}a_j$;
en un mínimo $\prod_ia_i=c\ne0$, así que ningún $a_i$ se anula,
$\nabla^2L=vv^\top$ con $v_i=\prod_{j\ne i}a_j=c/a_i$ y
$\lambda_{\max}=c^2\sum_i a_i^{-2}$; con $\prod_i|a_i|=|c|$, AM-GM da
$\sum_ia_i^{-2}\ge p|c|^{-2/p}$, con igualdad en $|a_i|=|c|^{1/p}$. (c)
$a'=a-\eta e\,b$, $b'=b-\eta e\,a$, y
$\|a'\|^2-\|b'\|^2=(\|a\|^2-\|b\|^2)(1-\eta^2e^2)$ porque los términos cruzados
$-2\eta e\langle a,b\rangle$ se cancelan. ∎

Con $c=0$ las fórmulas que dividen por $c$ o por $a_i$ no se aplican: en (a) los
mínimos son $\{\langle a,b\rangle=0\}$, donde $\nabla^2L=vv^\top$ con
$\lambda_{\max}=\|a\|^2+\|b\|^2$; el origen es un mínimo con hessiano nulo, así
que $s(0)=0$ y hay mínimos linealmente estables para todo $\eta$.

(b) es el caso escalar del Teorema 1 de [mulayoff2020unique] (C39), y (a) es
coherente con la cota $\|x\|^2+\|y\|^2\le2/h$ de [wang2021large] (C14). (c) da
el mecanismo exacto del equilibrio por paso grande en este modelo: cada paso
multiplica el desequilibrio por $1-\eta^2e_t^2$, que contrae si
$0<\eta|e_t|<\sqrt2$; en el flujo continuo ($\eta\to0$ con tiempo $t\eta$) el
factor es $1-O(\eta^2)$ por paso y el desequilibrio se conserva, como en
[du2018algorithmic].

*Proposición 3.3 (inercia funcional).* En el modelo (a), con $c\ne0$, todos los
mínimos globales realizan la misma función $cx$. Por lo tanto, si el descenso
con paso $\eta$ converge a un mínimo global, la función que realiza es $cx$,
cualquiera sea $\eta$; el paso cambia en qué mínimos linealmente estables se
puede terminar ($\|a\|^2+\|b\|^2\le2/\eta$), y el umbral de 3.2(a) decide si
existen ($\eta\le1/|c|$); para $\eta>1/|c|$, todo mínimo global al que converja
es linealmente inestable [DEMOSTRADO-AQUÍ · L4-C42]. La existencia de un
mínimo estable no garantiza la convergencia a él: el origen es un punto fijo de
$\Phi_\eta$ ($\nabla L=e\,(b,a)$ se anula en $a=b=0$), y el descenso iniciado en $a=b=0$ queda allí, fuera de los
mínimos globales, para todo $\eta$.

*Demostración.* En un mínimo global $\langle a,b\rangle=c$; el resto es 3.2(a). ∎

La moraleja es que la selección por estabilidad tiene contenido explicativo
sólo donde la fibra de la pérdida contiene funciones distintas, es decir, cuando
hay muchos interpoladores, y que ese contenido está en $s(f)$ y no en la
agudeza del punto. Con $n$ datos y ReLU, C38 da una condición necesaria sobre
una norma funcional de las soluciones estables (una cota superior) y el teorema
3 de Nacson et al. una suficiente para GD; ninguno calcula $s(f)$.

*Proposición 3.4 (el límite no minimiza la pérdida sobre la región estable).*
Sea $\mathcal S_\eta=\{\theta:\lambda_{\max}(\nabla^2L(\theta))\le2/\eta\}$. En el
modelo (a) con $c>1/\eta$: (i) ningún mínimo global está en $\mathcal S_\eta$;
(ii) los únicos puntos fijos de $\Phi_\eta$ son los mínimos globales y el origen;
(iii) el origen no minimiza $L$ sobre $\mathcal S_\eta$; (iv) si además
$c<2/\eta$, el descenso desde cualquier $(a_0,-a_0)$ con $|a_0|$ chico converge
al origen. Luego el enunciado «si el descenso con paso $\eta$ converge, su
límite minimiza $L$ sobre la región linealmente estable $\mathcal S_\eta$» es
falso [REFUTADO · L4-C44].

*Demostración.* (i) es 3.2(a): en un mínimo $\lambda_{\max}\ge2c>2/\eta$. (ii) Un
punto fijo cumple $\nabla L=e\,(b,a)=0$: $e=0$ o $a=b=0$. (iii) En general
$\nabla^2L=vv^\top+eJ$ con $v=(b,a)$ y $J=\begin{pmatrix}0&I\\I&0\end{pmatrix}$. En
$a=b=\varepsilon e_1$, $v$ está en el autoespacio $+1$ de $J$, y los autovalores
son $3\varepsilon^2-c$ (en la dirección de $v$), $e=\varepsilon^2-c$ (en el resto del
autoespacio $+1$) y $-e=c-\varepsilon^2$ (en el autoespacio $-1$); para $\varepsilon$
chico, $\lambda_{\max}=c-\varepsilon^2$. Si $c\le2/\eta$, esos puntos están en
$\mathcal S_\eta$ y tienen $L=\tfrac12(c-\varepsilon^2)^2<\tfrac12c^2=L(0)$; si
$c>2/\eta$, el origen no está en $\mathcal S_\eta$, porque ahí $\nabla^2L=-cJ$ y
$\lambda_{\max}=c$. (iv) El subespacio $a=-b$ es invariante y en él
$a_{k+1}=(1+\eta e_k)a_k$ con $e_k=-|a_k|^2-c$; si $\eta(c+|a_0|^2)<2$, el factor
está en $(-1,1)$, $|a_k|$ decrece y el factor sigue en $(-1,1)$, así que
$a_k\to0$ geométricamente. ∎

El modelo muestra además que, si $c>1/\eta$, todos los mínimos son linealmente
inestables. En la trayectoria equilibrada $a=b$ (invariante), $s_k=\|a_k\|^2$
sigue $s_{k+1}=s_k(1-\eta(s_k-c))^2$; los puntos fijos de esta aplicación en $s$
son $0$, $c$ y $c+2/\eta$ (el último corresponde a la órbita de período 2
$a\mapsto-a$), y $c$ es repulsor cuando $\eta c>1$ ($|1-2\eta c|>1$). La imagen
correcta del régimen inestable es dinámica (Pregunta 3.A), no un problema de
optimización con restricciones. No atribuyo el enunciado refutado a
[damian2022selfstabilization], que describe la dinámica a lo largo de la
trayectoria y no afirma eso sobre los límites.

**10. Dificultades.** La estabilidad lineal es una condición necesaria local;
SGD real no converge a un punto, y el borde de estabilidad (C06) es justamente
el régimen en que la condición se satura. Calcular $s(f)$ exige optimizar sobre
la fibra, que es lo que P4 estudia.

**11. Estrategias.** Para la Pregunta 3.A: estudiar la medida invariante de
$\Phi_\eta$ en el modelo escalar con $\eta c>1$, en la variable $s$, y empujarla
por $R$. La aplicación $f(s)=s(1+\eta c-\eta s)^2$ tiene en $(0,\infty)$ dos
puntos críticos, porque $f'(s)=(1+\eta c-\eta s)(1+\eta c-3\eta s)$: un máximo
local en $s_1=(1+\eta c)/(3\eta)$ y un cero doble (mínimo local) en
$s_2=(1+\eta c)/\eta$; para $s>s_2$, $f$ crece y $f(s)\to\infty$. En el
intervalo $I=[0,s_2]$, $f$ es unimodal, con $f(0)=f(s_2)=0$, y
$f(s_1)=4(1+\eta c)^3/(27\eta)$, así que $f(I)\subset I$ si y sólo si
$4(1+\eta c)^2\le27$, es decir $\eta c\le\tfrac{3\sqrt3}{2}-1$
[DEMOSTRADO-AQUÍ · L4-C70]. En el rango $1<\eta c\le\tfrac{3\sqrt3}2-1$ es una
aplicación unimodal del intervalo, un sistema dinámico unidimensional con
teoría desarrollada; el punto fijo $c+2/\eta$ queda fuera de $I$. Para la Conjetura 3.B: construir, para un
interpolador dado, una parametrización explícita que minimice $\lambda_{\max}$
sobre la fibra, partiendo nudos y equilibrando pesos de entrada y salida.

**12. Si la respuesta es positiva.** $s(f)$ sería un invariante con un teorema
(C40) y una predicción falsable (E3): al subir $\eta$, la norma de estabilidad
del predictor aprendido baja como $1/\eta-1/2$.

**13. Si es negativa.** Si la condición de estabilidad no es casi suficiente, el
paso restringe sin seleccionar, y la explicación del efecto de $\eta$ sobre la
generalización tiene que venir de la dinámica fuera del equilibrio.

**14. Relevancia matemática independiente.** Problemas variacionales sobre
fibras de aplicaciones polinomiales («ínfimo del radio espectral del hessiano
sobre una variedad algebraica»), y dinámica de aplicaciones polinomiales
del tipo de 3.4.

**15. Relevancia explicativa.** Media: la Proposición 3.1 da E4, C37–C38 dan E2,
pero el régimen real (borde de estabilidad) queda fuera.

**16. Referencias.** Verificadas: nacson2023implicit, mulayoff2020unique,
wang2021large, du2018algorithmic, dinh2017sharp, damian2022selfstabilization,
cohen2021gradient.

**17. Madurez.** M3 para las Proposiciones 3.1–3.4 (3.2–3.3 con $c\ne0$) y para
C68–C70; M1 para la Pregunta 3.A y la Conjetura 3.B.

### P4. Topología del paisaje módulo simetrías: conexión topológica frente a conexión lineal

**1. Título.** Componentes de los conjuntos de subnivel, órbitas del grupo de
simetrías de la realización y conectividad lineal módulo permutaciones.

**2. Fenómeno de origen.** F4. Hay tres enunciados que en la literatura aparecen
mezclados: (i) no hay valles espurios; (ii) los conjuntos de subnivel son
conexos; (iii) dos soluciones de SGD se conectan por un segmento sin barrera,
quizás después de permutar neuronas. Se busca separarlos con ejemplos en los que
todo se calcula.

**3. Motivación matemática.** Si un grupo $\Gamma$ actúa sobre $\Theta$
preservando $L$, permuta las componentes de cada subnivel; la topología
relevante para «modos distintos» es la del cociente.

**4. Definiciones.** $S_t=\{L\le t\}$. $\Gamma_R$: grupo de simetrías de la
realización ($R\circ\gamma=R$). Para $f=\langle a,b\rangle x$:
$G=GL(h)$ actuando por $(a,b)\mapsto(Ma,M^{-\top}b)$, y su subgrupo discreto
$\Gamma_d$ de permutaciones con signo de las neuronas,
$(a_i,b_i)\mapsto(\varepsilon_ia_{\pi(i)},\varepsilon_ib_{\pi(i)})$ con $\varepsilon_i=\pm1$ (el análogo de las simetrías de
permutación de una red ReLU). Barrera lineal entre $\theta,\theta'$:
$B(\theta,\theta')=\max_{t\in[0,1]}L((1-t)\theta+t\theta')-\max\{L(\theta),L(\theta')\}$.

**5. Hipótesis.** Pérdida cuadrática poblacional, $c\neq0$ (por simetría,
$c>0$).

**6. Preguntas y conjeturas.**

- *Conjetura 4.A.* Para redes de dos capas $f=\sum_{i=1}^ma_i\sigma(w_i\cdot x)$ con
  $\sigma$ analítica no polinomial y verdad de ancho mínimo $r<m$, la barrera
  lineal mínima módulo permutaciones entre los límites del flujo desde dos
  inicializaciones independientes de escala chica tiende a cero en probabilidad
  cuando $m\to\infty$ con $r$ fijo, y es positiva con probabilidad positiva para
  $m=r+1$, aunque para $m=r+1$ la fibra ya sea conexa [CONJETURA · L4-C53]. Es
  la versión no lineal de la Proposición 4.5, y separaría la conexión
  topológica (Şimşek et al.) de la lineal (Entezari et al.).
- *Pregunta 4.B.* ¿Qué invariante de $(\Theta,R,\Gamma_R)$ predice el ancho a
  partir del cual el cociente $S_t/\Gamma_R$ es conexo para todo $t$?

**7. Resultados existentes.** C12 (redes lineales anchas: subniveles conexos);
las redes lineales de cualquier ancho no tienen valles espurios
[ESTABLECIDO · L4-C45] [venturi2018spurious]; en Nguyen, con $N$ muestras de
entrenamiento distintas (hipótesis 2.4), si la activación es estrictamente
monótona y sobreyectiva (hipótesis 2.1; p. ej. Leaky-ReLU),
$\operatorname{rango}(X)=N$ y los anchos cumplen $n_1>\dots>n_L$, todo subnivel
es conexo (teorema 3.2); y si además la activación no es combinación lineal
finita de traslaciones distintas de sí misma (hipótesis 2.2) y hay una capa de
ancho $n_k\ge N$ seguida de capas de anchos estrictamente decrecientes, no hay
valles locales malos (teorema 4.2) [ESTABLECIDO · L4-C46] [nguyen2019connected];
en una red de $L$ capas cuyo mínimo global de anchos mínimos $r_k^*$, que
alcanza pérdida cero, es único salvo permutaciones, los $\prod_kr_k^*!$ mínimos
que difieren por permutaciones quedan conectados en una sola variedad de
expansión al agregar al menos una neurona por capa (§5, ec. (8) y párrafo
siguiente; el teorema 3.1 y el corolario 4.1 dan el caso de dos capas)
[ESTABLECIDO · L4-C47] [simsek2021geometry]; la conjetura de Entezari et al.
(C13).

**8. Ejemplos y contraejemplos.** Los de 9; la Proposición 4.1 con $h=1$ es un
contraejemplo a «sin valles espurios ⇒ subniveles conexos».

**9. Resultados parciales.**

*Proposición 4.1 (red lineal escalar de dos capas).* Sea
$L(a,b)=(\langle a,b\rangle-c)^2$, $a,b\in\mathbb R^h$, $c>0$. Para $0\le t<c^2$,
$S_t$ es homeomorfo a $S^{h-1}\times\mathbb R^h\times[c-\sqrt t,c+\sqrt t]$;
luego es conexo si y sólo si $h\ge2$, y para $h=1$ tiene dos componentes,
intercambiadas por $(a,b)\mapsto(-a,-b)$. Para $t\ge c^2$, $S_t$ es estrellado
respecto del origen [DEMOSTRADO-AQUÍ · L4-C48].

*Demostración.* Con $u=(a+b)/\sqrt2$, $v=(a-b)/\sqrt2$,
$\sigma:=\langle a,b\rangle=\tfrac12(|u|^2-|v|^2)$ y $S_t=\{\sigma\in[\alpha,\beta]\}$
con $\alpha=c-\sqrt t$, $\beta=c+\sqrt t$. Si $t<c^2$, $\alpha>0$ y
$(\omega,v,\sigma)\mapsto(u=\sqrt{2\sigma+|v|^2}\,\omega,\ v)$ es un homeomorfismo de
$S^{h-1}\times\mathbb R^h\times[\alpha,\beta]$ sobre $S_t$, con inversa
$\sigma=\tfrac12(|u|^2-|v|^2)$, $\omega=u/|u|$ (y $|u|^2=2\sigma+|v|^2>0$).
$S^{h-1}$ es conexa sii $h\ge2$; $S^0$ tiene dos puntos, $\pm$, y
$(a,b)\mapsto(-a,-b)$ cambia $u$ por $-u$. Si $t\ge c^2$, $\alpha\le0<\beta$, y
$\lambda\in[0,1]\mapsto(\lambda a,\lambda b)$ tiene
$\langle\lambda a,\lambda b\rangle=\lambda^2\sigma$ entre $0$ y $\sigma$, dentro de
$[\alpha,\beta]$. ∎

Esto muestra que la hipótesis de [freeman2016topology] (capas ocultas de ancho
$>\min(n_1,n_K)$, aquí $h>1$) es justa en este caso, y que para $h=1$ hay
subniveles disconexos sin valles espurios, coherente con C45: cada componente
contiene mínimos globales.

*Proposición 4.2 (cadena escalar profunda).* $\{a_1\cdots a_k=c\}\subset\mathbb R^k$,
$c\neq0$, tiene $2^{k-1}$ componentes, cada una difeomorfa a $\mathbb R^{k-1}$, y
el grupo $\{\varepsilon\in\{\pm1\}^k:\prod_i\varepsilon_i=1\}\cong(\mathbb Z/2)^{k-1}$,
que actúa multiplicando coordenadas y preserva la función, las permuta de forma
simple y transitiva; el cociente es conexo [DEMOSTRADO-AQUÍ · L4-C49].

*Demostración.* En el conjunto ninguna coordenada se anula, así que el vector de
signos es localmente constante; los vectores de signos posibles son los
$2^{k-1}$ con producto $\operatorname{sgn}c$, y forman una sola clase del
subgrupo de producto $1$, que actúa sobre ellos de forma simple y transitiva.
Fijado el signo, $(\log|a_1|,\dots,\log|a_k|)$ recorre el hiperplano
$\sum_i\log|a_i|=\log|c|$. ∎

*Proposición 4.3 (componentes y órbitas).* Si $\Gamma$ actúa por homeomorfismos
preservando $L$ y $S_t$ es localmente conexo, $S_t/\Gamma$ es conexo si y sólo
si $\Gamma$ actúa transitivamente sobre el conjunto de componentes conexas de
$S_t$. Para $f=\langle a,b\rangle x$
y $c\neq0$, la fibra $\{\langle a,b\rangle=c\}$ es una sola órbita de $GL(h)$, y
una sola órbita de la componente de la identidad $GL^+(h)$ si y sólo si $h\ge2$
[DEMOSTRADO-AQUÍ · L4-C50].

*Demostración.* Si la acción es transitiva sobre las componentes, el cociente es
la imagen continua de una componente. Si no lo es, la unión de una órbita de
componentes y la de las restantes son abiertos (por conexión local) cerrados,
disjuntos e invariantes, y como la proyección al cociente es abierta, sus
imágenes desconectan el cociente. Para la órbita: dados $(a,b),(a',b')$ en la
fibra, $\mathbb R^h=\langle a\rangle\oplus\ker b^\top=\langle a'\rangle\oplus\ker b'^\top$
porque $b^\top a=c\neq0$. Sea $M$ con $Ma=a'$ y $M|_{\ker b^\top}=N$ un
isomorfismo cualquiera sobre $\ker b'^\top$. Entonces $Ma=a'$ y
$b'^\top M(\alpha a+k)=\alpha c=b^\top(\alpha a+k)$, es decir $M^\top b'=b$, o
sea $M^{-\top}b=b'$. Si $h\ge2$, cambiando el signo de $N$ en una dirección se
logra $\det M>0$; si $h=1$, $M=a'/a$ está determinado y su signo puede ser
negativo. ∎

El mecanismo de conexión del ejemplo lineal es la transitividad de un grupo
continuo de simetrías sobre la fibra. En redes ReLU el grupo continuo
(reescalados positivos) no es transitivo sobre las fibras, y el mecanismo que
describe [simsek2021geometry] es otro: con una neurona de más aparecen
direcciones nuevas en la fibra (partir o anular neuronas) que no son
simetrías y que conectan mínimos relacionados por permutaciones
[INTUICIÓN · L4-C51].

*Proposición 4.4 (barrera lineal en la fibra).* Si $\theta=(a,b)$ y
$\theta'=(a',b')$ cumplen $\langle a,b\rangle=\langle a',b'\rangle=c$, entonces a lo
largo del segmento $L(t)=t^2(1-t)^2(S-2c)^2$ con
$S=\langle a,b'\rangle+\langle a',b\rangle$, y $B(\theta,\theta')=(S-2c)^2/16$. Si
además $a=b$ y $a'=b'$ (soluciones equilibradas),
$B=\tfrac14(\langle a,a'\rangle-c)^2$ [DEMOSTRADO-AQUÍ · L4-C52].

*Demostración.* $\langle(1-t)a+ta',(1-t)b+tb'\rangle-c=c((1-t)^2+t^2-1)+t(1-t)S=t(1-t)(S-2c)$,
y el máximo de $t(1-t)$ es $\tfrac14$. Equilibradas: $S=2\langle a,a'\rangle$. ∎

*Proposición 4.5 (conexión lineal módulo permutaciones emerge con el ancho).*
(a) El flujo de gradiente de $L$ desde $(a_0,b_0)$ con $u_0=a_0+b_0\neq0$ (aquí
sin el factor $1/\sqrt2$ de 4.1, de modo que $\langle a,b\rangle=\tfrac14(|u|^2-|v|^2)$)
converge a $a_\infty=\tfrac12(u_\infty+v_\infty)$,
$b_\infty=\tfrac12(u_\infty-v_\infty)$ con $u_\infty=e^{\phi^*}u_0$,
$v_\infty=e^{-\phi^*}v_0$, $v_0=a_0-b_0$, y $\phi^*$ la única raíz de
$|u_0|^2e^{2\phi}-|v_0|^2e^{-2\phi}=4c$. Si $(a_0,b_0)=\sigma(g_a,g_b)$ con $g_a,g_b$ fijos y
$\sigma\to0$, entonces $a_\infty,b_\infty\to\sqrt c\,\hat u_0$ con
$\hat u_0=u_0/|u_0|$.
(b) Realización: sean $(g_i,g^\flat_i)_{i\ge1}$ y $(g'_i,g'^\flat_i)_{i\ge1}$ dos
sucesiones independientes de pares i.i.d. $N(0,1)$, y para cada $h$ sean
$(a_0,b_0)=\sigma\big((g_i)_{i\le h},(g^\flat_i)_{i\le h}\big)$ y $(a'_0,b'_0)$ lo
mismo con las primadas (los primeros $h$ términos); los límites de (a) se toman
con $\sigma\to0$ para cada $h$. «Casi seguramente» se refiere a este espacio de
probabilidad, común a todos los $h$. Cuando $h\to\infty$: sin simetrías,
$B\to c^2/4$ casi seguramente (un cuarto de la pérdida en el origen); módulo
$\Gamma_d$, $\min_{\gamma\in\Gamma_d}B(\theta,\gamma\theta')\to0$ casi
seguramente. Para todo $h\ge2$ la fibra es conexa (4.1) y, módulo el grupo
continuo $O(h)$, la barrera es $0$ [DEMOSTRADO-AQUÍ · L4-C54].

*Demostración.* (a) Con $L=(\langle a,b\rangle-c)^2$, $a'=-2e\,b$ y $b'=-2e\,a$ dan
$u'=-2e\,u$ y $v'=2e\,v$, luego $u=e^{\phi}u_0$, $v=e^{-\phi}v_0$ con
$\phi'=-2e=2c-\tfrac12(|u_0|^2e^{2\phi}-|v_0|^2e^{-2\phi})$,
una EDO autónoma escalar con lado derecho estrictamente decreciente en $\phi$;
$\phi$ converge monótonamente a su única raíz $\phi^*$. Al achicar $\sigma$,
$e^{\phi^*}\approx2\sqrt c/|u_0|\to\infty$ y $|v_\infty|=|v_0|e^{-\phi^*}=O(\sigma^2)\to0$,
así que $a_\infty,b_\infty\to u_\infty/2\to\sqrt c\,\hat u_0$.
(b) Por 4.4, con soluciones equilibradas de norma $\sqrt c$ y direcciones
$\hat u,\hat u'$, $B=\tfrac{c^2}4(1-\langle\hat u,\hat u'\rangle)^2$. Sin simetrías,
las direcciones $\hat u,\hat u'$ son $\xi/|\xi|,\xi'/|\xi'|$ con
$\xi_i=(g_i+g^\flat_i)/\sqrt2$ y $\xi'_i=(g'_i+g'^\flat_i)/\sqrt2$, los primeros $h$
términos de dos sucesiones independientes de variables i.i.d. $N(0,1)$
($u_0/\sigma=\sqrt2\,\xi$), como en el Lema 4.6, y $\langle\hat u,\hat u'\rangle\to0$ casi seguramente (ley de los
grandes números para $\langle\xi,\xi'\rangle/h$ y $|\xi|^2/h$), así que $B\to c^2/4$. Módulo $\Gamma_d$, por la
desigualdad de reordenamiento,
$\max_{\gamma}\langle\hat u,\gamma\hat u'\rangle=\sum_i|\hat u|_{(i)}|\hat u'|_{(i)}$
(coordenadas en valor absoluto ordenadas). Como
$$\sum_i|\xi|_{(i)}|\xi'|_{(i)}=\tfrac12\Big(|\xi|^2+|\xi'|^2-\sum_i(|\xi|_{(i)}-|\xi'|_{(i)})^2\Big),$$
$|\xi|^2/h,|\xi'|^2/h\to1$ y $\tfrac1h\sum_i(|\xi|_{(i)}-|\xi'|_{(i)})^2\to0$ casi
seguramente (C55), el cociente por $|\xi||\xi'|$ tiende a $1$ y $B\to0$. Lo de
$O(h)$: $Q\hat u'=\hat u$ para algún $Q$ ortogonal, y $(Qa',Qb')$ sigue en la
fibra y equilibrada. ∎

*Lema 4.6.* Sean $(\xi_i)_{i\ge1}$ y $(\xi'_i)_{i\ge1}$ sucesiones independientes
de variables i.i.d. $N(0,1)$, y para cada $h$ sean $\xi,\xi'\in\mathbb R^h$ sus
primeros $h$ términos. Entonces
$\tfrac1h\sum_i(|\xi|_{(i)}-|\xi'|_{(i)})^2\to0$ casi seguramente cuando
$h\to\infty$ [DEMOSTRADO-AQUÍ · L4-C55].

*Demostración.* Sean $F$ la función de distribución de $|N(0,1)|$ (continua y
estrictamente creciente en $[0,\infty)$), $F_h$ y $F'_h$ las empíricas de
$|\xi_i|$ y $|\xi'_i|$, y $q_h=F_h^{-1}$, $q'_h$, $q=F^{-1}$ las funciones
cuantil en $(0,1)$. Las coordenadas ordenadas son los valores de la cuantil
empírica: $\tfrac1h\sum_i(|\xi|_{(i)}-|\xi'|_{(i)})^2=\int_0^1(q_h-q'_h)^2$, que es
$\le2\|q_h-q\|_2^2+2\|q'_h-q\|_2^2$. Basta ver $\|q_h-q\|_2\to0$ casi
seguramente. Por Glivenko–Cantelli, $\sup|F_h-F|\to0$; como $F$ es continua y
estrictamente creciente, eso da $q_h(t)\to q(t)$ para todo $t\in(0,1)$ (si
$x=q(t)$ y $\delta>0$, $F(x-\delta)<t<F(x+\delta)$, y para $h$ grande lo mismo
vale con $F_h$). Por la ley fuerte de los grandes números,
$\|q_h\|_2^2=\tfrac1h\sum_i\xi_i^2\to1=\|q\|_2^2$. Convergencia puntual más
convergencia de las normas en $L^2$ dan convergencia en $L^2$ (Fatou aplicado a
$2q_h^2+2q^2-(q_h-q)^2\ge0$). ∎

En el lenguaje del transporte óptimo, el lema dice que las medidas empíricas de
$|\xi_i|$ y $|\xi'_i|$ se acercan en $W_2$ (en dimensión uno el acoplamiento
monótono es óptimo); el marco general está en [villani2009optimal], que no se
usa en la prueba.

La Proposición 4.5 reproduce en un modelo donde todo es explícito el patrón que
Entezari et al. observan empíricamente (C13): conexión lineal pobre sin
simetrías, buena módulo permutaciones, y mejor cuanto más ancha la red; y
muestra que ese patrón es independiente de la conexión topológica, que ya vale
en $h=2$. La explicación que da el modelo es estadística, no topológica: el
flujo desde escala chica elige una dirección aleatoria, y las permutaciones con
signo alinean dos direcciones aleatorias tanto mejor cuanto más coordenadas
hay, por concentración de medidas empíricas.

**10. Dificultades.** El modelo lineal tiene un grupo continuo de simetrías
enorme ($GL(h)$) que las redes ReLU no tienen, y en él la fibra es una órbita;
en ReLU la fibra no es una órbita y hace falta la estructura de [simsek2021geometry].
La Conjetura 4.A exige controlar la distribución de los límites del flujo, que
en el caso no lineal no se conoce en forma cerrada.

**11. Estrategias.** Para 4.A uso como hipótesis de trabajo, sin fuente leída,
que en el régimen de inicialización chica la dinámica temprana de redes de dos
capas alinea las neuronas con un número finito de direcciones
[HIPÓTESIS-DE-TRABAJO · L4-C71]; hay literatura sobre este alineamiento
temprano que no leí y que no registro. Si los límites se describen por una
medida empírica de neuronas,
el argumento de 4.5(b) (reordenamiento más el Lema 4.6) se generaliza
a un problema de asignación entre dos medidas empíricas en $\mathbb R^{d+1}$,
donde la tasa de $W_2$ en dimensión $d+1$ es más lenta.

**12. Si la respuesta es positiva.** Una predicción cuantitativa: la barrera
módulo permutaciones decae con el ancho al ritmo de la convergencia de medidas
empíricas en $W_2$, que depende de la dimensión de entrada.

**13. Si es negativa.** Si la barrera módulo permutaciones no decae en el caso
no lineal, la conectividad lineal observada no se explica por concentración y
habría que buscar otro mecanismo (p. ej. sesgos de la dinámica hacia
configuraciones canónicas).

**14. Relevancia matemática independiente.** Topología de fibras de aplicaciones
polinomiales con simetrías; problemas de asignación aleatorios.

**15. Relevancia explicativa.** Separa tres fenómenos que la literatura
confunde y da, para uno de ellos, un mecanismo con predicción (E3: dependencia
del ancho).

**16. Referencias.** Verificadas: freeman2016topology, venturi2018spurious,
nguyen2019connected, simsek2021geometry, entezari2021role. Pendiente:
villani2009optimal.

**17. Madurez.** M3 para las Proposiciones 4.1–4.5 y el Lema 4.6; M1 para la
Conjetura 4.A y la Pregunta 4.B.

### P5. Campo medio: qué usa realmente el teorema de convergencia global

**1. Título.** Levantamientos lineales de la realización y condiciones de
optimalidad cónicas.

**2. Fenómeno de origen.** F3: el descenso por gradiente encuentra mínimos
globales de un problema no convexo.

**3. Motivación matemática.** Para redes de dos capas
$f_\mu(x)=\int\varphi(x,\theta)\,d\mu(\theta)$ la realización es lineal en la
medida $\mu$ de neuronas, y el riesgo es convexo en $\mu$. Mei, Montanari y
Nguyen prueban, bajo sus condiciones A1–A3, con inicialización
$(\theta_i^0)_{i\le N}$ i.i.d. de ley $\rho_0$ y pasos $s_k=\varepsilon\,\xi(k\varepsilon)$,
que para cada tiempo fijo $t\ge0$ la medida empírica de las $N$ neuronas en el
paso $\lfloor t/\varepsilon\rfloor$ de SGD converge débilmente, casi seguramente,
a la solución $\rho_t$ de la EDP (7) (la dinámica distribucional, un flujo de
Wasserstein), a lo largo de toda sucesión $(N,\varepsilon_N)$ con $N\to\infty$,
$\varepsilon_N\to0$, $N/\log(N/\varepsilon_N)\to\infty$ y
$\varepsilon_N\log(N/\varepsilon_N)\to0$: el paso tiende a cero junto con el
aumento del ancho [ESTABLECIDO · L4-C56] [mei2018mean] (teorema 3). La pregunta es qué parte de esta estructura es la que explica la
convergencia global, para saber qué buscar en arquitecturas profundas.

**4. Definiciones.** $\mathcal R(\mu)=\mathbb E\,\ell(y,f_\mu(x))$ con $\ell$
convexa en el segundo argumento. Primera variación
$V_\mu(\theta)=\mathbb E[\partial_2\ell(y,f_\mu(x))\,\varphi(x,\theta)]$.
Homogeneidad: $\varphi(x,r\theta)=r^2\varphi(x,\theta)$ para $r>0$ (p. ej.
$\theta=(a,w)$, $\varphi=a\,\mathrm{ReLU}(w\cdot x)$).

**5. Hipótesis.** Diferenciabilidad suficiente para que $V_\mu$ exista y
$\mathcal R(\mu+\varepsilon(\nu-\mu))$ sea derivable en $\varepsilon=0$.

**6. Preguntas.**

- *Pregunta 5.A.* Para redes de tres o más capas en el límite de campo medio
  [nguyen2020rigorous], ¿existe un espacio $\tilde\Theta$ y una medida sobre él en
  la que la realización sea lineal *y* en la que el descenso por gradiente de la
  red finita corresponda a un flujo de gradiente cuyas condiciones de
  estacionariedad impliquen las del Lema 5.3? Las mezclas de copias de la red
  entera (Proposición 5.1(b)) dan linealidad, pero no la segunda condición,
  porque las neuronas de la última capa comparten las capas inferiores.

**7. Resultados existentes.** C05 (Chizat–Bach); C56. Nguyen y Pham enuncian,
como resultado informal y simplificado que atribuyen a Chizat y Bach, que en
redes de dos capas de campo medio con pérdida convexa en el segundo argumento,
si la inicialización $\mu_0$ tiene soporte completo y bajo condiciones
adecuadas de regularidad y de convergencia, el riesgo de $\mu_t$ tiende al
ínfimo sobre las medidas cuando $t\to\infty$ [ESTABLECIDO · L4-C72]
[nguyen2020rigorous] (§1, teorema 2). Por otra vía, el problema de dos capas
ReLU con decaimiento de pesos y $m\ge m^*$ neuronas, con $m^*$ el umbral del
artículo, tiene el mismo valor óptimo que un programa cónico convexo de
dimensión finita [ESTABLECIDO · L4-C57] [pilanci2020neural] (teorema 1).

**8. Ejemplos y contraejemplos.** Proposición 5.2.

**9. Resultados parciales.**

*Proposición 5.1 (la convexidad es barata).* (a) $\mathcal R$ es convexo en
$\mu$ con la estructura lineal de las medidas. (b) Para cualquier familia
paramétrica $\{f_\theta\}$, por profunda que sea, el riesgo de las mezclas
$\mu\mapsto\mathbb E\,\ell(y,\int f_\theta\,d\mu(\theta))$ es convexo
[DEMOSTRADO-AQUÍ · L4-C58].

*Demostración.* $\mu\mapsto f_\mu(x)$ es lineal y $\ell$ es convexa; la esperanza
conserva la convexidad. (b) es (a) con $\varphi(x,\theta)=f_\theta(x)$. ∎

La convexidad del riesgo en un levantamiento lineal está disponible para toda
arquitectura (basta promediar copias). Lo que no está disponible en general es
que el descenso sobre la red finita sea una discretización por partículas de un
flujo en ese levantamiento: en dos capas cada neurona es una partícula
independiente; en una red profunda, las neuronas de la última capa comparten
parámetros, y las mezclas de redes enteras no son lo que el descenso optimiza.

*Proposición 5.2 (no hay convexidad geodésica).* En general $\mathcal R$ no es
convexo a lo largo de geodésicas de Wasserstein. Ejemplo: un dato $(x,y)=(1,0)$,
$\varphi(x,\theta)=\theta_2\tanh(\theta_1x)$ y pérdida cuadrática
[DEMOSTRADO-AQUÍ · L4-C59].

*Demostración.* Entre medidas de Dirac la geodésica de $W_2$ es
$\delta_{(1-t)\theta_0+t\theta_1}$ (el único acoplamiento es el trivial), así que
la convexidad geodésica obligaría a que $\theta\mapsto\mathcal R(\delta_\theta)$
fuera convexa. Con $\theta_2=1$, $\mathcal R(\delta_\theta)=\tanh^2\theta_1$, que
es acotada y no constante en $\mathbb R$, luego no es convexa. ∎

*Lema 5.3 (optimalidad cónica).* Si $V_{\mu_\infty}\ge0$ en todo $\Theta$ y
$V_{\mu_\infty}=0$ en $\operatorname{sop}\mu_\infty$, entonces $\mu_\infty$
minimiza $\mathcal R$ sobre las medidas positivas. Si $\varphi$ es
2-homogénea, la estacionariedad de Wasserstein ($\nabla V_{\mu_\infty}=0$ en el
soporte) ya implica $V_{\mu_\infty}=0$ en el soporte [DEMOSTRADO-AQUÍ · L4-C60].

*Demostración.* Por convexidad y derivabilidad en la dirección $\nu-\mu_\infty$,
$\mathcal R(\nu)\ge\mathcal R(\mu_\infty)+\int V_{\mu_\infty}\,d(\nu-\mu_\infty)=\mathcal R(\mu_\infty)+\int V_{\mu_\infty}\,d\nu\ge\mathcal R(\mu_\infty)$.
Homogeneidad: $V_\mu(r\theta)=r^2V_\mu(\theta)$, y derivando en $r=1$ (Euler),
$\theta\cdot\nabla V_\mu(\theta)=2V_\mu(\theta)$, que se anula donde $\nabla V_\mu=0$. ∎

El lema separa los dos ingredientes del teorema de Chizat–Bach: la
estacionariedad más la homogeneidad dan la igualdad en el soporte; la
desigualdad $V\ge0$ fuera del soporte es lo que exige la hipótesis topológica
sobre la inicialización (si $V<0$ en algún lugar alcanzable, masa fluiría
hacia allí) [ARGUMENTO-PARCIAL · L4-C61]. Falta, para que esto sea una
reconstrucción del teorema, el argumento de escape de [chizat2018global]
(Apéndice C), que no reproduzco.

**10. Dificultades.** La Pregunta 5.A puede no tener respuesta positiva: Nguyen
y Pham subrayan que el límite de campo medio es una dinámica genuinamente no
lineal [nguyen2020rigorous] (§1), y en redes profundas las neuronas de una capa
comparten las capas inferiores (comentario tras la Proposición 5.1). La dualidad convexa finita (C57) es exacta pero es
estática: no dice qué hace el descenso.

**11. Estrategias.** Buscar el levantamiento por caminos: en redes lineales
profundas $f$ es lineal en el producto tensorial de las capas, y el descenso
sobre las capas es un flujo sobre ese producto con una métrica no euclídea (P2);
estudiar si la condición del Lema 5.3 tiene un análogo en ese espacio.

**12. Si la respuesta es positiva.** Un principio de convergencia global para
redes profundas con hipótesis verificables (linealidad del levantamiento más
optimalidad cónica).

**13. Si es negativa.** La convergencia global de redes profundas no se
explicaría por convexificación y habría que buscar otro principio
(p. ej. ausencia de valles espurios por sobreparametrización, C46).

**14. Relevancia matemática independiente.** Flujos de gradiente en espacios de
medidas con funcionales convexos pero no geodésicamente convexos.

**15. Relevancia explicativa.** Alta para dos capas (explica, en el sentido de
M0, por qué el flujo de campo medio, si converge, converge a un mínimo global);
baja, por ahora, para redes profundas.

**16. Referencias.** Verificadas: chizat2018global, mei2018mean,
nguyen2020rigorous, pilanci2020neural.

**17. Madurez.** M3 para la Proposición 5.1, la 5.2 y el Lema 5.3; M2 para C61;
M1 para la Pregunta 5.A.

## Lo que las propuestas dicen sobre las preguntas de partida

Esta sección no agrega resultados; ordena los de arriba según las preguntas de
`../PROTOCOLO.md`.

- *Pregunta 1 (modelización frente a explicación).* El criterio M0 (C01)
  funcionó como filtro: separó la agudeza de un punto, que no cumple E4 (C02),
  de la agudeza de fibra, que sí (C40), y separó la convexidad por levantamiento,
  que se obtiene gratis (C58), de lo que realmente explica la convergencia
  global (C60, C61).
- *Pregunta 5 (arquitectura, parametrización, dinámica, datos, generalización).*
  En las cinco propuestas la parametrización entra a través de la geometría de
  $R$ (C10): singularidades (P1), métrica (P2), hessiano normal (P3), fibras y
  simetrías (P4), linealidad en un levantamiento (P5). Los datos entran por la
  posición de la verdad respecto de las singularidades (C19, C76) y por la
  forma de la fibra de la pérdida (C42).
- *Preguntas 6–8 (qué aporta la teoría de categorías; estructura mínima;
  fenómenos superiores).* El invariante explicativo de P1 no es aditivo bajo
  composición en serie (C64), así que una descripción composicional de la
  complejidad tendría que ser laxa, con un defecto en cada interfaz. Ninguno de
  los resultados explicativos de este informe usa estructura de dimensión
  categórica mayor que la de aplicaciones entre espacios de dimensión finita
  con métrica y simetrías [INTUICIÓN · L4-C66]; esto no es evidencia de que las
  estructuras superiores sean innecesarias, sólo de que estos fenómenos no las
  piden.
- *Pregunta 10 (preguntas que se dejan de formular).* Tres que no aparecen en los
  marcos composicionales leídos: dónde está la verdad respecto de las
  singularidades de $R$; qué ve el paso de aprendizaje a través de las fibras de
  $R$; y qué parte de la conectividad del paisaje es topología y qué parte es
  estadística de la inicialización (C54).

## Evaluación de las propuestas

Escala: baja / media / alta / no evaluable. Cada celda, con su justificación.
La novedad se evalúa con lo leído; ninguna celda afirma originalidad.

| Propuesta | Novedad potencial | Profundidad | Solidez | Generalización | Fertilidad | Capacidad explicativa | Capacidad predictiva | Independencia respecto de GAIA | Viabilidad |
|---|---|---|---|---|---|---|---|---|---|
| P1. Geometría singular (RLCT) | media: la teoría es de Watanabe; la cota por el rango del hessiano (C20) y el corolario del ancho (C26) no los encontré en lo leído | alta: usa resolución de singularidades y la teoría de la función zeta, y el Teorema 1.3 es un enunciado de geometría analítica real | media: las Proposiciones 1.4 y 1.5(b) están demostradas, pero los Lemas 1.1–1.2, el Teorema 1.3 y la Proposición 1.5(a) quedan como argumento parcial (falta la mitad de divergencia del Lema 1.1), la Proposición 1.5 tuvo que corregirse en el borde (C74) y C26 depende de condiciones no revisadas | media: cálculos sólo para redes lineales; la teoría es general | alta: Pregunta 1.A y Conjetura 1.B son problemas abiertos con estrategia | alta para aprendices bayesianos (E1–E4); baja para SGD hasta resolver 1.B | media: predice $\lambda/n$, pero sólo asintóticamente en $n$ | alta: no usa estructura categórica (C11 es sólo interpretación) | media: el RLCT de redes no lineales es difícil |
| P2. Geometría de la parametrización | baja: el núcleo es de Li et al. y Amid–Warmuth; el criterio de Codazzi y el corolario de precondicionadores son pequeños | media: geometría hessiana clásica en coordenadas, sin teoría nueva | alta: Proposiciones 2.1 y 2.4 y Corolario 2.2 demostrados; el Ejemplo 2.3(c) se corrigió (sesgo ponderado, C36) y el alcance de 2.3(b) se acotó (C34) | baja: caso cuadrado | media: Conjetura 2.A y Pregunta 2.B son concretas pero locales | media: explica el sesgo implícito de la clase conmutante | alta en esa clase: predice el interpolador elegido, incluido el peso por la inicialización (C36) | alta: sólo usa geometría diferencial en $\mathbb R^d$ | alta para 2.B (álgebra lineal de tensores); media para 2.A (requiere control de trayectorias) |
| P3. Estabilidad en el espacio de funciones | media: la noción de solución estable es de Nacson et al.; la invariancia (C40), la inercia funcional (C42) y la refutación (C44) son observaciones propias | media: sistemas dinámicos discretos de dimensión baja; los resultados son cuentas exactas | alta en los modelos tratados, con $c\ne0$ y la conclusión de 3.3 condicionada a la convergencia (C41–C42) | media: los modelos explícitos son lineales; C38 cubre ReLU de una capa con una condición necesaria | alta: la Pregunta 3.A abre un problema dinámico concreto (C70) | media: responde a la objeción de Dinh et al., pero no cubre el borde de estabilidad | media: escala $1/\eta$ de la norma de estabilidad, sólo como cota necesaria | alta: no usa estructura categórica | alta para 3.A en el modelo escalar (dinámica de intervalo); media para 3.B (falta la suficiencia) |
| P4. Topología módulo simetrías | media: el mecanismo estadístico de C54 en un modelo resoluble no lo encontré en lo leído | media: topología de fibras y concentración de medidas empíricas, sin herramientas pesadas | alta: todo demostrado en el modelo lineal, incluido el lema de concentración (C55), con la realización probabilística explícita | baja: modelo lineal con un grupo continuo grande | alta: Conjetura 4.A es contrastable | media: separa tres fenómenos y explica uno | media: predice la dependencia de la barrera con el ancho en el modelo lineal; en el no lineal sólo vía 4.A | alta: usa topología y probabilidad, no categorías | media: 4.A exige describir los límites del flujo no lineal y se apoya en la hipótesis C71 |
| P5. Campo medio | baja: reorganiza resultados conocidos | media: análisis en espacios de medidas, pero los resultados propios son elementales | alta para C58–C60; parcial en C61 | baja para redes profundas: el levantamiento útil sólo existe en dos capas | media: Pregunta 5.A es abierta pero sin un primer caso calculable | alta para dos capas; baja para profundas | baja: no produce predicciones cuantitativas nuevas | alta: no usa estructura categórica | baja para 5.A: el límite profundo es no lineal y no hay candidato a levantamiento |

## Abandonado y negativo

### Marcos considerados y abandonados

- **Geometría tropical.** Las redes ReLU con pesos enteros son funciones
  racionales tropicales [ESTABLECIDO · L4-C62] [zhang2018tropical], lo que da
  cotas de cantidad de regiones lineales. Lo abandono como marco explicativo del
  *aprendizaje*: en lo leído no hay ningún teorema que ligue invariantes
  tropicales con la dinámica de entrenamiento o con la generalización, y la
  expresividad no es el fenómeno que falta explicar [INTUICIÓN · L4-C63].
- **Teoría de la información (cota por información mutua).** C09 es un
  invariante con su teorema, pero calcular $I(S;W)$ para un algoritmo es el
  problema entero; no encontré una forma de formular un problema concreto que
  no fuera ese cálculo. Queda en el mapa.
- **Matrices aleatorias.** El doble descenso lineal ya tiene explicación completa
  (C03). No formulé un problema propio que agregara algo.
- **Topología de los datos (homología persistente).** Descartada antes de
  desarrollarla: no conozco un teorema que ligue invariantes persistentes de los
  datos con el error de generalización, y la propuesta corría el riesgo de ser
  una analogía terminológica, que el mandato pide evitar. No se agregó ninguna
  referencia porque no se leyó ninguna.

### Resultados negativos

- **El RLCT no es aditivo bajo composición en serie.** Verdad $0$ y prior
  uniforme: el modelo $y=a\,x$ en $[-1,1]$ tiene $K\propto a^2$ y
  $\lambda=\tfrac12$; la composición en serie de dos de ellos, $y=b(ax)$ en
  $[-1,1]^2$, tiene $K\propto(ab)^2$ y $\lambda=\tfrac12$ (Proposición 1.4(a)
  con $k=2$), no $\tfrac12+\tfrac12$ [DEMOSTRADO-AQUÍ · L4-C64]. Lo mismo vale
  con verdad $c\ne0$ y prior uniforme en $[-R,R]$ y $[-R,R]^2$ con $R>\max(|c|,\sqrt{|c|})$:
  $\lambda=\tfrac12$ para $y=ax$ y, por la Proposición 1.5(b) (C76; el punto
  $(\sqrt{|c|},\pm\sqrt{|c|})$ de la fibra es interior), también para $y=b(ax)$.
  Con $c\ne0$ el defecto, $\tfrac12$, es la mitad de la dimensión de la fibra
  $\{ab=c\}$, que es unión de órbitas de la simetría de interfaz
  $(a,b)\mapsto(ta,b/t)$: bajo $t>0$ son dos órbitas, una por rama de la
  hipérbola; bajo $t\in\mathbb R^\times$ es una sola, porque $t=-1$ intercambia
  las ramas (como distingue C50 para $h=1$); con $c=0$ la fibra es la unión
  de los dos ejes, el origen es una órbita propia (un punto fijo) y esa
  descripción no se aplica, aunque el defecto también es $\tfrac12$. En
  general, en puntos donde vale la Proposición 1.5, conjeturo sin prueba que el
  defecto respecto de la suma de las partes es la mitad de la dimensión de la
  fibra [INTUICIÓN · L4-C65].
- **Planitud y generalización (C42).** En $\langle a,b\rangle x$ la selección por
  estabilidad no tiene efecto en la función aprendida: el argumento «paso grande
  ⇒ mínimos planos ⇒ mejor generalización» no tiene contenido allí donde la
  fibra de la pérdida contiene una sola función.
- **Optimización restringida al conjunto estable (C44).** Refutado como
  enunciado sobre límites.
- **Sin valles espurios no implica subniveles conexos (C48, $h=1$).**
- **Convexidad geodésica (C59).** La vía de convexidad de desplazamiento para el
  campo medio está cerrada en general; la convergencia global se apoya en otra
  cosa (C60, C61).
- **Asintótica de la teoría singular (C28).** El Corolario 1.6 es un resultado de
  $n$ grande con el modelo fijo; no dice nada del régimen de interpolación
  $d\gg n$, que es el de F1.
- **Proposición 1.5.** Probablemente conocida (caso «mínimamente singular» en
  Watanabe); no se cuenta como aporte hasta cotejarla con
  [watanabe2009algebraic].
- **Proposición 1.5 en el borde (C74).** La versión global de la entrega
  anterior extendía el resultado a los puntos del borde «con los mismos
  exponentes». Es falso: en un disco con el único cero en el borde el RLCT es
  $3/4$, no $1/2$. La versión corregida pide un cero interior.

## Respuesta a la verificación

La verificación cruzada (`obs/F2-L4.md`, veredicto «observaciones») hizo 15
observaciones. Las apliqué todas; no hay ninguna con la que no esté de acuerdo.
Las conclusiones no cambian, salvo donde una observación mostró un paso falso:
la versión de borde de la Proposición 1.5 queda refutada (C74) y el Ejemplo
2.3(c) pasa a enunciar un sesgo ponderado. Los claims nuevos son C68–C75.

1. Aplicada. P1, Proposición 1.5: la parte local exige un cero interior; la
   global pide $W$ semianalítico, todo cero liso y un cero interior con prior
   positivo, y prueba también la multiplicidad con cotas de dos lados (C21). El
   contraejemplo del disco queda como C74 y se agrega a «Abandonado y negativo».
   Se ajustan el Corolario 1.6 (C26), C64, ahora con verdad y prior concretos,
   y C65, con la órbita sólo para $c\ne0$ y los dos ejes en $c=0$.
2. Aplicada. P2, Ejemplo 2.3(c) (C36): con $w_0=\delta q$ el límite minimiza el
   $\ell_1$ ponderado $\sum_iq_i^{2/p-1}w_i$ para $p\ge3$ (y $\sum_iw_i$ para
   $p=2$), con la prueba del paso al minimizador límite. Con $q=\mathbf 1$ el
   sesgo es $\ell_1$. Se retira «caso particular del teorema 3» de Woodworth et
   al. y se describe su modelo firmado en P2.7.
3. Aplicada. P3, Proposiciones 3.2 y 3.3 (C41, C42): $c\ne0$ en (a) y (b),
   observación aparte para $c=0$, y 3.3 reformulada como «si converge a un
   mínimo global, realiza $cx$», con el ejemplo del origen.
4. Aplicada. P1, punto 4 y Lemas 1.1–1.2 y Teorema 1.3 (C15–C17, C20): se
   excluye el germen nulo, el paso 3 trata $r=0$ con la cota $\lambda\ge0$ del
   Lema 1.1 y la comparación sólo para la cota superior, y C16 consigna las
   condiciones fundamentales (1)–(4) del teorema 1 de Watanabe.
5. Aplicada. P2, Ejemplo 2.3(b) (C34): la frase queda acotada al potencial
   espejo fijo que reproduce el flujo para toda pérdida.
6. Aplicada. P3, puntos 3, 4, 6, 7 y la moraleja tras la Proposición 3.3 (C37,
   C38, C43): se separan la definición 1 de Nacson et al. (SGD linealizado, en
   esperanza) y el criterio para GD, cuya equivalencia se prueba (C68). C38
   pasa a ser una cota superior necesaria, con nudos fuera de los datos. Se
   corrigen el alcance del teorema 3 y la frase «C38 lo calcula».
7. Aplicada. P3, punto 7 (C39): se incorporan A1–A2 y la monotonía se
   reemplaza por el cálculo exacto de cuándo crece la fórmula y su crecimiento
   lineal asintótico para $T\ne0$ (C69).
8. Aplicada. M0–M1 (C02–C05): hessiano no nulo en Dinh et al., hipótesis de
   diseño de Hastie et al., interpolación como premisa y $w_0=\mathbf 1$ en
   Woodworth et al., hipótesis 3.2 y convergencia en $W_2$ en Chizat y Bach.
   Los resúmenes de `CLAIMS.toml` se corrigen igual, y `REFERENCIAS.toml` y
   `FUENTES.md` ubican la definición 5 de Dinh et al. en §3.
9. Aplicada. P2, punto 7 (C29–C31): hipótesis 3.5 y pérdidas dependientes del
   tiempo en el teorema 4.9, hipótesis completas del corolario 4.13, enunciado
   preciso del corolario 4.12 y factorización $L=\widetilde L(Zw)$ en C31 (y en
   P2.5 y el Ejemplo 2.3(a)).
10. Aplicada. P4, punto 7 (C46–C47): hipótesis 2.2 para el teorema 4.2 y
    muestras distintas en Nguyen; §5 y la unicidad salvo permutaciones en
    Şimşek et al. También en el registro de referencias.
11. Aplicada. P5, puntos 3 y 7 (C56–C57): límite conjunto de ancho y paso a
    tiempo fijo, bajo A1–A3 con inicialización i.i.d., en Mei et al., y
    $m\ge m^*$ en Pilanci y Ergen.
12. Aplicada. P1.8 (rango del autovalor a lo largo de una órbita); P2.11
    (corchete de grado 3); P3.11 (unimodalidad en un intervalo explícito, C70);
    P4.11 (hipótesis de alineamiento temprano registrada, C71); P5.7 (teorema
    informal de Nguyen y Pham con sus hipótesis, C72); P1.2 (BIC reescrito con
    C07, C19 y C20); P1.11 (distancia de Newton como hipótesis de trabajo, C73);
    M3 (C11 presentado como interpretación, con la operación concreta de `Learn`
    registrada en C75).
13. Aplicada. P4, Proposición 4.5 y Lema 4.6 (C54, C55): se restituye el factor
    2 de la EDO y se explicita la realización por los primeros $h$ términos de
    sucesiones i.i.d. El resumen agrega «$0\le t<c^2$» (C48), y C50 dice
    «componentes conexas».
14. Aplicada. P1 y P2, punto 6 (C25, C35): proceso, unicidad de la medida
    estacionaria, ruido no degenerado y orden de los límites en la Conjetura
    1.B; norma de $T$, dominio, tolerancia de $\nabla^2\tilde\psi$ y dependencia
    de las constantes en la Conjetura 2.A, cada una con lo que la refutaría.
15. Aplicada. Evaluación: cada celda tiene su justificación. Se revisaron
    «todo demostrado» y la solidez de P1–P3 y las madureces (punto 17 de P1–P3).

### Cierre

Cierre de los cinco errores de la re-verificación (`obs/F2-L4-r1.md`), sin
demostraciones nuevas. Las once precisiones (P1–P11) pasan a la Fase III.

- E1 (C26). Ajustado: la multiplicidad con verdad $0$ se afirma sólo para el
  prior uniforme en la bola centrada en el origen (Proposición 1.4(b)), con el
  ejemplo de $[1,2]\times[-1,1]$ como advertencia; P1, Corolario 1.6.
- E2 (C65). Ajustado: dos órbitas bajo $t>0$, una bajo $t\in\mathbb R^\times$;
  «Abandonado y negativo», resultados negativos.
- E3 (uso global de C15). Degradado: C15 (Lema 1.1) pasa a argumento parcial M2,
  con el hueco de la cota inferior descrito tras su demostración; arrastra a C17
  (Lema 1.2), C20 (Teorema 1.3) y C21 (ahora sólo la Proposición 1.5(a)), los
  tres argumento parcial M2. La Proposición 1.5(b), cuya prueba no usa esos
  lemas, queda como C76 demostrado aquí; C26, C64 y C65 dependen de C76 en lugar
  de C21. C74 se ajusta (el polo se lee directamente de la integral del disco,
  sin el Lema 1.1) y conserva su etiqueta. Se actualizan Resumen, P1.2, P1.17 y
  Evaluación.
- E4 (C43). Ajustado: la conjetura pide $\eta<2$ y la cota
  $c\,(\frac1\eta-\frac12)$, que conserva el umbral absoluto del paso, y registra
  el contraejemplo de la versión anterior; P3, Conjetura 3.B (y P3.12).
- E5 (P1.8). Ajustado: el recorrido del autovalor a lo largo de una órbita
  distingue $a,b\ne0$, exactamente uno nulo y el origen, y el de la fibra
  distingue $c\ne0$ y $c=0$; P1, punto 8.
