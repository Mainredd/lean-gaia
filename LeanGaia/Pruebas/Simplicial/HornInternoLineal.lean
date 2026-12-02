import LeanGaia.Enunciados.Simplicial.HornInternoLineal
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pi
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul

/-!
# Q10.2. El horn interno de dos capas lineales (prueba)

**Cláusulas 1 y 2 (el filler y sus coordenadas).** La composición de las dos reglas delta y
`dosCapas ε n m l` tienen iguales `I`, `U` y `r` en cada par de matrices. El pedido de la segunda capa es
`W₁ a - W₂ᵀ δ`, así que la primera recibe el error `W₁ a - (W₁ a - W₂ᵀ δ) = W₂ᵀ δ`. Como
`Aprendiz.Equivalentes` es simétrica y transitiva, `h ≈ f · g ↔ h ≈ dosCapas`.

**Cláusula 3 (es descenso por gradiente).** La biyección `ℝᵐⁿ⁺ˡᵐ ≃ ℝ^{m × n} × ℝ^{l × m}` parte
el vector de parámetros con `partir` y arma cada matriz con `matrizDeParametros`. El error total
de la composición es `∑ⱼ ((∑ᵢ W₂ⱼᵢ ∑ₖ W₁ᵢₖ aₖ) - cⱼ)²/2` en coordenadas; se deriva término a
término (`HasFDerivAt.fun_sum`, `HasFDerivAt.mul`) y el gradiente sale de
`⟪∇g p, v⟫ = g'(p) v`, comparando sumas (reindexadas con `Fin.sum_univ_add` y
`finProdFinEquiv`). Igual para el gradiente en la entrada. El pedido usa que la inversa de
`y ↦ ∂e/∂x (x₀, y) = x₀ - y` es `z ↦ x₀ - z`.

**Cláusula 4.** Con `ε = 1`, `W₁ = W₂ = 0` y `a = c = 1`, la actualización del filler deja las
dos matrices en `0` (cada una se mueve por un múltiplo de la otra), y `0 ≠ 0 - 1 · (0 - 1) · 1`.
-/

namespace LeanGaia.HornInternoLineal

open Matrix LeanGaia.Retropropagacion LeanGaia.ReglaDelta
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

private lemma capas_I {n m l : ℕ} (p : Rn (m * n + l * m)) (a : Rn n) :
    ((capaLineal n m).comp (capaLineal m l)).I p a =
      WithLp.toLp 2 (matrizDeParametros (partir p).2 *ᵥ
        (matrizDeParametros (partir p).1 *ᵥ WithLp.ofLp a)) := rfl

private lemma rd_U (ε : ℝ) {n m l : ℕ} (W₁ : Matrix (Fin m) (Fin n) ℝ)
    (W₂ : Matrix (Fin l) (Fin m) ℝ) (a : Rn n) (c : Rn l) :
    ((reglaDelta ε n m).comp (reglaDelta ε m l)).U (W₁, W₂) a c =
      (W₁ - ε • vecMulVec (W₁ *ᵥ WithLp.ofLp a - (W₁ *ᵥ WithLp.ofLp a -
          W₂ᵀ *ᵥ (W₂ *ᵥ (W₁ *ᵥ WithLp.ofLp a) - WithLp.ofLp c))) (WithLp.ofLp a),
        W₂ - ε • vecMulVec (W₂ *ᵥ (W₁ *ᵥ WithLp.ofLp a) - WithLp.ofLp c)
          (W₁ *ᵥ WithLp.ofLp a)) := rfl

private lemma rd_r (ε : ℝ) {n m l : ℕ} (W₁ : Matrix (Fin m) (Fin n) ℝ)
    (W₂ : Matrix (Fin l) (Fin m) ℝ) (a : Rn n) (c : Rn l) :
    ((reglaDelta ε n m).comp (reglaDelta ε m l)).r (W₁, W₂) a c =
      WithLp.toLp 2 (WithLp.ofLp a - W₁ᵀ *ᵥ (W₁ *ᵥ WithLp.ofLp a - (W₁ *ᵥ WithLp.ofLp a -
        W₂ᵀ *ᵥ (W₂ *ᵥ (W₁ *ᵥ WithLp.ofLp a) - WithLp.ofLp c)))) := rfl

