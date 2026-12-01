# Libro — Mapa de *Categories for AGI*

**Fuente:** Sridhar Mahadevan, *Categories for AGI. Volume I of the Categorical AI Research Program*, borrador del 27-08-2026 («First printing, September 2026»), 478 pp. Archivo: [Mahadevan 2026 - Categories for AGI (borrador 2026-08-27).pdf](../../fuentes/Mahadevan%202026%20-%20Categories%20for%20AGI%20%28borrador%202026-08-27%29.pdf). Ficha: «Categories for AGI - Mahadevan 2026».
**Estado:** 🟡 extracción asistida del libro completo (2026-11-25), una nota por capítulo. **Sin revisión del tesista**: tener las notas no certifica comprensión ni las admite al manuscrito.
**Alcance de la tesis:** este libro no cambia el alcance fijado en «Marco rector de la tesis»; es una fuente adicional del mismo autor.

> [!info] Cómo están hechas las notas
> - El libro no numera capítulos: los números 00–35 son editoriales y siguen el orden del índice. La página del PDF coincide con la página impresa.
> - Cada nota separa **Definiciones**, **Resultados** (con el estado de la prueba en el libro), **Construcciones**, **Afirmaciones programáticas y evidencia empírica**, **Cautelas del propio autor** y **Observaciones de extracción** (único lugar con comentarios ajenos al libro, incluidos los POSIBLE ERROR).
> - Cobertura comprobada con un script: todas las definiciones, teoremas, proposiciones, lemas, corolarios y ejemplos numerados del texto fuente figuran en la nota de su capítulo.
> - Las fórmulas se cotejaron sobre páginas renderizadas en los capítulos indicados por cada extracción; la fidelidad fina de cada enunciado sigue pendiente de revisión contra el PDF.

## Capítulos

★ = toca directamente el núcleo de la tesis (Transformer ↔ GAIA, `Learn`/`Para`, coálgebras, simpliciales, Yoneda, Kan).

### Preliminares

| # | pp. | Capítulo | Contenido | |
|---|---|---|---|---|
| 00 | 11–15 | [Libro - 00 - Preface](Parte%200%20-%20Preliminares/Libro%20-%2000%20-%20Preface.md) | Tesis metodológica, alcance, rutas de lectura | |
| 01 | 17–21 | [Libro - 01 - A Trail Map of Categories for AGI](Parte%200%20-%20Preliminares/Libro%20-%2001%20-%20A%20Trail%20Map%20of%20Categories%20for%20AGI.md) | Dependencias entre partes y capítulos | |

### Parte I — A Categorical Language

| # | pp. | Capítulo | Contenido | |
|---|---|---|---|---|
| 02 | 23–30 | [Libro - 02 - Category Theory for AGI](Parte%20I%20-%20A%20Categorical%20Language/Libro%20-%2002%20-%20Category%20Theory%20for%20AGI.md) | Categorías, clasificador de subobjetos, exponenciales, topoi elementales (Defs. 1–6) | |
| 03 | 31–42 | [Libro - 03 - Functors for AGI](Parte%20I%20-%20A%20Categorical%20Language/Libro%20-%2003%20-%20Functors%20for%20AGI.md) | Funtores, transformaciones naturales, coálgebras, coálgebra final, bisimulación (Defs. 7–10) | ★ |
| 04 | 43–48 | [Libro - 04 - Representable Functors and the Yoneda Lemma](Parte%20I%20-%20A%20Categorical%20Language/Libro%20-%2004%20-%20Representable%20Functors%20and%20the%20Yoneda%20Lemma.md) | Flechas universales, representables, Yoneda (Teorema 1, Lema 1) | ★ |
| 05 | 49–57 | [Libro - 05 - Diagrams and Universal Constructions](Parte%20I%20-%20A%20Categorical%20Language/Libro%20-%2005%20-%20Diagrams%20and%20Universal%20Constructions.md) | (Co)límites, coma, densidad (Teorema 2), categoría de elementos (Defs. 15–22) | ★ |

