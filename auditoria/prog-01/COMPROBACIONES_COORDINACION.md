# Comprobaciones matemáticas de coordinación

En esta nota, L3 significa `c6237d4d9c65824610f57ca6c54c71ae4ea654c8:investigacion_explicativa/L3_ejemplos_obstrucciones/`. Las líneas citadas son del árbol congelado.

## L3-C04–C06, L3-C07/C17 y L3-R02/R09

**Confirmados en el modelo lineal.** L3 `INFORME_INDEPENDIENTE.md`, líneas 38–63, y `INFORME_REVISION.md`, líneas 9 y 30. Con bloque de entrenamiento $K$ y bloque cruzado $z$, el residuo es $e^{-Kt}y$ y la prueba es $z^\top K^{-1}(I-e^{-Kt})y$ para inicialización cero. En presencia de un peso fijo $C\succ0$, $\dot v=z^\top K^{-1}\dot u$ y el límite es $z^\top K^{-1}y$, dado que $KC$ es similar a una simétrica definida positiva. El intervalo de prueba al variar $z$ mide una intervención sobre la métrica, distinta de variar $C$ con la métrica fija.

Sea $G$ la matriz por bloques $[[K,z],[z^\top,c]]$. Escribir $aI\preceq G\preceq bI$ como dos problemas de positividad sobre la diagonalización de $K$. Los índices espectrales en $a$ o $b$ fuerzan su componente de $z$ a cero. Para índices interiores, los dos complementos de Schur dan $c\ge a+\sum z_i^2/(\lambda_i-a)$ y $c\le b-\sum z_i^2/(b-\lambda_i)$. Sumarlos da $\sum z_i^2/((\lambda_i-a)(b-\lambda_i))\le1$. Es suficiente porque permite escoger $c$. La función de soporte de ese elipsoide es $\|Dq\|$ para el funcional $z^\top q$, con $D^2=(K-aI)(bI-K)$. Con $q=e^{-Kt}y$ y $Dy\ne0$, el punto de soporte único satura ambos Schur y determina $c$ de manera única. El óptimo integral se alcanza si la curva de puntos de soporte cumple la velocidad. En el otro sentido, un óptimo existe por compacidad de las curvas uniformemente acotadas y $L$-Lipschitz y la igualdad fuerza déficit puntual cero. Quedan justificadas las condiciones de L3-R02. El valor en el caso de tiempo cero, o $Dy=0$, es cero.

