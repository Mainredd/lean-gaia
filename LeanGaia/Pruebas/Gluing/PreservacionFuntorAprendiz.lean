import LeanGaia.Enunciados.Gluing.PreservacionFuntorAprendiz
import Mathlib.CategoryTheory.Limits.Types.Limits
import Mathlib.CategoryTheory.Limits.Types.Products
import Mathlib.CategoryTheory.Limits.Preserves.Shapes.Terminal

/-!
# Q15.1. El funtor de aprendices preserva pullbacks (prueba)

`F_{A,B}(X) = (A → B) × (A × B → X × A)` es, salvo isomorfismo, `K × X^{A×B}` con la parte
constante `K = (A → B) × (A × B → A)`. Todo sale de un criterio (`preserva`): con
`Types.isLimit_iff`, `F_{A,B}` manda un cono límite de `K : J ⥤ Type u` en un cono límite
siempre que, en toda sección de `K ⋙ F_{A,B}`, la parte constante no dependa del índice. En
ese caso el elemento de `F_{A,B}(lím K)` se arma con la parte constante común y, para cada
`(a, b)`, el elemento de `lím K` que corresponde a la sección `j ↦ ((t j).2 (a, b)).1`.

1. En `WalkingCospan` todo objeto tiene una flecha a `one`, y las flechas del diagrama no
   cambian la parte constante (`constante`).
2. Si `F_{A,B}` preserva el terminal, `F_{A,B}(PUnit) ≅ K` tiene un solo elemento: con `a₀ : A`,
   variar la `B` de la primera componente o la `A` de la segunda da elementos distintos.
   Recíprocamente, si `A` es vacío o `A` y `B` son unitarios, `F_{A,B}(X)` tiene un solo
   elemento cuando `X` lo tiene.
3. Si `F_{A,B}` preservara `PUnit × PUnit`, dos elementos cualesquiera de `F_{A,B}(PUnit)`
   provendrían de uno solo de `F_{A,B}(PUnit × PUnit)` y tendrían la misma parte constante;
   con `A` y `B` no vacíos y alguno no trivial hay dos que no la tienen. En la recíproca, `K` es
   un subsingleton y el criterio se aplica a todo par.
-/

namespace LeanGaia.PreservacionFuntorAprendiz

open CategoryTheory CategoryTheory.Limits
open LeanGaia.AprendicesCoalgebras

universe u

variable {A B : Type u}

/-- Un morfismo del diagrama no cambia la parte constante (`A → B` y el factor `A`) de una
sección de `K ⋙ F_{A,B}`. -/
private lemma constante {J : Type} [SmallCategory J] {K : J ⥤ Type u}
    {s : ∀ j, (K ⋙ funtorAprendiz A B).obj j} (hs : s ∈ (K ⋙ funtorAprendiz A B).sections)
    {i j : J} (f : i ⟶ j) : (s j).1 = (s i).1 ∧ ∀ ab, ((s j).2 ab).2 = ((s i).2 ab).2 := by
  rw [← hs f]
  exact ⟨rfl, fun _ => rfl⟩

/-- Criterio de preservación: si en toda sección de `K ⋙ F_{A,B}` la parte constante es la del
índice `j₀`, `F_{A,B}` preserva el límite de `K`. -/
private lemma preserva {J : Type} [SmallCategory J] (K : J ⥤ Type u) (j₀ : J)
    (hK : ∀ s ∈ (K ⋙ funtorAprendiz A B).sections, ∀ j,
      (s j).1 = (s j₀).1 ∧ ∀ ab, ((s j).2 ab).2 = ((s j₀).2 ab).2) :
    PreservesLimit K (funtorAprendiz A B) := by
  refine ⟨fun {c} hc => (Types.isLimit_iff _).mpr fun t ht => ?_⟩
  have hc' := (Types.isLimit_iff c).mp ⟨hc⟩
  have sec : ∀ ab : A × B, (fun j => ((t j).2 ab).1) ∈ K.sections := by
    intro ab i j f
    have := congrArg (fun x => (x.2 ab).1) (ht f)
    exact this
  choose x hx huniq using fun ab => hc' _ (sec ab)
  refine ⟨((t j₀).1, fun ab => (x ab, ((t j₀).2 ab).2)), fun j => ?_, fun y hy => ?_⟩
  · obtain ⟨h₁, h₂⟩ := hK t ht j
    show ((t j₀).1, fun ab => (c.π.app j (x ab), ((t j₀).2 ab).2)) = t j
    exact Prod.ext h₁.symm (funext fun ab => Prod.ext (hx ab j) (h₂ ab).symm)
  · obtain ⟨y₁, y₂⟩ := y
    have e := fun j => (Prod.ext_iff.mp (hy j))
    exact Prod.ext (e j₀).1 (funext fun ab => Prod.ext
      (huniq ab _ fun j => congrArg Prod.fst (congrFun (e j).2 ab))
      (by have := congrArg Prod.snd (congrFun (e j₀).2 ab); exact this))

