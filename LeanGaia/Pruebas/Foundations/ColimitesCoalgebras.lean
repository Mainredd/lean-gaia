import LeanGaia.Enunciados.Foundations.ColimitesCoalgebras

/-!
# Q6.1. Colímites de coálgebras (prueba)

Dado un cocono colímite `c` de `D ⋙ Coalgebra.forget F`, la estructura del vértice es
el morfismo que da la propiedad universal de `c` aplicada al cocono
`(F c.pt, (D j).str ≫ F (c.ι j))`; es la única que hace de cada inclusión un morfismo de
coálgebras porque dos morfismos que salen de un colímite y coinciden en las inclusiones
son iguales. El cocono levantado es colímite: el morfismo hacia otro cocono `s` es el de
`C` (`hc.desc`), y que sea de coálgebras se comprueba otra vez en las inclusiones.

Con eso, `createsColimitOfReflectsIso` (el olvido refleja isomorfismos:
`Coalgebra.forget_reflects_iso`) da la creación en el sentido de Mathlib, y de ella salen
`hasColimit_of_created` y la preservación
(`preservesColimitOfShape_of_createsColimitsOfShape_and_hasColimitsOfShape`).
-/

namespace LeanGaia.Coalgebras

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits

universe w w' v u

variable {C : Type u} [Category.{v} C] {F : C ⥤ C} {J : Type w} [Category.{w'} J]

/-- Las inclusiones determinan la estructura del vértice por la propiedad universal de `c`. -/
private lemma estructura_unica (D : J ⥤ Coalgebra F) {c : Cocone (D ⋙ Coalgebra.forget F)}
    (hc : IsColimit c) :
    ∃! str : c.pt ⟶ F.obj c.pt, ∀ j, (D.obj j).str ≫ F.map (c.ι.app j) = c.ι.app j ≫ str := by
  let cocono : Cocone (D ⋙ Coalgebra.forget F) :=
    { pt := F.obj c.pt
      ι := { app := fun j => (D.obj j).str ≫ F.map (c.ι.app j)
             naturality := fun j k f => by
               have hD := (D.map f).h
               have hcocono := c.w f
               simp only [Functor.comp_obj, Coalgebra.forget_obj, Functor.comp_map,
                 Coalgebra.forget_map, Functor.const_obj_obj, Functor.const_obj_map,
                 Category.comp_id] at hcocono ⊢
               rw [← Category.assoc, ← hD, Category.assoc, ← F.map_comp, hcocono] } }
  let str := hc.desc cocono
  have h (j : J) : (D.obj j).str ≫ F.map (c.ι.app j) = c.ι.app j ≫ str := (hc.fac cocono j).symm
  exact ⟨str, h, fun _ h' => hc.hom_ext fun j => (h' j).symm.trans (h j)⟩

/-- El cocono levantado es colímite, para cualquier estructura compatible. -/
private lemma esColimite (D : J ⥤ Coalgebra F) {c : Cocone (D ⋙ Coalgebra.forget F)}
    (hc : IsColimit c) (str : c.pt ⟶ F.obj c.pt)
    (h : ∀ j, (D.obj j).str ≫ F.map (c.ι.app j) = c.ι.app j ≫ str) :
    Nonempty (IsColimit (coconoLevantado D c str h)) := by
  refine ⟨{ desc := fun s => ⟨hc.desc ((Coalgebra.forget F).mapCocone s), ?_⟩
            fac := ?_
            uniq := ?_ }⟩
  · apply hc.hom_ext
    intro j
    have hs := (s.ι.app j).h
    have hf := hc.fac ((Coalgebra.forget F).mapCocone s) j
    simp only [Functor.mapCocone_pt, Coalgebra.forget_obj, Functor.mapCocone_ι_app,
      Coalgebra.forget_map] at hf ⊢
    change c.ι.app j ≫ str ≫ F.map _ = c.ι.app j ≫ _ ≫ s.pt.str
    rw [← Category.assoc, ← h j]
    erw [Category.assoc, ← F.map_comp, hf, hs, ← Category.assoc, hf]
    rfl
  · intro s j
    ext
    exact hc.fac ((Coalgebra.forget F).mapCocone s) j
  · intro s m hm
    ext
    exact hc.uniq ((Coalgebra.forget F).mapCocone s) m.f fun j =>
      congrArg Coalgebra.Hom.f (hm j)

theorem colimitesDeCoalgebras : ColimitesDeCoalgebras.{w, w', v, u} := by
  intro C _ F
  letI : CreatesColimitsOfSize.{w', w} (Coalgebra.forget F) := by
    refine ⟨fun {_} _ => ⟨fun {D} => createsColimitOfReflectsIso fun c hc => ?_⟩⟩
    let unica := estructura_unica D hc
    exact { liftedCocone := coconoLevantado D c unica.choose unica.choose_spec.1
            validLift := Cocone.ext (Iso.refl _) (fun _ => Category.comp_id _)
            makesColimit := (esColimite D hc _ _).some }
  refine ⟨fun _ _ D _ hc => ⟨estructura_unica D hc, esColimite D hc⟩,
    ⟨inferInstance⟩, fun J _ hJ => ?_⟩
  exact ⟨hasColimitsOfShape_of_hasColimitsOfShape_createsColimitsOfShape (Coalgebra.forget F), inferInstance⟩

end LeanGaia.Coalgebras
