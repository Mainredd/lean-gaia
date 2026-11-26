import LeanGaia.Enunciados.Dynamics.ActualizacionesCuadraticas
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pi

/-!
# T6. Actualizaciones cuadráticas (prueba)

Punto 1: se escribe la pérdida en coordenadas, `½ ∑ᵢ ∑ⱼ pᵢ Qᵢⱼ pⱼ - ∑ᵢ bᵢ pᵢ`, se deriva
término a término (`HasFDerivAt.fun_sum`, `HasFDerivAt.mul`) y la simetría de `Q` junta los
dos términos de la regla del producto en `(Q p) ⬝ᵥ w`.

Punto 2: `r T_σ(p) = r p - η_σ r Q_σ p + η_σ r b_σ` y `T_τ(r p) = r p - η_τ Q_τ r p + η_τ b_τ`.
En `p = 0` sale la condición sobre `b`; restándola queda `η_σ (r Q_σ) p = η_τ (Q_τ r) p` para
todo `p`, que equivale a la igualdad de matrices (`Matrix.ext_of_mulVec_single`). La vuelta
es un cálculo directo.
-/

namespace LeanGaia.Cuadraticas

open Matrix

universe u v

/- Se despliegan las definiciones con estos `rfl` en vez de `simp [perdidaCuadratica]`, para no
generar en este módulo lemas públicos `eq_1` que `scripts/Verificar.lean` rechazaría. -/
private lemma perdida_def {ι : Type u} [Fintype ι] (Q : Matrix ι ι ℝ) (b p : ι → ℝ) :
    perdidaCuadratica Q b p = (1 / 2 : ℝ) * (p ⬝ᵥ (Q *ᵥ p)) - b ⬝ᵥ p := rfl

private lemma act_def {ι : Type u} [Fintype ι] [DecidableEq ι] (η : ℝ) (Q : Matrix ι ι ℝ)
    (b p : ι → ℝ) : actualizacionCuadratica η Q b p = (1 - η • Q) *ᵥ p + η • b := rfl

private lemma perdida_eq {ι : Type u} [Fintype ι] (Q : Matrix ι ι ℝ) (b : ι → ℝ) :
    perdidaCuadratica Q b =
      fun p => (1 / 2 : ℝ) * ∑ i, ∑ j, p i * (Q i j * p j) - ∑ i, b i * p i := by
  funext p
  rw [perdida_def]
  simp [ dotProduct, mulVec, Finset.mul_sum]

private lemma hasFDerivAt_perdida {ι : Type u} [Fintype ι] (Q : Matrix ι ι ℝ) (b : ι → ℝ)
    (p : ι → ℝ) :
    HasFDerivAt (perdidaCuadratica Q b)
      ((1 / 2 : ℝ) • ∑ i, ∑ j,
          (p i • (Q i j • ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : ι => ℝ) j) +
            (Q i j * p j) • ContinuousLinearMap.proj i) -
        ∑ i, b i • ContinuousLinearMap.proj i) p := by
  rw [perdida_eq]
  apply HasFDerivAt.sub
  · apply HasFDerivAt.const_mul
    apply HasFDerivAt.fun_sum; intro i _
    apply HasFDerivAt.fun_sum; intro j _
    exact (hasFDerivAt_apply i p).mul ((hasFDerivAt_apply j p).const_mul _)
  · apply HasFDerivAt.fun_sum; intro i _
    exact (hasFDerivAt_apply i p).const_mul _

private lemma punto1 {ι : Type u} [Fintype ι] [DecidableEq ι] (Q : Matrix ι ι ℝ) (b : ι → ℝ)
    (η : ℝ) (hQ : Q.IsSymm) (p : ι → ℝ) :
    DifferentiableAt ℝ (perdidaCuadratica Q b) p ∧
      (∀ w : ι → ℝ, fderiv ℝ (perdidaCuadratica Q b) p w = (Q *ᵥ p - b) ⬝ᵥ w) ∧
      actualizacionCuadratica η Q b p = p - η • (Q *ᵥ p - b) := by
  have h := hasFDerivAt_perdida Q b p
  refine ⟨h.differentiableAt, fun w => ?_, ?_⟩
  · rw [h.fderiv]
    have hs : ∀ i j, Q i j = Q j i := fun i j => by
      simpa using congrFun (congrFun hQ j) i
    simp only [ContinuousLinearMap.sub_apply, ContinuousLinearMap.smul_apply,
      ContinuousLinearMap.sum_apply, ContinuousLinearMap.add_apply,
      ContinuousLinearMap.proj_apply, smul_eq_mul, Finset.sum_add_distrib]
    rw [Finset.sum_comm (f := fun i j => p i * (Q i j * w j))]
    simp only [dotProduct, mulVec, Pi.sub_apply, sub_mul, Finset.sum_sub_distrib,
      Finset.sum_mul]
    have : ∑ y, ∑ x, p x * (Q x y * w y) = ∑ i, ∑ j, Q i j * p j * w i := by
      refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
      rw [hs j i]; ring
    rw [this]; ring
  · rw [act_def]
    simp [sub_mulVec, smul_mulVec, smul_sub]
    abel

private lemma punto2 {ι : Type u} {κ : Type v} [Fintype ι] [DecidableEq ι] [Fintype κ]
    [DecidableEq κ] (Qσ : Matrix ι ι ℝ) (bσ : ι → ℝ) (ησ : ℝ)
    (Qτ : Matrix κ κ ℝ) (bτ : κ → ℝ) (ητ : ℝ) (r : Matrix κ ι ℝ) :
    Function.Semiconj (r *ᵥ ·) (actualizacionCuadratica ησ Qσ bσ)
        (actualizacionCuadratica ητ Qτ bτ) ↔
      ησ • (r * Qσ) = ητ • (Qτ * r) ∧ ησ • (r *ᵥ bσ) = ητ • bτ := by
  have key : ∀ p, r *ᵥ actualizacionCuadratica ησ Qσ bσ p =
      r *ᵥ p - (ησ • (r * Qσ)) *ᵥ p + ησ • (r *ᵥ bσ) := by
    intro p
    rw [act_def]
    simp [sub_mulVec, mulVec_add, mulVec_sub, mulVec_smul,
      smul_mulVec, mulVec_mulVec]
  have key' : ∀ p, actualizacionCuadratica ητ Qτ bτ (r *ᵥ p) =
      r *ᵥ p - (ητ • (Qτ * r)) *ᵥ p + ητ • bτ := by
    intro p
    rw [act_def, mulVec_mulVec, Matrix.sub_mul, Matrix.one_mul,
      Matrix.smul_mul, sub_mulVec]
  constructor
  · intro h
    have hb : ησ • (r *ᵥ bσ) = ητ • bτ := by
      have : r *ᵥ _ = _ := h 0
      rw [key, key'] at this
      simpa using this
    refine ⟨?_, hb⟩
    apply Matrix.ext_of_mulVec_single
    intro j
    have : r *ᵥ _ = _ := h (Pi.single j 1)
    rw [key, key', hb] at this
    exact sub_right_injective (add_right_cancel this)
  · rintro ⟨hQ, hb⟩ p
    show r *ᵥ _ = _
    rw [key, key', hQ, hb]

theorem actualizacionesCuadraticas : ActualizacionesCuadraticas.{u, v} :=
  ⟨fun _ _ _ Q b η hQ p => punto1 Q b η hQ p,
    fun _ _ _ _ _ _ Qσ bσ ησ Qτ bτ ητ r => punto2 Qσ bσ ησ Qτ bτ ητ r⟩

end LeanGaia.Cuadraticas
