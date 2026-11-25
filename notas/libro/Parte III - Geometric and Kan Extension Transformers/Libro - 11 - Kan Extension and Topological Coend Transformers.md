---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Kan Extension and Topological Coend Transformers"
parte: "III — Geometric and Kan Extension Transformers"
paginas: "137–175"
estado: "extracción asistida; sin revisión del tesista"
---

# Kan Extension and Topological Coend Transformers

> Fuente: Mahadevan, *Categories for AGI*, pp. 137–175. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Continúa el capítulo sobre Geometric Transformers (GT) y plantea la contextualización como extensión de representaciones locales sobre vecindades estructuradas.  
Kan Extension Transformers (KET) usan incidencia simplicial; Topological Coend Transformers (TopoCoend) usan vecindades métricas aprendidas.  
El capítulo distingue las construcciones universales de sus análogos neuronales y separa la validez autorregresiva del flujo de gradientes.

## Estructura

- Introducción sin título, pp. 137–138; *Background*, pp. 139–143.
- *Kan Extensions as Universal Structured Extension*, pp. 143–149; *Neighborhood Systems and Kan-Style Aggregation*, pp. 149–153.
- *Causality and Information Regimes*, pp. 153–155; *Model Instantiations*, pp. 155–157; *Predict–Detach as Paired Operational Semantics*, pp. 157–161.
- *Datasets, Protocol, and Experimental Setup*, pp. 161–163; *Learning Dynamics*, pp. 163–166; *Main Results*, pp. 166–168; *Discussion of the Experimental Findings*, pp. 168–169.
- *Limitations and Future Directions*, pp. 169–170; *Conclusion*, pp. 170–171; *Additional Details*, pp. 171–174; *Summary*, p. 174; *Suggested Reading*, p. 175.

## Definiciones

**Def. 44 (pp. 144–145) — Left and right Kan extensions.** Sean $F:\mathcal C\to\mathcal E$ y $K:\mathcal C\to\mathcal D$ funtores. La *left Kan extension* es un funtor $\operatorname{Lan}_K F:\mathcal D\to\mathcal E$ con una transformación natural $\eta:F\Rightarrow(\operatorname{Lan}_K F)\circ K$. Para todo funtor $G:\mathcal D\to\mathcal E$ y toda transformación natural $\gamma:F\Rightarrow G\circ K$, existe una única transformación natural $\alpha:\operatorname{Lan}_K F\Rightarrow G$ tal que $\gamma=(\alpha K)\circ\eta$. Dualmente, la *right Kan extension* es un funtor $\operatorname{Ran}_K F:\mathcal D\to\mathcal E$ con $\epsilon:(\operatorname{Ran}_K F)\circ K\Rightarrow F$: para todo $G:\mathcal D\to\mathcal E$ y $\gamma:G\circ K\Rightarrow F$ existe una única $\alpha:G\Rightarrow\operatorname{Ran}_K F$ tal que $\gamma=\epsilon\circ(\alpha K)$.

**(sin número, p. 145) — Comma categories.** Los objetos de $(K\downarrow d)$ son flechas $Kc\to d$ en $\mathcal D$; los morfismos son triángulos conmutativos inducidos por morfismos de $\mathcal C$. La categoría dual $(d\downarrow K)$ tiene por objetos las flechas $d\to Kc$.

**(sin número, pp. 146–147) — Coend y end (descripción informal).** El coend $\int^c H(c,c)$ reúne contribuciones e identifica las que resultan equivalentes por los morfismos de la categoría índice; el end de (5) expresa compatibilidad con todas las restricciones. No se dan definiciones universales de end y coend en este tramo.

**(sin número, pp. 141, 153–155) — Information regimes.** *Strict causal*: la actualización en $t$ solo depende de $x_{\le t}$. *Gold noncausal*: usa estados futuros calculados con tokens verdaderos bajo *teacher forcing*. *Predict–and–detach*: usa portadores predictivos separados del gradiente; solo es causal si se cumple la condición relativa al destino.

**(sin número, pp. 154–155, 173) — Predictive embedding.** Dados logits causales $\ell_t=W_o h_t$, matriz de embeddings $E$ y temperatura $T$, $\hat e_t=\operatorname{detach}\bigl(\operatorname{softmax}(\ell_t/T)\,E\bigr)$, ecuaciones (13) y (17).

**(sin número, p. 158) — Paired semantics.** A la acción *forward* $f:X\to Y$ se le asocia la acción *backward* de diferenciación en modo reverso sobre cotangentes o gradientes $f^*:\partial Y\to\partial X$; se registra el par $f\mapsto(f,f^*)$.

