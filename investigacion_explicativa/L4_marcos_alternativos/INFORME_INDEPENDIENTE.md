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
(P1) El RLCT local queda entre $r/2$ y $r/2+(d-r)/4$, con $r$ el rango del
hessiano, y las dos cotas se alcanzan (C20). En $\langle a,b\rangle x$ el
RLCT es $\tfrac12$ para todo ancho; con verdad nula, el ancho cambia sólo la
multiplicidad (C19, C26). El RLCT no es aditivo bajo composición en serie (C64).
(P2) En el caso cuadrado, que el flujo de gradiente reparametrizado sea un
descenso espejo equivale a una simetría de Codazzi de la métrica empujada
(C27). Eso da un criterio para precondicionadores (C33) y muestra que las
únicas parametrizaciones cuadráticas conmutantes son redes diagonales salvo
rotación (C67). (P3) La agudeza mínima sobre la fibra de una función es
invariante por simetrías, a diferencia de la agudeza de un punto (C40). En
$\langle a,b\rangle x$ la selección por estabilidad no cambia la función
aprendida (C42). Además es falso que el límite del descenso minimice la pérdida
sobre la región linealmente estable (C44, refutado). (P4) En
$\langle a,b\rangle x$, los subniveles son conexos si y sólo si $h\ge2$ (C48).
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
no cambia la función y vuelve arbitrariamente grande la norma espectral del
hessiano en un mínimo [ESTABLECIDO · L4-C02] [dinh2017sharp]. Por lo tanto la
«agudeza» medida por el hessiano no satisface (E4) y no puede ser, sin más, el
invariante de una explicación de la generalización. Este hecho reaparece en P1 y
P3.

### M1. Fenómenos que piden explicación

Se listan sólo fenómenos con un enunciado matemático preciso en la literatura
leída; la lista no es exhaustiva.

- **F1. Generalización con sobreparametrización e interpolación (doble descenso).**
  La curva de riesgo en función de la capacidad tiene un pico en el umbral de
  interpolación y vuelve a bajar después [belkin2018reconciling]. En el modelo
  lineal isótropo con estimador de mínima norma, con $p/n\to\gamma$, el riesgo
  límite es $\sigma^2\gamma/(1-\gamma)$ para $\gamma<1$ y
  $r^2(1-1/\gamma)+\sigma^2/(\gamma-1)$ para $\gamma>1$
  [ESTABLECIDO · L4-C03] [hastie2019surprises]. El análisis usa la ley
  de Marchenko–Pastur para el espectro de la covarianza muestral, y la
  divergencia en $\gamma=1$ se lee en la fórmula: es una explicación completa
  en el sentido de M0, pero sólo para modelos lineales en los parámetros.
- **F2. Sesgo implícito de la optimización.** Entre los infinitos interpoladores,
  el algoritmo elige uno determinado. Para la parametrización
  $\beta=u_+^{2}-u_-^{2}$ el flujo de gradiente desde escala $\alpha$ converge al
  minimizador de una «hiperentropía» $Q_\alpha$ sujeto a $X\beta=y$, que
  interpola entre la norma $\ell_2$ ($\alpha\to\infty$) y la $\ell_1$
  ($\alpha\to 0$) [ESTABLECIDO · L4-C04] [woodworth2020kernel].
- **F3. Éxito de la optimización no convexa.** En el límite de campo medio de
  redes de dos capas, el flujo de gradiente es un flujo de Wasserstein y, bajo
  homogeneidad y una condición de soporte en la inicialización, si converge lo
  hace a un minimizador global [ESTABLECIDO · L4-C05] [chizat2018global].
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

