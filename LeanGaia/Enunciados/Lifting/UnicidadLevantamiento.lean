import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.LiftingProperties.Basic

/-!
# Q13.1. La unicidad hace compatible el levantamiento (enunciado)

Paso de la pregunta abierta P13 (`preguntas-abiertas.toml`): «¿Cuándo un filler de los
conjuntos simpliciales subyacentes se levanta a un filler que preserve la estructura
coalgebraica?».

## Fuente

«Reporte sobre GAIA» (documento de trabajo), §5.5 («Levantamientos compatibles con
coalgebras»): «¿Cuándo un filler de los conjuntos simpliciales subyacentes se levanta a un
filler que también preserve la estructura coalgebraica? […] Un levantamiento en la categoría
subyacente no tiene por qué ser un morfismo de coalgebras. Si el filler es una aplicación
`ℓ : A → B`, debe verificarse adicionalmente `c_B ∘ ℓ = F(ℓ) ∘ c_A`», y pide «condiciones sobre
`F`, los morfismos y las coalgebras que garanticen existencia, unicidad o computabilidad».

El informe plantea la pregunta y no da ninguna condición. **Todo el enunciado es
reconstrucción propia** (objetivo Q13.1 de `hoja-de-ruta.toml`): una condición suficiente por
unicidad. T9 (`LeanGaia.Levantamiento.ObstruccionAlLevantamiento`) muestra que sin unicidad la
conclusión falla.

## Qué hay en Mathlib

`Endofunctor.Coalgebra F` con sus morfismos `Coalgebra.Hom` (campo `f`, el morfismo
subyacente, y `h`, la compatibilidad `V₀.str ≫ F.map f = f ≫ V₁.str`) y el olvido
`Coalgebra.forget F` (ver T1, `LeanGaia.Coalgebras.CategoriaDeCoalgebras`); los cuadrados
conmutativos `CommSq`, su imagen por un funtor `CommSq.map`, la existencia de levantamiento
`CommSq.HasLift` y la propiedad de levantamiento `HasLiftingProperty`.

Mathlib no tiene la ortogonalidad entre dos morfismos (levantamiento *único*): `CommSq.HasLift`
y `HasLiftingProperty` sólo hablan de existencia, y `MorphismProperty.isLocal` /
`ObjectProperty.isLocal` (`Localization/Bousfield`, `ObjectProperty/Local`) son la ortogonalidad
de un morfismo contra un *objeto* (precomponer es biyectivo), que sólo cubre el caso `p : X ⟶ ⊤`
cuando hay objeto terminal. Por eso se definen acá `ALoSumoUnLevantamiento` y
`LevantamientoUnico`. Tampoco está el resultado de transferencia a coálgebras.

## Decisiones de formalización

* **Orden de composición.** Diagramático (`≫`), como en el objetivo. La condición del informe
  `c_B ∘ ℓ = F(ℓ) ∘ c_A` (con sus letras: `ℓ : A → B`) es, para `ℓ : B.V ⟶ X.V`,
  `B.str ≫ F.map ℓ = ℓ ≫ X.str`: es el campo `Coalgebra.Hom.h` de Mathlib.
* **Nombres.** Los lados horizontales del cuadrado, `u` y `v` en el objetivo, se llaman `f` y
  `g` (como en T9 y en `CommSq f i p g` de Mathlib), para no confundirlos con el universo `u`.
* **Hipótesis de unicidad.** «`U i` tiene levantamientos a lo sumo únicos contra `F (U p)`» es
  `ALoSumoUnLevantamiento i.f (F.map p.f)`, literal del objetivo: dos morfismos
  `m m' : B.V ⟶ F.obj X.V` que coinciden después de precomponer con `i.f` y de poscomponer con
  `F.map p.f` son iguales. Se pide para todos los `m`, `m'`, no sólo para los dos que usa la
  prueba (`B.str ≫ F.map ℓ` y `ℓ ≫ X.str`).
