import LeanGaia.Enunciados.Foundations.Retropropagacion

/-!
# Q10.3. Horns externos de `Learn`: inversas a izquierda (enunciado)

Paso de la pregunta abierta P10 (seguimiento en el issue #96). Objetivo Q10.3 de
`hoja-de-ruta.toml`.

## Lo que dice la fuente

GAIA (Mahadevan 2024), p. 7: «filling the outer horn `Λ²₀` when the morphism between {0} and
{1} is f and that between {0} and {2} is the identity 1 is tantamount to finding the left
inverse of f up to homotopy». En la p. 7 también: si el conjunto simplicial es un complejo de
Kan, todos los horns se llenan, y el horn externo se resuelve suponiendo que `f` tiene inversa.
En §4.3 (p. 28) y en la introducción, GAIA plantea los horns externos como problemas que
«lie outside the scope of sequential compositional methods like backpropagation». El «Reporte
sobre GAIA», §5.4, pide precisar qué horns de `Learn` se llenan.

## Reconstrucción propia

`Learn` es una categoría ordinaria (A5), así que en su nervio un 2-símplice con aristas
`f : A → B` (de 0 a 1), `g : B → C` (de 1 a 2) y `h : A → C` (de 0 a 2) es una igualdad
`f · g = h` en `Learn` (orden diagramático: primero `f`). Llenar el horn `Λ²₀` dado por `f` y
`h` es hallar `g : B → C` con `f · g ≈ h`; la «homotopía» de la fuente se vuelve la equivalencia
completa de aprendices (`Aprendiz.Equivalentes` de A5). La caracterización de las inversas a
izquierda (cláusula 1) y el hecho de que la retropropagación con parámetros nunca las tenga
(cláusula 3) son reconstrucción propia: ni GAIA ni Fong–Spivak–Tuyéras los enuncian.

## Decisiones de formalización

* **El horn sobre representantes.** Como en Q10.2, `Learn` no es una categoría de Mathlib (A5
  enuncia sus leyes sobre representantes, sin construir el cociente), así que no se usan
  `CategoryTheory.nerve`, `SSet.horn` ni `SSet.KanComplex`. `LlenaHornExterno f h` es
  `∃ g, f · g ≈ h`, y `TieneInversaIzquierda f` es `LlenaHornExterno f (id A)`.
* **«`P` tiene exactamente un elemento»** es `∃ p₀ : f.P, ∀ p, p = p₀`. «`A` no es vacío o `B`
  es vacío» es `Nonempty A ∨ IsEmpty B`: hace falta para que exista `J(q₀, -) : B → A`, la
  implementación de la inversa. Si `A` es vacío y `B` está habitado, todo aprendiz
  `g : Aprendiz B A` tiene parámetros vacíos (un `q : g.P` y un `b : B` darían `g.I q b : A`).
  Aprendices así existen (con `g.P` vacío, los tres campos se definen por eliminación), pero
  ninguno es inversa: `f · g ≈ id_A` exige una biyección `f.P × g.P ≃ PUnit`, que en particular
  daría un parámetro de `g`.
* **Universos.** Las cláusulas 1, 2 y 4 son para tipos de un universo `u` cualquiera (el de A5);
  en la cláusula 2, `C` recorre el mismo universo. La cláusula 3 está en `Type`, donde viven los
  espacios euclídeos `ℝⁿ`.
* **Cláusula 3, «con al menos un parámetro»** es `0 < F.k`: el espacio de parámetros `ℝᵏ` de
  `F` no es `ℝ⁰`. Se afirma para todo `ε` y todo `e`, sin las hipótesis del teorema de Fong et
  al. ni diferenciabilidad de `F`: el issue no las pide.
* **«El nervio de `Learn` es una cuasicategoría que no es un complejo de Kan».** No se enuncia
  literalmente, porque el nervio no está construido. La parte «cuasicategoría» (los horns
  internos se llenan) es que `Learn` sea una categoría, y ya está en A5
  (`LearnMonoidalSimetrica`): no se repite. La parte «no es un complejo de Kan» es la cláusula
  4: hay un aprendiz `f` cuyo horn `Λ²₀` con `h = id` no se llena. La cláusula 3 da ejemplos
  concretos (toda retropropagación con parámetros); la 4 lo dice en forma existencial, para que
  quede explícito sin depender de que existan `F` con `0 < F.k`.

## En qué difiere de la fuente

Más preciso que la fuente, que sólo dice que llenar `Λ²₀` con `h = id` «es» hallar una inversa
a izquierda a menos de homotopía. La inversa es estricta en `Learn`, a menos de la equivalencia
de aprendices, no a menos de una homotopía de orden superior. El nervio se describe sobre
representantes, no como conjunto simplicial de Mathlib.

## Qué se usa de Mathlib

`Function.Injective`, `Function.Surjective`, `Nonempty`, `IsEmpty`. De A5: `Aprendiz`,
`Aprendiz.comp`, `Aprendiz.id`, `Aprendiz.Equivalentes`, `ParaMor` y `retropropagacion`.
-/

namespace LeanGaia.HornsExternos

open LeanGaia.Retropropagacion

universe u

/-- **Llenar el horn externo `Λ²₀`** del nervio de `Learn` con aristas `f : A → B` (de 0 a 1) y
`h : A → C` (de 0 a 2): hay un aprendiz `g : B → C` (de 1 a 2) con `f · g ≈ h` (GAIA,
Mahadevan 2024, p. 7). La composición es la de Fong et al. (`Aprendiz.comp` de A5, primero `f`)
y `≈` la equivalencia completa de aprendices. -/
def LlenaHornExterno {A B C : Type u} (f : Aprendiz A B) (h : Aprendiz A C) : Prop :=
  ∃ g : Aprendiz B C, (f.comp g).Equivalentes h

/-- **Inversa a izquierda en `Learn`**: el horn `Λ²₀` con aristas `f` y la identidad de `A` se
llena, es decir, hay `g : B → A` con `f · g ≈ id_A` (GAIA, p. 7: «tantamount to finding the left
inverse of f»). -/
def TieneInversaIzquierda {A B : Type u} (f : Aprendiz A B) : Prop :=
  LlenaHornExterno f (Aprendiz.id A)

/-- **Q10.3. Horns externos de `Learn`: inversas a izquierda.**

Enunciado informal (objetivo Q10.3 de `hoja-de-ruta.toml`): llenar en el nervio de `Learn` el
horn externo `Λ²₀` con aristas `f : A → B` y `h : A → C` es hallar `g : B → C` con `f · g ≃ h`.
(1) Para un aprendiz `f = (P, I, U, r) : A → B`, existe `g : B → A` con `f · g ≃ id_A` (el horn
`Λ²₀` con `h = id_A` se llena) si y sólo si `P` tiene exactamente un elemento `p₀`,
`I(p₀, -) : A → B` es inyectiva, `r(p₀, a, -) : B → A` es sobreyectiva para todo `a`, y `A` no
es vacío o `B` es vacío. (2) `f` tiene inversa a izquierda si y sólo si todo horn `Λ²₀` con
primera arista `f` se llena: para todo `C` y todo `h : A → C` hay `g` con `f · g ≃ h`. (3) Si hay
aprendizaje no hay relleno: para todo `ε`, todo `e` y todo `F : ℝⁿ → ℝᵐ` de `Para` con al menos
un parámetro, ningún `g` cumple `L_{ε,e}(F) · g ≃ id`. En particular el nervio de `Learn` es una
cuasicategoría que no es un complejo de Kan.

Fuente: GAIA (Mahadevan 2024), p. 7 y §4.3, p. 28; «Reporte sobre GAIA», §5.4. Reconstrucción
propia: la caracterización (1), la cláusula (3) y la lectura de la homotopía como la
equivalencia de aprendices.

Formalización:

1. para todos `A B : Type u` y `f : Aprendiz A B`, `TieneInversaIzquierda f` si y sólo si hay
   `p₀ : f.P` con `∀ p, p = p₀`, `Function.Injective (f.I p₀)`,
   `∀ a, Function.Surjective (f.r p₀ a)` y `Nonempty A ∨ IsEmpty B`;
2. `TieneInversaIzquierda f` si y sólo si `LlenaHornExterno f h` para todos `C : Type u` y
   `h : Aprendiz A C`;
3. para todos `ε`, `e`, `n`, `m` y `F : ParaMor n m` con `0 < F.k`,
   `¬ TieneInversaIzquierda (retropropagacion ε e F)`;
4. (no es Kan) hay `A B : Type u` y `f : Aprendiz A B` con `¬ TieneInversaIzquierda f`.

La parte «es una cuasicategoría» es A5 (`LearnMonoidalSimetrica`) y no se repite. -/
def HornsExternosInversasIzquierda : Prop :=
  -- 1. caracterización de las inversas a izquierda
  (∀ (A B : Type u) (f : Aprendiz A B),
    TieneInversaIzquierda f ↔
      ∃ p₀ : f.P, (∀ p, p = p₀) ∧ Function.Injective (f.I p₀) ∧
        (∀ a, Function.Surjective (f.r p₀ a)) ∧ (Nonempty A ∨ IsEmpty B)) ∧
  -- 2. inversa a izquierda ↔ todo horn `Λ²₀` con primera arista `f` se llena
  (∀ (A B : Type u) (f : Aprendiz A B),
    TieneInversaIzquierda f ↔ ∀ (C : Type u) (h : Aprendiz A C), LlenaHornExterno f h) ∧
  -- 3. la retropropagación con parámetros no tiene inversa a izquierda
  (∀ (ε : ℝ) (e : ℝ → ℝ → ℝ) (n m : ℕ) (F : ParaMor n m),
    0 < F.k → ¬ TieneInversaIzquierda (retropropagacion ε e F)) ∧
  -- 4. hay horns `Λ²₀` que no se llenan: el nervio de `Learn` no es un complejo de Kan
  (∃ (A B : Type u) (f : Aprendiz A B), ¬ TieneInversaIzquierda f)

end LeanGaia.HornsExternos