[INTUICIÓN · L4-C11] Las construcciones categóricas usuales para aprendices
(la categoría `Learn` y la construcción `Para` de Fong–Spivak–Tuyéras
[fong2017backprop], y la organización simplicial de módulos de GAIA, con
conjuntos simpliciales, llenado de cuernos, coálgebras y extensiones de Kan
[mahadevan2024gaia]) tratan el espacio de parámetros como un objeto y la
actualización como un morfismo, y en esa abstracción se olvidan justamente la
métrica, el rango de $dR$ y las singularidades de las fibras. No afirmo que una
categoría enriquecida no pueda registrar esa información; afirmo que en los
marcos leídos no está, y que es la que usan los resultados explicativos de este
informe. Es una respuesta parcial a la pregunta de partida 6.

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
Los modelos con muchos más parámetros que datos no pagan el costo $\tfrac d2\log n$
que la teoría regular (BIC) asigna a $d$ parámetros. (b) Las medidas de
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
(el RLCT) y $m$ su orden [watanabe2010asymptotic]. Por el teorema de forma
estándar, existe una aplicación analítica propia $g:M\to W$ tal que en cada
carta local $K(g(u))=u_1^{2k_1}\cdots u_d^{2k_d}$ y
$\varphi(g(u))|g'(u)|=b(u)\,|u_1^{h_1}\cdots u_d^{h_d}|$ con $b>0$, y entonces
$\lambda=\min_\alpha\min_j\frac{h_j+1}{2k_j}$ y $m$ es la mayor cantidad de
índices que realizan el mínimo [ESTABLECIDO · L4-C16] [watanabe2012wbic]. El
*RLCT local* $\lambda(w^*)$ es el de $K$ con el prior restringido a un entorno
chico de $w^*$; el RLCT global es el mínimo de los locales sobre $W_0$
[ESTABLECIDO · L4-C22] [lau2023local]. Notación: para $K\ge 0$ analítica y
$\varphi>0$ cerca de un punto, escribo $\lambda(K)$ y $m(K)$ para los valores
locales.

**5. Hipótesis.** Verdad realizable ($\min K=0$), modelo analítico, prior
positivo en un entorno de los puntos considerados. Para trasladar a error de
generalización: las condiciones fundamentales de Watanabe, que no reviso caso
por caso.

**6. Preguntas y conjeturas.**

- *Pregunta 1.A.* Para $f_w(x)=\sum_{i=1}^h a_i\tanh(b_ix)$ con ruido gaussiano,
  $x\sim N(0,1)$ y verdad $f^*$ realizable con $h^*<h$ neuronas, calcular
  $\lambda(h,h^*)$ y $m(h,h^*)$. Es el primer caso no lineal en el que (E3) daría
  una predicción cuantitativa de cuánto cuesta cada neurona sobrante.
- *Conjetura 1.B.* Sea $\mu_\eta$ la medida estacionaria de SGD con paso $\eta$
  cerca de un conjunto de mínimos $W_0$, con ruido de covarianza proporcional al
  hessiano. Conjeturo que $\mu_\eta(\{L<\varepsilon\})$ escala como
  $\varepsilon^{\lambda'}$ con un exponente $\lambda'$ que coincide con el RLCT
  local cuando el ruido es isótropo y difiere de él en general
  [CONJETURA · L4-C25]. Si $\lambda'\neq\lambda$, la complejidad relevante para
  SGD no es la bayesiana y P1 explicaría sólo el aprendizaje bayesiano.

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
en un mínimo, $\|a\|^2+\|b\|^2$, recorre $[2|c|,\infty)$ (ver P3).

**9. Resultados parciales.**

*Lema 1.1 (abscisa de convergencia).* Con las hipótesis de 5,
$\lambda=\sup\{s\ge0:\int K^{-s}\varphi<\infty\}$, y $\int K^{-\lambda}\varphi=\infty$
[DEMOSTRADO-AQUÍ · L4-C15].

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
realiza el mínimo, donde $b\ge c>0$, y esa integral diverge para $s\ge\lambda$. ∎

*Lema 1.2 (comparación).* Sean $K_1,K_2\ge0$ analíticas cerca de $w^*$, ceros
en $w^*$. (a) Si $K_2\le CK_1$ cerca de $w^*$, entonces
$\lambda(K_2)\le\lambda(K_1)$. (b) Si $c\,K_1\le K_2\le C K_1$, entonces
$(\lambda,m)(K_1)=(\lambda,m)(K_2)$. (c) Si $\Phi$ es un difeomorfismo analítico
local con $\Phi(w^*)=v^*$ y $K'$ es analítica cerca de $v^*$ con
$K=K'\circ\Phi$, entonces $(\lambda,m)(K)=(\lambda,m)(K')$
[DEMOSTRADO-AQUÍ · L4-C17].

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
$w^*\in\mathbb R^d$ con $K(w^*)=0$, y sea $r=\operatorname{rango}\nabla^2K(w^*)$.
Entonces
$$\frac r2\;\le\;\lambda(w^*)\;\le\;\frac r2+\frac{d-r}4,$$
y las dos cotas se alcanzan [DEMOSTRADO-AQUÍ · L4-C20].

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
Paso 3 (comparación). Por el Lema 1.2(c) basta acotar $\lambda(|x'|^2+g)$. Como
$|x'|^2\le|x'|^2+g\le C'(|x'|^2+|y|^4)$, el Lema 1.2(a) da
$\lambda(|x|^2)\le\lambda\le\lambda(|x|^2+|y|^4)$ (las dos son funciones en
$\mathbb R^d$). Por el Lema 1.1, $\int_{|x|,|y|\le1}|x|^{-2s}dx\,dy<\infty$ sii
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
$K(w)=\|R(w)-f^*\|^2_{L^2(q_X)}$ con $R$ analítica, y sea $w^*\in W_0$ tal que,
cerca de $w^*$, $R$ es una submersión sobre una subvariedad analítica encajada
$\mathcal M\ni f^*$ de dimensión $d_F$. Entonces $\lambda(w^*)=d_F/2$ y
$m(w^*)=1$. Si el prior es positivo en todo $W$ y eso vale en todo punto de
$W_0$ (en los puntos del borde de $W$ la integral es sobre medio entorno, con
los mismos exponentes), el RLCT global es $d_F/2$ con multiplicidad $1$
[DEMOSTRADO-AQUÍ · L4-C21].

