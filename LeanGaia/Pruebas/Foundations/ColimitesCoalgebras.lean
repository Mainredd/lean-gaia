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

/-- El cocono de `F` aplicado a las inclusiones, que define la estructura del vértice. -/
private def coconoEstructura (D : J ⥤ Coalgebra F) (c : Cocone (D ⋙ Coalgebra.forget F)) :
    Cocone (D ⋙ Coalgebra.forget F) where
  pt := F.obj c.pt
  ι :=
    { app := fun j => (D.obj j).str ≫ F.map (c.ι.app j)
      naturality := fun j k f => by
        have h1 := (D.map f).h
        have h2 := c.w f
        simp only [Functor.comp_obj, Coalgebra.forget_obj, Functor.comp_map,
          Coalgebra.forget_map, Functor.const_obj_obj, Functor.const_obj_map,
          Category.comp_id] at h2 ⊢
        rw [← Category.assoc, ← h1, Category.assoc, ← F.map_comp, h2] }

/-- La estructura del vértice de un cocono colímite. -/
private def estructura (D : J ⥤ Coalgebra F) {c : Cocone (D ⋙ Coalgebra.forget F)}
    (hc : IsColimit c) : c.pt ⟶ F.obj c.pt :=
  hc.desc (coconoEstructura D c)

private lemma estructura_compat (D : J ⥤ Coalgebra F) {c : Cocone (D ⋙ Coalgebra.forget F)}
    (hc : IsColimit c) (j : J) :
    (D.obj j).str ≫ F.map (c.ι.app j) = c.ι.app j ≫ estructura D hc :=
  (hc.fac (coconoEstructura D c) j).symm

private lemma estructura_unica (D : J ⥤ Coalgebra F) {c : Cocone (D ⋙ Coalgebra.forget F)}
    (hc : IsColimit c) (str : c.pt ⟶ F.obj c.pt)
    (h : ∀ j, (D.obj j).str ≫ F.map (c.ι.app j) = c.ι.app j ≫ str) :
    str = estructura D hc :=
  hc.hom_ext fun j => by rw [← h j, estructura_compat D hc j]

/-- El cocono levantado es colímite, para cualquier estructura compatible. -/
private def esColimite (D : J ⥤ Coalgebra F) {c : Cocone (D ⋙ Coalgebra.forget F)}
    (hc : IsColimit c) (str : c.pt ⟶ F.obj c.pt)
    (h : ∀ j, (D.obj j).str ≫ F.map (c.ι.app j) = c.ι.app j ≫ str) :
    IsColimit (coconoLevantado D c str h) where
  desc s :=
    { f := hc.desc ((Coalgebra.forget F).mapCocone s)
      h := hc.hom_ext fun j => by
        have hs := (s.ι.app j).h
        have hf := hc.fac ((Coalgebra.forget F).mapCocone s) j
        simp only [Functor.mapCocone_pt, Coalgebra.forget_obj, Functor.mapCocone_ι_app,
          Coalgebra.forget_map] at hf ⊢
        change c.ι.app j ≫ str ≫ F.map _ = c.ι.app j ≫ _ ≫ s.pt.str
        rw [← Category.assoc, ← h j]
        erw [Category.assoc, ← F.map_comp, hf, hs, ← Category.assoc, hf]
        rfl }
  fac s j := by
    ext
    exact hc.fac ((Coalgebra.forget F).mapCocone s) j
  uniq s m hm := by
    ext
    exact hc.uniq ((Coalgebra.forget F).mapCocone s) m.f fun j =>
      congrArg Coalgebra.Hom.f (hm j)

@[implicit_reducible]
private def creaColimite (D : J ⥤ Coalgebra F) : CreatesColimit D (Coalgebra.forget F) :=
  createsColimitOfReflectsIso fun c hc =>
    { liftedCocone := coconoLevantado D c (estructura D hc) (estructura_compat D hc)
      validLift := Cocone.ext (Iso.refl _) (fun _ => Category.comp_id _)
      makesColimit := esColimite D hc _ _ }

@[implicit_reducible]
private def creaColimites : CreatesColimitsOfSize.{w, w'} (Coalgebra.forget F) where
  CreatesColimitsOfShape := { CreatesColimit := creaColimite _ }

theorem colimitesDeCoalgebras : ColimitesDeCoalgebras.{w, w', v, u} := by
  intro C _ F
  refine ⟨fun J _ D c hc => ⟨⟨estructura D hc, estructura_compat D hc,
      fun str h => estructura_unica D hc str h⟩,
    fun str h => ⟨esColimite D hc str h⟩⟩, ⟨creaColimites⟩, fun J _ hJ => ?_⟩
  letI := creaColimites (F := F)
  exact ⟨hasColimitsOfShape_of_hasColimitsOfShape_createsColimitsOfShape (Coalgebra.forget F), inferInstance⟩

end LeanGaia.Coalgebras
