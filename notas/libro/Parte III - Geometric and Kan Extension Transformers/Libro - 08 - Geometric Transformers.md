---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Geometric Transformers"
parte: "III — Geometric and Kan Extension Transformers"
paginas: "79–93"
estado: "extracción asistida; sin revisión del tesista"
---

# Geometric Transformers

> Fuente: Mahadevan, *Categories for AGI*, pp. 79–93. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Geometric Transformer (GT) combina atención global con relaciones locales declaradas: GT–Lite añade un operador sobre la secuencia y GT–Full añade rasgos en aristas y triángulos y permite residuos DB.
El capítulo separa teoría exacta (Yoneda, nervios, *simplicial sets*, *lifting* y *horns*), analogía de diseño e implementación finita.
Contrasta regímenes de información en WikiText–103 y muestra una aplicación relacional exploratoria sin entrenamiento.

## Estructura

- *A Yoneda–style view of the Geometric Transformer* (pp. 79–81); *Diagram functors for GT Lite and GT Full* (pp. 81–82); *A diagrammatic Yoneda principle* (pp. 82–83).
- *Diagrammatic Backpropagation as Horn Filling in Simplicial Sets* (pp. 83–84); *Simplicial Sets and Objects* (pp. 84–86); *Hierarchical Learning in DB and GT by solving Lifting Problems* (pp. 86–88); *Simplicial Subsets and Horns in DB and GT* (pp. 88–89).
- *Language Modeling With Geometric Transformers* (p. 89); *Experimental Results on WikiText-103* (p. 90).
- *Constructing Large Causal Models* (pp. 90–91); *Geometric Refinement via DB and GT* (pp. 91–92); *A Global–Local Operator Perspective* (p. 92); *Summary* y *Suggested Reading* (pp. 92–93).

## Definiciones

**(sin número, p. 79) — Free category y representable presheaf.** El grafo dirigido $G$ tiene posiciones de tokens como vértices y relaciones locales permitidas como aristas generadoras (p. ej., adyacencia causal o un desplazamiento). $\mathcal C=\mathrm{Free}(G)$ tiene caminos como morfismos. Para $x\in\mathcal C$, $h_x:=\mathcal C(-,x):\mathcal C^{\mathrm{op}}\to\mathbf{Set}$ asigna a $z$ el conjunto de flechas $z\to x$.

**(sin número, p. 81) — Nerve, category of simplices y diagram-valued feature assignment.** En $N\mathcal C$, un $n$-simplex es una cadena de $n$ morfismos composables. En $\Delta/(N\mathcal C)$, los objetos son los simplices y los morfismos son operadores simpliciales sobre $N\mathcal C$. $\mathrm{Simp}_x(\mathcal C)$ es la subcategoría plena sobre los simplices de vértice final $x$. La asignación diagramática exacta sería un funtor $D_x:\mathrm{Simp}_x(\mathcal C)^{\mathrm{op}}\to\mathbf{Vect}$.

**(sin número, pp. 83–85) — Simplicial set, simplicial object y simplex category.** Un *simplicial set* es $X:\Delta^{\mathrm{op}}\to\mathbf{Set}$; un objeto simplicial en $\mathcal E$ es un funtor $\Delta^{\mathrm{op}}\to\mathcal E$ (un único funtor, también si $\mathcal E=\mathbf{Vect}$, p. 86). En conjuntos, son los $X_n$, $n\ge0$, con caras $d_i:X_n\to X_{n-1}$ y degeneraciones $s_i:X_n\to X_{n+1}$ sujetas a las identidades simpliciales. En $\Delta$, los objetos son los ordinales finitos no vacíos $[n]=\{0,1,\ldots,n\}$ y las flechas preservan el orden. Las inyecciones elementales $\delta^i$ omiten $i$; las sobreyecciones elementales $\sigma^i$ repiten $i$. El libro pasa a escribir $\delta_i:[n-1]\to[n]$, $0\le i\le n$, y $\sigma_j:[n+1]\to[n]$:
$$\delta_i(j)=\begin{cases}j&0\le j\le i-1\\ j+1&i\le j\le n-1,\end{cases}\qquad \sigma_j(k)=\begin{cases}k&0\le k\le j\\ k-1&j<k\le n+1.\end{cases}$$
Por contravarianza, el texto escribe $X(\delta_i):=d_i:X_n\to X_{n-1}$ y $X(\sigma_j):=s_j:X_{n-1}\to X_n$. Las identidades son
$$d_id_j=d_{j-1}d_i\quad(i<j),\qquad s_is_j=s_{j+1}s_i\quad(i\le j),\qquad d_is_j=\begin{cases}s_{j-1}d_i&i<j\\ \mathrm{id}&i=j\text{ o }i=j+1\\ s_jd_{i-1}&i>j+1.\end{cases}$$

