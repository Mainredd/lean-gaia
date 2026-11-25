---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Predictive State Representations in a Topos"
parte: "IV — Categorical Models of Causality"
paginas: "365–395"
estado: "extracción asistida; sin revisión del tesista"
---

# Predictive State Representations in a Topos

> Fuente: Mahadevan, *Categories for AGI*, pp. 365–395. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Extiende Topos Causal Models a Predictive State Representations (PSRs) locales: los estados se describen por predicciones de pruebas acción–observación y se comparan en solapamientos. Distingue reconstrucción predictiva local, pegado exacto y descenso efectivo de estados ocultos. Introduce índices de incompatibilidad y cotas de pérdida condicionales, ilustradas con datos corporativos 10-K del pipeline BASKET–ROCKET.

## Estructura

- Predictive State Representations; Workflows as Intervention Sequences (366–367).
- Predictive State Representations as Sheaf Sections (367–368); Relation to Workflow Extraction; Local Predictive States; Sheaf of Predictive States (369–370).
- A Judo Calculus for Predictive Tests (370–371); A Toy Example; A Worked Nike Example (372–374); A Failure-to-Glue Scenario (375–376).
- Subobject Classifiers and Intuitionistic Predictive Semantics (376–378); Descent Defects and a Cohomological Caveat (378–380).
- Relation to BASKET and ROCKET; Connection to Topos Causal Models; Experimental Results (381), con What the Implementation Measures (381–382), PSR Variant Comparison (382–384), ROCKET Variant Comparison (384), Representative Predictive Tests (384–386) y Gluing and Predictive Obstruction (385–387).
- Temporal Structure of Predictive Obstruction (387–394); Summary; Suggested Reading (394–395).

## Definiciones

- **(sin número, pp. 366–367) — Action–Observation Test y Predictive State.** Para acciones $a_i\in A$, observaciones $o_i\in O$, una prueba es la secuencia finita $\tau=(a_1,o_1,\ldots,a_k,o_k)$. Dada una historia $h_t$ y pruebas $\tau_1,\ldots,\tau_m$, $q_t=(\Pr(\tau_1\mid h_t),\ldots,\Pr(\tau_m\mid h_t))$.
- **(sin número, pp. 367–370) — Local Predictive State Spaces y Sheaf Condition.** En cada contexto $U\in\mathcal C$, $s_U\in\mathcal F(U)$ asigna $s_U(\tau)=\Pr(\tau\mid h_t)$ a las pruebas soportadas en $U$. Para $V\subseteq U$, $\rho_{U,V}:\mathcal F(U)\to\mathcal F(V)$ proyecta a las pruebas soportadas en $V$. En la condición de haz, una familia con $\rho_{U,U\cap V}(s_U)=\rho_{V,U\cap V}(s_V)$ tiene una única sección global $s$ con $\rho_U(s)=s_U$.
- **(sin número, pp. 376–377) — Intuitionistic Predictive Semantics.** Se propone interpretar cada test como $\chi_U(\tau)\in\Omega(U)$, con $\Omega$ el clasificador de subobjetos. El libro atribuye a $\Omega(U)$ operaciones de álgebra de Heyting: conjunción, disyunción e implicación de pruebas. Las asignaciones se comparan por restricción en los solapamientos.
- **Def. 86 (p. 380) — Predictive mismatch diagnostic.** Familia $\delta=\{\delta_{ij}\}$ de diferencias de restricciones inducidas por los estados locales (fórmula en Def. 87). En un haz, las secciones dadas pegan si y solo si $\delta=0$. Su norma es una estadística de compatibilidad aproximada, no una clase cohomológica no trivial.
- **Def. 87 (p. 387) — Predictive obstruction index.** Sea $\{U_i\}_{i\in I}$ un recubrimiento finito, $s_i\in\mathcal F(U_i)$, $E$ el conjunto de pares con solapamiento y $\|\cdot\|_{ij}$ una norma sobre $\mathcal F(U_i\cap U_j)$. Se define
  $$\delta_{ij}=\rho_{U_i,U_i\cap U_j}(s_i)-\rho_{U_j,U_i\cap U_j}(s_j),\qquad \operatorname{POI}(\{s_i\})=\left(\frac1{|E|}\sum_{(i,j)\in E}\|\delta_{ij}\|_{ij}^2\right)^{1/2}.$$
