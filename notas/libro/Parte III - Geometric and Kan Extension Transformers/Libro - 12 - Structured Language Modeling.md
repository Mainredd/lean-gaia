---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Structured Language Modeling"
parte: "III — Geometric and Kan Extension Transformers"
paginas: "177–181"
estado: "extracción asistida; sin revisión del tesista"
---

# Structured Language Modeling

> Fuente: Mahadevan, *Categories for AGI*, pp. 177–181. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Contrasta *multi-offset prediction* con *conditional reconstruction* de un bloque futuro. La diferencia es qué información llega a la cabeza, no solo qué arquitectura se usa. Documenta dos algoritmos y un conjunto de resultados, y especifica qué faltaría para ensayar una completación estructurada.

## Estructura

- Two Tasks, Not One Leaderboard (p. 177).
- The Product Target and Its Factorized Realization (pp. 177–178).
- The Implemented Corruption Channel (p. 178).
- Categorical Interpretation: What Is Established (p. 179).
- Algorithms Realized by the Code (pp. 179–180).
- Experimental Snapshot (pp. 180–181).
- A Fair Completion Benchmark; Conclusion; Suggested Reading (p. 181).

## Definiciones

**(sin número, p. 177) — Multi-offset prediction y conditional reconstruction.** Con $y_t=(x_{t+1},\ldots,x_{t+B})$, la primera tarea es $x_{\le t}\mapsto(x_{t+1},\ldots,x_{t+B})$ (18). La segunda es $(x_{\le t},\widetilde y_t,r)\mapsto(x_{t+1},\ldots,x_{t+B})$ (19), con $\widetilde y_t$ copia corrompida del objetivo y $r$ el nivel de corrupción.

**(sin número, pp. 177–178) — Product target y factorización.** Para un vocabulario finito $\Sigma$, las etiquetas son tuplas: $C_t\to\Sigma^B$. El modelo produce marginales $q_{\theta,j}(\cdot\mid x_{\le t})=\operatorname{softmax}(g_\theta(h_t+o_j))$, $j=1,\ldots,B$, con estado causal $h_t$, *offset embedding* $o_j$ y cabeza compartida. La verosimilitud es $q_\theta(y_t\mid x_{\le t})=\prod_{j=1}^B q_{\theta,j}(x_{t+j}\mid x_{\le t})$. La salida tiene $B|\Sigma|$ logits, no $|\Sigma|^B$.

**(sin número, p. 178) — Corruption channel.** En entrenamiento se toma $r$ uniforme en $\{1,\ldots,8\}$ por elemento del lote; cada objetivo válido se enmascara de forma independiente dado $r$, con probabilidad $p_r=0.05+0.45\frac{r-1}{7}$ (20). Las demás coordenadas quedan intactas. Se usa el identificador *end-of-text* del tokenizer GPT-2 como máscara sustituta, sin ampliar el vocabulario ni usar reemplazos aleatorios. En validación y test se fija $r=4$: $p_4=17/70\approx0.243$ y $1-p_4=53/70\approx0.757$.

## Construcciones y ejemplos clave

- **Figura 29 (p. 178).** Arriba, el prefijo $x_{\le t}$ va a $B$ cabezas por *offset*. Abajo, la cabeza condicional recibe también $\widetilde y_{t,j}$ y $r$. El futuro ruidoso no se concatena a la entrada del *backbone*: $q_{\theta,j}(\cdot\mid h_t,\widetilde y_{t,j},r)=\operatorname{softmax}g_\theta(h_t,o_j,e(\widetilde y_{t,j}),\tau(r))$.
- **Algoritmo 13 (p. 179) — Factorized Multi-Offset Training.** Dada la ventana $x_{1:T}$ y offsets $1:B$, forma $y_{t,j}=x_{t+j}$ para $t+j\le T$, calcula $h_{1:T}=\mathrm{Backbone}_\theta(x_{1:T})$ y usa $L_{t,j}\leftarrow g_\theta(h_t+o_j)$. Minimiza la entropía cruzada media sobre todos los pares válidos.
- **Algoritmo 14 (p. 180) — Conditional Target Reconstruction.** Forma los mismos objetivos, toma $r$ por elemento del lote, aplica la máscara según $p_r$ y calcula los estados causales del prefijo. Usa $L_{t,j}\leftarrow g_\theta(h_t,o_j,e(\widetilde y_{t,j}),\tau(r))$. La pérdida incluye objetivos enmascarados e intactos. En ambos algoritmos se cruzan *backbones* Transformer e incidence KET; KET cambia solo el *backbone*.

## Afirmaciones programáticas y evidencia empírica

**Programa (pp. 179, 181).** Una categoría de estados de información debería declarar objetos parciales, mapas de refinamiento/corrupción, compatibilidad en solapamientos y una propiedad universal. Un *horn filling* literal requiere un objeto simplicial, caras observadas, acuerdo en solapamientos y pruebas de existencia y, cuando corresponda, unicidad de *fillers*. Una *right Kan extension* exigiría un funtor de indexación, un diagrama de observaciones parciales y demostrar que la completación representa el funtor de conos compatibles.

**Evidencia (tabla 11, p. 180).** PPL de test como `primera coordenada / bloque`. PTB: TF-Block-4 **144.14 / 316.65**, KET-Block-4 **143.14 / 315.25**, TF-Denoise-4 **4.17 / 4.54**, KET-Denoise-4 **4.18 / 4.55**. WikiText-2: TF-Block-4 **90.24 / 205.88**, TF-Denoise-4 **3.40 / 3.99**; faltan ambas filas KET. WikiText-103: TF-Block-4 **545.85 / 852.56**, KET-Block-4 **545.10 / 853.32**, TF-Denoise-4 **5.94 / 6.22**, KET-Denoise-4 **5.95 / 6.22**. PTB agrega cinco semillas a profundidad 16; las configuraciones de WikiText difieren.

**Benchmark propuesto (p. 181).** Separar exactitud de copia visible, PPL solo de coordenadas ocultas, PPL del primer *offset* con máscara total y generación libre sin objetivo futuro. Barrer la tasa de corrupción de cero a uno con máscara explícita, hiperparámetros equiparados y varias semillas; registrar y medir las relaciones entre coordenadas si se afirma preservación estructural.

## Cautelas del propio autor

- La PPL de reconstrucción incluye aproximadamente 75.7% de coordenadas visibles y no mide predicción autoregresiva. Una tupla como objetivo tampoco garantiza un modelo conjunto no factorizado (pp. 177–178).
- El código no especifica una categoría de estados, no prueba naturalidad ni una propiedad universal. Un vector enmascarado no es automáticamente un *horn* y la actualización de incidencia es *Kan-style* (p. 179).
- No se establece ventaja KET: en PTB, la diferencia directa es menor que las desviaciones estándar reportadas (aprox. 6.8 y 6.1); los otros cortes no sostienen una comparación replicada. Tampoco se infiere una ley de escalado ni fragilidad intrínseca del objetivo producto (pp. 180–181).

## Referencias a trabajos previos

Vaswani et al. (2017), Transformers; Bradley et al. (2021), semántica estructurada; Khandelwal et al. (2020), *retrieval*; May (1992), definiciones simpliciales para *horn filling* (p. 181).