private lemma dc_U (ε : ℝ) {n m l : ℕ} (W₁ : Matrix (Fin m) (Fin n) ℝ)
    (W₂ : Matrix (Fin l) (Fin m) ℝ) (a : Rn n) (c : Rn l) :
    (dosCapas ε n m l).U (W₁, W₂) a c =
      (W₁ - ε • vecMulVec (W₂ᵀ *ᵥ (W₂ *ᵥ (W₁ *ᵥ WithLp.ofLp a) - WithLp.ofLp c))
          (WithLp.ofLp a),
        W₂ - ε • vecMulVec (W₂ *ᵥ (W₁ *ᵥ WithLp.ofLp a) - WithLp.ofLp c)
          (W₁ *ᵥ WithLp.ofLp a)) := rfl

private lemma dc_r (ε : ℝ) {n m l : ℕ} (W₁ : Matrix (Fin m) (Fin n) ℝ)
    (W₂ : Matrix (Fin l) (Fin m) ℝ) (a : Rn n) (c : Rn l) :
    (dosCapas ε n m l).r (W₁, W₂) a c =
      WithLp.toLp 2 (WithLp.ofLp a -
        W₁ᵀ *ᵥ (W₂ᵀ *ᵥ (W₂ *ᵥ (W₁ *ᵥ WithLp.ofLp a) - WithLp.ofLp c))) := rfl

private lemma errorTotal_F {n m l : ℕ} (p : Rn (m * n + l * m)) (a : Rn n) (c : Rn l) :
    errorTotal errorCuadratico ((capaLineal n m).comp (capaLineal m l)) p a c =
      ∑ j, errorCuadratico (∑ i, p (Fin.natAdd (m * n) (finProdFinEquiv (j, i))) *
        ∑ k, p (Fin.castAdd (l * m) (finProdFinEquiv (i, k))) * a k) (c j) := by
  unfold errorTotal
  refine Finset.sum_congr rfl fun j _ => ?_
  simp [capas_I, mdp, mulVec, dotProduct, partir, -Matrix.mulVec_mulVec]

private lemma hasFDerivAt_Φ {n m l : ℕ} (p : Rn (m * n + l * m)) (a : Rn n) (j : Fin l) :
    HasFDerivAt (fun x : Rn (m * n + l * m) =>
        ∑ i, x (Fin.natAdd (m * n) (finProdFinEquiv (j, i))) *
          ∑ k, x (Fin.castAdd (l * m) (finProdFinEquiv (i, k))) * a k)
      (∑ i, ((∑ k, p (Fin.castAdd (l * m) (finProdFinEquiv (i, k))) * a k) •
          (EuclideanSpace.proj (Fin.natAdd (m * n) (finProdFinEquiv (j, i))) :
            Rn (m * n + l * m) →L[ℝ] ℝ) +
        p (Fin.natAdd (m * n) (finProdFinEquiv (j, i))) •
          ∑ k, a k • (EuclideanSpace.proj (Fin.castAdd (l * m) (finProdFinEquiv (i, k))) :
            Rn (m * n + l * m) →L[ℝ] ℝ))) p := by
  apply HasFDerivAt.fun_sum; intro i _
  have h := (EuclideanSpace.proj (Fin.natAdd (m * n) (finProdFinEquiv (j, i))) :
      Rn (m * n + l * m) →L[ℝ] ℝ).hasFDerivAt (x := p) |>.mul
    (HasFDerivAt.fun_sum (u := Finset.univ) fun k _ =>
      (EuclideanSpace.proj (Fin.castAdd (l * m) (finProdFinEquiv (i, k))) :
        Rn (m * n + l * m) →L[ℝ] ℝ).hasFDerivAt (x := p) |>.mul_const (a k))
  convert h using 1
  ext v; simp [mul_comm, add_comm]

