import LeanGaia.Enunciados.Simplicial.HornsInternosNervios
import LeanGaia.Pruebas.Lifting.UnicidadLevantamiento

/-!
# Q13.2. Horns internos de nervios con dinámica (prueba)

1. **Horns internos.** Si `X` es de Segal estricto y `0 < k < n`, dos morfismos `Δ[n] ⟶ X` que
   coinciden sobre `Λ[n, k]` son iguales: la espina de `Δ[n]` (las aristas `j ⟶ j + 1`) está en
   el horn (`horn.primitiveEdge`), y en un conjunto de Segal estricto un símplice está
   determinado por su espina. La existencia del filler es `Quasicategory.hornFilling`
   (instancia `StrictSegal.quasicategory'`). Así `Λ[n, k].ι` tiene levantamientos únicos contra
   `p.f`: el filler de `s` cumple `ℓ ≫ p.f = t` porque los dos lados extienden `s ≫ p.f`
   a `Δ[n]` en `Y`, que también es de Segal estricto. La parte (3) de Q13.1
   (`unicidadHaceCompatibleElLevantamiento`) pasa eso a `Coalgebra (𝟭 SSet)`. Si `ℓ` es un
   filler simplicial cualquiera del horn de arriba, coincide con el levantamiento de coálgebras
   sobre `Λ[n, k]`, así que es igual a él por la misma unicidad.
2. **Horn externo.** Testigo: una categoría `D` con un único objeto cuyas flechas son
   `e` (identidad), `f`, `g₁`, `g₂`, `h`, `z`, con `f ≫ g₁ = f ≫ g₂ = h` y todo otro producto de
   flechas no idénticas igual a `z`; `T` intercambia `g₁` y `g₂`; `a` y `b` son identidades.
   Es una variante con un solo objeto del testigo sugerido en el issue (tres objetos): el
   enunciado sólo pide una categoría. El 2-símplice `(f, g₁)` de `nerve D` da el filler
   simplicial `ℓ₁`, y `φ` es su restricción a `Λ[2, 0]`, cuyas caras `f` y `h` fija `T`, así
   que `φ` es morfismo de coálgebras. Un levantamiento de coálgebras sería un 2-símplice
   `(a, c)` con `a = f`, `a ≫ c = h` (las caras 2 y 1) y `T c = c` (la cara 0 de la condición
   de coálgebra): `c` sería `g₁` o `g₂`, que `T` no fija.
-/

namespace LeanGaia.HornsInternosNervios

open CategoryTheory CategoryTheory.Endofunctor Simplicial LeanGaia.LevantamientosUnicos

universe u

private lemma yoneda_map {X : SSet.{u}} {m n : ℕ} (g : ⦋m⦌ ⟶ ⦋n⦌) (ℓ : Δ[n] ⟶ X) :
    SSet.yonedaEquiv (SSet.stdSimplex.map g ≫ ℓ) = X.map g.op (SSet.yonedaEquiv ℓ) := by
  rw [SSet.yonedaEquiv_comp, SSet.stdSimplex.yonedaEquiv_map]
  have := congrFun (ℓ.naturality g.op) (SSet.stdSimplex.objEquiv.symm (𝟙 _))
  simp only [types_comp_apply, SSet.stdSimplex.map_apply, Equiv.apply_symm_apply,
    Category.comp_id, Quiver.Hom.unop_op] at this
  exact this

/-- En un conjunto simplicial de Segal estricto, dos morfismos `Δ[n] ⟶ X` que coinciden sobre
un horn interno son iguales (la espina de `Δ[n]` está en el horn). -/
private lemma ext_horn_interno {X : SSet.{u}} [X.IsStrictSegal] {n : ℕ} {k : Fin (n + 1)}
    (h₀ : 0 < k) (hₙ : k < Fin.last n) (m₁ m₂ : Δ[n] ⟶ X)
    (h : Λ[n, k].ι ≫ m₁ = Λ[n, k].ι ≫ m₂) : m₁ = m₂ := by
  obtain _ | _ | n := n
  · rw [Fin.lt_def, Fin.val_last] at hₙ; omega
  · rw [Fin.lt_def] at h₀ hₙ; simp at h₀ hₙ; omega
  apply SSet.yonedaEquiv.injective
  apply (SSet.IsStrictSegal.segal (X := X) (n + 2)).injective
  ext j
  have he : SSet.stdSimplex.map (SimplexCategory.mkOfSucc j) =
      SSet.yonedaEquiv.symm (SSet.horn.primitiveEdge h₀ hₙ j) ≫ Λ[n + 2, k].ι := by
    apply SSet.yonedaEquiv.injective
    rw [SSet.yonedaEquiv_comp, SSet.stdSimplex.yonedaEquiv_map, Equiv.apply_symm_apply]
    ext a
    fin_cases a <;> rfl
  rw [SSet.spine_arrow, SSet.spine_arrow, ← yoneda_map, ← yoneda_map, he, Category.assoc,
    Category.assoc, h]

