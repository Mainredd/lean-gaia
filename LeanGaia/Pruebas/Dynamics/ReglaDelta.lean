import LeanGaia.Enunciados.Dynamics.ReglaDelta
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pi
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul

/-!
# Q10.1. La regla delta es la retropropagación de una capa lineal (prueba)

La biyección es la reorganización `p ↦ W(p) = matrizDeParametros p`, con inversa
`W ↦ (idx ↦ W_{finProdFinEquiv⁻¹ idx})`. La implementación coincide por definición.

**Actualización.** En coordenadas, `E(p, a, b) = ∑ⱼ (∑ₖ p_{(j,k)} aₖ - bⱼ)²/2`. Se deriva término a
término (`HasFDerivAt.fun_sum`, `HasFDerivAt.pow`) y el gradiente sale de `⟪∇g p, v⟫ = g'(p) v`,
comparando sumas reindexadas con `finProdFinEquiv`: `(∇_p E)_{(j,k)} = (W a - b)ⱼ aₖ`, es decir,
`∇_p E` es `(W a - b) aᵀ` aplanada fila por fila.

**Pedido.** `∇_a E = Wᵀ (W a - b)`, del mismo modo, y la inversa de
`y ↦ ∂e/∂x (x₀, y) = x₀ - y` es `z ↦ x₀ - z`, así que el pedido es `a - Wᵀ (W a - b)`.
-/

namespace LeanGaia.ReglaDelta

open Matrix LeanGaia.Retropropagacion
open scoped Gradient

