---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Mean-Field Theory of Geometric Transformers"
parte: "III — Geometric and Kan Extension Transformers"
paginas: "191–197"
estado: "extracción asistida; sin revisión del tesista"
---

# Mean-Field Theory of Geometric Transformers

> Fuente: Mahadevan, *Categories for AGI*, pp. 191–197. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Estudia la sensibilidad al orden de dos actualizaciones residuales pequeñas. Calcula el defecto para campos suaves y su energía esperada en un modelo aleatorio lineal. Distingue lo que se deduce de esos modelos, lo que se observa en un piloto y lo que falta para una teoría *mean-field* de atención durante el entrenamiento.

## Estructura

- The Object Being Measured (pp. 191–192).
- Residual Updates and the First Obstruction (p. 192).
- A Solvable Wide Random Model (pp. 192–193).
- What Layer Normalization Changes (p. 193).
- Transport and Spectral Smoothing (p. 194).
- Sheaf Energy Is a Different Obstruction (pp. 194–195).
- A Data-Limited Pilot (pp. 195–196).
- A Confirmatory Mean-Field Contract; Conclusion (p. 196).
- Suggested Reading (p. 197).

## Definiciones

**(sin número, p. 191) — Delta-commutator ratio.** Para $T_1,T_2:X\to X$ y $x\in X\subseteq\mathbb R^d$, sean $r_{12}(x)=T_1(T_2(x))-x$ y $r_{21}(x)=T_2(T_1(x))-x$. El diagnóstico es
$$
C_\Delta(T_1,T_2;x)=\frac{\|r_{12}(x)-r_{21}(x)\|^2}{\|r_{12}(x)\|^2+\|r_{21}(x)\|^2+\varepsilon}.
$$
Con $\varepsilon=0$ y denominador no nulo, está en $[0,2]$ por la desigualdad del paralelogramo y es invariante bajo reescalado común no nulo de los residuos. Con $\varepsilon>0$ fijo, la invariancia es solo aproximada cuando domina la energía residual (ec. 21).

**(sin número, p. 192) — Residual updates y Lie bracket.** $T_f(x)=x+\alpha f(x)$, $T_g(x)=x+\beta g(x)$, con $f,g:\mathbb R^d\to\mathbb R^d$ de clase $C^2$ cerca de los estados pertinentes. La convención es $[f,g]=Dg\,f-Df\,g$.

**(sin número, p. 193) — Layer normalization sin parámetros afines.** $P=I-\frac1d\mathbf 1\mathbf 1^\top$, $z=Px$, $s(x)=\sqrt{\|z\|^2/d+\epsilon_{\mathrm{LN}}}$ y $\mathrm{LN}(x)=z/s(x)$.

**(sin número, p. 194) — Laplacian step.** Para un laplaciano de grafo $L=L^\top\succeq 0$, se toma $G_\tau=I-\tau L$.

**(sin número, pp. 194–195) — Cellular sheaf y energía.** En el grafo de tokens se asignan espacios vectoriales $\mathcal F(v)$ y $\mathcal F(e)$ a vértices y aristas, con restricciones de vértice incidente a arista. Para $e=(u,v)$, $(\delta x)_e=\rho_{v\to e}x_v-\rho_{u\to e}x_u$. El 0-Laplaciano y la energía de Dirichlet normalizada son $\Delta^{(0)}_{\mathcal F}=\delta^*\delta$ y $\mathcal E_{\mathcal F}(x)=\|\delta x\|^2/(\|x\|^2+\varepsilon)$ (30). El núcleo del laplaciano consiste en secciones compatibles; restricciones identidad dan suavidad de grafo canal a canal y restricciones ortogonales, una geometría tipo *connection Laplacian*.

## Resultados

**(sin número, p. 192) — Defecto de composición residual.** Bajo las hipótesis $C^2$ anteriores, las ecs. (22)–(23) dicen:
$$
\begin{aligned}
T_f(T_g(x))-T_g(T_f(x))&=\alpha\{f(x+\beta g(x))-f(x)\}-\beta\{g(x+\alpha f(x))-g(x)\},\\
T_fT_g(x)-T_gT_f(x)&=\alpha\beta(Df(x)g(x)-Dg(x)f(x))+O(\alpha\beta^2+\alpha^2\beta).
\end{aligned}
$$
El término principal es $-\alpha\beta[f,g](x)$, no el conmutador matricial de jacobianos. Si $f(x)=Ax$ y $g(x)=Bx$, el defecto es exactamente $\alpha\beta(AB-BA)x$. Para $\alpha=\beta=h$ el libro señala numerador $O(h^4)$, denominador ordinariamente $O(h^2)$ y razón $O(h^2)$.

**Prueba en el libro:** completa por sustitución directa y Taylor; el caso lineal sale de la identidad exacta.

**(sin número, pp. 192–193) — Energía del conmutador gaussiano.** Si las entradas de $A,B$ son gaussianas centradas independientes, con varianzas $\sigma_A^2/d,\sigma_B^2/d$ respectivamente, para $x\in\mathbb R^d$ fijo se tiene
$$
\mathbb E\|(AB-BA)x\|^2=2\sigma_A^2\sigma_B^2\left(1-\frac1{d^2}\right)\|x\|^2.
$$
Si $\|x\|^2/d\to q$, la esperanza por coordenada converge a $2\sigma_A^2\sigma_B^2q$ (24).

**Prueba en el libro:** esbozo. Expande el cuadrado: la independencia da $\mathbb E\|ABx\|^2=\mathbb E\|BAx\|^2=\sigma_A^2\sigma_B^2\|x\|^2$ y la contracción diagonal de Wick aporta $\sigma_A^2\sigma_B^2\|x\|^2/d^2$ al término cruzado antes de multiplicarlo por $-2$.