* **Parte (1).** La hipótesis «el cuadrado conmuta en `Coalg(F)`» es un `CommSq f i p g`. La
  conclusión principal se escribe con la ecuación de compatibilidad, para que se lea sin
  desplegar nada. El «en particular» se escribe con `CommSq.HasLift` de Mathlib: el cuadrado
  tiene levantamiento si y sólo si lo tiene su imagen por el olvido,
  `sq.map (Coalgebra.forget F)`.
* **Partes (2) y (3).** «Levantamientos únicos (existencia y unicidad)» es `LevantamientoUnico`:
  para todo cuadrado conmutativo hay exactamente un levantamiento (`∃!`). La hipótesis se pide
  sobre *todos* los cuadrados de `i.f` contra `p.f` en `C`, no sólo sobre los que vienen de
  cuadrados de coálgebras: es la ortogonalidad `U i ⊥ U p` del objetivo. La conclusión es la
  misma noción en `Coalgebra F`.
* **Parte (3).** Con `F = 𝟭 C` no se pide `ALoSumoUnLevantamiento`: `(𝟭 C).map p.f` es `p.f`,
  y la unicidad contra `p.f` ya está en `LevantamientoUnico i.f p.f`.
* **Generalidad.** Todo se cuantifica sobre una categoría `C` cualquiera (universos `v`, `u`) y,
  en (1) y (2), sobre un endofuntor `F` cualquiera. No se fija `C = SSet` ni se piden horns: la
  aplicación a horns internos de nervios es Q13.2.
-/

namespace LeanGaia.LevantamientosUnicos

open CategoryTheory CategoryTheory.Endofunctor

universe v u

/-- `i : A ⟶ B` tiene **levantamientos a lo sumo únicos** contra `p : X ⟶ Y`: dos morfismos
`m m' : B ⟶ X` con `i ≫ m = i ≫ m'` y `m ≫ p = m' ≫ p` son iguales. Es decir, cada cuadrado
conmutativo de `i` contra `p` tiene a lo sumo un levantamiento (`m` y `m'` son dos levantamientos
del cuadrado de lados `i ≫ m` y `m ≫ p`).

Definición propia (objetivo Q13.1 de `hoja-de-ruta.toml`). No está en Mathlib:
`HasLiftingProperty` sólo pide existencia. -/
def ALoSumoUnLevantamiento {C : Type u} [Category.{v} C] {A B X Y : C}
    (i : A ⟶ B) (p : X ⟶ Y) : Prop :=
  ∀ m m' : B ⟶ X, i ≫ m = i ≫ m' → m ≫ p = m' ≫ p → m = m'

/-- `i : A ⟶ B` tiene **levantamientos únicos** contra `p : X ⟶ Y` (`i` es ortogonal a `p`,
`i ⊥ p`): para todo cuadrado conmutativo `s ≫ p = i ≫ t` hay exactamente un `ℓ : B ⟶ X` con
`i ≫ ℓ = s` y `ℓ ≫ p = t`. Equivale a `HasLiftingProperty i p` de Mathlib más
`ALoSumoUnLevantamiento i p`.

Definición propia (objetivo Q13.1 de `hoja-de-ruta.toml`). No está en Mathlib: `isLocal` es la
ortogonalidad de un morfismo contra un objeto, no contra otro morfismo. -/
def LevantamientoUnico {C : Type u} [Category.{v} C] {A B X Y : C}
    (i : A ⟶ B) (p : X ⟶ Y) : Prop :=
  ∀ (s : A ⟶ X) (t : B ⟶ Y), s ≫ p = i ≫ t → ∃! ℓ : B ⟶ X, i ≫ ℓ = s ∧ ℓ ≫ p = t

/-- **Q13.1. La unicidad hace compatible el levantamiento.**

Enunciado informal (objetivo Q13.1 de `hoja-de-ruta.toml`): sean `F : C ⥤ C` un endofuntor,
`U : Coalg(F) ⥤ C` el olvido y, en `Coalg(F)`, morfismos `i : A ⟶ B`, `p : X ⟶ Y` y un cuadrado
conmutativo `f : A ⟶ X`, `g : B ⟶ Y` con `f ≫ p = i ≫ g`. Supongamos que `U i` tiene
levantamientos *a lo sumo únicos* contra `F (U p)`: si `m m' : U B ⟶ F (U X)` cumplen
`U i ≫ m = U i ≫ m'` y `m ≫ F (U p) = m' ≫ F (U p)`, entonces `m = m'`.

