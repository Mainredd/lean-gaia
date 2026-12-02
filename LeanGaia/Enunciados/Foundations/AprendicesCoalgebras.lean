import LeanGaia.Enunciados.Foundations.Retropropagacion
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.Types.Basic

/-!
# Q1.1. Aprendices como coálgebras (enunciado)

Fuentes:

* «Reporte sobre GAIA» (documento de trabajo), §5.1, segunda construcción: «Una alternativa que
  conserva más información es utilizar `F(X) = (A → B) × (X × A)^{A×B}`. Entonces una coalgebra
  puede codificar conjuntamente implementación, actualización y solicitud.» Y el «Primer
  objetivo en Lean» de la misma sección: «establecer una correspondencia precisa entre
  determinados sistemas de aprendizaje y coalgebras de un endofuntor adecuado, identificando qué
  noción de morfismo corresponde a cada lado».
* Fong, Spivak y Tuyéras, *Backprop as Functor* (LICS 2019, arXiv 1711.10455): Def. II.1
  (aprendices `(P, I, U, r)`) y §II, p. 4, párrafo inmediatamente anterior a la Prop. II.4
  (equivalencia de aprendices).
* D. I. Spivak (2021), *Learners' Languages*, Prop. 2.18, identifica la categoría de aprendices
  de `A` en `B` y sus morfismos con la de coálgebras del polinomio interno `[Ay^A, By^B]`.

Objetivo Q1.1 de `hoja-de-ruta.toml`, primer paso de la pregunta abierta P1.

## Lo que dice la fuente

El informe propone el endofuntor `F(X) = (A → B) × (X × A)^{A×B}` y afirma que una coálgebra suya
«puede codificar conjuntamente» implementación, actualización y pedido de un aprendiz. No dice
qué morfismos corresponden ni lo enuncia como teorema: eso es lo que pide el «Primer objetivo en
Lean».

## Decisiones de formalización (reconstrucción propia)

* **El funtor.** `funtorAprendiz A B : Type u ⥤ Type u` manda `X` a
  `(A → B) × (A × B → X × A)` (la potencia `(X × A)^{A×B}` como tipo de funciones, como en el
  informe) y una función `f : X → Y` a la que aplica `f` en el factor `X` y deja igual la
  implementación y el factor `A`. Mathlib no tiene este funtor con nombre; se define a mano y las
  leyes de funtor salen por `rfl`.
* **La coálgebra de un aprendiz.** Para `L = (P, I, U, r)`,
  `c_L(p) = (I(p, -), (a, b) ↦ (U(p, a, b), r(p, a, b)))`, como objeto de
  `CategoryTheory.Endofunctor.Coalgebra (funtorAprendiz A B)` de Mathlib (la misma categoría que
  usa T1). Se reusan `Aprendiz` y `Aprendiz.Equivalentes` de A5 (`LeanGaia.Retropropagacion`).
* **Biyección para un `P` fijo.** Un aprendiz con espacio de parámetros `P` es un triple
  `(I, U, r)` de funciones sobre `P` (los campos de `Aprendiz` con `P` fijo): la biyección del
  punto 1 se enuncia entre esos triples y las funciones `P → F(P)`. Así se evita comparar
  aprendices con igualdades de tipos (`L.P = P`).
* **Morfismos.** El punto 2 dice cuándo una función `f : P → P'` es el subyacente de un morfismo
  de coálgebras (`∃ φ, φ.f = f`). Por T1, ese `φ` es único; acá no se repite. Las tres
  condiciones van por separado, con la de `I` cuantificada sólo sobre `p` y `a`, como en el
  enunciado informal. (`Aprendiz.Equivalentes` de A5 las junta bajo `∀ p a b`; con `B` vacío la
  de `I` quedaría vacía, pero entonces `I(p, a) : B` no existe y la diferencia no cambia nada:
  el punto 3 compara igual las dos nociones.)
* **Equivalencia.** El punto 3 compara la equivalencia completa de Fong et al. (biyección que
  respeta `I`, `U` y `r`) con la existencia de un isomorfismo en `Coalgebra (funtorAprendiz A B)`.

## En qué difiere de la fuente

Para el endofuntor explícito del informe, las tres cláusulas desarrollan en coordenadas la
correspondencia de Spivak (Prop. 2.18). La elección de enunciar por separado los datos para
`P` fijo, la condición sobre una función y la equivalencia por biyección es propia.
-/

namespace LeanGaia.AprendicesCoalgebras

open CategoryTheory CategoryTheory.Endofunctor
open LeanGaia.Retropropagacion

