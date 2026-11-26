import LeanGaia.Enunciados.Foundations.CategoriaCoalgebras

/-!
# T1. Categoría de sistemas dinámicos (prueba)

Se apoya en la categoría `CategoryTheory.Endofunctor.Coalgebra F` de Mathlib: la
compatibilidad de la identidad y de la composición sale de `Functor.map_id`,
`Functor.map_comp` y la asociatividad; la correspondencia con los morfismos de
coálgebras, de `Coalgebra.Hom.ext`; y el punto 4 es `Coalgebra.id_f` más
`Coalgebra.comp_f`.
-/

namespace LeanGaia.Coalgebras

open CategoryTheory CategoryTheory.Endofunctor

universe v u

theorem categoriaDeCoalgebras : CategoriaDeCoalgebras.{v, u} := by
  intro C _ F
  refine ⟨fun V => by simp, ?_, ?_, fun V => Coalgebra.id_f V, ?_⟩
  · intro V₀ V₁ V₂ f g hf hg
    rw [F.map_comp, ← Category.assoc, hf, Category.assoc, hg, Category.assoc]
  · intro V₀ V₁ f
    constructor
    · intro hf
      refine ⟨⟨f, hf⟩, rfl, fun φ hφ => Coalgebra.Hom.ext hφ⟩
    · rintro ⟨φ, rfl, -⟩
      exact φ.h
  · intro V₀ V₁ V₂ φ ψ
    exact Coalgebra.comp_f φ ψ

end LeanGaia.Coalgebras
