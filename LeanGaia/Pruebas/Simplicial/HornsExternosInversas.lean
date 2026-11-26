import LeanGaia.Enunciados.Simplicial.HornsExternosInversas
import LeanGaia.Pruebas.Foundations.Retropropagacion

/-!
# Q10.3. Horns externos de `Learn`: inversas a izquierda (prueba)

**Cláusula 1.** Si `f · g ≈ id_A` con `g = (Q, J, V, s)`, la biyección `P × Q ≃ PUnit` dice que
`P × Q` tiene un único elemento `(p₀, q₀)`, así que `P = {p₀}`. Las condiciones de la
equivalencia dan `J(q₀, I(p₀, a)) = a` (luego `I(p₀, -)` es inyectiva) y
`r(p₀, a, s(q₀, I(p₀, a), c)) = c` (luego `r(p₀, a, -)` es sobreyectiva). Si `B` no es vacío,
`J(q₀, -)` manda un elemento de `B` a `A`. Recíprocamente, con `j : B → A` inversa a izquierda
de `I(p₀, -)` (`Function.invFun` si `A` no es vacío; la función vacía si `B` es vacío), el
aprendiz `g = (PUnit, j, !, s)` con `s(b, c)` una preimagen de `c` por `r(p₀, j b, -)`
(`Function.invFun`) cumple `f · g ≈ id_A` con la única biyección `P × PUnit ≃ PUnit`.

**Cláusula 2.** Si `f · g ≈ id`, entonces `f · (g · h) ≈ (f · g) · h ≈ id · h ≈ h` por las leyes
de categoría de A5 (`retropropagacionFuntorial.1`). La vuelta es el caso `h = id_A`.

**Cláusula 3.** Con `0 < k`, `ℝᵏ` tiene dos elementos distintos, así que el espacio de
parámetros de `L_{ε,e}(F)` no tiene un único elemento; se concluye por la cláusula 1.

**Cláusula 4.** Un aprendiz `PUnit → PUnit` con espacio de parámetros vacío (`PEmpty`): no tiene
un único parámetro, y se concluye por la cláusula 1.
-/

namespace LeanGaia.HornsExternos

open LeanGaia.Retropropagacion

universe u

private lemma caracterizacion {A B : Type u} (f : Aprendiz A B) :
    TieneInversaIzquierda f ↔
      ∃ p₀ : f.P, (∀ p, p = p₀) ∧ Function.Injective (f.I p₀) ∧
        (∀ a, Function.Surjective (f.r p₀ a)) ∧ (Nonempty A ∨ IsEmpty B) := by
  constructor
  · rintro ⟨g, e, H⟩
    let x := e.symm PUnit.unit
    have hall : ∀ y : f.P × g.P, y = x := fun y => by
      rw [← e.symm_apply_apply y]; exact congrArg e.symm (Subsingleton.elim (α := PUnit) _ _)
    have hI : ∀ a, g.I x.2 (f.I x.1 a) = a := fun a => (H x a a).1.symm
    refine ⟨x.1, fun p => congrArg Prod.fst (hall (p, x.2)), ?_, ?_, ?_⟩
    · intro a a' h
      rw [← hI a, ← hI a', h]
    · intro a c
      exact ⟨g.r x.2 (f.I x.1 a) c, (H x a c).2.2.symm⟩
    · rcases isEmpty_or_nonempty B with hB | ⟨⟨b⟩⟩
      · exact Or.inr hB
      · exact Or.inl ⟨g.I x.2 b⟩
  · rintro ⟨p₀, hP, hinj, hsurj, hAB⟩
    obtain ⟨j, hj⟩ : ∃ j : B → A, ∀ a, j (f.I p₀ a) = a := by
      rcases hAB with hA | hB
      · exact ⟨Function.invFun (f.I p₀), Function.leftInverse_invFun hinj⟩
      · exact ⟨fun b => isEmptyElim b, fun a => isEmptyElim (f.I p₀ a)⟩
    let g : Aprendiz B A :=
      { P := PUnit
        I := fun _ b => j b
        U := fun q _ _ => q
        r := fun _ b c => @Function.invFun B A ⟨b⟩ (f.r p₀ (j b)) c }
    refine ⟨g, ⟨fun _ => PUnit.unit, fun _ => (p₀, PUnit.unit), fun y => ?_, fun _ => rfl⟩, ?_⟩
    · obtain ⟨p, q⟩ := y
      exact Prod.ext (hP p).symm (Subsingleton.elim _ _)
    · rintro ⟨p, q⟩ a c
      have hp := hP p
      subst hp
      refine ⟨(hj a).symm, rfl, ?_⟩
      show c = f.r p a (@Function.invFun B A ⟨f.I p a⟩ (f.r p (j (f.I p a))) c)
      rw [hj a]
      exact (@Function.invFun_eq B A ⟨f.I p a⟩ _ _ (hsurj a c)).symm

private lemma todos_los_horns {A B : Type u} (f : Aprendiz A B) :
    TieneInversaIzquierda f ↔ ∀ (C : Type u) (h : Aprendiz A C), LlenaHornExterno f h := by
  obtain ⟨heq, hcomp, -, hassoc, hid, -⟩ := (retropropagacionFuntorial.{u}).1
  constructor
  · rintro ⟨g, hg⟩ C h
    refine ⟨g.comp h, ?_⟩
    have h1 := (heq A C).symm (hassoc A B A C f g h)
    have h2 := hcomp A A C (f.comp g) (Aprendiz.id A) h h hg ((heq A C).refl h)
    exact (heq A C).trans ((heq A C).trans h1 h2) (hid A C h).1
  · intro H
    exact H A (Aprendiz.id A)

private lemma sin_inversa_si_hay_dos {A B : Type u} (f : Aprendiz A B) (p q : f.P)
    (hpq : p ≠ q) : ¬ TieneInversaIzquierda f := by
  rw [caracterizacion]
  rintro ⟨p₀, hP, -⟩
  exact hpq ((hP p).trans (hP q).symm)

theorem hornsExternosInversasIzquierda : HornsExternosInversasIzquierda.{u} := by
  refine ⟨fun A B f => caracterizacion f, fun A B f => todos_los_horns f, ?_, ?_⟩
  · intro ε e n m F hk
    haveI : Nonempty (Fin F.k) := ⟨⟨0, hk⟩⟩
    obtain ⟨p, q, hpq⟩ := exists_pair_ne (Rn F.k)
    exact sin_inversa_si_hay_dos (retropropagacion ε e F) p q hpq
  · let f : Aprendiz PUnit.{u + 1} PUnit.{u + 1} :=
      { P := PEmpty, I := fun p _ => p.elim, U := fun p _ _ => p, r := fun p _ _ => p.elim }
    refine ⟨PUnit, PUnit, f, ?_⟩
    rw [caracterizacion]
    rintro ⟨p₀, -⟩
    exact p₀.elim

end LeanGaia.HornsExternos
