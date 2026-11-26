import LeanGaia.Enunciados.Gluing.EnsamblajeSym2
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Basic

/-!
# Q15.3. Sin preservar el pullback, el ensamblaje no es único (prueba)

0. Con `Types.isPullback_iff`: el cuadrado conmuta (todo va a `Unit`), `(a, b)` está
   determinado por sus dos proyecciones y todo par `(a, b)` es un elemento de `Bool × Bool`.
1. La imagen por `Sym²` no es pullback porque la función `Sym² P → Sym² Bool × Sym² Bool`
   no es inyectiva: `{(f,f),(t,t)}` y `{(f,t),(t,f)}` tienen las dos proyecciones iguales a
   `{f, t}`. Si `Sym²` preservara el límite del diagrama subyacente, por
   `preservesLimit_of_iso_diagram` y `cospanCompIso` preservaría el del cospan de tipos, y
   `Functor.map_isPullback` llevaría el punto 0 a un pullback, contra lo anterior.
2. Compatibilidad es una condición puntual; se reduce a un enunciado sobre todo
   `s(a, b) : Sym2 (Bool × Bool)`, que se cierra con `simp` en los 16 casos de `a` y `b`.
3. Dada `str` compatible, se toma `str'` igual a `antidiagonal` si `str = diagonal` y a
   `diagonal` si no: es compatible y distinta de `str`. Sea `W = (P, str')` con
   `φᵢ = πᵢ` (morfismos de coálgebras por compatibilidad de `str'`). Un `ψ` inducido tendría
   `ψ.f = id` (por sus dos proyecciones), y la condición de morfismo daría `str' = str`.
-/

namespace LeanGaia.EnsamblajeSym2

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits

/-- Compatibilidad, en elementos. -/
private theorem compatible_iff (str : (Bool × Bool) ⟶ Sym2 (Bool × Bool)) :
    Compatible str ↔ ∀ p, Sym2.map Prod.fst (str p) = s(false, true) ∧
      Sym2.map Prod.snd (str p) = s(false, true) := by
  constructor
  · rintro ⟨h₁, h₂⟩ p
    exact ⟨congrFun h₁ p, congrFun h₂ p⟩
  · intro h
    exact ⟨funext fun p => (h p).1, funext fun p => (h p).2⟩

/-- Los valores compatibles, punto por punto. -/
private theorem valor_compatible_iff (z : Sym2 (Bool × Bool)) :
    (Sym2.map Prod.fst z = s(false, true) ∧ Sym2.map Prod.snd z = s(false, true)) ↔
      (z = s((false, false), (true, true)) ∨ z = s((false, true), (true, false))) := by
  induction z using Sym2.ind with
  | h a b =>
    obtain ⟨_ | _, _ | _⟩ := a <;> obtain ⟨_ | _, _ | _⟩ := b <;>
      simp

private theorem caracterizacion (str : (Bool × Bool) ⟶ Sym2 (Bool × Bool)) :
    Compatible str ↔
      ∀ p, str p = s((false, false), (true, true)) ∨ str p = s((false, true), (true, false)) := by
  rw [compatible_iff]
  exact forall_congr' fun p => valor_compatible_iff (str p)

private theorem compatible_diagonal : Compatible diagonal :=
  (caracterizacion _).2 fun _ => Or.inl rfl

private theorem compatible_antidiagonal : Compatible antidiagonal :=
  (caracterizacion _).2 fun _ => Or.inr rfl

private theorem diagonal_ne_antidiagonal : diagonal ≠ antidiagonal := by
  intro h
  have : s((false, false), (true, true)) = s((false, true), (true, false)) :=
    congrFun h (false, false)
  rcases Sym2.eq_iff.1 this with h | h <;> simp at h

