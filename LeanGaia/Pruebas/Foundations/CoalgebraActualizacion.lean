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
   evaluando en `a₀` y algún `b`. (a) sale de (b) o de (c), con el isomorfismo identidad.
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

/-- Un aprendiz sin parámetros con implementación y pedido constantes. -/
private def constante (b₀ : B) (a₀ : A) : Aprendiz A B where
  P := PUnit
  I _ _ := b₀
  U p _ _ := p
  r _ _ _ := a₀

/-- (3b) Cambiar sólo `I` puede romper la equivalencia. -/
private lemma no_determina_I (a₀ : A) (b₀ b₁ : B) (hb : b₀ ≠ b₁) :
    ¬ (constante b₀ a₀).Equivalentes { constante b₀ a₀ with I := fun _ _ => b₁ } := by
  rintro ⟨e, he⟩
  exact hb ((he PUnit.unit a₀ b₀).1).symm

/-- (3c) Cambiar sólo `r` puede romper la equivalencia. -/
private lemma no_determina_r (a₀ a₁ : A) (b₀ : B) (ha : a₀ ≠ a₁) :
    ¬ (constante b₀ a₀).Equivalentes { constante b₀ a₀ with r := fun _ _ _ => a₁ } := by
  rintro ⟨e, he⟩
  exact ha ((he PUnit.unit a₀ b₀).2.2).symm

theorem coalgebraActualizacionPierde : CoalgebraActualizacionPierde.{u} := by
  intro A B
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro L L' f
    constructor
    · rintro ⟨φ, rfl⟩
      exact (condicion_iff L L' φ.f).1 φ.h
    · intro h
      exact ⟨⟨f, (condicion_iff L L' f).2 h⟩, rfl⟩
  · rintro L L' ⟨e, he⟩
    exact ⟨Coalgebra.isoMk (Equiv.toIso e) ((condicion_iff L L' e).2 fun p a b => (he p a b).2.1)⟩
  · rintro (⟨⟨a₀⟩, hB⟩ | ⟨hA, ⟨b₀⟩⟩)
    · obtain ⟨b₀, b₁, hb⟩ := hB.exists_pair_ne
      exact ⟨constante b₀ a₀, { constante b₀ a₀ with I := fun _ _ => b₁ }, ⟨Iso.refl _⟩,
        no_determina_I a₀ b₀ b₁ hb⟩
    · obtain ⟨a₀, a₁, ha⟩ := hA.exists_pair_ne
      exact ⟨constante b₀ a₀, { constante b₀ a₀ with r := fun _ _ _ => a₁ }, ⟨Iso.refl _⟩,
        no_determina_r a₀ a₁ b₀ ha⟩
  · rintro ⟨a₀⟩ hB
    obtain ⟨b₀, b₁, hb⟩ := hB.exists_pair_ne
    exact ⟨constante b₀ a₀, fun _ _ => b₁, no_determina_I a₀ b₀ b₁ hb⟩
  · rintro hA ⟨b₀⟩
    obtain ⟨a₀, a₁, ha⟩ := hA.exists_pair_ne
    exact ⟨constante b₀ a₀, fun _ _ _ => a₁, no_determina_r a₀ a₁ b₀ ha⟩

end LeanGaia.CoalgebraActualizacion
