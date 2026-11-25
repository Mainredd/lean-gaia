---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Information Regimes in Geometric Transformers"
parte: "III — Geometric and Kan Extension Transformers"
paginas: "127–136"
estado: "extracción asistida; sin revisión del tesista"
---

# Information Regimes in Geometric Transformers

> Fuente: Mahadevan, *Categories for AGI*, pp. 127–136. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Separa clase arquitectónica, régimen de información y flujo de gradientes. Audita todos los caminos que llegan a cada logit para decidir si la evaluación respeta el presupuesto autorregresivo. Aplica el criterio a variantes Transformer y GT-Lite, y establece qué debe verificarse antes de interpretar una rama predictiva en términos de Kan extensions.

## Estructura

- *Information Regimes as Typed Provenance* (pp. 127–128); *A Kan-Style Analogy—and Its Limit* (p. 128); *The Geometric Transformer* (pp. 128–129).
- *Categorical Interpretation of Auxiliary Channels* (pp. 130–131); *Language-Model Instantiation* y *Revised LM Interpretation* (p. 132; estándar de reporte y Fig. 23, p. 133).
- *WikiText-103 and WikiText-2 Results by Regime* (pp. 133–135; incluye PTB); *Interpretation and Scope* (pp. 135–136); *Suggested Reading* (p. 136).

## Definiciones

**(sin número, pp. 127, 130) — strict causality y typed provenance.** Para la posición objetivo $t$, $\mathcal C_{\le t}$ es la subcategoría tipada del grafo de cómputo realizado generada por $x_0,\ldots,x_t$, los parámetros y las operaciones registradas como disponibles en inferencia. Un logit es estrictamente causal si todos los caminos que entran en él quedan en $\mathcal C_{\le t}$. En la notación de p. 130, $P_t$ es el subgrafo de cómputos registrados cuyos índices de origen son $\le t$; el cono de procedencia retrospectivo de $\hat y_t$ debe quedar en $P_t$.

**(sin número, p. 127) — regímenes C, E y A.** C: cómputo de prefijo, sin *predictive side carrier*. E: *endogenous self-conditioning* cuyo *carrier* se calcula íntegramente dentro de $\mathcal C_{\le t}$. A: cómputo aumentado con al menos un camino desde un objeto de índice futuro o que revela el objetivo. C y E comparten presupuesto autorregresivo, pero no arquitectura.

**Def. 42 (p. 130) — Admissible Causal Augmentation.** Sea $\alpha_t:A_t\to H_t$ el mapa auxiliar que llega al estado del decoder en $t$. Es causal admisible si y solo si su procedencia realizada queda en $P_t$. Equivalentemente, para el programa tensorial registrado existe un objeto $G_t$ derivado del prefijo y mapas $A_t\to G_t\to H_t$, con $G_t$ construido solo a partir de entradas y operaciones disponibles en índices $\le t$.

**Def. 43 (p. 130) — Future-Informative Augmentation.** Un mapa auxiliar $\alpha_t$ es *future-informative* si su procedencia realizada incluye una entrada de índice $>t$ u otro *carrier* que revela el objetivo bajo el protocolo de evaluación.

**(sin número, p. 135) — leakage-exploitation index.** Con la mejor PPL registrada en C/E y el mejor control futuro en A, el índice descriptivo es

$$
\mathrm{leakage\_proximity}=\frac{\mathrm{PPL}_{\mathrm{C/E\ best}}-\mathrm{PPL}_{\mathrm{pred\_next}}}{\mathrm{PPL}_{\mathrm{C/E\ best}}-\mathrm{PPL}_{\mathrm{A\ best}}}.
$$

## Resultados

**(sin número, p. 128) — límite de la analogía con right Kan extension.** Si $\mathcal I$ tiene flechas $i\to j$ para $i\le j$ y $\iota_t:\mathcal I_{\le t}\hookrightarrow\mathcal I_{\le t+1}$ es la inclusión, la *comma category* $(t+1\downarrow\iota_t)$ está vacía. En $\mathbf{Vect}$ la extensión de Kan derecha en $t+1$ da el objeto cero terminal, no una predicción aprendida.

**Prueba en el libro:** esbozo. Señala que la categoría de indexación está vacía para esa orientación y da el valor del límite vacío en $\mathbf{Vect}$.

## Construcciones y ejemplos clave

- **Diagrama realizado (pp. 130–131, Fig. 22).** El programa base es un DAG tipado y la factorización $(X_0,\ldots,X_t)\longrightarrow H_t\longrightarrow\hat y_t$ ocurre dentro de $P_t$. El canal admisible se representa mediante una factorización de $\alpha_t$ por el objeto de prefijo $G_t$, rotulada $\alpha_t=\gamma_t\circ\beta_t$; en el canal futuro aparece $X_{t+1}\to A_t\xrightarrow{\alpha_t}H_t$. La cadena dibujada para el caso base es esquemática, no el grafo de atención enmascarada.
- **GT-Lite y predictive carriers (pp. 128–129, 132).** Las posiciones $1,\ldots,L$ son 0-simplices y los pares adyacentes $(i,i+1)$ son 1-simplices. El operador global es *causal self-attention*; el local, una *depthwise Conv1D* con padding izquierdo o simétrico. Se predice una distribución, se la lleva al espacio de *embeddings* y se aplica el mixer registrado. La fuente escribe

