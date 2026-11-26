import Mathlib.Logic.Function.Conjugate

/-!
# Práctica (enunciados)

Ejercicio para probar el ciclo automático. Mathlib ya lo trae; no es un
resultado propio.
-/

namespace LeanGaia.Practica

universe u v w

/-- Si `r ∘ T = S ∘ r` y `q ∘ S = U ∘ q`, entonces `(q ∘ r) ∘ T = U ∘ (q ∘ r)`. -/
def SemiconjComp : Prop :=
  ∀ (X : Type u) (Y : Type v) (Z : Type w) (r : X → Y) (q : Y → Z)
    (T : X → X) (S : Y → Y) (U : Z → Z),
    Function.Semiconj r T S → Function.Semiconj q S U → Function.Semiconj (q ∘ r) T U

end LeanGaia.Practica
