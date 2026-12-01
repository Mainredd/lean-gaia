import LeanGaia.Enunciados.Foundations.AprendicesCoalgebras
import Mathlib.CategoryTheory.Limits.Preserves.Basic
import Mathlib.CategoryTheory.Limits.Shapes.BinaryProducts
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Cospan
import Mathlib.CategoryTheory.Limits.Shapes.Terminal

/-!
# Q15.1. El funtor de aprendices preserva pullbacks (enunciado)

Fuentes:

* «Reporte sobre GAIA» (documento de trabajo), §5.6: «Consideremos un diagrama de coalgebras
  `P₁ → P₁₂ ← P₂`. […] Si el endofuntor `F` preserva el pullback correspondiente, se puede
  construir una estructura coalgebraica sobre `P` compatible con las proyecciones», y el pedido
  de «identificar cuándo las hipótesis son razonables». El endofuntor es el de §5.1, segunda
  construcción: `F(X) = (A → B) × (X × A)^{A×B}`.

Objetivo Q15.1 de `hoja-de-ruta.toml`, primer paso de la pregunta abierta P15.

## Lo que dice la fuente

El informe da la hipótesis («si `F` preserva el pullback correspondiente») y pide ver cuándo es
razonable. No dice si el endofuntor de §5.1 la cumple, ni habla del objeto terminal ni de los
productos. Los tres puntos de este enunciado son reconstrucción propia: la verificación para
`F_{A,B}` y los dos criterios que marcan el borde (terminal y productos binarios).

## Decisiones de formalización (reconstrucción propia)

* **El funtor** es `funtorAprendiz A B : Type u ⥤ Type u` de Q1.1
  (`LeanGaia.AprendicesCoalgebras`), sin cambios. No se define nada nuevo.
* **«Preserva pullbacks»** es `PreservesLimitsOfShape WalkingCospan` de Mathlib: `F` manda todo
  cono límite de todo cospan `X₁ ⟶ X₁₂ ⟵ X₂` de tipos en un cono límite. Es la forma que pide la
  hipótesis de T5 (`LeanGaia.Limites.DinamicasSobreLimites`, que usa `PreservesLimit` del
  diagrama subyacente): con ella, T5 se aplica a todo cospan de coálgebras de `F_{A,B}`.
* **«Preserva el objeto terminal»** es `PreservesLimit (Functor.empty.{0} (Type u))`, la
  convención de Mathlib (`Limits.IsTerminal.isTerminalObj`, `Limits.preservesTerminal_of_iso`).
* **«Tiene exactamente un elemento»** es `Nonempty (Unique _)`; **«es vacío»**, `IsEmpty _`;
  **«tiene al menos dos elementos»**, `Nontrivial _`.
* **«No preserva productos binarios (ya falla con dos copias del terminal)»**: se enuncia la
  forma fuerte, sobre un solo diagrama: `F` no preserva el producto `PUnit × PUnit`
  (`PreservesLimit (pair PUnit PUnit)`). De ahí sale que no vale
  `PreservesLimitsOfShape (Discrete WalkingPair)`.
* **Recíproca del punto 3.** Se agrega que, fuera de las hipótesis del punto 3 (`A` vacío, `B`
  vacío, o los dos con exactamente un elemento), `F_{A,B}` sí preserva todos los productos
  binarios. Con eso el punto 3 queda como criterio exacto, igual que el 2, y se ve que sus
  hipótesis no sobran: con `B` vacío y `A` no vacío, `F_{A,B}` es constante en el tipo vacío,
  preserva productos binarios y no preserva el terminal.

## En qué difiere de la fuente y del objetivo

* Respecto del informe: es más específico (el informe no afirma nada de esto para `F_{A,B}`).
* Respecto del enunciado informal del objetivo: el punto 3 es más fuerte en dos sentidos (falla
  ya en `pair PUnit PUnit`, y se agrega la recíproca).
* Cuando `A` y `B` son no vacíos y al menos uno tiene dos elementos distintos, el fallo en
  `PUnit × PUnit` impide aplicar T5 de manera general a los productos binarios de aprendices.
  Un par concreto puede tener producto. Por ejemplo, una coálgebra subterminal es el producto
  de dos copias de sí misma, con la identidad como ambas proyecciones.
-/

namespace LeanGaia.PreservacionFuntorAprendiz

open CategoryTheory CategoryTheory.Limits
open LeanGaia.AprendicesCoalgebras

universe u

/-- **Q15.1. El funtor de aprendices preserva pullbacks.**

Enunciado informal (objetivo Q15.1 de `hoja-de-ruta.toml`): sea
`F_{A,B}(X) = (A → B) × (A × B → X × A)` el endofuntor de tipos de Q1.1 (`funtorAprendiz A B`).

1. `F_{A,B}` preserva pullbacks: para todo cospan `X₁ ⟶ X₁₂ ⟵ X₂` de tipos, la imagen por
   `F_{A,B}` de un pullback es un pullback.
2. `F_{A,B}` preserva el objeto terminal si y sólo si `A` es vacío o `A` y `B` tienen
   exactamente un elemento cada uno.
3. Si `A` y `B` no son vacíos y alguno de los dos tiene al menos dos elementos, `F_{A,B}` no
   preserva productos binarios: ya no preserva el producto de dos copias del terminal.
   Recíprocamente (agregado propio), si `A` es vacío, o `B` es vacío, o los dos tienen
   exactamente un elemento, `F_{A,B}` preserva todos los productos binarios.

La hipótesis de T5 vale para todo pullback de aprendices. En el régimen del punto 3
(`A` y `B` no vacíos y alguno no trivial), el fallo en `PUnit × PUnit` impide deducir
de T5 un producto para todo par de aprendices. La existencia del producto de un par
concreto, por ejemplo dos copias de una coálgebra subterminal, es compatible con ese fallo.

Fuente: «Reporte sobre GAIA», §5.6 (la hipótesis «si el endofuntor `F` preserva el pullback
correspondiente» y el pedido de «identificar cuándo las hipótesis son razonables») y §5.1 (el
endofuntor). Los tres puntos son reconstrucción propia; el informe no los afirma.

Diferencias con el enunciado informal: el punto 3 es más fuerte (falla en el diagrama
`pair PUnit PUnit`, y se agrega la recíproca). -/
def FuntorAprendizPreservaPullbacks : Prop :=
  ∀ A B : Type u,
    -- 1. preserva pullbacks
    PreservesLimitsOfShape WalkingCospan (funtorAprendiz A B) ∧
    -- 2. preserva el terminal sii `A` es vacío o `A` y `B` tienen un solo elemento
    (PreservesLimit (Functor.empty.{0} (Type u)) (funtorAprendiz A B) ↔
      IsEmpty A ∨ (Nonempty (Unique A) ∧ Nonempty (Unique B))) ∧
    -- 3. con `A`, `B` no vacíos y alguno con dos elementos, no preserva `PUnit × PUnit`
    (Nonempty A → Nonempty B → Nontrivial A ∨ Nontrivial B →
      ¬ PreservesLimit (pair (PUnit : Type u) PUnit) (funtorAprendiz A B)) ∧
    -- 3 (recíproca). en los demás casos preserva todos los productos binarios
    (IsEmpty A ∨ IsEmpty B ∨ (Nonempty (Unique A) ∧ Nonempty (Unique B)) →
      PreservesLimitsOfShape (Discrete WalkingPair) (funtorAprendiz A B))

end LeanGaia.PreservacionFuntorAprendiz
