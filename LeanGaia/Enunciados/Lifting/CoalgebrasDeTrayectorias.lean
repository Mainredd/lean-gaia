import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.LiftingProperties.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Countable

/-!
# Q13.3. Coálgebras de trayectorias: levantar sin obstrucción (enunciado)

Paso de la pregunta abierta P13 (`preguntas-abiertas.toml`): «¿Cuándo un filler de los
conjuntos simpliciales subyacentes se levanta a un filler que preserve la estructura
coalgebraica?».

## Fuente

«Reporte sobre GAIA» (documento de trabajo), §5.5 («Levantamientos compatibles con
coalgebras»): «El programa consiste en estudiar condiciones sobre `F`, los morfismos y las
coalgebras que garanticen existencia, unicidad o computabilidad de fillers compatibles. Aquí
aparecen posibles conexiones con sistemas de factorización débil, categorías de modelos y
estructuras de fibración. El agente debe investigar si estos resultados ya existen en la
teoría de coalgebras o en estructuras homotópicas sobre categorías de diagramas.»

El informe plantea el programa y no da ninguna condición. **Todo el enunciado es
reconstrucción propia**: la coálgebra *cofree* (colibre) del endofuntor identidad, que es el
objeto de trayectorias con el desplazamiento, y el transporte de propiedades de levantamiento
por la adjunción «olvido ⊣ trayectorias». Es una condición suficiente *sobre el destino*:
complementa a Q13.1 (condición de unicidad sobre los morfismos) y a T9
(`LeanGaia.Levantamiento.ObstruccionAlLevantamiento`, donde la obstrucción aparece con una
dinámica no libre en el destino).

## Qué hay en Mathlib

* `CategoryTheory.Endofunctor.Coalgebra F`, sus morfismos `Coalgebra.Hom` (campos `f`, `h`)
  y el olvido `Coalgebra.forget F` (ver T1, `LeanGaia.Coalgebras.CategoriaDeCoalgebras`).
* Productos: `Limits.HasProductsOfShape`, `∏ᶜ`, `Limits.Pi.π`, `Limits.Pi.lift`,
  `Limits.Pi.map`. El monoide `CategoryTheory.End X` de endomorfismos, con sus potencias.
* Levantamientos: `HasLiftingProperty`, y `Adjunction.hasLiftingProperty_iff` (una adjunción
  transporta la propiedad de levantamiento; es el paso de (1) a (2)).
* `SSet.KanComplex`, `SSet.KanComplex.hornFilling`, los cuernos `Λ[n, k]` (`SSet.horn`) con su
  inclusión `Λ[n, k].ι` y `Δ[n]` (`SSet.stdSimplex`).
* **No está** la coálgebra cofree de un endofuntor (Mathlib tiene `Comonad.cofree` para
  comónadas y `Endofunctor.Coalgebra` sin adjuntos a derecha del olvido); se define acá el
  caso `F = 𝟭 C`, que es el único que hace falta.

## Decisiones de formalización

* **Endofuntor.** `F = 𝟭 C`, como en T9 y Q13.1(3): una coálgebra es un objeto con un
  endomorfismo (un sistema dinámico de tiempo discreto, informe §5.2).
* **Productos.** Se pide `HasProductsOfShape ℕ C` (productos indexados por `ℕ`), no todos los
  límites: es la hipótesis del enunciado informal.
* **El funtor `R` es una definición, no un existencial.** `funtorDeTrayectorias C` se define
  en este archivo (con las tres verificaciones que exige `Functor`: que `∏ q` conmuta con el
  desplazamiento, y que respeta identidades y composición), igual que `comparacion` en T2.
  Así las partes (2) y (3) pueden nombrar `R(q)` y `R(Z)` sin transportes por igualdades de
  objetos, y otros objetivos pueden reutilizarlo. Lo que queda por probar es que es adjunto a
  derecha del olvido, con la biyección prescrita.
* **«Es lo mismo que».** La parte (1) pide una adjunción `Coalgebra.forget (𝟭 C) ⊣ R` cuya
  biyección `adj.homEquiv` manda `h : A ⟶ Z` al morfismo de coálgebras con subyacente
  `trayectoria A h` (de componente `n`-ésima `aⁿ ≫ h`). Eso fija la adjunción por completo
  (una adjunción queda determinada por su `homEquiv`), y de ahí salen que `trayectoria A h`
  es morfismo de coálgebras, que todo morfismo de coálgebras `A ⟶ R(Z)` es una trayectoria, la
  inversa `φ ↦ φ.f ≫ π₀` y la naturalidad.
* **Potencias.** `aⁿ` es la potencia en el monoide `End A.V` de Mathlib, escrita
  `End.asHom (End.of A.str ^ n)` (`End.of` y `End.asHom` son las abreviaturas de Mathlib para
  pasar entre `X ⟶ X` y `End X`; no cambian el morfismo). Como todos los factores son `a`,
  no depende de la convención de orden del producto de `End`: `a⁰ = 𝟙` y
  `aⁿ⁺¹ = a ≫ aⁿ = aⁿ ≫ a`.
