import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Dynamics.FixedPoints.Basic

/-!
# T8. Estabilidad ante incompatibilidad aproximada (enunciado)

Fuente: «Reporte sobre GAIA» (documento de trabajo), §7, T8: «En una arquitectura real, la
conmutatividad estricta puede resultar demasiado fuerte. Supongamos que
`d_Y(r T_X(x), T_Y r(x)) ≤ ε` y que `T_Y` es una contracción con constante `q < 1`. Estudiar
y formalizar la estimación `d_Y(r T_X^n(x), T_Y^n r(x)) ≤ ε (1 − q^n)/(1 − q)`. En
particular, si existen puntos fijos `x*`, `y*`, se obtiene `d_Y(r(x*), y*) ≤ ε/(1 − q)`.»

Es la versión aproximada de T3 (`LeanGaia.Control.SemiconjIterado`) y de T7
(`LeanGaia.Convergencia.ConvergenciaCompatible`): con `ε = 0` se recupera la conmutación
estricta `r ∘ T_X = T_Y ∘ r`.

Decisiones de formalización (reconstrucción propia, no del informe):

* **Cuantificación de la hipótesis.** El informe escribe `d_Y(r T_X(x), T_Y r(x)) ≤ ε` sin
  decir para qué `x`. Se lee como cota uniforme, `∀ x`: es la lectura que hace verdadera la
  estimación iterada, cuya prueba aplica la hipótesis en cada punto `T_X^k(x)` de la órbita
  (con la hipótesis sólo en un `x` fijo la estimación es falsa en general). La misma
  hipótesis vale para las dos partes; la segunda sólo la usa en `x*`.
* **Puntos fijos.** «Si existen puntos fijos `x*`, `y*`» se lee como: `x*` es punto fijo
  cualquiera de `T_X` e `y*` de `T_Y` (`Function.IsFixedPt`). No se pide completitud ni
  que sean los de Banach: `y*` es único por ser `T_Y` contracción, y `x*` puede ser
  cualquiera.
* `X` es un tipo cualquiera: el informe sólo usa la métrica `d_Y`, y ni `T_X` ni `r` tienen
  que ser continuas. `Y` es `MetricSpace`, como en el informe y en T7.
* «Contracción con constante `q < 1`» es `ContractingWith q T_Y` de Mathlib (`q < 1` y
  `T_Y` es `q`-Lipschitz), con `q : NNReal`, igual que en T7.
* `ε : ℝ` no lleva la hipótesis `0 ≤ ε`: se deduce de la hipótesis principal si `X` es no
  vacío, y si `X` es vacío el enunciado es trivial.
* La iteración es `f^[n]` de Lean (`Nat.iterate`), como en T3; para `n = 0` la cota es `0`.
-/

namespace LeanGaia.Estabilidad

universe u v

/-- **T8. Estabilidad ante incompatibilidad aproximada.**

Enunciado informal (informe, §7 T8): sean `T_X : X → X`, `T_Y : Y → Y` con `Y` métrico,
`r : X → Y` tal que `d_Y(r T_X(x), T_Y r(x)) ≤ ε` para todo `x`, y `T_Y` una contracción de
constante `q < 1`. Entonces, para todo `n ∈ ℕ` y todo `x`,
`d_Y(r T_X^n(x), T_Y^n r(x)) ≤ ε (1 − q^n)/(1 − q)`; y si `x*` es punto fijo de `T_X` e `y*`
de `T_Y`, entonces `d_Y(r(x*), y*) ≤ ε/(1 − q)`.

Diferencias con la fuente: la hipótesis se toma para todo `x` (el informe no cuantifica; ver
el comentario del módulo). En lo demás es la misma estimación, sin hipótesis métricas
sobre `X`. -/
def EstabilidadAproximada : Prop :=
  ∀ (X : Type u) (Y : Type v) [MetricSpace Y] (r : X → Y) (TX : X → X) (TY : Y → Y)
    (q : NNReal) (ε : ℝ),
    ContractingWith q TY →
    (∀ x, dist (r (TX x)) (TY (r x)) ≤ ε) →
    (∀ (n : ℕ) (x : X),
        dist (r (TX^[n] x)) (TY^[n] (r x)) ≤ ε * (1 - (q : ℝ) ^ n) / (1 - q)) ∧
    (∀ (xs : X) (ys : Y), Function.IsFixedPt TX xs → Function.IsFixedPt TY ys →
        dist (r xs) ys ≤ ε / (1 - q))

end LeanGaia.Estabilidad
