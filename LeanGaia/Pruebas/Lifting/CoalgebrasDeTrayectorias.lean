import LeanGaia.Enunciados.Lifting.CoalgebrasDeTrayectorias
import Mathlib.CategoryTheory.LiftingProperties.Adjunction

/-!
# Q13.3. Coálgebras de trayectorias: levantar sin obstrucción (prueba)

1. La componente `n`-ésima de `trayectoria A h` es `aⁿ ≫ h`, así que
   `a ≫ trayectoria A h = trayectoria A h ≫ desplazamiento Z` (las dos tienen componente
   `aⁿ⁺¹ ≫ h`): la trayectoria es morfismo de coálgebras. Recíprocamente, si
   `φ : (A, a) ⟶ R(Z)` es morfismo de coálgebras, por inducción en `n`,
   `aⁿ ≫ φ.f ≫ π₀ = φ.f ≫ πₙ`, de modo que `φ` es la trayectoria de `φ.f ≫ π₀`. Con eso,
   `h ↦ trayectoria A h` y `φ ↦ φ.f ≫ π₀` son inversas, naturales en `A` y en `Z`, y
   `Adjunction.mkOfHomEquiv` da la adjunción `olvido ⊣ R`.
2. Es `Adjunction.hasLiftingProperty_iff` aplicada a esa adjunción.
3. Se rellena el cuerno `f.f ≫ π₀ : Λ[n + 1, k] ⟶ Z` con `SSet.KanComplex.hornFilling`, se
   obtiene `σ : Δ[n + 1] ⟶ Z`, y `g` es el morfismo de coálgebras que le corresponde por la
   adjunción. Que `i ≫ g = f` sale de la naturalidad de la biyección en la coálgebra.

Sigue el borrador del comentario del issue #122.
-/

namespace LeanGaia.Trayectorias

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits Simplicial

universe w v u

section
variable {C : Type u} [Category.{v} C]

private lemma pow_succ_comp (A : Coalgebra (𝟭 C)) (n : ℕ) :
    End.asHom (End.of A.str ^ (n + 1)) = A.str ≫ End.asHom (End.of A.str ^ n) := by
  rw [pow_succ]; rfl

variable [HasProductsOfShape ℕ C]

private lemma tray_π (A : Coalgebra (𝟭 C)) {Z : C} (h : A.V ⟶ Z) (n : ℕ) :
    trayectoria A h ≫ Pi.π (fun _ : ℕ => Z) n = End.asHom (End.of A.str ^ n) ≫ h := by
  exact Limits.Pi.lift_π _ _

private lemma tray_h (A : Coalgebra (𝟭 C)) {Z : C} (h : A.V ⟶ Z) :
    A.str ≫ trayectoria A h = trayectoria A h ≫ desplazamiento Z := by
  apply Limits.Pi.hom_ext; intro n
  have h1 := tray_π A h n
  have h2 := tray_π A h (n + 1)
  rw [pow_succ_comp] at h2
  simp only [Functor.id_obj, Category.assoc] at *
  simp only [h1, desplazamiento, Limits.Pi.lift_π, h2]

private lemma hom_π (A : Coalgebra (𝟭 C)) {Z : C} (φ : A ⟶ coalgebraDeTrayectorias Z)
    (n : ℕ) :
    End.asHom (End.of A.str ^ n) ≫ φ.f ≫ Pi.π (fun _ : ℕ => Z) 0 =
      φ.f ≫ Pi.π (fun _ : ℕ => Z) n := by
  induction n with
  | zero => exact Category.id_comp _
  | succ n ih =>
    have := φ.h
    simp only [Functor.id_map, Functor.id_obj] at this
    rw [pow_succ_comp]
    simp only [Functor.id_obj, Category.assoc] at *
    rw [ih, ← Category.assoc, this, Category.assoc]
    simp [coalgebraDeTrayectorias, desplazamiento, Limits.Pi.lift_π]

/-- La adjunción `olvido ⊣ R`, con biyección `h ↦ trayectoria A h`. -/
private noncomputable def adj : Coalgebra.forget (𝟭 C) ⊣ funtorDeTrayectorias C :=
  Adjunction.mkOfHomEquiv
    { homEquiv := fun A Z =>
        { toFun := fun h => ⟨trayectoria A h, tray_h A h⟩
          invFun := fun φ => φ.f ≫ Pi.π (fun _ : ℕ => Z) 0
          left_inv := fun h => by
            change trayectoria A h ≫ _ = h
            rw [tray_π]; exact Category.id_comp _
          right_inv := fun φ => by
            ext
            apply Limits.Pi.hom_ext; intro n
            change trayectoria A _ ≫ _ = _
            rw [tray_π]; exact hom_π A φ n }
      homEquiv_naturality_left_symm := by
        intro A B Z f g
        exact Category.assoc _ _ _
      homEquiv_naturality_right := by
        intro A Z W f g
        ext
        apply Limits.Pi.hom_ext; intro n
        show trayectoria A (f ≫ g) ≫ _ = (trayectoria A f ≫ Limits.Pi.map fun _ => g) ≫ _
        have h1 := tray_π A f n
        simp [tray_π]
        rw [← Category.assoc (trayectoria A f), h1, Category.assoc] }

end

theorem coalgebrasDeTrayectorias : CoalgebrasDeTrayectorias.{w, v, u} := by
  refine ⟨fun C _ _ => ⟨⟨adj, fun A Z h => by simp [adj]; rfl⟩, fun A B i Z W q => ?_⟩, ?_⟩
  · exact (Adjunction.hasLiftingProperty_iff adj i q).symm
  · intro Z _ n k a b hab f i
    obtain ⟨σ, hσ⟩ := SSet.KanComplex.hornFilling (f.f ≫ Pi.π (fun _ : ℕ => Z) 0)
    refine ⟨adj.homEquiv _ _ σ, ?_⟩
    apply (adj.homEquiv _ _).symm.injective
    have := adj.homEquiv_naturality_left_symm i (adj.homEquiv _ _ σ)
    rw [Equiv.symm_apply_apply] at this
    refine this.trans ?_
    refine Eq.trans ?_ (show f.f ≫ Pi.π (fun _ : ℕ => Z) 0 = _ from by simp [adj]; rfl)
    exact hσ.symm

end LeanGaia.Trayectorias
