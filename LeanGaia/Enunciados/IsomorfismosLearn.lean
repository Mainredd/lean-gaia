import LeanGaia.Enunciados.HornsExternosInversas

/-!
# Q10.4. Isomorfismos de `Learn` y horns externos con solución única (enunciado)

Paso de la pregunta abierta P10 (seguimiento en el issue #96). Objetivo Q10.4 de
`hoja-de-ruta.toml`.

## Lo que dice la fuente

GAIA (Mahadevan 2024), p. 7: «we can solve the outer horn problem … by assuming that the
morphism f : [0] → [1] has an inverse f⁻¹ : [1] → [0], and hence turn the outer horn into an
inner horn problem». El «Reporte sobre GAIA», §5.4, pide precisar qué horns de `Learn` se
llenan. Q10.3 caracterizó las inversas a izquierda; este paso caracteriza las inversas de los
dos lados.

## Reconstrucción propia

La caracterización de los isomorfismos de `Learn` (cláusula 1), el ejemplo de la cláusula 2 y
la equivalencia de la cláusula 3 son reconstrucción propia: ni GAIA ni Fong–Spivak–Tuyéras los
enuncian. La cláusula 3 es la versión precisa de la frase de GAIA: si `f` es invertible, el horn
`Λ²₀` con primera arista `f` se llena (con `g = f⁻¹ · h`) y de forma única, como un horn
interno; y recíprocamente, si todos esos horns se llenan de forma única, `f` es invertible.

## Decisiones de formalización

* **Isomorfismo sobre representantes.** Como en Q10.2 y Q10.3, `Learn` no es una categoría de
  Mathlib (A5 enuncia sus leyes sobre representantes, sin construir el cociente), así que no se
  usa `CategoryTheory.IsIso`. `EsIsomorfismo f` es `∃ g, f · g ≈ id_A ∧ g · f ≈ id_B`, con la
  composición diagramática de A5 (`Aprendiz.comp`, primero `f`) y `≈` la equivalencia completa
  de aprendices (`Aprendiz.Equivalentes`). Es exactamente ser isomorfismo en el cociente.
* **«`P` tiene exactamente un elemento»** es `∃ p₀ : f.P, ∀ p, p = p₀`, como en Q10.3. La
  biyectividad es `Function.Bijective` de Mathlib. A diferencia de Q10.3 no hace falta
  `Nonempty A ∨ IsEmpty B`: si `I(p₀, -)` es biyectiva, `A` y `B` tienen el mismo cardinal.
  La actualización `U` no aparece: con un solo parámetro es necesariamente trivial.
* **Cláusula 2.** El aprendiz del issue es `negacionPedido : Aprendiz Bool Bool`, con
  parámetros `PUnit`, `I(a) = a`, `U` trivial y `r(a, b) = ¬b`. «No es aprendiz de una
  biyección» se lee como en el issue: no es equivalente a `deBiyeccion e` para ninguna
  `e : Bool ≃ Bool`. Vive en `Type` (donde vive `Bool`); las cláusulas 1 y 3 son para un
  universo `u` cualquiera, el de A5.
* **Cláusula 3.** «El horn `Λ²₀` con aristas `f` y `h` se llena» es `LlenaHornExterno f h` de
  Q10.3 (`∃ g, f · g ≈ h`); «de forma única» es que dos `g` que lo llenan son equivalentes. `C`
  recorre el universo `u` de `A` y `B`.

## En qué difiere de la fuente

GAIA sólo dice que suponer la inversa convierte el horn externo en uno interno. Acá se afirma
más: la equivalencia exacta entre ser invertible y que todo horn `Λ²₀` con primera arista `f`
se llene de forma única, la descripción explícita de los isomorfismos y un ejemplo de que no son
sólo las biyecciones. Todo a menos de la equivalencia de aprendices, en el cociente de A5, no en
un conjunto simplicial de Mathlib (el nervio de `Learn` no está construido).

## Qué se usa de Mathlib

`Function.Bijective`, `Equiv`, `Bool`, `PUnit`. De A5: `Aprendiz`, `Aprendiz.comp`,
`Aprendiz.id`, `Aprendiz.Equivalentes` y `deBiyeccion`. De Q10.3: `LlenaHornExterno`.
-/

namespace LeanGaia.Isomorfismos

open LeanGaia.Retropropagacion LeanGaia.HornsExternos

universe u

/-- **Isomorfismo de `Learn`** sobre representantes (reconstrucción propia): hay un aprendiz
`g : B → A` con `f · g ≈ id_A` y `g · f ≈ id_B`, con la composición diagramática de
Fong–Spivak–Tuyéras (`Aprendiz.comp` de A5, primero `f`) y `≈` la equivalencia completa de
aprendices. Es ser isomorfismo en el cociente `Learn`. -/
def EsIsomorfismo {A B : Type u} (f : Aprendiz A B) : Prop :=
  ∃ g : Aprendiz B A,
    (f.comp g).Equivalentes (Aprendiz.id A) ∧ (g.comp f).Equivalentes (Aprendiz.id B)

/-- **El aprendiz `Bool → Bool` que niega el pedido** (ejemplo del issue #102, reconstrucción
propia): sin parámetros (`PUnit`), implementación `I(a) = a`, actualización trivial y pedido
`r(a, b) = ¬b`. -/
def negacionPedido : Aprendiz Bool Bool where
  P := PUnit
  I _ a := a
  U p _ _ := p
  r _ _ b := !b

/-- **Q10.4. Isomorfismos de `Learn` y horns externos con solución única.**

Enunciado informal (objetivo Q10.4 de `hoja-de-ruta.toml`): (1) un aprendiz
`f = (P, I, U, r) : A → B` es un isomorfismo de `Learn` (hay `g` con `f · g ≃ id_A` y
`g · f ≃ id_B`) si y sólo si `P` tiene exactamente un elemento `p₀`, `I(p₀, -)` es biyectiva y
`r(p₀, a, -) : B → A` es biyectiva para todo `a ∈ A`. (2) Hay isomorfismos de `Learn` que no son
aprendices de una biyección: el aprendiz sin parámetros `Bool → Bool` con `I = id` y
`r(a, b) = ¬b` es un isomorfismo y no es equivalente a ningún `deBiyeccion e`. (3) `f` es un
isomorfismo si y sólo si todo horn `Λ²₀` con primera arista `f` se llena de forma única: para
todo `C` y todo `h : A → C` hay `g` con `f · g ≃ h`, y dos cualesquiera de esos `g` son
equivalentes. Es la versión precisa de la observación de GAIA de que, si `f` es invertible, el
horn externo se reduce a uno interno.

Fuente: GAIA (Mahadevan 2024), p. 7; «Reporte sobre GAIA», §5.4. Reconstrucción propia: la
caracterización (1), el ejemplo (2) y la equivalencia (3).

Formalización:

1. para todos `A B : Type u` y `f : Aprendiz A B`, `EsIsomorfismo f` si y sólo si hay
   `p₀ : f.P` con `∀ p, p = p₀`, `Function.Bijective (f.I p₀)` y
   `∀ a, Function.Bijective (f.r p₀ a)`;
2. `EsIsomorfismo negacionPedido` y, para toda `e : Bool ≃ Bool`,
   `¬ negacionPedido.Equivalentes (Aprendiz.deBiyeccion e)`;
3. para todos `A B : Type u` y `f : Aprendiz A B`, `EsIsomorfismo f` si y sólo si para todos
   `C : Type u` y `h : Aprendiz A C` vale `LlenaHornExterno f h` y, si `f · g ≈ h` y
   `f · g' ≈ h`, entonces `g ≈ g'`. -/
def IsomorfismosLearn : Prop :=
  -- 1. caracterización de los isomorfismos de `Learn`
  (∀ (A B : Type u) (f : Aprendiz A B),
    EsIsomorfismo f ↔
      ∃ p₀ : f.P, (∀ p, p = p₀) ∧ Function.Bijective (f.I p₀) ∧
        ∀ a, Function.Bijective (f.r p₀ a)) ∧
  -- 2. un isomorfismo que no es el aprendiz de ninguna biyección
  (EsIsomorfismo negacionPedido ∧
    ∀ e : Bool ≃ Bool, ¬ negacionPedido.Equivalentes (Aprendiz.deBiyeccion e)) ∧
  -- 3. isomorfismo ↔ todo horn `Λ²₀` con primera arista `f` se llena de forma única
  (∀ (A B : Type u) (f : Aprendiz A B),
    EsIsomorfismo f ↔
      ∀ (C : Type u) (h : Aprendiz A C),
        LlenaHornExterno f h ∧
          ∀ g g' : Aprendiz B C,
            (f.comp g).Equivalentes h → (f.comp g').Equivalentes h → g.Equivalentes g')

end LeanGaia.Isomorfismos