*Demostración.* Con una carta $\psi$ de $\mathcal M$ en $f^*$, la distancia en
$L^2$ restringida a $\mathcal M$ es comparable a $|\psi(\cdot)-\psi(f^*)|$
(encaje). $\psi\circ R$ es una submersión, así que en coordenadas analíticas
locales $(x,y)\in\mathbb R^{d_F}\times\mathbb R^{d-d_F}$ es $(x,y)\mapsto x$. Luego
$K$ es comparable a $|x|^2$, y por el Lema 1.2(b),(c) $(\lambda,m)=(d_F/2,1)$.
Lo global sale de C22. ∎

No afirmo que la Proposición 1.5 sea nueva: es el caso que Watanabe llama, si
recuerdo bien, «mínimamente singular»; no localicé el enunciado en las fuentes
leídas, y queda como pendiente de cotejo con [watanabe2009algebraic].

*Corolario 1.6 (el ancho no cuesta).* Para $f(x)=\langle a,b\rangle x+N(0,1)$,
$x\sim N(0,1)$, verdad $c\neq0$: el conjunto $\{\langle a,b\rangle=c\}$ es liso y
$R$ es una submersión sobre la recta de pendientes ($d_F=1$), luego
$\lambda=\tfrac12$ y $m=1$ para todo ancho $h$, y por C08 el error de
generalización bayesiano esperado es $1/(2n)+o(1/n)$, igual para $h=1$ que para
$h=1000$, frente a $h/n$ de un modelo regular con $2h$ parámetros. Con verdad
$c=0$, $\lambda=\tfrac12$ sigue sin depender de $h$ y lo único que cambia es la
multiplicidad, que pasa de $2$ ($h=1$) a $1$ ($h\ge2$) y sólo afecta el término
$\log\log n$ de la energía libre [ARGUMENTO-PARCIAL · L4-C26]. Falta verificar
las condiciones fundamentales de Watanabe para este modelo (con prior de soporte
compacto, el conjunto $\{\langle a,b\rangle=c\}$ corta el borde del soporte, donde
los RLCT locales son $\ge\tfrac12$ y no cambian el mínimo).

**10. Dificultades.** (i) Calcular $\lambda$ para redes no lineales exige
resolver singularidades, y los casos conocidos son pocos. (ii) Toda la teoría es
asintótica en $n\to\infty$ con el modelo fijo, mientras que el régimen
interesante tiene $d\gg n$ [INTUICIÓN · L4-C28]: el Corolario 1.6 es un
resultado de $n$ grande y no dice nada del régimen de interpolación. (iii) La
teoría es bayesiana; el puente con SGD es la Conjetura 1.B.