private lemma grad_p {n m l : ℕ} (p : Rn (m * n + l * m)) (a : Rn n) (c : Rn l) :
    ∇ (fun x : Rn (m * n + l * m) => ∑ j, errorCuadratico
        (∑ i, x (Fin.natAdd (m * n) (finProdFinEquiv (j, i))) *
          ∑ k, x (Fin.castAdd (l * m) (finProdFinEquiv (i, k))) * a k) (c j)) p =
      WithLp.toLp 2 (Fin.append
        (fun idx : Fin (m * n) =>
          (∑ j, p (Fin.natAdd (m * n) (finProdFinEquiv (j, (finProdFinEquiv.symm idx).1))) *
            ((∑ i, p (Fin.natAdd (m * n) (finProdFinEquiv (j, i))) *
              ∑ k, p (Fin.castAdd (l * m) (finProdFinEquiv (i, k))) * a k) - c j)) *
            a (finProdFinEquiv.symm idx).2)
        (fun idx : Fin (l * m) =>
          ((∑ i, p (Fin.natAdd (m * n) (finProdFinEquiv ((finProdFinEquiv.symm idx).1, i))) *
              ∑ k, p (Fin.castAdd (l * m) (finProdFinEquiv (i, k))) * a k) -
              c (finProdFinEquiv.symm idx).1) *
            ∑ k, p (Fin.castAdd (l * m) (finProdFinEquiv ((finProdFinEquiv.symm idx).2, k))) *
              a k)) := by
  refine grad_of (hasFDerivAt_err _ _ _ p fun j => hasFDerivAt_Φ p a j) fun v => ?_
  rw [Fin.sum_univ_add]
  simp only [Fin.append_left, Fin.append_right]
  rw [← finProdFinEquiv.sum_comp, ← finProdFinEquiv.sum_comp]
  simp only [Equiv.symm_apply_apply, Fintype.sum_prod_type]
  simp only [ContinuousLinearMap.coe_sum', Finset.sum_apply, ContinuousLinearMap.coe_smul',
    Pi.smul_apply, ContinuousLinearMap.add_apply, smul_eq_mul,
    Finset.mul_sum, Finset.sum_mul, mul_add, Finset.sum_add_distrib]
  simp
  rw [add_comm]; congr 1
  · rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => ?_
    ring
  · refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ =>
      Finset.sum_congr rfl fun k _ => ?_
    ring

private lemma grad_a {n m l : ℕ} (P₁ : Fin m → Fin n → ℝ) (P₂ : Fin l → Fin m → ℝ) (a : Rn n)
    (c : Rn l) :
    ∇ (fun x : Rn n => ∑ j, errorCuadratico (∑ i, P₂ j i * ∑ k, P₁ i k * x k) (c j)) a =
      WithLp.toLp 2 (fun k => ∑ i, P₁ i k *
        ∑ j, P₂ j i * ((∑ i, P₂ j i * ∑ k, P₁ i k * a k) - c j)) := by
  have hΦ : ∀ j, HasFDerivAt (fun x : Rn n => ∑ i, P₂ j i * ∑ k, P₁ i k * x k)
      (∑ i, P₂ j i • ∑ k, P₁ i k • (EuclideanSpace.proj k : Rn n →L[ℝ] ℝ)) a := by
    intro j
    apply HasFDerivAt.fun_sum; intro i _
    convert (HasFDerivAt.fun_sum (u := Finset.univ) fun k _ =>
      ((EuclideanSpace.proj k : Rn n →L[ℝ] ℝ).hasFDerivAt (x := a)).const_mul (P₁ i k)).const_mul
        (P₂ j i) using 1
  refine grad_of (hasFDerivAt_err _ _ _ a hΦ) fun v => ?_
  simp only [ContinuousLinearMap.coe_sum', Finset.sum_apply, ContinuousLinearMap.coe_smul',
    Pi.smul_apply, smul_eq_mul, Finset.mul_sum, Finset.sum_mul]
  simp
  conv_lhs => rw [Finset.sum_comm]; enter [2, i]; rw [Finset.sum_comm]
  conv_lhs => rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun i _ =>
    Finset.sum_congr rfl fun j _ => ?_
  ring

