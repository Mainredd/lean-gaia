---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Building Agentic Systems using Kan Extension Transformers"
parte: "IV — Categorical Models of Causality"
paginas: "243–256"
estado: "extracción asistida; sin revisión del tesista"
---

# Building Agentic Systems using Kan Extension Transformers

> Fuente: Mahadevan, *Categories for AGI*, pp. 243–256. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

El capítulo reemplaza las afirmaciones de influencia entre variables por fragmentos de planes operativos extraídos de informes 10-K.  
BASKET extrae órdenes parciales, PLAN-KET representa y repara fragmentos, y ROCKET reordena candidatos con una recompensa financiera retrospectiva.  
La discusión enlaza este modelo de planes con las extensiones de Kan y prepara el paso de una geometría global a *Topos Causal Models*.

## Estructura

- *Operational Plans as String Diagrams* — pp. 243–244.
- *BASKET: Extracting Operational Plans from 10-K Filings* — pp. 244–247: *The Learned Action Vocabulary* y *Company-Year Plan Graphs* (p. 246).
- *Kan Extension Interpretation* — pp. 247–248.
- *ROCKET: Financially Grounded Plan Selection* — pp. 249–253: *Outcome Alignment* (p. 250), *Representative Edits* (p. 251), *Aggregate Plans Before and After ROCKET* (p. 252), *Emergent canonical workflow* (p. 253).
- *From Workflow Extraction to Agentic Corporate Geometry* — pp. 253–254: *ROCKET as Normalization* y *Stochastic Interpretation* (p. 253).
- *From Corporate Geometry to Topos Causal Models* — pp. 254–256: *The Limitation of a Single Global Causal State Space*, *From Global Geometry to Contextual Causal Semantics* y *Conceptual Continuity* (p. 255), *Outlook* y *Suggested Reading* (p. 256).

## Definiciones

**(sin número, pp. 243–245) — Operational plan.** $\Pi=(A,\preceq)$, con $A$ el conjunto finito de instancias de acciones y $a\preceq b$ la precedencia de $a$ respecto de $b$. Una cadena que linealiza el plan es una extensión lineal del orden parcial, no el plan mismo. BASKET usa DAG finitos con el orden inducido; acciones incomparables pueden aparecer en paralelo. En el modelo de *string diagrams*, $\mathcal P$ es una categoría monoidal simétrica de planes, las acciones son morfismos, la composición secuencial se dibuja horizontalmente y $\otimes$ indica suboperaciones independientes o paralelas.

**(sin número, p. 247) — Left Kan extension y right Kan extension de la representación de fragmentos.** Sea $i:\mathcal O\hookrightarrow\mathcal P$ la inclusión de fragmentos observados en los planes completos, y $F:\mathcal O\to\mathbf{Vect}$ el funtor de embeddings de fragmentos. Una vez especificados categorías, funtores y los límites o colímites requeridos, se dan las fórmulas puntuales para $p\in\mathcal P$:
$$
(\operatorname{Lan}_i F)(p)=\operatorname*{colim}_{(i\downarrow p)} F,\qquad
(\operatorname{Ran}_i F)(p)=\lim_{(p\downarrow i)} F.
$$
La categoría $(i\downarrow p)$ organiza las formas en que los fragmentos observados se mapean hacia $p$, para ensamblar el plan. La categoría $(p\downarrow i)$ organiza las formas en que $p$ se mapea hacia fragmentos observados, imponiendo compatibilidad con etapas posteriores. La primera señal es constructiva; la segunda está guiada por el objetivo.

**(sin número, p. 249) — ROCKET selection rule.** Para un plan base $p_0$ extraído para la firma $C$ y el año $y$, se consideran ediciones $p\in\mathcal N(p_0)$ y se selecciona
$$
p^\star(C,y)=\arg\max_{p\in\mathcal N(p_0)} R(p;C,y),
$$
con $R$ definida a partir de resultados financieros observados.

## Construcciones y ejemplos clave

- **Plan agregado (p. 244, fig. 37).** `price` y `expand` alimentan `optimize`. Este alcanza `realize_revenue` directamente o pasando por `market` o `hedge`; también se dibuja un arco directo desde `price` hacia `realize_revenue`, y `innovate` queda aislado en la figura. `forecast` sigue a `realize_revenue`. La figura muestra precedencias, bifurcaciones y uniones. En el ejemplo $(\texttt{digitize}\otimes\texttt{optimize})\to\texttt{expand}\to\texttt{realize\_revenue}$, las dos primeras acciones son paralelas (p. 245).
- **BASKET y PLAN-KET (pp. 244–248).** BASKET lee párrafos de los 10-K con su sección, extrae DAG de acciones normalizadas, reúne los fragmentos por firma y año en $P(C,y)$ y mina *macro-skills* recurrentes, como `optimize → realize_revenue`. PLAN-KET usa bloques para entrenamiento de reparación y embebe el grafo anual como $Z(C,y)=\Phi_{\mathrm{PLAN\text{-}KET}}(P(C,y))$. Para cada nodo $v$, fusiona la representación local, un canal de ensamblaje por predecesores y otro de restricciones por sucesores:
  $$
  z_v^{\mathrm{Lan}}\approx(\operatorname{Lan}_i F)(v),\quad z_v^{\mathrm{Ran}}\approx(\operatorname{Ran}_i F)(v),\qquad h_v=\operatorname{Fuse}(z_v^{\mathrm{local}},z_v^{\mathrm{Lan}},z_v^{\mathrm{Ran}}).
  $$
