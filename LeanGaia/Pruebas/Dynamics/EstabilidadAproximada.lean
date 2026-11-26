import LeanGaia.Enunciados.Dynamics.EstabilidadAproximada

/-!
# T8. Estabilidad ante incompatibilidad aproximada (prueba)

Sea `d_n = d(r T_X^n x, T_Y^n r x)`. Por la desigualdad triangular, la hipótesis en el punto
`T_X^n x` y la `q`-Lipschitz de `T_Y`,
`d_{n+1} ≤ d(r T_X (T_X^n x), T_Y r (T_X^n x)) + d(T_Y r (T_X^n x), T_Y (T_Y^n r x)) ≤ ε + q d_n`,
y por inducción `d_n ≤ ε (1 − q^n)/(1 − q)`, pues `ε + q ε (1 − q^n)/(1 − q) = ε (1 − q^{n+1})/(1 − q)`.

Con puntos fijos, `d = d(r x*, y*) = d(r T_X x*, T_Y y*) ≤ ε + q d`, de donde
`(1 − q) d ≤ ε` y `d ≤ ε/(1 − q)`.
-/

namespace LeanGaia.Estabilidad

universe u v

/-- Paso común: `d(r (T_X z), T_Y w) ≤ ε + q · d(r z, w)`. -/
private lemma paso {X : Type u} {Y : Type v} [MetricSpace Y] {r : X → Y} {TX : X → X}
    {TY : Y → Y} {q : NNReal} {ε : ℝ} (hT : ContractingWith q TY)
    (hε : ∀ x, dist (r (TX x)) (TY (r x)) ≤ ε) (z : X) (w : Y) :
    dist (r (TX z)) (TY w) ≤ ε + q * dist (r z) w :=
  (dist_triangle _ (TY (r z)) _).trans (add_le_add (hε z) (hT.2.dist_le_mul _ _))

theorem estabilidadAproximada : EstabilidadAproximada.{u, v} := by
  intro X Y _ r TX TY q ε hT hε
  have hq : (q : ℝ) < 1 := by exact_mod_cast hT.1
  have h1q : 0 < 1 - (q : ℝ) := by linarith
  refine ⟨fun n x => ?_, fun xs ys hx hy => ?_⟩
  · induction n with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
      refine (paso hT hε _ _).trans (le_of_le_of_eq
        (add_le_add le_rfl (mul_le_mul_of_nonneg_left ih q.2)) ?_)
      field_simp
      ring
  · have h := paso hT hε xs ys
    rw [hx.eq, hy.eq] at h
    rw [le_div_iff₀ h1q]
    nlinarith

end LeanGaia.Estabilidad
