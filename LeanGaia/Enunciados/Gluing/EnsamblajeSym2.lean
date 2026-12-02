import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.Limits.Preserves.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Defs
import Mathlib.CategoryTheory.Types.Basic
import Mathlib.Data.Sym.Sym2

/-!
# Q15.3. Sin preservación del pullback, el ensamblaje puede perder la unicidad (enunciado)

Fuente: «Reporte sobre GAIA» (documento de trabajo), §5.6: «Consideremos un diagrama de
coalgebras `P₁ → P₁₂ ← P₂`. Un posible espacio de estados global es el pullback
`P = P₁ ×_{P₁₂} P₂`. Si el endofuntor `F` preserva el pullback correspondiente, se puede
construir una estructura coalgebraica sobre `P` compatible con las proyecciones», y su
«Objetivo formal»: «identificar cuándo las hipótesis son razonables».

Objetivo Q15.3 de `hoja-de-ruta.toml`, paso de la pregunta abierta P15.

## Lo que dice la fuente y lo que es reconstrucción propia

El informe sólo afirma la implicación (preservación ⟹ estructura compatible, que es T5,
`LeanGaia.Limites.DinamicasSobreLimites`) y pide estudiar sus hipótesis. **Todo el
contraejemplo es reconstrucción propia**. Sin preservación del pullback, el ensamblaje
puede perder tanto la unicidad de la dinámica (punto 1 de T5) como la propiedad universal
en `Coalg(F)` sobre el portador dado (punto 2). El ejemplo especifica las dinámicas de los
módulos para las que fallan ambas conclusiones.

## El contraejemplo

* `F = Sym²`, el endofuntor de tipos de pares no ordenados: `X ↦ Sym2 X`, `f ↦ Sym2.map f`.
* Dos módulos iguales `X₁ = X₂ = Bool` con la dinámica constante `x ↦ {false, true}`
  («el estado siguiente es alguno de los dos, sin etiquetar cuál»).
* La interfaz `X₁₂ = Unit`, con su única dinámica `() ↦ {(), ()}`.
* Las dos flechas `Xᵢ → X₁₂` son la función constante, que es morfismo de coálgebras.
* El pullback en tipos es `P = Bool × Bool` con las dos proyecciones.

## Decisiones de formalización

* **El funtor.** Mathlib tiene `Sym2`, `Sym2.map`, `Sym2.map_id` y `Sym2.map_comp`, pero no
  empaqueta `Sym2` como funtor `Type u ⥤ Type u` (tampoco hay instancia `Functor Sym2` para
  usar `CategoryTheory.ofTypeFunctor`). Se define `funtorSym2` a mano con esos lemas.
* **Las coálgebras.** `modulo` e `interfaz` son objetos de
  `CategoryTheory.Endofunctor.Coalgebra funtorSym2` de Mathlib (la categoría de T1 y T5), y
  `haciaInterfaz : modulo ⟶ interfaz` es un morfismo de esa categoría: que la función
  constante sea morfismo de coálgebras queda verificado en la definición.
* **«`P = Bool × Bool` es el pullback en tipos»** se enuncia con `IsPullback` de Mathlib
  (punto 0), en lugar de darlo por sabido: así el enunciado no depende de qué modelo del
  pullback se elija.
* **«`F` no preserva ese pullback»** se enuncia de dos maneras (punto 1): la concreta (el
  cuadrado imagen por `Sym²` no es pullback) y la de T5 (`PreservesLimit` del diagrama
  subyacente `cospan … ⋙ Coalgebra.forget F`, que es literalmente la hipótesis de T5 para
  este cospan de coálgebras, no vale).
* **«Compatible con las proyecciones»** es la condición de T5,
  `str ≫ F.map πᵢ = πᵢ ≫ strᵢ` (`Compatible`).
* **Punto 2, más fuerte que el objetivo.** Además de exhibir las dos estructuras compatibles
  distintas del objetivo (`diagonal` y `antidiagonal`, constantes), se caracterizan todas:
  una estructura es compatible si y sólo si en cada estado vale `{(f,f),(t,t)}` o
  `{(f,t),(t,f)}`. Hay entonces 16 estructuras compatibles, no sólo dos.