### Parte II — Compositional Learning

| # | pp. | Capítulo | Contenido | |
|---|---|---|---|---|
| 06 | 59–67 | [Libro - 06 - Categorical Deep Learning](Parte%20II%20-%20Compositional%20Learning/Libro%20-%2006%20-%20Categorical%20Deep%20Learning.md) | Monoidales simétricas, bloque Transformer sin posición (Def. 26), $\mathcal C_T$ (Def. 27), categorías de caminos de LLM, `Learn` y `Para` (Defs. 31–32), $L_{\epsilon,e}$ | ★ |
| 07 | 69–77 | [Libro - 07 - Diagrammatic Backpropagation](Parte%20II%20-%20Compositional%20Learning/Libro%20-%2007%20-%20Diagrammatic%20Backpropagation.md) | Pérdida con residuos de ecuaciones entre caminos; nervio como índice de restricciones | ★ |

### Parte III — Geometric and Kan Extension Transformers

| # | pp. | Capítulo | Contenido | |
|---|---|---|---|---|
| 08 | 79–93 | [Libro - 08 - Geometric Transformers](Parte%20III%20-%20Geometric%20and%20Kan%20Extension%20Transformers/Libro%20-%2008%20-%20Geometric%20Transformers.md) | GT–Lite/GT–Full, conjuntos simpliciales, lifting, horns, Kan y cuasicategorías (Defs. 33–40) | ★ |
| 09 | 95–125 | [Libro - 09 - Dynamic Compositionality](Parte%20III%20-%20Geometric%20and%20Kan%20Extension%20Transformers/Libro%20-%2009%20-%20Dynamic%20Compositionality.md) | Compatibilidad de orden (Def. 41), energía del conmutador | |
| 10 | 127–136 | [Libro - 10 - Information Regimes in Geometric Transformers](Parte%20III%20-%20Geometric%20and%20Kan%20Extension%20Transformers/Libro%20-%2010%20-%20Information%20Regimes%20in%20Geometric%20Transformers.md) | Regímenes de información C/E/A, fuga de futuro (Defs. 42–43) | |
| 11 | 137–175 | [Libro - 11 - Kan Extension and Topological Coend Transformers](Parte%20III%20-%20Geometric%20and%20Kan%20Extension%20Transformers/Libro%20-%2011%20-%20Kan%20Extension%20and%20Topological%20Coend%20Transformers.md) | Extensiones de Kan, ends/coends, KET, TopoCoend (Defs. 44–45, Props. 1–2) | ★ |
| 12 | 177–181 | [Libro - 12 - Structured Language Modeling](Parte%20III%20-%20Geometric%20and%20Kan%20Extension%20Transformers/Libro%20-%2012%20-%20Structured%20Language%20Modeling.md) | Predicción por bloques frente a reconstrucción | |
| 13 | 183–189 | [Libro - 13 - Manifold Learning with Geometric Transformers](Parte%20III%20-%20Geometric%20and%20Kan%20Extension%20Transformers/Libro%20-%2013%20-%20Manifold%20Learning%20with%20Geometric%20Transformers.md) | Laplacianos de Hodge, comparación con UMAP | |
| 14 | 191–197 | [Libro - 14 - Mean-Field Theory of Geometric Transformers](Parte%20III%20-%20Geometric%20and%20Kan%20Extension%20Transformers/Libro%20-%2014%20-%20Mean-Field%20Theory%20of%20Geometric%20Transformers.md) | Corchete de Lie y defecto de orden a ancho infinito | |
| 15 | 199–205 | [Libro - 15 - Depth Sweeps for Geometric Transformers](Parte%20III%20-%20Geometric%20and%20Kan%20Extension%20Transformers/Libro%20-%2015%20-%20Depth%20Sweeps%20for%20Geometric%20Transformers.md) | Defecto por capa frente a defecto de extremo a extremo | |

### Parte IV — Categorical Models of Causality

