import Mathlib.LinearAlgebra.Matrix.Permutation
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# A1. Softmax y permutaciones (enunciado)

Fuente: propuesta propia del proyecto (README, etapa E6, objetivo A1). El enunciado informal es
`softmax(P A Pᵀ) = P softmax(A) Pᵀ`, con softmax aplicado por filas y `P` matriz de
permutación. No es un resultado de GAIA ni de *Categories for AGI*: es el primer paso hacia la
equivariancia de la autoatención (A2) y del bloque Transformer (A3).

Mathlib no tiene softmax ni atención (ver `notas/consultas/02-auditoria-catagi-y-mathlib.md`),
así que se definen acá. Lo demás es de Mathlib: matrices `Matrix n n ℝ`, la matriz de
permutación `Equiv.Perm.permMatrix` y la transpuesta `Matrix.transpose`.

Decisiones de formalización (reconstrucción propia):

* **Softmax de un vector.** Para `v : n → ℝ` con `n` finito,
  `softmax v i = exp (v i) / ∑ j, exp (v j)`, la definición usual (sin temperatura ni
  escalado `1/√d`, que en A2 van fuera del softmax).
* **Por filas.** `softmaxFilas A` aplica `softmax` a cada fila de `A : Matrix m n ℝ`, como en
  la atención `softmax(Q Kᵀ) V`. Se define para matrices rectangulares para que A2 pueda
  usarla, aunque A1 sólo la usa en matrices cuadradas.
* **Escalares reales.** El softmax del Transformer es real; no se generaliza a otro cuerpo.
* **Índices.** `n` es un tipo finito cualquiera (con igualdad decidible, que pide
  `permMatrix`), no necesariamente `Fin k`. No se pide `n` no vacío: si `n` es vacío las dos
  matrices son la matriz vacía.
* **La permutación.** `P = σ.permMatrix ℝ` para una `σ : Equiv.Perm n` arbitraria. Es la
  matriz de permutación de Mathlib; con la convención de Mathlib `(P * A * Pᵀ) i j =
  A (σ i) (σ j)`, pero el enunciado no depende de la convención: vale para toda `σ`.
* El enunciado es exactamente el de la fuente (misma forma `P A Pᵀ`, `P` cuadrada del mismo
  tamaño que `A`). No es más débil ni más fuerte.
-/

namespace LeanGaia.Transformer

open Matrix

universe u v

/-- **Softmax** de un vector real `v : n → ℝ` (con `n` finito):
`softmax v i = exp (v i) / ∑ j, exp (v j)`.

Definición usual (Bridle 1990; Vaswani et al. 2017, «Attention Is All You Need», §3.2.1).
Mathlib no la tiene (ver `notas/consultas/02-auditoria-catagi-y-mathlib.md`), por eso se
define acá. -/
noncomputable def softmax {n : Type u} [Fintype n] (v : n → ℝ) : n → ℝ :=
  fun i => Real.exp (v i) / ∑ j, Real.exp (v j)

/-- **Softmax por filas** de una matriz real `A : Matrix m n ℝ`: la fila `i` del resultado es
`softmax` de la fila `i` de `A`. Es el softmax que aparece en la atención
`softmax(Q Kᵀ / √d) V` (Vaswani et al. 2017, §3.2.1). -/
noncomputable def softmaxFilas {m : Type u} {n : Type v} [Fintype n] (A : Matrix m n ℝ) :
    Matrix m n ℝ :=
  Matrix.of fun i => softmax (A i)

/-- **A1. Softmax y permutaciones.**

Enunciado informal (README, objetivo A1; propuesta propia): para toda matriz cuadrada real
`A` y toda matriz de permutación `P` del mismo tamaño,
`softmax(P A Pᵀ) = P softmax(A) Pᵀ`, con softmax aplicado por filas.

Formalización: para todo tipo finito `n`, toda permutación `σ` de `n` y toda
`A : Matrix n n ℝ`, con `P = σ.permMatrix ℝ`,
`softmaxFilas (P * A * Pᵀ) = P * softmaxFilas A * Pᵀ`. Es el mismo enunciado de la fuente. -/
def SoftmaxPermutacion : Prop :=
  ∀ (n : Type u) [Fintype n] [DecidableEq n] (σ : Equiv.Perm n) (A : Matrix n n ℝ),
    softmaxFilas (σ.permMatrix ℝ * A * (σ.permMatrix ℝ)ᵀ) =
      σ.permMatrix ℝ * softmaxFilas A * (σ.permMatrix ℝ)ᵀ

end LeanGaia.Transformer
