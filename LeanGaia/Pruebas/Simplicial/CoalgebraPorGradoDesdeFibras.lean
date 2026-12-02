import LeanGaia.Enunciados.Simplicial.CoalgebraPorGradoDesdeFibras
import LeanGaia.Pruebas.Simplicial.CoalgebraPorGrado
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Preserves.Shapes.Products

/-!
# Q6.3. Cuándo una coálgebra por grado viene de una por símplice (prueba)

Para un `q` fijo, las fibras estables forman un diagrama en coálgebras. Sus inclusiones dan
un coproducto en cada grado porque la suma disjunta de todas las fibras es `S_n` y el olvido
crea colímites (Q6.1). La comparación con la extensión de Kan de Q6.2 es entonces un
isomorfismo en cada grado. En la recíproca, cada componente de `α` se factoriza por la fibra
que tiene por imagen. Su ecuación de morfismo de coálgebras prueba la estabilidad de la fibra.

Para la cláusula existencial, Q6.2 y la preservación de coproductos por el olvido identifican
`S_n` con la suma disjunta de los `M(n, σ)`. La primera proyección da el morfismo `q`.
-/

namespace LeanGaia.Coalgebras

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits

universe w

variable {F : Type w ⥤ Type w} {X : SSet.{w}} {S : SimplexCategoryᵒᵖ ⥤ Coalgebra F}

