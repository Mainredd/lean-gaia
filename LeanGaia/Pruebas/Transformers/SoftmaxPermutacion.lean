import LeanGaia.Enunciados.Transformers.SoftmaxPermutacion

/-!
# A1. Softmax y permutaciones (prueba)

Conjugar por `P = σ.permMatrix ℝ` reindexa filas y columnas por `σ`:
`P * A * Pᵀ = A.submatrix σ σ`. El softmax por filas conmuta con esa reindexación, porque la
suma de exponenciales de una fila es invariante al reordenar sus entradas
(`Equiv.sum_comp`).
-/

namespace LeanGaia.Transformer

open Matrix

universe u

/-- Conjugar por la matriz de permutación es reindexar filas y columnas por `σ`. -/
private lemma conj_permMatrix {n : Type u} [Fintype n] [DecidableEq n] (σ : Equiv.Perm n)
    (A : Matrix n n ℝ) :
    σ.permMatrix ℝ * A * (σ.permMatrix ℝ)ᵀ = A.submatrix σ σ := by
  rw [transpose_permMatrix, Equiv.Perm.permMatrix, Equiv.Perm.permMatrix,
    PEquiv.toMatrix_toPEquiv_mul, PEquiv.mul_toMatrix_toPEquiv]
  ext i j
  simp [Equiv.Perm.inv_def]

theorem softmaxPermutacion : SoftmaxPermutacion.{u} := by
  intro n _ _ σ A
  rw [conj_permMatrix, conj_permMatrix]
  ext i j
  show Real.exp (A (σ i) (σ j)) / ∑ k, Real.exp (A (σ i) (σ k)) =
    Real.exp (A (σ i) (σ j)) / ∑ k, Real.exp (A (σ i) k)
  congr 1
  exact Equiv.sum_comp σ (fun k => Real.exp (A (σ i) k))

end LeanGaia.Transformer
