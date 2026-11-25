---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Model Categories for Causality and Language"
parte: "IV — Categorical Models of Causality"
paginas: "357–364"
estado: "extracción asistida; sin revisión del tesista"
---

# Model Categories for Causality and Language

> Fuente: Mahadevan, *Categories for AGI*, pp. 357–364. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Presenta *model categories* como lenguaje axiomático para razonar sobre expresiones y afirmaciones causales hasta *weak equivalence*.
Retoma extracción y localización; introduce cuadrados de *lifting*, *simplicial sets*, *horns* y *Kan complexes* para formular extensiones y coherencia superior.
No construye una estructura de modelos sobre texto crudo: el objetivo es precisar qué exigiría tal construcción y preparar la interpretación estocástica o interventional.

## Estructura

- Why Language and Causality Need Weak Equivalences (pp. 357–358); Syntax, Causal Semantics, and Extraction (p. 358).
- Localization and Homotopy Categories (p. 359); Lifting Problems (pp. 359–360).
- Simplicial Models of Paraphrase Coherence (pp. 360–361); Model Categories (pp. 361–362).
- Axiomatic Homotopy for LLMs and Causal Inference (p. 362); Bridge to Markov Semantics and Interventions (p. 363).
- Summary (p. 363); Suggested Reading (p. 364).

## Definiciones

**Def. 75 (p. 358) — Syntax category of causal mentions.** $\mathcal S_{\mathrm{causal}}$ tiene como objetos fragmentos textuales, partes de oraciones o pasajes breves con supuesto contenido causal. Una flecha $u\to v$ representa una reescritura que preserva semántica, una paráfrasis, un paso de normalización o una reformulación discursiva.

**Def. 76 (p. 358) — Causal semantics category.** Un objeto de $\mathcal C_{\mathrm{causal}}$ es una afirmación causal normalizada $c=(X,Y,r,s,\tau,\kappa,q)$, con $X$ causa, $Y$ efecto, $r$ tipo de relación, $s$ polaridad, $\tau$ alcance temporal, $\kappa$ régimen o contexto y $q$ calificadores como reserva, confianza o fuente de evidencia. Los morfismos preservan la estructura entre afirmaciones normalizadas.

**Def. 77 (p. 358) — Causal extraction functor.** $E:\mathcal S_{\mathrm{causal}}\to\mathcal C_{\mathrm{causal}}$ asigna a cada mención textual su afirmación causal normalizada.

**Def. 78 (p. 359) — Weak equivalence.** $f:u\to v$ de $\mathcal S_{\mathrm{causal}}$ es una *weak equivalence* si $E(f)$ es isomorfismo de $\mathcal C_{\mathrm{causal}}$. $W_E$ denota la clase de tales flechas.

**Def. 79 (p. 359) — Homotopy category of causal mentions.** Si la localización existe, $\operatorname{Ho}(\mathcal S_{\mathrm{causal}}):=\mathcal S_{\mathrm{causal}}[W_E^{-1}]$ es la categoría obtenida invirtiendo formalmente las flechas de $W_E$.

**Def. 80 (p. 360) — Lifting problem.** En una categoría $\mathcal C$, es un cuadrado conmutativo con $\mu:A\to X$ arriba, $\nu:B\to Y$ abajo, $f:A\to B$ a la izquierda y $p:X\to Y$ a la derecha. Una solución es un morfismo $h:B\to X$ con

$$
h\circ f=\mu\qquad\text{y}\qquad p\circ h=\nu.
$$

**Def. 81 (p. 360) — Left/right lifting property.** $f$ tiene la *left lifting property* respecto de $p$, o equivalentemente $p$ tiene la *right lifting property* respecto de $f$, si todo cuadrado de la Def. 80 con esas flechas laterales admite solución.

**Def. 82 (p. 360) — Simplicial set.** Funtor contravariante $X:\Delta^{op}\to\mathbf{Set}$, donde $\Delta$ es la categoría simplicial de ordinales finitos y aplicaciones que preservan el orden.

**Def. 83 (p. 360) — Paraphrase groupoid y nerve.** Para una afirmación normalizada $c$, $\mathcal G_c$ tiene como objetos las menciones $u\in\mathcal S_{\mathrm{causal}}$ con $E(u)\cong c$ y como flechas todas las paráfrasis invertibles entre ellas. Su *nerve* $N(\mathcal G_c)$ es el *simplicial set* cuyos $n$-símplices son cadenas de $n$ morfismos componibles de $\mathcal G_c$.

**Def. 84 (p. 361) — Horn y Kan complex.** El *horn* $\Lambda_i^n\subseteq\Delta^n$ es el subconjunto simplicial obtenido quitando el interior del $n$-símplice y una de sus caras. Un *simplicial set* es un *Kan complex* si todo *horn* admite un *filler*, es decir, si una aplicación desde el *horn* al conjunto simplicial se extiende al símplice entero.

