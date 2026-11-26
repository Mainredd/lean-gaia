import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.Logic.Function.Conjugate

/-!
# T6. Actualizaciones cuadráticas (enunciado)

Fuente: «Reporte sobre GAIA» (documento de trabajo), §6 («Caso particular: funciones de
pérdida cuadráticas») y §7, T6: «Formalizar la equivalencia entre la conmutatividad
`r T_σ = T_τ r` y las condiciones matriciales obtenidas en la sección anterior.»

En §6 cada símplice `σ` tiene un espacio de parámetros `P_σ`, una pérdida
`L_σ(p) = ½ pᵀ Q_σ p - b_σᵀ p` con `Q_σ` simétrica, y la actualización por descenso de
gradiente `T_σ(p) = p - η_σ ∇L_σ(p) = (I - η_σ Q_σ) p + η_σ b_σ`. Las restricciones a caras
son aplicaciones lineales `r = r_{σ,τ} : P_σ → P_τ`, y el informe afirma que
`r T_σ = T_τ r` equivale a `η_σ r Q_σ = η_τ Q_τ r` y `η_σ r b_σ = η_τ b_τ`.

Decisiones de formalización (reconstrucción propia, no del informe):

* `P_σ = ι → ℝ` con `ι` un tipo finito cualquiera (las coordenadas), de modo que las
  aplicaciones lineales son matrices y las condiciones son matriciales, como pide T6.
  La restricción `r` es una matriz `κ × ι` que actúa con `Matrix.mulVec`.
* La compatibilidad `r T_σ = T_τ r` se escribe `Function.Semiconj (r *ᵥ ·) T_σ T_τ`, la
  misma forma que en T3 (`LeanGaia.Control.SemiconjIterado`).
* El gradiente se toma respecto del producto escalar usual `⬝ᵥ`: «`∇L(p) = g`» se escribe
  `fderiv ℝ L p v = g ⬝ᵥ v` para todo `v`. Así no hace falta pasar por `EuclideanSpace`.
-/

namespace LeanGaia.Cuadraticas

open Matrix

universe u v

/-- Pérdida cuadrática `L(p) = ½ pᵀ Q p - bᵀ p` sobre `ι → ℝ` (informe, §6).

Mathlib tiene `Matrix.toQuadraticMap'` (que da `pᵀ Q p`, sin el `½` ni el término lineal);
se define aparte para escribir la fórmula del informe tal cual. -/
noncomputable def perdidaCuadratica {ι : Type u} [Fintype ι]
    (Q : Matrix ι ι ℝ) (b : ι → ℝ) (p : ι → ℝ) : ℝ :=
  (1 / 2 : ℝ) * (p ⬝ᵥ (Q *ᵥ p)) - b ⬝ᵥ p

/-- Actualización `T(p) = (I - η Q) p + η b` con paso `η` (informe, §6). -/
def actualizacionCuadratica {ι : Type u} [Fintype ι] [DecidableEq ι]
    (η : ℝ) (Q : Matrix ι ι ℝ) (b : ι → ℝ) (p : ι → ℝ) : ι → ℝ :=
  (1 - η • Q) *ᵥ p + η • b

/-- **T6. Actualizaciones cuadráticas.**

Enunciado informal (informe, §6 y §7 T6): sea `L_σ(p) = ½ pᵀ Q_σ p - b_σᵀ p` con `Q_σ`
simétrica y `T_σ(p) = (I - η_σ Q_σ) p + η_σ b_σ`, y lo mismo para `τ`. Entonces:

1. `T_σ` es el paso de descenso de gradiente de `L_σ`: `L_σ` es diferenciable, su gradiente
   en `p` es `Q_σ p - b_σ` y `T_σ(p) = p - η_σ (Q_σ p - b_σ)`;
2. para toda aplicación lineal `r : P_σ → P_τ` (una matriz), `r T_σ = T_τ r` si y sólo si
   `η_σ r Q_σ = η_τ Q_τ r` y `η_σ r b_σ = η_τ b_τ`.

El punto 2 es el resultado de T6. El punto 1 es la deducción que el informe hace en §6
(«Entonces…») para pasar de `L_σ` a `T_σ`; se incluye para que `T_σ` sea de verdad la
actualización por gradiente de la pérdida cuadrática y no una fórmula suelta.

Diferencias con la fuente: el punto 2 se pide para toda matriz `Q_σ`, `Q_τ` (no sólo
simétricas) y todos los pasos `η_σ, η_τ ∈ ℝ` (sin pedir `η > 0`); es decir, el enunciado es
más fuerte que el del informe. La simetría sólo se usa en el punto 1, donde sin ella el
gradiente sería `½ (Q + Qᵀ) p - b`. -/
def ActualizacionesCuadraticas : Prop :=
  (∀ (ι : Type u) [Fintype ι] [DecidableEq ι] (Q : Matrix ι ι ℝ) (b : ι → ℝ) (η : ℝ),
    Q.IsSymm → ∀ p : ι → ℝ,
      DifferentiableAt ℝ (perdidaCuadratica Q b) p ∧
      (∀ w : ι → ℝ, fderiv ℝ (perdidaCuadratica Q b) p w = (Q *ᵥ p - b) ⬝ᵥ w) ∧
      actualizacionCuadratica η Q b p = p - η • (Q *ᵥ p - b)) ∧
  (∀ (ι : Type u) (κ : Type v) [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
    (Qσ : Matrix ι ι ℝ) (bσ : ι → ℝ) (ησ : ℝ)
    (Qτ : Matrix κ κ ℝ) (bτ : κ → ℝ) (ητ : ℝ) (r : Matrix κ ι ℝ),
    Function.Semiconj (r *ᵥ ·) (actualizacionCuadratica ησ Qσ bσ)
        (actualizacionCuadratica ητ Qτ bτ) ↔
      ησ • (r * Qσ) = ητ • (Qτ * r) ∧ ησ • (r *ᵥ bσ) = ητ • bτ)

end LeanGaia.Cuadraticas
