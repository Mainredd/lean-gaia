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

<!-- Se completa en B5. -->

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
  [ESTABLECIDO · L4-C03] [hastie2019surprises]. El pico es aquí una
  consecuencia de la ley de Marchenko–Pastur cerca de su borde duro: es una
  explicación completa en el sentido de M0, pero sólo para modelos lineales en
  los parámetros.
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
con $k_j>0$; luego $\int K^{-s}\varphi<\infty$ para $s<\lambda$. En una carta que
realiza el mínimo, $b\chi\ge c>0$ en un cubo chico alrededor del origen de la
carta, y ahí la integral diverge para $s\ge\lambda$. ∎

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
$m(w^*)=1$. Si eso vale en todo punto de $W_0\cap\operatorname{sop}\varphi$ en
el que el prior es positivo, el RLCT global es $d_F/2$ con multiplicidad $1$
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
  conmutantes: se sabe para redes lineales diagonales y para la parametrización
  cuadrática conmutante; no para matrices generales (C30). ¿Hay una
  clasificación de las parametrizaciones polinomiales conmutantes de grado 2?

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
[amid2020reparameterizing]. Las redes lineales diagonales de profundidad $D\ge3$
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
corchetes, así que (i) equivale a $[X_i,X_j]=0$. La cofrontera dual de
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
(c) Red diagonal profunda con inicialización equilibrada: $w=u_1\odot\cdots\odot u_L$
con $u_1(0)=\dots=u_L(0)=v_0>0$. El flujo conserva $u_k=v$ (las diferencias
$u_k^2-u_l^2$ se conservan coordenada a coordenada [du2018algorithmic], y con
igual inicialización son nulas), y $w'=-L\,w^{2-2/L}\odot\nabla L(w)$, que por el
Corolario 2.2 es un flujo espejo con
$\psi_L(w)=-\frac{L}{2(L-2)}\sum_iw_i^{2/L}$ para $L\ge3$ (se integra dos veces
$g_{ii}=L^{-1}w_i^{2/L-2}$). Como
$\psi_L'(w_0)=w_0^{2/L-1}/(2-L)\to-\infty$ cuando $w_0\to0$, la divergencia $D_{\psi_L}(w,w_0)$ es,
a primer orden, proporcional a $\sum_iw_i$: sesgo hacia $\ell_1$ en el ortante
positivo cuando la inicialización tiende a cero, para toda profundidad $L\ge2$.
Es un caso particular del Teorema 3 de [woodworth2020kernel] y sirve como
control de la Proposición 2.1 [DEMOSTRADO-AQUÍ · L4-C36].

**10. Dificultades.** El caso cuadrado es restrictivo: las redes reales son
sobreparametrizadas ($D\gg d$), y entonces el potencial depende de la
inicialización completa (C29), no sólo de $w_0$. Para parametrizaciones no
conmutantes (matrices, C30) no hay potencial, y no hay todavía un objeto que lo
reemplace.

**11. Estrategias.** Para la Conjetura 2.A: escribir el flujo como flujo espejo
de $\tilde\psi$ más un término de corrección proporcional a $T$ y acotar su
integral a lo largo de la trayectoria (Grönwall). Para la Pregunta 2.B:
$[\nabla G_i,\nabla G_j](x)=(A_jA_i-A_iA_j)x$ para $G_i(x)=\tfrac12x^\top A_ix$
[li2022implicit], así que la clasificación de grado 2 es la de familias de
matrices simétricas que conmutan, que se diagonalizan simultáneamente.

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

**17. Madurez.** M3 para la Proposición 2.1, el Corolario 2.2 y el Ejemplo 2.3;
M1 para la Conjetura 2.A y la Pregunta 2.B.

<!-- B3: P3, P4, P5. -->

## Evaluación de las propuestas

<!-- B4. -->

## Abandonado y negativo

<!-- B4. -->
