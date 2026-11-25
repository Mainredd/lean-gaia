---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Depth Sweeps for Geometric Transformers"
parte: "III — Geometric and Kan Extension Transformers"
paginas: "199–204"
estado: "extracción asistida; sin revisión del tesista"
---

# Depth Sweeps for Geometric Transformers

> Fuente: Mahadevan, *Categories for AGI*, pp. 199–204. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Audita barridos finitos de profundidad de GT y del Transformer Pre-LN. Separa el promedio local de la obstrucción del modelo compuesto, y la profundidad de cambios simultáneos en parámetros, cómputo y escala residual. Propone un diseño factorial para probar predicciones fuera del barrido original.

## Estructura

- What Would Count as a Scaling Law? (p. 199).
- Depth Changes More Than Depth; Averaging Is Not Accumulation (p. 200).
- Evaluation of the Experiment Family (p. 201).
- What the Surviving Curves Show (pp. 201–202).
- From a Depth Sweep to a Geometric Scaling Test (pp. 202–203).
- Three Testable Hypotheses (pp. 203–204).
- Conclusion; Suggested Reading (p. 204).

## Definiciones

**(sin número, p. 199) — Superficie de respuesta.** Para la métrica $M$ y el protocolo $\pi$, $m(L,W,D,C;\pi)=\mathbb E[M\mid L,W,D,C,\pi]$, donde $L$ es profundidad, $W$ ancho, $D$ datos y $C$ cómputo. $m(L;\pi)=m_\infty+aL^{-\alpha}$ (31) es un ejemplo de ley candidata, no un ajuste reportado. Requiere fijar el resto, regla de entrenamiento e incertidumbre, comparar modelos alternativos y predecir a profundidades reservadas.

**(sin número, p. 200) — Presupuestos de comparación.** *Iso-step*: mismas actualizaciones del optimizador; *iso-token*: mismos tokens de entrenamiento procesados; *iso-FLOP*: cómputo aproximado equiparado; *iso-parameter*: capacidad entrenable equiparada. A ancho fijo y bloques repetidos, el conteo usual es $P(L)=P_0+Lp_{\mathrm{block}}$ y el costo *forward* por token es aproximadamente $F(L)=F_0+Lf_{\mathrm{block}}$.

**(sin número, p. 200) — Agregados locales.** Con $c_\ell(x)$ la razón por capa del *encoder*, la implementación registra $\overline C_L(x)=\frac1L\sum_{\ell=1}^{L}c_\ell(x)$ (32). Otros resúmenes son $S_L=\sum_\ell c_\ell$ y $C_L^{\max}=\max_\ell c_\ell$. Si $c_\ell\asymp1/L$ en todas las capas, $\overline C_L\asymp1/L$ pero $S_L\asymp1$.

**(sin número, p. 203) — Interacción geométrica.** A profundidad de referencia $L_0$,
$$
\Delta_{\mathrm{geom}}(L)=\{M_{\mathrm{GT}}(L)-M_{\mathrm{control}}(L)\}-\{M_{\mathrm{GT}}(L_0)-M_{\mathrm{control}}(L_0)\}.
$$
La ec. (33) mide el cambio con profundidad del contraste GT–control, no la ventaja bruta en una profundidad.

## Afirmaciones programáticas y evidencia empírica

**Auditoría (tabla 15, p. 201).** WikiText-103 Pre-LN: 20.000/1.000 oraciones de entrenamiento/validación, 5.000 pasos, profundidades 2, 4, 8, 16, ancho 96, cuatro cabezas y semilla 0. GT-Full declara el mismo protocolo nominal, pero corridas previas a profundidad 16 avanzan el estado aleatorio y del *loader*; no se igualan parámetros. Los scripts actuales de GT-Lite/GT-MoE declaran 5.000/100 oraciones y 1.000 pasos, mientras los gráficos llegan a 5.000 pasos. En Penn Treebank, Pre-LN y GT-Full declaran 1.000/100 oraciones, 1.000 pasos y profundidades 2, 4, 8, 16; no se preservan generadores exactos de todas las curvas con registros crudos y manifiestos.

**Curvas (fig. 32, p. 202).** Los paneles Pre-LN y GT-Full trazan la razón media local contra pasos de entrenamiento. En ambos, profundidad 16 suele dar valores menores que profundidad 2. Las trayectorias poco profundas crecen con fuerza; las profundas también suelen subir tras un mínimo inicial, en menor escala. GT-Full no domina de manera uniforme; el punto final de profundidad 16 tiene magnitudes similares. Las curvas de validación solo sugieren una ventaja en la tarea prefijo–sufijo de estas corridas.

**Diseño propuesto (pp. 202–203).** Congelar datos, partición y evaluación; separar condiciones *iso-step* e *iso-FLOP* y registrar parámetros, tokens, tiempo y FLOPs. Usar al menos cinco semillas pareadas de datos/modelo con reinicio explícito; cruzar profundidad y al menos dos escalas residuales, registrar normas de actualización y contrastar GT con identidad, geometría permutada, difusión escalar y mensajería genérica equiparada. Medir los tres agregados y el defecto de intercambiar subcaminos de extremo a extremo en estados reservados. Ajustar alternativas de potencia, logarítmicas, saturantes y no monótonas, y probar en nuevas profundidades.

**Hipótesis (pp. 203–204).** (1) Distribución residual: la profundidad debería explicar menos de la caída de $\overline C_L$ al condicionar por normas de actualización. (2) Alineamiento: el transporte debería reducir el defecto global frente a controles equiparados, no solo la energía de suavidad. (3) Escalado predictivo: la ventaja debería extrapolar en *iso-step* y *iso-FLOP*, con varias semillas y al menos dos tareas.

## Cautelas del propio autor

- Un paso efectivo $h_L\propto L^{-1/2}$ puede inducir una razón local ordinariamente $O(h_L^2)$ que cae como $1/L$ sin un nuevo mecanismo de alineamiento. Ni la media ni la suma de razones sustituyen medir el defecto global (p. 200).
- Semilla global única y ejecución en serie no equivalen a semillas pareadas. Sin bandas de incertidumbre, manifiestos ni ajustes comparables, cuatro profundidades no identifican exponente, ley asintótica o mecanismo exclusivo de GT (pp. 199, 201–204).
- Los paneles de homología persistente dependen de la filtración de Rips sobre afinidades, selección de tokens/capas y resumen de barras. Su uso es exploratorio; tampoco se admite «lower is better» como criterio de la figura (p. 202).

## Referencias a trabajos previos

Kaplan et al. (2020), leyes empíricas de modelos de lenguaje; Hoffmann et al. (2022), acoplamiento de parámetros, datos y cómputo (pp. 199, 204). Poole et al. (2016), Schoenholz et al. (2017) y Yang (2019), propagación y límites de ancho; Xiong et al. (2020), ubicación de normalización (p. 204).

## Observaciones de extracción

La p. 205 está incluida en el archivo de texto asignado, pero la página renderizada es la portadilla de *Section IV — Categorical Models of Causality*, no parte del capítulo. En las ecs. (32)–(33) y sus remisiones se conserva la barra de $\overline C_L$, que se pierde en la extracción de texto.
