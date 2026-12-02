import LeanGaia.Enunciados.Foundations.CoalgebraActualizacion

/-!
# Q1.2. La coálgebra de actualización y lo que pierde (prueba)

1. En `funtorActualizacion A B = coyoneda.obj (op (A × B))`, `F.map f` es componer con `f`; la
   ecuación de morfismo `c_U ≫ F f = f ≫ c_{U'}`, evaluada en `p` y en `(a, b)`, es
   `f (U p a b) = U' (f p) a b` (lema `condicion_iff`).
2. Una equivalencia `e` de aprendices conmuta con las actualizaciones, así que por el punto 1
   da un isomorfismo de coálgebras con `Coalgebra.isoMk (Equiv.toIso e)`.
3. Con `P = PUnit`, `U` trivial, una implementación constante `b₀` y un pedido constante `a₀`:
   (b) cambiar `I` por la constante `b₁ ≠ b₀` da un aprendiz con la misma coálgebra de
   actualización (por definición, sólo depende de `P` y `U`) y no equivalente, porque una
   equivalencia obligaría a `b₁ = b₀` en cualquier `a`; (c) igual con `r` y `a₁ ≠ a₀`,
   evaluando en `a₀` y algún `b`. Así se obtiene la suficiencia de (a) con el isomorfismo
   identidad. En la otra dirección, un isomorfismo ya respeta `U`. Una vez dados `a` y `b`,
   si falla la disyunción ambos tipos son subsingleton y también se preservan `I` y `r`.
-/

namespace LeanGaia.CoalgebraActualizacion

open CategoryTheory CategoryTheory.Endofunctor
open LeanGaia.Retropropagacion

universe u

variable {A B : Type u}

/-- La ecuación de morfismo de coálgebras de actualización para `f : L.P → L'.P` equivale a
que `f` conmute con las actualizaciones. -/
private lemma condicion_iff (L L' : Aprendiz A B) (f : L.P → L'.P) :
    ((coalgebraActualizacion L).str ≫ (funtorActualizacion A B).map f =
        (f : (coalgebraActualizacion L).V ⟶ (coalgebraActualizacion L').V) ≫
          (coalgebraActualizacion L').str) ↔
      ∀ p a b, L'.U (f p) a b = f (L.U p a b) := by
  constructor
  · intro h p a b
    have hp : (fun ab : A × B => f (L.U p ab.1 ab.2)) =
        fun ab : A × B => L'.U (f p) ab.1 ab.2 := congrFun h p
    exact (congrFun hp (a, b)).symm
  · intro h
    funext p
    change (fun ab : A × B => f (L.U p ab.1 ab.2)) = fun ab : A × B => L'.U (f p) ab.1 ab.2
    funext ab
    exact (h p ab.1 ab.2).symm

theorem coalgebraActualizacionPierde : CoalgebraActualizacionPierde.{u} := by
  intro A B
  let constante (b₀ : B) (a₀ : A) : Aprendiz A B :=
    ⟨PUnit, fun _ _ => b₀, fun p _ _ => p, fun _ _ _ => a₀⟩
  have pierdeI : Nonempty A → Nontrivial B →
      ∃ (L : Aprendiz A B) (I' : L.P → A → B), ¬ L.Equivalentes { L with I := I' } := by
    rintro ⟨a₀⟩ hB
    obtain ⟨b₀, b₁, hb⟩ := hB.exists_pair_ne
    refine ⟨constante b₀ a₀, fun _ _ => b₁, ?_⟩
    rintro ⟨e, he⟩
    exact hb ((he PUnit.unit a₀ b₀).1).symm
  have pierdeR : Nontrivial A → Nonempty B →
      ∃ (L : Aprendiz A B) (r' : L.P → A → B → A), ¬ L.Equivalentes { L with r := r' } := by
    rintro hA ⟨b₀⟩
    obtain ⟨a₀, a₁, ha⟩ := hA.exists_pair_ne
    refine ⟨constante b₀ a₀, fun _ _ _ => a₁, ?_⟩
    rintro ⟨e, he⟩
    exact ha ((he PUnit.unit a₀ b₀).2.2).symm
  refine ⟨?_, ?_, ⟨?_, ?_⟩, pierdeI, pierdeR⟩
  · intro L L' f
    constructor
    · rintro ⟨φ, rfl⟩
      exact (condicion_iff L L' φ.f).1 φ.h
    · intro h
      exact ⟨⟨f, (condicion_iff L L' f).2 h⟩, rfl⟩
  · rintro L L' ⟨e, he⟩
    exact ⟨Coalgebra.isoMk (Equiv.toIso e) ((condicion_iff L L' e).2 fun p a b => (he p a b).2.1)⟩
  · rintro (⟨hA, hB⟩ | ⟨hA, hB⟩)
    · obtain ⟨L, I', h⟩ := pierdeI hA hB
      exact ⟨L, { L with I := I' }, ⟨Iso.refl _⟩, h⟩
    · obtain ⟨L, r', h⟩ := pierdeR hA hB
      exact ⟨L, { L with r := r' }, ⟨Iso.refl _⟩, h⟩
  · rintro ⟨L, L', ⟨i⟩, hne⟩
    by_contra h
    apply hne
    refine ⟨((Coalgebra.forget _).mapIso i).toEquiv, fun p a b => ?_⟩
    haveI : Subsingleton B := not_nontrivial_iff_subsingleton.mp fun hB => h (.inl ⟨⟨a⟩, hB⟩)
    haveI : Subsingleton A := not_nontrivial_iff_subsingleton.mp fun hA => h (.inr ⟨hA, ⟨b⟩⟩)
    exact ⟨Subsingleton.elim _ _, (condicion_iff L L' i.hom.f).1 i.hom.h p a b,
      Subsingleton.elim _ _⟩

end LeanGaia.CoalgebraActualizacion
