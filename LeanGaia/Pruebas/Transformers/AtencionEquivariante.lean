import LeanGaia.Enunciados.Transformers.AtencionEquivariante

/-!
# A2. Autoatención equivariante (prueba)

Multiplicar a izquierda por `P = σ.permMatrix ℝ` reindexa las filas por `σ`:
`P * X = X.submatrix σ id`. Entonces `Q` y `V` se reindexan por filas, `Q Kᵀ` por filas y
columnas (`submatrix σ σ`), el softmax por filas conmuta con esa reindexación (la suma de
exponenciales de una fila no cambia al reordenarla, `Equiv.sum_comp`) y el producto final
`softmax(·) V` queda reindexado por filas, es decir, multiplicado a izquierda por `P`.
-/

namespace LeanGaia.Transformer

open Matrix

universe u

/-- Multiplicar a izquierda por la matriz de permutación es reindexar las filas por `σ`. -/
private lemma permMatrix_mul {n m : Type u} [Fintype n] [DecidableEq n] (σ : Equiv.Perm n)
    (X : Matrix n m ℝ) :
    σ.permMatrix ℝ * X = X.submatrix σ id := by
  rw [Equiv.Perm.permMatrix, PEquiv.toMatrix_toPEquiv_mul]

/-- El softmax por filas conmuta con reindexar filas y columnas por una permutación. -/
private lemma softmaxFilas_submatrix {n : Type u} [Fintype n] (σ : Equiv.Perm n)
    (A : Matrix n n ℝ) :
    softmaxFilas (A.submatrix σ σ) = (softmaxFilas A).submatrix σ σ := by
  ext i j
  show Real.exp (A (σ i) (σ j)) / ∑ k, Real.exp (A (σ i) (σ k)) =
    Real.exp (A (σ i) (σ j)) / ∑ k, Real.exp (A (σ i) k)
  congr 1
  exact Equiv.sum_comp σ (fun k => Real.exp (A (σ i) k))

theorem atencionEquivariante : AtencionEquivariante.{u} := by
  intro n d k e _ _ _ _ σ WQ WK WV X
  delta atencion
  simp only [permMatrix_mul]
  have hQ : X.submatrix σ id * WQ = (X * WQ).submatrix σ id := by
    simpa using (Matrix.submatrix_mul X WQ σ (id : d → d) id Function.bijective_id).symm
  have hK : X.submatrix σ id * WK = (X * WK).submatrix σ id := by
    simpa using (Matrix.submatrix_mul X WK σ (id : d → d) id Function.bijective_id).symm
  have hV : X.submatrix σ id * WV = (X * WV).submatrix σ id := by
    simpa using (Matrix.submatrix_mul X WV σ (id : d → d) id Function.bijective_id).symm
  rw [hQ, hK, hV, transpose_submatrix,
    ← Matrix.submatrix_mul _ _ σ id σ Function.bijective_id]
  have hS : ∀ (c : ℝ) (M : Matrix n n ℝ), c • M.submatrix σ σ = (c • M).submatrix σ σ :=
    fun _ _ => rfl
  rw [hS, softmaxFilas_submatrix, Matrix.submatrix_mul _ _ σ σ id σ.bijective]

end LeanGaia.Transformer