**Def. 45 (p. 158) — Paired stop-gradient semantics.** Para un operador de semántica pareada $(f,f^*)$, $\square(f,f^*):=(f,0)$. Deja fija la aplicación *forward* y reemplaza la *backward* por el morfismo cero.

**(sin número, pp. 158–159) — Predict–detach pair.** $\operatorname{Pred}:H\to E$ lleva estados ocultos al espacio de embeddings mediante $\operatorname{Pred}(h)=\operatorname{softmax}(Wh/T)\,E$. Su semántica separada es $\operatorname{PredDetach}=\square(\operatorname{Pred},\operatorname{Pred}^*)$.

## Resultados

**(sin número, pp. 145–146) — Pointwise formulas: colimits and limits.** Con las categorías coma de arriba y cuando existen los (co)límites pertinentes:

$$
(\operatorname{Lan}_K F)(d)\cong\operatorname*{colim}_{(K\downarrow d)} F\qquad (2),\qquad
(\operatorname{Ran}_K F)(d)\cong\lim_{(d\downarrow K)} F\qquad (3).
$$

**Prueba en el libro:** ausente; se explica qué contribuciones y restricciones indexa cada categoría coma.

**(sin número, p. 147) — Enriched pointwise formulas.** En el contexto enriquecido, las expresiones para las extensiones puntuales son:

$$
(\operatorname{Lan}_K F)(d)\cong\int^{c\in\mathcal C}\mathcal D(Kc,d)\otimes F(c)\qquad (4),
$$
$$
(\operatorname{Ran}_K F)(d)\cong\int_{c\in\mathcal C}[\mathcal D(d,Kc),F(c)]\qquad (5).
$$

En (4), $\mathcal D(Kc,d)$ es el *enriched hom-object* y $\otimes$ es el *tensoring* de la categoría de valores sobre la categoría de enriquecimiento.  
**Prueba en el libro:** ausente; (5) se presenta por dualidad, sin desarrollo. Las referencias de pp. 174–175 son generales.

**Proposición 1 (p. 154) — Future-token leakage.** Si estados ocultos de posiciones futuras, construidos bajo *teacher forcing* con los tokens verdaderos, contribuyen de manera no causal a la actualización en $t$, el modelo puede reducir la perplejidad explotando directamente información de los tokens futuros verdaderos.  
**Prueba en el libro:** esbozo. Como $h_s$ es función de $x_{\le s}$, para $s>t$ queda abierto un canal de información futura hacia los logits en $t$. Que la optimización lo aproveche es empírico.

**Proposición 2 (p. 155) — Target-relative autoregressive criterion.** En una actualización con destino $t$, si cada portador $c_{s\to t}$ consumido es medible respecto de $\sigma(x_{\le t})$ y el resto de la actualización es causal, la representación resultante en $t$ es función únicamente del prefijo del destino.  
**Prueba en el libro:** esbozo. La composición conserva la medibilidad; por lo tanto, la representación y sus logits siguen siendo medibles respecto del prefijo. El argumento no usa `detach()`.

## Construcciones y ejemplos clave

- **Diagrama de Kan (p. 145):** $\mathcal C\xrightarrow{F}\mathcal E$, $\mathcal C\xrightarrow{K}\mathcal D$ y dos flechas $\mathcal D\to\mathcal E$, rotuladas $\operatorname{Lan}_K F$ y $G$. La unidad $\eta$ tiene el tipo explicitado en la Def. 44.
- **Interpolation y completion (p. 146):** dados $f(x_i)=y_i$, el peso estructural $W(i,x)$ permite el esquema $(\operatorname{Lan}_W F)(x)\approx\sum_i W(i,x)F(i)$. Para completar datos, un límite sirve como comparación exacta cuando se conocen el diagrama y las compatibilidades; el *denoising* aproximado necesita estructura estadística adicional.
- **Backbone y GT (pp. 140, 155–157):** el backbone usa *masked self-attention* y capas *feedforward*; $h_t=f_\theta(x_{\le t})$. GT agrega una rama local de convolución o *message passing*: $h\mapsto\operatorname{LN}(h+\operatorname{Attn}(h)+g(h))$.
- **(sin número, pp. 149–152) — Neighborhood systems.** Los destinos son $\mathcal T=\{0,\ldots,S-1\}$; el objetivo categórico es un funtor $X:\mathcal N\to\mathbf{Vect}$, con espacios y mapas lineales de restricción o transporte. La implementación asigna tensores a objetos. El patrón común (6) es