1. Todo levantamiento subyacente `ℓ : U B ⟶ U X` (`U i ≫ ℓ = U f`, `ℓ ≫ U p = U g`) es un
   morfismo de coálgebras: `c_B ≫ F ℓ = ℓ ≫ c_X`. En particular el cuadrado tiene levantamiento
   en `Coalg(F)` si y sólo si su imagen por `U` lo tiene.
2. Si además `U i` tiene levantamientos únicos contra `U p` (existencia y unicidad), entonces
   todo cuadrado de `i` contra `p` en `Coalg(F)` tiene un único levantamiento de coálgebras.
3. Para `F = 𝟭 C` basta que `U i` tenga levantamientos únicos contra `U p`: la ortogonalidad en
   `C` implica la ortogonalidad en `Coalg(𝟭 C)`.

Fuente: «Reporte sobre GAIA», §5.5, que plantea la pregunta («¿Cuándo un filler de los conjuntos
simpliciales subyacentes se levanta a un filler que también preserve la estructura
coalgebraica?») y pide «condiciones sobre `F`, los morfismos y las coalgebras que garanticen
existencia, unicidad o computabilidad». La condición suficiente por unicidad y las tres partes
son reconstrucción propia; el informe no las afirma.

Formalización: para toda categoría `C`,

1. para todo `F`, todo cuadrado conmutativo `sq : CommSq f i p g` de `Coalgebra F` con
   `ALoSumoUnLevantamiento i.f (F.map p.f)`: todo `ℓ : B.V ⟶ X.V` con `i.f ≫ ℓ = f.f` y
   `ℓ ≫ p.f = g.f` cumple `B.str ≫ F.map ℓ = ℓ ≫ X.str`, y `sq.HasLift` equivale a
   `(sq.map (Coalgebra.forget F)).HasLift`;
2. para todo `F` y todos `i`, `p` de `Coalgebra F`, `ALoSumoUnLevantamiento i.f (F.map p.f)` y
   `LevantamientoUnico i.f p.f` implican `LevantamientoUnico i p`;
3. para todos `i`, `p` de `Coalgebra (𝟭 C)`, `LevantamientoUnico i.f p.f` implica
   `LevantamientoUnico i p`. -/
def UnicidadHaceCompatibleElLevantamiento : Prop :=
  ∀ (C : Type u) [Category.{v} C],
    -- 1. todo levantamiento subyacente es morfismo de coálgebras
    (∀ (F : C ⥤ C) (A B X Y : Coalgebra F) (i : A ⟶ B) (p : X ⟶ Y) (f : A ⟶ X) (g : B ⟶ Y)
        (sq : CommSq f i p g),
      ALoSumoUnLevantamiento i.f (F.map p.f) →
        (∀ ℓ : B.V ⟶ X.V, i.f ≫ ℓ = f.f → ℓ ≫ p.f = g.f → B.str ≫ F.map ℓ = ℓ ≫ X.str) ∧
        (sq.HasLift ↔ (sq.map (Coalgebra.forget F)).HasLift)) ∧
    -- 2. la ortogonalidad en `C` pasa a `Coalgebra F`
    (∀ (F : C ⥤ C) (A B X Y : Coalgebra F) (i : A ⟶ B) (p : X ⟶ Y),
      ALoSumoUnLevantamiento i.f (F.map p.f) → LevantamientoUnico i.f p.f →
        LevantamientoUnico i p) ∧
    -- 3. para `F = 𝟭 C` no hace falta la hipótesis sobre `F (U p)`
    (∀ (A B X Y : Coalgebra (𝟭 C)) (i : A ⟶ B) (p : X ⟶ Y),
      LevantamientoUnico i.f p.f → LevantamientoUnico i p)

end LeanGaia.LevantamientosUnicos