/-- Los horns internos tienen levantamientos únicos contra morfismos entre conjuntos
simpliciales de Segal estrictos. -/
private lemma levantamientoUnico_horn {X Y : SSet.{u}} [X.IsStrictSegal] [Y.IsStrictSegal]
    (p : X ⟶ Y) {n : ℕ} {k : Fin (n + 1)} (h₀ : 0 < k) (hₙ : k < Fin.last n) :
    LevantamientoUnico Λ[n, k].ι p := by
  intro s t hst
  obtain ⟨ℓ, hℓ⟩ := SSet.Quasicategory.hornFilling h₀ hₙ s
  refine ⟨ℓ, ⟨hℓ.symm, ext_horn_interno h₀ hₙ _ _ (by rw [← Category.assoc, ← hℓ, hst])⟩, ?_⟩
  rintro ℓ' ⟨h₁, -⟩
  exact ext_horn_interno h₀ hₙ _ _ (by rw [h₁, hℓ])

private lemma parte1 : ∀ (X Y : Coalgebra (𝟭 SSet.{u})) [SSet.IsStrictSegal X.V]
      [SSet.IsStrictSegal Y.V]
      (p : X ⟶ Y) (n : ℕ) (k : Fin (n + 1)), 0 < k → k < Fin.last n →
    ∀ (a : (Λ[n, k] : SSet.{u}) ⟶ (Λ[n, k] : SSet.{u})) (b : (Δ[n] : SSet.{u}) ⟶ Δ[n])
      (hab : a ≫ Λ[n, k].ι = Λ[n, k].ι ≫ b),
      let i : (⟨Λ[n, k], a⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ ⟨Δ[n], b⟩ := ⟨Λ[n, k].ι, hab⟩
      LevantamientoUnico i p ∧
      ∀ (f : (⟨Λ[n, k], a⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ X)
        (g : (⟨Δ[n], b⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ Y), f ≫ p = i ≫ g →
        ∀ ℓ : (Δ[n] : SSet.{u}) ⟶ X.V, Λ[n, k].ι ≫ ℓ = f.f →
          ∃ L : (⟨Δ[n], b⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ X, L.f = ℓ ∧ i ≫ L = f ∧ L ≫ p = g := by
  intro X Y _ _ p n k h₀ hₙ a b hab i
  have hU : LevantamientoUnico i p :=
    (unicidadHaceCompatibleElLevantamiento.{u, u + 1} SSet.{u}).2.2 _ _ _ _ i p
      (levantamientoUnico_horn p.f h₀ hₙ)
  refine ⟨hU, fun f g hfg ℓ hℓ => ?_⟩
  obtain ⟨L, ⟨hL₁, hL₂⟩, -⟩ := hU f g hfg
  refine ⟨L, ext_horn_interno h₀ hₙ _ _ ?_, hL₁, hL₂⟩
  rw [hℓ, ← hL₁]
  rfl

/-! ### El testigo de la cláusula (2) -/

/-- La cara `j` de un morfismo `Δ[2] ⟶ Z`, restringido al horn `Λ[2, 0]`. -/
private lemma cara {Z : SSet.{u}} (σ : (Δ[2] : SSet.{u}) ⟶ Z) (j : Fin 3) (hj : j ≠ 0) :
    (Λ[2, 0].ι ≫ σ).app _ (SSet.horn.face 0 j hj) = Z.δ j (SSet.yonedaEquiv σ) := by
  rw [← SSet.horn.yonedaEquiv_ι, ← SSet.yonedaEquiv_comp, SSet.horn.ι_ι_assoc]
  exact yoneda_map (SimplexCategory.δ j) σ

private lemma parte2 : ∃ (D : Type u) (_ : SmallCategory D) (T : D ⥤ D)
      (a : (Λ[2, 0] : SSet.{u}) ⟶ (Λ[2, 0] : SSet.{u})) (b : (Δ[2] : SSet.{u}) ⟶ Δ[2])
      (hab : a ≫ Λ[2, 0].ι = Λ[2, 0].ι ≫ b)
      (φ : (⟨Λ[2, 0], a⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ ⟨nerve D, nerveMap T⟩),
      let i : (⟨Λ[2, 0], a⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ ⟨Δ[2], b⟩ := ⟨Λ[2, 0].ι, hab⟩
      (∃ ℓ : (Δ[2] : SSet.{u}) ⟶ nerve D, Λ[2, 0].ι ≫ ℓ = φ.f) ∧
      ¬ ∃ L : (⟨Δ[2], b⟩ : Coalgebra (𝟭 SSet.{u})) ⟶ ⟨nerve D, nerveMap T⟩, i ≫ L = φ := by
  -- Las etiquetas 0, 1, 2, 3, 4 y 5 representan e, f, g₁, g₂, h y z.
  let comp (i j : Fin 6) : Fin 6 :=
    if i = 0 then j else if j = 0 then i else if i = 1 ∧ (j = 2 ∨ j = 3) then 4 else 5
  let swap := Equiv.swap (2 : Fin 6) 3
  have unidad : ∀ i, comp i 0 = i := by decide
  have asociativa : ∀ i j k, comp (comp i j) k = comp i (comp j k) := by decide
  have preserva : ∀ i j, swap (comp i j) = comp (swap i) (swap j) := by decide
  have sin_fijo : ∀ j, 4 = comp 1 j → j = swap j → False := by decide
  let D := PUnit.{u + 1}
  letI : SmallCategory D :=
    { Hom _ _ := ULift.{u} (Fin 6)
      id _ := ⟨0⟩
      comp i j := ⟨comp i.down j.down⟩
      id_comp _ := rfl
      comp_id i := congrArg ULift.up (unidad i.down)
      assoc i j k := congrArg ULift.up (asociativa i.down j.down k.down) }
  let T : D ⥤ D :=
    { obj x := x
      map i := ⟨swap i.down⟩
      map_id _ := rfl
      map_comp i j := congrArg ULift.up (preserva i.down j.down) }
  let pt : D := PUnit.unit
  let x₁ := ComposableArrows.mk₂ (C := D) (X₀ := pt) (X₁ := pt) (X₂ := pt) (ULift.up 1) (ULift.up 2)
  let ℓ₁ : (Δ[2] : SSet.{u}) ⟶ nerve D := SSet.yonedaEquiv.symm x₁
  have hφ : Λ[2, 0].ι ≫ ℓ₁ ≫ nerveMap T = Λ[2, 0].ι ≫ ℓ₁ := by
    apply SSet.horn.hom_ext
    intro j hj
    rw [cara (ℓ₁ ≫ nerveMap T), cara ℓ₁, SSet.yonedaEquiv_comp, ← SSet.δ_naturality_apply]
    simp only [ℓ₁, Equiv.apply_symm_apply]
    fin_cases j
    · exact absurd rfl hj
    · change (nerveMap T).app _ ((nerve D).δ 1 x₁) = (nerve D).δ 1 x₁
      simp only [x₁, nerve.δ₁_mk₂_eq, nerveMap_app_mk₁]
      rfl
    · change (nerveMap T).app _ ((nerve D).δ 2 x₁) = (nerve D).δ 2 x₁
      simp only [x₁, nerve.δ₂_mk₂_eq, nerveMap_app_mk₁]
      rfl
  refine ⟨D, inferInstance, T, 𝟙 _, 𝟙 _, by simp, ⟨Λ[2, 0].ι ≫ ℓ₁, ?_⟩, ⟨ℓ₁, rfl⟩, ?_⟩
  · simpa using hφ.symm
  · rintro ⟨L, hL⟩
    have hf : Λ[2, 0].ι ≫ L.f = Λ[2, 0].ι ≫ ℓ₁ := congrArg Coalgebra.Hom.f hL
    have hT : L.f = L.f ≫ nerveMap T := by simpa using L.h
    obtain ⟨X₀, X₁, X₂, a, c, hx⟩ := ComposableArrows.mk₂_surjective (SSet.yonedaEquiv L.f)
    have hδ (j : Fin 3) (hj : j ≠ 0) : (nerve D).δ j (SSet.yonedaEquiv ℓ₁) =
        (nerve D).δ j (SSet.yonedaEquiv L.f) := by
      rw [← cara _ j hj, ← cara _ j hj, hf]
    have h₂ := hδ 2 (by decide)
    simp only [hx, ℓ₁, Equiv.apply_symm_apply, x₁, nerve.δ₂_mk₂_eq] at h₂
    have h₁ := hδ 1 (by decide)
    simp only [hx, ℓ₁, Equiv.apply_symm_apply, x₁, nerve.δ₁_mk₂_eq] at h₁
    have h₀ : (nerve D).δ 0 (SSet.yonedaEquiv L.f) =
        (nerve D).δ 0 ((nerveMap T).app _ (SSet.yonedaEquiv L.f)) := by
      rw [← SSet.yonedaEquiv_comp, ← hT]
    rw [← SSet.δ_naturality_apply, hx, nerve.δ₀_mk₂_eq, nerveMap_app_mk₁] at h₀
    let flecha (y : ComposableArrows D 1) : Fin 6 := (y.hom : ULift.{u} (Fin 6)).down
    have ea : 1 = a.down := congrArg flecha h₂
    have ec : 4 = comp a.down c.down := congrArg flecha h₁
    have es : c.down = swap c.down := congrArg flecha h₀
    rw [← ea] at ec
    exact sin_fijo c.down ec es

theorem hornsInternosDeNerviosConDinamica : HornsInternosDeNerviosConDinamica.{u} :=
  ⟨parte1, parte2⟩

end LeanGaia.HornsInternosNervios
