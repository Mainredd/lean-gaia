import LeanGaia.Enunciados.Transformers.BloqueEquivariante
import Mathlib.CategoryTheory.InducedCategory
import Mathlib.CategoryTheory.MorphismProperty.Composition
import Mathlib.CategoryTheory.Types.Basic

/-!
# A4. `𝒞_T` es una categoría (enunciado)

Fuente: Mahadevan, *Categories for AGI* (borrador 2026-08-27), cap. 6, «Transformers as a
Category», p. 61, y Def. 27, p. 62:

* «Fix a sequence length `n`. For feature dimensions `d, e`, a morphism `f : ℝ^{n×d} → ℝ^{n×e}`
  is permutation equivariant when `f(PX) = P f(X)` for every `n × n` permutation matrix `P`.
  Identities and composites of equivariant maps are equivariant, so these spaces and maps form a
  category. Position-free Transformer blocks supply examples of such morphisms».
* Def. 27: los objetos de `𝒞_T` son los espacios `ℝ^{n×d}` para las dimensiones `d` admisibles,
  `𝒞_T(d, e) = {f : ℝ^{n×d} → ℝ^{n×e} | f(PX) = P f(X)}`, la composición es la de funciones y
  las identidades son las funciones identidad.

El libro afirma las dos cosas (que es una categoría y que los bloques de la Def. 26 son
morfismos) con el argumento de una línea citado arriba, sin cálculo; acá se enuncian para
probarlas.

Formalización con Mathlib (reconstrucción propia):

* **Categoría ambiente.** `AmbienteCT n = InducedCategory (Type) (EspacioCT n)`: objetos `d : ℕ`,
  morfismos `d ⟶ e` todas las funciones `ℝ^{n×d} → ℝ^{n×e}` (envueltas en
  `InducedCategory.Hom`), con la composición y las identidades de `Type`, es decir, las de
  funciones. Mathlib ya sabe que es una categoría; no hay nada que probar ahí.
* **`𝒞_T` como subcategoría ancha.** `morfismosCT n` es la clase (`MorphismProperty`) de los
  morfismos equivariantes. Que «estos espacios y mapas forman una categoría» con composición e
  identidades heredadas es, en Mathlib, `(morfismosCT n).IsMultiplicative` (la clase contiene
  las identidades y es cerrada por composición): con esa instancia,
  `WideSubcategory (morfismosCT n)` es una categoría cuyos morfismos `d ⟶ e` son exactamente
  los de la Def. 27. Los axiomas de asociatividad y unidad salen de los de `Type`, como en la
  fuente («composition is ordinary function composition»). Tras importar
  `LeanGaia.Pruebas.Transformers.CategoriaTransformer` y `Mathlib.CategoryTheory.Widesubcategory`,
  con `letI : (morfismosCT n).IsMultiplicative := (categoriaCT n).1` Lean sintetiza
  `Category (WideSubcategory (morfismosCT n))` por `inferInstance`.
* **Los bloques son morfismos.** Para todos los parámetros `p` de la Def. 26 con dimensión del
  modelo `Fin d` (cabezas, dimensiones por cabeza y ancho interno finitos arbitrarios),
  `bloque p : ℝ^{n×d} → ℝ^{n×d}` (de A3, `LeanGaia/Enunciados/Transformers/BloqueEquivariante.lean`)
  está en `morfismosCT n`, es decir, es un endomorfismo de `d` en `𝒞_T`.
* **Dimensiones admisibles.** El libro no dice cuáles son; se toman todas las `d : ℕ`. Con un
  conjunto de dimensiones admisibles se obtendría una subcategoría plena de ésta, y lo mismo
  valdría restringido.
* **Tokens.** El libro fija la longitud `n`; acá los tokens son un tipo finito cualquiera `n`
  con igualdad decidible (la pide `Equiv.Perm.permMatrix`), lo que incluye `Fin n`. Las
  matrices de permutación son `τ.permMatrix ℝ` para toda `τ : Equiv.Perm n`, así que el
  enunciado no depende de la convención de Mathlib para `permMatrix`.
* **Universo.** Todo vive en `Type` (las dimensiones de rasgos son `Fin d`); por eso las cabezas
  y las dimensiones internas del bloque también se toman en `Type`.

