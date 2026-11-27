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