- **Completar o reordenar (p. 248).** En `optimize → ? → realize_revenue`, el prefijo sugiere `expand`, `market`, `distribute`; el destino acepta `expand`, `market`, `price`. Coinciden `expand` y `market`. El libro usa el ejemplo para explicar la complementariedad de los canales al proponer pasos faltantes o reparar un orden inválido.
- **Reranking financiero (pp. 249–253).** Se puntúan crecimiento de ingresos, margen operativo, margen de flujo de caja libre, retorno sobre activos y deuda sobre activos, principalmente al año siguiente; la recompensa se interpola con PLAN-KET con peso $\lambda=0.20$. Predominan `macro_completion`, `macro_merge`, `local_insert` y `local_merge`. Para Microsoft 2017 y Adobe 2018 se inserta `realize_revenue` entre `optimize` y `forecast`. En los agregados cambia sobre todo la incomparabilidad, no el número de nodos.

## Afirmaciones programáticas y evidencia empírica

**Programa.** El libro interpreta a ROCKET como normalización aprendida $\mathcal P\to\mathcal P_{\mathrm{normal}}$, donde la subcategoría de destino reúne planes completos respecto de la realización de valor y composicionalmente coherentes. Si los planes se ven como morfismos estocásticos, $P(C,y):X(C,y)\to X(C,y+1)$ representa una transición probabilística entre estados operativos y ROCKET se interpreta como selección por recompensa esperada (p. 253). La hipótesis de un único $\mathbf{CausalState}$ global motiva pasar a modelos causales locales contextualizados, con trayectorias como secciones locales candidatas (pp. 254–256).

**Evidencia reportada.** La corrida BASKET del 18 de marzo usa 599 artefactos 10-K, extrae 56.498 workflows con 140.903 acciones y entrena PLAN-KET con 27.907 bloques (22.325 de entrenamiento, 5.582 de validación); vocabulario de 17 acciones, 128 *macro-skills*, mejor pérdida de validación 0.08098 (tabla 21: 0.081, pp. 245–246). La corrida financiera del 19 de marzo usa otro corpus: 56.698 planes y 588 firma-años alineados. Edita 13.083 planes (23,1%); la ganancia media en su propio score es +0.0073 general y +0.0316 en los editados (pp. 249–250, tabla 22). Para 24 firmas, las etiquetas `more_consistent`/`suggestive`/`inconclusive` pasan de 6/2/16 a 5/4/15; 3M (+2.589) y Boeing (−2.321) ilustran signos contrapuestos de alineamiento (pp. 250–251, tabla 23). El patrón `efficiency → growth → deployment → value` es una regularidad candidata, no validada independientemente (p. 253).

## Cautelas del propio autor

- Un DAG con ramas no establece los axiomas de coherencia monoidal. PLAN-KET usa un sustituto neuronal: no calcula extensiones de Kan ni verifica su propiedad universal (pp. 245, 248).
- Sin baseline comparable, la pérdida describe optimización en validación, no exactitud ni ejecutabilidad. Los dos corpus no son intercambiables; el aumento de la recompensa con que se elige el plan no es validación fuera de muestra, pronóstico independiente ni efecto causal. Las ediciones plausibles no prueban que el plan fuera el real (pp. 245–246, 249, 251, 253).
- Un espacio global puede borrar distinciones causales locales entre firmas, épocas y fuentes (p. 255).

## Referencias a trabajos previos

- Mac Lane (1971), Riehl (2017) y Kan (1958), extensiones de Kan; Littman et al. (2001) y Singh et al. (2004), *predictive-state representations*; Witsenhausen (1975), decisión con información distribuida (p. 256).
- Mahadevan (2026h), PROMETHEUS, y (2026g), ODYSSEY (p. 256).

## Observaciones de extracción

- **DUDA de tipado (pp. 244–245, 247–248, 253).** La notación puntual abrevia los diagramas indexados por las categorías coma: $F$ tiene dominio $\mathcal O$, no $(i\downarrow p)$ ni $(p\downarrow i)$; en cada límite o colímite debe entenderse la proyección correspondiente hacia $\mathcal O$. El texto también usa $\mathcal P$ para la categoría monoidal de planes, llama morfismos a las acciones y luego evalúa las extensiones en «un nodo o subdiagrama» $p$, sin especificar cuáles son los objetos y flechas en esa aplicación. No se verifican identidades ni composición para la normalización de ROCKET.
- **DUDA sobre la evidencia (p. 255).** La frase que atribuye comparaciones más estables al denoising temporal es más fuerte que el resultado del holdout del capítulo anterior (pp. 239, 242): allí no se establece ventaja de los modelos probados sobre sus baselines.