**11. Estrategias.** Para la Pregunta 1.A: poliedros de Newton (en el caso no
degenerado $\lambda$ se lee de la distancia de Newton; pendiente de cita), y
explosiones sucesivas a lo largo de los conjuntos donde neuronas se anulan o se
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

**17. Madurez.** M3 para Lemas 1.1–1.2, Teorema 1.3 y Proposiciones 1.4–1.5;
M2 para el Corolario 1.6; M1 para la Pregunta 1.A y la Conjetura 1.B.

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

**5. Hipótesis.** Suavidad; para el sesgo implícito, convergencia del flujo a un
interpolador interior.

**6. Preguntas y conjeturas.**

- *Conjetura 2.A (desviación cuantitativa).* En el caso cuadrado y para
  regresión lineal subdeterminada, si $\|T\|\le\varepsilon$ en un entorno
  convexo de la trayectoria, el límite del flujo está a distancia
  $O(\varepsilon\,\ell)$ del minimizador de la divergencia de Bregman de un
  potencial $\tilde\psi$ con $\nabla^2\tilde\psi$ cercano a $g$, donde $\ell$ es
  la longitud de la trayectoria [CONJETURA · L4-C35]. El tensor $T$ sería así una
  medida de cuánto se aparta el sesgo implícito de ser «un regularizador».
- *Pregunta 2.B.* Qué elementos de arquitectura producen parametrizaciones
  conmutantes. En grado 2 homogéneo la respuesta es la Proposición 2.4: sólo las
  redes diagonales, salvo rotación. ¿Vale lo mismo en grado $\ge3$ con $d\ge2$
  salidas, es decir, toda parametrización polinomial homogénea conmutante es,
  salvo un cambio lineal de coordenadas, una red diagonal?

**7. Resultados existentes.** Si $G$ es conmutante y regular, el flujo empujado es
un flujo espejo con un potencial de Legendre que depende sólo de $G$ y de la
inicialización, no de la pérdida [ESTABLECIDO · L4-C29] [li2022implicit]; si el
conjunto alcanzable tiene dimensión $d$, ser flujo espejo para toda pérdida
obliga a ser conmutante; y $U\mapsto UU^\top$ no es flujo espejo
[ESTABLECIDO · L4-C30] [li2022implicit]. Para un flujo espejo que converge a un
interpolador $Zw_\infty=Y$, $w_\infty$ minimiza $D_\psi(w,w_0)$ sobre $\{Zw=Y\}$
[ESTABLECIDO · L4-C31] [li2022implicit] [gunasekar2018characterizing]. La
condición suficiente $\nabla^2F(w)^{-1}=J_qJ_q^\top$ de Amid–Warmuth
reparametriza el descenso espejo como descenso por gradiente; su ejemplo
$q(u)=\tfrac14u^2$ es el EG no normalizado [ESTABLECIDO · L4-C32]
[amid2020reparameterizing]. Las redes lineales diagonales de profundidad $\ge3$
tienen sesgo implícito explícito [woodworth2020kernel] (Teorema 3).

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
divergencia de Kullback–Leibler generalizada; si el flujo converge a un
interpolador interior, ese interpolador minimiza esta divergencia (C31).
(b) $G(u)=(u_1,u_1u_2)$, $u_1\neq0$: $g_{11}=1+w_2^2/w_1^4$,
$g_{12}=-w_2/w_1^3$, $g_{22}=1/w_1^2$, y $\partial_2g_{12}=-1/w_1^3\neq-2/w_1^3=\partial_1g_{22}$.
Ningún abierto con $w_1\neq0$ admite potencial: el sesgo implícito de esta
parametrización, en la que una coordenada multiplica a la otra, no es el de
ningún regularizador fijo. Coincide con que
$[\nabla G_1,\nabla G_2]=\partial_{u_1}(u_2,u_1)=(0,1)\neq0$
[DEMOSTRADO-AQUÍ · L4-C34].
(c) Red diagonal profunda con inicialización equilibrada: $w=u_1\odot\cdots\odot u_p$
(profundidad $p$) con $u_1(0)=\dots=u_p(0)=v_0>0$. El flujo conserva $u_k=v$ (las diferencias
$u_k^2-u_l^2$ se conservan coordenada a coordenada [du2018algorithmic], y con
igual inicialización son nulas), y $w'=-p\,w^{2-2/p}\odot\nabla L(w)$, que por el
Corolario 2.2 es un flujo espejo con
$\psi_p(w)=-\frac{p}{2(p-2)}\sum_iw_i^{2/p}$ para $p\ge3$ (se integra dos veces
$g_{ii}=p^{-1}w_i^{2/p-2}$). Como
$\psi_p'(w_0)=w_0^{2/p-1}/(2-p)\to-\infty$ cuando $w_0\to0$ (y lo mismo para
$p=2$, con $\psi_2'=\tfrac12\log w$), la divergencia
$D_{\psi_p}(w,w_0)=\psi_p(w)-\psi_p(w_0)-\psi_p'(w_0)(w-w_0)$ está dominada por
$|\psi_p'(w_0)|\sum_iw_i$: sesgo hacia $\ell_1$ en el ortante positivo cuando la
inicialización tiende a cero, para toda profundidad $p\ge2$.
Es un caso particular del Teorema 3 de [woodworth2020kernel] y sirve como
control de la Proposición 2.1 [DEMOSTRADO-AQUÍ · L4-C36].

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
grado 3 el corchete de $\nabla G_i$ y $\nabla G_j$ es cuadrático en $x$, y la
condición es un sistema de identidades entre tensores simétricos de orden 3;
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
Ejemplo 2.3; M1 para la Conjetura 2.A y la Pregunta 2.B.