La transformación $M=(2G-(a+b)I)/(b-a)$ traduce las restricciones a una completación simétrica contractiva. El resumen editorial de Davis–Kahan–Weinberger (1982) identifica esa clase de problema de completación y anuncia todas las soluciones para el bloque libre. El texto completo queda pendiente para cotejar las fórmulas y el apartado dinámico es un problema adicional. [Davis–Kahan–Weinberger, resumen de SIAM](https://epubs.siam.org/doi/10.1137/0719029).

## L3-C19. Algoritmo con error a priori para la velocidad intermedia

**Avance confirmado por derivación.** En las hipótesis de L3-C07/C17, sea $V$ el máximo continuo de $\int_0^T z(t)^\top q(t)\,dt$, con $q=e^{-Kt}y$ y velocidad $L$ para la métrica completa. Para cualquier partición $t_i$ de paso máximo $\Delta$, maximizar la integral de la interpolación lineal de las completaciones $G_i$ bajo

$$
aI\preceq G_i\preceq bI,\qquad (G_i)_{11}=K,\qquad
-L(t_{i+1}-t_i)I\preceq G_{i+1}-G_i\preceq L(t_{i+1}-t_i)I.
$$

Es un programa semidefinido finito. Su objetivo usa integrales de $q(t)$ multiplicadas por funciones lineales de la malla, calculables exactamente mediante la diagonalización de $K$. Si $V_\Delta$ es su óptimo, entonces

$$
0\le V-V_\Delta\le \tfrac12 L\Delta\int_0^T\|q(t)\|\,dt
\le \tfrac12 L\Delta\|y\|\,(1-e^{-aT})/a .
$$

La cota inferior se sigue de la convexidad de la montura espectral y de la restricción sobre pendientes. Para la superior, muestrear un óptimo continuo en los nodos. Para $t=t_i+\theta(t_{i+1}-t_i)$, su desviación de la interpolación está acotada por $2\theta(1-\theta)L(t_{i+1}-t_i)\le L\Delta/2$. La norma del bloque cruzado de una diferencia está acotada por la norma de la matriz completa, lo que da la desigualdad al integrar. Mallas anidadas dan cotas inferiores monótonas. El intervalo de error puede combinarse con la cota integral de L3-C07. Esto aproxima el valor con tolerancia prescrita bajo las hipótesis del artículo interno. Queda abierta una fórmula cerrada y la caracterización de las trayectorias óptimas. Tampoco se ha establecido precedencia para esta aplicación. En este corte se verificó la derivación, sin solución numérica del programa semidefinido.

## L3-C08–C11, L3-C13 y C18/R01/R03. Riesgo de consulta

**Confirmados con la corrección R01.** L3 `INFORME_INDEPENDIENTE.md`, líneas 77–111, y `INFORME_REVISION.md`, líneas 7–10. La fibra de verdades es $w_0+B_{\ker X}(\rho)$, donde $w_0$ es la solución de norma mínima y $\rho^2=R^2-\|w_0\|^2$. Cualquier pareja simétrica de esa fibra y el paralelogramo en $L^2(P)$ dan la cota inferior de L3-C09, incluso para salidas no lineales. La predicción central alcanza $\rho^2\lambda_{\max}(P_NS|_N)$. Para cualquier estrategia determinista las respuestas del centro fijan un camino, compartido por toda la bola del núcleo de sus consultas. Courant–Fischer da el valor libre $\rho^2\lambda_{k+1}$, y el mínimo sobre subconjuntos da el valor de diccionario finito. En el ejemplo de L3-C11, los núcleos después de consultar $a,b$ o $a,c$ tienen proyección cuadrática sobre $e_1$ de $4/9$. Consultar $b,c$ determina esa coordenada exactamente.

Para la variante de consultas aleatorias con pérdida esperada antes de mirar la semilla, el valor puede disminuir. En dos dimensiones con una consulta libre y $S=I$, elegir $e_1$ o $e_2$ con probabilidad $1/2$ y poner cero en la componente desconocida da riesgo de peor caso $\rho^2/2$, frente a $\rho^2$ con una consulta determinista. El teorema L3-C10 incluye correctamente el determinismo. El cambio de orden entre supremo y esperanza importa si se propone usar esta garantía para diseñar experimentos aleatorios.

En el PDF de Das–Kempe (2011), §2, Lema 2.4 y Teorema 3.2, pp. 2–5 de PDF, la cota usa varianza explicada y la matriz de los predictores de varianza unitaria. La restricción de orden de R01 evita aplicar literalmente el mínimo sobre submatrices de orden $2k$ cuando faltan columnas. La identidad con error de diseño $1-R^2$ tiene las condiciones de R03, incluido diseño previo vacío. [Das–Kempe, PDF de ICML](https://icml.cc/2011/papers/542_icmlpaper.pdf).

## L3-C12. Una cota de coherencia que converge a cero

**Avance confirmado por derivación, con óptimo exacto pendiente.** Sea $F(A)=\|P_{\operatorname{span}A}q\|^2$ para un diccionario unitario de coherencia $\mu$, un vector unitario $q$ y presupuesto $k\ge1$. Sea $A$ el conjunto de la regla voraz tras $j<k$ pasos y $B$ un óptimo de tamaño $k$. Poner $D=B\setminus A$ y $r=(I-P_A)q$. El Gram $M$ de los átomos de $D$ residualizados por $A$ es el complemento de Schur de $G_A$ en $G_{A\cup D}$. Si $d_j=1-(k+j-1)\mu>0$, Gershgorin y la fórmula variacional del complemento dan $M\succeq d_j I$. Si $p$ contiene los productos de $r$ con los átomos de $D$, la ganancia conjunta es $p^\top M^{-1}p$. La suma de ganancias individuales es $\sum_i p_i^2/M_{ii}\ge\|p\|^2$ porque $M_{ii}\le1$. La mejor ganancia individual es, por tanto, al menos $d_j/k$ veces el déficit $F(B)-F(A)$.

La recurrencia da un exceso aditivo acotado por $\prod_{j=0}^{k-1}(1-d_j/k)$ en el régimen todos $d_j>0$. Esa cota por sí sola queda lejos de cero cuando $\mu\downarrow0$. Para una cota que sí converge a cero, supóngase $\eta=(k-1)\mu<1$ y defínase $b_i=|\langle q,a_i\rangle|^2$. Para cualquier $k$ átomos, $|F(A)-\sum_{i\in A}b_i|\le\eta/(1-\eta)$, usando autovalores del Gram, o la forma más útil $(1-\eta)F(A)\le\sum b_i\le(1+\eta)F(A)$. En cada paso $j$, el término $|\langle P_Aq,a_i\rangle|\le\sqrt{j}\,\mu/\sqrt{1-(j-1)\mu}=e_j$ para cada átomo disponible (tomar $e_0=0$). Además $\|P_Aa_i\|^2\le e_j^2$.

Comparar las raíces de las ganancias individuales $|\langle q-P_Aq,a_i\rangle|/\|(I-P_A)a_i\|$. Si $e_j<1$, la raíz marginal difiere de $\sqrt{b_i}$ a lo sumo en $s_j=e_j+(1-\sqrt{1-e_j^2})$. En efecto la diferencia con el numerador es como máximo $1-\|(I-P_A)a_i\|$, usando $|\langle r,(I-P_A)a_i\rangle|\le\|(I-P_A)a_i\|$. Así, cada elección satisface $\sqrt{b_{\mathrm{elegido}}}\ge\max_i\sqrt{b_i}-2s_j$ entre los disponibles. Elegir sucesivamente un elemento de los $k$ mayores $b_i$ para emparejar con cada elección voraz (usando el propio elemento si aún figura en ese conjunto de referencia, o uno aún disponible al elegir), y elevar al cuadrado, da una pérdida total en suma de $b_i$ de a lo sumo $4\sum_j s_j$. Junto con las comparaciones por Gram, el exceso de riesgo es como máximo

$$
\min\{1,\ (2\eta+4\sum_j s_j)/(1+\eta)\}.
$$

La cota tiende a cero para $k$ fijo. Ninguna de estas estimaciones identifica el supremo de L3-C12. El argumento de déficit emparenta con la demostración de Das–Kempe, mientras que la estimación aditiva usa ángulos de los átomos residualizados. [Das–Kempe, Teorema 3.2 y demostración](https://icml.cc/2011/papers/542_icmlpaper.pdf).
