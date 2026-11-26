import LeanGaia.Enunciados.Transformers.BloqueEquivariante
import LeanGaia.Pruebas.Transformers.AtencionEquivariante

/-!
# A3. Bloque Transformer equivariante (prueba)

Con `P = τ.permMatrix ℝ`, multiplicar a izquierda por `P` es reindexar las filas por `τ`
(`P * X = X.submatrix τ id`). Cada cabeza es equivariante (A2, `atencionEquivariante`), así que
`Concat(H_1, …, H_h)` se reindexa por filas; multiplicar a derecha por `W_O`, `W_1` o `W_2`,
sumar, aplicar `σ` coeficiente a coeficiente y sumar un sesgo replicado en cada fila conmutan
con reindexar filas. Por lo tanto `bloque p (P X)` es `bloque p X` con las filas reindexadas
por `τ`, es decir, `P * bloque p X`.
-/

namespace LeanGaia.Transformer

open Matrix

universe u

/-- Multiplicar a izquierda por la matriz de permutación es reindexar las filas por `τ`. -/
private lemma permMatrix_mul' {n m : Type u} [Fintype n] [DecidableEq n] (τ : Equiv.Perm n)
    (X : Matrix n m ℝ) :
    τ.permMatrix ℝ * X = X.submatrix τ id := by
  rw [Equiv.Perm.permMatrix, PEquiv.toMatrix_toPEquiv_mul]

/-- Reindexar filas conmuta con multiplicar a derecha. -/
private lemma submatrix_mul' {n m o : Type u} [Fintype m] (τ : Equiv.Perm n)
    (A : Matrix n m ℝ) (B : Matrix m o ℝ) :
    A.submatrix τ id * B = (A * B).submatrix τ id := by
  ext i j
  rfl

/-- `Concat(H_1, …, H_h)` es equivariante, por A2 aplicado a cada cabeza. -/
private lemma concatCabezas_submatrix {n ι d k e f : Type u} [Fintype n] [DecidableEq n]
    [Fintype d] [Fintype k] (p : ParametrosBloque ι d k e f) (τ : Equiv.Perm n)
    (X : Matrix n d ℝ) :
    concatCabezas p (X.submatrix τ id) = (concatCabezas p X).submatrix τ id := by
  ext t ic
  have h := atencionEquivariante n d k e τ (p.WQ ic.1) (p.WK ic.1) (p.WV ic.1) X
  rw [permMatrix_mul', permMatrix_mul'] at h
  exact congrFun (congrFun h t) ic.2

theorem bloqueEquivariante : BloqueEquivariante.{u} := by
  intro n ι d k e f _ _ _ _ _ _ _ p τ X
  rw [permMatrix_mul', permMatrix_mul']
  delta bloque
  simp only [concatCabezas_submatrix, submatrix_mul']
  ext i j
  simp [Matrix.add_apply, Matrix.mul_apply, Matrix.map_apply, Matrix.replicateRow_apply,
    Matrix.submatrix_apply]

end LeanGaia.Transformer
