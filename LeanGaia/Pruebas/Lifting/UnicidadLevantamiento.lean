import LeanGaia.Enunciados.Lifting.UnicidadLevantamiento

/-!
# Q13.1. La unicidad hace compatible el levantamiento (prueba)

1. Para un levantamiento subyacente `ℓ`, los morfismos `m = B.str ≫ F.map ℓ` y
   `m' = ℓ ≫ X.str` coinciden después de precomponer con `i.f` (los dos dan `f.f ≫ X.str`,
   usando que `i` y `f` son morfismos de coálgebras) y después de poscomponer con
   `F.map p.f` (los dos dan `g.f ≫ Y.str`, usando `g` y `p`). La hipótesis de unicidad da
   `m = m'`. El «en particular»: un levantamiento de coálgebras da uno subyacente aplicando
   el olvido, y un levantamiento subyacente es morfismo de coálgebras por lo anterior.
2. El cuadrado subyacente tiene un único levantamiento; por (1) es morfismo de coálgebras, y
   dos levantamientos de coálgebras con el mismo morfismo subyacente son iguales.
3. Con `F = 𝟭 C`, `LevantamientoUnico i.f p.f` implica `ALoSumoUnLevantamiento i.f p.f`
   (dos levantamientos del mismo cuadrado coinciden), y se aplica (2).
-/

namespace LeanGaia.LevantamientosUnicos

open CategoryTheory CategoryTheory.Endofunctor

universe v u

/-- Parte (1): un levantamiento subyacente es morfismo de coálgebras. -/
private lemma compatible {C : Type u} [Category.{v} C] {F : C ⥤ C} {A B X Y : Coalgebra F}
    (i : A ⟶ B) (p : X ⟶ Y) (f : A ⟶ X) (g : B ⟶ Y)
    (hu : ALoSumoUnLevantamiento i.f (F.map p.f)) (ℓ : B.V ⟶ X.V)
    (h₁ : i.f ≫ ℓ = f.f) (h₂ : ℓ ≫ p.f = g.f) : B.str ≫ F.map ℓ = ℓ ≫ X.str := by
  apply hu
  · rw [← Category.assoc, ← i.h, Category.assoc, ← F.map_comp, h₁, f.h,
      ← Category.assoc, h₁]
  · rw [Category.assoc, ← F.map_comp, h₂, Category.assoc, p.h, ← Category.assoc, h₂, g.h]

/-- Un levantamiento subyacente, visto como morfismo de coálgebras. -/
private def aHom {C : Type u} [Category.{v} C] {F : C ⥤ C} {B X : Coalgebra F}
    (ℓ : B.V ⟶ X.V) (h : B.str ≫ F.map ℓ = ℓ ≫ X.str) : B ⟶ X := ⟨ℓ, h⟩

/-- Parte (2). -/
private lemma transferencia {C : Type u} [Category.{v} C] (F : C ⥤ C) {A B X Y : Coalgebra F}
    (i : A ⟶ B) (p : X ⟶ Y) (hu : ALoSumoUnLevantamiento i.f (F.map p.f))
    (hl : LevantamientoUnico i.f p.f) : LevantamientoUnico i p := by
  intro s t hst
  have hst' : s.f ≫ p.f = i.f ≫ t.f := by
    rw [← Coalgebra.comp_f, hst, Coalgebra.comp_f]
  obtain ⟨ℓ, ⟨h₁, h₂⟩, huniq⟩ := hl s.f t.f hst'
  refine ⟨aHom ℓ (compatible i p s t hu ℓ h₁ h₂), ⟨?_, ?_⟩, ?_⟩
  · exact Coalgebra.Hom.ext (by rw [Coalgebra.comp_f]; exact h₁)
  · exact Coalgebra.Hom.ext (by rw [Coalgebra.comp_f]; exact h₂)
  · rintro L ⟨hL₁, hL₂⟩
    apply Coalgebra.Hom.ext
    apply huniq
    exact ⟨by rw [← Coalgebra.comp_f, hL₁], by rw [← Coalgebra.comp_f, hL₂]⟩

theorem unicidadHaceCompatibleElLevantamiento :
    UnicidadHaceCompatibleElLevantamiento.{v, u} := by
  intro C _
  refine ⟨?_, fun F _ _ _ _ i p hu hl => transferencia F i p hu hl, ?_⟩
  · intro F A B X Y i p f g sq hu
    refine ⟨fun ℓ h₁ h₂ => compatible i p f g hu ℓ h₁ h₂, ⟨?_, ?_⟩⟩
    · rintro ⟨⟨L⟩⟩
      exact ⟨⟨⟨(Coalgebra.forget F).map L.l, by
        rw [← Functor.map_comp, L.fac_left],
        by rw [← Functor.map_comp, L.fac_right]⟩⟩⟩
    · rintro ⟨⟨L⟩⟩
      have h₁ : i.f ≫ L.l = f.f := L.fac_left
      have h₂ : L.l ≫ p.f = g.f := L.fac_right
      exact ⟨⟨⟨aHom L.l (compatible i p f g hu L.l h₁ h₂),
        Coalgebra.Hom.ext (by rw [Coalgebra.comp_f]; exact h₁),
        Coalgebra.Hom.ext (by rw [Coalgebra.comp_f]; exact h₂)⟩⟩⟩
  · intro A B X Y i p hl
    apply transferencia (𝟭 C) i p _ hl
    intro m m' h₁ h₂
    obtain ⟨ℓ, -, huniq⟩ := hl (i.f ≫ m) (m ≫ p.f) (Category.assoc _ _ _)
    exact (huniq m ⟨rfl, rfl⟩).trans (huniq m' ⟨h₁.symm, h₂.symm⟩).symm

end LeanGaia.LevantamientosUnicos