- **Def. 88 (p. 388) — Stable aggregation hypothesis.** Para toda familia admitida, el esquema construye un candidato global $\bar s$ con $|I|^{-1}\sum_{i\in I}\|\rho_i(\bar s)-s_i\|_i\le C\operatorname{POI}(\{s_i\})$. Es una hipótesis analítica sobre recubrimiento, normas, restricciones y reconstrucción; no se deduce de discrepancias pequeñas en un prehaz arbitrario.
- **Def. 89 (p. 389) — Empirical predictive obstruction index.** Para una empresa-año, $\Delta_{ij}$ es el máximo desajuste absoluto de probabilidades compartidas entre $U_i$ y $U_j$. Se define $\operatorname{POI}_{\mathrm{emp}}=|E|^{-1}\sum_{(i,j)\in E}\Delta_{ij}$ o $\operatorname{POI}^{\max}_{\mathrm{emp}}=\max_{(i,j)\in E}\Delta_{ij}$.
- **Def. 90 (p. 389) — Empirical glueability threshold.** Se etiqueta una empresa-año como empíricamente pegable si $\operatorname{POI}^{\max}_{\mathrm{emp}}\le\tau$ para la tolerancia elegida. No implica aumento monótono del error global esperado por encima de $\tau$.
- **Def. 91 (p. 390) — Panel obstruction distribution.** En el conjunto $\mathcal Z$ de empresas-año, con distribución empírica $\mathbb P_{\mathrm{panel}}$ e índice $\operatorname{POI}(z)$, se define el *pushforward* $\mu_{\mathrm{POI}}=(\operatorname{POI})_\#\mathbb P_{\mathrm{panel}}$.
- **Def. 92 (p. 390) — Panel obstruction summary statistics.** Para esa distribución, $\bar O=\mathbb E[\operatorname{POI}]$, $\sigma_O^2=\operatorname{Var}(\operatorname{POI})$, $G_\tau=\mathbb P(\operatorname{POI}\le\tau)$, tasa de pegabilidad a tolerancia $\tau$.
- **Def. 93 (p. 393) — Catalog-complexity saturation.** $\mathcal R(m)$ es el riesgo predictivo de panel de un PSR con longitud máxima de prueba $m$; $\widehat d(m)$ es un proxy declarado de complejidad, llamado rango solo si se calcula del operador de Hankel. Hay saturación más allá de $m_0$ cuando $\widehat d(m)$ sigue creciendo y $|\mathcal R(m+1)-\mathcal R(m)|\le\varepsilon$ para todo $m\ge m_0$ y alguna tolerancia pequeña $\varepsilon>0$.
- **Def. 94 (p. 393) — Metric saturation.** Para una métrica predictiva $M(m)$ (p. ej., AUC o Brier negativo), hay saturación más allá de $m_0$ si $\widehat d(m)$ sigue creciendo y $|M(m+1)-M(m)|\le\varepsilon$ para todo $m\ge m_0$.

## Resultados

**Teorema 21 (pp. 379–380) — Local predictive coordinates and exact descent.** Sean $\mathcal C$ una categoría de contextos, $\{U_i\}_{i\in I}$ un recubrimiento finito y $\mathcal F:\mathcal C^{\mathrm{op}}\to\mathbf{Vect}$ el prehaz de estados predictivos locales, con $\mathcal F(U_i)$ generado por una familia finita de pruebas $\mathcal T_{U_i}$. Supone:

1. Para estados ocultos locales alcanzables distintos $x,x'\in X_{U_i}$, existe $\tau\in\mathcal T_{U_i}$ con $\Pr(\tau\mid x)\ne\Pr(\tau\mid x')$.
2. La matriz de Hankel local $H_{U_i}(h,\tau)=\Pr(\tau\mid h)$ tiene rango finito $d_i$, de modo que $\mathcal F(U_i)$ admite una base de $d_i$ *core tests*.
3. Las restricciones $\rho_{U_i,U_i\cap U_j}:\mathcal F(U_i)\to\mathcal F(U_i\cap U_j)$ están bien definidas, y las diferencias $\delta_{ij}$ de la Def. 87 para $s_i\in\mathcal F(U_i)$ satisfacen $\delta_{ij}+\delta_{jk}+\delta_{ki}=0$ sobre intersecciones triples.

Entonces (a) el estado oculto local se recupera hasta equivalencia predictiva a partir de $s_i$; (b) si $\mathcal F$ es un haz para ese recubrimiento, hay único pegado global predictivo si y solo si toda $\delta_{ij}=0$; (c) si $\delta=0$ y los estados ocultos locales satisfacen descenso efectivo, pegan en un objeto de estado oculto global.

**Prueba en el libro:** esbozo. Usa separación por pruebas y coordenadas de *core tests* para (a), el axioma de haz para (b) y efectividad del descenso oculto para (c). Subraya que $[\delta]=0$ no basta: $\delta=ds$ ya es un coborde.

**Teorema 22 (p. 380) — Classical PSR as a special case.** Para el recubrimiento de un solo contexto $U$, no hay condiciones de solapamiento no triviales y el Teorema 21 se reduce a la recuperabilidad clásica de PSR de rango finito: recuperación del estado oculto hasta equivalencia predictiva.