**Def. 33 (p. 86) — Degenerate simplex.** En el nervio de $\mathcal C$, para un $n$-simplex $\sigma$ (el texto escribe $\mathcal C_n$), es degenerado si algún $f_i$ es una identidad, en cuyo caso, según el texto, $C_i=C_{i+1}$.

**Def. 34 (p. 87) — Lifting problem.** En $\mathcal C$, un cuadrado conmutativo con $\mu:A\to X$ arriba, $\nu:B\to Y$ abajo, $f:A\to B$ a la izquierda y $p:X\to Y$ a la derecha ($p\circ\mu=\nu\circ f$), junto con la pregunta de si existe una diagonal de $B$ a $X$.

**Def. 35 (p. 87) — Solution to a lifting problem.** La diagonal $h:B\to X$ debe satisfacer $p\circ h=\nu$ y $h\circ f=\mu$; el cuadrado se divide en dos triángulos conmutativos.

**Def. 36 (p. 87) — Left / right lifting property.** Para $f:A\to B$ y $p:X\to Y$, $f$ tiene *left lifting property* respecto de $p$ (equivalentemente, $p$ tiene *right lifting property* respecto de $f$) si **todo** cuadrado conmutativo de la Def. 34 con $f,p$ fijados admite un $h$ de la Def. 35.

**Def. 37 (p. 88) — Standard simplex.** $\Delta^n$ es el *simplicial set* dado por $([m]\in\Delta)\mapsto\mathbf{Hom}_\Delta([m],[n])$, también escrito $\Delta[n]=\Delta(-,[n])$ (p. 85). Por convención $\Delta^{-1}:=\varnothing$; $\Delta^0$ asigna $\{\bullet\}$ a cada $[n]$.

**Def. 38 (p. 88) — Simplicial subset.** Para $S_\bullet$ un *simplicial set*, los $T_n\subseteq S_n$ para $n\ge0$ definen $T_\bullet\subseteq S_\bullet$ si las caras y degeneraciones se restringen a $d_i:T_n\to T_{n-1}$ y $s_i:T_n\to T_{n+1}$.

**Def. 39 (pp. 88–89) — Boundary.** Subconjunto simplicial $\partial\Delta^n:\Delta^{\mathrm{op}}\to\mathbf{Set}$ dado por $(\partial\Delta^n)([m])=\{\alpha\in\mathbf{Hom}_\Delta([m],[n]):\alpha\text{ no es sobreyectiva}\}$.

**Def. 40 (p. 89) — Horn.** $\Lambda_i^n:\Delta^{\mathrm{op}}\to\mathbf{Set}$, con
$$ (\Lambda_i^n)([m])=\{\alpha\in\mathbf{Hom}_\Delta([m],[n]):[n]\not\subseteq\alpha([m])\cup\{i\}\}. $$
Es la unión de las caras de $\Delta^n$ salvo la opuesta al vértice $i$: se quitan el interior del simplex y esa cara abierta.

