import Mathlib.AlgebraicTopology.SimplicialObject.Basic
import Mathlib.CategoryTheory.Endofunctor.Algebra

/-!
# T2. Compatibilidad simplicial–coalgebraica (enunciado)

Fuente: «Reporte sobre GAIA» (documento de trabajo), §7, T2: «Demostrar la correspondencia
entre: objetos simpliciales en `Coalg(F)`; objetos simpliciales `S` de `C` equipados con una
transformación natural `c : S ⟹ F ∘ S`. En particular, verificar que la naturalidad respecto
de caras y degeneraciones equivale a la compatibilidad con todos los morfismos de la
categoría simplicial. Prioridad: muy alta.» La motivación está en §5.2 del mismo informe: un
objeto simplicial `S : Δᵒᵖ ⟶ Coalg(F)` tiene en cada grado una coálgebra `cₙ : Sₙ ⟶ F(Sₙ)`,
y que las caras y degeneraciones sean morfismos de coálgebras es
`cₙ₋₁ ∘ dᵢ = F(dᵢ) ∘ cₙ` y `cₙ₊₁ ∘ sᵢ = F(sᵢ) ∘ cₙ` («restringir y evolucionar deben
conmutar»).

Qué hay en Mathlib (relevado para este enunciado): `SimplicialObject C` (funtores
`SimplexCategoryᵒᵖ ⥤ C`) con sus caras `SimplicialObject.δ` y degeneraciones
`SimplicialObject.σ`; `SimplicialObject.whiskering`, que compone un objeto simplicial con un
funtor `F`; la categoría `Endofunctor.Coalgebra F` con su olvido (ver T1,
`LeanGaia.Coalgebras.CategoriaDeCoalgebras`). La correspondencia no está.

Decisiones de formalización (reconstrucción propia, no del informe):

* «Objetos simpliciales `S` de `C` equipados con una transformación natural
  `c : S ⟹ F ∘ S`» se toma como la categoría `SimplicialConDinamica F`: las coálgebras del
  endofuntor `S ↦ S ⋙ F` de `SimplicialObject C`. Sus objetos son exactamente pares
  `(S, c)` con `c : S ⟶ S ⋙ F` natural; sus morfismos, las transformaciones naturales
  `S ⟶ S'` compatibles con `c` y `c'`. El informe no dice cuáles son los morfismos de este
  lado; ésta es la elección que hace de la correspondencia una equivalencia de categorías y
  no sólo una biyección de objetos.
* «Correspondencia» se lee como: el funtor de comparación evidente
  `comparacion F : SimplicialObject (Coalg F) ⥤ SimplicialConDinamica F`, que manda `S` a su
  objeto simplicial subyacente con las estructuras de coálgebra `cₙ` de cada grado como
  componentes, es una equivalencia de categorías (`Functor.IsEquivalence`). Se fija el funtor
  explícitamente para que el enunciado diga *cuál* es la correspondencia, y no sólo que las
  dos categorías son equivalentes.
* «La naturalidad respecto de caras y degeneraciones equivale a la compatibilidad con todos
  los morfismos de la categoría simplicial» se escribe para un objeto simplicial `S` de `C`
  y una familia cualquiera de morfismos `c_X : S_X ⟶ F(S_X)` (sin suponer naturalidad):
  la familia conmuta con `S.map f` para todo morfismo `f` de `Δᵒᵖ` si y sólo si conmuta con
  todas las caras `δᵢ : S_{n+1} ⟶ S_n` y todas las degeneraciones `σᵢ : S_n ⟶ S_{n+1}`.
  Con la convención de composición de Mathlib (`≫` en orden diagramático), la condición de
  §5.2 `cₙ ∘ dᵢ = F(dᵢ) ∘ cₙ₊₁` se escribe `S.δ i ≫ c ⦋n⦌ = c ⦋n+1⦌ ≫ F.map (S.δ i)`.
-/

namespace LeanGaia.Simplicial

open CategoryTheory CategoryTheory.Endofunctor Opposite

universe v u

variable {C : Type u} [Category.{v} C]

