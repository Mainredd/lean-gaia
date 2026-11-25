---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Universal Imitation Games"
parte: "VI — Frontiers of AGI"
paginas: "441–443"
estado: "extracción asistida; sin revisión del tesista"
---

# Universal Imitation Games

> Fuente: Mahadevan, *Categories for AGI*, pp. 441–443. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Formula el juego de imitación de Turing como una evaluación por interacción observable. Distingue isomorfismo categórico, equivalencia observacional relativa a una familia de sondas e indistinguibilidad estadística en un experimento finito. Usa Yoneda para delimitar qué identifica una descripción relacional completa y las extensiones de Kan para plantear, idealmente, cómo extender juicios humanos a nuevos contextos.

## Estructura

- *A typed imitation experiment* (p. 441).
- *What Yoneda licenses* (pp. 441–442).
- *Static, adaptive, and population tests*; *Preference learning as an extension problem* (p. 442).
- *Auditable claims for imitation games*; *Conclusion*; *Suggested Reading* (p. 443).

## Definiciones

- **(sin número, p. 441) — Experimento de imitación tipado.** Especifica una categoría $\mathcal O$ de contextos de interacción admisibles, un espacio o categoría $\mathcal V$ de resultados, para cada agente $A$ un funtor de comportamiento o *stochastic kernel* $B_A:\mathcal O^{op}\to\mathcal V$, y una regla de muestreo finito y decisión del evaluador.
- **(sin número, p. 442) — Regímenes de prueba.** Un *static game* compara agentes fijos con protocolo fijo; un *adaptive game* modifica un agente a lo largo del tiempo con retroalimentación; un *population game* estudia persistencia bajo un proceso explícito de selección y reproducción.

## Resultados

- **(sin número, p. 441) — Embedding de Yoneda.** Para una categoría localmente pequeña $\mathcal C$, el funtor
  $$y:\mathcal C\longrightarrow[\mathcal C^{op},\mathbf{Set}],\qquad X\longmapsto\mathcal C(-,X)$$
  es pleno y fiel. Por tanto $X\cong Y$ si y sólo si sus funtores representables completos son naturalmente isomorfos. **Prueba en el libro:** ausente en este capítulo.
- **(sin número, p. 442) — Extensión de Kan izquierda.** Dados $J:\mathcal J\to\mathcal O$, que incluye los contextos con comparaciones humanas, y $R_0:\mathcal J\to\mathcal D$, que registra los juicios, si $\mathcal D$ tiene los colímites requeridos, $\operatorname{Lan}_J R_0$ está caracterizada por su propiedad universal entre extensiones provistas de una comparación natural desde $R_0$. **Prueba en el libro:** ausente en este capítulo.

## Construcciones y ejemplos clave

- **Sondas restringidas (p. 442).** Para la inclusión $i:\mathcal O\hookrightarrow\mathcal C$, la coincidencia entre $i^*yX$ e $i^*yY$ no implica en general $X\cong Y$. Para tal inferencia hace falta que la familia separe o sea densa en un sentido apropiado. Con respuestas estocásticas y muestras finitas se hace un contraste de hipótesis con tasas de error explícitas, no una comprobación exacta de igualdad de leyes.
- **Protocolo auditable (p. 443).** Declarar sondas y exclusiones; equivalencia o discrepancia estimada; muestreo, incertidumbre y fiabilidad del evaluador; método de extensión a contextos no juzgados; y pruebas de fallas fuera de la familia inicial.

## Cautelas del propio autor

- Un buen resultado bajo un conjunto de *prompts* no implica equivalencia en contextos no observados, inteligencia general ni conciencia (pp. 441–443).
- Los tres regímenes de prueba no demuestran que el entrenamiento reproduzca la evolución biológica: hacen falta espacio de estados, operador de variación, funcional de *fitness* y dinámica poblacional (p. 442).
- Formular un problema de extensión no demuestra que un modelo neuronal de recompensa calcule $\operatorname{Lan}_J R_0$: faltan categorías, enriquecimiento, comparaciones y pérdida que vinculen el modelo con la construcción. La recolección, el modelado de preferencias y la optimización de políticas de RLHF introducen aproximación y cambio de distribución. Preferencia no equivale a verdad, seguridad, comportamiento humano ni alineación (pp. 442–443).

## Referencias a trabajos previos

- Turing (1950), protocolo de imitación (pp. 441, 443).
- Mahadevan (2024b), *Universal imitation games* (pp. 442–443).
- Christiano et al. (2023, según la cita del libro), aprendizaje por refuerzo basado en preferencias (pp. 442–443).

## Observaciones de extracción

- **DUDA (p. 441).** El texto usa la misma flecha para un funtor y para un *stochastic kernel*; no especifica la estructura medible ni una categoría de kernels para esta segunda lectura.
