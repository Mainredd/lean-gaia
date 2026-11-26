import LeanGaia.Enunciados.Foundations.Retropropagacion
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.Yoneda

/-!
# Q1.2. La coálgebra de actualización y lo que pierde (enunciado)

Fuentes:

* «Reporte sobre GAIA» (documento de trabajo), §5.1, primera construcción: «Una primera
  construcción elemental consiste en fijar un objeto de entradas y observaciones `D = A × B`, y
  considerar el endofuntor `F(X) = X^D`. La función de actualización induce, en una categoría
  cartesiana cerrada, una coalgebra `c_U : P ⟶ P^D` definida por `c_U(p)(a, b) = U(p, a, b)`.
  Esta construcción representa la dinámica de actualización, pero no recupera automáticamente
  las funciones de implementación y solicitud.» La pregunta 5 de la misma lista es «qué
  información se pierde al representar un learner como una coalgebra».
* Fong, Spivak y Tuyéras, *Backprop as Functor* (LICS 2019, arXiv 1711.10455): Def. II.1
  (aprendices `(P, I, U, r)`) y Obs. II.3 (equivalencia de aprendices).

Objetivo Q1.2 de `hoja-de-ruta.toml`, segundo paso de la pregunta abierta P1. Complementa a
Q1.1 (`LeanGaia.AprendicesCoalgebras`), que usa el funtor más rico de la segunda construcción.

## Lo que dice la fuente

El informe define `F_D(X) = X^D` con `D = A × B` y `c_U`, y afirma en una frase que la
coálgebra «representa la dinámica de actualización, pero no recupera automáticamente» `I` ni
`r`. No lo enuncia como teorema.

## Decisiones de formalización (reconstrucción propia)

* **El funtor.** `F_D(X) = X^{A×B}` sobre `Type u` es el funtor corepresentable
  `coyoneda.obj (op (A × B))` de Mathlib (`X ↦ (A × B ⟶ X)`, que en tipos son las funciones
  `A × B → X`, y `f` actúa por composición). Se usa ése en lugar de definir otro; se le da el
  nombre `funtorActualizacion` sólo como abreviatura.
* **La coálgebra.** `coalgebraActualizacion L` es el objeto de
  `CategoryTheory.Endofunctor.Coalgebra (funtorActualizacion A B)` de Mathlib con soporte `L.P`
  y estructura `c_U(p)(a, b) = U(p, a, b)`. Se reusan `Aprendiz` y `Aprendiz.Equivalentes` de
  A5 (`LeanGaia.Retropropagacion`).
* **Punto 1 (morfismos).** Como en Q1.1: `f` es el subyacente de algún morfismo de coálgebras
  (`∃ φ, φ.f = f`) si y sólo si conmuta con las actualizaciones.
* **Punto 2.** Equivalencia de aprendices (Fong et al., Obs. II.3) implica isomorfismo de las
  coálgebras de actualización.
* **Punto 3 («lo que pierde»).** La fuente no da hipótesis; sin ellas es falso: si `B` tiene a
  lo sumo un elemento, `I` está determinada; si `A` tiene a lo sumo uno, `r` también; y si `A`
  o `B` es vacío, `Equivalentes` no impone nada más que la biyección. Se ponen exactamente las
  hipótesis que hacen falta para que haya diferencias visibles:
  - (3a) «la recíproca es falsa»: si `A` es no vacío y `B` tiene dos elementos distintos, o
    `A` tiene dos elementos distintos y `B` es no vacío, hay aprendices `L`, `L'` con
    `c_U ≅ c_{U'}` que no son equivalentes;
  - (3b) «`c_U` no determina `I`»: con `A` no vacío y `B` no trivial, hay un aprendiz `L` y una
    implementación `I'` tales que `L` y `{L with I := I'}` (mismo `P`, misma `U`, misma `r`)
    no son equivalentes;
  - (3c) «`c_U` no determina `r`»: con `A` no trivial y `B` no vacío, lo mismo cambiando sólo
    `r`.
  En (3b) y (3c) los dos aprendices tienen literalmente la misma coálgebra de actualización.
  Cuantificar sobre todos los `A`, `B` que cumplen las hipótesis (en vez de exhibir un único
  par de tipos) es más fuerte que la frase del informe. Que fuera de esas hipótesis la
  recíproca sí valga no se enuncia.

## En qué difiere de la fuente

Los puntos 1 y 2 hacen precisa la frase «representa la dinámica de actualización»; el punto 3
hace precisa «no recupera automáticamente las funciones de implementación y solicitud». Las
hipótesis de no vacuidad y no trivialidad del punto 3 no están en el informe: sin ellas el
punto es falso (ver arriba).
-/