/-- Objetos simpliciales de `C` con una dinámica natural: las coálgebras del endofuntor
`S ↦ S ⋙ F` de `SimplicialObject C`. Un objeto es un par `(V, str)` con `V` un objeto
simplicial de `C` y `str : V ⟶ V ⋙ F` una transformación natural (el «`c : S ⟹ F ∘ S`» del
informe, §7 T2); un morfismo es una transformación natural compatible con las `str`.

Definición propia: Mathlib no le da nombre. Es una abreviatura de
`Coalgebra ((SimplicialObject.whiskering C C).obj F)`, sin estructura nueva. -/
abbrev SimplicialConDinamica (F : C ⥤ C) : Type _ :=
  Coalgebra ((SimplicialObject.whiskering C C).obj F)

/-- El funtor de comparación de la correspondencia de T2 (informe, §7 T2; construcción
propia, no está en Mathlib): un objeto simplicial `S` en `Coalg(F)` va al objeto simplicial
subyacente `S ⋙ forget F` de `C`, con la transformación natural cuyas componentes son las
estructuras de coálgebra `(S.obj X).str` de cada grado (la naturalidad es exactamente que
los `S.map f` sean morfismos de coálgebras). Un morfismo `α : S ⟶ S'` va a la
transformación natural subyacente. -/
def comparacion (F : C ⥤ C) : SimplicialObject (Coalgebra F) ⥤ SimplicialConDinamica F where
  obj S :=
    { V := S ⋙ Coalgebra.forget F
      str :=
        { app := fun X => (S.obj X).str
          naturality := fun _ _ f => ((S.map f).h).symm } }
  map α :=
    { f := Functor.whiskerRight α (Coalgebra.forget F)
      h := by
        ext X
        exact (α.app X).h }

/-- **T2. Compatibilidad simplicial–coalgebraica.**

Enunciado informal (informe, §7 T2): sea `F : C ⥤ C` un endofuntor.

1. Los objetos simpliciales en `Coalg(F)` corresponden a los objetos simpliciales `S` de `C`
   equipados con una transformación natural `c : S ⟹ F ∘ S`: el funtor de comparación
   `comparacion F` (que olvida la dinámica grado por grado y la guarda como transformación
   natural) es una equivalencia de categorías.
2. Para un objeto simplicial `S` de `C` y una familia de morfismos `c_X : S_X ⟶ F(S_X)`, la
   familia es compatible con todos los morfismos de `Δ` (`S.map f ≫ c_Y = c_X ≫ F(S.map f)`
   para todo `f : X ⟶ Y` en `Δᵒᵖ`) si y sólo si es compatible con todas las caras y todas las
   degeneraciones.

Diferencias con la fuente: el punto 1 fija los morfismos del segundo lado (transformaciones
naturales compatibles con `c`) y pide una equivalencia de categorías por un funtor
explícito; el informe sólo dice «correspondencia». El punto 2 es literalmente lo que pide el
informe («en particular»). -/
def CompatibilidadSimplicialCoalgebraica : Prop :=
  ∀ (C : Type u) [Category.{v} C] (F : C ⥤ C),
    (comparacion F).IsEquivalence ∧
    ∀ (S : SimplicialObject C) (c : ∀ X : SimplexCategoryᵒᵖ, S.obj X ⟶ F.obj (S.obj X)),
      (∀ (X Y : SimplexCategoryᵒᵖ) (f : X ⟶ Y), S.map f ≫ c Y = c X ≫ F.map (S.map f)) ↔
        ((∀ (n : ℕ) (i : Fin (n + 2)),
            S.δ i ≫ c (op (SimplexCategory.mk n)) =
              c (op (SimplexCategory.mk (n + 1))) ≫ F.map (S.δ i)) ∧
          (∀ (n : ℕ) (i : Fin (n + 1)),
            S.σ i ≫ c (op (SimplexCategory.mk (n + 1))) =
              c (op (SimplexCategory.mk n)) ≫ F.map (S.σ i)))

end LeanGaia.Simplicial
