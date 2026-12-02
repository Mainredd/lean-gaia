import LeanGaia.Enunciados.Lifting.CoalgebrasDeTrayectorias
import Mathlib.CategoryTheory.LiftingProperties.Adjunction

/-!
# Q13.3. Coálgebras de trayectorias y levantamientos por adjunción (prueba)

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
   adjunción. Basta comprobar `i ≫ g = f` en la componente cero, que es la ecuación de `σ`.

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

private lemma tray_π_cero (A : Coalgebra (𝟭 C)) {Z : C} (h : A.V ⟶ Z) :
    trayectoria A h ≫ Pi.π (fun _ : ℕ => Z) 0 = h :=
  (tray_π A h 0).trans (Category.id_comp _)

private lemma hom_ext_π_cero {A : Coalgebra (𝟭 C)} {Z : C} {φ ψ : A ⟶ coalgebraDeTrayectorias Z}
    (h : φ.f ≫ Pi.π (fun _ : ℕ => Z) 0 = ψ.f ≫ Pi.π _ 0) : φ = ψ := by
  apply Coalgebra.Hom.ext
  apply Limits.Pi.hom_ext
  intro n
  calc
    _ = End.asHom (End.of A.str ^ n) ≫ φ.f ≫ Pi.π _ 0 := (hom_π A φ n).symm
    _ = End.asHom (End.of A.str ^ n) ≫ ψ.f ≫ Pi.π _ 0 := congrArg (_ ≫ ·) h
    _ = _ := hom_π A ψ n

end

theorem coalgebrasDeTrayectorias : CoalgebrasDeTrayectorias.{w, v, u} := by
  constructor
  · intro C _ _
    let adj : Coalgebra.forget (𝟭 C) ⊣ funtorDeTrayectorias C :=
      Adjunction.mkOfHomEquiv
        { homEquiv := fun A Z =>
            { toFun := fun h => ⟨trayectoria A h, tray_h A h⟩
              invFun := fun φ => φ.f ≫ Pi.π (fun _ : ℕ => Z) 0
              left_inv := fun h => tray_π_cero A h
              right_inv := fun _ => hom_ext_π_cero (tray_π_cero A _) }
          homEquiv_naturality_left_symm := fun f g => Category.assoc f.f g.f _
          homEquiv_naturality_right := by
            intro A Z W f g
            apply hom_ext_π_cero
            change trayectoria A (f ≫ g) ≫ _ = (trayectoria A f ≫ Limits.Pi.map fun _ => g) ≫ _
            rw [tray_π_cero, Category.assoc, Limits.Pi.map_π, ← Category.assoc, tray_π_cero] }
    refine ⟨⟨adj, fun A Z h => by simp [adj]; rfl⟩, ?_⟩
    intro A B i Z W q
    exact (Adjunction.hasLiftingProperty_iff adj i q).symm
  · intro Z _ n k a b hab f i
    let B : Coalgebra (𝟭 SSet.{w}) := ⟨Δ[n + 1], b⟩
    obtain ⟨σ, hσ⟩ := SSet.KanComplex.hornFilling (f.f ≫ Pi.π (fun _ : ℕ => Z) 0)
    refine ⟨⟨trayectoria B σ, tray_h B σ⟩, hom_ext_π_cero ?_⟩
    change (i.f ≫ trayectoria B σ) ≫ _ = _
    rw [Category.assoc, tray_π_cero]
    exact hσ.symm

end LeanGaia.Trayectorias