$$
h'_t\approx\int^{\sigma\in\mathcal N}W(t,\sigma)\otimes X(\sigma)\approx\sum_{\sigma\in\mathcal N}w(t,\sigma)V(\sigma).
$$

- **Figura 25 (p. 150):** la cadena $t_1\to t_2\to t_3\to t_4$ esquematiza las vecindades de tokens; TopoCoend agrega arcos por proximidad latente; en KET los objetos fuente incluyen además aristas, caras o motivos.
- **(sin número, pp. 151, 156) — TopoCoend.** Proyecta estados ocultos o portadores separados del gradiente con $z_t=\pi(v_t)$; construye $\mathcal N_{\mathrm{topo}}$ mediante *weighted $k$-nearest neighbors* y actualiza $h'_t=h_t+\sum_s w_{\mathrm{topo}}(t,s)V_s$, ecuación (7).
- **(sin número, pp. 151–152, 156) — KET.** En $\mathcal N_{\mathrm{simp}}$ hay tokens (0-símplices), aristas adyacentes (1-símplices) y, opcionalmente, caras o motivos mayores. El esquema (8) es $h'_t=h_t+\sum_{\sigma\in\mathcal N_{\mathrm{simp}}}w_{\mathrm{simp}}(t,\sigma)V(\sigma)$. *Quadratic KET* usa $w(t,\sigma)=\operatorname{softmax}(Q_t^\top K_\sigma)$ sobre los símplices admisibles, (9) y (14); la máscara causal exige $\max(\sigma)\le t$, además de valores y pesos construidos desde el prefijo. *Incidence-restricted KET* usa $h'_t\approx h_t+\sum_{\sigma\ni t}\phi(V(\sigma))$, (10). Con aristas, $e_t=\psi([v_{t-1},v_t])$, (11); la actualización es $h'_t=h_t+\phi(e_t)$, (12) y (15), o $h'_t=h_t+\phi(e_t)+\phi(e_{t+1})$ en incidencia no causal, (16).
- **Diagrama de predict–detach (p. 160):** las flechas verticales no rotuladas van de $H,E$ a $\partial H,\partial E$, respectivamente. En ambos esquemas la acción *forward* va de $H$ a $E$; la flecha inversa en la fila inferior, de $\partial E$ a $\partial H$, pasa de $\operatorname{Pred}^*$ a $0$.
- **Algoritmos 11–12 (pp. 172–173):** el 11 construye claves $K_\sigma=W_K V(\sigma)$ y consultas $Q_t=W_Qh_t$; agrega en $\mathcal I_t$ mediante *softmax* y devuelve $\operatorname{LN}(h_t+\operatorname{MLP}(m_t))$. Costo de interacción $O(S|\mathcal I|)$: cuadrático si la lista es lineal en $S$. El 12 agrega solo las aristas incidentes disponibles (la posterior solo en régimen no causal), parte de $m_t=0$ y devuelve $\operatorname{LN}(h_t+m_t)$; costo $O(S)$ con aristas adyacentes.

## Afirmaciones programáticas y evidencia empírica

**Programa (pp. 169–174).** Conjetura que operadores de contextualización naturales, locales y que preservan colímites podrían factorizar por *weighted left Kan extensions*, con un esquema dual para refinamiento. Propone categorías fuente más ricas, agregación dispersa, un TopoCoend corregido y variantes de *self-conditioning* con portadores generados secuencialmente o recalculados desde cada prefijo. La relación de *right Kan extensions* con difusión o *denoising* queda abierta.

**Experimentos (pp. 161–169, 173–174).** Penn Treebank (PTB), WikiText-2 (WT2) y WikiText-103 (WT103), tokenización por palabras, 2 capas, dimensión 256, 4 cabezas, contexto 128, AdamW, 5000 iteraciones. Una corrida por configuración; las tablas principales usan Blackwell. Las Figs. 26–28 muestran pérdida y perplejidad de validación. La tabla 9 (p. 167) da **PPL de test / iteraciones por segundo**:

| Modelo | PTB | WT2 | WT103 |
|---|---:|---:|---:|
| AR-Base | 126.32 / 34.31 | 163.70 / 7.51 | 232.52 / 0.78 |
| GT-CausalGeom | 127.06 / 31.86 | 158.05 / 7.11 | 215.69 / 0.78 |
| Kan-Quad-C | 130.39 / 15.25 | 155.27 / 4.00 | 210.30 / 0.57 |
| TopoCoend-C† (diagnóstico) | 129.65 / 21.86 | 160.29 / 4.81 | 218.13 / 0.59 |
| Kan-Inc-C | 135.86 / 26.14 | 160.79 / 5.19 | 213.76 / 0.59 |

