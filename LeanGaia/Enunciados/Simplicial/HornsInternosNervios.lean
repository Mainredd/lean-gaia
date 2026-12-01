import Mathlib.AlgebraicTopology.Quasicategory.StrictSegal
import LeanGaia.Enunciados.Lifting.UnicidadLevantamiento

/-!
# Q13.2. Horns internos de nervios con dinámica (enunciado)

Paso de la pregunta abierta P13 (`preguntas-abiertas.toml`, seguimiento en el issue #117):
«¿Cuándo un filler de los conjuntos simpliciales subyacentes se levanta a un filler que preserve
la estructura coalgebraica?». Objetivo Q13.2 de `hoja-de-ruta.toml`.

## Lo que dice la fuente

«Reporte sobre GAIA» (documento de trabajo), §5.4 («Horns internos y externos»): «El nervio de
una categoría ordinaria tiene fillers únicos para horns internos. Una cuasicategoría admite
fillers internos, sin exigir unicidad. Un complejo de Kan admite fillers para todos los horns»,
y al final de la sección: «sería interesante obtener un contraejemplo en el que exista un filler
simplicial, pero no un filler compatible con la dinámica coalgebraica». §5.5: «¿Cuándo un filler
de los conjuntos simpliciales subyacentes se levanta a un filler que también preserve la
estructura coalgebraica?».

GAIA (Mahadevan 2024), p. 7: «The inner horn `Λ²₁` […] admits an easy solution to the "horn
filling" problem of composing the simplicial subsets. […] Fong et al. (2019) only consider
"inner horn" extension problems defined as how to compose two morphism in the category Learn.
[…] The two outer horns on either end pose a more difficult challenge.»

## Reconstrucción propia

Ni el informe ni GAIA enuncian nada sobre horns *con dinámica*: el informe da el hecho clásico
(sin dinámica) y plantea la pregunta. **Las dos cláusulas son reconstrucción propia**: la (1) es
la aplicación de Q13.1 (`LeanGaia.LevantamientosUnicos.UnicidadHaceCompatibleElLevantamiento`,
parte 3) a los horns internos de conjuntos simpliciales de Segal estrictos, y la (2) es un
contraejemplo nuevo, con un horn externo de dimensión 2 y un nervio como destino. La
interpretación («los horns internos son la composición de aprendices y su filler respeta
siempre la dinámica; la obstrucción de T9 vive en los horns externos») tampoco es de la fuente.

Testigo posible de (2) (no forma parte del enunciado): `D` con objetos `0`, `1`, `2` y flechas
no idénticas `f : 0 ⟶ 1`, `h : 0 ⟶ 2`, `g₁ g₂ : 1 ⟶ 2` con `f ≫ g₁ = f ≫ g₂ = h`; el endofuntor
`T` intercambia `g₁` y `g₂` y fija lo demás; `a` y `b` son identidades. El horn `Λ[2, 0]` de
aristas `f` y `h` está fijo por `T`, y sus dos fillers (los 2-símplices `(f, g₁)` y `(f, g₂)`)
son intercambiados por `T`: ninguno es morfismo de coálgebras.

## Qué hay en Mathlib

`SSet.IsStrictSegal X` (todo símplice de `X` está determinado por su espina: `X.spine n` es
biyectiva para todo `n`); `CategoryTheory.nerve`, `nerveMap` (el morfismo de nervios que induce
un funtor) y la instancia `CategoryTheory.Nerve.isStrictSegal` (el nervio de una categoría es de
Segal estricto); `SSet.StrictSegal.quasicategory'` (un conjunto simplicial de Segal estricto
llena los horns internos: existencia); `SSet.horn` (`Λ[n, k]`), `SSet.stdSimplex` (`Δ[n]`);
`Endofunctor.Coalgebra`. Los horns internos se escriben como en `SSet.Quasicategory.hornFilling`:
`0 < k` y `k < Fin.last n`.

Mathlib no tiene la unicidad del filler interno como propiedad de levantamiento (sólo la
existencia, vía `Quasicategory`), ni nada sobre horns con dinámica. De Q13.1 se usa
`LevantamientoUnico` (para todo cuadrado conmutativo hay exactamente un levantamiento).

## Decisiones de formalización

* **Endofuntor y categoría.** `F = 𝟭 SSet`, como en T9
  (`LeanGaia.Levantamiento.ObstruccionAlLevantamiento`): una coálgebra es un conjunto simplicial
  con un endomorfismo (la dinámica) y un morfismo de coálgebras es un morfismo simplicial que
  conmuta con las dinámicas. `SSet` en un universo `u` cualquiera.
* **«De Segal estricto»** es la clase `SSet.IsStrictSegal` de Mathlib, pedida sobre los conjuntos
  simpliciales subyacentes `X.V` e `Y.V`. Los nervios quedan cubiertos por la instancia
  `Nerve.isStrictSegal`; no se agrega una cláusula aparte para ellos. Las dinámicas `X.str`,
  `Y.str` son endomorfismos simpliciales cualesquiera.
* **El horn con dinámica.** Como en T9: dinámicas `a` sobre `Λ[n, k]` y `b` sobre `Δ[n]` con
  `a ≫ ι = ι ≫ b`, que es la condición para que la inclusión `ι` sea un morfismo de coálgebras
  `i : (Λ[n, k], a) ⟶ (Δ[n], b)`. En (1) se cuantifica sobre todas.
* **Cláusula (1), «tiene un único levantamiento de coálgebras».** Es `LevantamientoUnico i p`
  de Q13.1, en `Coalgebra (𝟭 SSet)`: para todo cuadrado conmutativo `f ≫ p = i ≫ g` de
  morfismos de coálgebras hay exactamente un morfismo de coálgebras `L` con `i ≫ L = f` y
  `L ≫ p = g`.
* **Cláusula (1), «y es el filler simplicial».** Se lee en la forma más fuerte: *todo* morfismo
  simplicial `ℓ : Δ[n] ⟶ X.V` que extiende el horn de arriba (`ι ≫ ℓ = f.f`), sin pedirle nada
  respecto de `p` ni de las dinámicas, es el morfismo subyacente de un levantamiento de
  coálgebras del cuadrado. Junto con la unicidad, dice que el filler simplicial del horn es
  único, conmuta con las dinámicas y cae sobre `g`. La lectura débil pediría además
  `ℓ ≫ p.f = g.f` como hipótesis.
* **Cláusula (2), forma de extensión.** El objetivo dice «un morfismo de coálgebras
  `(Λ²₀, a) → (N(D), t)` se extiende a `Δ²` como morfismo simplicial pero no como morfismo de
  coálgebras (con `Y = Δ⁰`)». Se enuncia como problema de extensión, sin escribir `Y`: como
  `Δ[0]` es terminal en `SSet` (y `(Δ[0], 𝟙)` lo es en las coálgebras), un levantamiento contra
  `X ⟶ Δ[0]` es lo mismo que una extensión. Es la negación de (1) para el horn externo
  `Λ[2, 0]`: por eso `a` y `b` van cuantificadas existencialmente.
* **Cláusula (2), la categoría `D`.** `D : Type u` con morfismos en `Type u`
  (`SmallCategory D`), para que `nerve D` viva en `SSet.{u}`. La dinámica de `nerve D` es
  `nerveMap T` para un endofuntor `T : D ⥤ D`: no es un endomorfismo simplicial cualquiera,
  viene de la categoría, como pide el objetivo.

## En qué difiere de la fuente

Más fuerte que el antecedente del informe («el nervio de una categoría ordinaria tiene fillers
únicos para horns internos»): con `a`, `b`, `X.str`, `Y.str` identidades, la cláusula (1) da ese
hecho en su forma relativa (contra un `p` entre conjuntos simpliciales de Segal estrictos, no
sólo contra `X ⟶ Δ[0]`), y agrega la compatibilidad con dinámicas arbitrarias. La cláusula (2)
responde, para horns de dimensión 2 y nervios, al contraejemplo que pide el final de §5.4.
El testigo de T9 usa el horn vacío `Λ[0, 0]`, de dimensión 0.
-/

namespace LeanGaia.HornsInternosNervios

open CategoryTheory CategoryTheory.Endofunctor Simplicial LeanGaia.LevantamientosUnicos

universe u

/-- **Q13.2. Horns internos de nervios con dinámica.**

Enunciado informal (objetivo Q13.2 de `hoja-de-ruta.toml`): con `F = 𝟭` sobre `SSet` (un sistema
dinámico es un conjunto simplicial con un endomorfismo, como en T9).

1. Sean `X` e `Y` conjuntos simpliciales de Segal estrictos (por ejemplo nervios de categorías),
   con dinámicas `t_X`, `t_Y`, y `p : (X, t_X) ⟶ (Y, t_Y)` un morfismo de coálgebras. Para todo
   horn interno `Λ[n, k] ⊆ Δ[n]` (`0 < k < n`) con dinámicas `a`, `b` que hacen de la inclusión
   `i` un morfismo de coálgebras, todo cuadrado conmutativo de `i` contra `p` en `Coalg(𝟭)` tiene
   un único levantamiento de coálgebras `(Δ[n], b) ⟶ (X, t_X)`, y es el filler simplicial.
2. La condición «interno» no se puede quitar, aun con nervios: hay una categoría `D`, un
   endofuntor de `D` cuyo nervio da la dinámica `t` de `N(D)` y dinámicas `a`, `b` sobre
   `Λ[2, 0] ⊆ Δ[2]` tales que un morfismo de coálgebras `(Λ[2, 0], a) ⟶ (N(D), t)` se extiende
   a `Δ[2]` como morfismo simplicial pero no como morfismo de coálgebras (con `Y = Δ[0]`).

Interpretación (GAIA, p. 7): los horns internos son la composición de aprendices y su filler
respeta la dinámica. T9 exhibe la obstrucción con el horn vacío `Λ[0, 0]` de dimensión 0.
La cláusula (2) la exhibe con el horn externo `Λ[2, 0]` de dimensión 2 en un nervio.

Fuente: «Reporte sobre GAIA», §5.4 («El nervio de una categoría ordinaria tiene fillers únicos
para horns internos»; «un contraejemplo en el que exista un filler simplicial, pero no un filler
compatible con la dinámica coalgebraica») y §5.5; GAIA (Mahadevan 2024), p. 7. La fuente sólo da
el hecho clásico sin dinámica y pide el contraejemplo; las dos cláusulas con dinámica y la
interpretación son reconstrucción propia (la aplicación de Q13.1 a los nervios).

Formalización:

1. para todas las coálgebras `X`, `Y` de `𝟭 SSet` con `SSet.IsStrictSegal X.V` y
   `SSet.IsStrictSegal Y.V`, todo `p : X ⟶ Y`, todo `n`, todo `k : Fin (n + 1)` con `0 < k` y
   `k < Fin.last n`, y todos `a`, `b` con `a ≫ Λ[n, k].ι = Λ[n, k].ι ≫ b`, llamando
   `i : (Λ[n, k], a) ⟶ (Δ[n], b)` a la inclusión:
   * `LevantamientoUnico i p` (de Q13.1): todo cuadrado conmutativo de `i` contra `p` tiene
     exactamente un levantamiento de coálgebras;
   * para todo cuadrado conmutativo `f ≫ p = i ≫ g`, todo `ℓ : Δ[n] ⟶ X.V` con
     `Λ[n, k].ι ≫ ℓ = f.f` es el morfismo subyacente de un morfismo de coálgebras `L` con
     `i ≫ L = f` y `L ≫ p = g`. No se pide `ℓ ≫ p.f = g.f` como hipótesis (lectura más fuerte
     de «es el filler simplicial»);
2. existen `D : Type u` con `SmallCategory D`, `T : D ⥤ D`, dinámicas `a`, `b` con
   `a ≫ Λ[2, 0].ι = Λ[2, 0].ι ≫ b` y un morfismo de coálgebras
   `φ : (Λ[2, 0], a) ⟶ (nerve D, nerveMap T)` tales que existe `ℓ : Δ[2] ⟶ nerve D` con
   `Λ[2, 0].ι ≫ ℓ = φ.f`, pero no existe un morfismo de coálgebras
   `L : (Δ[2], b) ⟶ (nerve D, nerveMap T)` con `i ≫ L = φ`. Es un problema de extensión: como
   `Δ[0]` es terminal, equivale al de levantamiento contra `nerve D ⟶ Δ[0]`. -/
def HornsInternosDeNerviosConDinamica : Prop :=
  -- 1. horns internos: levantamiento de coálgebras único, y es el filler simplicial
  (∀ (X Y : Coalgebra (𝟭 SSet.{u})) [SSet.IsStrictSegal X.V] [SSet.IsStrictSegal Y.V]
      (p : X ⟶ Y) (n : ℕ) (k : Fin (n + 1)), 0 < k → k < Fin.last n →
    ∀ (a : (Λ[n, k] : SSet.{u}) ⟶ (Λ[n, k] : SSet.{u})) (b : (Δ[n] : SSet.{u}) ⟶ Δ[n])
      (hab : a ≫ Λ[n, k].ι = Λ[n, k].ι ≫ b),
      let i : (⟨Λ[n, k], a⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ ⟨Δ[n], b⟩ := ⟨Λ[n, k].ι, hab⟩
      LevantamientoUnico i p ∧
      ∀ (f : (⟨Λ[n, k], a⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ X)
        (g : (⟨Δ[n], b⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ Y), f ≫ p = i ≫ g →
        ∀ ℓ : (Δ[n] : SSet.{u}) ⟶ X.V, Λ[n, k].ι ≫ ℓ = f.f →
          ∃ L : (⟨Δ[n], b⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ X, L.f = ℓ ∧ i ≫ L = f ∧ L ≫ p = g) ∧
  -- 2. horn externo `Λ[2, 0]` de un nervio: hay filler simplicial, pero ninguno de coálgebras
  (∃ (D : Type u) (_ : SmallCategory D) (T : D ⥤ D)
      (a : (Λ[2, 0] : SSet.{u}) ⟶ (Λ[2, 0] : SSet.{u})) (b : (Δ[2] : SSet.{u}) ⟶ Δ[2])
      (hab : a ≫ Λ[2, 0].ι = Λ[2, 0].ι ≫ b)
      (φ : (⟨Λ[2, 0], a⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ ⟨nerve D, nerveMap T⟩),
      let i : (⟨Λ[2, 0], a⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ ⟨Δ[2], b⟩ := ⟨Λ[2, 0].ι, hab⟩
      (∃ ℓ : (Δ[2] : SSet.{u}) ⟶ nerve D, Λ[2, 0].ι ≫ ℓ = φ.f) ∧
      ¬ ∃ L : (⟨Δ[2], b⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ ⟨nerve D, nerveMap T⟩, i ≫ L = φ)

end LeanGaia.HornsInternosNervios