/-- 1. Preserva pullbacks: todo objeto de `WalkingCospan` tiene una flecha a `one`. -/
private lemma parte1 : PreservesLimitsOfShape WalkingCospan (funtorAprendiz A B) := by
  refine ⟨fun {K} => preserva K WalkingCospan.one fun s hs j => ?_⟩
  obtain ⟨f⟩ : Nonempty (j ⟶ WalkingCospan.one) := by
    cases j with
    | none => exact ⟨𝟙 _⟩
    | some j => exact ⟨WidePullbackShape.Hom.term j⟩
  obtain ⟨h₁, h₂⟩ := constante hs f
  exact ⟨h₁.symm, fun ab => (h₂ ab).symm⟩

/-- En una categoría discreta toda familia es una sección. -/
private lemma seccion_discreta {α : Type} (K : Discrete α ⥤ Type u) (s : ∀ j, K.obj j) :
    s ∈ K.sections := by
  rintro ⟨i⟩ ⟨j⟩ f
  obtain rfl : i = j := Discrete.eq_of_hom f
  rw [Subsingleton.elim f (𝟙 _), K.map_id]
  rfl

/-- 3 (recíproca). Si la parte constante es un subsingleton, preserva productos binarios. -/
private lemma parte3_reciproca
    (h : IsEmpty A ∨ IsEmpty B ∨ (Nonempty (Unique A) ∧ Nonempty (Unique B))) :
    PreservesLimitsOfShape (Discrete WalkingPair) (funtorAprendiz A B) := by
  have hs : Subsingleton (A → B) ∧ Subsingleton (A × B → A) := by
    rcases h with hA | hB | ⟨⟨hA⟩, ⟨hB⟩⟩
    · exact ⟨⟨fun f g => funext fun a => isEmptyElim a⟩,
        ⟨fun f g => funext fun ab => isEmptyElim ab.1⟩⟩
    · exact ⟨⟨fun f g => funext fun a => isEmptyElim (f a)⟩,
        ⟨fun f g => funext fun ab => isEmptyElim ab.2⟩⟩
    · exact ⟨inferInstance, inferInstance⟩
  obtain ⟨h₁, h₂⟩ := hs
  refine ⟨fun {K} => preserva K ⟨WalkingPair.left⟩ fun s _ j =>
    ⟨Subsingleton.elim _ _, fun ab => congrFun (Subsingleton.elim
      (fun ab => ((s j).2 ab).2) (fun ab => ((s ⟨WalkingPair.left⟩).2 ab).2)) ab⟩⟩

