import LeanGaia.Enunciados.Gluing.EnsamblajeAprendices

/-!
# Q15.2. Ensamblaje de aprendices por pullback (prueba)

Todo es cuenta directa sobre los pares compatibles `x = ⟨(p₁, p₂), f₁ p₁ = f₂ p₂⟩`.

* **Punto 2** (`interfaces`): `I₁(p₁, a) = I₁₂(f₁ p₁, a) = I₁₂(f₂ p₂, a) = I₂(p₂, a)`, y lo
  mismo con `r`, porque `f₁` y `f₂` preservan `I` y `r`.
* **Punto 1, existencia**: la primera proyección preserva `I`, `U` y `r` por definición del
  aprendiz ensamblado; la segunda preserva `U` por definición y preserva `I` y `r` por el punto 2.
* **Punto 1, unicidad**: si las proyecciones preservan `(I, U, r)`, la primera fija `I` y `r`
  (`I(x, a) = I₁(x₁, a)`) y las dos juntas fijan las dos componentes de `U(x, a, b)`.
* **Punto 3**: `h p = ⟨(g₁ p, g₂ p), _⟩`; preserva `I`, `U` y `r` porque `g₁` y `g₂` lo hacen, y
  es única porque un elemento del subtipo queda determinado por sus dos componentes.
-/

namespace LeanGaia.EnsamblajeAprendices

open CategoryTheory
open LeanGaia.Retropropagacion

universe u

/-- Punto 2: sobre los pares compatibles, los dos módulos tienen la misma implementación y el
mismo pedido. -/
private theorem interfaces {A B : Type u} {L₁ L₂ L₁₂ : Aprendiz A B} {f₁ : L₁.P → L₁₂.P}
    {f₂ : L₂.P → L₁₂.P} (h₁ : Preserva L₁ L₁₂ f₁) (h₂ : Preserva L₂ L₁₂ f₂)
    (p₁ : L₁.P) (p₂ : L₂.P) (hp : f₁ p₁ = f₂ p₂) :
    (∀ a, L₁.I p₁ a = L₂.I p₂ a) ∧ ∀ a b, L₁.r p₁ a b = L₂.r p₂ a b := by
  refine ⟨fun a => ?_, fun a b => ?_⟩
  · rw [← h₁.I p₁ a, ← h₂.I p₂ a, hp]
  · rw [← h₁.r p₁ a b, ← h₂.r p₂ a b, hp]

theorem ensamblajeDeAprendicesPorPullback : EnsamblajeDeAprendicesPorPullback.{u} := by
  intro A B L₁ L₂ L₁₂ f₁ f₂ h₁ h₂
  refine ⟨⟨⟨fun _ _ => rfl, fun _ _ _ => rfl, fun _ _ _ => rfl⟩,
      ⟨fun x a => ((interfaces h₁ h₂ x.1.1 x.1.2 x.2).1 a).symm, fun _ _ _ => rfl,
        fun x a b => ((interfaces h₁ h₂ x.1.1 x.1.2 x.2).2 a b).symm⟩⟩,
    ?_, interfaces h₁ h₂, ?_⟩
  · -- unicidad del aprendiz sobre `P`
    intro I U r k₁ k₂
    refine ⟨?_, ?_, ?_⟩
    · funext x a
      exact (k₁.I x a).symm
    · funext x a b
      exact Subtype.ext (Prod.ext (k₁.U x a b).symm (k₂.U x a b).symm)
    · funext x a b
      exact (k₁.r x a b).symm
  · -- propiedad universal
    intro L g₁ g₂ k₁ k₂ hc
    refine ⟨fun p => ⟨(g₁ p, g₂ p), hc p⟩,
      ⟨⟨fun p a => k₁.I p a,
        fun p a b => Subtype.ext (Prod.ext (k₁.U p a b) (k₂.U p a b)),
        fun p a b => k₁.r p a b⟩, fun _ => rfl, fun _ => rfl⟩, ?_⟩
    rintro h ⟨-, e₁, e₂⟩
    funext p
    exact Subtype.ext (Prod.ext (e₁ p) (e₂ p))

end LeanGaia.EnsamblajeAprendices