universe u

/-- **El endofuntor `F_{A,B}(X) = (A → B) × (X × A)^{A×B}`** («Reporte sobre GAIA», §5.1,
segunda construcción), sobre tipos. En objetos, `X ↦ (A → B) × (A × B → X × A)`; en funciones,
`f` actúa sólo sobre el factor `X`: `(i, s) ↦ (i, (a, b) ↦ (f (s (a, b)).1, (s (a, b)).2))`.
Mathlib no tiene este funtor con nombre. -/
def funtorAprendiz (A B : Type u) : Type u ⥤ Type u where
  obj X := (A → B) × (A × B → X × A)
  map f c := (c.1, fun ab => (f (c.2 ab).1, (c.2 ab).2))

variable {A B : Type u}

/-- **Estructura de coálgebra de un aprendiz** `c_L : P → F_{A,B}(P)` («Reporte sobre GAIA»,
§5.1): `c_L(p) = (I(p, -), (a, b) ↦ (U(p, a, b), r(p, a, b)))`. -/
def estructuraDe (L : Aprendiz A B) : L.P → (funtorAprendiz A B).obj L.P :=
  fun p => (L.I p, fun ab => (L.U p ab.1 ab.2, L.r p ab.1 ab.2))

/-- **La coálgebra de un aprendiz** `(P, c_L)`, como objeto de
`CategoryTheory.Endofunctor.Coalgebra (funtorAprendiz A B)` de Mathlib. -/
def coalgebraDe (L : Aprendiz A B) : Coalgebra (funtorAprendiz A B) where
  V := L.P
  str := estructuraDe L

/-- **Q1.1. Aprendices como coálgebras.**

Enunciado informal (objetivo Q1.1 de `hoja-de-ruta.toml`): para tipos `A`, `B`, sea
`F_{A,B}(X) = (A → B) × (A × B → X × A)`, endofuntor de tipos que actúa sobre funciones en el
factor `X`.

1. Para cada tipo `P`, `(I, U, r) ↦ c_L`, con `L = (P, I, U, r)` y
   `c_L(p) = (I(p, -), (a, b) ↦ (U(p, a, b), r(p, a, b)))`, es una biyección entre los aprendices
   `A → B` con espacio de parámetros `P` y las estructuras de `F_{A,B}`-coálgebra `P → F_{A,B}(P)`.
2. Una función `f : P → P'` es (el subyacente de) un morfismo de coálgebras `c_L → c_{L'}` si y
   sólo si `I'(f p, a) = I(p, a)`, `U'(f p, a, b) = f (U(p, a, b))` y `r'(f p, a, b) = r(p, a, b)`
   para todos `p`, `a`, `b`.
3. Dos aprendices son equivalentes por una biyección compatible con `I`, `U` y `r` si y sólo si
   `c_L` y `c_{L'}` son isomorfas en `Coalg(F_{A,B})`.

El funtor procede del «Reporte sobre GAIA», §5.1. La equivalencia de aprendices es la de
Fong–Spivak–Tuyéras, §II, p. 4, párrafo inmediatamente anterior a la Prop. II.4. Los tres
puntos expresan con funciones de tipos la correspondencia coalgebraica de Spivak (2021),
*Learners' Languages*, Prop. 2.18. -/
def AprendicesComoCoalgebras : Prop :=
  ∀ A B : Type u,
    -- 1. biyección entre aprendices con parámetros `P` y coálgebras sobre `P`
    (∀ P : Type u, Function.Bijective (β := P → (funtorAprendiz A B).obj P)
      (fun t : (P → A → B) × (P → A → B → P) × (P → A → B → A) =>
        estructuraDe (Aprendiz.mk P t.1 t.2.1 t.2.2))) ∧
    -- 2. morfismos de coálgebras = funciones que preservan `I`, `U` y `r`
    (∀ (L L' : Aprendiz A B) (f : L.P → L'.P),
      (∃ φ : coalgebraDe L ⟶ coalgebraDe L', φ.f = f) ↔
        (∀ p a, L'.I (f p) a = L.I p a) ∧ (∀ p a b, L'.U (f p) a b = f (L.U p a b)) ∧
          ∀ p a b, L'.r (f p) a b = L.r p a b) ∧
    -- 3. equivalencia de aprendices = isomorfismo de coálgebras
    (∀ L L' : Aprendiz A B, L.Equivalentes L' ↔ Nonempty (coalgebraDe L ≅ coalgebraDe L'))

end LeanGaia.AprendicesCoalgebras
