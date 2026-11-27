# L3 — Qué se puede predecir a partir de un ajuste lineal

Fase II · Ejemplos, contraejemplos y obstrucciones · Codex (GPT-6)  
Base del clon `43d89e211bf16d66c8bcf62c95a628a05dbea226`. El registro de afirmaciones está en `CLAIMS.toml` y el de lecturas en `FUENTES.md` y `REFERENCIAS.toml`.

## Mapa del terreno

¿Qué conoce una persona que observa toda la trayectoria de entrenamiento? ¿Qué podría averiguar otra que además puede pedir nuevas etiquetas? En la primera pregunta se quiere predecir la **salida del algoritmo** en una entrada sin observar. En la segunda se quiere predecir la **etiqueta verdadera** en esa entrada. En cada experimento especifico qué se mantiene fijo, qué se puede variar y cómo se mide el desacuerdo.

[ESTABLECIDO · L3-C01] En regresión lineal realizable, para las pérdidas y potenciales del teorema 1 de Gunasekar et al., si el descenso espejo converge a pérdida cero, el límite minimiza la divergencia de Bregman a la inicialización entre los interpolantes. Con potencial cuadrático e inicialización cero, esto selecciona el interpolante de mínima norma en la métrica del potencial. La hipótesis de convergencia forma parte del resultado. [Gunasekar et al., §2, teorema 1 y ec. (6)](https://proceedings.mlr.press/v80/gunasekar18a/gunasekar18a.pdf)

[ESTABLECIDO · L3-C02] En el modelo hilbertiano de Foucart y Liao, con conjunto admisible dado por dos hiperelipsoides centrados, cualquier estimador de una cantidad lineal tiene error cuadrático de peor caso al menos igual al supremo de esa cantidad al cuadrado en la sección del conjunto por el núcleo de las medidas. En dicho núcleo, dos objetos opuestos producen los mismos datos. Retomo ese argumento al condicionar sobre etiquetas concretas en una bola euclídea. [Foucart y Liao, lema 2, ec. (12)](https://arxiv.org/html/2401.11112v1)

[HIPÓTESIS-DE-TRABAJO · L3-C03] Criterio operativo para estos experimentos. Fijados un observable, una intervención y una cantidad de interés, pediré una caracterización de sus valores compatibles o una cota alcanzable de su error. Un cambio en la cantidad bajo idéntico observable permite descartar la suficiencia de ese observable. El criterio deja abierta la elección de variables en otros modelos.

## Propuestas

### P1. ¿Qué puede valer la predicción si se conoce toda la dinámica de entrenamiento?

**Fenómeno y motivación (2–3).** Se entrenan dos regresores con las mismas entradas y etiquetas. Se conocen incluso sus predicciones de entrenamiento en cada instante y para todas las posibles etiquetas. ¿Cuánto puede separarlos una prueba sobre una entrada perpendicular a las de entrenamiento? La construcción permite intervenir sólo sobre la parametrización.

**Definiciones e hipótesis (4–5).** Tomo $n\ge1$, $w=(u,v)\in\mathbb R^n\times\mathbb R$, predictor $x\mapsto x^\top w$, entradas de entrenamiento $e_1,\ldots,e_n$, etiquetas $y\in\mathbb R^n$ y entrada de prueba $e_{n+1}$. La pérdida es $\|u-y\|^2/2$. La parametrización es $w=A\theta$, con $A$ invertible. Se usa flujo de gradiente euclídeo en $\theta$ desde cero. Escribo $G=AA^\top$ y lo divido en bloques $K,z,z^\top,c$, con $z$ columna. La clase de intervenciones admite todas las $G$ con el mismo $K$ y con $aI\preceq G\preceq bI$, para dos constantes conocidas $0<a<b$. Supongo $aI\preceq K\preceq bI$.

**Pregunta (6).** Fijados $K,y,t$, ¿cuál es el conjunto exacto de valores de $v(t)$? ¿Cómo cambia si la geometría puede variar durante el entrenamiento con velocidad acotada?

**Antecedente (7).** [ESTABLECIDO · L3-C01] La selección por métrica del interpolante límite tiene el antecedente registrado en el mapa. Aquí interesa la incertidumbre al observar sólo el bloque de entrenamiento, también a tiempo finito.

**Ejemplo y refutación (8).** [REFUTADO · L3-C05] «La clase de predictores y todas las trayectorias de entrenamiento determinan la predicción de prueba». En dimensión dos, tómese $K=c=1$, $z=\pm1/2$, $y=1$. Las dos matrices tienen autovalores $1/2,3/2$ y raíces cuadradas invertibles, por lo que ambas parametrizaciones representan todos los predictores lineales. La ecuación del flujo da $u(t)=1-e^{-t}$ en ambas y $v(t)=\pm(1-e^{-t})/2$. Para cualquier otra etiqueta, las salidas se multiplican por esa etiqueta. Si la verdad en prueba vale $1/2$, los errores cuadrados límite son $0$ y $1$. El test aquí es una masa puntual especificada por el experimento. El ejemplo deja abierta la comparación promedio bajo un muestreo i.i.d. y la comparación de arquitecturas profundas.

**Resultado de trayectoria (9a).** [DEMOSTRADO-AQUÍ · L3-C04] Se tiene $u(t)=(I-e^{-Kt})y$ y $v(t)=z^\top h_t$, con $h_t=K^{-1}(I-e^{-Kt})y$. En efecto, la regla de la cadena da $\dot w=G(y-u,0)$, de modo que $y-u=e^{-Kt}y$ por la ecuación lineal con dato inicial $y$. Integrar $\dot v=z^\top e^{-Kt}y$ da la fórmula. A la inversa, observar $\dot u(0)=Ky$ para cada $y$ recupera $K$. A tiempo infinito se sustituye $h_t$ por $K^{-1}y$ porque todos los autovalores son positivos.

**Intervalo exacto (9b).** [DEMOSTRADO-AQUÍ · L3-C06] Defínase $D=[(K-aI)(bI-K)]^{1/2}$ por diagonalización ortogonal. Las salidas de prueba compatibles forman el intervalo cerrado
$$[-\|Dh_t\|,\ \|Dh_t\|].$$
En particular la predicción está identificada exactamente cuando $Dh_t=0$. La fórmula vale también para el límite del flujo constante.

*Prueba.* En una base propia de $K$ pongamos $K_{ii}=\lambda_i$. Si $\lambda_i=a$ o $b$, la positividad de los menores de orden dos de $G-aI$ o $bI-G$ fuerza $z_i=0$. Sean $J$ los índices interiores. Completando cuadrados en las dos formas cuadráticas, las condiciones restantes sobre el escalar libre $c$ son
$$a+\sum_{i\in J}\frac{z_i^2}{\lambda_i-a}\ \le c\le\
b-\sum_{i\in J}\frac{z_i^2}{b-\lambda_i}.$$
El intervalo para $c$ existe exactamente cuando $\sum_{i\in J} z_i^2/[(\lambda_i-a)(b-\lambda_i)]\le1$. Equivale a $z=Ds$ con $\|s\|\le1$, también si $J$ es vacío. Cada elección se realiza con $A=G^{1/2}$. Al proyectar sobre $h_t$ se obtiene el intervalo anunciado por Cauchy–Schwarz, y si $Dh_t\ne0$ se alcanzan los extremos con $s=\pm Dh_t/\|Dh_t\|$. Escalar $s$ da todos los valores intermedios. Para $t>0$ el factor $(1-e^{-\lambda_i t})/\lambda_i$ es positivo, de modo que la identificación exige que $y$ carezca de componente en los autoespacios interiores. Para $t=0$ toda salida es cero.

**Dificultad, estrategia y pregunta derivada (10–11).** [ARGUMENTO-PARCIAL · L3-C07] Considérese ahora el flujo precondicionado $\dot w=G(t)(y-u,0)$ con el mismo bloque $K$, las mismas cotas espectrales, $G$ absolutamente continua y $\|\dot G\|_{\rm op}\le L$ casi en todo punto de $[0,T]$. ¿Cuál es la máxima salida a tiempo $T$ para cada $L$? Por integración y por la sección elipsoidal anterior, el supremo queda entre
$$\|Dh_T\|\qquad\text{y}\qquad \int_0^T\|D e^{-Kt}y\|\,dt.$$
La primera cota se realiza con una métrica constante. La segunda proviene de aplicar Cauchy–Schwarz en cada instante. Si $y$ está en un solo autoespacio, ambas coinciden porque el integrando vectorial conserva dirección. Para varias componentes con tasas distintas queda por optimizar el giro de $z(t)$ y la elección simultánea de $c(t)$ bajo la restricción en la matriz completa. Una primera prueba consistiría en resolver el control con dos autovalores interiores distintos. Esta intervención representa un cambio del optimizador en el tiempo.

**Consecuencias y alcance (12–15).** [DEMOSTRADO-AQUÍ · L3-C06] Un radio cero permite extrapolar la salida a partir del observable para todas las parametrizaciones admisibles. Un radio positivo permite prescribir dos parametrizaciones indistinguibles en entrenamiento cuya diferencia de prueba alcanza el diámetro. La geometría del problema es la de completar un bloque de una matriz entre dos cotas espectrales. En aprendizaje, la magnitud predicha es el cambio posible de salida del algoritmo ante esa intervención. Para convertirlo en error hace falta una etiqueta o una clase de verdades admisibles, como en P2.

**Referencias y madurez (16–17).** Antecedente verificado `gunasekar2018`. M3 para el modelo constante y sus ejemplos. M1 para determinar el óptimo bajo la restricción de velocidad en general.

### P2. ¿Qué etiqueta conviene pedir después de interpolar?

**Fenómeno y motivación (2–3).** Tras ajustar una muestra, el riesgo depende de las etiquetas aún compatibles con ella. Se quiere calcular cuánto error puede eliminar una medición adicional. Interesa distinguir la geometría del optimizador, que en P1 elige un interpolante, de la información adquirida al consultar una etiqueta.

**Definiciones e hipótesis (4–5).** El parámetro verdadero es $w\in\mathbb R^d$ con $\|w\|\le R$. Las etiquetas exactas observadas son $Xw=y$, con $X$ fijo de cualquier rango y $y$ factible. En prueba la entrada $x$ tiene una ley conocida con segundo momento finito $S=\mathbb E[xx^\top]$ (sin centrar) y etiqueta $x^\top w$. El riesgo de una respuesta $f$ es $\mathbb E[(f(x)-x^\top w)^2]$. El estimador puede elegir cualquier $f$ cuadrado integrable. El peor caso recorre los $w$ compatibles con los datos **ya recibidos**. En la pregunta de diseño, una consulta unitaria $a$ devuelve $a^\top w$ sin ruido. El coste es el número de consultas, y la regla puede usar respuestas previas de manera determinista.

**Pregunta (6).** ¿Qué riesgo cuadrático se puede garantizar para la fibra $Xw=y$? ¿Cuánto queda tras $k$ consultas adicionales, primero con direcciones libres y después restringidas a un diccionario finito?

**Antecedente (7).** [ESTABLECIDO · L3-C02] El lema de Foucart y Liao citado en el mapa proporciona el argumento global de pares indistinguibles en el núcleo. Aquí se traslada el centro según el $y$ observado y se eligen nuevas medidas.

**Ejemplo mínimo (8a).** [REFUTADO · L3-C08] «Un ajuste perfecto garantiza riesgo de prueba pequeño para toda verdad lineal compatible». Tómese $X=(1,0)$, $y=1$, $R=\sqrt{2}$, y toda la masa de prueba en $e_2$. Las verdades $(1,1)$ y $(1,-1)$ interpolan. Para cualquier respuesta $p$ en $e_2$, la media de sus dos pérdidas es $1+p^2$. Al menos una vale $1$ o más, y el interpolante $(1,0)$ consigue peor riesgo exactamente $1$ sobre la fibra. La garantía refutada es uniforme para ese diseño. El testigo depende de que el segundo coeficiente permanezca sin medir y no da una tasa bajo muestreo aleatorio.

**Radio condicional (9a).** [DEMOSTRADO-AQUÍ · L3-C09] Sea $N=\ker X$, $P_N$ su proyección ortogonal, $w_0$ la solución de norma mínima de $Xw=y$ y $\rho=\sqrt{R^2-\|w_0\|^2}$. Sea $H=P_NS|_N$ y $\lambda_1$ su mayor autovalor (cero para $N=\{0\}$). Entonces
$$\inf_f\ \sup_{\|w\|\le R,\,Xw=y}\mathbb E[(f(x)-x^\top w)^2]=\rho^2\lambda_1.$$
Lo alcanza $f_0(x)=x^\top w_0$. En particular, con $\rho>0$ se puede garantizar riesgo cero exactamente cuando $N\subseteq\ker S$.

*Prueba.* Proyectar cualquier solución sobre $N^\perp$ da $w_0$, pues las soluciones difieren en $N$. Por Pitágoras la fibra es $w_0+\{h\in N:\|h\|\le\rho\}$. En el centro, el error para $h$ vale $h^\top Sh$, cuyo máximo es $\rho^2\lambda_1$. Si $N$ tiene dimensión positiva, elíjase $v$ propio unitario para $\lambda_1$. Las verdades $w_0\pm\rho v$ dan igual información. La media de los dos riesgos de $f$ es $\mathbb E[(f(x)-f_0(x))^2]+\rho^2\lambda_1$, por expansión del cuadrado. Por tanto la cota persiste aun con salidas no lineales. Para $N=\{0\}$ o $\rho=0$ la fibra contiene sólo al centro. Finalmente $h^\top Sh=\|S^{1/2}h\|^2$ da la equivalencia con el núcleo.

**Valor de las consultas (9b).** [DEMOSTRADO-AQUÍ · L3-C10] Ordénense los autovalores de $H$ en orden decreciente y póngase $\lambda_j=0$ para $j>\dim N$. El mínimo riesgo de peor caso, antes de recibir las $k$ respuestas, es $\rho^2\lambda_{k+1}$ con consultas libres. Para un diccionario finito $\mathcal A$ de direcciones disponibles, el valor exacto es
$$\rho^2\min_{B\subseteq\mathcal A,\,|B|\le k}\ 
\max_{h\in N_B,\,\|h\|\le1}h^\top Sh,\qquad
N_B=N\cap\bigcap_{a\in B}a^\perp.$$
En ambos diseños hay una regla óptima que fija sus consultas por adelantado.

*Prueba.* Con consultas fijas $B$, las respuestas definen una fibra menor con núcleo $N_B$. El nuevo centro tiene norma al menos $\|w_0\|$ porque el conjunto factible se redujo. Por el radio condicional, el peor riesgo puede alcanzar su valor máximo en las respuestas que daría $w_0$. Si la estrategia es adaptativa, sígase precisamente la secuencia de respuestas de $w_0$ y llámese $B$ a las consultas que elige allí. Para todo $h\in N_B$ con $\|h\|\le\rho$, los objetos $w_0\pm h$ dan esa misma secuencia, por inducción en cada consulta. El argumento de los dos riesgos da la cota inferior correspondiente a ese $B$. Minimizar sobre todos los $B$ da la fórmula del diccionario, cuya cota superior alcanza un subconjunto minimizador fijo. Con direcciones libres, medir los primeros $k$ autovectores de $H$ deja cociente de Rayleigh máximo $\lambda_{k+1}$. Para $k<\dim N$, el espacio de los primeros $k+1$ autovectores tiene intersección no nula con $N_B$ por dimensión, cualquiera que sea $B$. Un vector unitario allí tiene cociente al menos $\lambda_{k+1}$. Para $k\ge\dim N$ basta medir una base de $N$.

**Contraejemplo de diseño (8b).** [REFUTADO · L3-C11] «Elegir en cada paso la consulta que deja menor riesgo de peor caso construye un diseño óptimo de dos consultas». Partir de la bola unitaria de $\mathbb R^3$ sin medidas previas, con prueba en $e_1$. Hay tres direcciones consultables, los vectores normalizados de $a=(1,0,1)$, $b=(1,2,0)$ y $c=(1,-2,0)$. Para una sola dirección $s$ el riesgo residual de diseño es $\|P_{s^\perp}e_1\|^2$. Vale $1/2$ para $a$ y $4/5$ para $b,c$, por lo que la primera elección es estricta. Sin embargo $b+c=2e_1$ y pedir $b,c$ determina la etiqueta de prueba. Tras $a,b$ el núcleo está generado por $(-2,1,2)$, y tras $a,c$ por $(2,1,-2)$, así que ambos diseños dejan riesgo $4/9$ en la rama de respuestas cero. El ejemplo descarta la optimalidad universal del criterio de un paso con un diccionario restringido. Conserva la optimalidad del diseño libre de L3-C10.

**Dificultad y estrategia (10–11).** [HIPÓTESIS-DE-TRABAJO · L3-C12] Para $S=qq^\top$, $X$ vacío, $R=\|q\|=1$, propongo estudiar el exceso *aditivo* del diseño secuencial sobre el mejor subconjunto de $k$ consultas. Para un diccionario unitario con $|\langle a,b\rangle|\le\mu$ entre elementos distintos, ¿cuál es el supremo de ese exceso sobre dimensiones, objetivos $q$, diccionarios con al menos $k$ elementos y desempates, a $k,\mu$ fijos? Se mide el peor riesgo antes de recibir respuestas y se elige en cada paso el mejor aumento del subespacio ya escogido. Por L3-C10 el problema consiste en comparar distancias de $q$ a dos subespacios. Si $\mu=0$, cada consulta sustrae el cuadrado de un coeficiente ortogonal y elegir los $k$ mayores es óptimo. Para $\mu>0$ interesa controlar las matrices de Gram de hasta $2k$ direcciones y buscar familias que alcancen la cota. El valor exacto general queda pendiente.

**Consecuencias y alcance (12–15).** [DEMOSTRADO-AQUÍ · L3-C09] Una fibra amplia puede permitir error cero si el test se concentra en las direcciones identificadas. Una fibra estrecha puede dejar error positivo si aún varía una dirección visible en prueba. [DEMOSTRADO-AQUÍ · L3-C10] La expresión espectral cuantifica el beneficio de pedir etiquetas y permite comparar dos diseños antes de entrenar. Como problema de recuperación, mide el radio de la imagen de una sección de bola por un operador lineal. El cálculo toma como dato el diseño de entrenamiento observado. La extensión a etiquetas ruidosas o a representaciones aprendidas queda fuera de estas demostraciones.

**Referencias y madurez (16–17).** Antecedente verificado `foucart2024`. M3 para el radio, los dos regímenes de consulta y el contraejemplo. M1 para el supremo con coherencia prescrita.

## Qué cambia al medir la etiqueta de prueba

[DEMOSTRADO-AQUÍ · L3-C15] En el experimento de P1, añádase la hipótesis de P2 de que la verdad tiene norma a lo sumo $R\ge\|y\|$. En la entrada $e_{n+1}$, la máxima pérdida cuadrática conjunta sobre geometrías admisibles y verdades compatibles a tiempo $t$ es
$$\big(\|Dh_t\|+\sqrt{R^2-\|y\|^2}\big)^2.$$
En efecto, la salida puede recorrer $[-\|Dh_t\|,\|Dh_t\|]$ por L3-C06, y la etiqueta verdadera, independientemente, recorre $[-\rho,\rho]$ con $\rho=\sqrt{R^2-\|y\|^2}$ porque la verdad tiene forma $(y,s)$. La distancia más grande se realiza en extremos opuestos. Con $z=0$ se alcanza el riesgo minimax $\rho^2$. Si se consulta la última etiqueta, la fibra se reduce a un punto y se puede predecir con riesgo cero. Son dos intervenciones distintas que pueden compararse en las mismas unidades.

[DEMOSTRADO-AQUÍ · L3-C14] Se puede ensayar la obstrucción con entrenamiento y prueba i.i.d. Fíjense $0<p<1$, $m\ge1$ y una ley común de entradas con masas $p,1-p$ en $e_1,e_2$. Las dos verdades posibles, conocidas como clase, son $(1,1)$ y $(1,-1)$. El riesgo minimax sobre esas dos verdades, promediado sobre las $m$ entradas de entrenamiento y una entrada de prueba independiente, vale $(1-p)p^m$. En el evento de probabilidad $p^m$ de que sólo se observe $e_1$, cualquier regla emite la misma predicción para ambos mundos. Si el test cae en $e_2$, la media de sus dos riesgos es al menos uno. Promediar primero con pesos iguales sobre ambos mundos acota inferiormente el mayor riesgo esperado por $(1-p)p^m$. Para la cota superior, predecir siempre $1$ en $e_1$ y, en $e_2$, la etiqueta observada allí o cero si falta. Esto interpola cualquier muestra y alcanza el mismo riesgo en ambos mundos. La probabilidad de omitir una dirección explica aquí la tasa en $m$.

## Abandonado y negativo

- [REFUTADO · L3-C05] Descarté usar la curva de ajuste como resumen suficiente de la parametrización. El par con $z=\pm1/2$ iguala incluso las salidas vectoriales para todas las etiquetas y tiempos. El intervalo de P1 precisa cuándo la pérdida de información sí desaparece.
- [REFUTADO · L3-C08] Descarté identificar interpolación y garantía uniforme de riesgo. Para decidir si persiste la obstrucción bajo muestreo común, L3-C14 hace explícita la probabilidad del evento indistinguible.
- [REFUTADO · L3-C11] Descarté una garantía multiplicativa finita sobre el *riesgo residual* de la regla de un paso en cualquier diccionario. El óptimo vale cero y la regla deja $4/9$. Por ello la pregunta derivada plantea el exceso aditivo.
- [ESTABLECIDO · L3-C13] En regresión progresiva, Das y Kempe dan una garantía multiplicativa para la fracción de varianza explicada en función del menor autovalor disperso de orden $2k$. Para interpretar su objetivo en P2, tómese un vector aleatorio centrado de covarianza identidad y proyéctese sobre $q$ y sobre cada dirección unitaria consultable. Sus covarianzas son sus productos internos y la varianza explicada por $B$ es $\|P_{\mathrm{span}(B)}q\|^2$, por mínimos cuadrados. El error residual es su complemento a uno. Así se precisa la cantidad para la que ya existe garantía. [Das y Kempe, definición 3.1 y teorema 3.2](https://icml.cc/2011/papers/542_icmlpaper.pdf)

## Evaluación de las propuestas

[HIPÓTESIS-DE-TRABAJO · L3-C16] Esta evaluación distingue el núcleo demostrado de las dos preguntas pendientes. La novedad histórica de las fórmulas requeriría una comparación bibliográfica más amplia.

| Propuesta | Novedad potencial | Profundidad | Solidez | Generalización | Fertilidad | Capacidad explicativa | Capacidad predictiva | Independencia respecto de GAIA | Viabilidad |
|---|---|---|---|---|---|---|---|---|---|
| P1 · Predicción tras reparametrizar | No evaluable. Hay antecedentes de selección por métrica. | Media. Relaciona una completación espectral con un flujo. | Alta. Se construyen los dos extremos. | Media. Admite todo bloque admisible, con una entrada de prueba ortogonal. | Media. El control con velocidad acotada queda delimitado. | Alta. Aísla el efecto del bloque cruzado manteniendo el entrenamiento fijo. | Alta. Da un intervalo exacto a cada tiempo en el modelo constante. | Alta. Usa sólo álgebra lineal y flujo de gradiente. | Alta. El intervalo requiere una diagonalización. |
| P2 · Riesgo y consultas | No evaluable. Recuperación óptima y selección progresiva tienen antecedentes directos. | Media. El argumento por pares también cubre consultas adaptativas. | Alta. Hay estimador y adversario explícitos. | Media. Admite cualquier segundo momento finito, con verdad lineal y etiquetas exactas. | Alta. El contraejemplo abre un problema extremo con presupuesto y coherencia. | Alta. Distingue incertidumbre por falta de etiquetas y error por selección del interpolante. | Alta. Predice riesgo de peor caso y beneficio de consultas dentro de la clase. | Alta. Usa secciones de una bola y subespacios de medición. | Media. El diseño libre es espectral y el restringido puede requerir comparar muchos subconjuntos. |