* **Punto 3, más fuerte que el objetivo.** El objetivo dice que «falla la existencia o la
  unicidad del morfismo inducido». Acá se afirma cuál: para cada estructura compatible hay
  una coálgebra `W` con un par compatible de morfismos hacia los módulos **sin ningún**
  morfismo inducido hacia `(P, str)`. (La unicidad no puede fallar: como `P` es el producto
  en tipos, la función subyacente de un morfismo inducido está determinada.) Esto implica
  la negación del punto 2 de T5 para este cospan, escrito con sus dos patas `φ₁`, `φ₂` en
  lugar de la familia `φ_j` indexada por `WalkingCospan`.

## Lo que no se afirma

No se afirma que el cospan no tenga pullback en `Coalg(Sym²)`: sólo que ninguna estructura
sobre el pullback subyacente `P` lo es. (Un pullback en `Coalg(Sym²)` puede existir con
otro espacio de estados; eso no se formaliza acá.)
-/

namespace LeanGaia.EnsamblajeSym2

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits

universe u

/-- **El endofuntor `Sym²` de pares no ordenados**, sobre tipos: `X ↦ Sym2 X` y
`f ↦ Sym2.map f` (que manda `{x, y}` a `{f x, f y}`). Mathlib tiene `Sym2`, `Sym2.map` y sus
leyes (`Sym2.map_id`, `Sym2.map_comp`), pero no este funtor empaquetado como
`Type u ⥤ Type u`; por eso se define acá. Reconstrucción propia (no está en el informe). -/
def funtorSym2 : Type u ⥤ Type u where
  obj X := Sym2 X
  map f := Sym2.map f
  map_id _ := Sym2.map_id
  map_comp _ _ := Sym2.map_comp

/-- **El módulo** `X₁ = X₂ = Bool` del contraejemplo: la coálgebra de `Sym²` sobre `Bool` con
dinámica constante `x ↦ {false, true}`. Reconstrucción propia. -/
def modulo : Coalgebra funtorSym2.{0} where
  V := Bool
  str := fun _ => s(false, true)

/-- **La interfaz** `X₁₂ = Unit` del contraejemplo, con la única dinámica posible
`() ↦ {(), ()}`. Reconstrucción propia. -/
def interfaz : Coalgebra funtorSym2.{0} where
  V := Unit
  str := fun _ => s((), ())

/-- **La flecha `Xᵢ → X₁₂`** del cospan: la función constante `Bool → Unit`, como morfismo de
coálgebras `modulo ⟶ interfaz`. Las dos patas del cospan son esta misma flecha. -/
def haciaInterfaz : modulo ⟶ interfaz where
  f := fun _ => ()
  h := rfl

/-- Primera proyección del pullback en tipos `P = Bool × Bool`. -/
def pr₁ : (Bool × Bool) ⟶ Bool := Prod.fst

/-- Segunda proyección del pullback en tipos `P = Bool × Bool`. -/
def pr₂ : (Bool × Bool) ⟶ Bool := Prod.snd

/-- **Estructura compatible con las proyecciones** sobre `P = Bool × Bool`, en el sentido de
T5 (`LeanGaia.Limites.DinamicasSobreLimites`): las dos proyecciones son morfismos de
coálgebras hacia `modulo`, es decir `str ≫ Sym² πᵢ = πᵢ ≫ str_modulo`. En elementos: para
todo `p`, las imágenes de `str p` por las dos proyecciones son el par `{false, true}`. -/
def Compatible (str : (Bool × Bool) ⟶ Sym2 (Bool × Bool)) : Prop :=
  str ≫ funtorSym2.map pr₁ = pr₁ ≫ modulo.str ∧
    str ≫ funtorSym2.map pr₂ = pr₂ ≫ modulo.str

/-- La estructura `c` del objetivo: constante `{(false, false), (true, true)}` (empareja los
candidatos de los dos módulos «en diagonal»). -/
def diagonal : (Bool × Bool) ⟶ Sym2 (Bool × Bool) :=
  fun _ => s((false, false), (true, true))

/-- La estructura `c'` del objetivo: constante `{(false, true), (true, false)}` (empareja los
candidatos de los dos módulos «cruzados»). -/
def antidiagonal : (Bool × Bool) ⟶ Sym2 (Bool × Bool) :=
  fun _ => s((false, true), (true, false))

/-- **Q15.3. Sin preservación del pullback, el ensamblaje puede perder la unicidad.**

Enunciado informal (objetivo Q15.3 de `hoja-de-ruta.toml`): sea `F = Sym²` el endofuntor de
tipos de pares no ordenados. Sean `X₁ = X₂ = Bool` con la dinámica constante
`x ↦ {false, true}` (`modulo`), `X₁₂ = Unit` con su única dinámica (`interfaz`) y
`Xᵢ → X₁₂` la función constante (`haciaInterfaz`, morfismo de coálgebras). Entonces:

