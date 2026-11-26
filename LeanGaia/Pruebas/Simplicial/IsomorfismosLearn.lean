import LeanGaia.Enunciados.Simplicial.IsomorfismosLearn
import LeanGaia.Pruebas.Foundations.Retropropagacion

/-!
# Q10.4. Isomorfismos de `Learn` y horns externos con solución única (prueba)

**Cláusula 1.** Si `f · g ≈ id_A` y `g · f ≈ id_B` con `g = (Q, J, V, s)`, la biyección
`P × Q ≃ PUnit` da un único par `(p₀, q₀)`, así que `P = {p₀}`. De `f · g ≈ id_A` salen
`J(q₀, I(p₀, a)) = a` y `r(p₀, a, s(q₀, I(p₀, a), c)) = c`; de `g · f ≈ id_B`, en `(q₀, p₀)`,
salen `I(p₀, J(q₀, b)) = b` y `s(q₀, b, r(p₀, J(q₀, b), c)) = c`. Así `I(p₀, -)` tiene inversa
`J(q₀, -)` de los dos lados, y `r(p₀, a, -)` tiene inversa `s(q₀, I(p₀, a), -)` de los dos lados.
Recíprocamente, el aprendiz `g = (PUnit, I(p₀, -)⁻¹, !, s)` con
`s(b, -) = r(p₀, I(p₀, -)⁻¹ b, -)⁻¹` (`Equiv.ofBijective`) cumple `f · g ≈ id_A` y
`g · f ≈ id_B` con la única biyección `P × PUnit ≃ PUnit`.

**Cláusula 2.** `negacionPedido` cumple la cláusula 1 (`I = id`, `r(a, -) = ¬`). Si fuera
equivalente a `deBiyeccion e`, la condición sobre `I` daría `e a = a` para todo `a`, y la
condición sobre `r` daría `e⁻¹ b = ¬b`; con `b = e a` queda `a = ¬a`.

**Cláusula 3.** Con las leyes de categoría de A5 (`retropropagacionFuntorial.1`). Si `g₀` es
inversa de `f`, `g = g₀ · h` llena el horn (`f · (g₀ · h) ≈ (f · g₀) · h ≈ h`), y si
`f · g ≈ h ≈ f · g'`, entonces `g ≈ (g₀ · f) · g ≈ g₀ · (f · g) ≈ g₀ · h`, e igual para `g'`.
Recíprocamente, el horn con `h = id_A` da `g` con `f · g ≈ id_A`; `g · f` e `id_B` llenan los
dos el horn con `h = f` (`f · (g · f) ≈ (f · g) · f ≈ f ≈ f · id_B`), así que por unicidad
`g · f ≈ id_B`.
-/

namespace LeanGaia.Isomorfismos

open LeanGaia.Retropropagacion LeanGaia.HornsExternos

universe u

