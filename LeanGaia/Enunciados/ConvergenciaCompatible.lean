import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Logic.Function.Conjugate

/-!
# T7. Convergencia compatible (enunciado)

Fuente: «Reporte sobre GAIA» (documento de trabajo), §7, T7: «Supongamos que cada `P_σ` es
un espacio métrico completo no vacío, cada `T_σ` es una contracción y las restricciones
conmutan con la dinámica. Por el teorema del punto fijo de Banach, existen puntos fijos
únicos `p*_σ`. Demostrar que `r_{σ,τ}(p*_σ) = p*_τ`. De esta manera, los puntos fijos
locales forman una familia compatible.»

En el informe (§5–§6) cada símplice `σ` tiene un espacio de parámetros `P_σ` con una
dinámica `T_σ : P_σ → P_σ`, y cada cara `τ` de `σ` una restricción
`r_{σ,τ} : P_σ → P_τ`; «las restricciones conmutan con la dinámica» es
`r_{σ,τ} ∘ T_σ = T_τ ∘ r_{σ,τ}`.

Decisiones de formalización (reconstrucción propia, no del informe):

* Los símplices son un tipo `ι` cualquiera y las caras un tipo `Cara σ τ` de «flechas de
  restricción» de `σ` a `τ`, cada una con su aplicación `r σ τ f : P σ → P τ`. Así se
  admiten varias restricciones entre el mismo par (como las distintas caras de un
  conjunto simplicial) y el caso de un solo par `P_σ → P_τ` es un caso particular. No se
  pide funtorialidad: el resultado no la usa.
* «Contracción» es `ContractingWith K` de Mathlib (Lipschitz con constante `K < 1`), con una
  constante `K σ` propia de cada símplice. «Métrico» es `MetricSpace` (no pseudométrico),
  como en el informe.
* El punto fijo de Banach es `ContractingWith.fixedPoint` de Mathlib, que existe por ser
  `P σ` completo y no vacío; Mathlib prueba su unicidad (`ContractingWith.fixedPoint_unique`).
* La conmutación se escribe `Function.Semiconj (r σ τ f) (T σ) (T τ)`, la misma forma que
  en T3 y T4 (`LeanGaia.Control.SemiconjPuntoFijo`).
* No se pide que las restricciones sean continuas: el informe no lo pide y el enunciado
  no lo necesita.
-/

namespace LeanGaia.Convergencia

universe u v w

/-- **T7. Convergencia compatible.**

Enunciado informal (informe, §7 T7): sea, para cada símplice `σ`, un espacio métrico
completo no vacío `P_σ` con una contracción `T_σ : P_σ → P_σ`, y sean restricciones
`r_{σ,τ} : P_σ → P_τ` que conmutan con la dinámica: `r_{σ,τ} ∘ T_σ = T_τ ∘ r_{σ,τ}`.
Entonces los puntos fijos de Banach `p*_σ` de cada `T_σ` cumplen `r_{σ,τ}(p*_σ) = p*_τ`;
es decir, forman una familia compatible.

Diferencias con la fuente: ninguna en el contenido. La familia de símplices y caras es
arbitraria (un tipo `ι` y tipos `Cara σ τ`), lo que incluye el caso del informe. -/
def ConvergenciaCompatible : Prop :=
  ∀ (ι : Type u) (P : ι → Type v) [∀ σ, MetricSpace (P σ)] [∀ σ, CompleteSpace (P σ)]
    [∀ σ, Nonempty (P σ)] (K : ι → NNReal) (T : ∀ σ, P σ → P σ)
    (hT : ∀ σ, ContractingWith (K σ) (T σ))
    (Cara : ι → ι → Type w) (r : ∀ σ τ, Cara σ τ → P σ → P τ),
    (∀ σ τ (f : Cara σ τ), Function.Semiconj (r σ τ f) (T σ) (T τ)) →
    ∀ σ τ (f : Cara σ τ),
      r σ τ f (ContractingWith.fixedPoint (T σ) (hT σ)) =
        ContractingWith.fixedPoint (T τ) (hT τ)

end LeanGaia.Convergencia