**(sin número, p. 89) — Kan complex y quasicategory.** Un *Kan complex* requiere fillers para todos los horns; una *quasicategory*, para los horns interiores.

## Resultados

**Lema de Yoneda (sin número, pp. 79–81, ec. 1; p. 85).** $\mathcal C(x,y)\cong\operatorname{Nat}(\mathcal C(-,x),\mathcal C(-,y))=\operatorname{Nat}(h_x,h_y)$. En $\mathbf{sSet}$, $X_n\cong\mathbf{sSet}(\Delta[n],X)$.

**Prueba en el libro:** ausente; se enuncian las instancias.

**Plena fidelidad del nervio (sin número, p. 83).** $N:\mathbf{Cat}\to\mathbf{sSet}$ es plenamente fiel; la *categorification*, adjunta izquierda, no es plenamente fiel en todos los *simplicial sets*.

**Prueba en el libro:** ausente.

**Factorización en $\Delta$ (sin número, p. 85).** Todo mapa que preserva el orden factoriza de manera única como sobreyección seguida de inyección y se expresa como composición de operadores elementales.

**Prueba en el libro:** ausente.

**Fillers en el nervio ordinario (sin número, p. 89).** Cada 2-horn interior tiene un único filler, dado por composición. Un outer horn puede no tenerlo; su existencia está ligada a invertibilidad.

**Prueba en el libro:** esbozo; identifica composición como filler del horn interior y muestra las aristas ausentes en los tres dibujos.

## Construcciones y ejemplos clave

- **Fig. 13 (p. 80).** La vía principal del encoder va de tokens con posición a *Multi-Head Attention*, *Add & Norm*, *Feed Forward* y *Add & Norm*, con residuales. GT–Lite añade *Geometric Mixer* (1D Conv/topología local) en paralelo al bloque *Feed Forward*, con reunión antes del *Add & Norm* superior. GT–Full añade la vía *Simplicial Lifting* (0-, 1-, 2-simplices) $\to$ *Geometric Attention / Horn filling* $\to$ *Simplicial Readout*, con cabeza lateral de residuos registrados desde la etapa intermedia. El *readout* se reúne con la vía principal antes del *Add & Norm* superior. La tabla de p. 82 contrasta rasgos en posiciones frente a rasgos también en simplices locales, mezcla global frente a global y local, y ausencia frente a presencia opcional de residuos.
- **Restricción DB (p. 82).** En $z\xrightarrow g x\xrightarrow k y$ y $z\xrightarrow h y$, comparar la realización de $h$ con la de $k\circ g$ en estados muestreados (véase [Libro - 07 - Diagrammatic Backpropagation](../Parte%20II%20-%20Compositional%20Learning/Libro%20-%2007%20-%20Diagrammatic%20Backpropagation.md)).
- **Figs. 14–17 (pp. 83–84, 87).** La Fig. 14 organiza $X_0,X_1,\ldots,X_n$, ilustra cadenas de vértices, dependencia entre caras y completaciones parciales. La Fig. 15 descompone un 3-simplex en caras, aristas y vértices; la Fig. 16 representa el pegado por datos de frontera compatibles y usa aristas dirigidas para componentes generativos. La Fig. 17 retoma la descomposición y el árbol de incidencia como guía para especificar updates, que no vienen dados por el simplex.
- **Ejemplo 8 (p. 85).** Si $f:X\to Y$, entonces $d_0f=Y$, $d_1f=X$, $s_0X=1_X:X\to X$.
- **Ejemplo 9 (p. 85).** Si $\sigma=C_0\xrightarrow{f_1}C_1\xrightarrow{f_2}\cdots\xrightarrow{f_n}C_n$, entonces $d_0\sigma=C_1\xrightarrow{f_2}C_2\xrightarrow{f_3}\cdots\xrightarrow{f_n}C_n$.
- **Ejemplo 10 (p. 86).** $d_n\sigma=C_0\xrightarrow{f_1}C_1\xrightarrow{f_2}\cdots\xrightarrow{f_{n-1}}C_{n-1}$: quita $C_n$ y la flecha entrante $f_n$.
- **Ejemplo 11 (p. 86).** Para $0<i<n$, $d_i\sigma$ quita $C_i$ e introduce $C_{i-1}\xrightarrow{f_{i+1}\circ f_i}C_{i+1}$ en la cadena.
- **Ejemplo 12 (p. 86).** Para $0\le i\le n$, $s_i\sigma$ repite $C_i$ insertando $C_i\xrightarrow{1_{C_i}}C_i$.
- **Ejemplo 13 (p. 88).** Con $f:\varnothing\to\{\bullet\}$, $p:X\to Y$ tiene *right lifting property* respecto de $f$ si y solo si es sobreyectiva. En el cuadrado, $\mu$ sale de $\varnothing$ y $\nu:\{\bullet\}\to Y$ selecciona el valor; $h$ va de $\{\bullet\}$ a $X$.
- **Ejemplo 14 (p. 88).** Con el *fold map* $f:\{0,1\}\to\{\bullet\}$, $p:X\to Y$ tiene esa propiedad si y solo si es inyectiva. Mismo cuadrado y diagonal, con $\mu$ ahora desde el conjunto de dos puntos.
- **Diagramas de 2-horns (p. 89).** Vértices $\{0\},\{1\},\{2\}$ y flechas orientadas $0\to1$, $0\to2$, $1\to2$. La arista punteada es $1\to2$ para $\Lambda_0^2$, $0\to2$ para $\Lambda_1^2$, $0\to1$ para $\Lambda_2^2$.
- **Operadores global y local (pp. 89, 92).** En la secuencia, los vértices son $i=1,\ldots,L$ y las aristas $(i,i+1)$. La atención global y la Conv1d *depthwise* se esquematizan como $h_i^{\mathrm{attn}}\approx\sum_{j=1}^L K_{\mathrm{attn}}(i,j;x)h_j$ y $h_i^{\mathrm{geo}}\approx\sum_{j\in\mathcal N(i)}K_{\mathrm{geo}}(i,j)h_j$, con vecindario fijo (p. ej., $\{i-1,i,i+1\}$) y un FFN puntual.

