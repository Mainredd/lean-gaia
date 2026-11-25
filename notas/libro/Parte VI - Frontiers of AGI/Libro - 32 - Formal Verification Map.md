---
fuente: "Mahadevan, Categories for AGI (borrador 2026-08-27)"
capitulo: "Formal Verification Map"
parte: "VI — Frontiers of AGI"
paginas: "445–450"
estado: "extracción asistida; sin revisión del tesista"
---

# Formal Verification Map

> Fuente: Mahadevan, *Categories for AGI*, pp. 445–450. El libro no numera capítulos; el número del nombre de archivo es editorial.

## De qué trata

Relaciona el manuscrito con el [repositorio Lean 4 `catagi`](https://github.com/sridharmahadevan/catagi). Distingue el mapa de resultados numerados, el mapa de capítulos a módulos, el cruce de declaraciones representativas y el inventario exhaustivo generado `proofs/docs/CatagiProofs.pdf`. El desarrollo formal es un compañero estructural parcial, no una formalización íntegra del libro.

## Estructura

- *How to Use This Map* (p. 445).
- *Numbered Theorem Map* (p. 446).
- *Chapter-to-Module Map* (p. 447).
- *Declaration-Level Crosswalk for the Newer Chapters* (pp. 448–450).
- *Maintenance Protocol*; *Suggested Reading* (p. 450).

## Resultados

### Numbered Theorem Map (p. 446)

Son referencias a resultados de otros capítulos, no nuevos enunciados ni demostraciones en éste. La columna de sincronización consigna el alcance que declara el libro; cuando se cita Mathlib, se reutiliza su prueba en vez de volver a demostrar el resultado desde cero.

| Resultado del libro (p. 446) | Artefacto(s) Lean | Nota de sincronización |
|---|---|---|
| Teorema 1 / Lema 1 (lema de Yoneda) | `YonedaAttention.lean`: `yonedaEquiv` de Mathlib | Reutilización directa de la equivalencia estándar de Yoneda de Mathlib. |
| Teorema 2 / Teorema 9 (densidad de representables) | `Diagrams.lean`: especificación del teorema de densidad e infraestructura Grothendieck/Yoneda importada | El compañero aún no prueba la equivalencia colimital completa de densidad; la estructura de límites finitos en categorías de modelos causales es otro resultado. |
| Teorema 10 (*causal reproducing property*) | `ToposCausal.lean`: `causal_reproducing_property`, `causal_reproducing_full`, `causal_reproducing_faithful` | Realizada mediante el *embedding* pleno y fiel de Yoneda. |
| Teorema 11 (la categoría de flechas $\mathbf{Set}^{[1]}$ es un topos) | Teorema estándar de topos de funtores; en `ToposCausal.lean`, `SCM_has_limits` verifica sólo un fragmento de límites finitos | La declaración de Lean no certifica que una categoría restringida de SCM sea un topos. |
| Teorema 12 (propiedad universal de los funtores causales) | `CausalFunctors.lean`: `causal_functor_universal_property` | Enunciada salvo isomorfismo, conforme a la formulación estándar de extensión de Kan. |
| Teorema 13 (cocontinuidad de los funtores causales) | `CausalFunctors.lean`: `causal_functor_cocontinuity` | Formalizada como extensión Yoneda/Kan de un funtor causal. |
| Teorema 14 (colímites no vacíos en la $\mathbf{Prob}$ enunciada) | `CausalFunctors.lean`: `prob_has_colimits` usa un modelo ambiente `Type` | El sustituto en Lean no formaliza la categoría del capítulo de espacios de probabilidad y aplicaciones que preservan la medida. |
| Teorema 15 (los funtores causales preservan colímites) | `CausalFunctors.lean`: `causal_functor_preserves_colimits` | Expresado como instancia `PreservesColimits` para el funtor canónico de extensión de Kan. |
| Teorema 16 (álgebra de Heyting de subobjetos) | `CausalFunctors.lean`: `topos_subobject_heyting` | Da una implicación de Heyting explícita sobre cribas. |
| Teorema 17 (correspondencia Grothendieck/Lawvere–Tierney) | `JudoCalculus.lean`: `grothendieck_eq_lawvere_tierney` | El teorema actual en Lean prueba la dirección Grothendieck → Lawvere–Tierney usada en el capítulo. |
| Teorema 18 (dualidad RN–Kan) | `CausalDensity.lean`: `radon_nikodym_density`, `RNKanDuality`, `RNKanDuality.ofAbsCont` | La mitad de teoría de la medida proviene de Mathlib; el empaquetado categórico se añade en el repositorio. |
| Antiguo Teorema 19 (las coálgebras de una comónada exacta a izquierda forman un topos) | `ToposConsciousness.lean`: identificador heredado `comonad_coalgebras_topos` | Pese al nombre, la instancia sólo prueba que la categoría de coálgebras tiene límites finitos. No formaliza exponenciales, un clasificador de subobjetos ni un teorema de topos. |
| Fragmento de Kripke–Joyal | `ToposConsciousness.lean`: `kripke_joyal_semantics` | Prueba preservación de conjunción binaria para una estructura abstracta de *forcing*; no formaliza toda la semántica de Kripke–Joyal. |

## Construcciones y ejemplos clave

### Chapter-to-Module Map (p. 447)

| Capítulo(s) del libro | Módulo(s) Lean | Declaraciones representativas | Nota de cobertura |
|---|---|---|---|
| *Category Theory for AGI* hasta *Geometric Transformers* | `BasicCategory.lean`, `Functors.lean`, `Diagrams.lean`, `MonoidalEnriched.lean`, `TransformerCategory.lean`, `LearnCategory.lean`, `YonedaAttention.lean`, `SimplicialSets.lean`, `LiftingProblems.lean` | Categorías, funtores, transformaciones naturales, diagramas al estilo Kan, atención enriquecida, símplices, *horns* y propiedades de levantamiento | Lenguaje categórico básico de todo el libro, incluida la infraestructura simplicial reutilizada luego en los capítulos de homotopía. |
| *Dynamic Compositionality* | `DynamicCompositionality.lean`, `CommutatorBounds.lean` | Energía del conmutador, simetría, no negatividad, criterios de conmutador nulo | Formaliza el núcleo estructural, no el código de entrenamiento. |
| *Adjoint Functors* | `AdjointFunctors.lean` | Datos de adjunción, leyes de unidad y counidad, construcciones universales | Recoge los principales teoremas de adjunción en forma categórica. |
| *Topos Causal Models* | `ToposCausal.lean`, `GrothendieckSite.lean`, `CausalFunctors.lean` | Prehaces, cribas, funtores causales, estructura de tipo clasificador de subobjetos | Cubre la base topos-teórica del capítulo. |
| *Judo Calculus* | `DoCalculus.lean`, `JudoCalculus.lean` | Definiciones de tipo SCM, estructura de intervención, principios de cierre $j$-estable | Se centra en las reglas estructurales, no en la ingeniería de algoritmos. |
| *Homotopy in Language and Causal Inference*; *Model Categories for Causality and Language* | `SimplicialSets.lean`, `LiftingProblems.lean`, `TransformerCategory.lean` | Símplices degenerados, bordes, *horns*, problemas de levantamiento, LLP/RLP, andamiaje sintáctico y semántico para el lenguaje | Formalización parcial de la infraestructura simplicial y de levantamiento; la capa completa de localización y categorías de modelos queda para trabajo futuro. |
| *Predictive State Representations in a Topos*; BASKET; ROCKET | `BasketRocket.lean`, `PredictiveStateTopos.lean` | Flujos de trabajo como posets finitos, coberturas predictivas, índices de obstrucción, criterios de pegado | Capítulo más reciente incorporado a la formalización sincronizada. |
| *Causal Density Functions* | `CausalDensity.lean` | Esquema de dualidad RN/Kan y estructura categórica de probabilidad asociada | Formaliza la capa de teoremas, no los experimentos de calibración posteriores. |
| *Universal Decisions with Kan Extensions* | `Coalgebras.lean`, `UniversalDecision.lean` | Objetos UDM, *information fields*, modelos intrínsecos de Witsenhausen, base coalgebraica reutilizada luego | Formaliza los objetos de decisión y la estructura de información; la interpretación ejecutable se sincroniza con estas definiciones, no con un único teorema que abarque todo. |
| *Universal Reinforcement Learning* | `Coalgebras.lean`, `UniversalRL.lean` | Cadenas de Markov, MDP, operadores de Bellman, testigos de coálgebra final, *information fields* de URL | Construye la capa de RL sobre la infraestructura coalgebraica compartida y de tipo UDM. |
| *Deep URL with Geometric Transformers* | `DeepURL.lean` | Residuos coalgebraicos, pérdidas estructurales, clases de hipótesis restringidas | Capítulo más reciente incorporado a la formalización sincronizada. |
| *Consciousness* | `ToposConsciousness.lean`, `UniversalDecision.lean` | Estructura de lenguaje de álgebra de Heyting, regla de conjunción para una relación abstracta de *forcing*, objetos UDM e instancia de límites finitos para coálgebras de comónada | Sólo andamiaje parcial: no certifica que las coálgebras formen un topos ni que la arquitectura modele la conciencia biológica. |

### Declaration-Level Crosswalk for the Newer Chapters (pp. 448–450)

| Ubicación en el libro | Concepto o enunciado del libro | Declaración(es) Lean | Archivo Lean y salvedad, si la hay |
|---|---|---|---|
| *Homotopy in Language and Causal Inference*; *Model Categories for Causality and Language* (p. 448) | Primitivas simpliciales para razonar sobre familias de paráfrasis, bordes y comportamiento de *horn-filling* | `IsDegenerate`, `SSet.boundary`, `SSet.horn` | `SimplicialSets.lean` |
| *Model Categories for Causality and Language* (p. 448) | Problemas de levantamiento y propiedades izquierda/derecha que subyacen al lenguaje de cofibraciones y fibraciones de las categorías de modelos | `LiftingProblem`, `LiftingSolution`, `HasLLP`, `HasRLP`, `example13_llp_specific`, `example14_rlp_specific` | `LiftingProblems.lean` |
| *Homotopy in Language and Causal Inference* (p. 448) | Andamiaje sintáctico y semántico para el lenguaje, reutilizado al tratar sensibilidad a paráfrasis y completación semántica | `LLMSyntaxCat`, `LLMSemanticCat`, `KNNLLMCat`, `KNNLLMCat.combinedDist_lambda_zero`, `KNNLLMCat.combinedDist_lambda_one` | `TransformerCategory.lean` |
| *Universal Decisions with Kan Extensions* (p. 448) | Objetos de decisión universal y capa básica de *information fields* | `UDMObj`, `InformationField`, `InformationField.empty_mem`, `InformationField.IsSubField` | `UniversalDecision.lean` |
| *Universal Decisions with Kan Extensions* (p. 448) | Modelos intrínsecos de tipo Witsenhausen, *information fields* de agentes y perfiles de estrategias | `WitsenhausenModel`, `WitsenhausenModel.agentInfoField`, `WitsStrategyProfile`, `witsEvalCost` | `UniversalDecision.lean` |
| *Predictive State Representations in a Topos*, extracción de flujos de trabajo (p. 449) | Flujos de trabajo operacionales como planes parcialmente ordenados con linealizaciones | `OperationalPlan`, `Linearization`, `PlanHom` | `BasketRocket.lean` |
| *Predictive State Representations in a Topos*, BASKET (p. 449) | Interfaz de extracción de flujos desde texto para planes normalizados | `BasketExtractor` | `BasketRocket.lean` |
| *Predictive State Representations in a Topos*, selección ROCKET (p. 449) | Selección de flujos alineada con el resultado y optimalidad del plan elegido | `RocketSelection`, `RocketSelection.chosen_is_optimal` | `BasketRocket.lean` |
| *Predictive State Representations in a Topos*, normalización (p. 449) | La normalización preserva planes completos respecto del valor | `RocketNormalization`, `RocketNormalization.normalized_plan_value_complete` | `BasketRocket.lean` |
| Teorema 21 (p. 449) | Pegado de estados predictivos locales en una sección predictiva global, al estilo de descenso | `PredictiveCover`, `HasGlobalSection`, `overlapMismatch_eq_zero_of_globalSection` | `PredictiveStateTopos.lean` |
| *Predictive State Representations in a Topos*, definiciones de discrepancia (p. 449) | Estructura de cociclo postulada por separado y suma escalar no negativa de normas de discrepancia por pares | `PredictiveObstructionClass`, `obstructionIndex`, `obstructionIndex_nonneg` | `PredictiveStateTopos.lean`: no prueba que toda discrepancia computada defina una clase de cohomología no trivial. |
| *Predictive State Representations in a Topos*, especialización a un contexto (p. 449) | Reducción de la formulación con haces al caso clásico de PSR | `classical_psr_special_case` | `PredictiveStateTopos.lean` |
| *Universal Reinforcement Learning*, definiciones de base y ecuaciones de Bellman (p. 450) | Cadenas de Markov, MDP, políticas deterministas, operadores de Bellman | `MarkovChain`, `MDP`, `DeterministicPolicy`, `BellmanOperator`, `bellman_fixed_point_equation` | `UniversalRL.lean` |
| Computación distribuida asíncrona en URL (p. 450) | Las actualizaciones por componentes preservan invariantes de caja en esquemas asíncronos | `ComponentBox`, `InComponentBox`, `updateComponent`, `updateComponent_preserves_box` | `UniversalRL.lean` |
| Secciones de URL coalgebraico (p. 450) | Arquitecturas diagramáticas de URL y unicidad de aplicaciones a testigos finales | `URLArchitecture`, `FinalCoalgebraWitness`, `FinalCoalgebraWitness.hom_ext` | `UniversalRL.lean` |
| *Information fields* en los capítulos sobre URL y conciencia (p. 450) | URL reutiliza la capa de *information fields* de UDM | `URLInformationField`, `URLInformationField.empty_mem` | `UniversalRL.lean` |
| *Deep URL with Geometric Transformers*, panorama (p. 450) | Modelos neuronales como morfismos aproximados de coálgebras | `DeepURLModel`, `coalgebraResidual`, `coalgebraResidual_eq_zero_of_exact` | `DeepURL.lean` |
| *Deep URL with Geometric Transformers*, pérdida estructural (p. 450) | Pérdidas estructurales GT/DB y descomposición del objetivo total | `TransitionGraph`, `structuralLoss`, `structuralLoss_nonneg`, `totalLoss`, `totalLoss_nonneg` | `DeepURL.lean` |
| *Deep URL with Geometric Transformers*, hipótesis estructurales (p. 450) | Restricción de la clase de hipótesis neuronales mediante restricciones estructurales exactas | `HypothesisClass`, `constrainedHypothesisClass`, `constrainedHypothesisClass_subset`, `hypothesis_restriction` | `DeepURL.lean` |

### Protocolo de mantenimiento (p. 450)

1. Incluir cada capítulo formalizado en el mapa de módulos.
2. Registrar cada teorema numerado central con el nombre Lean vigente y el alcance efectivo, por ejemplo si sólo se formalizó el núcleo de límites finitos.
3. Etiquetar cada definición o teorema destinado a Lean, o incluir su declaración correspondiente en el *crosswalk*.
4. Al añadir un módulo, sincronizar `CatagiProofs.lean`, este capítulo y el `README.md` del repositorio.
5. Mantener `CatagiProofs.pdf` como inventario definitivo de declaraciones; el capítulo es el puente de lectura entre exposición y artefacto formal.

## Cautelas del propio autor

El desarrollo formaliza sólo partes de la estructura matemática: categorías, funtores, adjunciones, infraestructura simplicial y de levantamiento, haces, coálgebras, objetos de decisión universal, construcciones causales, pegado predictivo y RL coalgebraico. No formaliza gráficos empíricos, tablas numéricas ni detalles de implementación de los sistemas experimentales (p. 445). Las otras restricciones explícitas se mantienen en las tres tablas.

## Referencias a trabajos previos

De Moura et al. (2015), Lean; The mathlib Community (2020), Mathlib; Mac Lane (1971) y Riehl (2017), referencias categóricas (p. 450).
