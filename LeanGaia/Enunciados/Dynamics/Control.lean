import Mathlib.Logic.Function.Iterate
import Mathlib.Dynamics.FixedPoints.Basic

/-!
# Control de instalación (enunciados)

Dos hechos que Mathlib ya trae. Están acá sólo para comprobar que el proyecto
compila y para mostrar la convención: el enunciado es una `Prop` en
`Enunciados/`, la prueba vive en `Pruebas/`. No son resultados propios.
-/

namespace LeanGaia.Control

universe u v

/-- Si `r ∘ T = S ∘ r`, entonces `r ∘ T^[n] = S^[n] ∘ r` para todo `n`. -/
def SemiconjIterado : Prop :=
  ∀ (X : Type u) (Y : Type v) (r : X → Y) (T : X → X) (S : Y → Y),
    Function.Semiconj r T S → ∀ n : ℕ, Function.Semiconj r T^[n] S^[n]

/-- Un semiconjugado manda puntos fijos en puntos fijos. -/
def SemiconjPuntoFijo : Prop :=
  ∀ (X : Type u) (Y : Type v) (r : X → Y) (T : X → X) (S : Y → Y),
    Function.Semiconj r T S → ∀ x : X, Function.IsFixedPt T x → Function.IsFixedPt S (r x)

end LeanGaia.Control