private lemma caracterizacion {A B : Type u} (f : Aprendiz A B) :
    EsIsomorfismo f ↔
      ∃ p₀ : f.P, (∀ p, p = p₀) ∧ Function.Bijective (f.I p₀) ∧
        ∀ a, Function.Bijective (f.r p₀ a) := by
  constructor
  · rintro ⟨g, ⟨e, H⟩, ⟨_, H'⟩⟩
    let x := e.symm PUnit.unit
    have hall : ∀ y : f.P × g.P, y = x := fun y => by
      rw [← e.symm_apply_apply y]; exact congrArg e.symm (Subsingleton.elim (α := PUnit) _ _)
    have hJI : ∀ a, g.I x.2 (f.I x.1 a) = a := fun a => (H x a a).1.symm
    have hIJ : ∀ b, f.I x.1 (g.I x.2 b) = b := fun b => (H' (x.2, x.1) b b).1.symm
    have hrs : ∀ a c, f.r x.1 a (g.r x.2 (f.I x.1 a) c) = c := fun a c => (H x a c).2.2.symm
    have hsr : ∀ b c, g.r x.2 b (f.r x.1 (g.I x.2 b) c) = c :=
      fun b c => (H' (x.2, x.1) b c).2.2.symm
    refine ⟨x.1, fun p => congrArg Prod.fst (hall (p, x.2)), ?_, fun a => ⟨?_, ?_⟩⟩
    · exact ⟨fun a a' h => by rw [← hJI a, ← hJI a', h], fun b => ⟨g.I x.2 b, hIJ b⟩⟩
    · intro c c' h
      have k := hsr (f.I x.1 a)
      rw [hJI a] at k
      rw [← k c, ← k c', h]
    · intro c
      exact ⟨g.r x.2 (f.I x.1 a) c, hrs a c⟩
  · rintro ⟨p₀, hP, hI, hr⟩
    let eI := Equiv.ofBijective (f.I p₀) hI
    let er : ∀ a, B ≃ A := fun a => Equiv.ofBijective (f.r p₀ a) (hr a)
    let g : Aprendiz B A :=
      { P := PUnit
        I := fun _ b => eI.symm b
        U := fun q _ _ => q
        r := fun _ b c => (er (eI.symm b)).symm c }
    have hP' : ∀ y : f.P × g.P, y = (p₀, PUnit.unit) := fun ⟨p, q⟩ =>
      Prod.ext (hP p) (Subsingleton.elim _ _)
    have hP'' : ∀ y : g.P × f.P, y = (PUnit.unit, p₀) := fun ⟨q, p⟩ =>
      Prod.ext (Subsingleton.elim _ _) (hP p)
    refine ⟨g, ⟨⟨fun _ => PUnit.unit, fun _ => (p₀, PUnit.unit), fun y => (hP' y).symm,
      fun _ => rfl⟩, ?_⟩, ⟨⟨fun _ => PUnit.unit, fun _ => (PUnit.unit, p₀),
      fun y => (hP'' y).symm, fun _ => rfl⟩, ?_⟩⟩
    · intro y a c
      rw [hP' y]
      refine ⟨(eI.symm_apply_apply a).symm, rfl, ?_⟩
      show c = f.r p₀ a ((er (eI.symm (eI a))).symm c)
      rw [eI.symm_apply_apply a]
      exact ((er a).apply_symm_apply c).symm
    · intro y b c
      rw [hP'' y]
      refine ⟨(eI.apply_symm_apply b).symm, rfl, ?_⟩
      exact ((er (eI.symm b)).symm_apply_apply c).symm

private lemma negacion_no_es_biyeccion (e : Bool ≃ Bool) :
    ¬ negacionPedido.Equivalentes (Aprendiz.deBiyeccion e) := by
  rintro ⟨φ, H⟩
  have hI : ∀ a, e a = a := fun a => (H PUnit.unit a a).1
  have hr : ∀ a b, e.symm b = !b := fun a b => (H PUnit.unit a b).2.2
  have k := hr true (e true)
  rw [e.symm_apply_apply, hI] at k
  exact Bool.noConfusion k

private lemma horns_unicos {A B : Type u} (f : Aprendiz A B) :
    EsIsomorfismo f ↔
      ∀ (C : Type u) (h : Aprendiz A C),
        LlenaHornExterno f h ∧
          ∀ g g' : Aprendiz B C,
            (f.comp g).Equivalentes h → (f.comp g').Equivalentes h → g.Equivalentes g' := by
  obtain ⟨heq, hcomp, -, hassoc, hid, -⟩ := (retropropagacionFuntorial.{u}).1
  constructor
  · rintro ⟨g₀, hfg, hgf⟩ C h
    -- `g ≈ g₀ · h` para todo `g` con `f · g ≈ h`
    have hunico : ∀ g : Aprendiz B C, (f.comp g).Equivalentes h →
        g.Equivalentes (g₀.comp h) := by
      intro g hg
      have h1 : ((g₀.comp f).comp g).Equivalentes ((Aprendiz.id B).comp g) :=
        hcomp B B C _ _ g g hgf ((heq B C).refl g)
      have h2 : (g₀.comp (f.comp g)).Equivalentes (g₀.comp h) :=
        hcomp B A C g₀ g₀ _ _ ((heq B A).refl g₀) hg
      exact (heq B C).trans ((heq B C).symm (hid B C g).1)
        ((heq B C).trans ((heq B C).symm h1) ((heq B C).trans (hassoc B A B C g₀ f g) h2))
    refine ⟨⟨g₀.comp h, ?_⟩, fun g g' hg hg' =>
      (heq B C).trans (hunico g hg) ((heq B C).symm (hunico g' hg'))⟩
    have h1 := (heq A C).symm (hassoc A B A C f g₀ h)
    have h2 := hcomp A A C (f.comp g₀) (Aprendiz.id A) h h hfg ((heq A C).refl h)
    exact (heq A C).trans ((heq A C).trans h1 h2) (hid A C h).1
  · intro H
    obtain ⟨⟨g, hg⟩, -⟩ := H A (Aprendiz.id A)
    refine ⟨g, hg, ?_⟩
    have h1 : (f.comp (g.comp f)).Equivalentes f := by
      have k1 := (heq A B).symm (hassoc A B A B f g f)
      have k2 := hcomp A A B (f.comp g) (Aprendiz.id A) f f hg ((heq A B).refl f)
      exact (heq A B).trans ((heq A B).trans k1 k2) (hid A B f).1
    exact (H B f).2 _ _ h1 (hid A B f).2

theorem isomorfismosLearn : IsomorfismosLearn.{u} := by
  refine ⟨fun A B f => caracterizacion f, ⟨?_, negacion_no_es_biyeccion⟩,
    fun A B f => horns_unicos f⟩
  rw [caracterizacion]
  refine ⟨PUnit.unit, fun _ => rfl, Function.bijective_id, fun _ => ?_⟩
  exact Function.Involutive.bijective (f := fun b : Bool => !b) Bool.not_not

end LeanGaia.Isomorfismos