## Afirmaciones programáticas y evidencia empírica

**Programa (pp. 79, 81–83, 86–89).** La heurística de Yoneda toma embeddings como perfiles numéricos de relaciones, y cabezas de atención como comparadores de perfiles que transportan values. El objetivo sería realizar $D_x$ con mapas de restricción y leyes funtoriales; DB penaliza solo las ecuaciones seleccionadas. Los *horns* inspiran completar componentes parciales y probar compatibilidad con caras observadas, no un teorema de *lifting* para GT.

**WikiText–103 (pp. 90, 93; tabla 2).** Corrida con profundidad 2 y ancho 256. Se comparan plantillas decoder-only, GT–Lite y GT–Full, pero la tabla no da una fila de GT–Full:

| Modelo | Régimen | PPL validación | PPL test |
| --- | --- | ---: | ---: |
| Transformer | strict causal | 234.666 | 232.674 |
| GT–Lite | strict causal | 220.219 | 215.384 |
| Transformer + future hint | augmented | 2.728 | 2.825 |
| GT–Lite + future context | augmented | 1.215 | 1.267 |

**Corpus relacional (pp. 90–92; Fig. 18 y tabla 3).** Diez dominios, cien subtemas y 100.000 candidatos antes de deduplicar: 90.016 afirmaciones, 54.514 entidades únicas y 57.390 aristas. Embeddings normalizados $\mathbb R^{384}$ con `all-MiniLM-L6-v2`, similitud coseno, sin *fine-tuning*. Se conectan triples $(h,r,t_i)$ y $(h,r,t_j)$ por cabeza compartida en cada dominio. Triángulos reportados: *Economics and Finance* 1140; *Education and Human Capital* 950; *Legal and Forensic* 553; *Marketing and Product* 1059; *Medicine and Healthcare* 932; *Operations and Engineering* 1281; *Public Health and Environment* 1336; *Social Sciences and Policy* 1015; *Technology and AI* 782. La Fig. 18 muestra UMAP arriba tras tres iteraciones de *message passing* con pesos aleatorios fijos, abajo con embeddings originales. No hubo pérdida DB, supervisión ni actualización de gradientes.

