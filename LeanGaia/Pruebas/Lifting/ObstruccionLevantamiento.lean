import LeanGaia.Enunciados.Lifting.ObstruccionLevantamiento

/-!
# T9. Obstrucciones al levantamiento (prueba)

Testigo: `n = 0`, `k = 0`. El cuerno `Λ[0, 0]` no tiene símplices (todo subconjunto de
`Fin 1` unido con `{0}` es todo `Fin 1`), así que el problema de levantamiento se reduce a
elegir un vértice de `X` sobre el punto. Las dinámicas `a` y `b` son identidades; `Y` es el
conjunto simplicial constante en un punto (con la identidad) y `X` es el conjunto
simplicial constante en `Bool` con la dinámica `b ↦ !b`.

* En `SSet` hay levantamiento: el vértice constante `false`.
* En `Coalg(𝟭)` no lo hay: un morfismo de coálgebras `(Δ[0], 𝟙) ⟶ X` es un vértice fijo
  por la dinámica, y `!b ≠ b`.
-/

namespace LeanGaia.Levantamiento

open CategoryTheory CategoryTheory.Endofunctor Simplicial

universe u

/-- `Λ[0, 0]` no tiene símplices. -/
private lemma horn_vacio (m : SimplexCategoryᵒᵖ) (x : (Λ[0, 0] : SSet.{u}).obj m) : False := by
  obtain ⟨s, hs⟩ := x
  apply hs
  ext j
  simp [Fin.fin_one_eq_zero j]

private lemma desdeHorn_ext {Z : SSet.{u}} (φ ψ : (Λ[0, 0] : SSet.{u}) ⟶ Z) : φ = ψ := by
  ext m x; exact (horn_vacio m x).elim

theorem obstruccionAlLevantamiento : ObstruccionAlLevantamiento.{u} := by
  let cte (T : Type u) : SSet.{u} := (Functor.const SimplexCategoryᵒᵖ).obj T
  let aPunto (Z : SSet.{u}) : Z ⟶ cte PUnit.{u + 1} := { app := fun _ _ => PUnit.unit }
  have aPunto_ext {Z : SSet.{u}} (φ ψ : Z ⟶ cte PUnit.{u + 1}) : φ = ψ := by
    ext
    rfl
  let desdeHorn (Z : SSet.{u}) : (Λ[0, 0] : SSet.{u}) ⟶ Z :=
    { app := fun m x => (horn_vacio m x).elim
      naturality := by
        intro m _ _
        ext x
        exact (horn_vacio m x).elim }
  let negar : cte (ULift.{u} Bool) ⟶ cte (ULift.{u} Bool) :=
    (Functor.const SimplexCategoryᵒᵖ).map (fun b => ⟨!b.down⟩)
  let X : Coalgebra (𝟭 SSet.{u}) := ⟨cte (ULift.{u} Bool), negar⟩
  let Y : Coalgebra (𝟭 SSet.{u}) := ⟨cte PUnit.{u + 1}, 𝟙 _⟩
  let p : X ⟶ Y := ⟨aPunto _, aPunto_ext _ _⟩
  let f : (⟨Λ[0, 0], 𝟙 _⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ X := ⟨desdeHorn _, desdeHorn_ext _ _⟩
  let g : (⟨Δ[0], 𝟙 _⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ Y := ⟨aPunto _, aPunto_ext _ _⟩
  refine ⟨0, 0, 𝟙 _, 𝟙 _, by simp, X, Y, p, f, g, ?_, ?_, ?_⟩
  · exact Coalgebra.Hom.ext (desdeHorn_ext _ _)
  · refine ⟨{ app := fun _ _ => ⟨false⟩ }, desdeHorn_ext _ _, aPunto_ext _ _⟩
  · rintro ⟨L, -, -⟩
    let x : (Δ[0] : SSet.{u}).obj (Opposite.op (SimplexCategory.mk 0)) :=
      SSet.stdSimplex.const 0 0 _
    have h := congrArg (fun φ => φ.app (Opposite.op (SimplexCategory.mk 0)) x) L.h
    change L.f.app _ x = negar.app _ (L.f.app _ x) at h
    generalize L.f.app _ x = v at h
    rcases v with ⟨_ | _⟩ <;> simp [negar] at h <;> exact absurd (congrArg ULift.down h) (by decide)

end LeanGaia.Levantamiento