0. `P = Bool × Bool`, con sus dos proyecciones, es el pullback en tipos del cospan
   subyacente.
1. `Sym²` no preserva ese pullback: el cuadrado imagen por `Sym²` no es un pullback y, en
   los términos de T5, no vale `PreservesLimit` para el diagrama subyacente del cospan de
   coálgebras.
2. Las estructuras `c = diagonal` y `c' = antidiagonal` sobre `P` son compatibles con las
   dos proyecciones y son distintas (falla la unicidad del punto 1 de T5). Más aún, una
   estructura `str : P → Sym² P` es compatible si y sólo si para cada `p` vale
   `str p = {(false, false), (true, true)}` o `str p = {(false, true), (true, false)}`.
3. Con ninguna estructura compatible `str`, `(P, str)` es un límite del cospan en
   `Coalg(Sym²)` en el sentido del punto 2 de T5: hay una coálgebra `W` y morfismos de
   coálgebras `φ₁, φ₂ : W ⟶ modulo` con `φ₁ ≫ haciaInterfaz = φ₂ ≫ haciaInterfaz` para los
   que no existe ningún morfismo de coálgebras `ψ : W ⟶ (P, str)` con `ψ ≫ π₁ = φ₁` y
   `ψ ≫ π₂ = φ₂`.

Con la dinámica constante `{false, true}`, las dos maneras de emparejar los estados
siguientes explican la pérdida de unicidad y de la propiedad universal sobre `P`. El
resultado depende de la dinámica. Sobre el mismo cospan de tipos, si ambos módulos
duplican el estado mediante `x ↦ {x, x}`, las proyecciones fuerzan la dinámica
`p ↦ {p, p}` en `P`, y con ella todo cono compatible se factoriza de manera única.

Fuente: «Reporte sobre GAIA», §5.6 («Si el endofuntor `F` preserva el pullback
correspondiente […]»; «identificar cuándo las hipótesis son razonables»). El informe sólo
plantea la hipótesis; el contraejemplo con `Sym²` y los cuatro puntos son reconstrucción
propia.

Diferencias con el objetivo de la hoja de ruta: más fuerte en el punto 2 (caracteriza todas
las estructuras compatibles) y en el punto 3 (precisa que lo que falla es la existencia del
morfismo inducido, lo que implica que falla «la existencia o la unicidad»). El punto 0, que
el objetivo da por sabido, se enuncia explícitamente. -/
def EnsamblajeNoUnicoSinPreservacion : Prop :=
  -- 0. `Bool × Bool` es el pullback en tipos del cospan subyacente
  IsPullback pr₁ pr₂ haciaInterfaz.f haciaInterfaz.f ∧
  -- 1. `Sym²` no preserva ese pullback (forma concreta y forma de la hipótesis de T5)
  ¬ IsPullback (funtorSym2.map pr₁) (funtorSym2.map pr₂)
      (funtorSym2.map haciaInterfaz.f) (funtorSym2.map haciaInterfaz.f) ∧
  ¬ PreservesLimit (cospan haciaInterfaz haciaInterfaz ⋙ Coalgebra.forget funtorSym2)
      funtorSym2 ∧
  -- 2. dos estructuras compatibles distintas, y cuáles son todas las compatibles
  Compatible diagonal ∧ Compatible antidiagonal ∧ diagonal ≠ antidiagonal ∧
  (∀ str : (Bool × Bool) ⟶ Sym2 (Bool × Bool),
    Compatible str ↔
      ∀ p, str p = s((false, false), (true, true)) ∨ str p = s((false, true), (true, false))) ∧
  -- 3. ninguna estructura compatible hace de `Bool × Bool` el pullback en `Coalg(Sym²)`
  (∀ str : (Bool × Bool) ⟶ Sym2 (Bool × Bool), Compatible str →
    ∃ (W : Coalgebra funtorSym2.{0}) (φ₁ φ₂ : W ⟶ modulo),
      φ₁ ≫ haciaInterfaz = φ₂ ≫ haciaInterfaz ∧
      ¬ ∃ ψ : W ⟶ Coalgebra.mk (Bool × Bool) str,
        Coalgebra.Hom.f ψ ≫ pr₁ = Coalgebra.Hom.f φ₁ ∧
          Coalgebra.Hom.f ψ ≫ pr₂ = Coalgebra.Hom.f φ₂)

end LeanGaia.EnsamblajeSym2