### P3. Estabilidad dinámica del descenso discreto, leída en el espacio de funciones

**1. Título.** Agudeza mínima de la fibra: qué selecciona el paso de aprendizaje
y qué no.

**2. Fenómeno de origen.** F5 y el argumento, muy difundido, de que «el
descenso con paso grande prefiere mínimos planos, y los mínimos planos
generalizan». El argumento choca con C02: la planitud de un mínimo no es
invariante.

**3. Motivación matemática.** Un mínimo $\theta^*$ de $L$ es punto fijo de
$\Phi_\eta(\theta)=\theta-\eta\nabla L(\theta)$, y su linealización
$I-\eta\nabla^2L(\theta^*)$ tiene radio espectral $\le1$ sólo si
$\lambda_{\max}(\nabla^2L(\theta^*))\le2/\eta$; para SGD con lotes uniformes vale
la misma condición necesaria [ESTABLECIDO · L4-C37] [nacson2023implicit]. La
estabilidad es una propiedad de puntos de $\Theta$; lo que interesa es qué
restricción impone sobre las funciones.

**4. Definiciones.** Con $R:\Theta\to\mathcal F$ y $\Theta^*=\operatorname{argmin}L$,
la *agudeza de fibra* de una función $f$ realizable como mínimo es
$$s(f)=\inf\{\lambda_{\max}(\nabla^2L(\theta)):\ \theta\in\Theta^*,\ R(\theta)=f\}.$$
Llamo *linealmente estable* a un mínimo con $\lambda_{\max}(\nabla^2L)\le2/\eta$
(la condición de C37). $s(f)$ es el ínfimo implícito en la noción de «solución
estable» de Nacson et al.:
$f$ es estable para el paso $\eta$ si algún mínimo que la realiza es linealmente
estable [nacson2023implicit] (Definición 3).

**5. Hipótesis.** $L$ de clase $C^2$; dinámica determinista salvo que se diga.

**6. Preguntas y conjeturas.**

- *Pregunta 3.A.* La Proposición 3.4 muestra que el límite del descenso no es el
  minimizador de $L$ sobre la región estable $\mathcal S_\eta$. ¿Qué objeto en el espacio de
  funciones describe entonces el régimen de borde de estabilidad (C06): un
  promedio temporal, una medida invariante de $\Phi_\eta$ empujada por $R$, o el
  flujo proyectado de [damian2022selfstabilization]?
- *Conjetura 3.B.* Para redes ReLU de dos capas e interpoladores de $n$ puntos,
  la condición necesaria de Nacson et al. ($\|f\|_{\mathcal R,g}\le\frac1\eta-\frac12$)
  es también suficiente salvo constantes que no dependen de $n$: todo
  interpolador con $\|f\|_{\mathcal R,g}\le c/\eta$ es una solución estable
  [CONJETURA · L4-C43]. Su Teorema 3 da una condición suficiente parcial
  [nacson2023implicit].