**(sin número, p. 193) — Jacobianos de Layer Normalization y de su ubicación.** En las condiciones de LN arriba, las ecs. (25)–(27) son
$$
\begin{aligned}
D\mathrm{LN}(x)&=\frac{1}{s(x)}P-\frac{1}{d\,s(x)^3}zz^\top,\\
D\{x+\alpha f(\mathrm{LN}\,x)\}&=I+\alpha Df(\mathrm{LN}\,x)D\mathrm{LN}(x),\\
D\{\mathrm{LN}(x+\alpha f(x))\}&=D\mathrm{LN}(x+\alpha f(x))\{I+\alpha Df(x)\}.
\end{aligned}
$$
El libro distingue la dirección de centrado (eliminada), la radial centrada (atenuada cuando $\epsilon_{\mathrm{LN}}$ es pequeño) y las tangentes (factor $1/s(x)$).

**Prueba en el libro:** ausente como derivación; se dan las identidades y su interpretación direccional.

**(sin número, p. 194) — Estabilidad espectral.** $G_\tau$ es no expansivo para $0\le\tau\le2/\lambda_{\max}(L)$; actúa en la componente de frecuencia $\lambda_k$ con factor $1-\tau\lambda_k$. Para $0\le\tau\le1/\lambda_{\max}(L)$ atenúa altas frecuencias sin invertir signo y $(G_\tau x)^\top L(G_\tau x)\le x^\top Lx$ (28).

**Prueba en el libro:** esbozo mediante el multiplicador en una base de autovectores.

**(sin número, p. 194) — Defecto con transporte.** Para $A$ lineal, $[A,G_\tau]=-\tau[A,L]$; para $F$ no lineal $K$-Lipschitz, $\|F(G_\tau x)-G_\tau F(x)\|\le\tau\{K\|Lx\|+\|LF(x)\|\}$ (29), un defecto $O(\tau)$.

**Prueba en el libro:** ausente como derivación; presenta ambas fórmulas y extrae la cota de orden.

## Construcciones y ejemplos clave

**Figura 31 (p. 191).** Dos caminos con dominio común $x$: $x\xrightarrow{T_2}T_2x\xrightarrow{T_1}T_1T_2x$ y $x\xrightarrow{T_1}T_1x\xrightarrow{T_2}T_2T_1x$. La línea discontinua $R_{12}$ entre extremos indica la discrepancia numérica, no una obligación categórica deducida de la figura.

## Afirmaciones programáticas y evidencia empírica

**Piloto (tabla 14, pp. 195–196).** Tarea prefijo–sufijo en WikiText-103 y WikiText-2: una semilla, 1.000/100 oraciones de entrenamiento/validación, recorte a 64 tokens, cuatro bloques *encoder/decoder*, ancho 96, cuatro cabezas, 1.000 pasos. En WikiText-103, TF Pre-LN logra CE de validación/exactitud de token **8.976 / 0.035**; GT-Lite **6.557 / 0.181**, GT-Full **6.536 / 0.181**, GT-MoE **6.538 / 0.182**. En WikiText-2: **7.903 / 0.041**, **4.766 / 0.245**, **4.862 / 0.242**, **4.903 / 0.242**, respectivamente. En WikiText-103, $C_\Delta$ de GT-MoE es 0.0554, mayor que el 0.0449 de TF Pre-LN y el 0.0284 de GT-Full; la energía de Dirichlet es 0.924, 1.009 y 0.873, respectivamente.

**Programa (pp. 193–194, 196).** Especificar arquitectura, inicialización, covarianza de tokens, normalización y recurrencia conjunta de ambos órdenes, y probar el límite frente a anchos finitos. Evaluar si el diagnóstico predice optimización dentro de una arquitectura variando semillas y escalas residuales; aislar transporte frente a identidad, geometría permutada, difusión escalar y módulos genéricos de capacidad equiparada. El alineamiento se formula como preservación aproximada de la geometría de $L$ por el mapa de tarea; deben registrarse caminos obligados a concordar y controles en los que no conmutar sea útil o irrelevante.

## Cautelas del propio autor

- $C_\Delta$ mide el *forward pass*, no interferencia de gradientes ni una clase de Čech. Colapso, pasos pequeños o exceso de suavizado pueden bajar el valor sin mejorar la tarea (pp. 191–192).
- Los cálculos no cubren la atención entrenada ni ordenan universalmente Pre-LN y Post-LN. El *message passing* genérico no es automáticamente un paso laplaciano estable (pp. 193–194).
- El defecto lineal de pegado y el defecto de orden no tienen por definición igualdad ni monotonicidad. Restricciones nulas trivializan la energía de haz: se necesitan transportes no degenerados y un control de tarea (p. 195).
- El piloto no iguala parámetros, no estima incertidumbre o eficiencia muestral y no aísla el efecto del transporte. Sin filtración especificada y predicción registrada, la homología persistente es exploratoria (pp. 195–196).

## Referencias a trabajos previos

Yang (2019, 2021), *tensor programs*, y Xiong et al. (2020), ubicación de normalización (p. 193); Poole et al. (2016) y Schoenholz et al. (2017), propagación de señales e inicialización crítica; Bott y Tu (1982) y Ghrist (2014), trasfondo diferencial y cohomológico (p. 197).

## Observaciones de extracción

- **POSIBLE ERROR de alcance (p. 192).** La descripción del denominador como ordinariamente $O(h^2)$ omite el caso de $\varepsilon>0$ fijo de (21), en que tiende a $\varepsilon$. Sin regularizador, la sola cota superior $O(h^2)$ del denominador no basta para deducir la razón $O(h^2)$: hace falta un término residual principal no nulo; por ejemplo en $x$, $f(x)+g(x)\ne 0$.
