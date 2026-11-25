---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Causal Density Functions"
parte: "IV — Categorical Models of Causality"
paginas: "397–406"
estado: "extracción asistida; sin revisión del tesista"
---

# Causal Density Functions

> Fuente: Mahadevan, *Categories for AGI*, pp. 397–406. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

El capítulo cierra la Parte IV con un cambio de medida: una derivada de Radon–Nikodym transporta expectativas de la ley observacional a las de un régimen especificado y dominado. Separa identificación del régimen, existencia del cociente, estimación y validez de un puntaje de descubrimiento causal. Usa el cociente para diagnósticos de calibración, curvas de respuesta a regímenes y un puntaje exploratorio por pares.

## Estructura

- *Introduction* (397); *Causal Density Functions* (397–398); *Analytic Distinctions and Statistical Scope* (398–399); *Estimating Causal Density Functions* (399–400).
- *Experimental Results* (400–405): *PISA 2022 Socio–Economic Panel* (401–402), *Sachs Protein Signaling* (402–403), *Multi-Regime Chain Experiment* (403–404), *Discussion: Causal Density and Sheaf Coherence* (404) y *Synthetic Benchmark Experiments* (405).
- *Summary* (405–406); *Suggested Reading* (406).

## Definiciones

**Def. 95 (pp. 397–398) — Causal density function.** Sea $Z=(X_1,\ldots,X_d)$ con valores en el espacio medible $(\mathcal Z,\mathcal A)$. Sean $P_0$ la ley observacional y $\{P_a:a\in\mathcal I\}$ una familia especificada de leyes de intervención o perturbación en ese mismo espacio. Si $P_a\ll P_0$, la función del régimen $a$ es

$$
\rho_a(z)=\frac{dP_a}{dP_0}(z).
$$

**(sin número, pp. 398–399) — Observational dependence density.** El cociente $\frac{dP_{XY}}{d(P_X\otimes P_Y)}(x,y)$ vale uno bajo independencia y aparece en la información mutua. No es el cociente de intervención ni aporta por sí solo orientación causal.

**(sin número, p. 399) — Infinitesimal score.** Para una trayectoria diferenciable de densidades dominadas, $s_\lambda(z)=\partial_\lambda\log p_\lambda(z)$. La expansión local es $\log\frac{p_{\lambda+\delta}(z)}{p_\lambda(z)}=\delta s_\lambda(z)+o(\delta)$; no se identifica con un cociente finito ni con la derivada de una densidad de dependencia.

**(sin número, p. 399) — Two-density plug-in y held-out calibration.** Se ajustan $\widehat p_0$ y $\widehat p_a$ sobre soporte compartido y se toma $\widehat\rho_a(z)=\exp(\log\widehat p_a(z)-\log\widehat p_0(z))$. Para una $f$ preespecificada se reportan las brechas ponderada y no ponderada:

$$
\begin{aligned}
\widehat\Delta_f^w(a)&=\left|\widehat{\mathbb E}_0[f(Z)\widehat\rho_a(Z)]-\widehat{\mathbb E}_a[f(Z)]\right|,\\
\widehat\Delta_f^0(a)&=\left|\widehat{\mathbb E}_0[f(Z)]-\widehat{\mathbb E}_a[f(Z)]\right|.
\end{aligned}
$$

**(sin número, p. 400) — Exploratory directed score.** Para el par ordenado $X_i\to X_j$, el experimento usa

$$
s_{ij}=\mathbb E_0\!\left[\widehat\rho_i(Z)\frac{(X_j-\widehat{\mathbb E}[X_j\mid X_i])^2}{\operatorname{Var}(X_j)}\right].
$$

Menor puntaje indica mejor ajuste según ese criterio ponderado, no identificación causal de la flecha.

## Resultados

**Identidad (43) (p. 398) — Calibration identity.** En el marco de la Def. 95, para toda estadística integrable $f$, $\mathbb E_a[f(Z)]=\mathbb E_0[f(Z)\rho_a(Z)]$.

**Prueba en el libro:** ausente como prueba separada; se enuncia como propiedad definitoria de la derivada de Radon–Nikodym.

**Proposición 7 (p. 400) — A sufficient transport condition.** Si $\widehat\rho_{a,n}\to\rho_a$ en $P_0$-probabilidad y $\{\widehat\rho_{a,n}\}$ es uniformemente integrable bajo $P_0$, entonces $\|\widehat\rho_{a,n}-\rho_a\|_{L^1(P_0)}\to0$. En consecuencia, para toda $f$ medible acotada,

$$
\big|\mathbb E_0[f(Z)\widehat\rho_{a,n}(Z)]-\mathbb E_a[f(Z)]\big|\to0.
$$

**Prueba en el libro:** completa. Vitali da convergencia en $L^1(P_0)$; la identidad de Radon–Nikodym reduce la brecha a una diferencia bajo $P_0$, acotada por $\|f\|_\infty\|\widehat\rho_{a,n}-\rho_a\|_1$.

## Construcciones y ejemplos clave