private lemma inner_rn {K : ℕ} (w v : Rn K) : inner ℝ w v = ∑ i, w i * v i := by
  rw [PiLp.inner_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [real_inner_eq_re_inner]; simp [mul_comm]

private lemma deriv_err (x₀ y : ℝ) : deriv (fun x => errorCuadratico x y) x₀ = x₀ - y := by
  have h1 : HasDerivAt (fun x : ℝ => x - y) 1 x₀ := (hasDerivAt_id x₀).sub_const y
  have h : HasDerivAt (fun x => errorCuadratico x y) (↑2 * (x₀ - y) ^ (2 - 1) * 1 / 2) x₀ :=
    (h1.pow 2).div_const 2
  rw [h.deriv]; ring

private lemma inv_err (x₀ z : ℝ) : inversaParcial errorCuadratico x₀ z = x₀ - z := by
  unfold inversaParcial
  have hinj : Function.Injective fun y => deriv (fun x => errorCuadratico x y) x₀ := by
    intro y y' h; simp only [deriv_err] at h; linarith
  have : z = (fun y => deriv (fun x => errorCuadratico x y) x₀) (x₀ - z) := by
    simp only [deriv_err]; ring
  conv_lhs => rw [this]
  exact Function.leftInverse_invFun hinj _

private lemma grad_of {K : ℕ} {g : Rn K → ℝ} {L : Rn K →L[ℝ] ℝ} {p w : Rn K}
    (hg : HasFDerivAt g L p) (hL : ∀ v, L v = ∑ i, w i * v i) : ∇ g p = w := by
  apply ext_inner_right ℝ; intro v
  rw [show inner ℝ (∇ g p) v = fderiv ℝ g p v from InnerProductSpace.toDual_symm_apply,
    hg.fderiv, hL, inner_rn]

/-- Derivada de `∑ⱼ (Φⱼ x - cⱼ)²/2`. -/
private lemma hasFDerivAt_err {K l : ℕ} (Φ : Fin l → Rn K → ℝ) (D : Fin l → Rn K →L[ℝ] ℝ)
    (c : Fin l → ℝ) (x : Rn K) (hΦ : ∀ j, HasFDerivAt (Φ j) (D j) x) :
    HasFDerivAt (fun x => ∑ j, errorCuadratico (Φ j x) (c j))
      (∑ j, (Φ j x - c j) • D j) x := by
  apply HasFDerivAt.fun_sum; intro j _
  have h := (((hΦ j).sub_const (c j)).pow 2).const_mul (1 / 2 : ℝ)
  convert h using 1
  · funext y; unfold errorCuadratico; ring
  · ext v; simp; ring

/- Se despliegan las definiciones con estos `rfl` en vez de `simp [def]`, para no generar en
este módulo lemas públicos `eq_1` que `scripts/Verificar.lean` rechazaría. -/
private lemma mdp {m n : ℕ} (p : Rn (m * n)) (i : Fin m) (j : Fin n) :
    matrizDeParametros p i j = p (finProdFinEquiv (i, j)) := rfl

private lemma errorTotal_capa {n m : ℕ} (p : Rn (m * n)) (a : Rn n) (b : Rn m) :
    errorTotal errorCuadratico (capaLineal n m) p a b =
      ∑ j, errorCuadratico (∑ k, p (finProdFinEquiv (j, k)) * a k) (b j) := by
  unfold errorTotal
  refine Finset.sum_congr rfl fun j _ => ?_
  show errorCuadratico ((matrizDeParametros p *ᵥ WithLp.ofLp a) j) (b j) = _
  simp [mdp, mulVec, dotProduct]

private lemma grad_p {n m : ℕ} (p : Rn (m * n)) (a : Rn n) (b : Rn m) :
    ∇ (fun x : Rn (m * n) =>
        ∑ j, errorCuadratico (∑ k, x (finProdFinEquiv (j, k)) * a k) (b j)) p =
      WithLp.toLp 2 (fun idx : Fin (m * n) =>
        ((∑ k, p (finProdFinEquiv ((finProdFinEquiv.symm idx).1, k)) * a k) -
            b (finProdFinEquiv.symm idx).1) * a (finProdFinEquiv.symm idx).2) := by
  have hΦ : ∀ j, HasFDerivAt (fun x : Rn (m * n) => ∑ k, x (finProdFinEquiv (j, k)) * a k)
      (∑ k, a k • (EuclideanSpace.proj (finProdFinEquiv (j, k)) : Rn (m * n) →L[ℝ] ℝ)) p := by
    intro j
    apply HasFDerivAt.fun_sum; intro k _
    convert ((EuclideanSpace.proj (finProdFinEquiv (j, k)) :
      Rn (m * n) →L[ℝ] ℝ).hasFDerivAt (x := p)).mul_const (a k) using 1
  refine grad_of (hasFDerivAt_err _ _ _ p hΦ) fun v => ?_
  rw [← finProdFinEquiv.sum_comp]
  simp only [Equiv.symm_apply_apply, Fintype.sum_prod_type]
  simp only [ContinuousLinearMap.coe_sum', Finset.sum_apply, ContinuousLinearMap.coe_smul',
    Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  simp
  refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => ?_
  ring

private lemma grad_a {n m : ℕ} (P : Fin m → Fin n → ℝ) (a : Rn n) (b : Rn m) :
    ∇ (fun x : Rn n => ∑ j, errorCuadratico (∑ k, P j k * x k) (b j)) a =
      WithLp.toLp 2 (fun k => ∑ j, P j k * ((∑ k, P j k * a k) - b j)) := by
  have hΦ : ∀ j, HasFDerivAt (fun x : Rn n => ∑ k, P j k * x k)
      (∑ k, P j k • (EuclideanSpace.proj k : Rn n →L[ℝ] ℝ)) a := by
    intro j
    exact HasFDerivAt.fun_sum (u := Finset.univ) fun k _ =>
      ((EuclideanSpace.proj k : Rn n →L[ℝ] ℝ).hasFDerivAt (x := a)).const_mul (P j k)
  refine grad_of (hasFDerivAt_err _ _ _ a hΦ) fun v => ?_
  simp only [ContinuousLinearMap.coe_sum', Finset.sum_apply, ContinuousLinearMap.coe_smul',
    Pi.smul_apply, smul_eq_mul, Finset.mul_sum, Finset.sum_mul]
  simp
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => ?_
  ring

theorem reglaDeltaEsRetropropagacion : ReglaDeltaEsRetropropagacion := by
  intro ε n m
  let e : Rn (m * n) ≃ Matrix (Fin m) (Fin n) ℝ :=
    { toFun := matrizDeParametros
      invFun := fun W => WithLp.toLp 2
        (fun idx => W (finProdFinEquiv.symm idx).1 (finProdFinEquiv.symm idx).2)
      left_inv := fun p => by
        ext idx
        simp [mdp, -finProdFinEquiv_symm_apply]
      right_inv := fun W => by
        ext i j
        simp [mdp, -finProdFinEquiv_symm_apply] }
  refine ⟨e, fun (p : Rn (m * n)) a b => ⟨rfl, ?_, ?_⟩⟩
  · have hg := grad_p p a b
    rw [← funext fun p' => errorTotal_capa p' a b] at hg
    show matrizDeParametros p - ε • vecMulVec (matrizDeParametros p *ᵥ WithLp.ofLp a -
        WithLp.ofLp b) (WithLp.ofLp a) =
      matrizDeParametros (p - ε • ∇ _ p)
    erw [hg]
    ext i k
    simp [mdp, vecMulVec, mulVec, dotProduct, -finProdFinEquiv_symm_apply]
  · have hg := grad_a (fun j k => p (finProdFinEquiv (j, k))) a b
    rw [← funext fun a' => errorTotal_capa p a' b] at hg
    show WithLp.toLp 2 (WithLp.ofLp a - (matrizDeParametros p)ᵀ *ᵥ
        (matrizDeParametros p *ᵥ WithLp.ofLp a - WithLp.ofLp b)) =
      WithLp.toLp 2 (fun i => inversaParcial errorCuadratico (a i)
        (∇ (fun a' => errorTotal errorCuadratico (capaLineal n m) p a' b) a i))
    rw [hg]
    simp only [inv_err]
    congr 1

end LeanGaia.ReglaDelta