* **Parte (3), `n ≥ 1`.** El enunciado informal dice «para todo horn `Λⁿₖ ⊆ Δⁿ`». Se
  formaliza para `Λ[n + 1, k]`, `k : Fin (n + 2)` (todos los cuernos de dimensión positiva,
  internos y externos), que es la convención habitual y la de `SSet.KanComplex.hornFilling`.
  Para `n = 0` sería **falso**: en Mathlib `Λ[0, 0]` es el subcomplejo vacío de `Δ[0]`, el
  conjunto simplicial vacío es un complejo de Kan (los cuernos `Λ[n + 1, k]` no son vacíos) y
  no hay morfismo `Δ[0] ⟶ ∏ ∅`.
* **Parte (3), problema de extensión.** Como en el enunciado informal, es un problema de
  extensión (el lado derecho del cuadrado es `R(Z) ⟶ R(⊤)`, y `R(⊤)` es terminal), escrito
  de forma explícita: existe `g` con `i ≫ g = f`. La versión relativa (contra `R(q)` con `q`
  una fibración de Kan) es la parte (2) aplicada a `q`.
* **Universos.** (1) y (2) valen para cualquier `C : Type u` con `Category.{v} C`; (3) para
  `SSet.{w}`, con `w` independiente.
-/

namespace LeanGaia.Trayectorias

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits Simplicial

universe w v u

section Definiciones

variable {C : Type u} [Category.{v} C] [HasProductsOfShape ℕ C]

/-- El desplazamiento `(z₀, z₁, z₂, …) ↦ (z₁, z₂, z₃, …)` del objeto de trayectorias
`∏_{n : ℕ} Z`: el morfismo cuya componente `n`-ésima es la proyección `n + 1`.

Definición propia (Mathlib no la trae); usa `Limits.Pi.lift` y `Limits.Pi.π`. -/
noncomputable def desplazamiento (Z : C) : (∏ᶜ fun _ : ℕ => Z) ⟶ ∏ᶜ fun _ : ℕ => Z :=
  Pi.lift fun n => Pi.π (fun _ : ℕ => Z) (n + 1)

/-- La coálgebra de trayectorias `R(Z) = (∏_{n : ℕ} Z, desplazamiento)` del endofuntor
identidad: el sistema dinámico cuyos estados son las sucesiones en `Z` y cuya dinámica olvida
el primer término.

Definición propia: es la coálgebra cofree de `𝟭 C` sobre `Z`, que Mathlib no tiene (la parte
(1) de `CoalgebrasDeTrayectorias` es su propiedad universal). -/
noncomputable def coalgebraDeTrayectorias (Z : C) : Coalgebra (𝟭 C) where
  V := ∏ᶜ fun _ : ℕ => Z
  str := desplazamiento Z

/-- La trayectoria de `h : A ⟶ Z` a lo largo de la dinámica `a` de la coálgebra `(A, a)`: el
morfismo `A ⟶ ∏_{n : ℕ} Z` cuya componente `n`-ésima es `aⁿ ≫ h` (sobre elementos,
`x ↦ (h x, h (a x), h (a (a x)), …)`). La potencia es la del monoide `End A.V` de Mathlib
(`End.of` y `End.asHom` sólo cambian el tipo `A.V ⟶ A.V` por `End A.V` y de vuelta).

Definición propia. -/
noncomputable def trayectoria (A : Coalgebra (𝟭 C)) {Z : C} (h : A.V ⟶ Z) :
    A.V ⟶ ∏ᶜ fun _ : ℕ => Z :=
  Pi.lift fun n => End.asHom (End.of A.str ^ n) ≫ h

variable (C) in
/-- El funtor de trayectorias `R : C ⥤ Coalg(𝟭 C)`: manda `Z` a `coalgebraDeTrayectorias Z` y
`q : Z ⟶ W` al morfismo de coálgebras con subyacente `∏ q` (`Limits.Pi.map`, aplicar `q`
término a término), que conmuta con el desplazamiento.

Definición propia (Mathlib no tiene el adjunto a derecha de `Coalgebra.forget`). Las tres
obligaciones de `Functor` se verifican acá porque son parte de la definición; que `R` sea
adjunto a derecha del olvido es el contenido de `CoalgebrasDeTrayectorias`. -/
noncomputable def funtorDeTrayectorias : C ⥤ Coalgebra (𝟭 C) where
  obj Z := coalgebraDeTrayectorias Z
  map q :=
    { f := Limits.Pi.map fun _ => q
      h := by
        apply Limits.Pi.hom_ext
        intro n
        simp [coalgebraDeTrayectorias, desplazamiento, Limits.Pi.lift_π,
          Limits.Pi.lift_π_assoc] }
  map_id Z := by
    ext
    simp [coalgebraDeTrayectorias]
  map_comp p q := by
    ext
    simp [coalgebraDeTrayectorias, Limits.Pi.map_comp_map]

