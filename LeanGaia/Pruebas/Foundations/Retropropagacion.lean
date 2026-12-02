import LeanGaia.Enunciados.Foundations.Retropropagacion
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.FDeriv.Linear
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Equiv

/-!
# A5. `Learn` y la retropropagación como funtor (prueba)

**`Learn`.** Cada ley es una biyección explícita entre espacios de parámetros (`Equiv.prodAssoc`,
`Equiv.punitProd`, `Equiv.prodProdProdComm`, …) con la que las tres ecuaciones de la
equivalencia completa valen por definición.

**Retropropagación.** Todo se reduce a calcular gradientes a partir de derivadas de Fréchet
(`⟪∇ g x, w⟫ = fderiv g x w`):

* `∇ H_s y = (∂e/∂x (y_j, s_j))_j` para `H_s(y) = ∑ⱼ e(y_j, s_j)`, de modo que el error total es
  `E_I(p, a, b) = H_b(I(p, a))`;
* regla de la cadena: si `∇ g₁` y `∇ g₂` coinciden en `Ψ x`, coinciden `∇ (g₁ ∘ Ψ)` y
  `∇ (g₂ ∘ Ψ)` en `x`. Para una isometría afín `T(x) = Ax + v` con parte lineal `A`,
  se tiene `∇ (g ∘ T) x = A⁻¹ (∇ g (T x))`.
* gradiente en `ℝᵏ⁺ˡ` partido en `ℝᵏ × ℝˡ`: cada mitad es el gradiente parcial.

Composición (la regla de la cadena de Fong et al.): el pedido `s = r_G(q, I(p, a), c)` está hecho
para que `∂e/∂x (b_j, s_j)` sea la coordenada `j` de `∇_b E_G`, así que `∇ H_s` y
`∇ (E_G(q, -, c))` coinciden en `b = I(p, a)` y por la regla de la cadena los gradientes en `p`
y en `a` del error de la composición son los de `L(F)` con la salida `s`. Producto paralelo: el
error se parte en suma (`H_juntar`). Identidad, simetría y reindexaciones: la inversa de
`∂e/∂x (x₀, -)` devuelve la coordenada de `b` (inyectividad), y la simetría es la reindexación
por `finAddFlip`. La hipótesis `0 < ε` no hace falta.
-/

namespace LeanGaia.Retropropagacion

open scoped Gradient
open Aprendiz

universe u

