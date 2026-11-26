import LeanGaia.Enunciados.Simplicial.CoalgebraPorGrado
import LeanGaia.Pruebas.Foundations.ColimitesCoalgebras
import Mathlib.CategoryTheory.Functor.KanExtension.Adjunction
import Mathlib.CategoryTheory.Limits.Final
import Mathlib.CategoryTheory.Limits.IsConnected

/-!
# Q6.2. De una coálgebra por símplice a una por grado (prueba)

La clave es que la fibra de `π` sobre `n` es final en `CostructuredArrow π n`: el funtor
`incl : Discrete (X_n) ⥤ CostructuredArrow π n`, `σ ↦ ((n, σ), 𝟙)`, es final porque cada
objeto `((m, τ), f)` tiene un único morfismo hacia la fibra, que cae en
`((n, X(f) τ), 𝟙)` (`π` es una opfibración discreta).

1. El colímite que define la extensión puntual en `n` se reduce, por finalidad
   (`Functor.Final.hasColimit_of_comp`), a un coproducto indexado por `X_n` en
   `Coalgebra F`, que existe por Q6.1 (`colimitesDeCoalgebras`). Toda extensión de Kan
   izquierda es entonces puntual (`isPointwiseLeftKanExtensionOfIsLeftKanExtension`), y
   su cocono en `n` restringido a la fibra (`Functor.Final.isColimitWhiskerEquiv`) es el
   cofan del enunciado.
2. `Functor.lanAdjunction`, cuya unidad es `lanUnit` (`Functor.lanAdjunction_unit`).
3. Si cada `X_n` es un punto, `π` es plena, fiel y esencialmente sobreyectiva, y la
   restricción a lo largo de una equivalencia es una equivalencia.
-/
namespace LeanGaia.Coalgebras

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits

universe w v u

variable (X : SSet.{w}) (n : SimplexCategoryᵒᵖ)

/-- La fibra de `π` sobre `n`, como subcategoría discreta de `CostructuredArrow π n`. -/
private noncomputable def incl :
    Discrete (X.obj n) ⥤ CostructuredArrow (CategoryOfElements.π X) n :=
  Discrete.functor fun σ =>
    CostructuredArrow.mk (Y := X.elementsMk n σ)
      (𝟙 n : (CategoryOfElements.π X).obj (X.elementsMk n σ) ⟶ n)

variable {X n}

private lemma hom_incl_subsingleton (d : CostructuredArrow (CategoryOfElements.π X) n)
    (σ : X.obj n) : Subsingleton (d ⟶ (incl X n).obj ⟨σ⟩) := by
  constructor
  intro f g
  apply CostructuredArrow.hom_ext
  apply CategoryOfElements.ext
  have hf := CostructuredArrow.w f
  have hg := CostructuredArrow.w g
  simp [incl] at hf hg
  exact hf.trans hg.symm

private lemma right_eq (d : CostructuredArrow (CategoryOfElements.π X) n)
    (y : StructuredArrow d (incl X n)) : y.right.as = X.map d.hom d.left.2 := by
  have h1 := y.hom.left.2
  have h2 := CostructuredArrow.w y.hom
  simp [incl] at h2
  rw [← h2]
  exact h1.symm

private instance : (incl X n).Final := by
  constructor
  intro d
  let x : StructuredArrow d (incl X n) :=
    StructuredArrow.mk (Y := ⟨X.map d.hom d.left.2⟩)
      (CostructuredArrow.homMk (CategoryOfElements.homMk _ _ d.hom rfl) (by simp [incl]))
  have ht : IsTerminal x := IsTerminal.ofUniqueHom
    (fun y => StructuredArrow.homMk (Discrete.eqToHom (right_eq d y))
      (by exact (hom_incl_subsingleton d x.right.as).elim _ _))
    (fun y m => by
      apply StructuredArrow.ext
      exact Subsingleton.elim _ _)
  exact isConnected_of_isTerminal _ ht

variable {C : Type u} [Category.{v} C] {F : C ⥤ C}