private theorem es_pullback : IsPullback pr₁ pr₂ haciaInterfaz.f haciaInterfaz.f := by
  rw [Types.isPullback_iff]
  refine ⟨rfl, ?_, ?_⟩
  · rintro ⟨a, b⟩ ⟨c, d⟩ ⟨h₁, h₂⟩
    exact Prod.ext h₁ h₂
  · intro a b _
    exact ⟨(a, b), rfl, rfl⟩

private theorem no_es_pullback_imagen :
    ¬ IsPullback (funtorSym2.map pr₁) (funtorSym2.map pr₂)
      (funtorSym2.map haciaInterfaz.f) (funtorSym2.map haciaInterfaz.f) := by
  rw [Types.isPullback_iff]
  rintro ⟨-, hiny, -⟩
  have := hiny (s((false, false), (true, true))) (s((false, true), (true, false)))
    ⟨rfl, show s(false, true) = s(true, false) from Sym2.eq_swap⟩
  rcases Sym2.eq_iff.1 this with h | h <;> simp at h

private theorem no_preserva :
    ¬ PreservesLimit (cospan haciaInterfaz haciaInterfaz ⋙ Coalgebra.forget funtorSym2)
      funtorSym2 := by
  intro hP
  haveI : PreservesLimit (cospan haciaInterfaz.f haciaInterfaz.f) funtorSym2 :=
    preservesLimit_of_iso_diagram funtorSym2
      (cospanCompIso (Coalgebra.forget funtorSym2) haciaInterfaz haciaInterfaz)
  -- la instancia se pasa a mano: la búsqueda no la encuentra sola
  exact no_es_pullback_imagen
    (@CategoryTheory.Functor.map_isPullback _ _ _ _ funtorSym2 _ _ _ _ _ _ _ _ this es_pullback)

private theorem sin_morfismo_inducido (str : (Bool × Bool) ⟶ Sym2 (Bool × Bool))
    (_hstr : Compatible str) :
    ∃ (W : Coalgebra funtorSym2.{0}) (φ₁ φ₂ : W ⟶ modulo),
      φ₁ ≫ haciaInterfaz = φ₂ ≫ haciaInterfaz ∧
      ¬ ∃ ψ : W ⟶ Coalgebra.mk (Bool × Bool) str,
        Coalgebra.Hom.f ψ ≫ pr₁ = Coalgebra.Hom.f φ₁ ∧
          Coalgebra.Hom.f ψ ≫ pr₂ = Coalgebra.Hom.f φ₂ := by
  classical
  -- una estructura compatible distinta de `str`
  obtain ⟨str', hcomp, hne⟩ : ∃ str', Compatible str' ∧ str' ≠ str := by
    by_cases h : str = diagonal
    · exact ⟨antidiagonal, compatible_antidiagonal, h ▸ diagonal_ne_antidiagonal.symm⟩
    · exact ⟨diagonal, compatible_diagonal, fun h' => h h'.symm⟩
  let W : Coalgebra funtorSym2.{0} := Coalgebra.mk (Bool × Bool) str'
  let φ₁ : W ⟶ modulo := { f := pr₁, h := hcomp.1 }
  let φ₂ : W ⟶ modulo := { f := pr₂, h := hcomp.2 }
  refine ⟨W, φ₁, φ₂, Coalgebra.Hom.ext rfl, ?_⟩
  rintro ⟨ψ, h₁, h₂⟩
  have hid : ψ.f = 𝟙 (Bool × Bool) := by
    funext p
    exact Prod.ext (congrFun h₁ p) (congrFun h₂ p)
  apply hne
  have hψ := ψ.h
  rw [hid, CategoryTheory.Functor.map_id, Category.comp_id, Category.id_comp] at hψ
  exact hψ

theorem ensamblajeNoUnicoSinPreservacion : EnsamblajeNoUnicoSinPreservacion :=
  ⟨es_pullback, no_es_pullback_imagen, no_preserva, compatible_diagonal,
    compatible_antidiagonal, diagonal_ne_antidiagonal, caracterizacion,
    sin_morfismo_inducido⟩

end LeanGaia.EnsamblajeSym2