/-- 3. Con `A` y `B` no vacíos y alguno con dos elementos, no preserva `PUnit × PUnit`. -/
private lemma parte3 (ha : Nonempty A) (hb : Nonempty B) (h : Nontrivial A ∨ Nontrivial B) :
    ¬ PreservesLimit (pair (PUnit : Type u) PUnit) (funtorAprendiz A B) := by
  intro hP
  -- dos elementos de `F(PUnit)` cuya parte constante difiere
  obtain ⟨u, v, huv⟩ : ∃ u v : (funtorAprendiz A B).obj PUnit,
      ¬ (u.1 = v.1 ∧ ∀ ab, (u.2 ab).2 = (v.2 ab).2) := by
    obtain ⟨a₀⟩ := ha
    obtain ⟨b₀⟩ := hb
    rcases h with ⟨a₁, a₂, hne⟩ | ⟨b₁, b₂, hne⟩
    · exact ⟨(fun _ => b₀, fun _ => (⟨⟩, a₁)), (fun _ => b₀, fun _ => (⟨⟩, a₂)),
        fun h => hne (h.2 (a₀, b₀))⟩
    · exact ⟨(fun _ => b₁, fun _ => (⟨⟩, a₀)), (fun _ => b₂, fun _ => (⟨⟩, a₀)),
        fun h => hne (congrFun h.1 a₀)⟩
  have hl := isLimitOfPreserves (funtorAprendiz A B) (limit.isLimit (pair (PUnit : Type u) PUnit))
  let t : ∀ j, (pair (PUnit : Type u) PUnit ⋙ funtorAprendiz A B).obj j := fun j =>
    match j with
    | ⟨WalkingPair.left⟩ => u
    | ⟨WalkingPair.right⟩ => v
  obtain ⟨y, hy, -⟩ := (Types.isLimit_iff _).mp ⟨hl⟩ t (seccion_discreta _ t)
  have hL := hy ⟨WalkingPair.left⟩
  have hR := hy ⟨WalkingPair.right⟩
  apply huv
  refine ⟨(congrArg Prod.fst hL).symm.trans (congrArg Prod.fst hR), fun ab => ?_⟩
  have eL := congrArg (fun z : (funtorAprendiz A B).obj PUnit => (z.2 ab).2) hL
  have eR := congrArg (fun z : (funtorAprendiz A B).obj PUnit => (z.2 ab).2) hR
  exact eL.symm.trans eR

/-- 2. Preserva el terminal si y sólo si `A` es vacío o `A` y `B` tienen un solo elemento. -/
private lemma parte2 : PreservesLimit (Functor.empty.{0} (Type u)) (funtorAprendiz A B) ↔
    IsEmpty A ∨ (Nonempty (Unique A) ∧ Nonempty (Unique B)) := by
  constructor
  · intro hP
    letI : Unique ((funtorAprendiz A B).obj PUnit) := Types.isTerminalEquivUnique _
      (IsTerminal.isTerminalObj (funtorAprendiz A B) PUnit Types.isTerminalPUnit)
    rcases isEmpty_or_nonempty A with hA | ⟨⟨a₀⟩⟩
    · exact Or.inl hA
    · right
      let w : (funtorAprendiz A B).obj PUnit := default
      let b₀ : B := w.1 a₀
      haveI : Subsingleton A := ⟨fun a a' => congrArg (fun z => (z.2 (a₀, b₀)).2)
        (Subsingleton.elim (α := (funtorAprendiz A B).obj PUnit)
          (w.1, fun _ => (⟨⟩, a)) (w.1, fun _ => (⟨⟩, a')))⟩
      haveI : Subsingleton B := ⟨fun b b' => congrFun (congrArg Prod.fst
        (Subsingleton.elim (α := (funtorAprendiz A B).obj PUnit)
          (fun _ => b, w.2) (fun _ => b', w.2))) a₀⟩
      exact ⟨⟨uniqueOfSubsingleton a₀⟩, ⟨uniqueOfSubsingleton b₀⟩⟩
  · intro h
    refine ⟨fun {c} hc => (Types.isLimit_iff _).mpr fun t _ => ?_⟩
    obtain ⟨x₀, -, hx₀⟩ := (Types.isLimit_iff c).mp ⟨hc⟩ (fun j => j.as.elim)
      (fun {j} => j.as.elim)
    rcases h with hA | ⟨⟨hA⟩, ⟨hB⟩⟩
    · refine ⟨(fun a => isEmptyElim a, fun ab => isEmptyElim ab.1), fun j => j.as.elim,
        fun y _ => ?_⟩
      exact Prod.ext (funext fun a => isEmptyElim a) (funext fun ab => isEmptyElim ab.1)
    · refine ⟨(fun _ => default, fun _ => (x₀, default)), fun j => j.as.elim,
        fun y _ => ?_⟩
      exact Prod.ext (funext fun _ => Subsingleton.elim _ _)
        (funext fun _ => Prod.ext (hx₀ _ fun j => j.as.elim) (Subsingleton.elim _ _))

theorem funtorAprendizPreservaPullbacks : FuntorAprendizPreservaPullbacks.{u} :=
  fun _ _ => ⟨parte1, parte2, parte3, parte3_reciproca⟩

end LeanGaia.PreservacionFuntorAprendiz
