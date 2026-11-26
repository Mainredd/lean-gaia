import LeanGaia.Enunciados.Transformers.CategoriaTransformer
import LeanGaia.Pruebas.Transformers.BloqueEquivariante

/-!
# A4. `𝒞_T` es una categoría (prueba)

La identidad es equivariante trivialmente. Si `f` y `g` son equivariantes,
`g (f (P X)) = g (P f X) = P g (f X)`. Así `morfismosCT n` contiene las identidades y es
cerrada por composición. Que cada bloque es un morfismo es A3 (`bloqueEquivariante`).
-/

namespace LeanGaia.Transformer

open CategoryTheory

private instance morfismosCT_containsIdentities (n : Type) [Fintype n] [DecidableEq n] :
    (morfismosCT n).ContainsIdentities where
  id_mem _ := fun _ _ => rfl

private instance morfismosCT_isStableUnderComposition (n : Type) [Fintype n] [DecidableEq n] :
    (morfismosCT n).IsStableUnderComposition where
  comp_mem f g hf hg := fun τ X => by
    change g.hom (f.hom _) = _
    rw [hf τ X, hg τ (f.hom X)]
    rfl

theorem categoriaCT : CategoriaCT := by
  intro n _ _
  refine ⟨{ toContainsIdentities := morfismosCT_containsIdentities n,
            toIsStableUnderComposition := morfismosCT_isStableUnderComposition n }, ?_⟩
  intro d ι k e f _ _ _ _ p τ X
  exact bloqueEquivariante n ι (Fin d) k e f p τ X

end LeanGaia.Transformer