**7. Resultados existentes.** C37; la caracterización de soluciones estables de
redes ReLU de una capa oculta por una norma ponderada de $\Delta f$ en el dominio
de Radon, que decrece con $\eta$ [ESTABLECIDO · L4-C38] [nacson2023implicit]; la
agudeza de los mínimos más planos de redes lineales profundas,
$\lambda_{\max}=2m\,\sigma_{\max}(T)^{2(1-1/m)}$ con su normalización de la
pérdida, que crece con la profundidad [ESTABLECIDO · L4-C39] [mulayoff2020unique];
el equilibrio por paso grande (C14); la conservación del desequilibrio en el
flujo continuo [du2018algorithmic].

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
$\mathbb E x^2=1$ y pérdida poblacional $L=\tfrac12(\text{pendiente}-c)^2$:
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
sii $\|a\|=\|b\|$ y $a,b$ paralelos con el signo de $c$. (b) $\nabla_iL=e\prod_{j\ne i}a_j$,
así que en un mínimo $\nabla^2L=vv^\top$ con $v_i=c/a_i$ y
$\lambda_{\max}=c^2\sum_i a_i^{-2}$; con $\prod_i|a_i|=|c|$, AM-GM da
$\sum_ia_i^{-2}\ge p|c|^{-2/p}$, con igualdad en $|a_i|=|c|^{1/p}$. (c)
$a'=a-\eta e\,b$, $b'=b-\eta e\,a$, y
$\|a'\|^2-\|b'\|^2=(\|a\|^2-\|b\|^2)(1-\eta^2e^2)$ porque los términos cruzados
$-2\eta e\langle a,b\rangle$ se cancelan. ∎

(b) es el caso escalar del Teorema 1 de [mulayoff2020unique] (C39), y (a) es
coherente con la cota $\|x\|^2+\|y\|^2\le2/h$ de [wang2021large] (C14). (c) da
el mecanismo exacto del equilibrio por paso grande en este modelo: cada paso
multiplica el desequilibrio por $1-\eta^2e_t^2$, que contrae si
$0<\eta|e_t|<\sqrt2$; en el flujo continuo ($\eta\to0$ con tiempo $t\eta$) el
factor es $1-O(\eta^2)$ por paso y el desequilibrio se conserva, como en
[du2018algorithmic].

*Proposición 3.3 (inercia funcional).* En el modelo (a) todos los mínimos
realizan la misma función $cx$. El paso $\eta$ cambia en qué mínimo se puede
terminar ($\|a\|^2+\|b\|^2\le2/\eta$), pero no la función aprendida: sólo decide
si hay convergencia a un mínimo estable ($\eta\le1/|c|$) [DEMOSTRADO-AQUÍ · L4-C42].

*Demostración.* Inmediata de 3.2(a). ∎

La moraleja es que la selección por estabilidad tiene contenido explicativo
sólo donde la fibra de la pérdida contiene funciones distintas, es decir, cuando
hay muchos interpoladores, y que ese contenido está en $s(f)$ y no en la
agudeza del punto. Con $n$ datos y ReLU, $s$ varía entre interpoladores y C38 lo
calcula.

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
$\Phi_\eta$ en el modelo escalar con $\eta c>1$ (una aplicación unimodal del
intervalo, en la variable $s$) y empujarla por $R$; es un sistema dinámico
unidimensional con teoría completa. Para la Conjetura 3.B: construir, para un
interpolador dado, una parametrización explícita que minimice $\lambda_{\max}$
sobre la fibra, partiendo nudos y equilibrando pesos de entrada y salida.

**12. Si la respuesta es positiva.** $s(f)$ sería un invariante con un teorema
(C40) y una predicción falsable (E3): al subir $\eta$, la norma de estabilidad
del predictor aprendido baja como $1/\eta$.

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

