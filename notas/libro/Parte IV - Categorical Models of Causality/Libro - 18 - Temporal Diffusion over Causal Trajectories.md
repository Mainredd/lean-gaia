---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Temporal Diffusion over Causal Trajectories"
parte: "IV — Categorical Models of Causality"
paginas: "221–242"
estado: "extracción asistida; sin revisión del tesista"
---

# Temporal Diffusion over Causal Trajectories

> Fuente: Mahadevan, *Categories for AGI*, pp. 221–242. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

El capítulo pasa de los grafos de discurso de DEMOCRITUS a trayectorias de estados corporativos anuales.  
Propone reparar bloques temporales, comparar trayectorias mediante alineamientos y construir un radar descriptivo.  
Distingue las motivaciones categórica y variacional de lo que computa el prototipo y prueba su reconstrucción frente a baselines.

## Estructura

- *Modeling Corporate Geometry* — pp. 221–224: *Yearly Corporate States as Causal Objects* (p. 221), *Corporate Trajectories as Functors Through Time* (p. 222), *Why Geometry Matters* (p. 223), *Temporal Diffusion as Structured Repair* (p. 223), *From Causal Snapshots to Corporate Geometry* (p. 224).
- *From Static Causal Snapshots to Temporal Structure* — pp. 224–227: *Yearly Snapshots Are Partial and Noisy* (p. 225), *Temporal Blocks as Local Diagrams* (p. 225), *Temporal Diffusion as Structured Repair* (p. 226), *A Right-Kan Intuition* (p. 226), *From Individual Trajectories to a Company Metric Space* (p. 227).
- *Temporal Block Denoising Architectures* — pp. 227–231: *Temporal Block Representation* (p. 227), *Temporal Corruption Model* (p. 228), *Denoising Objective* y *Block Denoising Encoder* (p. 229), *Relation to Earlier Denoising Stages* y *Categorical Interpretation* (p. 230), *Output Artifacts* (p. 231).
- *Temporal Diffusion as a Schrödinger-Bridge-Like Repair Process* — pp. 231–234: *A Brief Reminder on Schrödinger Bridges* (p. 231), *Temporal Blocks as Local Trajectory Fragments* y *A Variational Interpretation of the Denoiser* (p. 232), *Why This Interpretation Is Useful* y *Categorical View: Repair of Temporal Functors* (p. 233), *Interpretive Consequences for Corporate Geometry* (p. 234).
- *Multi-Company Metric Spaces over Causal Trajectories* — pp. 234–237: *Company Trajectories as Functors* (p. 234), *Alignments Between Corporate Trajectories* y *Distances Between Corporate Trajectories* (p. 235), *A Composite Corporate-Trajectory Distance*, *Why Repair Comes First* e *Interpretation* (p. 236), *Empirical Role in the Chapter* y *What the Structural-Indication Score Measures* (p. 237).
- *Empirical Illustration: A Multi-Company Panel of Corporate Trajectories* — pp. 237–242: *Middle-Year Reconstruction Benchmark* (p. 238), *Panel-Wide Structure* (p. 239), *Cross-Sectional Regimes in Recent Years* y *Temporal Diffusion and Multi-Company Geometry* (p. 240), *Case Studies: Adobe and Nike* (p. 241), *Summary of the Empirical Picture* y *Suggested Reading* (p. 242).

## Definiciones

**(sin número, pp. 221–222, 224) — Yearly causal state.** $X(C,y)$ resume relaciones de forma causal compiladas de las declaraciones de la firma $C$ en el año fiscal $y$; incluye relaciones ponderadas, motivos, resúmenes latentes e indicadores de régimen. Es un objeto estructurado y ruidoso, no un mecanismo certificado.

**(sin número, pp. 222–223, 230, 234) — Temporal functor.** Si $\mathbf{Year}$ es la categoría de caminos sobre los años observados y se especifica un morfismo de transición por cada paso generador, se obtiene $F_C:\mathbf{Year}\longrightarrow\mathbf{CausalState}$, con $F_C(y)=X(C,y)$. La trayectoria reparada se denota $\widehat F_C:\mathbf{Year}\longrightarrow\mathbf{CausalState}$, $\widehat F_C(y)=\widehat X(C,y)$.

**(sin número, pp. 225, 227–228) — Temporal block.** $B(C,y)=(X(C,y),X(C,y+1),\ldots,X(C,y+k))$ es un diagrama local de longitud $k+1$ con morfismos temporales implícitos. Apilar sus codificaciones anuales en $\mathbb R^d$ da $B(C,y)\in\mathbb R^{(k+1)\times d}$.