**Prueba en el libro:** ausente como prueba separada; el enunciado remite al caso de un contexto del Teorema 21.

**Teorema 23 (p. 388) — Predictive error bound under stable aggregation.** Dados recubrimiento finito, secciones $s_i$ y pérdidas $|\mathcal L_i(f)-\mathcal L_i(g)|\le L_i\|f-g\|_i$, si $\bar s$ se obtiene por agregación estable con constante $C$, entonces
$$\mathcal L(\bar s)\le\frac1{|I|}\sum_{i\in I}\mathcal L_i(s_i)+LC\operatorname{POI}(\{s_i\}),\qquad L=\max_i L_i,$$
con $C$ dependiente del recubrimiento y del esquema de pegado.

**Prueba en el libro:** esbozo. Promedia las desigualdades de Lipschitz aplicadas a $\rho_i(\bar s)$ y $s_i$, y usa agregación estable para controlar el segundo término.

**Teorema 24 (pp. 390–391) — Panel error bound via obstruction distribution.** Para cada $z\sim\mathbb P_{\mathrm{panel}}$ se dan secciones $s_i^{(z)}$ en un recubrimiento finito (índices $I_z$), candidato $\bar s^{(z)}$ y $\operatorname{POI}(z)$. Supone $|\mathcal L_i(f)-\mathcal L_i(g)|\le L\|f-g\|_i$ uniformemente y $\|\rho_i(\bar s^{(z)})-s_i^{(z)}\|_i\le C\operatorname{POI}(z)$. Define
$$\mathcal R(\bar s)=\mathbb E_{z\sim\mathbb P_{\mathrm{panel}}}\left[\frac1{|I_z|}\sum_{i\in I_z}\mathcal L_i(\rho_i(\bar s^{(z)}))\right].$$
Entonces
$$\mathcal R(\bar s)\le\mathbb E_{z\sim\mathbb P_{\mathrm{panel}}}\left[\frac1{|I_z|}\sum_{i\in I_z}\mathcal L_i(s_i^{(z)})\right]+LC\,\mathbb E_{z\sim\mathbb P_{\mathrm{panel}}}[\operatorname{POI}(z)]=\mathcal R_{\mathrm{local}}+LC\bar O.$$

**Prueba en el libro:** esbozo. Aplica la cota instancia por instancia y toma esperanza sobre el panel.

**Corolario 1 (p. 392) — Tail-sensitive panel bound.** Bajo el marco del Teorema 24, para todo $\tau>0$,
$$\mathcal R(\bar s)\le\mathcal R_{\mathrm{local}}+LC\tau+LC\,\mathbb E[\operatorname{POI}\mathbf 1_{\{\operatorname{POI}>\tau\}}].$$
**Prueba en el libro:** ausente. La fuente interpreta los términos como contribución pegable y penalización de cola.

**Proposición 6 (p. 392) — Comparison of obstruction upper bounds.** Para variantes $v_1,v_2$ de selección de workflows con riesgos locales $\mathcal R_{\mathrm{local}}^{(v_j)}$ y desajustes medios $\bar O^{(v_j)}$, si $B(v)=\mathcal R_{\mathrm{local}}^{(v)}+LC\bar O^{(v)}$, entonces
$$ B(v_2)-B(v_1)=(\mathcal R_{\mathrm{local}}^{(v_2)}-\mathcal R_{\mathrm{local}}^{(v_1)})+LC(\bar O^{(v_2)}-\bar O^{(v_1)}).$$
**Prueba en el libro:** ausente. Compara cotas superiores, no la diferencia de riesgos reales $\mathcal R^{(v_2)}-\mathcal R^{(v_1)}$.

## Construcciones y ejemplos clave