**17. Madurez.** M3 para las Proposiciones 3.1–3.4; M1 para la Pregunta 3.A y
la Conjetura 3.B.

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
[ESTABLECIDO · L4-C45] [venturi2018spurious]; con activación estrictamente
monótona y sobreyectiva (p. ej. Leaky-ReLU), datos con $\operatorname{rango}(X)=N$
y anchos $n_1>\dots>n_L$, todo subnivel es conexo, y con una capa de ancho
$\ge N$ seguida de capas de anchos decrecientes no hay valles locales malos
[ESTABLECIDO · L4-C46] [nguyen2019connected]; en una red de anchos mínimos $r_k^*$ que alcanza pérdida
cero, los $\prod_kr_k^*!$ mínimos aislados que difieren por permutaciones quedan
conectados en una sola variedad al agregar una neurona por capa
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
si $\Gamma$ actúa transitivamente sobre $\pi_0(S_t)$. Para $f=\langle a,b\rangle x$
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
(b) Sean dos inicializaciones independientes con coordenadas i.i.d. $N(0,\sigma^2)$,
en el límite $\sigma\to0$ de (a). Cuando $h\to\infty$: sin simetrías,
$B\to c^2/4$ casi seguramente (un cuarto de la pérdida en el origen); módulo
$\Gamma_d$, $\min_{\gamma\in\Gamma_d}B(\theta,\gamma\theta')\to0$ casi
seguramente. Para todo $h\ge2$ la fibra es conexa (4.1) y, módulo el grupo
continuo $O(h)$, la barrera es $0$ [DEMOSTRADO-AQUÍ · L4-C54].

*Demostración.* (a) $a'=-e\,b$, $b'=-e\,a$ dan $u'=-e\,u$ y $v'=e\,v$, luego
$u=e^{\phi}u_0$, $v=e^{-\phi}v_0$ con $\phi'=-e=c-\tfrac14(|u_0|^2e^{2\phi}-|v_0|^2e^{-2\phi})$,
una EDO autónoma escalar con lado derecho estrictamente decreciente en $\phi$;
$\phi$ converge monótonamente a su única raíz $\phi^*$. Al achicar $\sigma$,
$e^{\phi^*}\approx2\sqrt c/|u_0|\to\infty$ y $|v_\infty|=|v_0|e^{-\phi^*}=O(\sigma^2)\to0$,
así que $a_\infty,b_\infty\to u_\infty/2\to\sqrt c\,\hat u_0$.
(b) Por 4.4, con soluciones equilibradas de norma $\sqrt c$ y direcciones
$\hat u,\hat u'$, $B=\tfrac{c^2}4(1-\langle\hat u,\hat u'\rangle)^2$. Sin simetrías,
las direcciones $\hat u,\hat u'$ son $\xi/|\xi|,\xi'/|\xi'|$ con $\xi,\xi'$
independientes de coordenadas i.i.d. $N(0,1)$ (porque $u_0/\sigma$ las tiene
i.i.d. $N(0,2)$), y $\langle\hat u,\hat u'\rangle\to0$ casi seguramente (ley de los
grandes números para $\langle\xi,\xi'\rangle/h$ y $|\xi|^2/h$), así que $B\to c^2/4$. Módulo $\Gamma_d$, por la
desigualdad de reordenamiento,
$\max_{\gamma}\langle\hat u,\gamma\hat u'\rangle=\sum_i|\hat u|_{(i)}|\hat u'|_{(i)}$
(coordenadas en valor absoluto ordenadas). Como
$$\sum_i|\xi|_{(i)}|\xi'|_{(i)}=\tfrac12\Big(|\xi|^2+|\xi'|^2-\sum_i(|\xi|_{(i)}-|\xi'|_{(i)})^2\Big),$$
$|\xi|^2/h,|\xi'|^2/h\to1$ y $\tfrac1h\sum_i(|\xi|_{(i)}-|\xi'|_{(i)})^2\to0$ casi
seguramente (C55), el cociente por $|\xi||\xi'|$ tiende a $1$ y $B\to0$. Lo de
$O(h)$: $Q\hat u'=\hat u$ para algún $Q$ ortogonal, y $(Qa',Qb')$ sigue en la
fibra y equilibrada. ∎

*Lema 4.6.* Si $\xi,\xi'\in\mathbb R^h$ tienen coordenadas i.i.d. $N(0,1)$,
independientes entre sí, entonces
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

