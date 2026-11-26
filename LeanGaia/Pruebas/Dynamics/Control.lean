import LeanGaia.Enunciados.Dynamics.Control

/-!
# Control de instalación (pruebas)

Ambas pruebas son una línea sobre Mathlib.
-/

namespace LeanGaia.Control

universe u v

theorem semiconjIterado : SemiconjIterado.{u, v} :=
  fun _ _ _ _ _ h n => h.iterate_right n

theorem semiconjPuntoFijo : SemiconjPuntoFijo.{u, v} :=
  fun _ _ _ _ _ h _ hx => hx.map h

end LeanGaia.Control
