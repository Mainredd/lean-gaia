# Auditoría de `catagi` y relevamiento de Mathlib

Fecha: 2026-11-25.

- Repositorio auditado: <https://github.com/sridharmahadevan/catagi>, commit
  `8ce79cdc9496` (2026-04-11), carpeta `proofs/`. Es el que cita el libro (p. 445).
- Mathlib: commit `cd20542ace92`, el que fija `catagi` y este proyecto.
- Lean: `v4.29.0-rc6`.

**Alcance.** Se compiló el repositorio completo y se leyeron enteros los módulos
`LearnCategory`, `TransformerCategory`, `SimplicialSets`, `LiftingProblems`,
`Coalgebras`, `UniversalRL`, `DynamicCompositionality`, `CommutatorBounds`,
`YonedaAttention` y `DeepURL`. Los módulos de causalidad, topos y decisión sólo
se inventariaron.

## 1. Datos del repositorio

- 25 módulos, unas 3.900 líneas.
- 64 `theorem`, 2 `lemma`, 0 `sorry`, 0 `axiom` (conteo sin comentarios).
- `lake build`: 2.742 trabajos, sin errores.
- Es anterior al libro (abril contra agosto–septiembre de 2026); la numeración
  de definiciones no coincide del todo.
- Existe una versión previa, <https://github.com/sdwfrost/catagi> (2026-03-24,
  21 módulos), que es la que cita el reporte de `fuentes/`. No fue auditada.

Que compile sin `sorry` confirma que las pruebas son válidas para lo enunciado.
Lo enunciado es, en lo que nos interesa, mucho más débil que el libro.

## 2. Qué dice y qué prueba

| Módulo | Qué anuncia | Qué prueba de verdad |
|---|---|---|
| `LearnCategory` | «Backprop functor (fully proved)» | La equivalencia entre learners compara sólo la implementación $I$; ignora update y request. No hay derivadas, gradiente, $\epsilon$ ni función de error. El funtor probado es, en los hechos, quedarse con $I$ |
| `TransformerCategory` | Categoría $\mathcal C_T$ | La categoría de todas las funciones entre arreglos de `Float`. Sin atención ni equivarianza; `Float` no es $\mathbb R$ |
| `SimplicialSets` | Defs. 33, 37–40 | Una definición propia (símplice degenerado); el resto son `#check` a Mathlib. Ningún teorema sobre horns o nervio |
| `LiftingProblems` | Ejemplos 13–14 | Define lifting (Mathlib ya lo tiene) y prueba un caso con `Fin 1` y `Fin 2`, no el «si y sólo si sobreyectiva» del libro |
| `Coalgebras` | Categoría de coálgebras | Redefine lo que Mathlib ya trae. No está Lambek |
| `UniversalRL` | Bellman, coálgebra final | Define el operador y prueba que un punto fijo cumple la ecuación (desplegar la definición). No están la contracción ni Banach: no está el Teorema 29 del libro |
| `CommutatorBounds` | Lemas 2–3 | Cotas por desigualdad triangular; un comentario del código dice «weakened» respecto del libro |
| `DynamicCompositionality` | Def. 41 | Definiciones y hechos inmediatos (no negatividad, simetría, cero si y sólo si conmutan) |
| `YonedaAttention` | Atención como Yoneda | Una estructura con un campo `attn`; ningún teorema. El lema de Yoneda es el de Mathlib |
| `DeepURL` | Restricción de hipótesis | Hechos inmediatos sobre subconjuntos y sumas no negativas |

El propio libro (pp. 445–450) llama al repositorio «partial structural
companion» y admite, entre otras cosas, que el teorema de densidad está sólo
especificado y que `comonad_coalgebras_topos` prueba límites finitos, no que la
categoría sea un topos.

## 3. Qué existe ya en Mathlib

Contra los objetivos T1–T10 del reporte de `fuentes/`:

| Objetivo | Estado | Declaración |
|---|---|---|
| T1. Categoría de sistemas dinámicos (coálgebras) | Ya está | `CategoryTheory.Endofunctor.Coalgebra`, con funtor de olvido; Lambek es `Coalgebra.Terminal.str_isIso` |
| T2. Compatibilidad simplicial–coalgebraica | No encontrado | `SimplicialObject` existe; la correspondencia habría que escribirla |
| T3. Compatibilidad de iteraciones | Ya está | `Function.Semiconj.iterate_right` |
| T4. Preservación de puntos fijos | Ya está | `Function.IsFixedPt.map` |
| T5. Dinámicas sobre límites | No está | Mathlib tiene límites para coálgebras de una comónada (`CategoryTheory/Monad/Limits.lean`), que es otro objeto |
| T6. Actualizaciones cuadráticas | Sin relevar | — |
| T7. Convergencia compatible | Casi | Banach está: `ContractingWith.fixedPoint`, `fixedPoint_unique`, `tendsto_iterate_fixedPoint`. La compatibilidad es corta |
| T8. Incompatibilidad aproximada | Cercano | `ContractingWith.dist_fixedPoint_fixedPoint_of_dist_le'`; el enunciado exacto es nuevo |
| T9. Obstrucciones al levantamiento | Sin relevar | — |
| T10. Invariancia homotópica | Sin relevar | — |

Otra infraestructura disponible: `SSet.horn`, `SSet.Quasicategory`,
`SSet.KanComplex`, que el nervio de una categoría es una cuasicategoría
(`CategoryTheory.Nerve.quasicategory`), y `CategoryTheory.HasLiftingProperty`.

Sin resultados en una búsqueda por nombre sobre todo Mathlib:

- `Para`, `Learn`, `Learner`, retropropagación;
- `softmax`, atención.

## 4. Conclusión

No hay nada en `catagi` que convenga usar como base. Lo reutilizable está en
Mathlib. Terreno libre, ni en `catagi` ni en Mathlib:

1. $\mathcal C_T$ con equivarianza, y la prueba de que el bloque de atención es
   equivariante por permutaciones.
2. `Learn` con la relación de equivalencia completa y el funtor
   $L_{\epsilon,e}$ de Fong–Spivak–Tuyéras con derivadas.
3. Cualquier puente entre la capa simplicial, las coálgebras y el aprendizaje
   (T2, T5).

T1, T3, T4 y T7 sirven para aprender el flujo de trabajo, no como resultados.