**11. Estrategias.** Para 4.A: en el régimen de inicialización chica, la
dinámica temprana de redes de dos capas alinea neuronas con un número finito de
direcciones; si los límites se describen por una medida empírica de neuronas,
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
medida $\mu$ de neuronas, y el riesgo es convexo en $\mu$; el flujo de gradiente
con muchas neuronas aproxima un flujo de Wasserstein [ESTABLECIDO · L4-C56]
[mei2018mean]. La pregunta es qué parte de esta estructura es la que explica la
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

**7. Resultados existentes.** C05 (Chizat–Bach); C56; resultados de
convergencia global en dos capas con soporte completo [nguyen2020rigorous]; y,
por otra vía, el problema de dos capas ReLU con decaimiento de pesos tiene el
mismo valor óptimo que un programa cónico convexo de dimensión finita
[ESTABLECIDO · L4-C57] [pilanci2020neural].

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

**10. Dificultades.** La Pregunta 5.A puede no tener respuesta positiva: el
límite de campo medio de redes profundas es genuinamente no lineal
[nguyen2020rigorous]. La dualidad convexa finita (C57) es exacta pero es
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
  posición de la verdad respecto de las singularidades (C19, C21) y por la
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
| P1. Geometría singular (RLCT) | media: la teoría es de Watanabe; la cota por el rango del hessiano (C20) y el corolario del ancho (C26) no los encontré en lo leído | alta: geometría analítica real, resolución de singularidades | alta: lemas y proposiciones demostrados; C26 depende de condiciones no revisadas | media: cálculos sólo para redes lineales; la teoría es general | alta: Pregunta 1.A y Conjetura 1.B son problemas abiertos con estrategia | alta para aprendices bayesianos (E1–E4); baja para SGD hasta resolver 1.B | media: predice $\lambda/n$, pero sólo asintóticamente en $n$ | alta: no usa estructura categórica | media: el RLCT de redes no lineales es difícil |
| P2. Geometría de la parametrización | baja: el núcleo es de Li et al. y Amid–Warmuth; el criterio de Codazzi y el corolario de precondicionadores son pequeños | media | alta: todo demostrado | baja: caso cuadrado | media: Conjetura 2.A, Pregunta 2.B | media: explica el sesgo implícito de la clase conmutante | alta en esa clase: predice el interpolador elegido | alta | alta para 2.B; media para 2.A |
| P3. Estabilidad en el espacio de funciones | media: la noción de solución estable es de Nacson et al.; la invariancia (C40), la inercia funcional (C42) y la refutación (C44) son observaciones propias | media | alta en los modelos tratados | media: los modelos explícitos son lineales; C38 cubre ReLU de una capa | alta: la Pregunta 3.A abre un problema dinámico concreto | media: responde a la objeción de Dinh et al., pero no cubre el borde de estabilidad | media: escala $1/\eta$ de la norma de estabilidad | alta | alta para 3.A en el modelo escalar; media para 3.B |
| P4. Topología módulo simetrías | media: el mecanismo estadístico de C54 en un modelo resoluble no lo encontré en lo leído | media | alta: todo demostrado en el modelo lineal, incluido el lema de concentración (C55) | baja: modelo lineal con un grupo continuo grande | alta: Conjetura 4.A es contrastable | media: separa tres fenómenos y explica uno | media: predice la dependencia de la barrera con el ancho | alta | media |
| P5. Campo medio | baja: reorganiza resultados conocidos | media | alta para C58–C60; parcial en C61 | baja para redes profundas | media: Pregunta 5.A | alta para dos capas; baja para profundas | baja | alta | baja para 5.A |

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

- **El RLCT no es aditivo bajo composición en serie.** El modelo
  $y=a\,x$ es regular con $\lambda=\tfrac12$; la composición en serie de dos de
  ellos, $y=b(ax)$, tiene $\lambda=\tfrac12$ en toda verdad (Proposición 1.4(a)
  con $k=2$ y Corolario 1.6 con $h=1$), no $\tfrac12+\tfrac12$
  [DEMOSTRADO-AQUÍ · L4-C64]. El defecto, $\tfrac12$, es la mitad de la
  dimensión de la fibra, que aquí es la órbita de la simetría de interfaz
  $(a,b)\mapsto(ta,b/t)$; en general, en puntos donde vale la Proposición 1.5,
  el defecto respecto de la suma de las partes es la mitad de la dimensión de
  la fibra [INTUICIÓN · L4-C65].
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
