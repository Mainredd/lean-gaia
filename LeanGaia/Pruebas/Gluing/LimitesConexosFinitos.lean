import LeanGaia.Enunciados.Gluing.LimitesConexosFinitos
import LeanGaia.Pruebas.Gluing.DinamicasSobreLimites
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Over.Connected

namespace LeanGaia.LimitesConexos

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits

universe v u w

variable {C : Type u} [Category.{v} C]

private theorem preservaLimitesConexos [HasTerminal C] [HasPullbacks C] (F : C ⥤ C)
    [PreservesLimitsOfShape WalkingCospan F]
    (J : Type w) [SmallCategory J] [FinCategory J] [IsConnected J] :
    PreservesLimitsOfShape J F := by
  -- En la rebanada, la imagen del terminal es la identidad de F(1).
  let G := Over.lift F (X := F.obj (⊤_ C))
    { app := fun X => F.map (terminal.from X)
      naturality := fun X Y f => by simp [← F.map_comp] }
  let U := Over.forget (F.obj (⊤_ C))
  have hterm : IsTerminal (G.obj (⊤_ C)) := by
    change IsTerminal (Over.mk (F.map (terminal.from (⊤_ C))))
    rw [Subsingleton.elim (terminal.from (⊤_ C)) (𝟙 _), F.map_id]
    exact Over.mkIdTerminal
  haveI : PreservesLimit (Functor.empty.{0} C) G :=
    preservesLimit_of_preserves_limit_cone terminalIsTerminal
      ((isLimitMapConeEmptyConeEquiv G _).symm hterm)
  haveI := preservesLimitsOfShape_pempty_of_preservesTerminal G
  haveI : PreservesLimitsOfShape WalkingCospan (G ⋙ U) :=
    inferInstanceAs (PreservesLimitsOfShape WalkingCospan F)
  haveI : PreservesLimitsOfShape WalkingCospan G :=
    preservesLimitsOfShape_of_reflects_of_preserves G U
  haveI := preservesFiniteLimits_of_preservesTerminal_and_pullbacks G
  exact inferInstanceAs (PreservesLimitsOfShape J (G ⋙ U))

private theorem limiteDeCoalgebras (F : C ⥤ C) {J : Type w} [SmallCategory J]
    (D : J ⥤ Coalgebra F) [HasLimit (D ⋙ Coalgebra.forget F)]
    [PreservesLimit (D ⋙ Coalgebra.forget F) F] :
    HasLimit D ∧ PreservesLimit D (Coalgebra.forget F) := by
  let c := limit.cone (D ⋙ Coalgebra.forget F)
  have hc : IsLimit c := limit.isLimit _
  obtain ⟨estructura, universal⟩ := LeanGaia.Limites.dinamicasSobreLimites C F J D c hc
  obtain ⟨str, hstr, _⟩ := estructura
  let t : Cone D :=
    { pt := Coalgebra.mk c.pt str
      π.app j := ⟨c.π.app j, hstr j⟩
      π.naturality i j f := by
        apply Coalgebra.Hom.ext
        change 𝟙 c.pt ≫ c.π.app j = c.π.app i ≫ (D.map f).f
        rw [Category.id_comp]
        exact (c.w f).symm }
  have ht : IsLimit t := IsLimit.ofExistsUnique fun s => by
    obtain ⟨l, hl, uniq⟩ := universal str hstr s.pt s.π.app (fun _ _ f => s.w f)
    exact ⟨l, fun j => Coalgebra.Hom.ext (hl j),
      fun m hm => uniq m fun j => congrArg Coalgebra.Hom.f (hm j)⟩
  exact ⟨HasLimit.mk ⟨t, ht⟩, preservesLimit_of_preserves_limit_cone ht hc⟩

theorem pullbacksAlcanzanParaLimitesConexosFinitos :
    PullbacksAlcanzanParaLimitesConexosFinitos.{v, u, w} := by
  intro C _ _ _ F _ J _ _ _
  haveI := preservaLimitesConexos F J
  haveI : HasFiniteLimits C := hasFiniteLimits_of_hasTerminal_and_pullbacks
  exact ⟨inferInstance, ⟨fun D => (limiteDeCoalgebras F D).1⟩,
    ⟨fun {D} => (limiteDeCoalgebras F D).2⟩,
    fun D c hc => LeanGaia.Limites.dinamicasSobreLimites C F J D c hc⟩

end LeanGaia.LimitesConexos