$$
\tilde u_s\in\{h_s,\operatorname{detach}(p_sE),\operatorname{detach}(p_{s-1}E)\},\qquad p_s=\operatorname{softmax}(W_{\mathrm{out}}h_s/\tau).
$$

- **Clasificación de implementaciones (pp. 128, 131–133, Figs. 21–23).** C: `transformer_causal` sin canal auxiliar y `gt_causal` con mixer de padding izquierdo. E: `gt_pred_prev_causal_detach` con predicción desplazada y padding izquierdo. A: `gt_noncausal` con mezcla simétrica, `transformer_future_hint` con un camino futuro explícito y `gt_pred_next_detach` con predicciones del mismo índice y convolución simétrica de kernel 3. En esta última, el update en $t$ lee el *carrier* de $t+1$, calculado desde un estado que contiene $x_{t+1}$ por *teacher forcing*. Un *carrier* predictivo del mismo índice seguido solo de mezcla causal quedaría en E.

## Afirmaciones programáticas y evidencia empírica

**Programa (pp. 128, 133, 136).** Una construcción de Kan no trivial requeriría una categoría de observaciones más rica, varianza invertida o datos adicionales de extensión. Para clasificar una corrida hay que registrar régimen, `geo_causal`, fuente del *carrier*, desplazamiento, alineación del objetivo y uso de `detach`.

**Evidencia (tablas 4, 5 y 8, pp. 133–135).** PPL de test, una corrida por variante, $L=2$, ancho 256:

| Variante | Régimen | WikiText-2 | PTB | WikiText-103 |
| --- | --- | ---: | ---: | ---: |
| `transformer_causal` | C | 163.530 | 124.793 | 232.674 |
| `gt_causal` | C | 160.193 | 128.364 | 215.384 |
| `gt_pred_prev_causal_detach` | E | 160.406 | 124.487 | 223.917 |
| `transformer_future_hint` | A | 2.010 | 1.384 | 2.825 |
| `gt_pred_next_detach` | A | 1.696 | 1.054 | 8.748 |
| `gt_noncausal` | A | 1.051 | 1.050 | 1.267 |

Con ancho 64, `gt_pred_next_detach` da PPL de test 16.567 en PTB y 44.050 en WikiText-2, entre los modelos C/E y los controles A directos (tabla 6, p. 134). El índice para PTB y WikiText-2 es 1.000 y 0.996 con ancho 256, frente a 0.925 y 0.851 con ancho 64 (tabla 7, p. 135). La Fig. 24 muestra en WikiText-103 que `gt_pred_next_detach` se separa tarde de C/E y se acerca a A; el autor lo interpreta como aprovechamiento progresivo de la fuga, no como evidencia de *causal self-conditioning*.

## Cautelas del propio autor

- `detach` cambia qué recibe derivadas, no qué información consume el *forward*. La máscara de atención no garantiza causalidad del modelo completo; importa la procedencia realizada y la alineación entre entrenamiento y evaluación, no una factorización conjuntista abstracta (pp. 127–130).
- El Transformer ordinario no es literalmente un funtor desde el poset delgado de índices, y la factorización de dependencias no implica colímite ni propiedad universal. *Kan-style* es una interpretación de diseño hasta especificar categoría de indexación, funtores y propiedad universal (pp. 127–130, 136).
- No se ensayan bloques GT-Full ni GT-MoE. Las PPL de A bajo *teacher forcing* diagnostican fuga, no rendimiento autorregresivo; las diferencias pequeñas entre C y E no son robustas sin semillas emparejadas e incertidumbre. El índice no mide calidad y no tiene por qué quedar en $[0,1]$ fuera del orden observado (pp. 132–136).

## Referencias a trabajos previos

Vaswani et al. (2017) para el Transformer base; Xiong et al. (2020) y Kim et al. (2025) para normalización y caminos de información; Khandelwal et al. (2020) para la comparación con contexto aumentado por recuperación (p. 136).

## Observaciones de extracción

- **POSIBLE ERROR de tipos (p. 131, Fig. 22b):** la flecha dibujada $\beta_t$ sale de $A_t$ hacia $X_t$, mientras que $\gamma_t$ sale de $G_t$ hacia $H_t$. Así dibujadas, $\gamma_t$ y $\beta_t$ no componen directamente como dice el pie; la Def. 42 de p. 130 sí escribe el camino $A_t\to G_t\to H_t$.