/-- `F(ι)` es inyectiva si la fibra no es vacía: `ι` tiene inversa a izquierda. -/
private lemma inyectiva_F_val {A : Type w} {p : A → Prop} (t0 : {a // p a}) :
    Function.Injective (F.map (Subtype.val : {a // p a} → A)) := by
  classical
  let r : A ⟶ {a // p a} := fun a => if h : p a then ⟨a, h⟩ else t0
  have hr : (Subtype.val : {a // p a} → A) ≫ r = 𝟙 _ := by
    funext t
    simp [r, t.2]
  intro x y hxy
  have := congrArg (F.map r) hxy
  rwa [← FunctorToTypes.map_comp_apply, ← FunctorToTypes.map_comp_apply, hr,
    FunctorToTypes.map_id_apply, FunctorToTypes.map_id_apply] at this

/-- La comparación con la extensión de Q6.2 es un isomorfismo si ambos coconos
son coproductos en cada grado. -/
private lemma kan_de_coproductos {M : X.Elements ⥤ Coalgebra F}
    {α : M ⟶ CategoryOfElements.π X ⋙ S}
    (hα : ∀ n : SimplexCategoryᵒᵖ,
      Nonempty (IsColimit (Cofan.mk (S.obj n) fun σ : X.obj n => α.app ⟨n, σ⟩))) :
    S.IsLeftKanExtension α := by
  obtain ⟨hLan, coproductos⟩ :=
    ((coalgebraPorGrado.{w, w, w + 1} (Type w) F).1 X (fun _ => inferInstance)).1 M
  let G := (CategoryOfElements.π X).leftKanExtension M
  let β := (CategoryOfElements.π X).leftKanExtensionUnit M
  let γ := G.descOfIsLeftKanExtension β S α
  apply (Functor.isLeftKanExtension_iff_isIso γ β α (G.descOfIsLeftKanExtension_fac β S α)).2
  suffices ∀ n, IsIso (γ.app n) from NatIso.isIso_of_isIso_app γ
  intro n
  let c := Cofan.mk (S.obj n) fun σ : X.obj n => α.app ⟨n, σ⟩
  let hG := (coproductos G β inferInstance n).some
  have hγ : γ.app n = hG.desc c :=
    hG.uniq c _ fun ⟨σ⟩ => G.descOfIsLeftKanExtension_fac_app β S α ⟨n, σ⟩
  rw [hγ]
  exact hG.nonempty_isColimit_iff_isIso_desc.mp (hα n)

/-- Las inclusiones de las fibras estables presentan a `S` como extensión de Kan. -/
private lemma diagrama_de_fibras (q : S ⋙ Coalgebra.forget F ⟶ X) (h : FibrasSubcoalgebras S q) :
    ∃ (M : X.Elements ⥤ Coalgebra F) (α : M ⟶ CategoryOfElements.π X ⋙ S),
      S.IsLeftKanExtension α ∧ ∀ (n : SimplexCategoryᵒᵖ) (σ : X.obj n),
        Function.Injective (α.app ⟨n, σ⟩).f ∧
        Set.range (α.app ⟨n, σ⟩).f = {s | q.app n s = σ} := by
  let Fib (e : X.Elements) := {t : (S.obj e.1).V // q.app e.1 t = e.2}
  let estr (e : X.Elements) (t : Fib e) : F.obj (Fib e) := (h e.1 e.2 t.1 t.2).choose
  have hestr (e : X.Elements) (t : Fib e) :
      F.map Subtype.val (estr e t) = (S.obj e.1).str t.1 := (h e.1 e.2 t.1 t.2).choose_spec
  let restr {a b : X.Elements} (g : a ⟶ b) (t : Fib a) : Fib b :=
    ⟨(S.map g.1).f t.1, calc
      _ = X.map g.1 (q.app a.1 t.1) := congrFun (q.naturality g.1) t.1
      _ = b.2 := by rw [t.2, g.2]⟩
  let M : X.Elements ⥤ Coalgebra F :=
    { obj e := ⟨Fib e, estr e⟩
      map {a b} g := ⟨restr g, by
        funext t
        apply inyectiva_F_val (restr g t)
        change F.map Subtype.val (F.map (restr g) (estr a t)) =
          F.map Subtype.val (estr b (restr g t))
        have hv : restr g ≫ (Subtype.val : Fib b → _) = Subtype.val ≫ (S.map g.1).f := rfl
        rw [hestr, ← FunctorToTypes.map_comp_apply, hv, FunctorToTypes.map_comp_apply, hestr]
        exact congrFun (S.map g.1).h t.1⟩
      map_id a := by ext t; simp [restr]
      map_comp f g := by ext t; simp [restr] }
  let α : M ⟶ CategoryOfElements.π X ⋙ S :=
    { app e := ⟨Subtype.val, by funext t; exact hestr e t⟩
      naturality _ _ _ := rfl }
  refine ⟨M, α, kan_de_coproductos (fun n => ?_),
    fun _ _ => ⟨Subtype.val_injective, Subtype.range_coe_subtype⟩⟩
  letI := (colimitesDeCoalgebras.{w, w, w, w + 1} (Type w) F).2.1.some
  refine ⟨isColimitOfIsColimitCofanMkObj (Coalgebra.forget F) _ _ ?_⟩
  apply Nonempty.some
  apply (Cofan.nonempty_isColimit_iff_bijective_fromSigma _).2
  exact (Equiv.sigmaFiberEquiv (q.app n)).bijective

/-- Una imagen de un morfismo de coálgebras es estable para cualquier endofuntor de tipos. -/
private lemma fibras_de_imagen (q : S ⋙ Coalgebra.forget F ⟶ X) {M : X.Elements ⥤ Coalgebra F}
    (α : M ⟶ CategoryOfElements.π X ⋙ S)
    (imagen : ∀ (n : SimplexCategoryᵒᵖ) (σ : X.obj n),
      Set.range (α.app ⟨n, σ⟩).f = {s | q.app n s = σ}) : FibrasSubcoalgebras S q := by
  intro n σ s hs
  have hr (x) : x ∈ Set.range (α.app ⟨n, σ⟩).f ↔ q.app n x = σ := by
    rw [imagen]
    rfl
  obtain ⟨t, rfl⟩ := (hr s).2 hs
  let r : (M.obj ⟨n, σ⟩).V ⟶ {x : (S.obj n).V // q.app n x = σ} :=
    fun y => ⟨(α.app ⟨n, σ⟩).f y, (hr _).1 ⟨y, rfl⟩⟩
  refine ⟨F.map r ((M.obj ⟨n, σ⟩).str t), ?_⟩
  rw [← FunctorToTypes.map_comp_apply]
  exact congrFun (α.app ⟨n, σ⟩).h t

/-- Dirección (a) ⇒ (b): de una extensión de Kan, las fibras de la descomposición en sumas. -/
private lemma fibras_de_kan {M : X.Elements ⥤ Coalgebra F}
    {α : M ⟶ CategoryOfElements.π X ⋙ S} (hα : S.IsLeftKanExtension α) :
    ∃ q : S ⋙ Coalgebra.forget F ⟶ X, FibrasSubcoalgebras S q := by
  have hcof : ∀ n : SimplexCategoryᵒᵖ,
      IsColimit (Cofan.mk (S.obj n) fun σ : X.obj n => α.app (X.elementsMk n σ)) := fun n =>
    (((coalgebraPorGrado.{w, w, w + 1} (Type w) F).1 X (fun _ => inferInstance)).1 M).2
      S α hα n |>.some
  have pres : ∀ n : SimplexCategoryᵒᵖ,
      PreservesColimitsOfShape (Discrete (X.obj n)) (Coalgebra.forget F) := fun n =>
    ((colimitesDeCoalgebras.{w, w, w, w + 1} (Type w) F).2.2 _ inferInstance).2
  have hT : ∀ n : SimplexCategoryᵒᵖ,
      IsColimit (Cofan.mk (S.obj n).V fun σ : X.obj n => (α.app (X.elementsMk n σ)).f) :=
    fun n => isColimitCofanMkObjOfIsColimit (Coalgebra.forget F) _ _ (hcof n)
  let e (n : SimplexCategoryᵒᵖ) : (Σ σ : X.obj n, (M.obj ⟨n, σ⟩).V) ≃ (S.obj n).V :=
    CofanTypes.equivOfIsColimit ((Cofan.isColimit_cofanTypes_iff _).2 ⟨hT n⟩)
  have indice (n : SimplexCategoryᵒᵖ) (σ : X.obj n) (t : (M.obj ⟨n, σ⟩).V) :
      ((e n).symm ((α.app ⟨n, σ⟩).f t)).1 = σ :=
    congrArg Sigma.fst ((e n).symm_apply_apply ⟨σ, t⟩)
  let q : S ⋙ Coalgebra.forget F ⟶ X :=
    { app n s := ((e n).symm s).1
      naturality n m f := by
        funext s
        obtain ⟨⟨σ, t⟩, rfl⟩ := (e n).surjective s
        let g := CategoryOfElements.homMk (X.elementsMk n σ) (X.elementsMk m (X.map f σ)) f rfl
        have hnat : (S.map f).f ((α.app ⟨n, σ⟩).f t) =
            (α.app ⟨m, X.map f σ⟩).f ((M.map g).f t) :=
          (congrFun (congrArg Coalgebra.Hom.f (α.naturality g)) t).symm
        change ((e m).symm ((S.map f).f ((α.app ⟨n, σ⟩).f t))).1 =
          X.map f (((e n).symm ((α.app ⟨n, σ⟩).f t)).1)
        rw [hnat, indice, indice] }
  refine ⟨q, fibras_de_imagen q α (fun n σ => ?_)⟩
  ext s
  constructor
  · rintro ⟨t, rfl⟩
    exact indice n σ t
  · obtain ⟨⟨τ, t⟩, rfl⟩ := (e n).surjective s
    change ((e n).symm (e n ⟨τ, t⟩)).1 = σ → _
    rw [Equiv.symm_apply_apply]
    rintro rfl
    exact ⟨t, rfl⟩

theorem coalgebraPorGradoDesdeFibras : CoalgebraPorGradoDesdeFibras.{w} := by
  intro F X S
  refine ⟨⟨fun ⟨_, _, hKan⟩ => fibras_de_kan hKan, ?_⟩, fun q => ⟨diagrama_de_fibras q, ?_⟩⟩
  · rintro ⟨q, h⟩
    obtain ⟨M, α, hKan, _⟩ := diagrama_de_fibras q h
    exact ⟨M, α, hKan⟩
  · rintro ⟨M, α, _, hα⟩
    exact fibras_de_imagen q α fun n σ => (hα n σ).2

end LeanGaia.Coalgebras