| # | pp. | Capítulo | Contenido | |
|---|---|---|---|---|
| 16 | 207–211 | [Libro - 16 - Adjoint Functors](Parte%20IV%20-%20Categorical%20Models%20of%20Causality/Libro%20-%2016%20-%20Adjoint%20Functors.md) | Adjunciones, Galois, preservación de (co)límites (Def. 46, Teoremas 3–5) | ★ |
| 17 | 213–220 | [Libro - 17 - Causal Claims from Language](Parte%20IV%20-%20Categorical%20Models%20of%20Causality/Libro%20-%2017%20-%20Causal%20Claims%20from%20Language.md) | DEMOCRITUS: extracción de afirmaciones causales | |
| 18 | 221–242 | [Libro - 18 - Temporal Diffusion over Causal Trajectories](Parte%20IV%20-%20Categorical%20Models%20of%20Causality/Libro%20-%2018%20-%20Temporal%20Diffusion%20over%20Causal%20Trajectories.md) | Trayectorias como funtores temporales | |
| 19 | 243–256 | [Libro - 19 - Building Agentic Systems using Kan Extension Transformers](Parte%20IV%20-%20Categorical%20Models%20of%20Causality/Libro%20-%2019%20-%20Building%20Agentic%20Systems%20using%20Kan%20Extension%20Transformers.md) | Planes como órdenes parciales, PLAN-KET, ROCKET | |
| 20 | 257–268 | [Libro - 20 - Topos Causal Models](Parte%20IV%20-%20Categorical%20Models%20of%20Causality/Libro%20-%2020%20-%20Topos%20Causal%20Models.md) | Arrow topos, funtores causales, sieves, Heyting (Defs. 47–55, Teoremas 6–13, Lema 2) | |
| 21 | 269–304 | [Libro - 21 - Judo Calculus](Parte%20IV%20-%20Categorical%20Models%20of%20Causality/Libro%20-%2021%20-%20Judo%20Calculus.md) | Topologías de Grothendieck y Lawvere–Tierney, $j$-do-calculus (Teorema 14) | |
| 22 | 305–341 | [Libro - 22 - CSQL - Mapping Documents into Topos Causal Model Databases](Parte%20IV%20-%20Categorical%20Models%20of%20Causality/Libro%20-%2022%20-%20CSQL%20-%20Mapping%20Documents%20into%20Topos%20Causal%20Model%20Databases.md) | Bases de datos causales como funtores | |
| 23 | 343–356 | [Libro - 23 - Homotopy in Language and Causal Inference](Parte%20IV%20-%20Categorical%20Models%20of%20Causality/Libro%20-%2023%20-%20Homotopy%20in%20Language%20and%20Causal%20Inference.md) | Equivalencias débiles, localización, nervio del grupoide de paráfrasis (Props. 3–4) | |
| 24 | 357–364 | [Libro - 24 - Model Categories for Causality and Language](Parte%20IV%20-%20Categorical%20Models%20of%20Causality/Libro%20-%2024%20-%20Model%20Categories%20for%20Causality%20and%20Language.md) | Lifting, horns, complejos de Kan, axiomas de categoría de modelos (Prop. 5) | |
| 25 | 365–395 | [Libro - 25 - Predictive State Representations in a Topos](Parte%20IV%20-%20Categorical%20Models%20of%20Causality/Libro%20-%2025%20-%20Predictive%20State%20Representations%20in%20a%20Topos.md) | Estados predictivos locales, pegado, discrepancia de Čech (Teoremas 21–24) | |
| 26 | 397–407 | [Libro - 26 - Causal Density Functions](Parte%20IV%20-%20Categorical%20Models%20of%20Causality/Libro%20-%2026%20-%20Causal%20Density%20Functions.md) | Radon–Nikodym y transporte entre regímenes (Prop. 7) | |

### Parte V — Universal Decision Models