end Definiciones

/-- **Q13.3. Coálgebras de trayectorias: levantar sin obstrucción.**

Enunciado informal (reconstrucción propia a partir del programa del informe, §5.5: condiciones
que garanticen fillers compatibles con la dinámica; conexión con sistemas de factorización).
Sea `C` una categoría con productos indexados por `ℕ` y `F = 𝟭 C`, de modo que una coálgebra
`(A, a)` es un objeto con un endomorfismo. Sea `R(Z) = (∏_{n : ℕ} Z, desplazamiento)` la
coálgebra de trayectorias (`coalgebraDeTrayectorias`) y `R` el funtor de trayectorias
(`funtorDeTrayectorias`).

1. **Adjunción.** `R` es adjunto a derecha del olvido `U = Coalgebra.forget (𝟭 C)`: hay una
   adjunción `U ⊣ R` cuya biyección manda cada `h : A ⟶ Z` de `C` al morfismo de coálgebras
   `(A, a) ⟶ R(Z)` con subyacente la trayectoria `trayectoria (A, a) h`, de componente
   `n`-ésima `aⁿ ≫ h`. Es decir: un morfismo de coálgebras `(A, a) ⟶ R(Z)` es lo mismo que
   un morfismo `A ⟶ Z`.
2. **Levantamientos.** Para todo morfismo de coálgebras `i : A ⟶ B` y todo `q : Z ⟶ W` de
   `C`, `i` tiene la propiedad de levantamiento a izquierda contra `R(q)` en `Coalg(𝟭 C)` si
   y sólo si el morfismo subyacente `U i` la tiene contra `q` en `C`.
3. **Cuernos en `SSet`.** Si `Z` es un complejo de Kan, para todo cuerno `Λ[n + 1, k]` de
   `Δ[n + 1]` (interno o externo) y dinámicas `a` sobre `Λ[n + 1, k]` y `b` sobre `Δ[n + 1]`
   que hacen de la inclusión un morfismo de coálgebras `i` (`a ≫ ι = ι ≫ b`), todo morfismo
   de coálgebras `f : (Λ[n + 1, k], a) ⟶ R(Z)` se extiende a un morfismo de coálgebras
   `g : (Δ[n + 1], b) ⟶ R(Z)`, `i ≫ g = f`.

Interpretación: si el destino es un espacio de trayectorias libre, la dinámica no agrega
restricciones al problema de levantamiento; las obstrucciones (T9, Q13.2) vienen de una
dinámica no libre en el destino.

Diferencias con el enunciado informal del issue: en (3) los cuernos son los de dimensión
positiva (`Λ[n + 1, k]`); para `Λ[0, 0]`, que en Mathlib es vacío, la afirmación es falsa con
`Z` vacío. El resto es literal. Nada de esto está afirmado en el informe, que sólo plantea el
programa. -/
def CoalgebrasDeTrayectorias : Prop :=
  (∀ (C : Type u) [Category.{v} C] [HasProductsOfShape ℕ C],
    (∃ adj : Coalgebra.forget (𝟭 C) ⊣ funtorDeTrayectorias C,
      ∀ (A : Coalgebra (𝟭 C)) (Z : C) (h : A.V ⟶ Z),
        (adj.homEquiv A Z h).f = trayectoria A h) ∧
    (∀ ⦃A B : Coalgebra (𝟭 C)⦄ (i : A ⟶ B) ⦃Z W : C⦄ (q : Z ⟶ W),
      HasLiftingProperty i ((funtorDeTrayectorias C).map q) ↔ HasLiftingProperty i.f q)) ∧
  (∀ (Z : SSet.{w}) [SSet.KanComplex Z] (n : ℕ) (k : Fin (n + 2))
      (a : (Λ[n + 1, k] : SSet.{w}) ⟶ (Λ[n + 1, k] : SSet.{w}))
      (b : (Δ[n + 1] : SSet.{w}) ⟶ Δ[n + 1])
      (hab : a ≫ Λ[n + 1, k].ι = Λ[n + 1, k].ι ≫ b)
      (f : (⟨Λ[n + 1, k], a⟩ : Coalgebra (𝟭 SSet.{w})) ⟶ coalgebraDeTrayectorias Z),
      let i : (⟨Λ[n + 1, k], a⟩ : Coalgebra (𝟭 SSet.{w})) ⟶ ⟨Δ[n + 1], b⟩ :=
        ⟨Λ[n + 1, k].ι, hab⟩
      ∃ g : (⟨Δ[n + 1], b⟩ : Coalgebra (𝟭 SSet.{w})) ⟶ coalgebraDeTrayectorias Z, i ≫ g = f)

end LeanGaia.Trayectorias
