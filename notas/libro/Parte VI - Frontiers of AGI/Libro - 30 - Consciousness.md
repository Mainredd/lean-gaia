---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Consciousness"
parte: "VI — Frontiers of AGI"
paginas: "437–439"
estado: "extracción asistida; sin revisión del tesista"
---

# Consciousness

> Fuente: Mahadevan, *Categories for AGI*, pp. 437–439. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Propone una arquitectura de investigación inspirada en el *global workspace*: procesos dinámicos, una lógica ambiente, interfaces tipadas y competencia por capacidad. Distingue objetivo computacional, arquitectura algorítmica y realización física; sólo aborda los dos primeros niveles. No presenta una teoría empírica de la experiencia fenoménica.

## Estructura

- *Status of the proposal* (p. 437).
- *Process layer: coalgebras* (pp. 437–438).
- *Logical layer: an ambient topos* (p. 438).
- *Workspace interfaces* (pp. 438–439).
- *Competition for limited capacity* (p. 439).
- *What the framework does and does not establish*; *Suggested Reading* (p. 439).

## Definiciones

- **(sin número, p. 437) — $F$-coálgebra.** Para un endofuntor $F:\mathcal C\to\mathcal C$, es un par $(X,\alpha)$ con $\alpha:X\longrightarrow FX$.
- **(sin número, p. 437) — Morfismo de coálgebras.** Un morfismo $h:(X,\alpha)\to(Y,\beta)$ satisface $\beta\circ h=Fh\circ\alpha$.
- **(sin número, p. 438) — Topos elemental.** Tiene límites finitos, exponenciales y un clasificador de subobjetos.

## Resultados

- **(sin número, p. 438) — Lenguaje interno.** Un topos elemental admite un lenguaje interno intuicionista de orden superior (Mitchell–Bénabou). **Prueba en el libro:** ausente.
- **(sin número, p. 438) — Límites y colímites.** Un topos de Grothendieck tiene todos los límites y colímites pequeños. **Prueba en el libro:** ausente.

## Construcciones y ejemplos clave

- **Sistema de transiciones etiquetadas (pp. 437–438).** Con etiquetas $A$, se representa en $\mathbf{Set}$ por $F(X)=\mathcal P(A\times X)$. Para transiciones probabilísticas hace falta un funtor de distribuciones apropiado; fuera del caso finito, hipótesis de teoría de la medida explícitas.
- **Topos y MUMBLE (p. 438).** Elegir un topos ambiente $\mathcal E$ (por ejemplo, de prehaces o haces) y formar objetos coálgebra internamente. El lenguaje propuesto MUMBLE es el lenguaje interno de Mitchell–Bénabou de ese topos, enriquecido con modalidades sólo una vez definidos los operadores modales.
- **Interfaces del workspace (pp. 438–439).** $C:\mathcal U\longrightarrow\mathcal W$ registra qué salidas de los procesos de fondo tipados están disponibles en el *workspace*. Llamarlo funtor exige preservar identidades y composición. Una segunda interfaz, no especificada, podría incorporar las decisiones del *workspace* a procesos persistentes; los *universal decision models* y el control coalgebraico son candidatos si se explicita el problema de decisión.
- **Capacidad limitada (p. 439).** La analogía con una economía de red asigna utilidades y restricciones a productores, canales y consumidores. Con las condiciones de continuidad, convexidad y monotonía pertinentes, el equilibrio puede expresarse como una desigualdad variacional.

## Afirmaciones programáticas y evidencia empírica

La propuesta separa cuatro preguntas comprobables por separado: qué procesos representar, qué lógica interna usar, cómo transportar salidas y decisiones, y cómo seleccionar contenidos. No aporta un marcador conductual, una medida de experiencia fenoménica ni validación contra datos neurales (p. 439).

## Cautelas del propio autor

- Ni la existencia de una coálgebra final ni sus propiedades son automáticas: dependen de $F$ y de la categoría ambiente. Resolver una ecuación numérica de punto fijo no equivale en general a construir una coálgebra final (p. 438).
- $\operatorname{Coalg}(F)$ no es un topos por el solo hecho de que $F$ sea un endofuntor. La herencia de límites, colímites, exponenciales o clasificador exige hipótesis separadas de preservación (p. 438).
- Ni el lenguaje interno ni la funtorialidad de $C$ implican conciencia biológica, conciencia de máquina o una caracterización de la conciencia por una propiedad universal (pp. 437–439).
- La analogía de asignación no garantiza existencia ni convergencia. La convergencia asíncrona requiere hipótesis como retardos acotados, actualizaciones reiteradas de componentes y un operador contractivo o monótono apropiado; prescindir del reloj global no las reemplaza (p. 439).

## Referencias a trabajos previos

- Marr, separación de niveles (p. 437, sin año en el pasaje); Baars (1997), *global workspace* (pp. 437, 439).
- Jacobs (2016) y Sokolova (2011), sistemas de transición coalgebraicos y probabilísticos (pp. 437–439).
- Mahadevan (2021, 2025h), decisión universal y control coalgebraico; Mahadevan (2025a), propuesta categórica completa (p. 439).
- Nagurney (1999), desigualdades variacionales; Bertsekas y Tsitsiklis (1997), convergencia asíncrona (p. 439).