/-- Los coproductos de `C` dan coproductos en `Coalgebra F` (Q6.1). -/
private lemma hasCoprod (X : SSet.{w})
    (hX : ∀ n : SimplexCategoryᵒᵖ, HasColimitsOfShape (Discrete (X.obj n)) C)
    (n : SimplexCategoryᵒᵖ) : HasColimitsOfShape (Discrete (X.obj n)) (Coalgebra F) :=
  ((colimitesDeCoalgebras.{w, w, v, u} C F).2.2 _ (hX n)).1

private lemma hasLan (X : SSet.{w})
    (hX : ∀ n : SimplexCategoryᵒᵖ, HasColimitsOfShape (Discrete (X.obj n)) C)
    (M : X.Elements ⥤ Coalgebra F) :
    (CategoryOfElements.π X).HasPointwiseLeftKanExtension M := fun n => by
  haveI := hasCoprod (F := F) X hX n
  exact Functor.Final.hasColimit_of_comp (incl X n)

/-- En cada grado, una extensión de Kan izquierda puntual es la suma de la fibra. -/
private noncomputable def cofanEsColimite {X : SSet.{w}} {M : X.Elements ⥤ Coalgebra F}
    {G : SimplexCategoryᵒᵖ ⥤ Coalgebra F} {α : M ⟶ CategoryOfElements.π X ⋙ G}
    (h : (Functor.LeftExtension.mk G α).IsPointwiseLeftKanExtension) (n : SimplexCategoryᵒᵖ) :
    IsColimit (Cofan.mk (G.obj n) fun σ : X.obj n => α.app (X.elementsMk n σ)) := by
  let c := ((Functor.LeftExtension.mk G α).coconeAt n).whisker (incl X n)
  have hc : IsColimit c := (Functor.Final.isColimitWhiskerEquiv (incl X n) _).symm (h n)
  let e : Discrete.functor (fun σ : X.obj n => M.obj (X.elementsMk n σ)) ≅
      incl X n ⋙ CostructuredArrow.proj (CategoryOfElements.π X) n ⋙ M :=
    Discrete.natIso fun _ => Iso.refl _
  refine IsColimit.ofIsoColimit ((IsColimit.precomposeHomEquiv e c).symm hc) ?_
  refine Cocone.ext (Iso.refl _) ?_
  rintro ⟨σ⟩
  simp [c, e, incl]

/-- Si cada `X_n` tiene un único elemento, `π : ∫X ⥤ Δᵒᵖ` es una equivalencia. -/
private lemma piEquivalencia (X : SSet.{w}) (hX : ∀ n : SimplexCategoryᵒᵖ, Nonempty (Unique (X.obj n))) :
    (CategoryOfElements.π X).IsEquivalence where
  faithful := ⟨fun {_ _} f g h => CategoryOfElements.ext _ f g h⟩
  full := ⟨fun {a b} f => ⟨⟨f, by
    obtain ⟨u⟩ := hX b.1
    exact Subsingleton.elim _ _⟩, rfl⟩⟩
  essSurj := ⟨fun n => ⟨X.elementsMk n (hX n).some.default, ⟨Iso.refl _⟩⟩⟩

theorem coalgebraPorGrado : CoalgebraPorGrado.{w, v, u} := by
  intro C _ F
  refine ⟨fun X hX => ⟨fun M => ⟨hasLan X hX M, fun G α hG n => ?_⟩, ?_⟩, fun X hX => ?_⟩
  · haveI := hasLan X hX M
    exact ⟨cofanEsColimite (Functor.isPointwiseLeftKanExtensionOfIsLeftKanExtension G α) n⟩
  · haveI := hasLan (F := F) X hX
    refine ⟨(CategoryOfElements.π X).lan, (CategoryOfElements.π X).lanAdjunction _,
      fun M => ?_⟩
    rw [Functor.lanAdjunction_unit]
    infer_instance
  · haveI : (CategoryOfElements.π X).IsEquivalence := piEquivalencia X hX
    infer_instance

end LeanGaia.Coalgebras