**(sin número, pp. 228–229) — Temporal corruption model.** $\mathcal N:\mathbf{Block}\to\widetilde{\mathbf{Block}}$ lleva $B(C,y)$ a $\widetilde B(C,y)=\mathcal N(B(C,y))$. El libro esquematiza la corrupción como composición de operadores estocásticos independientes,
$$
\mathcal N=\mathcal N_{\mathrm{drop}}\circ\mathcal N_{\mathrm{flip/spike}}\circ\mathcal N_{\mathrm{weight}}\circ\mathcal N_{\mathrm{temporal}}.
$$
Las probabilidades de activación, ajustables, definen el *temporal partial-information regime*. Las perturbaciones eliminan aristas, invierten signos o perturban pesos, insertan masa en coordenadas nulas o eliminan/transfieren masa de un año a otro.

**(sin número, pp. 226, 229) — Denoising objective.** El predictor determinista devuelve $\widehat B(C,y)=f_\theta(\widetilde B(C,y),t)$, donde $t$ es el paso de corrupción. Se entrena con la pérdida de reconstrucción
$$
\mathcal L_{\mathrm{denoise}}(\theta)=\mathbb E_{B,\widetilde B}\left[\left\|M\odot\left(B(C,y)-f_\theta(\widetilde B(C,y),t)\right)\right\|_2^2\right].\tag{42}
$$
$M$ marca coordenadas perturbadas sintéticamente. El código no añade penalizaciones de consistencia del grafo, preservación de motivos ni suavidad temporal.

**(sin número, p. 231) — Schrödinger bridge.** Dado un proceso estocástico de referencia $P$ en $\mathcal X$ y restricciones de extremos, por ejemplo marginales inicial y terminal prescritas, el puente es $Q^\star=\arg\min_Q\operatorname{KL}(Q\|P)$ sobre los procesos admisibles $Q$ que satisfacen las restricciones.

**(sin número, pp. 227, 235) — Alignment y naturality defect.** El capítulo propone comparar estados por año y, para los reparados, usa $\eta_{C,D,y}:\widehat X(C,y)\longrightarrow\widehat X(D,y)$ como componentes de un candidato $\eta_{C,D}:\widehat F_C\Rightarrow\widehat F_D$. En el cuadrado, arriba y abajo están los pasos $y\to y+1$ de $C$ y $D$, con flechas $T_{C,y}$ y $T_{D,y}$; las verticales son $\eta_{C,D,y}$ y $\eta_{C,D,y+1}$. Para naturalidad deben conmutar estos cuadrados. El prototipo ajusta mapas lineales en un espacio de bajo rango compartido y calcula
$$
\Delta_{C,D,y}=\eta_{C,D,y+1}\circ T_{C,y}-T_{D,y}\circ\eta_{C,D,y}.
$$

**(sin número, p. 235) — State distance.** $d_X(C,D)=\frac{1}{|\mathbf{Year}|}\sum_y\operatorname{dist}(\widehat X(C,y),\widehat X(D,y))$; se sugieren distancia coseno, distancias tipo Wasserstein para perfiles de pesos o divergencias entre distribuciones de motivos.

**(sin número, pp. 235–236) — Transition distance.** $d_T(C,D)=\frac{1}{|\mathbf{Year}|}\sum_y\operatorname{dist}(T_{C,y},T_{D,y})$ compara las dinámicas interanuales.

**(sin número, p. 236) — Naturality distance.** $d_\eta(C,D)=\frac{1}{|\mathbf{Year}|}\sum_y\|\Delta_{C,D,y}\|$ mide cuánto respeta la dinámica el alineamiento propuesto.

**(sin número, p. 236) — Composite corporate-trajectory distance.** $d(C,D)=\alpha d_X(C,D)+\beta d_T(C,D)+\gamma d_\eta(C,D)$, con $\alpha,\beta,\gamma\ge0$. Su condición de métrica depende de las componentes y del procedimiento de alineamiento.

**(sin número, p. 237) — Structural-indication score.** Dentro de cada firma se centran las variables por su mediana, se dividen por su rango intercuartílico y se aplica una transformación logística a $[0,100]$. Se combinan como $R=0.28I+0.18T+0.22M+0.22G+0.10O$: inestabilidad $I$, ruptura de transición $T$, presión sobre el margen $M$, fragilidad del crecimiento $G$ y opacidad $O$.

