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

variable {C : Type u} [Category.{v} C] {F : C ⥤ C}

/-- En cada grado, la fibra discreta es final. Esto da la existencia de la extensión
puntual y calcula su cocono como el coproducto de las coálgebras de la fibra. -/
private lemma kan_y_coproductos {X : SSet.{w}}
    (hX : ∀ n : SimplexCategoryᵒᵖ, HasColimitsOfShape (Discrete (X.obj n)) C)
    (M : X.Elements ⥤ Coalgebra F) :
    (CategoryOfElements.π X).HasPointwiseLeftKanExtension M ∧
    ∀ (G : SimplexCategoryᵒᵖ ⥤ Coalgebra F) (α : M ⟶ CategoryOfElements.π X ⋙ G),
      G.IsLeftKanExtension α → ∀ n : SimplexCategoryᵒᵖ,
        Nonempty (IsColimit (Cofan.mk (G.obj n) fun σ : X.obj n => α.app ⟨n, σ⟩)) := by
  let incl (n : SimplexCategoryᵒᵖ) :
      Discrete (X.obj n) ⥤ CostructuredArrow (CategoryOfElements.π X) n :=
    Discrete.functor fun σ => CostructuredArrow.mk (Y := X.elementsMk n σ)
      (𝟙 n : (CategoryOfElements.π X).obj (X.elementsMk n σ) ⟶ n)
  have final (n : SimplexCategoryᵒᵖ) : (incl n).Final := by
    constructor
    intro d
    let x : StructuredArrow d (incl n) :=
      StructuredArrow.mk (Y := ⟨X.map d.hom d.left.2⟩)
        (CostructuredArrow.homMk (CategoryOfElements.homMk _ _ d.hom rfl) (by simp [incl]))
    have ht : IsTerminal x := by
      refine IsTerminal.ofUniqueHom (fun y => ?_) (fun y m => ?_)
      · have hy : y.hom.left.1 = d.hom := by simpa [incl] using CostructuredArrow.w y.hom
        have hσ : y.right.as = X.map d.hom d.left.2 := by rw [← hy]; exact y.hom.left.2.symm
        refine StructuredArrow.homMk (Discrete.eqToHom hσ) ?_
        apply CostructuredArrow.hom_ext
        apply CategoryOfElements.ext
        simpa [incl, x] using CostructuredArrow.w (y.hom ≫ (incl n).map (Discrete.eqToHom hσ))
      · apply StructuredArrow.ext
        exact Subsingleton.elim _ _
    exact isConnected_of_isTerminal _ ht
  have hLan : (CategoryOfElements.π X).HasPointwiseLeftKanExtension M := fun n => by
    haveI := ((colimitesDeCoalgebras.{w, w, v, u} C F).2.2 _ (hX n)).1
    exact Functor.Final.hasColimit_of_comp (incl n)
  refine ⟨hLan, fun G α hG n => ?_⟩
  let c := ((Functor.LeftExtension.mk G α).coconeAt n).whisker (incl n)
  have hc : IsColimit c := (Functor.Final.isColimitWhiskerEquiv (incl n) _).symm
    (Functor.isPointwiseLeftKanExtensionOfIsLeftKanExtension G α n)
  let e : Discrete.functor (fun σ : X.obj n => M.obj (X.elementsMk n σ)) ≅
      incl n ⋙ CostructuredArrow.proj (CategoryOfElements.π X) n ⋙ M :=
    Discrete.natIso fun _ => Iso.refl _
  refine ⟨IsColimit.ofIsoColimit ((IsColimit.precomposeHomEquiv e c).symm hc) ?_⟩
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
  refine ⟨fun X hX => ⟨kan_y_coproductos hX, ?_⟩, fun X hX => ?_⟩
  · haveI (M : X.Elements ⥤ Coalgebra F) : (CategoryOfElements.π X).HasPointwiseLeftKanExtension M :=
      (kan_y_coproductos hX M).1
    refine ⟨(CategoryOfElements.π X).lan, (CategoryOfElements.π X).lanAdjunction _,
      fun M => ?_⟩
    rw [Functor.lanAdjunction_unit]
    infer_instance
  · haveI : (CategoryOfElements.π X).IsEquivalence := piEquivalencia X hX
    infer_instance

end LeanGaia.Coalgebras