private lemma learn : LearnMonoidalSimetrica.{u} := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro A B
    refine ⟨fun L => ⟨Equiv.refl _, fun _ _ _ => ⟨rfl, rfl, rfl⟩⟩, ?_, ?_⟩
    · rintro L L' ⟨f, hf⟩
      refine ⟨f.symm, fun p a b => ?_⟩
      obtain ⟨h1, h2, h3⟩ := hf (f.symm p) a b
      simp only [Equiv.apply_symm_apply] at h1 h2 h3
      refine ⟨h1.symm, ?_, h3.symm⟩
      rw [h2, Equiv.symm_apply_apply]
    · rintro L L' L'' ⟨f, hf⟩ ⟨g, hg⟩
      refine ⟨f.trans g, fun p a b => ?_⟩
      obtain ⟨h1, h2, h3⟩ := hf p a b
      obtain ⟨g1, g2, g3⟩ := hg (f p) a b
      simp only [Equiv.trans_apply]
      exact ⟨g1.trans h1, g2.trans (by rw [h2]), g3.trans h3⟩
  · rintro A B C L L' M M' ⟨f, hf⟩ ⟨g, hg⟩
    refine ⟨f.prodCongr g, fun ⟨p, q⟩ a c => ?_⟩
    obtain ⟨gI, gU, gr⟩ := hg q (L.I p a) c
    obtain ⟨hI, hU, hr⟩ := hf p a (M.r q (L.I p a) c)
    change M'.I (g q) (L'.I (f p) a) = _ ∧
      (L'.U (f p) a (M'.r (g q) (L'.I (f p) a) c), M'.U (g q) (L'.I (f p) a) c) =
        (f (L.U p a (M.r q (L.I p a) c)), g (M.U q (L.I p a) c)) ∧
      L'.r (f p) a (M'.r (g q) (L'.I (f p) a) c) = _
    rw [hI, gI, gU, gr, hU, hr]
    exact ⟨rfl, rfl, rfl⟩
  · rintro A B C D L L' M M' ⟨f, hf⟩ ⟨g, hg⟩
    refine ⟨f.prodCongr g, fun ⟨p, q⟩ a c => ?_⟩
    obtain ⟨hI, hU, hr⟩ := hf p a.1 c.1
    obtain ⟨gI, gU, gr⟩ := hg q a.2 c.2
    change (L'.I (f p) a.1, M'.I (g q) a.2) = _ ∧
      (L'.U (f p) a.1 c.1, M'.U (g q) a.2 c.2) = (f (L.U p a.1 c.1), g (M.U q a.2 c.2)) ∧
      (L'.r (f p) a.1 c.1, M'.r (g q) a.2 c.2) = _
    rw [hI, gI, gU, gr, hU, hr]
    exact ⟨rfl, rfl, rfl⟩
  · intro A B C D L M N
    exact ⟨Equiv.prodAssoc _ _ _, fun _ _ _ => ⟨rfl, rfl, rfl⟩⟩
  · intro A B L
    exact ⟨⟨Equiv.punitProd _, fun _ _ _ => ⟨rfl, rfl, rfl⟩⟩,
      ⟨Equiv.prodPUnit _, fun _ _ _ => ⟨rfl, rfl, rfl⟩⟩⟩
  · intro A C
    exact ⟨Equiv.prodPUnit _, fun _ _ _ => ⟨rfl, rfl, rfl⟩⟩
  · intro A B C A' B' C' L M L' M'
    exact ⟨Equiv.prodProdProdComm _ _ _ _, fun _ _ _ => ⟨rfl, rfl, rfl⟩⟩
  · intro A B C e e'
    exact ⟨(Equiv.prodPUnit _).symm, fun _ _ _ => ⟨rfl, rfl, rfl⟩⟩
  · intro A B C D e e'
    exact ⟨Equiv.prodPUnit _, fun _ _ _ => ⟨rfl, rfl, rfl⟩⟩
  · intro A B C A' B' C' L M N
    exact ⟨(Equiv.prodComm _ _).trans (Equiv.prodCongr (Equiv.refl _) (Equiv.prodAssoc _ _ _)),
      fun _ _ _ => ⟨rfl, rfl, rfl⟩⟩
  · intro A B L
    exact ⟨⟨(Equiv.prodComm _ _).trans (Equiv.prodCongr (Equiv.refl _) (Equiv.punitProd _)),
      fun _ _ _ => ⟨rfl, rfl, rfl⟩⟩,
      ⟨(Equiv.prodComm _ _).trans (Equiv.prodCongr (Equiv.refl _) (Equiv.prodPUnit _)),
      fun _ _ _ => ⟨rfl, rfl, rfl⟩⟩⟩
  · intro A B C D L M
    exact ⟨(Equiv.prodComm _ _).trans (Equiv.prodCongr (Equiv.refl _) (Equiv.prodComm _ _)),
      fun _ _ _ => ⟨rfl, rfl, rfl⟩⟩


section Gradientes
variable {X Y : Type*} [NormedAddCommGroup X] [InnerProductSpace ℝ X] [CompleteSpace X]
  [NormedAddCommGroup Y] [InnerProductSpace ℝ Y] [CompleteSpace Y]

private lemma inner_grad (g : X → ℝ) (x w : X) : inner ℝ (∇ g x) w = fderiv ℝ g x w := by
  exact InnerProductSpace.toDual_symm_apply

private lemma fderiv_eq_of_grad {g₁ g₂ : X → ℝ} {x : X} (h : ∇ g₁ x = ∇ g₂ x) :
    fderiv ℝ g₁ x = fderiv ℝ g₂ x := by
  ext w; rw [← inner_grad, ← inner_grad, h]

private lemma grad_comp_congr {g₁ g₂ : Y → ℝ} {Ψ : X → Y} {x : X}
    (h₁ : DifferentiableAt ℝ g₁ (Ψ x)) (h₂ : DifferentiableAt ℝ g₂ (Ψ x))
    (hΨ : DifferentiableAt ℝ Ψ x) (h : ∇ g₁ (Ψ x) = ∇ g₂ (Ψ x)) :
    ∇ (fun x => g₁ (Ψ x)) x = ∇ (fun x => g₂ (Ψ x)) x := by
  have e₁ : fderiv ℝ (fun x => g₁ (Ψ x)) x = fderiv ℝ (fun x => g₂ (Ψ x)) x := by
    rw [fderiv_comp' x h₁ hΨ, fderiv_comp' x h₂ hΨ, fderiv_eq_of_grad h]
  exact congrArg (InnerProductSpace.toDual ℝ X).symm e₁

private lemma grad_comp_isometria {g : Y → ℝ} {Ψ : X → Y} {x : X} (T : X ≃ₗᵢ[ℝ] Y)
    (hg : DifferentiableAt ℝ g (Ψ x))
    (hΨ : HasFDerivAt Ψ (T.toContinuousLinearEquiv : X →L[ℝ] Y) x) :
    ∇ (fun x => g (Ψ x)) x = T.symm (∇ g (Ψ x)) := by
  apply ext_inner_right ℝ; intro w
  have h := hg.hasFDerivAt.comp x hΨ
  rw [inner_grad, show (fun x => g (Ψ x)) = g ∘ Ψ from rfl, h.fderiv,
    LinearIsometryEquiv.inner_map_eq_flip, LinearIsometryEquiv.symm_symm, inner_grad]
  rfl

private lemma grad_add_const (g : X → ℝ) (c : ℝ) (x : X) :
    ∇ (fun x => g x + c) x = ∇ g x := by
  exact congrArg (InnerProductSpace.toDual ℝ X).symm (by simp only [fderiv_add_const])

private lemma grad_const_add (g : X → ℝ) (c : ℝ) (x : X) :
    ∇ (fun x => c + g x) x = ∇ g x := by
  exact congrArg (InnerProductSpace.toDual ℝ X).symm (by simp only [fderiv_const_add])

omit [CompleteSpace X] [CompleteSpace Y] in
private lemma hasFDerivAt_afin (f : X ≃ᵃⁱ[ℝ] Y) (p : X) :
    HasFDerivAt f (f.linearIsometryEquiv.toContinuousLinearEquiv : X →L[ℝ] Y) p := by
  have h := ((f.linearIsometryEquiv.toContinuousLinearEquiv.hasFDerivAt (x := p)).sub_const
    (f.linearIsometryEquiv p)).add_const (f p)
  convert h using 1
  funext x
  have := f.map_vsub x p
  simp only [vsub_eq_sub, map_sub] at this
  simp only [LinearIsometryEquiv.coe_toContinuousLinearEquiv, this]
  abel

end Gradientes

@[simp] private lemma partir_juntar {k l : ℕ} (x : Rn k) (y : Rn l) :
    partir (juntar x y) = (x, y) :=
  ContinuousLinearEquiv.apply_symm_apply _ _

private lemma juntar_partir {k l : ℕ} (z : Rn (k + l)) : juntar (partir z).1 (partir z).2 = z :=
  ContinuousLinearEquiv.symm_apply_apply _ _

@[simp] private lemma juntar_castAdd {k l : ℕ} (x : Rn k) (y : Rn l) (i : Fin k) :
    juntar x y (Fin.castAdd l i) = x i := by
  simpa using congrArg (fun z => z.1 i) (partir_juntar x y)

@[simp] private lemma juntar_natAdd {k l : ℕ} (x : Rn k) (y : Rn l) (i : Fin l) :
    juntar x y (Fin.natAdd k i) = y i := by
  simpa using congrArg (fun z => z.2 i) (partir_juntar x y)

private lemma inner_partir_fst {k l : ℕ} (x : Rn (k + l)) (w : Rn k) :
    inner ℝ (partir x).1 w = inner ℝ x (juntar w 0) := by
  simp [PiLp.inner_apply, Fin.sum_univ_add]

private lemma inner_partir_snd {k l : ℕ} (x : Rn (k + l)) (w : Rn l) :
    inner ℝ (partir x).2 w = inner ℝ x (juntar 0 w) := by
  simp [PiLp.inner_apply, Fin.sum_univ_add]

private lemma grad_partir_fst {k l : ℕ} (Φ : Rn (k + l) → ℝ) (p : Rn k) (q : Rn l)
    (hΦ : DifferentiableAt ℝ Φ (juntar p q)) :
    (partir (∇ Φ (juntar p q))).1 = ∇ (fun p' => Φ (juntar p' q)) p := by
  apply ext_inner_right ℝ; intro w
  have hj := HasFDerivAt.comp p partir.symm.hasFDerivAt
    ((hasFDerivAt_id p).prodMk (hasFDerivAt_const q p))
  have h : HasFDerivAt (fun p' => Φ (juntar p' q)) _ p := hΦ.hasFDerivAt.comp p hj
  rw [inner_partir_fst, inner_grad, inner_grad, h.fderiv]
  rfl

private lemma grad_partir_snd {k l : ℕ} (Φ : Rn (k + l) → ℝ) (p : Rn k) (q : Rn l)
    (hΦ : DifferentiableAt ℝ Φ (juntar p q)) :
    (partir (∇ Φ (juntar p q))).2 = ∇ (fun q' => Φ (juntar p q')) q := by
  apply ext_inner_right ℝ; intro w
  have hj := HasFDerivAt.comp q partir.symm.hasFDerivAt
    ((hasFDerivAt_const p q).prodMk (hasFDerivAt_id q))
  have h : HasFDerivAt (fun q' => Φ (juntar p q')) _ q := hΦ.hasFDerivAt.comp q hj
  rw [inner_partir_snd, inner_grad, inner_grad, h.fderiv]
  rfl

