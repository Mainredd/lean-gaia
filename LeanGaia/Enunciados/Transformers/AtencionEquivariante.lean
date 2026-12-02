import LeanGaia.Enunciados.Transformers.SoftmaxPermutacion

/-!
# A2. Autoatención equivariante (enunciado)

Fuente: propuesta propia del proyecto (README, etapa E6, objetivo A2). El enunciado informal es
`Att(P X) = P Att(X)`: la autoatención es equivariante por permutaciones de los tokens. No es un
resultado de GAIA ni del informe. La definición de la cabeza de atención y la de equivariancia
siguen a Mahadevan, *Categories for AGI* (2026), cap. 6, p. 61 («Permutation equivariance»:
`f(PX) = P f(X)` para toda matriz de permutación `P` de `n × n`) y Def. 26, pp. 61–62
(`Q = X W_Q`, `K = X W_K`, `V = X W_V`, `H = softmax(Q Kᵀ / √d_h) V`, softmax por filas).
El libro afirma la equivariancia del bloque sin probarla; ésta es la parte de la atención.

Mathlib no tiene atención (ver `notas/consultas/02-auditoria-catagi-y-mathlib.md`), así que se
define acá, sobre `softmaxFilas` de A1 (`LeanGaia/Enunciados/Transformers/SoftmaxPermutacion.lean`).
Lo demás es de Mathlib: matrices, `Equiv.Perm.permMatrix`, `Matrix.transpose`, `Real.sqrt`.

Decisiones de formalización (reconstrucción propia):

* **Una cabeza.** `Att` es una cabeza de autoatención con producto escalar escalado, la `H_i`
  de la Def. 26. La atención multicabeza, la proyección `W_O`, el residual y la parte
  *feed-forward* son del bloque (A3).
* **Forma de las matrices.** Los tokens son las filas: `X : Matrix n d ℝ` (`n` tokens de
  dimensión `d`), `W_Q W_K : Matrix d k ℝ` (dimensión de cabeza `d_h = |k|`),
  `W_V : Matrix d e ℝ`, y `Att X : Matrix n e ℝ`. Es la convención del libro (`X W_Q`).
* **Escala.** `1/√d_h` con `d_h = Fintype.card k`, como en la Def. 26. La fuente supone
  `d_h ≥ 1`; acá `k` puede ser vacío (dimensión de cabeza cero), y entonces el factor es
  `0⁻¹ = 0` por la convención de Lean y `Q Kᵀ = 0` de todos modos. Ese caso es una extensión
  de la fórmula usual, no algo que la fuente considere; la escala no influye en la
  equivariancia.
* **Sin máscara ni codificación posicional.** La atención causal no es equivariante; la fuente
  habla de la atención sin términos dependientes de la posición.
* **Pesos fijos.** Los pesos son arbitrarios y se fijan; la permutación actúa sólo sobre `X`,
  y `P` es `σ.permMatrix ℝ` para `σ : Equiv.Perm n` arbitraria (el enunciado vale para toda
  `σ`, así que no depende de la convención de Mathlib para `permMatrix`).
* **Índices.** `n d k` son tipos finitos cualesquiera, no necesariamente `Fin m`; `n` lleva
  igualdad decidible porque la pide `permMatrix`. No se pide `n` no vacío. El índice de
  salida `e` (las columnas de `W_V`) es un tipo **cualquiera**, sin `Fintype`: ningún producto
  de matrices ni el softmax suman sobre `e`, así que la definición no lo necesita. Puede ser
  infinito (por ejemplo `e = ℕ`), y entonces cada token produce una familia infinita de
  coordenadas, cosa que la fuente no contempla.
* **Alcance respecto de la fuente.** El libro trabaja con matrices de dimensión finita
  (cap. 6, pp. 61–62). Con `n d k e` finitos y `k` no vacío, el enunciado es exactamente
  `Att(P X) = P Att(X)` para la cabeza de la Def. 26. Fuera de ahí lo generaliza en dos
  direcciones, ambas reconstrucción propia: `e` puede ser infinito y `k` puede ser vacío (con
  la convención `0⁻¹ = 0` de arriba). Por lo tanto es más fuerte que la fuente, nunca más
  débil.
-/

namespace LeanGaia.Transformer

open Matrix

universe u

/-- **Cabeza de autoatención** con producto escalar escalado (Vaswani et al. 2017, §3.2.1;
Mahadevan, *Categories for AGI*, Def. 26, pp. 61–62). Para `X : Matrix n d ℝ` (una fila por
token) y pesos `W_Q W_K : Matrix d k ℝ`, `W_V : Matrix d e ℝ` (`e` no necesita ser finito):

`atencion W_Q W_K W_V X = softmaxFilas ((1/√d_h) • (X W_Q) (X W_K)ᵀ) (X W_V)`,

con `d_h = Fintype.card k` y `softmaxFilas` el softmax por filas de A1. Mathlib no tiene
atención; por eso se define acá. -/
noncomputable def atencion {n d k e : Type u} [Fintype d] [Fintype k] [Fintype n]
    (WQ WK : Matrix d k ℝ) (WV : Matrix d e ℝ) (X : Matrix n d ℝ) : Matrix n e ℝ :=
  softmaxFilas ((Real.sqrt (Fintype.card k : ℝ))⁻¹ • ((X * WQ) * (X * WK)ᵀ)) * (X * WV)

/-- **A2. Autoatención equivariante.**

Enunciado informal (README, objetivo A2; propuesta propia, con la cabeza de la Def. 26 y la
equivariancia de la p. 61 de *Categories for AGI*): para toda matriz de permutación `P`,
`Att(P X) = P Att(X)`.

Formalización: para todos los tipos finitos `n d k`, todo tipo `e` (no necesariamente
finito), toda permutación `σ` de `n`, todos los pesos `W_Q W_K : Matrix d k ℝ`,
`W_V : Matrix d e ℝ` y toda `X : Matrix n d ℝ`, con `P = σ.permMatrix ℝ`,
`atencion W_Q W_K W_V (P * X) = P * atencion W_Q W_K W_V X`.

Alcance: en las dimensiones de la fuente (`n d k e` finitos, `d_h = |k| ≥ 1`) es el enunciado
de la Def. 26 y la p. 61. Además lo generaliza a un índice de salida `e` arbitrario (ningún
producto ni el softmax suman sobre `e`) y a dimensión de cabeza cero, donde la escala es
`0⁻¹ = 0` por convención de Lean; las dos extensiones son propias, no de la fuente. -/
def AtencionEquivariante : Prop :=
  ∀ (n d k e : Type u) [Fintype n] [DecidableEq n] [Fintype d] [Fintype k]
    (σ : Equiv.Perm n) (WQ WK : Matrix d k ℝ) (WV : Matrix d e ℝ) (X : Matrix n d ℝ),
    atencion WQ WK WV (σ.permMatrix ℝ * X) = σ.permMatrix ℝ * atencion WQ WK WV X

end LeanGaia.Transformer
