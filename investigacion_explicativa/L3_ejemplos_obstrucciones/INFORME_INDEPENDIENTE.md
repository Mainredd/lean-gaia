# L3 — Qué se puede predecir a partir de un ajuste lineal

Fase II · Ejemplos, contraejemplos y obstrucciones · Codex (GPT-6)
Base del clon `43d89e211bf16d66c8bcf62c95a628a05dbea226`. El registro de afirmaciones está en `CLAIMS.toml` y el de lecturas en `FUENTES.md` y `REFERENCIAS.toml`.

## Resumen

[DEMOSTRADO-AQUÍ · L3-C06] Para regresores lineales con el mismo comportamiento en entrenamiento, se calcula el intervalo completo de predicciones en una entrada ortogonal al variar la parametrización dentro de cotas espectrales. [DEMOSTRADO-AQUÍ · L3-C17] Cuando puede cambiar el optimizador durante el flujo, se identifica la velocidad mínima para alcanzar el extremo puntual integrado. [CONJETURA · L3-C19] Queda por calcular el óptimo a velocidades intermedias.

[DEMOSTRADO-AQUÍ · L3-C10] Para una verdad lineal de norma acotada, el riesgo de peor caso tras nuevas consultas se determina por las direcciones que aún quedan sin medir. [REFUTADO · L3-C11] En un diccionario de tres direcciones, la mejor primera consulta impide alcanzar riesgo cero con la segunda. [CONJETURA · L3-C12] Se propone cuantificar el exceso de esa regla en función del presupuesto y la coherencia del diccionario.

## Mapa del terreno

¿Qué conoce una persona que observa toda la trayectoria de entrenamiento? ¿Qué podría averiguar otra que además puede pedir nuevas etiquetas? En la primera pregunta se quiere predecir la **salida del algoritmo** en una entrada sin observar. En la segunda se quiere predecir la **etiqueta verdadera** en esa entrada. En cada experimento especifico qué se mantiene fijo, qué se puede variar y cómo se mide el desacuerdo.