| # | pp. | Capítulo | Contenido | |
|---|---|---|---|---|
| 27 | 409–422 | [Libro - 27 - Universal Decisions with Kan Extensions](Parte%20V%20-%20Universal%20Decision%20Models/Libro%20-%2027%20-%20Universal%20Decisions%20with%20Kan%20Extensions.md) | Decisión como composición de `Lan` y `Ran` (Teoremas 27–28) | |
| 28 | 423–426 | [Libro - 28 - Universal Reinforcement Learning](Parte%20V%20-%20Universal%20Decision%20Models/Libro%20-%2028%20-%20Universal%20Reinforcement%20Learning.md) | MDP como coálgebra, coálgebra final, Lambek, punto fijo de Bellman (Teorema 29) | ★ |
| 29 | 427–434 | [Libro - 29 - Deep URL with Geometric Transformers](Parte%20V%20-%20Universal%20Decision%20Models/Libro%20-%2029%20-%20Deep%20URL%20with%20Geometric%20Transformers.md) | Morfismo coalgebraico aproximado como objetivo (Prop. 8) | |

### Parte VI — Frontiers of AGI y apéndices

| # | pp. | Capítulo | Contenido | |
|---|---|---|---|---|
| 30 | 437–439 | [Libro - 30 - Consciousness](Parte%20VI%20-%20Frontiers%20of%20AGI/Libro%20-%2030%20-%20Consciousness.md) | Arquitectura coalgebraica, exploratoria | |
| 31 | 441–443 | [Libro - 31 - Universal Imitation Games](Parte%20VI%20-%20Frontiers%20of%20AGI/Libro%20-%2031%20-%20Universal%20Imitation%20Games.md) | Isomorfismo, equivalencia bajo sondas, indistinguibilidad | |
| 32 | 445–450 | [Libro - 32 - Formal Verification Map](Parte%20VI%20-%20Frontiers%20of%20AGI/Libro%20-%2032%20-%20Formal%20Verification%20Map.md) | Qué prueba y qué no la formalización en Lean 4 (`catagi`) | ★ |
| 33 | 451–457 | [Libro - 33 - CLIFF Companion](Parte%20VI%20-%20Frontiers%20of%20AGI/Libro%20-%2033%20-%20CLIFF%20Companion.md) | Sistema de software | |
| 34 | 459–461 | [Libro - 34 - Code Companion](Parte%20VI%20-%20Frontiers%20of%20AGI/Libro%20-%2034%20-%20Code%20Companion.md) | Notebooks | |
| 35 | 473–475 | [Libro - 35 - Glossary of Notation](Parte%20VI%20-%20Frontiers%20of%20AGI/Libro%20-%2035%20-%20Glossary%20of%20Notation.md) | Glosario completo (61 entradas) | |

No se extrajeron la bibliografía (pp. 463–471) ni el índice temático (pp. 477–478).

## Observaciones globales

**VERIFICACIÓN** (sobre el texto extraído del PDF):

- **Numeración de resultados con saltos.** Los teoremas numerados del manuscrito son 1–14, 21–24 y 27–29; las proposiciones, 1–8; hay Lema 1 y Lema 2 (ambos el lema de Yoneda, pp. 45 y 260) y un Corolario 1. No existen en el texto Teoremas 15–20 ni 25–26.
- **El mapa de Lean usa otra numeración.** La tabla de pp. 446 cita «Theorem 10 (Causal reproducing property)» y «Theorem 11 (arrow category)», que en el manuscrito son los Teoremas 7 y 8, y lista Teoremas 15–18 que el manuscrito no numera así. Antes de usar la correspondencia libro ↔ Lean hay que rehacerla por enunciado, no por número.
- **Menciones a GAIA.** El libro nombra «GAIA» solo en pp. 54–55 (categoría de elementos) y en la Fig. 17 (p. 87), y cita Mahadevan (2024a) en pp. 67, 69, 75 y 93. No retoma la arquitectura de tres capas con ese nombre.

## Comparación con el paper

Pendiente de trabajo conjunto. Los puntos de contacto con «GAIA - 00 Mapa de lectura» y con «GAIA - Registro de posibles errores §§1-6» están en los capítulos marcados ★.
