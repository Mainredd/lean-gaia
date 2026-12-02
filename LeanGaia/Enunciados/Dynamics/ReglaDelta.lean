import LeanGaia.Enunciados.Foundations.Retropropagacion
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# Q10.1. La regla delta de una capa lineal y el contraejemplo de escala de A5 (enunciados)

Paso de la pregunta abierta P10 (seguimiento en el issue #96). El «Reporte sobre GAIA», §5.4,
pide «construir un ejemplo concreto de aprendizaje en el que el filler pueda calcularse
explícitamente y demostrar que corresponde a una actualización conocida». En GAIA (Mahadevan
2024, p. 7) los horns internos del nervio de `Learn` se llenan con la composición de aprendices
de Fong–Spivak–Tuyéras; este paso calcula el caso más simple, una sola capa lineal con error
cuadrático, y lo identifica con la regla delta (LMS) de Widrow y Hoff (1960).

## Lo que dice la fuente y lo que es reconstrucción propia

* **Fuentes.** A5 formaliza las fórmulas del Teorema III.2 de Fong–Spivak–Tuyéras sobre
  representantes euclídeos de `Para`. En el Ejemplo III.4 los autores calculan la actualización
  y el pedido para el error cuadrático. En el Ejemplo V.3 dan ambos para la capa escalar
  `I(w, x) = wx`. La actualización LMS procede de Widrow y Hoff, *Adaptive Switching Circuits*
  (1960).
* **Formalización.** Para toda matriz rectangular de pesos, `ReglaDeltaEsRetropropagacion`
  identifica el aprendiz completo con el de actualización `W - ε (W a - b) aᵀ` y pedido
  `a - Wᵀ (W a - b)`. La biyección entre parámetros euclídeos y matrices también forma parte
  de la prueba.
* **Contraejemplo de escala.** `ReparametrizacionPorEscalaFalla` formaliza el contraejemplo
  descrito en A5 al cociente de la Def. III.1 de Fong et al. La escala `q = 2p` identifica dos
  implementaciones diferenciables y cambia el paso de gradiente.

## Decisiones de formalización

* **Error cuadrático.** `errorCuadratico x y = (x - y)² / 2`. Con él `∂e/∂x (x₀, y) = x₀ - y`,
  cuya inversa en `y` es `z ↦ x₀ - z`: por eso el pedido es `a - ∇_a E`.
* **Capa lineal en `Para`.** `capaLineal n m : ParaMor n m` tiene parámetros `ℝᵐⁿ`
  (`k = m * n`) e implementación `I(p, a) = W(p) a`, donde `W(p)` es la matriz `m × n` con
  `W(p)ᵢⱼ = p_{(i, j)}` y `(i, j) ↦ finProdFinEquiv (i, j) : Fin (m * n)` es la codificación de
  Mathlib (orden lexicográfico: fila por fila). Cualquier otra codificación por una biyección de
  coordenadas da un representante equivalente en `Para` (una reindexación es una isometría), así
  que la elección no cambia el contenido.
* **Regla delta como aprendiz.** `reglaDelta ε n m : Aprendiz ℝⁿ ℝᵐ` tiene parámetros
  `Matrix (Fin m) (Fin n) ℝ` (las matrices de Mathlib, no un espacio euclídeo), implementación
  `W a`, actualización `W - ε (W a - b) aᵀ` (con `Matrix.vecMulVec` para el producto exterior) y
  pedido `a - Wᵀ (W a - b)`. Los vectores de `ℝⁿ = EuclideanSpace ℝ (Fin n)` se pasan a
  funciones con `WithLp.ofLp` para multiplicarlos por matrices y se vuelven con `WithLp.toLp`.
* **Equivalencia.** Se usa la equivalencia completa de A5 (`Aprendiz.Equivalentes`): hay una
  biyección entre `ℝᵐⁿ` y las matrices que respeta implementación, actualización y pedido. La
  `Prop` no fija cuál es (se espera la reorganización `p ↦ W(p)`).
* **Tasa `ε`.** Cualquier real, como en el issue: el cálculo no necesita `ε > 0` (que es
  hipótesis de A5 sólo para las leyes de funtor). Es más general que restringirlo a `ε > 0`.
* **Tamaños.** Cualesquiera `n m : ℕ`, incluidos los casos degenerados `n = 0` o `m = 0`.

## Qué se usa de Mathlib

`EuclideanSpace`, `gradient` (vía `retropropagacion` de A5), `Matrix.of`, `Matrix.mulVec`
(`*ᵥ`), `Matrix.vecMulVec`, `Matrix.transpose` (`ᵀ`), `finProdFinEquiv`, `WithLp.toLp` y
`WithLp.ofLp`. De A5: `Aprendiz`, `Aprendiz.Equivalentes`, `ParaMor`, `Rn` y
`retropropagacion`. Mathlib no tiene `Learn`, `Para` ni la regla delta.
-/

namespace LeanGaia.ReglaDelta

open Matrix LeanGaia.Retropropagacion

/-- **Error cuadrático** `e(x, y) = (x - y)² / 2`, con `x` la salida e `y` el objetivo
(Fong–Spivak–Tuyéras, Ejemplo III.4). -/
noncomputable def errorCuadratico (x y : ℝ) : ℝ := (x - y) ^ 2 / 2

/-- Matriz `W(p) ∈ ℝ^{m × n}` de un vector de parámetros `p ∈ ℝᵐⁿ`: `W(p)ᵢⱼ = p_{(i, j)}`, con la
codificación `finProdFinEquiv : Fin m × Fin n ≃ Fin (m * n)` de Mathlib (fila por fila). -/
def matrizDeParametros {m n : ℕ} (p : Rn (m * n)) : Matrix (Fin m) (Fin n) ℝ :=
  Matrix.of fun i j => p (finProdFinEquiv (i, j))

/-- **Capa lineal** `ℝⁿ → ℝᵐ` como representante de `Para` (reconstrucción propia sobre la
Def. III.1 de Fong et al.): parámetros `ℝᵐⁿ`, que codifican una matriz `W ∈ ℝ^{m × n}`, e
implementación `I(p, a) = W(p) a`. -/
def capaLineal (n m : ℕ) : ParaMor n m :=
  ⟨m * n, fun p a => WithLp.toLp 2 (matrizDeParametros p *ᵥ WithLp.ofLp a)⟩

/-- **Aprendiz de la regla delta** (Widrow y Hoff 1960; regla LMS) `ℝⁿ → ℝᵐ` con tasa `ε`:
parámetros `W ∈ ℝ^{m × n}`, implementación `I(W, a) = W a`, actualización
`U(W, a, b) = W - ε (W a - b) aᵀ` y pedido `r(W, a, b) = a - Wᵀ (W a - b)`. El pedido
especializa el Ejemplo III.4 de Fong et al. y extiende a matrices el cálculo escalar de su
Ejemplo V.3. -/
noncomputable def reglaDelta (ε : ℝ) (n m : ℕ) : Aprendiz (Rn n) (Rn m) where
  P := Matrix (Fin m) (Fin n) ℝ
  I W a := WithLp.toLp 2 (W *ᵥ WithLp.ofLp a)
  U W a b := W - ε • vecMulVec (W *ᵥ WithLp.ofLp a - WithLp.ofLp b) (WithLp.ofLp a)
  r W a b := WithLp.toLp 2 (WithLp.ofLp a - Wᵀ *ᵥ (W *ᵥ WithLp.ofLp a - WithLp.ofLp b))

/-- **Q10.1. La regla delta es la retropropagación de una capa lineal.**

Enunciado informal (objetivo Q10.1 de `hoja-de-ruta.toml`): sea `e(x, y) = (x - y)²/2` el error
cuadrático y `ε ∈ ℝ`. Para la capa lineal `ℝⁿ → ℝᵐ` de `Para` (parámetros `W ∈ ℝ^{m × n}`,
codificados en `ℝᵐⁿ`; implementación `I(W, a) = W a`), el aprendiz `L_{ε,e}` de la
retropropagación de A5 es equivalente, en `Learn`, al aprendiz de la regla delta de
Widrow–Hoff: parámetros `ℝ^{m × n}`, `I(W, a) = W a`, `U(W, a, b) = W - ε (W a - b) aᵀ` y
`r(W, a, b) = a - Wᵀ (W a - b)`. Con error cuadrático, la retropropagación de Fong–Spivak–Tuyéras
en una capa lineal es exactamente la regla LMS, y su pedido es el objetivo retropropagado.

El «Reporte sobre GAIA», §5.4, y GAIA (Mahadevan 2024), p. 7, motivan el ejemplo.
La identificación matricial reúne la regla LMS de Widrow y Hoff (1960) y las fórmulas de
Fong–Spivak–Tuyéras (Teorema III.2, Ejemplos III.4 y V.3) sobre representantes euclídeos.

Formalización: para todo `ε : ℝ` y todos `n m : ℕ`,
`retropropagacion ε errorCuadratico (capaLineal n m)` es `Aprendiz.Equivalentes` a
`reglaDelta ε n m`. -/
def ReglaDeltaEsRetropropagacion : Prop :=
  ∀ (ε : ℝ) (n m : ℕ),
    (retropropagacion ε errorCuadratico (capaLineal n m)).Equivalentes (reglaDelta ε n m)

/-- Representante euclídeo con un parámetro real `p`. La salida `s • p` lee el parámetro
en la escala `s` y es independiente de la entrada. Se usa en el contraejemplo de A5. -/
def lecturaEscalada (s : ℝ) : ParaMor 1 1 := ⟨1, fun p _ => s • p⟩

/-- **Contraejemplo de reparametrización de A5.** Las implementaciones `F(p, a) = p` y
`G(q, a) = q/2` son diferenciables y coinciden bajo la equivalencia lineal continua `q = 2p`.
Sus aprendices con paso uno y error cuadrático son inequivalentes. La implementación obliga
a usar esa misma escala y, con objetivo cero, las actualizaciones desde `p = 1` y `q = 2` dan
cero y `3/2`. Es un contraejemplo propio al descenso de las fórmulas del Teorema III.2 de
Fong–Spivak–Tuyéras al cociente de su Def. III.1, incluso para cambios lineales invertibles. -/
def ReparametrizacionPorEscalaFalla : Prop :=
  let F := lecturaEscalada 1
  let G := lecturaEscalada (1 / 2)
  (F.Diferenciable ∧ G.Diferenciable) ∧
    (∃ φ : Rn 1 ≃L[ℝ] Rn 1, (∀ p, φ p = (2 : ℝ) • p) ∧ ∀ p a, G.I (φ p) a = F.I p a) ∧
    ¬ (retropropagacion 1 errorCuadratico F).Equivalentes (retropropagacion 1 errorCuadratico G)

end LeanGaia.ReglaDelta
