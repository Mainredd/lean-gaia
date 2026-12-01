import LeanGaia.Enunciados.Transformers.AtencionEquivariante
import Mathlib.LinearAlgebra.Matrix.RowCol

/-!
# A3. Bloque Transformer equivariante (enunciado)

Fuente: propuesta propia del proyecto (README, etapa E6, objetivo A3): «el bloque Transformer sin
codificación posicional es equivariante por permutaciones». El bloque es el de Mahadevan,
*Categories for AGI* (2026), cap. 6, Def. 26, pp. 61–62 («position-free Transformer block»):

* por cabeza `i`: `Q_i = X W_Q^i`, `K_i = X W_K^i`, `V_i = X W_V^i`,
  `H_i = softmax(Q_i K_iᵀ / √d_h) V_i` (softmax por filas);
* `Y = X + Concat(H_1, …, H_h) W_O`;
* `Z = Y + σ(Y W_1 + b_1) W_2 + b_2`;

sin normalización ni *dropout*. La equivariancia es la de la p. 61: `f(PX) = P f(X)` para toda
matriz de permutación `P` de `n × n`. El libro afirma que los bloques de la Def. 26 son
equivariantes («las operaciones compartidas por fila y la atención hacen equivariante al bloque»)
con un esbozo, sin cálculo matricial; acá se enuncia para probarlo.

Mathlib no tiene atención ni bloques Transformer (ver
`notas/consultas/02-auditoria-catagi-y-mathlib.md`). Se reutiliza la cabeza `atencion` de A2
(`LeanGaia/Enunciados/Transformers/AtencionEquivariante.lean`). De Mathlib se usan matrices,
`Equiv.Perm.permMatrix`, `Matrix.map` (aplicar `σ` coeficiente a coeficiente) y
`Matrix.replicateRow` (sumar el sesgo a cada fila).

Decisiones de formalización (reconstrucción propia):

* **Cabezas.** Las cabezas se indexan por un tipo finito cualquiera `ι` (son `h = |ι|`). Todas
  tienen la misma dimensión de *queries*/*keys* `d_h = |k|`, como en la Def. 26 (un único `d_h`),
  y la misma dimensión de valores `|e|`; el libro no fija la de los valores, así que se deja
  libre en vez de imponer `e = k`.
* **Concat.** `Concat(H_1, …, H_h)` es la matriz `n × (ι × e)` cuya columna `(i, c)` es la
  columna `c` de `H_i`; `W_O : Matrix (ι × e) d ℝ`. Con `ι = Fin h` y `e = Fin d_v` es la
  concatenación usual por bloques de columnas, salvo el orden de las columnas, que se absorbe
  en `W_O`.
* **Sesgos.** `b_1 : f → ℝ` y `b_2 : d → ℝ` se suman a cada fila (cada token), como en la
  escritura usual `Y W_1 + b_1`; en Lean, `+ Matrix.replicateRow n b`.
* **Activación.** `σ : ℝ → ℝ` es una función cualquiera aplicada coeficiente a coeficiente. El
  libro no fija `σ`; el enunciado vale para toda `σ`, así que no se le pide continuidad ni
  nada: así es más general que fijar ReLU o GELU.
* **Alcance.** Se formaliza el bloque determinista de la Def. 26, sin codificación
  posicional, máscara dependiente de la posición, LayerNorm ni *dropout*.
* **Parámetros fijos, permutación sobre los tokens.** Los parámetros se agrupan en
  `ParametrosBloque` y son arbitrarios; `P = τ.permMatrix ℝ` para una permutación arbitraria
  `τ` de `n` (se llama `τ` para no confundirla con la activación `σ`), así que el enunciado no
  depende de la convención de Mathlib para `permMatrix`.
* **Índices.** `n ι d k e f` son tipos finitos cualesquiera en un mismo universo (lo pide
  `atencion`). `n` lleva igualdad decidible porque la pide `permMatrix` y puede ser vacío.
  Para `k` no vacío se obtiene la escala usual de la Def. 26. El caso `k` vacío hereda
  la extensión de `atencion` en A2. Entonces `Q Kᵀ = 0` y el factor de escala es `0⁻¹ = 0`.
-/

namespace LeanGaia.Transformer

open Matrix

universe u

/-- **Parámetros de un bloque Transformer sin posición** (Mahadevan, *Categories for AGI*,
Def. 26, pp. 61–62), con `ι` el tipo de las cabezas, `d` la dimensión del modelo, `k` la de
*queries*/*keys* por cabeza (`d_h = |k|`), `e` la de valores por cabeza y `f` el ancho interno de
la parte *feed-forward*. -/
structure ParametrosBloque (ι d k e f : Type u) where
  /-- Pesos de *queries* de cada cabeza, `W_Q^i : d × d_h`. -/
  WQ : ι → Matrix d k ℝ
  /-- Pesos de *keys* de cada cabeza, `W_K^i : d × d_h`. -/
  WK : ι → Matrix d k ℝ
  /-- Pesos de valores de cada cabeza, `W_V^i : d × |e|`. -/
  WV : ι → Matrix d e ℝ
  /-- Proyección de salida de la atención multicabeza, `W_O : (h · |e|) × d`. -/
  WO : Matrix (ι × e) d ℝ
  /-- Primera capa de la parte *feed-forward*, `W_1 : d × |f|`. -/
  W1 : Matrix d f ℝ
  /-- Sesgo de la primera capa, `b_1`, sumado a cada fila. -/
  b1 : f → ℝ
  /-- Segunda capa de la parte *feed-forward*, `W_2 : |f| × d`. -/
  W2 : Matrix f d ℝ
  /-- Sesgo de la segunda capa, `b_2`, sumado a cada fila. -/
  b2 : d → ℝ
  /-- Activación `σ`, aplicada coeficiente a coeficiente. -/
  activacion : ℝ → ℝ

