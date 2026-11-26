import LeanGaia.Enunciados.Foundations.BisimilitudAprendices

/-!
# Q1.3. Bisimilitud de aprendices (prueba)

* `entrenar L p ((a, b) :: w) = entrenar L (U(p, a, b)) w` por definición (`List.foldl`).
* (1) Sobre `{(p, p') // p ∼ p'}`, la estructura es
  `(p, p') ↦ (I(p, -), (a, b) ↦ ((U(p, a, b), U'(p', a, b)), r(p, a, b)))`: el sucesor sigue
  siendo bisimilar porque `p ∼ p'` en las listas `(a, b) :: w` da `U(p, a, b) ∼ U'(p', a, b)`.
  La primera proyección es morfismo por definición; la segunda, porque `p ∼ p'` en la lista
  vacía da `I(p, -) = I'(p', -)` y `r(p, -, -) = r'(p', -, -)`.
* (2) Si `R` es bisimulación con estructura `str` y proyecciones morfismos, las ecuaciones de
  morfismo dicen que en cada `x = (p, p')` del gráfico `I(p, -) = I'(p', -)`,
  `r(p, -, -) = r'(p', -, -)`, y que el sucesor por `(a, b)` es `(U(p, a, b), U'(p', a, b))`,
  otra vez en el gráfico. Inducción en la lista `w`, generalizando `x`.
* (3) La ecuación de morfismo de `φ` da `I'(φ p, -) = I(p, -)`, `r'(φ p, -, -) = r(p, -, -)` y
  `U'(φ p, a, b) = φ (U(p, a, b))`; por inducción en `w`,
  `entrenar L' (φ p) w = φ (entrenar L p w)`.
-/

namespace LeanGaia.Bisimilitud

open CategoryTheory CategoryTheory.Endofunctor
open LeanGaia.Retropropagacion LeanGaia.AprendicesCoalgebras

universe u

variable {A B : Type u}

private lemma entrenar_cons (L : Aprendiz A B) (p : L.P) (a : A) (b : B) (w : List (A × B)) :
    entrenar L p ((a, b) :: w) = entrenar L (L.U p a b) w := rfl

