import LeanGaia.Enunciados.Dynamics.ReglaDelta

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
  Fong–Spivak–Tuyéras, Prop. II.4, apartado a) *Composition* (`Aprendiz.comp` de A5).
  [*Backprop as Functor*, p. 4](https://arxiv.org/pdf/1711.10455#page=4)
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
* **Contraejemplo escalar.** Se enuncia sobre el filler `reglaDelta ε 1 1 · reglaDelta ε 1 1`, con
  matrices `1 × 1`: hay `ε`, `W₁`, `W₂`, `a`, `c` con `W₂' W₁' ≠ W₂ W₁ - ε δ aᵀ`, donde
  `(W₁', W₂')` es la actualización del filler. Es la lectura literal del issue (un
  contraejemplo con `n = m = l = 1`). No afirma que el filler no sea equivalente a otro aprendiz
  de la regla delta: dice que la matriz producto no se mueve con la regla delta.
* **Tasa y tamaños.** Cualquier `ε : ℝ` y cualesquiera `n m l : ℕ`, como en Q10.1.

## Corrección (issue #111): las fórmulas en las coordenadas `(W₁, W₂)`

La primera versión, `HornInternoDosCapasLineales`, afirmaba `f · g ≈ dosCapas` y
`retropropagacion … ≈ dosCapas` sólo como equivalencias de aprendices, es decir, con *alguna*
biyección de parámetros que preserve `I`, `U` y `r`. Eso no fija las coordenadas: la biyección
`T(W₁, W₂) = (2W₁, W₂/2)` conserva implementación y pedido (dependen del producto `W₂ W₁`), y
si en `dosCapas` se pusiera la actualización conjugada `T ∘ U ∘ T⁻¹`, las dos cláusulas
seguirían valiendo con correcciones multiplicadas por 4 y por 1/4. La `Prop` vigente,
`HornInternoDosCapasLinealesEnCoordenadas`, conserva la caracterización del horn por clase de
equivalencia y la cláusula escalar, y agrega:

* igualdad **punto a punto** de `I`, `U` y `r` de `reglaDelta ε n m · reglaDelta ε m l` y de
  `dosCapas ε n m l` en el mismo par `(W₁, W₂)` (los dos tienen el mismo espacio de parámetros
  por definición de `Aprendiz.comp`);
* para el gradiente, la identificación canónica `φ(p) = (W((partir p).1), W((partir p).2))`, con
  `W = matrizDeParametros`: `φ` es biyectiva y lleva `I`, `U` y `r` de la retropropagación de
  `capaLineal n m ⬝ capaLineal m l` a las de `dosCapas`.

La primera versión es un corolario del teorema en coordenadas, al que apunta la hoja de ruta.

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

/-- **Q10.2, primera versión (más débil; reemplazada por
`HornInternoDosCapasLinealesEnCoordenadas`).** Se deduce de la versión en coordenadas en
`LeanGaia/Pruebas/Simplicial/HornInternoLineal.lean`. La auditoría de #100 (issue #111) mostró
que las cláusulas 1–2 sólo afirman equivalencias de aprendices con alguna biyección de parámetros,
que no fija las coordenadas: conjugar la actualización por `T(W₁, W₂) = (2W₁, W₂/2)` las deja
verdaderas, con las dos correcciones multiplicadas por 4 y por 1/4. Así que esta `Prop` no
afirma las fórmulas de `dosCapas` en las coordenadas `(W₁, W₂)`.

**Q10.2. El horn interno de dos capas lineales.**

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

/-- **Q10.2. El horn interno de dos capas lineales, en coordenadas** (corrección del issue #111;
reemplaza a `HornInternoDosCapasLineales`).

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

1. (el horn, por clase de equivalencia) para todo aprendiz `h : ℝⁿ → ℝˡ`,
   `h ≈ reglaDelta ε n m · reglaDelta ε m l` si y sólo si `h ≈ dosCapas ε n m l`;
2. (las fórmulas, en el mismo par `(W₁, W₂)`) el espacio de parámetros de la composición es
   `ℝ^{m × n} × ℝ^{l × m}`, el de `dosCapas`, y para todos `W₁`, `W₂`, `a`, `c` la
   implementación, la actualización y el pedido de `reglaDelta ε n m · reglaDelta ε m l` en
   `(W₁, W₂)` son **iguales** a los de `dosCapas ε n m l` en `(W₁, W₂)`;
3. (es descenso por gradiente, en las coordenadas canónicas) sea
   `φ(p) = (W(p₁), W(p₂))` la lectura de `p ∈ ℝᵐⁿ⁺ˡᵐ` como par de matrices, con `(p₁, p₂) =
   partir p` (primero `W₁`) y `W = matrizDeParametros` (de Q10.1, `W(q)ᵢⱼ = q_{(i,j)}`). Entonces
   `φ` es biyectiva y, para todos `p`, `a`, `c`, con `R = retropropagacion ε errorCuadratico
   (capaLineal n m ⬝ capaLineal m l)`:
   `dosCapas.I (φ p) a = R.I p a`, `dosCapas.U (φ p) a c = φ (R.U p a c)` y
   `dosCapas.r (φ p) a c = R.r p a c`;

y 4. (no es la regla delta del producto) hay `ε`, `W₁ W₂ ∈ ℝ^{1 × 1}` y `a c ∈ ℝ¹` tales que,
con `(W₁', W₂')` la actualización de `reglaDelta ε 1 1 · reglaDelta ε 1 1`,
`W₂' W₁' ≠ W₂ W₁ - ε (W₂ W₁ a - c) aᵀ`.

La cláusula 2 fija la actualización de la composición en las coordenadas `(W₁, W₂)`, sin
biyección intermedia; la 3 fija la biyección `φ` con que la retropropagación de `Para` se
identifica con `dosCapas`. Juntas dicen que `U` de la composición es `(W₁, W₂) - ε ∇` de
`½‖W₂ W₁ a - c‖²` en esas mismas coordenadas, y no una conjugada suya. Implican las cláusulas
1–2 de `HornInternoDosCapasLineales`. -/
def HornInternoDosCapasLinealesEnCoordenadas : Prop :=
  (∀ (ε : ℝ) (n m l : ℕ),
    -- 1. el filler del horn, único a menos de equivalencia, es `dosCapas`
    (∀ h : Aprendiz (Rn n) (Rn l),
      h.Equivalentes ((reglaDelta ε n m).comp (reglaDelta ε m l)) ↔
        h.Equivalentes (dosCapas ε n m l)) ∧
    -- 2. la composición y `dosCapas` coinciden punto a punto en el mismo par `(W₁, W₂)`
    (∀ (W₁ : Matrix (Fin m) (Fin n) ℝ) (W₂ : Matrix (Fin l) (Fin m) ℝ) (a : Rn n) (c : Rn l),
      ((reglaDelta ε n m).comp (reglaDelta ε m l)).I (W₁, W₂) a = (dosCapas ε n m l).I (W₁, W₂) a ∧
      ((reglaDelta ε n m).comp (reglaDelta ε m l)).U (W₁, W₂) a c =
        (dosCapas ε n m l).U (W₁, W₂) a c ∧
      ((reglaDelta ε n m).comp (reglaDelta ε m l)).r (W₁, W₂) a c =
        (dosCapas ε n m l).r (W₁, W₂) a c) ∧
    -- 3. con la identificación canónica `φ`, la retropropagación de `Para` es `dosCapas`
    (let φ : Rn (m * n + l * m) → Matrix (Fin m) (Fin n) ℝ × Matrix (Fin l) (Fin m) ℝ :=
        fun p => (matrizDeParametros (partir p).1, matrizDeParametros (partir p).2)
      let R := retropropagacion ε errorCuadratico ((capaLineal n m).comp (capaLineal m l))
      Function.Bijective φ ∧
      ∀ (p : Rn (m * n + l * m)) (a : Rn n) (c : Rn l),
        (dosCapas ε n m l).I (φ p) a = R.I p a ∧
        (dosCapas ε n m l).U (φ p) a c = φ (R.U p a c) ∧
        (dosCapas ε n m l).r (φ p) a c = R.r p a c)) ∧
  -- 4. el filler no mueve el producto `W₂ W₁` con la regla delta
  ∃ (ε : ℝ) (W₁ W₂ : Matrix (Fin 1) (Fin 1) ℝ) (a c : Rn 1),
    let W' : Matrix (Fin 1) (Fin 1) ℝ × Matrix (Fin 1) (Fin 1) ℝ :=
      ((reglaDelta ε 1 1).comp (reglaDelta ε 1 1)).U (W₁, W₂) a c
    W'.2 * W'.1 ≠
      W₂ * W₁ - ε • vecMulVec ((W₂ * W₁) *ᵥ WithLp.ofLp a - WithLp.ofLp c) (WithLp.ofLp a)

end LeanGaia.HornInternoLineal