/-- **Atención multicabeza sin proyección de salida**: `Concat(H_1, …, H_h)`, la matriz
`n × (ι × e)` cuya columna `(i, c)` es la columna `c` de la cabeza
`H_i = atencion (W_Q^i) (W_K^i) (W_V^i) X` (Def. 26 de *Categories for AGI*). -/
noncomputable def concatCabezas {n ι d k e f : Type u} [Fintype n] [Fintype d] [Fintype k]
    (p : ParametrosBloque ι d k e f) (X : Matrix n d ℝ) : Matrix n (ι × e) ℝ :=
  Matrix.of fun t ic => atencion (p.WQ ic.1) (p.WK ic.1) (p.WV ic.1) X t ic.2

/-- **Bloque Transformer sin posición** (Mahadevan, *Categories for AGI*, Def. 26, pp. 61–62):

`Y = X + Concat(H_1, …, H_h) W_O`, `Z = Y + σ(Y W_1 + b_1) W_2 + b_2`,

con los sesgos sumados a cada fila y `σ` aplicada coeficiente a coeficiente; sin normalización
ni *dropout*. Devuelve `Z`. Mathlib no tiene bloques Transformer; por eso se define acá. -/
noncomputable def bloque {n ι d k e f : Type u} [Fintype n] [Fintype ι] [Fintype d] [Fintype k]
    [Fintype e] [Fintype f] (p : ParametrosBloque ι d k e f) (X : Matrix n d ℝ) :
    Matrix n d ℝ :=
  let Y := X + concatCabezas p X * p.WO
  Y + (Y * p.W1 + replicateRow n p.b1).map p.activacion * p.W2 + replicateRow n p.b2

/-- **A3. Bloque Transformer equivariante.**

Enunciado informal (README, objetivo A3; propuesta propia, con el bloque de la Def. 26 y la
equivariancia de la p. 61 de *Categories for AGI*): el bloque determinista sin codificación
posicional, máscara dependiente de la posición, LayerNorm ni *dropout* es equivariante por
permutaciones, `Bloque(P X) = P Bloque(X)` para toda matriz de permutación `P`.

Formalización: para todos los tipos finitos `n ι d k e f`, todos los parámetros
`p : ParametrosBloque ι d k e f` (incluida la activación), toda permutación `τ` de `n` y toda
`X : Matrix n d ℝ`, con `P = τ.permMatrix ℝ`, `bloque p (P * X) = P * bloque p X`. Esto
incluye la extensión de `atencion` a `k` vacío mediante la convención `0⁻¹ = 0`. -/
def BloqueEquivariante : Prop :=
  ∀ (n ι d k e f : Type u) [Fintype n] [DecidableEq n] [Fintype ι] [Fintype d] [Fintype k]
    [Fintype e] [Fintype f] (p : ParametrosBloque ι d k e f) (τ : Equiv.Perm n)
    (X : Matrix n d ℝ),
    bloque p (τ.permMatrix ℝ * X) = τ.permMatrix ℝ * bloque p X

end LeanGaia.Transformer