-- Notación local para el error total como función de la salida.
local notation "H" => (fun (e : ℝ → ℝ → ℝ) {m : ℕ} (s y : Rn m) => ∑ j, e (y j) (s j))

private lemma derivable {e : ℝ → ℝ → ℝ} (he : Differentiable ℝ (Function.uncurry e)) (y : ℝ) :
    Differentiable ℝ fun x => e x y :=
  he.comp (differentiable_id.prodMk (differentiable_const y))

private lemma hasFDerivAt_H {e : ℝ → ℝ → ℝ} (he : Differentiable ℝ (Function.uncurry e))
    {m : ℕ} (s y : Rn m) :
    HasFDerivAt (H e s)
      (∑ j, deriv (fun x => e x (s j)) (y j) •
        (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin m) j)) y := by
  refine HasFDerivAt.fun_sum (𝕜 := ℝ) (A := fun j (y : Rn m) => e (y j) (s j)) fun j _ => ?_
  exact ((derivable he (s j)) (y j)).hasDerivAt.comp_hasFDerivAt y
    (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin m) j).hasFDerivAt

private lemma grad_H {e : ℝ → ℝ → ℝ} (he : Differentiable ℝ (Function.uncurry e))
    {m : ℕ} (s y : Rn m) :
    ∇ (H e s) y = WithLp.toLp 2 (fun j => deriv (fun x => e x (s j)) (y j)) := by
  apply ext_inner_right ℝ; intro w
  rw [inner_grad, (hasFDerivAt_H he s y).fderiv]
  simp only [PiLp.inner_apply]
  simp
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