**Def. 85 (p. 361) — Model category.** Una categoría $\mathcal M$ con tres clases de morfismos (*weak equivalences*, *cofibrations* y *fibrations*) que satisface:

1. Tiene todos los límites y colímites finitos; muchos ejemplos estándar son completos y cocompletos.
2. Las *weak equivalences* satisfacen *two-out-of-three*.
3. Cada clase es cerrada bajo retractos.
4. Las *cofibrations* tienen *left lifting property* contra las *acyclic fibrations*, y las *acyclic cofibrations* contra las *fibrations*.
5. Todo morfismo admite ambas factorizaciones:

$$
A\xrightarrow{\text{cofibration}}Z\xrightarrow{\text{acyclic fibration}}B
\qquad\text{y}\qquad
A\xrightarrow{\text{acyclic cofibration}}Z'\xrightarrow{\text{fibration}}B.
$$

## Resultados

**Proposición 5 (p. 359) — Zig-zag de weak equivalences.** Si $u,v\in\mathcal S_{\mathrm{causal}}$ están conectados por un zig-zag de flechas de $W_E$, se vuelven isomorfos en $\operatorname{Ho}(\mathcal S_{\mathrm{causal}})$.

**Prueba en el libro:** completa. Al localizar, cada flecha de $W_E$ se vuelve invertible y el zig-zag determina un isomorfismo.

## Construcciones y ejemplos clave

- **Ejemplo 16 (p. 359).** Tres reformulaciones sobre la inversión digital y el crecimiento del canal directo (pp. 357–358) se suponen enviadas por $E$ a $(\mathtt{digital\_investment},\mathtt{dtc\_growth},\mathtt{promotes},+,\tau,\kappa,q)$. El ejemplo toma las flechas entre ellas como miembros de $W_E$.
- **Ejemplo 17 (p. 360).** $A$ es una mención parcial; $B$, una reformulación más completa; $X$, una representación causal parcialmente normalizada; $Y$, un blanco causal grueso. Un *lift* $h:B\to X$ expresa la compatibilidad de la reformulación con la representación más refinada.
- **Coherencia simplicial (pp. 360–361).** Vértices: objetos textuales o causales; aristas: identificaciones o reescrituras por pares; triángulos: ternas coherentes de identificaciones. Los símplices superiores codifican compatibilidad de mayor orden. Un *horn filler* se interpreta como una identificación coherente que completa el patrón parcial.

## Afirmaciones programáticas y evidencia empírica

- La localización es el paso primario para evitar duplicación de aristas y fragmentación del soporte (p. 359, Remark 18). En DEMOCRITUS, $E$ abstrae normalización de entidades, extracción de relaciones, polaridad, tiempo y confianza (p. 358).
- Interpretación propuesta de los axiomas (pp. 361–362): las *weak equivalences* conservan contenido normalizado, las *cofibrations* representan extensiones controladas de estructura parcial, y las *fibrations* permiten levantar refinamientos compatibles. Las factorizaciones se leen como inclusión estructurada seguida de equivalencia o equivalencia seguida de proyección estable.
- Para un LLM se proponen reescrituras entre prefijos, contextos o vecindarios semánticos; en extracción causal, el criterio es preservar contenido normalizado en lugar de cercanía léxica. La semántica de *Markov categories* y el *gluing* posterior distinguen los niveles textual, causal y de intervención (pp. 362–363).

## Cautelas del propio autor

- Remark 19 (p. 361): no toda sintaxis ni todo extractor causal da automáticamente un *Kan complex*; los *nerves* de grupoides son un objeto más adecuado para aplicar la maquinaria homotópica.
- Remark 20 (p. 362) y cierre (p. 363): no se construye ni verifica una estructura de modelos sobre menciones crudas. Hay que elegir una construcción donde ya se conozca una estructura o demostrar los axiomas; nombrar las tres clases de flechas no prueba *lifting* ni factorización.
- Parecidos lingüísticos pueden conservar una lectura superficial pero diferir en modalidad, polaridad, temporalidad, régimen o tipo de intervención (pp. 362–363).

## Referencias a trabajos previos

- Quillen (1967) y Hovey (1999), *model categories*; May (1992), *simplicial sets* y *horn-filling*; Jacobs et al. (2021), semántica causal con *string diagrams*: p. 364.

## Observaciones de extracción

- **POSIBLE ERROR (p. 359, Ejemplo 16):** tener la misma imagen de objeto por $E$ no basta para concluir que las flechas entre las menciones se envían a isomorfismos. Hace falta que las reescrituras del ejemplo satisfagan el criterio de la Def. 78.
- **Convención (p. 361, Def. 85):** la fuente pide límites y colímites finitos y no exige factorizaciones functoriales; no explicita allí el significado de *acyclic*. No se define *quasicategory* ni se distingue entre *inner* y *outer horns* en este capítulo.