## Construcciones y ejemplos clave

- **Pipeline y encoder (pp. 222, 228–231, 233; fig. 35).** De los 10-K se extraen estados anuales y se reparan en ventanas superpuestas; la trayectoria resultante permite comparación y diagnóstico. Se codifica cada año con un vector normalizado con signo en una base canónica de aristas o motivos, con masa, conteo no nulo, coordenadas latentes, transiciones, año, posición y paso de corrupción. Se calcula $H=\operatorname{Encoder}_\theta(\widetilde B(C,y))$ y $\widehat B(C,y)=g_\theta(H)$ con Transformer temporal de ancho 192, cuatro cabezas, tres capas y ventanas de tres años. El operador de reparación se escribe $\Phi:F_C\mapsto\widehat F_C$ (p. 230) o $\Phi:\widetilde F_C\mapsto\widehat F_C$ (p. 233), distinguiendo la entrada perturbada. Se guardan vectores, diferencias, resúmenes y manifiestos. La Phase 1.5 anterior reparaba triples dentro de un documento, no estados interanuales.

## Afirmaciones programáticas y evidencia empírica

- **Programa (pp. 226–227, 230–234, 236, 240–241).** La analogía con right Kan exige compatibilidad simultánea con restricciones temporales; contrasta con la agregación left-Kan. En la analogía con Schrödinger bridge, $Q^\star\approx\arg\min_Q\operatorname{KL}(Q\|P)$ sujeto a compatibilidad con el bloque corrupto observado (p. 232). Preservar cambios genuinos, reducir artefactos y validar agrupación, recuperación o detección de regímenes quedan abiertos.
- **Panel y holdout (pp. 238–239, tabla 18).** 26 firmas, 597 observaciones 2002–2026 (650 filas en la grilla densa); solo cuatro firmas llegan a 2026. Se ocultan vector y contexto del año medio. En 545 blancos, baseline local vs. pooled: L2 0.2194 vs. 0.3004; coseno 0.5313 vs. 0.0282; recall de aristas principales 0.4220 vs. 0.3540. En Adobe (23 blancos), baseline vs. KET-local: 0.2183 vs. 0.3199; 0.5464 vs. 0.0350; 0.4203 vs. 0.4094, respectivamente.
- **Radar (pp. 239–242; tablas 19–20, fig. 36).** En 202 predicciones *walk-forward* del próximo valor del mismo score, el MAE pasa de 10.5595 a 10.9197 al añadir pares. En 2024 la media del radar es 62.8, con 17 de 26 firmas en 60 o más; en 2025, 58.0 y 12 de 26. Último valor de Adobe: 41.8 (2026); de Nike: 52.0 (2025).

## Cautelas del propio autor

- Los estados extraídos no son verdad causal; la corrupción es sintética y no calibrada con errores anotados. Reconstruir el año reservado no valida mecanismos causales (pp. 222, 228–229, 238).
- El código no computa right Kan ni resuelve un Schrödinger bridge: no usa marginales de extremos, medida de referencia ni pérdida KL. Un residual bajo no establece naturalidad semántica; tampoco se validan las propiedades métricas o estabilidad de la comparación (pp. 227, 230–236, 241).
- El radar tiene pesos elegidos, no aprendidos con etiquetas externas. La escala es relativa a cada firma y las fechas finales son asincrónicas: no es una probabilidad de riesgo, un predictor de supervivencia ni consejo de inversión (pp. 237–242).

## Referencias a trabajos previos

- Mahadevan (2026a), Brand-Aware DEMOCRITUS y panel, pp. 238, 242; (2026h), PROMETHEUS, y (2026g), ODYSSEY, p. 242.
- Billingsley (1995), trayectorias estocásticas; Léonard (2014), Schrödinger problem; Janzing et al. (2013), influencia causal a lo largo de trayectorias (p. 242).

## Observaciones de extracción

- **DUDA (pp. 235–236, 238).** Las tres sumas usan $|\mathbf{Year}|$ y no explicitan qué índices se usan si hay años no comunes o si el último año no tiene una transición saliente. La fórmula no se ajustó a la cobertura observada.
- **POSIBLE ERROR (p. 236).** No solo la palabra «métrica» requiere condiciones: el texto también dice «pseudometric», pero el ajuste direccional de $\eta$ no establece simetría ni desigualdad triangular para $d_\eta$. Sin esas verificaciones, la denominación justificada en el capítulo es disimilitud.