[ESTABLECIDO · L3-C01] En regresión lineal realizable, para las pérdidas y potenciales del teorema 1 de Gunasekar et al., si las iteraciones del descenso espejo discreto convergen a un interpolante, el límite minimiza la divergencia de Bregman a la inicialización entre los interpolantes. Con potencial cuadrático e inicialización cero, esto selecciona el interpolante de mínima norma en la métrica del potencial. La hipótesis de convergencia forma parte del resultado. [Gunasekar et al., §2, teorema 1 y ec. (6)](https://proceedings.mlr.press/v80/gunasekar18a/gunasekar18a.pdf)

[ESTABLECIDO · L3-C02] En el modelo hilbertiano de Foucart y Liao, con conjunto admisible dado por dos hiperelipsoides centrados, cualquier estimador de una cantidad lineal tiene error cuadrático de peor caso al menos igual al supremo de la norma al cuadrado de esa cantidad en la sección del conjunto por el núcleo de las medidas. En dicho núcleo, dos objetos opuestos producen los mismos datos. Retomo ese argumento al condicionar sobre etiquetas concretas en una bola euclídea. [Foucart y Liao, lema 2, ec. (12)](https://arxiv.org/html/2401.11112v1)

[HIPÓTESIS-DE-TRABAJO · L3-C03] Criterio operativo para estos experimentos. Fijados un observable, una intervención y una cantidad de interés, pediré una caracterización de sus valores compatibles o una cota alcanzable de su error. Un cambio en la cantidad bajo idéntico observable permite descartar la suficiencia de ese observable. El criterio deja abierta la elección de variables en otros modelos.

## Propuestas

### P1. ¿Qué puede valer la predicción si se conoce toda la dinámica de entrenamiento?

**Fenómeno (2).** Se entrenan dos regresores con las mismas entradas y etiquetas. Se conocen incluso sus predicciones de entrenamiento en cada instante y para todas las posibles etiquetas.

**Motivación matemática (3).** ¿Cuánto puede separarlos una prueba sobre una entrada perpendicular a las de entrenamiento? La construcción permite intervenir sólo sobre la parametrización.

**Definiciones (4).** Tomo $n\ge1$, $w=(u,v)\in\mathbb R^n\times\mathbb R$, predictor $x\mapsto x^\top w$, entradas de entrenamiento $e_1,\ldots,e_n$, etiquetas $y\in\mathbb R^n$ y entrada de prueba $e_{n+1}$. La pérdida es $\|u-y\|^2/2$. La parametrización es $w=A\theta$, con $A$ invertible. Se usa flujo de gradiente euclídeo en $\theta$ desde cero. Escribo $G=AA^\top$ y lo divido en bloques $K,z,z^\top,c$, con $z$ columna.

**Hipótesis (5).** La clase de intervenciones admite todas las $G$ con el mismo $K$ y con $aI\preceq G\preceq bI$, para dos constantes conocidas $0<a<b$. Supongo $aI\preceq K\preceq bI$.

**Pregunta (6).** Fijados $K,y,t$, ¿cuál es el conjunto exacto de valores de $v(t)$? ¿Cómo cambia si la geometría puede variar durante el entrenamiento con velocidad acotada?

**Antecedente (7).** [ESTABLECIDO · L3-C01] El teorema 1 de Gunasekar et al. caracteriza el límite de iteraciones discretas para una sucesión de pasos que conduce a un interpolante. [Gunasekar et al., §2, teorema 1](https://proceedings.mlr.press/v80/gunasekar18a/gunasekar18a.pdf)

[DEMOSTRADO-AQUÍ · L3-C04] En P1 la equivalencia en tiempo continuo se obtiene de la regla de la cadena. Para $G$ constante y $\ell(w)=\|u-y\|^2/2$, el flujo en $\theta$ induce $\dot w=-G\nabla\ell(w)$, como se calcula en (9a). Con $\psi(w)=w^\top G^{-1}w/2$ se tiene $\frac{d}{dt}\nabla\psi(w)=G^{-1}\dot w=-\nabla\ell(w)$, la ecuación del flujo espejo. La ecuación (10) del mismo artículo da la forma general de este flujo. [Gunasekar et al., ec. (10)](https://proceedings.mlr.press/v80/gunasekar18a/gunasekar18a.pdf)

**Ejemplo y refutación (8).** [REFUTADO · L3-C05] «La clase de predictores y todas las trayectorias de entrenamiento determinan la predicción de prueba». En dimensión dos, tómese $K=c=1$, $z=\pm1/2$, $y=1$. Las dos matrices tienen autovalores $1/2,3/2$ y raíces cuadradas invertibles, por lo que ambas parametrizaciones representan todos los predictores lineales. La ecuación del flujo da $u(t)=1-e^{-t}$ en ambas y $v(t)=\pm(1-e^{-t})/2$. Para cualquier otra etiqueta, las salidas se multiplican por esa etiqueta. Si la verdad en prueba vale $1/2$, los errores cuadrados límite son $0$ y $1$. El test aquí es una masa puntual especificada por el experimento. El ejemplo deja abierta la comparación promedio bajo un muestreo i.i.d. y la comparación de arquitecturas profundas.

**Resultado de trayectoria (9a).** [DEMOSTRADO-AQUÍ · L3-C04] Se tiene $u(t)=(I-e^{-Kt})y$ y $v(t)=z^\top h_t$, con $h_t=K^{-1}(I-e^{-Kt})y$. En efecto, la regla de la cadena da $\dot w=G(y-u,0)$, de modo que $y-u=e^{-Kt}y$ por la ecuación lineal con dato inicial $y$. Integrar $\dot v=z^\top e^{-Kt}y$ da la fórmula. A la inversa, observar $\dot u(0)=Ky$ para cada $y$ recupera $K$. A tiempo infinito se sustituye $h_t$ por $K^{-1}y$ porque todos los autovalores son positivos.

**Intervalo exacto (9b).** [DEMOSTRADO-AQUÍ · L3-C06] Defínase $D=[(K-aI)(bI-K)]^{1/2}$ por diagonalización ortogonal. Las salidas de prueba compatibles forman el intervalo cerrado
$$[-\|Dh_t\|,\ \|Dh_t\|].$$
En particular la predicción está identificada exactamente cuando $Dh_t=0$. La fórmula vale también para el límite del flujo constante.

*Prueba.* En una base propia de $K$ pongamos $K_{ii}=\lambda_i$. Si $\lambda_i=a$ o $b$, la no negatividad de los menores principales de orden dos de $G-aI$ o $bI-G$ fuerza $z_i=0$. Sean $J$ los índices interiores. Completando cuadrados en las dos formas cuadráticas, las condiciones restantes sobre el escalar libre $c$ son
$$a+\sum_{i\in J}\frac{z_i^2}{\lambda_i-a}\ \le c\le
b-\sum_{i\in J}\frac{z_i^2}{b-\lambda_i}.$$
El intervalo para $c$ existe exactamente cuando $\sum_{i\in J} z_i^2/[(\lambda_i-a)(b-\lambda_i)]\le1$. Equivale a $z=Ds$ con $\|s\|\le1$, también si $J$ es vacío. Cada elección se realiza con $A=G^{1/2}$. Al proyectar sobre $h_t$ se obtiene el intervalo anunciado por Cauchy–Schwarz, y si $Dh_t\ne0$ se alcanzan los extremos con $s=\pm Dh_t/\|Dh_t\|$. Escalar $s$ da todos los valores intermedios. Para $t>0$ el factor $(1-e^{-\lambda_i t})/\lambda_i$ es positivo, de modo que la identificación exige que $y$ carezca de componente en los autoespacios interiores. Para $t=0$ toda salida es cero.

**Dificultad (10).** [DEMOSTRADO-AQUÍ · L3-C07] Considérese ahora el flujo precondicionado $\dot w=G(t)(y-u,0)$ con el mismo bloque $K$, las mismas cotas espectrales, $G$ absolutamente continua y $\|\dot G\|_{\rm op}\le L$ casi en todo punto de $[0,T]$. Por integración y por la sección elipsoidal anterior, el supremo queda entre
$$\|Dh_T\|\qquad\text{y}\qquad \int_0^T\|D e^{-Kt}y\|\,dt.$$
La primera cota se realiza con una métrica constante. La segunda proviene de aplicar Cauchy–Schwarz en cada instante. Si $y$ está en un solo autoespacio, ambas coinciden porque el integrando vectorial conserva dirección. La dificultad es que la cota de velocidad se impone a la matriz completa y acopla el giro de $z(t)$ con la elección de $c(t)$.

**Estrategia (11).** Estudiar primero cuándo el maximizador puntual respeta la cota de velocidad.

[DEMOSTRADO-AQUÍ · L3-C17] Se puede decidir cuándo se alcanza la cota integral anterior. Supónganse $T>0$ y $Dy\ne0$. Defínanse $g(t)=De^{-Kt}y$, $z_*(t)=Dg(t)/\|g(t)\|$ y, en la base propia usada en la prueba, $c_*(t)=a+\sum_{i\in J}z_{*,i}(t)^2/(\lambda_i-a)$. Sea $G_*(t)$ la completación con estos bloques y $L_*=\max_{[0,T]}\|\dot G_*(t)\|_{\rm op}$. La cota integral es el máximo exactamente para $L\ge L_*$. Si $y$ tiene componentes en dos autoespacios interiores de autovalores distintos y $0<L<L_*$, el óptimo cae estrictamente entre las dos cotas.

*Prueba.* El vector $g(t)$ nunca se anula, pues la exponencial es invertible y conmuta con $D$. Maximizar el producto con $g(t)$ sobre la bola unitaria tiene el único maximizador $g(t)/\|g(t)\|$. Este vector se apoya en $J$, por lo cual $z_*$ satura la desigualdad elipsoidal y los dos extremos del intervalo para $c$ coinciden. Por tanto $G_*$ es el único maximizador puntual y es suave. La familia admisible de curvas matriciales es uniformemente acotada y $L$-Lipschitz. En una sucesión de curvas, se puede extraer por diagonalización una subsucesión convergente en un conjunto denso numerable de tiempos, por compacidad de los bloques admisibles. Dada una malla finita tomada de ese conjunto, la cota común de velocidad controla la diferencia entre cada valor y el del punto de malla más cercano. Refinar la malla muestra que la subsucesión es uniformemente de Cauchy. Su límite uniforme conserva las restricciones, incluida la constante de Lipschitz. La integral de salida es continua en esa topología, luego existe un óptimo. Alcanzar la cota integral exige anular en todo instante el déficit puntual continuo y no negativo. Esto fuerza $G=G_*$ y prueba el umbral. En el caso de dos tasas distintas, la razón de las dos componentes de $g(t)$ en direcciones propias activas varía exponencialmente. Ninguna dirección fija maximiza en todo el intervalo, así que la mejor constante da una integral estrictamente menor. Combínese esa constante con $G_*$ con pesos $1-L/L_*$ y $L/L_*$. La curva resultante respeta las cotas matriciales por convexidad y tiene velocidad a lo sumo $L$. Su salida es la misma combinación de las dos salidas, por linealidad con $K$ fijo. Esto prueba la desigualdad estricta inferior. Si $Dy=0$, el integrando se anula y el óptimo es cero para todo $L$.

[CONJETURA · L3-C19] ¿Cuál es el valor exacto de la máxima salida a tiempo $T$ cuando $0<L<L_*$ y hay dos o más tasas interiores activas? El primer caso a resolver es el de dos autovalores interiores distintos.

**Consecuencia positiva (12).** [DEMOSTRADO-AQUÍ · L3-C06] Con geometría constante, un radio cero permite extrapolar la salida a partir del observable para todas las parametrizaciones admisibles.

**Consecuencia negativa (13).** [DEMOSTRADO-AQUÍ · L3-C06] Si la predicción carece de un valor único, los extremos del intervalo dan dos parametrizaciones indistinguibles en entrenamiento cuya diferencia en prueba alcanza el diámetro.

**Relevancia matemática (14).** [DEMOSTRADO-AQUÍ · L3-C06] El intervalo describe los valores de un funcional lineal del bloque cruzado al completar una matriz entre dos cotas espectrales.

**Relevancia para el aprendizaje (15).** [DEMOSTRADO-AQUÍ · L3-C06] El diámetro mide cuánto puede cambiar la salida del regresor al intervenir sobre su parametrización. Para convertirlo en error hace falta una etiqueta o una clase de verdades admisibles, como en P2.

**Referencias (16).** Antecedente verificado en el mapa y en (7), §2 del trabajo de Gunasekar et al. (`gunasekar2018`).

**Madurez (17).** M3 para el modelo constante, sus ejemplos, las dos cotas de L3-C07 y el umbral de L3-C17. M1 para la pregunta abierta L3-C19 sobre el óptimo intermedio.

### P2. ¿Qué etiqueta conviene pedir después de interpolar?

**Fenómeno (2).** Tras ajustar una muestra, el riesgo depende de las etiquetas aún compatibles con ella. Se quiere calcular cuánto error puede eliminar una medición adicional.

**Motivación matemática (3).** Interesa distinguir la geometría del optimizador, que en P1 elige un interpolante, de la información adquirida al consultar una etiqueta.

**Definiciones (4).** El parámetro verdadero es $w\in\mathbb R^d$ con $\|w\|\le R$. Las etiquetas exactas observadas son $Xw=y$, con $X$ fijo de cualquier rango y $y$ factible. En prueba la entrada $x$ tiene una ley conocida con segundo momento finito $S=\mathbb E[xx^\top]$ (sin centrar) y etiqueta $x^\top w$. El riesgo de una respuesta $f$ es $\mathbb E[(f(x)-x^\top w)^2]$.

**Hipótesis (5).** El estimador puede elegir cualquier $f$ cuadrado integrable. El peor caso recorre los $w$ compatibles con los datos **ya recibidos**. En la pregunta de diseño, una consulta unitaria $a$ devuelve $a^\top w$ sin ruido. El coste es el número de consultas, y la regla puede usar respuestas previas de manera determinista.

**Pregunta (6).** ¿Qué riesgo cuadrático se puede garantizar para la fibra $Xw=y$? ¿Cuánto queda tras $k$ consultas adicionales, primero con direcciones libres y después restringidas a un diccionario finito?

**Antecedente (7).** [ESTABLECIDO · L3-C02] El lema de Foucart y Liao citado en el mapa proporciona el argumento global de pares indistinguibles en el núcleo. Aquí se traslada el centro según el $y$ observado y se eligen nuevas medidas.

**Ejemplo mínimo (8a).** [REFUTADO · L3-C08] «Con esta clase y este diseño, interpolar garantiza un riesgo cuadrático de prueba estrictamente menor que uno para toda verdad compatible». Tómese $X=(1,0)$, $y=1$, $R=\sqrt{2}$, y toda la masa de prueba en $e_2$. Las verdades $(1,1)$ y $(1,-1)$ interpolan. Para cualquier respuesta $p$ en $e_2$, la media de sus dos pérdidas es $1+p^2$. Al menos una vale $1$ o más, y el interpolante $(1,0)$ consigue peor riesgo exactamente $1$ sobre la fibra. La garantía refutada es uniforme para ese diseño. El testigo depende de que el segundo coeficiente permanezca sin medir y no da una tasa bajo muestreo aleatorio.

**Radio condicional (9a).** [DEMOSTRADO-AQUÍ · L3-C09] Sea $N=\ker X$, $P_N$ su proyección ortogonal, $w_0$ la solución de norma mínima de $Xw=y$ y $\rho=\sqrt{R^2-\|w_0\|^2}$. Sea $H=P_NS|_N$ y $\lambda_1$ su mayor autovalor (cero para $N=\{0\}$). Entonces
$$\inf_f\ \sup_{\|w\|\le R,\,Xw=y}\mathbb E[(f(x)-x^\top w)^2]=\rho^2\lambda_1.$$
Lo alcanza $f_0(x)=x^\top w_0$. En particular, con $\rho>0$ se puede garantizar riesgo cero exactamente cuando $N\subseteq\ker S$.

*Prueba.* Proyectar cualquier solución sobre $N^\perp$ da $w_0$, pues las soluciones difieren en $N$. Por Pitágoras la fibra es $w_0+\{h\in N:\|h\|\le\rho\}$. En el centro, el error para $h$ vale $h^\top Sh$, cuyo máximo es $\rho^2\lambda_1$. Si $N$ tiene dimensión positiva, elíjase $v$ propio unitario para $\lambda_1$. Las verdades $w_0\pm\rho v$ dan igual información. La media de los dos riesgos de $f$ es $\mathbb E[(f(x)-f_0(x))^2]+\rho^2\lambda_1$, por expansión del cuadrado. Por tanto la cota persiste aun con salidas no lineales. Para $N=\{0\}$ o $\rho=0$ la fibra contiene sólo al centro. Finalmente $h^\top Sh=\|S^{1/2}h\|^2$ da la equivalencia con el núcleo.

**Valor de las consultas (9b).** [DEMOSTRADO-AQUÍ · L3-C10] Ordénense los autovalores de $H$ en orden decreciente y póngase $\lambda_j=0$ para $j>\dim N$. El mínimo riesgo de peor caso, con presupuesto de $k$ consultas y antes de recibir sus respuestas, es $\rho^2\lambda_{k+1}$ con consultas libres. Para un diccionario finito $\mathcal A$ de direcciones disponibles, el valor exacto es
$$\rho^2\min_{B\subseteq\mathcal A,\,|B|\le k}
\max_{h\in N_B,\,\|h\|\le1}h^\top Sh,\qquad
N_B=N\cap\bigcap_{a\in B}a^\perp.$$
En ambos diseños hay una regla óptima que fija sus consultas por adelantado.

*Prueba.* Con consultas fijas $B$, las respuestas definen una fibra menor con núcleo $N_B$. El nuevo centro tiene norma al menos $\|w_0\|$ porque el conjunto factible se redujo. Por el radio condicional, el peor riesgo puede alcanzar su valor máximo en las respuestas que daría $w_0$. Si la estrategia es adaptativa, sígase precisamente la secuencia de respuestas de $w_0$ y llámese $B$ a las consultas que elige allí. Para todo $h\in N_B$ con $\|h\|\le\rho$, los objetos $w_0\pm h$ dan esa misma secuencia, por inducción en cada consulta. El argumento de los dos riesgos da la cota inferior correspondiente a ese $B$. Minimizar sobre todos los $B$ da la fórmula del diccionario, cuya cota superior alcanza un subconjunto minimizador fijo. Con direcciones libres, medir los primeros $k$ autovectores de $H$ deja cociente de Rayleigh máximo $\lambda_{k+1}$. Para $k<\dim N$, el espacio de los primeros $k+1$ autovectores tiene intersección no nula con $N_B$ por dimensión, cualquiera que sea $B$. Un vector unitario allí tiene cociente al menos $\lambda_{k+1}$. Para $k\ge\dim N$ basta medir una base de $N$.

**Contraejemplo de diseño (8b).** [REFUTADO · L3-C11] «Elegir en cada paso la consulta que deja menor riesgo de peor caso construye un diseño óptimo de dos consultas». Partir de la bola unitaria de $\mathbb R^3$ sin medidas previas, con prueba en $e_1$. Hay tres direcciones consultables, los vectores normalizados de $a=(1,0,1)$, $b=(1,2,0)$ y $c=(1,-2,0)$. Para una sola dirección $s$ el riesgo residual de diseño es $\|P_{s^\perp}e_1\|^2$. Vale $1/2$ para $a$ y $4/5$ para $b,c$, por lo que la primera elección es estricta. Sin embargo $b+c=2e_1$ y pedir $b,c$ determina la etiqueta de prueba. Tras $a,b$ el núcleo está generado por $(-2,1,2)$, y tras $a,c$ por $(2,1,-2)$, así que ambos diseños dejan riesgo $4/9$ en la rama de respuestas cero. El ejemplo descarta la optimalidad universal del criterio de un paso con un diccionario restringido. [DEMOSTRADO-AQUÍ · L3-C10] Con direcciones libres, el diseño que mide los primeros $\min(k,\dim N)$ autovectores de $H$ alcanza el óptimo.

**Dificultad (10).** [CONJETURA · L3-C12] Para $S=qq^\top$, $X$ vacío y $R=\|q\|=1$, considérese la diferencia entre el riesgo de la regla de un paso y el del mejor subconjunto de $k$ consultas. Ambos se miden antes de recibir las respuestas. La regla añade en cada paso la dirección que más reduce el riesgo de diseño. Fijados $k$ y $\mu$, ¿cuál es el supremo de ese exceso aditivo sobre las dimensiones, los objetivos unitarios $q$, los diccionarios de al menos $k$ direcciones unitarias con $|\langle a,b\rangle|\le\mu$ para $a\ne b$ y los desempates?

**Estrategia (11).** [DEMOSTRADO-AQUÍ · L3-C20] Si $\mu=0$, las direcciones son ortonormales. Por L3-C10, el riesgo residual para un conjunto $B$ es la norma al cuadrado de la proyección de $q$ sobre $\mathrm{span}(B)^\perp$. Por Pitágoras vale $1-\sum_{a\in B}|\langle a,q\rangle|^2$. La ganancia de cada dirección disponible es su sumando, cualquiera que sea $B$. Elegir los $k$ mayores sumandos es óptimo con cualquier desempate, así que el exceso es cero. Para abordar L3-C12 con $\mu>0$, propongo controlar las matrices de Gram de hasta $2k$ direcciones y buscar familias que alcancen la cota.

**Consecuencia positiva (12).** [DEMOSTRADO-AQUÍ · L3-C09] Aun con varias verdades compatibles, se puede garantizar error cero si el test se concentra en las direcciones identificadas.

**Consecuencia negativa (13).** [DEMOSTRADO-AQUÍ · L3-C09] Si la fibra tiene radio positivo y aún varía una dirección visible en prueba, dos verdades compatibles fuerzan un riesgo positivo para cualquier estimador. [REFUTADO · L3-C11] Con un diccionario restringido, una primera consulta puede impedir la recuperación exacta incluso cuando otro diseño con el mismo presupuesto la permite.

**Relevancia matemática (14).** [DEMOSTRADO-AQUÍ · L3-C09] El cálculo identifica el radio de la imagen de una sección de bola por el operador lineal $w\mapsto(x\mapsto x^\top w)$, en la norma cuadrática de la ley de prueba.

**Relevancia para el aprendizaje (15).** [DEMOSTRADO-AQUÍ · L3-C10] Para el diseño de entrenamiento observado, el cambio en el riesgo minimax cuantifica el beneficio de pedir etiquetas y permite comparar dos diseños antes de recibir las respuestas. El cálculo supone etiquetas exactas y una representación fija.

**Referencias (16).** Antecedentes verificados `foucart2024`, citado en el mapa, y `das2011`, citado en «Abandonado y negativo».

**Madurez (17).** M3 para el radio, los dos regímenes de consulta, el contraejemplo y el caso ortogonal de L3-C20. M1 para la pregunta L3-C12 sobre el supremo con coherencia prescrita.

## Qué cambia al medir la etiqueta de prueba

[DEMOSTRADO-AQUÍ · L3-C15] En el experimento de P1, añádase la hipótesis de P2 de que la verdad tiene norma a lo sumo $R\ge\|y\|$. En la entrada $e_{n+1}$, la máxima pérdida cuadrática conjunta sobre geometrías admisibles y verdades compatibles a tiempo $t$ es
$$\big(\|Dh_t\|+\sqrt{R^2-\|y\|^2}\big)^2.$$
En efecto, la salida puede recorrer $[-\|Dh_t\|,\|Dh_t\|]$ por L3-C06, y la etiqueta verdadera, independientemente, recorre $[-\rho,\rho]$ con $\rho=\sqrt{R^2-\|y\|^2}$ porque la verdad tiene forma $(y,s)$. La distancia más grande se realiza en extremos opuestos. Con $z=0$ se alcanza el riesgo minimax $\rho^2$. Si se consulta la última etiqueta, la fibra se reduce a un punto y se puede predecir con riesgo cero. Son dos intervenciones distintas que pueden compararse en las mismas unidades.

[DEMOSTRADO-AQUÍ · L3-C14] Se puede ensayar la obstrucción con entrenamiento y prueba i.i.d. Fíjense $0<p<1$, $m\ge1$ y una ley común de entradas con masas $p,1-p$ en $e_1,e_2$. Las dos verdades posibles, conocidas como clase, son $(1,1)$ y $(1,-1)$. El riesgo minimax sobre esas dos verdades, promediado sobre las $m$ entradas de entrenamiento y una entrada de prueba independiente, vale $(1-p)p^m$. En el evento de probabilidad $p^m$ de que sólo se observe $e_1$, cualquier regla emite la misma predicción para ambos mundos. Si el test cae en $e_2$, la media de sus dos riesgos es al menos uno. Promediar primero con pesos iguales sobre ambos mundos acota inferiormente el mayor riesgo esperado por $(1-p)p^m$. Para la cota superior, predecir siempre $1$ en $e_1$ y, en $e_2$, la etiqueta observada allí o cero si falta. Esto interpola cualquier muestra y alcanza el mismo riesgo en ambos mundos. La probabilidad de omitir una dirección explica aquí la tasa en $m$.

## Abandonado y negativo

- [REFUTADO · L3-C05] Descarté usar la curva de ajuste como resumen suficiente de la parametrización. El par con $z=\pm1/2$ iguala incluso las salidas vectoriales para todas las etiquetas y tiempos. El intervalo de P1 precisa cuándo la pérdida de información sí desaparece.
- [REFUTADO · L3-C08] Descarté identificar interpolación y garantía uniforme de riesgo. Para decidir si persiste la obstrucción bajo muestreo común, L3-C14 hace explícita la probabilidad del evento indistinguible.
- [REFUTADO · L3-C11] Descarté una garantía multiplicativa finita sobre el *riesgo residual* de la regla de un paso en cualquier diccionario. El óptimo vale cero y la regla deja $4/9$. Por ello la pregunta derivada plantea el exceso aditivo.
- [ESTABLECIDO · L3-C13] Sea $\mathrm{OPT}$ el máximo $R^2$ con $k$ predictores y $S^{FR}$ el conjunto que elige Forward Regression. Das y Kempe prueban $R^2_{Z,S^{FR}}\ge(1-e^{-\gamma_{S^{FR},k}})\mathrm{OPT}\ge(1-e^{-\lambda_{\min}(C,2k)})\mathrm{OPT}$, donde $\gamma$ es la razón de submodularidad y $\lambda_{\min}(C,2k)$ el menor autovalor disperso de orden $2k$ de la covarianza de los predictores. Los autores suponen que las submatrices $C_S$ consideradas son invertibles. [Das y Kempe, §2, nota 2, definición 3.1 y teorema 3.2](https://icml.cc/2011/papers/542_icmlpaper.pdf)
- [DEMOSTRADO-AQUÍ · L3-C18] Para identificar los objetivos en el caso de rango uno de P2, tómese un vector aleatorio centrado $\xi$ de covarianza identidad, la respuesta $Z=q^\top\xi$ y los predictores $a^\top\xi$. La varianza de $Z$ es uno. Para $v$ en el subespacio generado por $B$, el error cuadrático de predecir $Z$ mediante $v^\top\xi$ vale $\mathbb E[((q-v)^\top\xi)^2]=\|q-v\|^2$. Minimizarlo en ese subespacio da $R^2(B)=\|P_{\mathrm{span}(B)}q\|^2$. Por L3-C10 el riesgo de diseño de P2 es $1-R^2(B)$, así que minimizar el riesgo tras añadir una dirección elige los mismos candidatos que Forward Regression. Esta cuenta por proyección también vale para direcciones dependientes. En ese caso su matriz de Gram es singular y hay que comprobar la hipótesis de L3-C13 antes de usar la garantía citada.

## Evaluación de las propuestas

[HIPÓTESIS-DE-TRABAJO · L3-C16] Esta evaluación distingue el núcleo demostrado de las dos preguntas pendientes. La novedad histórica de las fórmulas requeriría una comparación bibliográfica más amplia.

| Propuesta | Novedad potencial | Profundidad | Solidez | Generalización | Fertilidad | Capacidad explicativa | Capacidad predictiva | Independencia respecto de GAIA | Viabilidad |
|---|---|---|---|---|---|---|---|---|---|
| P1 · Predicción tras reparametrizar | No evaluable. Hay antecedentes de selección por métrica. | Media. Relaciona una completación espectral con un flujo. | Alta. Se construyen los dos extremos. | Media. Admite todo bloque admisible, con una entrada de prueba ortogonal. | Media. El control con velocidad acotada queda delimitado. | Alta. Aísla el efecto del bloque cruzado manteniendo el entrenamiento fijo. | Alta. Da un intervalo exacto a cada tiempo en el modelo constante. | Alta. Usa sólo álgebra lineal y flujo de gradiente. | Alta. El intervalo requiere una diagonalización. |
| P2 · Riesgo y consultas | No evaluable. Recuperación óptima y selección progresiva tienen antecedentes directos. | Media. El argumento por pares también cubre consultas adaptativas. | Alta. Hay estimador y adversario explícitos. | Media. Admite cualquier segundo momento finito, con verdad lineal y etiquetas exactas. | Alta. El contraejemplo abre un problema extremo con presupuesto y coherencia. | Alta. Distingue incertidumbre por falta de etiquetas y error por selección del interpolante. | Alta. Predice riesgo de peor caso y beneficio de consultas dentro de la clase. | Alta. Usa secciones de una bola y subespacios de medición. | Media. El diseño libre es espectral y el restringido puede requerir comparar muchos subconjuntos. |

## Respuesta a la verificación

1. Aplicada en «Abandonado y negativo». L3-C13 recoge el teorema citado y su hipótesis de invertibilidad. L3-C18 registra la identificación demostrada en P2.
2. Aplicada en P2 (8b). La última frase identifica el diseño espectral al que corresponde la garantía de L3-C10.
3. Aplicada en el resumen, P1 (10–11, 17) y el registro. L3-C07 contiene las cotas demostradas (M3) y L3-C19 la pregunta pendiente (M1).
4. Aplicada en el resumen, P2 (10–11, 17) y el registro. L3-C12 queda formulada como pregunta y L3-C20 contiene la prueba del caso ortogonal.
5. Aplicada en ambas propuestas. Los puntos 12 a 15 tienen apartados propios, incluidas las consecuencias negativas en el punto 13. También se desglosaron los pares 2–3, 4–5, 10–11 y 16–17.
6. Aplicada en el mapa, P1 (7) y los registros de claims y fuentes. L3-C01 precisa el alcance discreto del antecedente y L3-C04 justifica la equivalencia en tiempo continuo.
