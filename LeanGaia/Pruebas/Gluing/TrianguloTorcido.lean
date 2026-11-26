import LeanGaia.Enunciados.Gluing.TrianguloTorcido
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Basic

/-! # Q16.2. El triángulo torcido (prueba) -/

namespace LeanGaia.TrianguloTorcido

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits
open LeanGaia.Retropropagacion LeanGaia.AprendicesCoalgebras

universe u

variable {F : Type u ⥤ Type u} {V : Coalgebra F} (s : V ≅ V)

private lemma paresCompatibles : (torcido V s).ParesCompatibles := by
  have identidad : UnoAUno (𝟙 V) (𝟙 V) :=
    ⟨fun x => ⟨x, rfl, fun _ h => h.symm⟩, fun y => ⟨y, rfl, fun _ h => h⟩⟩
  let e := ((Coalgebra.forget F).mapIso s).toEquiv
  refine ⟨identidad, identidad, ?_, fun y => ⟨s.hom.f y, rfl, fun _ h => h⟩⟩
  intro x
  refine ⟨e.symm x, (e.apply_symm_apply x).symm, ?_⟩
  intro y hy
  exact e.injective (hy.symm.trans (e.apply_symm_apply x).symm)

private lemma pullbacks : PullbacksPorPares V s := by
  refine ⟨?_, ?_, ?_⟩ <;> apply IsPullback.of_vert_isIso <;> exact ⟨by simp [torcido]⟩

private lemma diagonalGlobal :
    Set.BijOn (fun x : V.V => (x, x, x)) (Function.fixedPoints s.hom.f)
      {x | (torcido V s).EstadoGlobal x} := by
  refine ⟨fun _ hx => ⟨rfl, rfl, hx.symm⟩, fun _ _ _ _ h => congrArg Prod.fst h, ?_⟩
  rintro ⟨x, y, z⟩ ⟨hxy, hyz, hxs⟩
  change x = y at hxy
  change y = z at hyz
  subst y z
  exact ⟨x, hxs.symm, rfl⟩

private lemma diagonalCadena :
    Set.BijOn (fun x : V.V => (x, x, x)) Set.univ {x | (torcido V s).EstadoCadena x} := by
  refine ⟨fun _ _ => ⟨rfl, rfl⟩, fun _ _ _ _ h => congrArg Prod.fst h, ?_⟩
  rintro ⟨x, y, z⟩ ⟨hxy, hyz⟩
  change x = y at hxy
  change y = z at hyz
  subst y z
  exact ⟨x, Set.mem_univ _, rfl⟩

private lemma conoPuntoFijo (W : Coalgebra F) (φ₁ φ₂ φ₃ : W ⟶ V)
    (h : (torcido V s).EsCono φ₁ φ₂ φ₃) (w : W.V) : Function.IsFixedPt s.hom.f (φ₁.f w) := by
  obtain ⟨h₁₂, h₂₃, h₁₃⟩ := h
  simp only [torcido, Category.comp_id] at h₁₂ h₂₃ h₁₃
  subst φ₂ φ₃
  exact congrArg (fun φ : W ⟶ V => φ.f w) h₁₃.symm

private lemma sinEstadoGlobal (hs : ∀ x, ¬ Function.IsFixedPt s.hom.f x) :
    ∀ x, ¬ (torcido V s).EstadoGlobal x := by
  intro x hx
  obtain ⟨y, hy, _⟩ := (diagonalGlobal s).surjOn hx
  exact hs y hy

private lemma conoVacio (hs : ∀ x, ¬ Function.IsFixedPt s.hom.f x)
    (W : Coalgebra F) (φ₁ φ₂ φ₃ : W ⟶ V) (h : (torcido V s).EsCono φ₁ φ₂ φ₃) : IsEmpty W.V :=
  ⟨fun w => hs _ (conoPuntoFijo s W φ₁ φ₂ φ₃ h w)⟩

private lemma homIguales {W Z : Coalgebra F} [IsEmpty W.V] (f g : W ⟶ Z) : f = g :=
  Coalgebra.ext (funext fun w => isEmptyElim w)

private lemma limiteVacio (hs : ∀ x, ¬ Function.IsFixedPt s.hom.f x) :
    ∃ e₁ e₂ e₃ : vacia F ⟶ V, (torcido V s).EsLimite e₁ e₂ e₃ := by
  letI : IsEmpty (vacia F).V := inferInstanceAs (IsEmpty PEmpty)
  let e : vacia F ⟶ V := ⟨isEmptyElim, funext fun w => isEmptyElim w⟩
  refine ⟨e, e, e, ⟨rfl, rfl, homIguales _ _⟩, ?_⟩
  intro W φ₁ φ₂ φ₃ h
  letI := conoVacio s hs W φ₁ φ₂ φ₃ h
  let ψ : W ⟶ vacia F := ⟨isEmptyElim, funext fun w => isEmptyElim w⟩
  exact ⟨ψ, ⟨homIguales _ _, homIguales _ _, homIguales _ _⟩, fun g _ => homIguales g ψ⟩

theorem compatiblesPorParesSinEstadoGlobal : CompatiblesPorParesSinEstadoGlobal.{u} := by
  constructor
  · intro F V s
    exact ⟨paresCompatibles s, pullbacks s, diagonalGlobal s, conoPuntoFijo s,
      fun hs => ⟨sinEstadoGlobal s hs, conoVacio s hs, limiteVacio s hs⟩, diagonalCadena s⟩
  · intro A B L₀
    have sinFijos : ∀ p, ¬ Function.IsFixedPt (voltear L₀) p := by
      rintro ⟨p, b⟩ h
      have hb : (!b) = b := congrArg Prod.snd h
      cases b <;> contradiction
    have involucion : Function.Involutive (voltear L₀) := by
      rintro ⟨p, b⟩
      cases b <;> rfl
    let s : coalgebraDe (conBitOculto L₀) ≅ coalgebraDe (conBitOculto L₀) :=
      Coalgebra.isoMk (involucion.toPerm _).toIso rfl
    refine ⟨fun _ _ => rfl, fun _ _ _ => rfl, fun _ _ _ => rfl, sinFijos, s, rfl,
      paresCompatibles s, pullbacks s, sinEstadoGlobal s sinFijos, conoVacio s sinFijos, ?_⟩
    rintro ⟨p⟩
    exact ⟨(p, false)⟩

end LeanGaia.TrianguloTorcido