El enunciado es el de la fuente: ni más débil ni más fuerte, salvo que «dimensiones admisibles»
se lee como «todas».
-/

namespace LeanGaia.Transformer

open CategoryTheory Matrix

/-- **Espacio de representaciones** `ℝ^{n×d}` (Mahadevan, *Categories for AGI*, Def. 27): una
fila por token (`n` es el tipo de los tokens), `d` rasgos por token. -/
abbrev EspacioCT (n : Type) (d : ℕ) : Type :=
  Matrix n (Fin d) ℝ

/-- **Categoría ambiente de `𝒞_T`**: objetos `d : ℕ` (el espacio `ℝ^{n×d}`) y morfismos
`d ⟶ e` todas las funciones `ℝ^{n×d} → ℝ^{n×e}`, con la composición y las identidades de
funciones. Es la categoría inducida de Mathlib (`InducedCategory`) desde `Type` por
`EspacioCT n`; no se define nada nuevo. -/
abbrev AmbienteCT (n : Type) : Type :=
  InducedCategory Type (EspacioCT n)

/-- **Equivariancia por permutaciones** (Mahadevan, *Categories for AGI*, p. 61): una función
`f : ℝ^{n×d} → ℝ^{n×e}` es equivariante si `f(P X) = P f(X)` para toda matriz de permutación
`P = τ.permMatrix ℝ` de `n × n` y toda `X`. Es la misma condición que usan A2 y A3, con `d` y
`e` tipos cualesquiera. -/
def EquivariantePerm {n d e : Type} [Fintype n] [DecidableEq n]
    (f : Matrix n d ℝ → Matrix n e ℝ) : Prop :=
  ∀ (τ : Equiv.Perm n) (X : Matrix n d ℝ), f (τ.permMatrix ℝ * X) = τ.permMatrix ℝ * f X

/-- **Morfismos de `𝒞_T`** (Mahadevan, *Categories for AGI*, Def. 27): la clase de morfismos de
`AmbienteCT n` cuya función subyacente es equivariante por permutaciones,
`𝒞_T(d, e) = {f : ℝ^{n×d} → ℝ^{n×e} | f(PX) = P f(X)}`. -/
def morfismosCT (n : Type) [Fintype n] [DecidableEq n] : MorphismProperty (AmbienteCT n) :=
  fun _ _ φ => EquivariantePerm φ.hom

/-- **A4. `𝒞_T` es una categoría y los bloques son morfismos.**

Enunciado informal (Mahadevan, *Categories for AGI*, p. 61 y Def. 27, p. 62): fijada la longitud `n`,
los espacios `ℝ^{n×d}` y las funciones equivariantes por permutaciones `f(PX) = P f(X)` forman
una categoría con la composición de funciones y las identidades; los bloques Transformer sin
posición de la Def. 26 son morfismos de esa categoría.

Formalización: para todo tipo finito de tokens `n` con igualdad decidible,

1. `(morfismosCT n).IsMultiplicative`: las identidades de `AmbienteCT n` son equivariantes y la
   composición de morfismos equivariantes es equivariante; por eso
   `WideSubcategory (morfismosCT n)`, la categoría `𝒞_T` de la Def. 27, es una categoría
   (Mathlib: `CategoryTheory.WideSubcategory`);
2. para toda `d : ℕ`, todos los tipos finitos `ι k e f` y todos los parámetros
   `p : ParametrosBloque ι (Fin d) k e f`, el morfismo `d ⟶ d` dado por `bloque p` (A3) está en
   `morfismosCT n`.

Es el enunciado de la fuente, leyendo «dimensiones admisibles» como todas las `d : ℕ`. -/
def CategoriaCT : Prop :=
  ∀ (n : Type) [Fintype n] [DecidableEq n],
    (morfismosCT n).IsMultiplicative ∧
    ∀ (d : ℕ) (ι k e f : Type) [Fintype ι] [Fintype k] [Fintype e] [Fintype f]
      (p : ParametrosBloque ι (Fin d) k e f),
      morfismosCT n (InducedCategory.homMk (X := (d : AmbienteCT n)) (Y := d) (bloque p))

end LeanGaia.Transformer
