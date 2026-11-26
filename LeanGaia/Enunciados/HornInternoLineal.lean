import LeanGaia.Enunciados.ReglaDelta

/-!
# Q10.2. El horn interno de dos capas lineales (enunciado)

Paso de la pregunta abierta P10 (seguimiento en el issue #96). El «Reporte sobre GAIA», §5.4,
pide calcular explícitamente un filler y reconocerlo como una actualización conocida. En GAIA
(Mahadevan 2024, p. 7) los horns internos `Λ²₁` del nervio de `Learn` se llenan con la
composición de aprendices de Fong–Spivak–Tuyéras («if f : A → B and g : B → C are two functions
to be learned from a database of samples, their framework works out the updates to the
composition g ∘ f»). Q10.1 identificó una capa lineal con la regla delta; este paso compone dos.

## Lo que dice la fuente y lo que es reconstrucción propia

* **Fuente.** En el nervio de una categoría, el horn `Λ²₁` con aristas `f : A → B` y
  `g : B → C` se llena con un 2-símplice cuya tercera arista es la composición `f · g`, única
  (en `Learn`, a menos de la equivalencia de aprendices). La composición de aprendices es la de
  Fong et al., Def. II.1 (`Aprendiz.comp` de A5).
* **Reconstrucción propia.** El cálculo del filler para dos reglas delta: es la retropropagación
  clásica de una red lineal de dos capas (Saxe, McClelland y Ganguli 2014 estudian su
  dinámica), y no es la regla delta del producto `W₂ W₁`. Ni GAIA ni Fong et al. hacen este
  cálculo.

## Decisiones de formalización

* **El horn sobre representantes.** `Learn` no es una categoría de Mathlib (ver A5), así que no
  se usa `CategoryTheory.nerve` ni `SSet.horn`. Un 2-símplice del nervio con aristas `f`, `g` y
  `h` es una igualdad `h = f · g` en `Learn`, es decir, `h ≈ f · g` sobre representantes
  (`Aprendiz.Equivalentes`). La cláusula 1 dice que los `h` que llenan el horn con aristas
  `reglaDelta ε n m` y `reglaDelta ε m l` son exactamente los equivalentes a `dosCapas ε n m l`:
  eso es a la vez que el filler existe, que es único a menos de equivalencia y que es el
  aprendiz explícito del issue.
* **`dosCapas`.** Parámetros `(W₁, W₂) ∈ ℝ^{m × n} × ℝ^{l × m}` (matrices de Mathlib), con
  `δ = W₂ W₁ a - c`:
  `I((W₁, W₂), a) = W₂ W₁ a`,
  `U((W₁, W₂), a, c) = (W₁ - ε W₂ᵀ δ aᵀ, W₂ - ε δ (W₁ a)ᵀ)` y
  `r((W₁, W₂), a, c) = a - W₁ᵀ W₂ᵀ δ`. Los productos exteriores son `Matrix.vecMulVec`.
* **«Es el paso de descenso por gradiente de `½‖W₂ W₁ a - c‖²`».** Se enuncia con la
  retropropagación de A5 aplicada a la composición en `Para` de dos capas lineales de Q10.1:
  `retropropagacion ε errorCuadratico (capaLineal n m ⬝ capaLineal m l) ≈ dosCapas ε n m l`.
  Como `errorTotal errorCuadratico` de esa composición es `½‖W₂ W₁ a - c‖²`, y `U` es
  `p - ε ∇_p` de ese error con `gradient` de Mathlib, esto dice que la actualización es el paso
  de gradiente en los parámetros `(W₁, W₂)` (codificados en `ℝᵐⁿ⁺ˡᵐ`, primero `W₁`) y que el
  pedido es `a - ∇_a`. Con `ε > 0` esto también saldría de Q10.1 y de la ley de composición de
  A5; acá se afirma para todo `ε` y no depende de esas pruebas.
* **Cláusula 2.** Se enuncia sobre el filler mismo, `reglaDelta ε 1 1 · reglaDelta ε 1 1`, con
  matrices `1 × 1`: hay `ε`, `W₁`, `W₂`, `a`, `c` con `W₂' W₁' ≠ W₂ W₁ - ε δ aᵀ`, donde
  `(W₁', W₂')` es la actualización del filler. Es la lectura literal del issue (un
  contraejemplo con `n = m = l = 1`). No afirma que el filler no sea equivalente a otro aprendiz
  de la regla delta: dice que la matriz producto no se mueve con la regla delta.
* **Tasa y tamaños.** Cualquier `ε : ℝ` y cualesquiera `n m l : ℕ`, como en Q10.1.

## En qué difiere de la fuente

GAIA no hace este cálculo; la `Prop` es una reconstrucción propia que lo hace explícito. La
unicidad del filler se enuncia en `Learn` (a menos de `Aprendiz.Equivalentes`), no en un
conjunto simplicial de Mathlib: el nervio de `Learn` no está construido.

## Qué se usa de Mathlib

`Matrix.mulVec` (`*ᵥ`), `Matrix.vecMulVec`, `Matrix.transpose` (`ᵀ`), `Matrix` como espacio de
parámetros, `WithLp.toLp` y `WithLp.ofLp`. De A5: `Aprendiz`, `Aprendiz.comp`,
`Aprendiz.Equivalentes`, `ParaMor.comp` y `retropropagacion`. De Q10.1: `reglaDelta`,
`capaLineal` y `errorCuadratico`.
-/

namespace LeanGaia.HornInternoLineal

open Matrix LeanGaia.Retropropagacion LeanGaia.ReglaDelta

/-- **Retropropagación de una red lineal de dos capas** `ℝⁿ → ℝᵐ → ℝˡ` con tasa `ε`
(reconstrucción propia; es el descenso por gradiente de `½‖W₂ W₁ a - c‖²`): parámetros
`(W₁, W₂) ∈ ℝ^{m × n} × ℝ^{l × m}`, implementación `I((W₁, W₂), a) = W₂ W₁ a` y, con
`δ = W₂ W₁ a - c`, actualización `U((W₁, W₂), a, c) = (W₁ - ε W₂ᵀ δ aᵀ, W₂ - ε δ (W₁ a)ᵀ)` y
pedido `r((W₁, W₂), a, c) = a - W₁ᵀ W₂ᵀ δ`. -/
noncomputable def dosCapas (ε : ℝ) (n m l : ℕ) : Aprendiz (Rn n) (Rn l) where
  P := Matrix (Fin m) (Fin n) ℝ × Matrix (Fin l) (Fin m) ℝ
  I W a := WithLp.toLp 2 (W.2 *ᵥ (W.1 *ᵥ WithLp.ofLp a))
  U W a c :=
    (W.1 - ε • vecMulVec (W.2ᵀ *ᵥ (W.2 *ᵥ (W.1 *ᵥ WithLp.ofLp a) - WithLp.ofLp c))
        (WithLp.ofLp a),
      W.2 - ε • vecMulVec (W.2 *ᵥ (W.1 *ᵥ WithLp.ofLp a) - WithLp.ofLp c)
        (W.1 *ᵥ WithLp.ofLp a))
  r W a c := WithLp.toLp 2
    (WithLp.ofLp a - W.1ᵀ *ᵥ (W.2ᵀ *ᵥ (W.2 *ᵥ (W.1 *ᵥ WithLp.ofLp a) - WithLp.ofLp c)))

/-- **Q10.2. El horn interno de dos capas lineales.**

Enunciado informal (objetivo Q10.2 de `hoja-de-ruta.toml`): en el nervio de `Learn`, el horn
interno `Λ²₁` con aristas `f : ℝⁿ → ℝᵐ` y `g : ℝᵐ → ℝˡ` se llena, de forma única a menos de
equivalencia, con la composición `f · g`. Sean `f` y `g` los aprendices de la regla delta de
Q10.1 con la misma tasa `ε`. (1) `f · g` tiene parámetros `(W₁, W₂)`, implementación
`W₂ W₁ a`, actualización `U((W₁, W₂), a, c) = (W₁ - ε W₂ᵀ δ aᵀ, W₂ - ε δ (W₁ a)ᵀ)` con
`δ = W₂ W₁ a - c`, y pedido `r((W₁, W₂), a, c) = a - W₁ᵀ W₂ᵀ δ`: es el paso de descenso por
gradiente de `½‖W₂ W₁ a - c‖²` en `(W₁, W₂)`, la retropropagación clásica de una red lineal de
dos capas. (2) El filler no es la regla delta del producto: hay `ε`, `W₁`, `W₂`, `a`, `c` (con
`n = m = l = 1`) para los que `W₂' W₁' ≠ W₂ W₁ - ε δ aᵀ`, donde `(W₁', W₂') = U((W₁, W₂), a, c)`.

Fuente: GAIA (Mahadevan 2024), p. 7; «Reporte sobre GAIA», §5.4. Reconstrucción propia: el
cálculo, y su identificación con la retropropagación de una red lineal de dos capas (Saxe,
McClelland y Ganguli 2014).

Formalización: para todo `ε : ℝ` y todos `n m l : ℕ`,

1. (el horn) para todo aprendiz `h : ℝⁿ → ℝˡ`, `h ≈ reglaDelta ε n m · reglaDelta ε m l` si y
   sólo si `h ≈ dosCapas ε n m l`; en particular el filler es `dosCapas` a menos de
   equivalencia;
2. (es descenso por gradiente)
   `retropropagacion ε errorCuadratico (capaLineal n m ⬝ capaLineal m l) ≈ dosCapas ε n m l`;

y 3. (no es la regla delta del producto) hay `ε`, `W₁ W₂ ∈ ℝ^{1 × 1}` y `a c ∈ ℝ¹` tales que,
con `(W₁', W₂')` la actualización de `reglaDelta ε 1 1 · reglaDelta ε 1 1`,
`W₂' W₁' ≠ W₂ W₁ - ε (W₂ W₁ a - c) aᵀ`. -/
def HornInternoDosCapasLineales : Prop :=
  (∀ (ε : ℝ) (n m l : ℕ),
    -- 1. el filler del horn, único a menos de equivalencia, es `dosCapas`
    (∀ h : Aprendiz (Rn n) (Rn l),
      h.Equivalentes ((reglaDelta ε n m).comp (reglaDelta ε m l)) ↔
        h.Equivalentes (dosCapas ε n m l)) ∧
    -- 2. `dosCapas` es la retropropagación de la composición de dos capas lineales en `Para`
    (retropropagacion ε errorCuadratico
      ((capaLineal n m).comp (capaLineal m l))).Equivalentes (dosCapas ε n m l)) ∧
  -- 3. el filler no mueve el producto `W₂ W₁` con la regla delta
  ∃ (ε : ℝ) (W₁ W₂ : Matrix (Fin 1) (Fin 1) ℝ) (a c : Rn 1),
    let W' : Matrix (Fin 1) (Fin 1) ℝ × Matrix (Fin 1) (Fin 1) ℝ :=
      ((reglaDelta ε 1 1).comp (reglaDelta ε 1 1)).U (W₁, W₂) a c
    W'.2 * W'.1 ≠
      W₂ * W₁ - ε • vecMulVec ((W₂ * W₁) *ᵥ WithLp.ofLp a - WithLp.ofLp c) (WithLp.ofLp a)

end LeanGaia.HornInternoLineal