private lemma H_juntar (e : ℝ → ℝ → ℝ) {m m' : ℕ} (y : Rn (m + m')) (u : Rn m) (v : Rn m') :
    H e y (juntar u v) = H e (partir y).1 u + H e (partir y).2 v := by
  simp [Fin.sum_univ_add]

private lemma difP {n m : ℕ} {F : ParaMor n m} (hF : F.Diferenciable) (p : Rn F.k) (a : Rn n) :
    DifferentiableAt ℝ (fun p => F.I p a) p :=
  (hF.comp (differentiable_id.prodMk (differentiable_const a))) p

private lemma difA {n m : ℕ} {F : ParaMor n m} (hF : F.Diferenciable) (p : Rn F.k) (a : Rn n) :
    DifferentiableAt ℝ (fun a => F.I p a) a :=
  (hF.comp ((differentiable_const p).prodMk differentiable_id)) a

private lemma difH {e : ℝ → ℝ → ℝ} (he : Differentiable ℝ (Function.uncurry e)) {m : ℕ}
    (s : Rn m) : Differentiable ℝ (H e s) :=
  fun y => (hasFDerivAt_H he s y).differentiableAt

/-- `∇` restringido a `ℝᵏ`. Sirve sólo para que `simp` no recorra `gradient` (que tiene argumentos
de instancia que son proposiciones): antes de cada `simp` se pasa de `∇` a `gr` y se vuelve con
`dsimp`. -/
private noncomputable def gr {k : ℕ} (f : Rn k → ℝ) (x : Rn k) : Rn k := ∇ f x

private lemma grad_eq_gr {k : ℕ} (f : Rn k → ℝ) (x : Rn k) : ∇ f x = gr f x := rfl

private lemma errorTotal_eq {e : ℝ → ℝ → ℝ} {n m : ℕ} (F : ParaMor n m) (p : Rn F.k) (a : Rn n)
    (b : Rn m) : errorTotal e F p a b = H e b (F.I p a) := rfl

private lemma comp_I {n m l : ℕ} (F : ParaMor n m) (G : ParaMor m l) (z : Rn (F.k + G.k))
    (a : Rn n) : (F.comp G).I z a = G.I (partir z).2 (F.I (partir z).1 a) := rfl

variable {ε : ℝ} {e : ℝ → ℝ → ℝ}

private lemma bienDefinido (he : Differentiable ℝ (Function.uncurry e)) {n m : ℕ}
    (F F' : ParaMor n m) (hF' : F'.Diferenciable) (h : F.Equivalentes F') :
    (retropropagacion ε e F).Equivalentes (retropropagacion ε e F') := by
  obtain ⟨f, hf⟩ := h
  dsimp only [Aprendiz.Equivalentes, retropropagacion]
  refine ⟨f.toHomeomorph.toEquiv, fun p a b => ⟨hf p a, ?_, ?_⟩⟩
  · simp only [↓grad_eq_gr, Homeomorph.coe_toEquiv, AffineIsometryEquiv.coe_toHomeomorph]
    dsimp only [gr]
    have hg : DifferentiableAt ℝ (fun q => H e b (F'.I q a)) (f p) :=
      (difH he b _).comp (f p) (difP hF' (f p) a)
    have key : ∇ (fun p' => errorTotal e F p' a b) p =
        f.linearIsometryEquiv.symm (∇ (fun q => H e b (F'.I q a)) (f p)) := by
      have hE : (fun p' => errorTotal e F p' a b) =
          fun p' => (fun q => H e b (F'.I q a)) (f p') := by
        funext p'; simp only [errorTotal_eq, hf]
      rw [hE]
      exact grad_comp_isometria _ hg (hasFDerivAt_afin f p)
    have hfs : ∀ x v : Rn F.k, f (x - v) = f x - f.linearIsometryEquiv v := fun x v => by
      have := f.map_vsub x (x - v)
      simp only [vsub_eq_sub, sub_sub_cancel] at this
      rw [this]; abel
    rw [key, hfs, map_smul, LinearIsometryEquiv.apply_symm_apply]
    rfl
  · simp only [↓grad_eq_gr, Homeomorph.coe_toEquiv, AffineIsometryEquiv.coe_toHomeomorph,
      errorTotal_eq, hf]

private lemma identidad (he : Differentiable ℝ (Function.uncurry e))
    (hbij : ∀ x₀ : ℝ, Function.Bijective fun y => deriv (fun x => e x y) x₀) (n : ℕ) :
    (retropropagacion ε e (ParaMor.id n)).Equivalentes (Aprendiz.id (Rn n)) := by
  refine ⟨Equiv.ofUnique (Rn 0) PUnit, fun p a b => ⟨rfl, rfl, ?_⟩⟩
  show b = WithLp.toLp 2 fun i => inversaParcial e (a i) (∇ (H e b) a i)
  rw [grad_H he]
  ext i
  exact (Function.leftInverse_invFun (hbij _).1 _).symm

private lemma composicion (he : Differentiable ℝ (Function.uncurry e))
    (hbij : ∀ x₀ : ℝ, Function.Bijective fun y => deriv (fun x => e x y) x₀) {n m l : ℕ}
    (F : ParaMor n m) (G : ParaMor m l) (hF : F.Diferenciable) (hG : G.Diferenciable) :
    (retropropagacion ε e (F.comp G)).Equivalentes
      ((retropropagacion ε e F).comp (retropropagacion ε e G)) := by
  dsimp only [Aprendiz.Equivalentes, retropropagacion, Aprendiz.comp]
  obtain ⟨E, hE⟩ : ∃ E : Rn (F.comp G).k ≃ Rn F.k × Rn G.k, ∀ z, E z = partir z :=
    ⟨partir.toHomeomorph.toEquiv, fun _ => rfl⟩
  refine ⟨E, fun z a c => ?_⟩
  obtain ⟨p, q, rfl⟩ : ∃ p q, z = juntar p q := ⟨_, _, (juntar_partir z).symm⟩
  -- el pedido de `G` hace que el gradiente del error de `F` sea el que llega desde `G`
  set b := F.I p a with hb
  set w := ∇ (fun b' => H e c (G.I q b')) b with hw
  set s : Rn m := WithLp.toLp 2 fun j => inversaParcial e (b j) (w j) with hs
  have hHs : ∇ (H e s) b = w := by
    rw [grad_H he]
    ext j
    exact Function.invFun_eq ((hbij (b j)).2 (w j))
  have hK : DifferentiableAt ℝ (fun b' => H e c (G.I q b')) b := (difH he c _).comp b (difA hG q b)
  have hΦ : Differentiable ℝ
      (fun z' : Rn (F.k + G.k) => H e c (G.I (partir z').2 (F.I (partir z').1 a))) :=
    (difH he c).comp (hG.comp ((partir.differentiable.snd).prodMk
      (hF.comp ((partir.differentiable.fst).prodMk (differentiable_const a)))))
  refine ⟨by simp only [hE, partir_juntar, comp_I], ?_, ?_⟩
  · simp only [↓grad_eq_gr, hE, partir_juntar, errorTotal_eq, comp_I]
    dsimp only [gr]
    have hU : ∀ t : ℝ, partir ((juntar p q : Rn (F.k + G.k)) - t •
        ∇ (fun z' : Rn (F.k + G.k) => H e c (G.I (partir z').2 (F.I (partir z').1 a))) (juntar p q))
        = (p, q) - t • partir (∇ (fun z' : Rn (F.k + G.k) =>
          H e c (G.I (partir z').2 (F.I (partir z').1 a))) (juntar p q)) := fun t => by
      rw [map_sub, map_smul, partir_juntar]
    refine Eq.trans ?_ (hU ε).symm
    refine Prod.ext ?_ ?_
    · simp only [↓grad_eq_gr, Prod.fst_sub, Prod.smul_fst]
      dsimp only [gr]
      rw [grad_partir_fst _ p q (hΦ _)]
      simp only [↓grad_eq_gr, partir_juntar]
      dsimp only [gr]
      exact congrArg (fun v : Rn F.k => p - ε • v)
        (grad_comp_congr (g₁ := H e s) (g₂ := fun b' => H e c (G.I q b'))
          (Ψ := fun p' => F.I p' a) (difH he _ _) hK (difP hF p a) hHs)
    · simp only [↓grad_eq_gr, Prod.snd_sub, Prod.smul_snd]
      dsimp only [gr]
      rw [grad_partir_snd _ p q (hΦ _)]
      simp only [↓grad_eq_gr, partir_juntar]
  · simp only [↓grad_eq_gr, hE, partir_juntar, errorTotal_eq, comp_I]
    dsimp only [gr]
    have key : ∇ (fun a' => H e s (F.I p a')) a = ∇ (fun a' => H e c (G.I q (F.I p a'))) a :=
      grad_comp_congr (g₁ := H e s) (g₂ := fun b' => H e c (G.I q b'))
        (Ψ := fun a' => F.I p a') (difH he _ _) hK (difA hF p a) hHs
    exact congrArg (fun g : Rn n => WithLp.toLp 2 fun i => inversaParcial e (a i) (g i)) key

private lemma reindexacion (he : Differentiable ℝ (Function.uncurry e))
    (hbij : ∀ x₀ : ℝ, Function.Bijective fun y => deriv (fun x => e x y) x₀) {n m : ℕ}
    (π : Fin n ≃ Fin m) :
    (retropropagacion ε e (ParaMor.reindexar π)).Equivalentes
      (deBiyeccion (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ π).toEquiv) := by
  refine ⟨Equiv.ofUnique (Rn 0) PUnit, fun p a b => ⟨rfl, rfl, ?_⟩⟩
  have key : ∇ (fun a' => H e b (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ π a')) a =
      (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ π).symm
        (∇ (H e b) (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ π a)) :=
    grad_comp_isometria _ ((difH he b) _)
      (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ π).toContinuousLinearEquiv.hasFDerivAt
  show (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ π).toEquiv.symm b = WithLp.toLp 2 fun i =>
    inversaParcial e (a i) (∇ (fun a' => H e b (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ π a')) a i)
  rw [key, grad_H he]
  ext i
  simp only [LinearIsometryEquiv.piLpCongrLeft_symm, LinearIsometryEquiv.piLpCongrLeft_apply]
  simp
  exact (Function.leftInverse_invFun (hbij _).1 _).symm

/-- La simetría de `Para` es la reindexación por `finAddFlip`. -/
private lemma simetria_eq (n m : ℕ) :
    ParaMor.simetria n m = ParaMor.reindexar (finAddFlip : Fin (m + n) ≃ Fin (n + m)).symm := by
  show (⟨0, fun _ ab => juntar (partir ab).2 (partir ab).1⟩ : ParaMor (n + m) (m + n)) =
    ⟨0, fun _ x => LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ
      (finAddFlip : Fin (m + n) ≃ Fin (n + m)).symm x⟩
  congr 1
  funext _ x
  ext j
  refine Fin.addCases (fun i => ?_) (fun i => ?_) j
  · simp [finAddFlip_apply_castAdd]
  · simp [finAddFlip_apply_natAdd]

private lemma comparacion_apply {n m : ℕ} (x : Rn n × Rn m) : comparacion n m x = juntar x.1 x.2 :=
  rfl

private lemma comparacion_symm_apply {n m : ℕ} (y : Rn (n + m)) :
    (comparacion n m).symm y = partir y :=
  rfl

private lemma simetria (he : Differentiable ℝ (Function.uncurry e))
    (hbij : ∀ x₀ : ℝ, Function.Bijective fun y => deriv (fun x => e x y) x₀) (n m : ℕ) :
    ((deBiyeccion (comparacion n m)).comp
      (retropropagacion ε e (ParaMor.simetria n m))).Equivalentes
      ((deBiyeccion (Equiv.prodComm (Rn n) (Rn m))).comp (deBiyeccion (comparacion m n))) := by
  have hr : ∀ p x y, (retropropagacion ε e (ParaMor.simetria n m)).r p x y =
      (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ
        (finAddFlip : Fin (m + n) ≃ Fin (n + m)).symm).symm y := by
    obtain ⟨g, hg⟩ := reindexacion (ε := ε) he hbij (finAddFlip : Fin (m + n) ≃ Fin (n + m)).symm
    rw [simetria_eq]
    intro p x y
    exact (hg p x y).2.2.symm
  refine ⟨Equiv.prodCongr (Equiv.refl _) (Equiv.ofUnique (Rn 0) PUnit),
    fun ⟨u, p⟩ ⟨a, b⟩ y => ⟨?_, rfl, ?_⟩⟩
  · show juntar b a = juntar (partir (juntar a b)).2 (partir (juntar a b)).1
    rw [partir_juntar]
  · show ((partir y).2, (partir y).1) =
      partir ((retropropagacion ε e (ParaMor.simetria n m)).r p (juntar a b) y)
    rw [hr]
    refine Prod.ext ?_ ?_ <;> ext i
    · simp only [LinearIsometryEquiv.piLpCongrLeft_symm]
      simp
      rw [(Equiv.symm_apply_eq _).mpr (finAddFlip_apply_natAdd i m).symm]
    · simp only [LinearIsometryEquiv.piLpCongrLeft_symm]
      simp
      rw [(Equiv.symm_apply_eq _).mpr (finAddFlip_apply_castAdd i n).symm]

private lemma tensor_I {n m n' m' : ℕ} (F : ParaMor n m) (G : ParaMor n' m')
    (z : Rn (F.k + G.k)) (x : Rn (n + n')) :
    (F.tensor G).I z x = juntar (F.I (partir z).1 (partir x).1) (G.I (partir z).2 (partir x).2) :=
  rfl

private lemma producto (he : Differentiable ℝ (Function.uncurry e)) {n m n' m' : ℕ}
    (F : ParaMor n m) (G : ParaMor n' m') (hF : F.Diferenciable) (hG : G.Diferenciable) :
    ((deBiyeccion (comparacion n n')).comp (retropropagacion ε e (F.tensor G))).Equivalentes
      (((retropropagacion ε e F).tensor (retropropagacion ε e G)).comp
        (deBiyeccion (comparacion m m'))) := by
  dsimp only [Aprendiz.Equivalentes, retropropagacion, Aprendiz.comp, Aprendiz.tensor,
    deBiyeccion]
  obtain ⟨E, hE⟩ : ∃ E : PUnit × Rn (F.tensor G).k ≃ (Rn F.k × Rn G.k) × PUnit,
      ∀ u z, E (u, z) = (partir z, PUnit.unit) :=
    ⟨(Equiv.prodComm _ _).trans (Equiv.prodCongr partir.toHomeomorph.toEquiv (Equiv.refl _)),
      fun _ _ => rfl⟩
  refine ⟨E, fun ⟨u, z⟩ ⟨a, c⟩ y => ?_⟩
  obtain ⟨p, q, rfl⟩ : ∃ p q, z = juntar p q := ⟨_, _, (juntar_partir z).symm⟩
  refine ⟨?_, ?_, ?_⟩
  · simp only [hE, partir_juntar, comparacion_apply, tensor_I]
  · simp only [↓grad_eq_gr, hE, partir_juntar, comparacion_apply, comparacion_symm_apply,
      errorTotal_eq,
      tensor_I, H_juntar]
    dsimp only [gr]
    have hΦ : Differentiable ℝ (fun z' : Rn (F.k + G.k) =>
        H e (partir y).1 (F.I (partir z').1 a) + H e (partir y).2 (G.I (partir z').2 c)) :=
      ((difH he _).comp (hF.comp (partir.differentiable.fst.prodMk (differentiable_const a)))).add
        ((difH he _).comp (hG.comp (partir.differentiable.snd.prodMk (differentiable_const c))))
    have hU : ∀ t : ℝ, partir ((juntar p q : Rn (F.k + G.k)) - t •
        ∇ (fun z' : Rn (F.k + G.k) =>
          H e (partir y).1 (F.I (partir z').1 a) + H e (partir y).2 (G.I (partir z').2 c))
          (juntar p q))
        = (p, q) - t • partir (∇ (fun z' : Rn (F.k + G.k) =>
          H e (partir y).1 (F.I (partir z').1 a) + H e (partir y).2 (G.I (partir z').2 c))
          (juntar p q)) := fun t => by
      rw [map_sub, map_smul, partir_juntar]
    refine Prod.ext ?_ rfl
    refine Eq.trans ?_ (hU ε).symm
    refine Prod.ext ?_ ?_
    · simp only [↓grad_eq_gr, Prod.fst_sub, Prod.smul_fst]
      dsimp only [gr]
      rw [grad_partir_fst _ p q (hΦ _)]
      simp only [↓grad_eq_gr, partir_juntar]
      dsimp only [gr]
      rw [grad_add_const]
    · simp only [↓grad_eq_gr, Prod.snd_sub, Prod.smul_snd]
      dsimp only [gr]
      rw [grad_partir_snd _ p q (hΦ _)]
      simp only [↓grad_eq_gr, partir_juntar]
      dsimp only [gr]
      rw [grad_const_add]
  · simp only [↓grad_eq_gr, hE, partir_juntar, comparacion_apply, comparacion_symm_apply,
      errorTotal_eq,
      tensor_I, H_juntar]
    dsimp only [gr]
    have hΦ : Differentiable ℝ (fun x : Rn (n + n') =>
        H e (partir y).1 (F.I p (partir x).1) + H e (partir y).2 (G.I q (partir x).2)) :=
      ((difH he _).comp (hF.comp ((differentiable_const p).prodMk partir.differentiable.fst))).add
        ((difH he _).comp (hG.comp ((differentiable_const q).prodMk partir.differentiable.snd)))
    have h₁ : (partir (∇ (fun x : Rn (n + n') =>
        H e (partir y).1 (F.I p (partir x).1) + H e (partir y).2 (G.I q (partir x).2))
        (juntar a c))).1 = ∇ (fun a' => H e (partir y).1 (F.I p a')) a := by
      rw [grad_partir_fst _ a c (hΦ _)]
      simp only [↓grad_eq_gr, partir_juntar]
      dsimp only [gr]
      rw [grad_add_const]
    have h₂ : (partir (∇ (fun x : Rn (n + n') =>
        H e (partir y).1 (F.I p (partir x).1) + H e (partir y).2 (G.I q (partir x).2))
        (juntar a c))).2 = ∇ (fun c' => H e (partir y).2 (G.I q c')) c := by
      rw [grad_partir_snd _ a c (hΦ _)]
      simp only [↓grad_eq_gr, partir_juntar]
      dsimp only [gr]
      rw [grad_const_add]
    refine Prod.ext ?_ ?_ <;> ext i
    · rw [← h₁]; simp [↓grad_eq_gr]
    · rw [← h₂]; simp [↓grad_eq_gr]

/-- **A5.** `Learn` es monoidal simétrica y la retropropagación satisface las leyes de funtor
monoidal simétrico fuerte sobre representantes euclídeos módulo isometrías afines. -/
theorem retropropagacionFuntorial : RetropropagacionFuntorial.{u} := by
  refine ⟨learn, ?_⟩
  intro ε e _ he hbij
  exact ⟨fun _ _ F F' _ hF' h => bienDefinido he F F' hF' h, identidad he hbij,
    fun _ _ _ F G hF hG => composicion he hbij F G hF hG,
    fun _ _ _ _ F G hF hG => producto he F G hF hG, simetria he hbij,
    fun _ _ π => reindexacion he hbij π⟩

/-- Las leyes monoidales simétricas de `Learn`, primera parte de A5. -/
theorem learnMonoidalSimetrica : LearnMonoidalSimetrica.{u} := retropropagacionFuntorial.1

/-- Las leyes de retropropagación sobre representantes euclídeos, segunda parte de A5. -/
theorem retropropagacionFuntor : RetropropagacionFuntor := retropropagacionFuntorial.{0}.2

end LeanGaia.Retropropagacion