- **Ejemplo finito (sin número, p. 398).** En un conjunto finito $X$, con distribuciones empíricas $p_0(x)$ y $p_1(x)$ de los entornos $e_0$ (observacional) y $e_1$ (intervencional), $\rho(x)=p_1(x)/p_0(x)$ y $s_{ij}=-\sum_x\rho(x)(x_j-\widehat x_j)^2/\operatorname{Var}(X_j)$. El primero es cambio de medida; el segundo es una elección de modelado.
- **Algoritmo 17 — Causal Density Estimation and Scoring (p. 400).** Ajusta ambas densidades por régimen, calcula el cociente y evalúa ambas brechas en datos reservados. Opcionalmente ajusta $\widehat{\mathbb E}[X_j\mid X_i]$ para cada par ordenado y devuelve los puntajes junto con cocientes, diagnósticos y curvas de respuesta. El libro recomienda reportar incertidumbre con particiones repetidas o *bootstrap* (p. 399).
- **Multi-regime chain (pp. 403–404).** Cadena sintética $X_1\to\cdots\to X_8$ con $r\in\{1,\ldots,4\}$, $X_j^{(r)}=0.8X_{j-1}^{(r)}+\epsilon_j^{(r)}$, $\epsilon_j^{(r)}\sim\mathcal N(0,0.4^2)$ y perturbaciones de media como $X_1+0.8$ (régimen 2) y $X_2-0.6$ (régimen 3).

## Afirmaciones programáticas y evidencia empírica

- **Calibración (pp. 401–404, tabla 54).** Brechas absolutas para $f(y)=y,y^2$: *Synthetic Gaussian*, 2.023 y 0.107; LINCS (`HSPA8 → CDC25B`), 0.127 y 0.322; PISA 2022 (`hisei_trend → escs_trend`), 4.145 y 20.005. No se encontró artefacto de calibración para Sachs. PISA usa países como regímenes, cuatro índices, adyacencia Top–$k=2$ y máxima MMD por variable; reporta una curva ajustada con mesetas y grandes brechas, no un efecto de política identificado.
- **Recuperación dirigida (pp. 403–405, tabla 55).** Sachs (11 variables, referencia de 12 aristas): *pairwise* SHD 30, F1 0.1176, precisión 0.0909, recall 0.1667; con penalización por régimen SHD 16 y F1 0.1111. Cadena multirrégimen Top–$k=2$: SHD 8, F1 0.33. DAG lineal gaussiano Erdős–Rényi ($d=10$, $p=0.2$): SHD 37, F1 0.10; un solo caso, no una comparación controlada con NOTEARS o DCDI.
- **Programa (p. 405).** Comparar el *plug-in* de *normalizing flows* con estimación directa del cociente, ponderación por probabilidad inversa, regresión de resultados, Riesz y estimadores doblemente robustos; queda abierta una explicación categórica de la relación entre condicionamiento e intervención.

## Cautelas del propio autor

- El cociente no identifica $P_a$ ni garantiza dominación; con datos observacionales primero hacen falta hipótesis de identificación o una fórmula válida de *do-calculus*. Una intervención dura en una coordenada continua puede ser singular y el escaso solapamiento empírico vuelve inestables los pesos (pp. 397–398, 405).
- La convergencia puntual de las log-densidades ajustadas no basta; la Prop. 7 presupone convergencia del cociente e integrabilidad uniforme, no garantiza que un ajuste por máxima verosimilitud las obtenga. Calibrar unos momentos no prueba igualdad de distribuciones. Sin brechas no ponderadas, *cross-fitting* o intervalos de incertidumbre, los valores reportados no muestran mejora por ponderar (pp. 398–400, 404).
- La colección $\rho(z)=(\rho_a(z):a\in\mathcal I)$ no se afirma como transformación natural. No se atribuye a Radon–Nikodym una propiedad universal: ni extensiones de Kan, ni Beck–Chevalley, ni la «RN–Kan duality» propuesta previamente cumplen aquí un papel de identificación, estimación o consistencia (pp. 397–399). MMD, transporte de momentos y recuperación del grafo son diagnósticos distintos; los resultados no establecen *sheaf gluing* ni consistencia del puntaje (pp. 400–405).

## Referencias a trabajos previos

- Imbens y Rubin (2015), Pearl (2009) (pp. 397, 406); Billingsley (1995), teoría de la medida; Janzing et al. (2013), influencia causal; van Belle (2024), *Kan Extensions in Probability Theory* (p. 406); Zanga y Stella (2023), revisión de descubrimiento causal (p. 400); OECD, PISA 2022 (p. 401); Sachs et al. (2005), citometría y señalización (p. 402).
- Mahadevan (2026e), *Infinitesimal causality*, sobre campos tangentes de intervención; Mahadevan (2026b), *Latent confounded causal discovery via Lie bracket geometry*, sobre BRIDGE/SKFM y residuos de corchetes como diagnósticos (p. 406).

## Observaciones de extracción

- La única proposición numerada es la 7; no hay teoremas ni ejemplos numerados. La p. 407 del tramo asignado es la portada de la Parte V, *Universal Decision Models*; no integra el capítulo.
- El ejemplo de p. 398 tiene signo negativo y suma sobre $x$ sin un factor explícito $p_0(x)$; el puntaje experimental de p. 400 tiene signo positivo y es una esperanza bajo $P_0$. Se preservan como dos fórmulas distintas. **POSIBLE ERROR (p. 398):** si la suma recorre todo $X$, la fórmula puntual requiere precisar el tratamiento de $p_0(x)=0$, incluso cuando hay dominación.
- La cadena se indexa $X_1,\ldots,X_8$ en p. 403 y $X_0,\ldots,X_7$ en el epígrafe de la figura 68 (p. 404). **POSIBLE ERROR (p. 402):** la figura 65 muestra una caída inicial pese a que el texto y epígrafe describen la curva como globalmente monótona.