## Cautelas del propio autor

- La relación cruda «puede atender a» no garantiza identidades ni cierre. Atención no es automáticamente una transformación natural; la implementación truncada no realiza necesariamente $D_x$. Para comparar una convolución con un colímite ponderado hay que declarar índice, diagrama y cocono: la convolución sola no es un *coend* (pp. 79–82).
- Un residual bajo sobre sondas finitas no prueba functorialidad ni es curvatura intrínseca. Los *simplicial sets* generales aportan datos que no se reducen a nervios, pero eso no demuestra mayor expresividad neuronal. Borrar una cara no es una intervención causal; componer no es asignar un valor al objeto intermedio (pp. 82–86).
- Backpropagation no resuelve todo problema de *lifting* y la aproximación universal no prueba una propiedad de levantamiento. GT no pretende ser un *Kan complex* ni una *quasicategory*: hay que especificar horns, sondas y residuos implementados (pp. 87–89, 92).
- En régimen causal estricto, todo rasgo en $i$ debe depender solo del prefijo hasta $i$; el contexto futuro explica el salto de PPL entre regímenes. La comparación de arquitecturas requiere presupuestos de información, parámetros y optimización comparables, repeticiones e intervalos de confianza (pp. 79, 90, 93).
- UMAP exploratorio no prueba mejora causal o de tarea: hacen falta métricas, consultas retenidas, varias semillas y comparaciones con suavizado ordinario y proyecciones aleatorias. $K_{\mathrm{geo}}$ no es un Laplaciano ni difusión sin condiciones adicionales de simetría, signo, normalización y conservación (pp. 91–92).

## Referencias a trabajos previos

GAIA aparece en la Fig. 17 (p. 87); Mahadevan (2024a), *GAIA: Categorical Foundations of Generative AI*, se cita en p. 93. Vaswani et al. (2017) para Transformer; Edelsbrunner et al. (2002) y Ghrist (2014) para topología; Riehl (2017) para nervios, horns y *Kan complexes* (p. 93).

## Observaciones de extracción

- **POSIBLE ERROR (p. 82).** La heurística escribe $D_x\Rightarrow D_y$, pero los dominios de p. 81 son $\mathrm{Simp}_x(\mathcal C)^{\mathrm{op}}$ y $\mathrm{Simp}_y(\mathcal C)^{\mathrm{op}}$. Para una transformación natural literal se necesita un dominio común o una reindexación, no especificados ahí.
- **POSIBLE ERROR (p. 85).** La línea $X(\sigma_j):=s_j:X_{n-1}\to X_n$ no tiene el tipo inducido por el $\sigma_j:[n+1]\to[n]$ que acaba de definirse; requeriría desplazar un grado. En la misma página alternan superíndices y subíndices de los operadores elementales.
- **POSIBLE ERROR (p. 86).** La Def. 33 imprime $C_i=C_{i+1}$ para $f_i$ identidad, pero la cadena del Ejemplo 9 tiene $f_i:C_{i-1}\to C_i$. Se retuvo el índice impreso. Los Ejemplos 9–12 y la Def. 33 dicen «simplicial set $\mathcal C_n$» donde el contexto usa el grado $n$ del nervio.
- La tabla 3 (p. 92) enumera nueve dominios, frente a los diez de la descripción del corpus (p. 90); no identifica el restante. La Fig. 13 (p. 80) dibuja encoders y la sección experimental (p. 90) describe decoders.
