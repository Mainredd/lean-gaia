---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Dynamic Compositionality"
parte: "III — Geometric and Kan Extension Transformers"
paginas: "95–125"
estado: "extracción asistida; sin revisión del tesista"
---

# Dynamic Compositionality

> Fuente: Mahadevan, *Categories for AGI*, pp. 95–125. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Distingue la composición estática del grafo *forward* de la sensibilidad al orden de dos suboperadores seleccionados. Define un diagnóstico sobre estados muestreados y muestra cómo instrumentarlo en Transformer y Geometric Transformers (GT). Lo vincula con Diagrammatic Backpropagation (DB) como pérdida opcional. La medición, las hipótesis de mecanismo y los resultados de las corridas tienen alcances distintos.

## Estructura

- *Probe, Scope, and Falsifiability* (pp. 95–96); *A Minimal Demonstration: Residual MLPs on Two Moons* y *Results: obstruction trajectories explain stability* (pp. 97–98).
- *Dynamic Compositionality and Order Sensitivity in Residual Learning* (pp. 98–100); *What the Minimal Residual Example Establishes* (pp. 100–102).
- *Dynamic Compositionality in Transformer and Geometric Transformer Blocks* (pp. 102–104); *From Mechanism to Implementation: Explaining the DB+GT Code Path* (pp. 104–106).
- *GT-Lite Under the Hood: Transformer Blocks with Local Geometric Smoothing* (pp. 106–110); *GT-Full Under the Hood: Simplicial Transport as Coordinate Alignment* (pp. 110–113); *GT-MoE Under the Hood: Routing-Induced Order Sensitivity* (pp. 114–116).
- *Instrumenting and Controlling Order Sensitivity* (pp. 116–121); *Interpreting the Experiments* (pp. 122–123).
- *Frontier Case Study: Kimi K3 as a Compositional Architecture* (pp. 123–124); *Conclusion: What the Probe Does and Does Not Establish* y *Suggested Reading* (p. 125).

## Definiciones

**Def. 41 (p. 96) — $(\mu,\tau)$-order-compatibility y dynamic compositionality.** Fijados mapas compatibles en tipos $T_1,T_2:X\to X$, una distribución de estados $\mu$, una normalización no negativa $n(x)$ y una tolerancia $\tau$, el par es $(\mu,\tau)$-*order-compatible* cuando

$$
\mathbb E_{x\sim\mu}\frac{\|T_1(T_2(x))-T_2(T_1(x))\|_2^2}{n(x)}\leq\tau.
$$

*Dynamic compositionality* es la hipótesis de modelado de que ciertos pares de módulos deben mantener esa compatibilidad para observadores especificados durante una fase declarada de entrenamiento. No es una propiedad de la composición en general.

**(sin número, pp. 96, 99, 104, 122) — commutator residual y commutator energy.** $r(T_1,T_2;x)=T_1(T_2(x))-T_2(T_1(x))$. En pp. 96 y 104, $\mathrm{Comm}(T_1,T_2;x)=\|r(T_1,T_2;x)\|_2^2$; en p. 99 la versión normalizada es $E_{\mathrm{comm}}(T_1,T_2;x)=\|r(T_1,T_2;x)\|_2^2/(\|x\|_2^2+\varepsilon)$, llamada también $\mathrm{Comm}(T_1,T_2;x)$ en p. 122. Se evalúan ambos órdenes sobre estados efectivamente visitados; la normalización y el muestreo deben declararse.

**(sin número, pp. 96, 103–106) — Čech-style overlap proxy.** Para endomapas de un mismo *residual stream*, la fuente escribe $\mathrm{Comm}(i,j;x)=\|T_i(T_j(x))-T_j(T_i(x))\|^2/(\|x\|^2+\varepsilon)$. Se promedian los pares por capa y luego las capas, en modo de evaluación: Transformer $(A,F)$; GT-Lite $(A,C),(C,F),(A,F)$; GT-Full $(A,F),(F,G),(A,G)$; GT-MoE $(A,M)$.

## Construcciones y ejemplos clave

