import Mathlib.CategoryTheory.Endofunctor.Algebra

/-!
# T1. Categoría de sistemas dinámicos (enunciado)

Fuente: «Reporte sobre GAIA» (documento de trabajo), §7, T1: «Dados un endofuntor
`F : C → C` y sus coalgebras, formalizar los morfismos compatibles con la dinámica y
verificar su composición. Prioridad: reutilizar infraestructura existente.» La condición
de compatibilidad es la de §5.2 del mismo informe: un morfismo `f : X → Y` entre
coálgebras `c : X → F X` y `d : Y → F Y` es compatible si `F f ∘ c = d ∘ f`.

Mathlib ya trae la categoría: `CategoryTheory.Endofunctor.Coalgebra F`, con morfismos
`Coalgebra.Hom` (un morfismo subyacente `f` más la condición `h`) y el funtor de olvido
`Coalgebra.forget F`. Siguiendo la prioridad del informe no se define nada nuevo; el
enunciado fija qué hay que verificar sobre esa infraestructura.
-/

namespace LeanGaia.Coalgebras

open CategoryTheory CategoryTheory.Endofunctor

universe v u

/-- **T1. Categoría de sistemas dinámicos.**

Enunciado informal (informe, §7 T1, con la condición de §5.2): sea `F : C ⥤ C` un
endofuntor. Un morfismo `f : X ⟶ Y` entre coálgebras `(X, c)` y `(Y, d)` es *compatible
con la dinámica* si `c ≫ F.map f = f ≫ d` (en notación del informe, `F f ∘ c = d ∘ f`).
Entonces:

1. la identidad de cada coálgebra es compatible;
2. la composición de dos morfismos compatibles es compatible;
3. los morfismos de la categoría `Coalgebra F` de Mathlib corresponden exactamente a
   los morfismos compatibles: un morfismo de `C` es compatible si y sólo si es el
   subyacente de un único morfismo de coálgebras;
4. la identidad y la composición de `Coalgebra F` son las de `C` sobre los morfismos
   subyacentes.

Los puntos 1 y 2 son lo que pide el informe («verificar su composición»). Los puntos 3
y 4 son reconstrucción propia: atan esa verificación a la categoría `Coalgebra F` de
Mathlib (cuyos axiomas de categoría vienen con la instancia `Category`), para que los
objetivos siguientes (T2, T5, T9) puedan usarla sabiendo que sus morfismos son los del
informe. -/
def CategoriaDeCoalgebras : Prop :=
  ∀ (C : Type u) [Category.{v} C] (F : C ⥤ C),
    (∀ V : Coalgebra F, V.str ≫ F.map (𝟙 V.V) = 𝟙 V.V ≫ V.str) ∧
    (∀ (V₀ V₁ V₂ : Coalgebra F) (f : V₀.V ⟶ V₁.V) (g : V₁.V ⟶ V₂.V),
      V₀.str ≫ F.map f = f ≫ V₁.str → V₁.str ≫ F.map g = g ≫ V₂.str →
        V₀.str ≫ F.map (f ≫ g) = (f ≫ g) ≫ V₂.str) ∧
    (∀ (V₀ V₁ : Coalgebra F) (f : V₀.V ⟶ V₁.V),
      V₀.str ≫ F.map f = f ≫ V₁.str ↔ ∃! φ : V₀ ⟶ V₁, Coalgebra.Hom.f φ = f) ∧
    (∀ V : Coalgebra F, Coalgebra.Hom.f (𝟙 V) = 𝟙 V.V) ∧
    (∀ (V₀ V₁ V₂ : Coalgebra F) (φ : V₀ ⟶ V₁) (ψ : V₁ ⟶ V₂),
      Coalgebra.Hom.f (φ ≫ ψ) = Coalgebra.Hom.f φ ≫ Coalgebra.Hom.f ψ)

end LeanGaia.Coalgebras
