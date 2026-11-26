import LeanGaia.Enunciados.Dynamics.ConvergenciaCompatible

/-!
# T7. Convergencia compatible (prueba)

`r(p*_σ)` es punto fijo de `T_τ`, porque `T_τ (r p*_σ) = r (T_σ p*_σ) = r p*_σ`
(`Function.IsFixedPt.map`); por la unicidad del punto fijo de Banach
(`ContractingWith.fixedPoint_unique`) es `p*_τ`.
-/

namespace LeanGaia.Convergencia

universe u v w

theorem convergenciaCompatible : ConvergenciaCompatible.{u, v, w} :=
  fun _ _ _ _ _ _ T hT _ _ hconm σ τ f =>
    ContractingWith.fixedPoint_unique (hT τ)
      ((ContractingWith.fixedPoint_isFixedPt (f := T σ) (hT σ)).map (hconm σ τ f))

end LeanGaia.Convergencia