- **Ejemplo residual (pp. 99–101).** Para $T_1(x)=x+f_1(x)$ y $T_2(x)=x+f_2(x)$ sobre $\mathbb R^d$, con $f_1,f_2$ aprendibles, los dos órdenes dan $x+f_2(x)+f_1(x+f_2(x))$ y $x+f_1(x)+f_2(x+f_1(x))$. La arquitectura ejecuta un solo orden; la comparación mide la interacción de las dos perturbaciones dependientes del estado.
- **Suboperadores (pp. 102–116).** En el bloque base $A(z)=\mathrm{LN}(z+\mathrm{Attn}(z))$ y $F(z)=\mathrm{LN}(z+\mathrm{FF}(z))$. GT-Lite (listados 1–2) ejecuta $F(C(A(x)))$ en el encoder; $C(x)=\mathrm{LN}_{\mathrm{conv}}(x+\alpha\mathrm{Conv}(x))$, $\alpha=0.2$. La `Conv1d` mostrada es *full-channel* (`groups=1`), kernel 3; el decoder agrega *cross-attention* y su padding simétrico permite leer $i+1$ pese a la máscara causal.
- **GT-Full (listados 3–4; Alg. 8, pp. 110–113, 117, 120).** Ejecuta $G(F(A(x)))$. $G$ aplana $z\in\mathbb R^{B\times L\times d}$, hace *message passing* sobre una cadena posicional bidireccional y devuelve estados con la forma original. Para cada arista $u\leftarrow v$, calcula $m_{v\to u}=\phi_\theta(h_v,h_u,e_{\mathrm{emb}})$ con embeddings de relación y dominio; agrega, normaliza por grado y actualiza $h$ durante $K$ rondas. El pseudocódigo corregido restringe ambos extremos de cada arista y replica el grafo con desplazamiento $bL$; el listado filtra solo el origen y no replica el grafo del lote.
- **GT-MoE (listado 5; Alg. 10, pp. 114–116, 121).** Ejecuta $M(A(x))$, donde $M(x)=\mathrm{LN}_{ff}(x+\sum_{e=1}^{E}g_e(x)E_e(x))$. El *gating* usa softmax por token, con *top-k* y renormalización opcionales; el listado recorre todos los expertos aunque descarte pesos. El Alg. 9 (p. 121) detalla transposición, convolución, suma residual y LayerNorm de $C$.
- **Instrumentación y entrenamiento (Algs. 6–7, pp. 116–119).** `encoder_cech_obstruction` diagnostica en `eval` y `no_grad`: usa la entrada real $x_{\mathrm{in}}$ de cada bloque, divide cada MSE del residual por $\mathrm{MSE}(x_{\mathrm{in}})+\varepsilon$, avanza en el orden normal y promedia los puntajes finitos. Para entrenar, se recalcula el residual con gradientes: $\mathcal L=\mathcal L_{\mathrm{task}}+\lambda_t^{\mathrm{db}}\mathcal L_{\mathrm{db}}+\lambda_t^{\mathrm{geom}}\mathcal L_{\mathrm{geom}}$, con *warmup* opcional, clipping y AdamW. $\mathcal L_{\mathrm{geom}}$ requiere un diagrama registrado, con caminos y observaciones declarados (p. ej., triángulos o cuadrados); no es el diagnóstico por pares. Hay que preservar máscaras, padding, posiciones y modo de ejecución en los caminos comparados.
- **Kimi K3 (pp. 123–124).** Lectura del informe técnico: mezcla secuencial $S=G\circ K_3\circ K_2\circ K_1$ (KDA y Gated MLA), recuperación en profundidad mediante Attention Residuals y ruta Stable LatentMoE $M(x)=P_\uparrow(\sum_{i\in\mathrm{TopK}(x)}g_i(x)E_i(P_\downarrow x))$, más una ruta compartida de ancho completo. La tabla de p. 124 distingue esas interfaces de la cuantización (pesos MXFP4 y activaciones MXFP8 en expertos enrutados) y la partición distribuida: se pregunta qué observaciones se preservan, no si ambas ejecuciones son literalmente iguales.

## Afirmaciones programáticas y evidencia empírica

**Hipótesis.** El *local mixing* podría suavizar; el transporte podría alinear representaciones; la especialización y los cambios de expertos cerca del umbral *top-k* podrían explicar el comportamiento de GT-MoE. La relación entre el diagnóstico y el conflicto de gradientes queda abierta. Se proponen ablaciones con régimen, capacidad, escala residual, normalización y semillas emparejados, variación de $\lambda_{\mathrm{db}}$ con arquitectura fija y mediciones independientes de gradientes, rango y varianza (pp. 100–106, 113, 116, 122–125).

**Experimentos.** En *two moons*, los tres MLP residuales alcanzan exactitud perfecta; la Fig. 19 muestra energía normalizada alrededor de 0.05 para el baseline al paso 200 frente a menos de 0.01 para ambas variantes GT, sin penalización DB. En WikiText–103 (Fig. 20), al paso 5000 la energía es aproximadamente 0.44, 0.16 y 0.03 para Transformer, GT-Lite y GT-Full, respectivamente. No hubo control completo del acceso a información en esa corrida. El texto informa valores intermedios para GT-MoE sin cifras en esas figuras (pp. 97–98, 122–123).

## Cautelas del propio autor

- Un valor bajo admite mapas constantes, contracción o colapso. No es una certificación de estabilidad, expresividad ni generalización; tampoco mide directamente interferencia de gradientes o curvatura. El promedio no da un cociclo de Čech: faltan cubierta, coeficientes, coborde y condición de cociclo (pp. 95–96, 113, 125).
- La convolución aprendida no es necesariamente un filtro de paso bajo; $\alpha=0.2$ no acota por sí solo la corrección. La lectura categórica de Kimi K3 no describe el método de diseño de Moonshot ni explica sus capacidades (pp. 117, 124).

## Referencias a trabajos previos

Bott y Tu (1982) y Ghrist (2014) para Čech y topología (pp. 95, 125); Edelsbrunner et al. (2002) como lectura topológica (p. 125); *functorial backpropagation*, Fong et al. (2019), como antecedente (p. 125); Kimi Team (2026) y Dickson (2026), informe primario y síntesis, respectivamente (pp. 123–125).

## Observaciones de extracción

- **POSIBLE ERROR (p. 96):** $n(x)$ se pide no negativa, pero no se especifica cómo se define el cociente si se anula en un conjunto de medida positiva. Además, $X$ no se dota explícitamente de una estructura para la resta y la norma.
- **Variación de notación (pp. 96, 99, 101, 104, 108, 116, 118, 122):** la fuente alterna formas brutas, normalizadas y calculadas con MSE. En p. 99 imprime $E_{\mathrm{comm}}(T_1,T_2;x)\propto\mathrm{MSE}(T_1(T_2(x))-T_2(T_1(x)))$ inmediatamente después de la versión normalizada; el Alg. 6 especifica el denominador que esa línea omite.
- **Discrepancia texto–figura (pp. 97–98, 122):** en el gráfico de *two moons*, la curva rotulada `gtlite` está por debajo de `gtfull`, al revés del orden descrito. En la Fig. 20, GT-Lite crece en los primeros puntos visibles, pese a la caída inicial descrita en el texto.