AR-Base obtiene el mejor valor causal registrado en PTB; Kan-Quad-C, en WT2 y WT103. Kan-Inc-C ofrece mayor rendimiento en iteraciones por segundo que Kan-Quad-C en las tres corridas. La tabla 10 (p. 167) reporta PPL de test **no autorregresiva**, en orden PTB / WT2 / WT103: Kan-Quad-A(P) 4.28 / 54.24 / 51.89; Kan-Inc-A(P) 6.53 / 18.29 / 47.17; TopoCoend-A(P) 128.85 / 152.71 / 206.33. El control *gold noncausal* se acerca a 1 (p. 168). El costo relativo del *pooling* global es mayor en Apple MPS que en Blackwell en las configuraciones registradas (pp. 168, 174).

## Cautelas del propio autor

- **Universalidad y categorías (pp. 137–138, 147–153, 157, 170–174):** pesos neuronales y *softmax* no prueban representabilidad, composición, funtorialidad, naturalidad ni las identificaciones del coend. Un grafo aprendido no es por sí solo una categoría. Comparar GT con KET no demuestra inclusión de clases de funciones ni una cota de aproximación.
- **«Topological» (p. 151):** el nombre no implica invarianza topológica, continuidad bajo cambios de coordenadas ni construcción de un *fuzzy simplicial set* al estilo UMAP.
- **Forward vs. backward (pp. 155, 157–161, 173):** `detach()` anula una ruta de gradiente, no la información que circula por ella ni la necesidad de verificar la procedencia relativa al destino. No se demuestra que sea una modalidad categórica ni se identifica A(P) con un segundo pase autorregresivo válido. La auditoría exige revisar dependencias, igualar protocolos, perturbar entradas futuras con prefijo fijo y evaluar generación libre; barajar objetivos no certifica causalidad.
- **Frontera de TopoCoend-C† y alcance empírico (pp. 162, 164–170):** en $t=0$ no hay vecinos admisibles si se excluye el propio token; la máscara con valor finito seguida de *top-k* y *softmax* asigna masa a valores futuros. Hay que devolver mensaje cero o preservar el residual y repetir la comparación. Una corrida por configuración no prueba un efecto poblacional ni una ley de escalamiento.

## Referencias a trabajos previos

- Leviathan, Kalman y Matias (2025), *Prompt Repetition Improves Non-Reasoning LLMs*: nota 17 (p. 139), comparación operativa (pp. 143, 155) y lectura sugerida (p. 175).
- Kan (1958), artículo original (p. 175); Mac Lane (1971) y Riehl (2017), referencias generales sobre extensiones de Kan, (co)límites y coends (nota 18, p. 174; p. 175); van Belle (2024), extensiones de Kan en probabilidad (p. 175).
- El autor remite a su trabajo previo sobre Geometric Transformers y al capítulo anterior sin una cita local individualizada (pp. 139, 141). No hay cita explícita a GAIA 2024.

## Observaciones de extracción

- El tramo contiene dos definiciones numeradas (44–45) y dos proposiciones numeradas (1–2), ambas con esbozo. No hay teoremas, lemas, corolarios ni ejemplos numerados; tampoco se presenta la realización geométrica. El uso de símplices es de incidencia: no se definen conjuntos simpliciales con operadores de cara y degeneración.
- **POSIBLE ERROR de tipos/notación (p. 145):** el dibujo sitúa $\eta$ en el sector de las dos flechas $\mathcal D\to\mathcal E$, sin mostrar inequívocamente el tipo $F\Rightarrow(\operatorname{Lan}_K F)\circ K$ que sí da la Def. 44. En (2)–(3) se deja implícita la precomposición de $F$ con la proyección de la categoría coma a $\mathcal C$.
- **Omisión de datos (pp. 146–150):** $\operatorname{Lan}_W F$ se escribe para un peso $W$ sin identificarlo con un funtor del tipo de $K$ en la Def. 44; el ejemplo lleva $\approx$. En (5) no se explicitan el cotensor ni sus condiciones de existencia. En (6) no se dan los mapas de $W$ ni el bifuntor que sustentarían el coend; la fórmula se presenta como objetivo, no como construcción certificada.
- **Sobrecarga de notación (pp. 155, 158–160):** $E$ denota tanto la matriz de embeddings como el espacio codominio de $\operatorname{Pred}$; para los logits se usa $W_o$ en (13)/(17), mientras la fórmula de $\operatorname{Pred}$ usa $W$.