- **Judo Calculus (pp. 370–371):** $J_a:X\to X$ y composición de workflow $J_{a_k}\circ\cdots\circ J_{a_1}$. (J1) $\Pr(\tau\mid h_t)=\Pr(\tau\mid\mathrm{id},h_t)$; (J2) $\Pr(\tau\mid a;b,h_t)=\Pr(\tau\mid b,a,h_t)$; (J3) $\Pr(\tau\mid h_t,a,o)=\Pr((a,o)\circ\tau\mid h_t)/\Pr(a,o\mid h_t)$; (J4) $\Pr(\tau\mid a\otimes b,h_t)=\Phi(\Pr(\tau\mid a,h_t),\Pr(\tau\mid b,h_t))$, con $\Phi$ dependiente de la estructura de interacción; (J5) acuerdo de restricciones en pruebas comunes.
- **Toy example; Nike (pp. 372–376):** operaciones y mercado cotejan predicciones del enlace `optimize → expand`; para Nike la trayectoria `digitize → optimize → expand → market → realize_revenue` es una extensión lineal de un workflow parcialmente ordenado. Se ilustra la actualización tras `(optimize, margin_up)` y la composición $(\texttt{digitize}\otimes\texttt{optimize})\to\texttt{expand}$. El conflicto con la predicción `revenue_up` es hipotético; ROCKET puede insertar pasos o bajar la confianza.
- **Implementación (pp. 381–382):** proyecta workflows BASKET–ROCKET en operaciones, mercado, finanzas e innovación, colapsa repeticiones contiguas y usa subsecuencias contiguas con una observación final, marginalizando observaciones intermedias. Estima probabilidades mezclando frecuencias de empresa, sector y panel con *leave-one-out smoothing*. Restringe eliminando pruebas no soportadas; promedia secciones compatibles al umbral 0.18.

## Afirmaciones programáticas y evidencia empírica

- **Programa:** *Recoverability Conjecture for TCM-PSRs* (p. 378) propone recuperación hasta equivalencia predictiva bajo separación local, rango finito y compatibilidad de secciones y estados ocultos; el pegado oculto se condiciona a la existencia del objeto global. Remark 25 (p. 393) propone $\mathcal R(m)=\mathcal R(m_0)+O(\eta_m)$ bajo dimensiones efectivas finitas, dependencias dominantes hasta $m_0$ y contribución residual $\eta_m\to0$. Remark 26 (p. 394) plantea $\mathcal R(m)=\mathcal R(m_0)+O(\eta_m+\gamma_m)$ si, además de las hipótesis del Teorema 24, $\mathcal R_{\mathrm{local}}(m)=\mathcal R_{\mathrm{local}}(m_0)+O(\eta_m)$, $\bar O(m_0)-\bar O(m)\le\gamma_m$, $\eta_m,\gamma_m\to0$, y hay control inferior correspondiente o una estimación directa de ajuste de la cota al mismo orden.
- **PSR, tabla 51 (pp. 382–384):** en 588 empresas-año, *Baseline* / *Max length 3* / *Section-aware*: 324 / 336 / 324 pruebas; pegabilidad 585 / 588 / 581; Brier 0.2030 / 0.2031 / 0.2017; AUC 0.6393 / 0.6412 / 0.6459. IC de bootstrap solapados. Tabla 53 (p. 386): `optimize → expand → realize_revenue ⇒ margin_up` tiene soporte 548, brecha 0.110 y Brier 0.177.
- **ROCKET, tabla 52 (p. 384):** *Section-aware + KET* tiene la mayor tasa de cambio (23.07 %) y ganancia media de reranking (0.00729), pero puntaje medio por empresa negativo ($-0.066$); los IC de puntajes medios incluyen cero. Las series para Microsoft, Caterpillar y Apple son descriptivas (pp. 389–392).

## Cautelas del propio autor

- $\delta$ es un cociclo exacto de Čech, no una obstrucción cohomológica no trivial. Habría que formular otro problema de extensión, por ejemplo con torsors o datos de transición (pp. 378–380).
- Las cotas requieren hipótesis analíticas; no hay cota inferior en general, ni comparación de riesgos reales restando cotas superiores. La cota unilateral no prueba saturación (pp. 388, 392–394).
- El tamaño del catálogo no estima rango de Hankel; pasar el umbral no es descenso exacto. Los datos no prueban recuperación oculta, saturación de rango ni que la incomparabilidad estime $\delta_{ij}$ (pp. 382–390, 394).

## Referencias a trabajos previos

Littman et al. (2001) y Singh et al. (2004), PSRs; Jacobs (2016) y Rutten (2000), lenguaje coalgebraico; Mac Lane y Moerdijk (1992), construcciones local–global (pp. 394–395). Referencias internas a TCM, BASKET y ROCKET (pp. 365, 369, 381), y a los diagnósticos GT+DB como analogía, no como identificación cohomológica (p. 379).

## Observaciones de extracción

- **POSIBLE ERROR / especificación incompleta (pp. 373–374):** los alfabetos explícitos de $U_{\mathrm{ops}}$ y $U_{\mathrm{market}}$ son disjuntos, pero se presenta `optimize → expand` como prueba de su solapamiento sin construir las restricciones que la hacen visible desde ambos contextos.
- **Hipótesis implícitas (pp. 371, 387–389):** (J3) requiere denominador no nulo; los índices con división por $|E|$ o máximo sobre $E$ no especifican la convención para ausencia de solapamientos. En Teorema 23 la prueba controla explícitamente el promedio de las pérdidas restringidas; la identificación con $\mathcal L(\bar s)$ queda implícita.