/-- El sucesor de dos parámetros bisimilares sigue siendo bisimilar. -/
private lemma bisimilares_U {L L' : Aprendiz A B} {p : L.P} {p' : L'.P}
    (h : Bisimilares L L' p p') (a : A) (b : B) :
    Bisimilares L L' (L.U p a b) (L'.U p' a b) :=
  fun w => h ((a, b) :: w)

/-- Estructura de coálgebra sobre el gráfico de la bisimilitud. -/
private def estructuraBisim (L L' : Aprendiz A B) :
    {x : L.P × L'.P // Bisimilares L L' x.1 x.2} →
      (funtorAprendiz A B).obj {x : L.P × L'.P // Bisimilares L L' x.1 x.2} :=
  fun x => (L.I x.1.1, fun ab =>
    (⟨(L.U x.1.1 ab.1 ab.2, L'.U x.1.2 ab.1 ab.2), bisimilares_U x.2 ab.1 ab.2⟩,
      L.r x.1.1 ab.1 ab.2))

private lemma punto1 (L L' : Aprendiz A B) : EsBisimulacion L L' (Bisimilares L L') := by
  refine ⟨estructuraBisim L L', ⟨⟨fun x => x.1.1, ?_⟩, rfl⟩, ⟨⟨fun x => x.1.2, ?_⟩, rfl⟩⟩
  · rfl
  · funext x
    have h0 := x.2 []
    change (L.I x.1.1, fun ab : A × B => (L'.U x.1.2 ab.1 ab.2, L.r x.1.1 ab.1 ab.2)) =
      (L'.I x.1.2, fun ab : A × B => (L'.U x.1.2 ab.1 ab.2, L'.r x.1.2 ab.1 ab.2))
    refine Prod.ext (funext fun a => h0.1 a) (funext fun ab => Prod.ext rfl (h0.2 ab.1 ab.2))

private lemma punto2 (L L' : Aprendiz A B) (R : L.P → L'.P → Prop)
    (hR : EsBisimulacion L L' R) (p : L.P) (p' : L'.P) (h : R p p') :
    Bisimilares L L' p p' := by
  obtain ⟨str, ⟨φ, hφ⟩, ⟨ψ, hψ⟩⟩ := hR
  -- Las ecuaciones de morfismo, punto por punto.
  have eφ : ∀ x : {x : L.P × L'.P // R x.1 x.2},
      ((str x).1, fun ab : A × B => (((str x).2 ab).1.1.1, ((str x).2 ab).2)) =
        (L.I x.1.1, fun ab : A × B => (L.U x.1.1 ab.1 ab.2, L.r x.1.1 ab.1 ab.2)) := by
    intro x
    have := congrFun φ.h x
    rw [hφ] at this
    exact this
  have eψ : ∀ x : {x : L.P × L'.P // R x.1 x.2},
      ((str x).1, fun ab : A × B => (((str x).2 ab).1.1.2, ((str x).2 ab).2)) =
        (L'.I x.1.2, fun ab : A × B => (L'.U x.1.2 ab.1 ab.2, L'.r x.1.2 ab.1 ab.2)) := by
    intro x
    have := congrFun ψ.h x
    rw [hψ] at this
    exact this
  have hI : ∀ x : {x : L.P × L'.P // R x.1 x.2}, ∀ a, L.I x.1.1 a = L'.I x.1.2 a := fun x a =>
    (congrFun (congrArg Prod.fst (eφ x)) a).symm.trans (congrFun (congrArg Prod.fst (eψ x)) a)
  have hr : ∀ x : {x : L.P × L'.P // R x.1 x.2}, ∀ a b, L.r x.1.1 a b = L'.r x.1.2 a b :=
    fun x a b =>
      (congrArg Prod.snd (congrFun (congrArg Prod.snd (eφ x)) (a, b))).symm.trans
        (congrArg Prod.snd (congrFun (congrArg Prod.snd (eψ x)) (a, b)))
  have hU : ∀ x : {x : L.P × L'.P // R x.1 x.2}, ∀ a b,
      ((str x).2 (a, b)).1.1.1 = L.U x.1.1 a b ∧ ((str x).2 (a, b)).1.1.2 = L'.U x.1.2 a b :=
    fun x a b =>
      ⟨congrArg Prod.fst (congrFun (congrArg Prod.snd (eφ x)) (a, b)),
        congrArg Prod.fst (congrFun (congrArg Prod.snd (eψ x)) (a, b))⟩
  intro w
  induction w generalizing p p' with
  | nil => exact ⟨hI ⟨(p, p'), h⟩, hr ⟨(p, p'), h⟩⟩
  | cons ab w ih =>
    obtain ⟨a, b⟩ := ab
    set y := (str ⟨(p, p'), h⟩).2 (a, b) |>.1 with hy
    obtain ⟨h1, h2⟩ := hU ⟨(p, p'), h⟩ a b
    rw [entrenar_cons, entrenar_cons]
    have := ih y.1.1 y.1.2 y.2
    rw [← hy] at h1 h2
    rw [h1, h2] at this
    exact this

private lemma punto3 (L L' : Aprendiz A B) (φ : coalgebraDe L ⟶ coalgebraDe L') (p : L.P) :
    Bisimilares L L' p (φ.f p) := by
  have e : ∀ q : L.P,
      (L.I q, fun ab : A × B => (φ.f (L.U q ab.1 ab.2), L.r q ab.1 ab.2)) =
        (L'.I (φ.f q), fun ab : A × B => (L'.U (φ.f q) ab.1 ab.2, L'.r (φ.f q) ab.1 ab.2)) :=
    fun q => congrFun φ.h q
  have hU : ∀ q a b, L'.U (φ.f q) a b = φ.f (L.U q a b) := fun q a b =>
    (congrArg Prod.fst (congrFun (congrArg Prod.snd (e q)) (a, b))).symm
  have ht : ∀ w q, entrenar L' (φ.f q) w = φ.f (entrenar L q w) := by
    intro w
    induction w with
    | nil => intro q; rfl
    | cons ab w ih =>
      intro q
      obtain ⟨a, b⟩ := ab
      rw [entrenar_cons, entrenar_cons, hU, ih]
  intro w
  rw [ht]
  exact ⟨fun a => congrFun (congrArg Prod.fst (e _)) a,
    fun a b => congrArg Prod.snd (congrFun (congrArg Prod.snd (e _)) (a, b))⟩

theorem bisimilitudAprendices : BisimilitudAprendices.{u} := by
  intro A B L L'
  exact ⟨punto1 L L', punto2 L L', punto3 L L'⟩

end LeanGaia.Bisimilitud