private lemma equiv_symm {A B : Type} {L M : Aprendiz A B} (h : L.Equivalentes M) :
    M.Equivalentes L := by
  obtain ⟨f, hf⟩ := h
  refine ⟨f.symm, fun p a b => ?_⟩
  obtain ⟨h1, h2, h3⟩ := hf (f.symm p) a b
  simp only [Equiv.apply_symm_apply] at h1 h2 h3
  exact ⟨h1.symm, by rw [h2, Equiv.symm_apply_apply], h3.symm⟩

private lemma equiv_trans {A B : Type} {L M N : Aprendiz A B} (h : L.Equivalentes M)
    (h' : M.Equivalentes N) : L.Equivalentes N := by
  obtain ⟨f, hf⟩ := h
  obtain ⟨g, hg⟩ := h'
  refine ⟨f.trans g, fun p a b => ?_⟩
  obtain ⟨h1, h2, h3⟩ := hf p a b
  obtain ⟨g1, g2, g3⟩ := hg (f p) a b
  exact ⟨g1.trans h1, by simp [g2, h2], g3.trans h3⟩

private lemma formulas_comp (ε : ℝ) {n m l : ℕ} (W₁ : Matrix (Fin m) (Fin n) ℝ)
    (W₂ : Matrix (Fin l) (Fin m) ℝ) (a : Rn n) (c : Rn l) :
    let L := (reglaDelta ε n m).comp (reglaDelta ε m l)
    let D := dosCapas ε n m l
    L.I (W₁, W₂) a = D.I (W₁, W₂) a ∧ L.U (W₁, W₂) a c = D.U (W₁, W₂) a c ∧
      L.r (W₁, W₂) a c = D.r (W₁, W₂) a c := by
  refine ⟨rfl, ?_, ?_⟩
  · rw [rd_U, dc_U, sub_sub_cancel]
  · rw [rd_r, dc_r, sub_sub_cancel]

private lemma noDelta : ∃ (ε : ℝ) (W₁ W₂ : Matrix (Fin 1) (Fin 1) ℝ) (a c : Rn 1),
    let W' : Matrix (Fin 1) (Fin 1) ℝ × Matrix (Fin 1) (Fin 1) ℝ :=
      ((reglaDelta ε 1 1).comp (reglaDelta ε 1 1)).U (W₁, W₂) a c
    W'.2 * W'.1 ≠
      W₂ * W₁ - ε • vecMulVec ((W₂ * W₁) *ᵥ WithLp.ofLp a - WithLp.ofLp c) (WithLp.ofLp a) := by
  refine ⟨1, 0, 0, WithLp.toLp 2 (fun _ => 1), WithLp.toLp 2 (fun _ => 1), ?_⟩
  intro W' h
  have := congrFun (congrFun h 0) 0
  simp [W', rd_U, vecMulVec, Matrix.mul_apply] at this

private lemma gradiente_en_coordenadas (ε : ℝ) (n m l : ℕ) :
    let φ (p : Rn (m * n + l * m)) :=
      (matrizDeParametros (partir p).1, matrizDeParametros (partir p).2)
    let R := retropropagacion ε errorCuadratico ((capaLineal n m).comp (capaLineal m l))
    let D := dosCapas ε n m l
    Function.Bijective φ ∧ ∀ p a c,
      D.I (φ p) a = R.I p a ∧ D.U (φ p) a c = φ (R.U p a c) ∧ D.r (φ p) a c = R.r p a c := by
  let e : Rn (m * n + l * m) ≃ Matrix (Fin m) (Fin n) ℝ × Matrix (Fin l) (Fin m) ℝ :=
    { toFun := fun p => (matrizDeParametros (partir p).1, matrizDeParametros (partir p).2)
      invFun := fun W => WithLp.toLp 2 (Fin.append
        (fun idx => W.1 (finProdFinEquiv.symm idx).1 (finProdFinEquiv.symm idx).2)
        (fun idx => W.2 (finProdFinEquiv.symm idx).1 (finProdFinEquiv.symm idx).2))
      left_inv := fun p => by
        ext idx
        refine Fin.addCases (fun i => ?_) (fun j => ?_) idx
        · simp [mdp, partir, -finProdFinEquiv_symm_apply]
        · simp [mdp, partir, -finProdFinEquiv_symm_apply]
      right_inv := fun W => by
        ext i j <;> simp [mdp, partir, -finProdFinEquiv_symm_apply] }
  refine ⟨e.bijective, fun p a c => ⟨rfl, ?_, ?_⟩⟩
  · have hg := grad_p p a c
    rw [← funext fun p' => errorTotal_F p' a c] at hg
    show (matrizDeParametros (partir p).1 - ε • vecMulVec ((matrizDeParametros (partir p).2)ᵀ *ᵥ
          (matrizDeParametros (partir p).2 *ᵥ (matrizDeParametros (partir p).1 *ᵥ WithLp.ofLp a) -
            WithLp.ofLp c)) (WithLp.ofLp a),
        matrizDeParametros (partir p).2 - ε • vecMulVec (matrizDeParametros (partir p).2 *ᵥ
          (matrizDeParametros (partir p).1 *ᵥ WithLp.ofLp a) - WithLp.ofLp c)
          (matrizDeParametros (partir p).1 *ᵥ WithLp.ofLp a)) =
      (matrizDeParametros (partir (p - ε • ∇ _ p)).1,
        matrizDeParametros (partir (p - ε • ∇ _ p)).2)
    erw [hg]
    refine Prod.ext ?_ ?_ <;> ext i k <;>
      simp [mdp, partir, vecMulVec, mulVec, dotProduct,
        -finProdFinEquiv_symm_apply, -Matrix.mulVec_mulVec]
  · have hg := grad_a (fun i k => p (Fin.castAdd (l * m) (finProdFinEquiv (i, k))))
      (fun j i => p (Fin.natAdd (m * n) (finProdFinEquiv (j, i)))) a c
    rw [← funext fun a' => errorTotal_F p a' c] at hg
    show WithLp.toLp 2 (WithLp.ofLp a - (matrizDeParametros (partir p).1)ᵀ *ᵥ
        ((matrizDeParametros (partir p).2)ᵀ *ᵥ (matrizDeParametros (partir p).2 *ᵥ
          (matrizDeParametros (partir p).1 *ᵥ WithLp.ofLp a) - WithLp.ofLp c))) =
      WithLp.toLp 2 (fun i => inversaParcial errorCuadratico (a i)
        (∇ (fun a' => errorTotal errorCuadratico ((capaLineal n m).comp (capaLineal m l))
          p a' c) a i))
    rw [hg]
    simp only [inv_err]
    congr 1

theorem hornInternoDosCapasLinealesEnCoordenadas : HornInternoDosCapasLinealesEnCoordenadas := by
  refine ⟨fun ε n m l => ⟨?_, formulas_comp ε, gradiente_en_coordenadas ε n m l⟩, noDelta⟩
  have h : ((reglaDelta ε n m).comp (reglaDelta ε m l)).Equivalentes (dosCapas ε n m l) := by
    refine ⟨Equiv.refl _, fun ⟨W₁, W₂⟩ a c => ?_⟩
    obtain ⟨hI, hU, hr⟩ := formulas_comp ε W₁ W₂ a c
    exact ⟨hI.symm, hU.symm, hr.symm⟩
  exact fun _ => ⟨fun h' => equiv_trans h' h, fun h' => equiv_trans h' (equiv_symm h)⟩

theorem hornInternoDosCapasLineales : HornInternoDosCapasLineales := by
  obtain ⟨coordenadas, escalar⟩ := hornInternoDosCapasLinealesEnCoordenadas
  refine ⟨fun ε n m l => ?_, escalar⟩
  obtain ⟨horn, _, hφ, formulas⟩ := coordenadas ε n m l
  exact ⟨horn, Equiv.ofBijective _ hφ, formulas⟩

end LeanGaia.HornInternoLineal
