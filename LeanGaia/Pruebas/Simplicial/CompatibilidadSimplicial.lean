import LeanGaia.Enunciados.Simplicial.CompatibilidadSimplicial
import Mathlib.AlgebraicTopology.SimplexCategory.MorphismProperty

/-!
# T2. Compatibilidad simplicial–coalgebraica (prueba)

Punto 1: `comparacion F` es plena, fiel y esencialmente sobreyectiva. Un morfismo entre las
imágenes es una transformación natural subyacente compatible con las dinámicas, que se
levanta grado por grado a morfismos de coálgebras; un objeto `(V, str)` es la imagen
(salvo isomorfismo identidad) del objeto simplicial en `Coalg(F)` que en grado `X` tiene la
coálgebra `str.app X`.

Punto 2: los morfismos `g` de `Δ` para los que `c` conmuta con `S.map g.op` forman una
propiedad de morfismos multiplicativa (identidades y composiciones); si contiene caras y
degeneraciones, es todo por `SimplexCategory.morphismProperty_eq_top` de Mathlib.
-/

namespace LeanGaia.Simplicial

open CategoryTheory CategoryTheory.Endofunctor Opposite

universe v u

variable {C : Type u} [Category.{v} C]

/-- Inverso en objetos: la dinámica `str` se reparte en una coálgebra por grado. -/
@[simps]
private def levantar {F : C ⥤ C} (V : SimplicialConDinamica F) :
    SimplicialObject (Coalgebra F) where
  obj X := ⟨V.V.obj X, V.str.app X⟩
  map f := ⟨V.V.map f, (V.str.naturality f).symm⟩
  map_id X := Coalgebra.Hom.ext (V.V.map_id X)
  map_comp f g := Coalgebra.Hom.ext (V.V.map_comp f g)

private instance comparacion_full (F : C ⥤ C) : (comparacion F).Full where
  map_surjective φ :=
    ⟨{ app := fun X => ⟨φ.f.app X, congrArg (fun t => NatTrans.app t X) φ.h⟩
       naturality := fun _ _ f => Coalgebra.Hom.ext (φ.f.naturality f) },
     rfl⟩

private instance comparacion_faithful (F : C ⥤ C) : (comparacion F).Faithful where
  map_injective {_ _} α β h := by
    ext X : 2
    exact congrArg (fun t => NatTrans.app (Coalgebra.Hom.f t) X) h

private instance comparacion_essSurj (F : C ⥤ C) : (comparacion F).EssSurj where
  mem_essImage V := ⟨levantar V, ⟨Coalgebra.isoMk (V₀ := (comparacion F).obj (levantar V)) (V₁ := V)
    (Iso.refl V.V) (by
      erw [Iso.refl_hom, CategoryTheory.Functor.map_id, Category.comp_id, Category.id_comp]; rfl)⟩⟩

private lemma compatibles_de_caras_y_degeneraciones {F : C ⥤ C} (S : SimplicialObject C)
    (c : ∀ X : SimplexCategoryᵒᵖ, S.obj X ⟶ F.obj (S.obj X))
    (hδ : ∀ (n : ℕ) (i : Fin (n + 2)),
      S.δ i ≫ c (op (SimplexCategory.mk n)) =
        c (op (SimplexCategory.mk (n + 1))) ≫ F.map (S.δ i))
    (hσ : ∀ (n : ℕ) (i : Fin (n + 1)),
      S.σ i ≫ c (op (SimplexCategory.mk (n + 1))) =
        c (op (SimplexCategory.mk n)) ≫ F.map (S.σ i))
    (X Y : SimplexCategoryᵒᵖ) (f : X ⟶ Y) :
    S.map f ≫ c Y = c X ≫ F.map (S.map f) := by
  let W : MorphismProperty SimplexCategory :=
    fun a b g => S.map g.op ≫ c (op a) = c (op b) ≫ F.map (S.map g.op)
  have : W.IsMultiplicative :=
    { id_mem := fun a => by simp [W]
      comp_mem := fun {a b d} g h hg hh => by
        simp only [W, op_comp, Functor.map_comp, Category.assoc] at hg hh ⊢
        rw [hg, reassoc_of% hh] }
  have hW : W = ⊤ := SimplexCategory.morphismProperty_eq_top W
    (fun {n} i => hδ n i) (fun {n} i => hσ n i)
  have h : W f.unop := by rw [hW]; trivial
  simpa [W] using h

theorem compatibilidadSimplicialCoalgebraica :
    CompatibilidadSimplicialCoalgebraica.{v, u} := by
  intro C _ F
  refine ⟨{ }, fun S c => ⟨fun h => ⟨fun n i => h _ _ _, fun n i => h _ _ _⟩, ?_⟩⟩
  rintro ⟨hδ, hσ⟩
  exact compatibles_de_caras_y_degeneraciones S c hδ hσ

end LeanGaia.Simplicial
