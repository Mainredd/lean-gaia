import LeanGaia.Enunciados.Foundations.AprendicesCoalgebras

/-!
# Q1.1. Aprendices como coálgebras (prueba)

1. La inversa de `(I, U, r) ↦ c_L` es `c ↦ (p ↦ (c p).1, p a b ↦ ((c p).2 (a, b)).1,
   p a b ↦ ((c p).2 (a, b)).2)`; las dos composiciones son la identidad por extensionalidad.
2. La ecuación de morfismo de coálgebras `c_L ≫ F f = f ≫ c_{L'}`, evaluada en `p`, es la
   igualdad de dos pares: la primera componente es la condición sobre `I` y la segunda, evaluada
   en `(a, b)`, da las condiciones sobre `U` y `r` (lema `condicion_iff`).
3. Una equivalencia de aprendices da un isomorfismo de coálgebras con `Coalgebra.isoMk`
   (la biyección vista como isomorfismo de tipos, `Equiv.toIso`); un isomorfismo de coálgebras
   da la biyección `((Coalgebra.forget _).mapIso e).toEquiv`, cuya función directa es `e.hom.f`,
   que cumple las tres condiciones por el punto 2.
-/

namespace LeanGaia.AprendicesCoalgebras

open CategoryTheory CategoryTheory.Endofunctor
open LeanGaia.Retropropagacion

universe u

variable {A B : Type u}

/-- La ecuación de morfismo de coálgebras para `f : L.P → L'.P` equivale a que `f` preserve
`I`, `U` y `r`. -/
private lemma condicion_iff (L L' : Aprendiz A B) (f : L.P → L'.P) :
    ((coalgebraDe L).str ≫ (funtorAprendiz A B).map f = (f : (coalgebraDe L).V ⟶
        (coalgebraDe L').V) ≫ (coalgebraDe L').str) ↔
      (∀ p a, L'.I (f p) a = L.I p a) ∧ (∀ p a b, L'.U (f p) a b = f (L.U p a b)) ∧
        ∀ p a b, L'.r (f p) a b = L.r p a b := by
  constructor
  · intro h
    have hp : ∀ p, (L.I p, fun ab : A × B => (f (L.U p ab.1 ab.2), L.r p ab.1 ab.2)) =
        (L'.I (f p), fun ab : A × B => (L'.U (f p) ab.1 ab.2, L'.r (f p) ab.1 ab.2)) :=
      fun p => congrFun h p
    refine ⟨fun p a => ?_, fun p a b => ?_, fun p a b => ?_⟩
    · exact (congrFun (congrArg Prod.fst (hp p)) a).symm
    · exact (congrArg Prod.fst (congrFun (congrArg Prod.snd (hp p)) (a, b))).symm
    · exact (congrArg Prod.snd (congrFun (congrArg Prod.snd (hp p)) (a, b))).symm
  · rintro ⟨hI, hU, hr⟩
    funext p
    change (L.I p, fun ab : A × B => (f (L.U p ab.1 ab.2), L.r p ab.1 ab.2)) =
        (L'.I (f p), fun ab : A × B => (L'.U (f p) ab.1 ab.2, L'.r (f p) ab.1 ab.2))
    refine Prod.ext ?_ ?_
    · funext a
      exact (hI p a).symm
    · funext ab
      exact Prod.ext (hU p ab.1 ab.2).symm (hr p ab.1 ab.2).symm

theorem aprendicesComoCoalgebras : AprendicesComoCoalgebras.{u} := by
  intro A B
  refine ⟨?_, ?_, ?_⟩
  · intro P
    constructor
    · rintro ⟨I, U, r⟩ ⟨I', U', r'⟩ h
      have hp : ∀ p, (I p, fun ab : A × B => (U p ab.1 ab.2, r p ab.1 ab.2)) =
          (I' p, fun ab : A × B => (U' p ab.1 ab.2, r' p ab.1 ab.2)) := fun p => congrFun h p
      have hI : I = I' := funext fun p => congrArg Prod.fst (hp p)
      have hU : U = U' := funext fun p => funext fun a => funext fun b =>
        congrArg Prod.fst (congrFun (congrArg Prod.snd (hp p)) (a, b))
      have hr : r = r' := funext fun p => funext fun a => funext fun b =>
        congrArg Prod.snd (congrFun (congrArg Prod.snd (hp p)) (a, b))
      subst hI hU hr
      rfl
    · intro c
      refine ⟨(fun p => (c p).1, fun p a b => ((c p).2 (a, b)).1,
        fun p a b => ((c p).2 (a, b)).2), ?_⟩
      funext p
      rfl
  · intro L L' f
    constructor
    · rintro ⟨φ, rfl⟩
      exact (condicion_iff L L' φ.f).1 φ.h
    · intro h
      exact ⟨⟨f, (condicion_iff L L' f).2 h⟩, rfl⟩
  · intro L L'
    constructor
    · rintro ⟨e, he⟩
      have h := (condicion_iff L L' e).2
        ⟨fun p a => (he p a (L.I p a)).1, fun p a b => (he p a b).2.1,
          fun p a b => (he p a b).2.2⟩
      exact ⟨Coalgebra.isoMk (Equiv.toIso e) h⟩
    · rintro ⟨e⟩
      have h := (condicion_iff L L' e.hom.f).1 e.hom.h
      refine ⟨((Coalgebra.forget _).mapIso e).toEquiv, fun p a b => ?_⟩
      exact ⟨h.1 p a, h.2.1 p a b, h.2.2 p a b⟩

end LeanGaia.AprendicesCoalgebras