namespace LeanGaia.CoalgebraActualizacion

open CategoryTheory CategoryTheory.Endofunctor Opposite
open LeanGaia.Retropropagacion

universe u

/-- **El endofuntor `F_D(X) = X^D`, con `D = A × B`** («Reporte sobre GAIA», §5.1, primera
construcción), sobre tipos. Es el funtor corepresentable `coyoneda.obj (op (A × B))` de Mathlib:
`X ↦ (A × B → X)`, y una función `f` actúa por composición. Abreviatura, no una definición
nueva. -/
abbrev funtorActualizacion (A B : Type u) : Type u ⥤ Type u :=
  coyoneda.obj (op (A × B))

variable {A B : Type u}

/-- **La coálgebra de actualización de un aprendiz** `c_U : P → P^{A×B}`, con
`c_U(p)(a, b) = U(p, a, b)` («Reporte sobre GAIA», §5.1), como objeto de
`CategoryTheory.Endofunctor.Coalgebra (funtorActualizacion A B)` de Mathlib. -/
def coalgebraActualizacion (L : Aprendiz A B) : Coalgebra (funtorActualizacion A B) where
  V := L.P
  str := fun p ab => L.U p ab.1 ab.2

/-- **Q1.2. La coálgebra de actualización y lo que pierde.**

Enunciado informal (objetivo Q1.2 de `hoja-de-ruta.toml`): sea `F_D(X) = X^{A×B}` y, para un
aprendiz `L = (P, I, U, r) : A → B`, `c_U : P → P^{A×B}` con `c_U(p)(a, b) = U(p, a, b)`.

1. Una función `f : P → P'` es (el subyacente de) un morfismo de coálgebras `c_U → c_{U'}` si y
   sólo si `U'(f p, a, b) = f (U(p, a, b))` para todos `p`, `a`, `b`.
2. Si `L` y `L'` son equivalentes (Fong et al., Obs. II.3), `c_U` y `c_{U'}` son isomorfas en
   `Coalg(F_D)`.
3. La recíproca es falsa y `c_U` no determina ni `I` ni `r`:
   (a) si `A ≠ ∅` y `B` tiene dos elementos distintos, o `A` tiene dos elementos distintos y
   `B ≠ ∅`, hay aprendices con coálgebras de actualización isomorfas que no son equivalentes;
   (b) si `A ≠ ∅` y `B` no es trivial, hay aprendices con el mismo `P`, la misma `U` y la misma
   `r` que difieren sólo en `I` y no son equivalentes;
   (c) si `A` no es trivial y `B ≠ ∅`, hay aprendices con el mismo `P`, la misma `U` y la misma
   `I` que difieren sólo en `r` y no son equivalentes.

Fuente: «Reporte sobre GAIA», §5.1 (primera construcción: «representa la dinámica de
actualización, pero no recupera automáticamente las funciones de implementación y
solicitud»); Fong–Spivak–Tuyéras, *Backprop as Functor*, Obs. II.3. La forma precisa de los
tres puntos y las hipótesis de no vacuidad y no trivialidad del punto 3 (sin las cuales es
falso) son reconstrucción propia. -/
def CoalgebraActualizacionPierde : Prop :=
  ∀ A B : Type u,
    -- 1. morfismos de coálgebras de actualización = funciones que conmutan con `U`
    (∀ (L L' : Aprendiz A B) (f : L.P → L'.P),
      (∃ φ : coalgebraActualizacion L ⟶ coalgebraActualizacion L', φ.f = f) ↔
        ∀ p a b, L'.U (f p) a b = f (L.U p a b)) ∧
    -- 2. aprendices equivalentes tienen coálgebras de actualización isomorfas
    (∀ L L' : Aprendiz A B, L.Equivalentes L' →
      Nonempty (coalgebraActualizacion L ≅ coalgebraActualizacion L')) ∧
    -- 3a. la recíproca es falsa
    ((Nonempty A ∧ Nontrivial B) ∨ (Nontrivial A ∧ Nonempty B) →
      ∃ L L' : Aprendiz A B,
        Nonempty (coalgebraActualizacion L ≅ coalgebraActualizacion L') ∧ ¬ L.Equivalentes L') ∧
    -- 3b. `c_U` no determina `I`
    (Nonempty A → Nontrivial B →
      ∃ (L : Aprendiz A B) (I' : L.P → A → B), ¬ L.Equivalentes { L with I := I' }) ∧
    -- 3c. `c_U` no determina `r`
    (Nontrivial A → Nonempty B →
      ∃ (L : Aprendiz A B) (r' : L.P → A → B → A), ¬ L.Equivalentes { L with r := r' })

end LeanGaia.CoalgebraActualizacion
