import Mathlib.AlgebraicTopology.SimplicialSet.Basic
import Mathlib.CategoryTheory.Elements
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.Functor.KanExtension.Pointwise
import Mathlib.CategoryTheory.Limits.Shapes.Products

/-!
# Q6.2. De una coálgebra por símplice a una por grado (enunciado)

Paso de la pregunta abierta P6 («Reporte sobre GAIA», §5.3: «¿Bajo qué condiciones se
relacionan ambas construcciones?» y la tabla «una coalgebra por grado / una coalgebra por
símplice»). El informe compara dos maneras de poner coálgebras sobre un conjunto
simplicial `X`: un objeto simplicial en `Coalg(F)` (una coálgebra por grado `n`) y un
diagrama `M : (Δ/X)ᵒᵖ → Coalg(F)` (una coálgebra por símplice `σ ∈ X_n`). Este paso da
el puente en un sentido: de un diagrama por símplice se pasa a un objeto simplicial por
extensión de Kan izquierda a lo largo de la proyección `π : ∫X → Δᵒᵖ`, y esa extensión
suma, en cada grado, las coálgebras de los símplices de ese grado.

El informe plantea la pregunta, no este resultado: el enunciado es reconstrucción propia.
`π` es una opfibración discreta, y la extensión de Kan izquierda a lo largo de una
opfibración discreta se calcula como suma sobre las fibras (Mac Lane, *Categories for the
Working Mathematician*, X.3); los coproductos de coálgebras se calculan en la base
(Q6.1, `LeanGaia.Coalgebras.ColimitesDeCoalgebras`).

Lo que se usa de Mathlib: `SSet` (que es `SimplexCategoryᵒᵖ ⥤ Type w`), su categoría de
elementos `X.Elements` con la proyección `CategoryOfElements.π X : X.Elements ⥤
SimplexCategoryᵒᵖ`, `Endofunctor.Coalgebra F`, `Functor.HasPointwiseLeftKanExtension`,
`Functor.IsLeftKanExtension`, `Functor.whiskeringLeft` (la restricción `π^*`), `Adjunction`,
`Functor.IsEquivalence` y `Cofan.mk`. No hace falta ninguna definición nueva.
-/

namespace LeanGaia.Coalgebras

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits

universe w v u

/-- **Q6.2. De una coálgebra por símplice a una por grado.**

Enunciado informal: sean `C` una categoría, `F : C ⥤ C` un endofuntor y `X` un conjunto
simplicial, con `π : ∫X → Δᵒᵖ` la proyección desde su categoría de elementos (objetos:
pares `([n], σ)` con `σ ∈ X_n`; es `(Δ/X)ᵒᵖ`, así que los diagramas
`M : (Δ/X)ᵒᵖ → Coalg(F)` del informe son funtores `∫X ⥤ Coalg(F)`). Sea `π^*` la
restricción `S ↦ π ⋙ S`, de objetos simpliciales en `Coalg(F)` a diagramas
`∫X ⥤ Coalg(F)`.

1. Si `C` tiene coproductos indexados por cada `X_n`, todo `M : ∫X ⥤ Coalg(F)` tiene
   extensión de Kan izquierda puntual a lo largo de `π`; y para *toda* extensión de Kan
   izquierda `(G, α : M ⟶ π ⋙ G)` de `M` (en particular para `Lan_π M`), en cada grado `n`
   los morfismos `α_(n,σ) : M(n, σ) → G_n`, con `σ ∈ X_n`, forman un coproducto en
   `Coalg(F)`: `G_n ≅ ∐_{σ ∈ X_n} M(n, σ)`.
2. Con la misma hipótesis, `Lan_π` es adjunto a izquierda de `π^*`: hay un funtor `L` con
   una adjunción `L ⊣ π^*` cuya unidad en cada `M` es una extensión de Kan izquierda de
   `M` a lo largo de `π`.
3. Si `X` es terminal (cada `X_n` tiene exactamente un elemento: `X = Δ⁰`), `π^*` es una
   equivalencia de categorías, sin ninguna hipótesis sobre `C`: una coálgebra por grado es
   lo mismo que una coálgebra por símplice de `Δ⁰`.

Fuente: informe §5.3 (pregunta P6). Reconstrucción propia (ver el docstring del módulo).

Decisiones de formalización:
* `X : SSet.{w}` y la categoría de elementos de Mathlib, `X.Elements`, con
  `CategoryOfElements.π X`; los objetos de `X.Elements` son pares `⟨n, σ⟩` con
  `n : SimplexCategoryᵒᵖ` y `σ : X.obj n`, así que `π` cae en `Δᵒᵖ` y no hace falta pasar
  por `(Δ/X)ᵒᵖ`.
* La hipótesis «coproductos indexados por los `X_n`» es
  `HasColimitsOfShape (Discrete (X.obj n)) C` para cada `n`.
* En el punto 1 la suma se afirma para cualquier extensión de Kan izquierda, no sólo para
  una elegida: es más fuerte que hablar de `Functor.leftKanExtension` y no depende de
  instancias.
* En el punto 2 se pide, además de la adjunción, que su unidad sea de Kan: eso dice que el
  adjunto a izquierda es `Lan_π` y no un funtor cualquiera.
* «`X` terminal» se lee como `∀ n, Nonempty (Unique (X.obj n))`, la lectura del
  paréntesis del informe; es equivalente a `IsTerminal X` en `SSet`. -/
def CoalgebraPorGrado : Prop :=
  ∀ (C : Type u) [Category.{v} C] (F : C ⥤ C),
    (∀ X : SSet.{w}, (∀ n : SimplexCategoryᵒᵖ, HasColimitsOfShape (Discrete (X.obj n)) C) →
      (∀ M : X.Elements ⥤ Coalgebra F,
        (CategoryOfElements.π X).HasPointwiseLeftKanExtension M ∧
        ∀ (G : SimplexCategoryᵒᵖ ⥤ Coalgebra F) (α : M ⟶ CategoryOfElements.π X ⋙ G),
          G.IsLeftKanExtension α →
          ∀ n : SimplexCategoryᵒᵖ,
            Nonempty (IsColimit
              (Cofan.mk (G.obj n) fun σ : X.obj n => α.app ⟨n, σ⟩))) ∧
      ∃ (L : (X.Elements ⥤ Coalgebra F) ⥤ (SimplexCategoryᵒᵖ ⥤ Coalgebra F))
        (adj : L ⊣ (Functor.whiskeringLeft X.Elements SimplexCategoryᵒᵖ (Coalgebra F)).obj
          (CategoryOfElements.π X)),
        ∀ M : X.Elements ⥤ Coalgebra F, (L.obj M).IsLeftKanExtension (adj.unit.app M)) ∧
    ∀ X : SSet.{w}, (∀ n : SimplexCategoryᵒᵖ, Nonempty (Unique (X.obj n))) →
      ((Functor.whiskeringLeft X.Elements SimplexCategoryᵒᵖ (Coalgebra F)).obj
        (CategoryOfElements.π X)).IsEquivalence

end LeanGaia.Coalgebras
