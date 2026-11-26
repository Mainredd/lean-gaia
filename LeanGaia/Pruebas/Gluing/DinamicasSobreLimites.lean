import LeanGaia.Enunciados.Gluing.DinamicasSobreLimites

/-!
# T5. Dinámicas sobre límites (prueba)

Sea `hc : IsLimit c`. Como `F` preserva el límite, `F.mapCone c` es límite
(`isLimitOfPreserves`).

1. *Existencia y unicidad.* Las flechas `π_j ≫ str_{D j} : c.pt ⟶ F (D j)` forman un cono
   sobre `D ⋙ forget F ⋙ F` (la naturalidad sale de que cada `D f` es morfismo de
   coálgebras y de `c.w f`). La estructura es el `lift` de ese cono al límite
   `F.mapCone c`; la condición de compatibilidad es `fac`, y la unicidad es `uniq`.
2. *Propiedad universal.* Dada una familia compatible `φ_j : W ⟶ D j`, sus morfismos
   subyacentes forman un cono sobre `D ⋙ forget F`, y `ψ` es su `lift` a `c`. Que `ψ` es
   morfismo de coálgebras se comprueba componiendo con las proyecciones del límite
   `F.mapCone c` (`hom_ext`); la unicidad sale de `hc.hom_ext`.
-/

namespace LeanGaia.Limites

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits

universe v u w' w

theorem dinamicasSobreLimites : DinamicasSobreLimites.{v, u, w', w} := by
  intro C _ F J _ D c hc _
  have hFc : IsLimit (F.mapCone c) := isLimitOfPreserves F hc
  refine ⟨?_, ?_⟩
  · let s : Cone ((D ⋙ Coalgebra.forget F) ⋙ F) :=
      { pt := c.pt
        π :=
          { app := fun j => c.π.app j ≫ (D.obj j).str
            naturality := by
              intro j j' f
              have h1 := (D.map f).h
              have h2 := c.w f
              simp only [Functor.comp_obj, Coalgebra.forget_obj, Functor.const_obj_obj,
                Functor.const_obj_map, Category.id_comp, Functor.comp_map,
                Coalgebra.forget_map] at h2 ⊢
              rw [Category.assoc, h1, ← Category.assoc, h2] } }
    refine ⟨hFc.lift s, fun j => hFc.fac s j, fun str hstr => ?_⟩
    exact hFc.uniq s str hstr
  · intro str hstr W φ hφ
    let s : Cone (D ⋙ Coalgebra.forget F) :=
      { pt := W.V
        π :=
          { app := fun j => (φ j).f
            naturality := by
              intro j j' f
              have := congrArg Coalgebra.Hom.f (hφ j j' f)
              simp only [Coalgebra.comp_f] at this
              simpa using this.symm } }
    have hψ : W.str ≫ F.map (hc.lift s) = hc.lift s ≫ str := by
      apply hFc.hom_ext
      intro j
      simp only [Functor.mapCone_π_app]
      refine (Category.assoc _ _ _).trans (Eq.trans ?_ (Category.assoc _ _ _).symm)
      have hj : hc.lift s ≫ c.π.app j = (φ j).f := hc.fac s j
      erw [← F.map_comp, hj, hstr j, ← Category.assoc, hj]
      exact (φ j).h
    refine ⟨⟨hc.lift s, hψ⟩, fun j => hc.fac s j, fun ψ hψ' => ?_⟩
    apply Coalgebra.Hom.ext
    exact hc.hom_ext fun j => by
      rw [hψ' j, hc.fac s j]

end LeanGaia.Limites
