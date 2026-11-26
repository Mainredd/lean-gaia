import LeanGaia.Enunciados.Foundations.Practica

/-!
# Práctica (pruebas)

Una línea sobre `Function.Semiconj.comp_left` de Mathlib.
-/

namespace LeanGaia.Practica

universe u v w

theorem semiconjComp : SemiconjComp.{u, v, w} :=
  fun _ _ _ _ _ _ _ _ hr hq => hq.comp_left hr

end LeanGaia.Practica
