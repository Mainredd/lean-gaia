import LeanGaia.Enunciados.Simplicial.CoalgebraPorGradoDesdeFibras
import LeanGaia.Pruebas.Simplicial.CoalgebraPorGrado
import Mathlib.CategoryTheory.Functor.KanExtension.Pointwise
import Mathlib.CategoryTheory.Limits.Final
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Types.Colimits
import Mathlib.CategoryTheory.Limits.Preserves.Shapes.Products

/-!
# Q6.3. Cuándo una coálgebra por grado viene de una por símplice (prueba)

* (b) ⇒ (a), y la forma de `M`: el diagrama de fibras `M([n], σ) = q_n⁻¹(σ)`, con la
  estructura restringida (bien definida porque `F(ι_σ)` es inyectiva: `ι_σ` tiene inversa a
  izquierda cuando la fibra no es vacía) y los operadores de `S` restringidos (`fibras`).
  Las inclusiones `α_(n,σ) = ι_σ` forman en cada grado un coproducto en `Coalgebra F`
  (`cofanFibras`), y como la fibra de `π` sobre `n` es final en `CostructuredArrow π n`
  (el mismo argumento que en Q6.2), `S` es extensión de Kan izquierda puntual de `M`.
* (a) ⇒ (b): por Q6.2 (`coalgebraPorGrado`), en cada grado los `α_(n,σ)` forman un
  coproducto en `Coalgebra F`, y el olvido lo preserva (Q6.1, `colimitesDeCoalgebras`):
  `S_n` es la suma disjunta de los `M(n,σ)` en `Type`. `q_n` manda cada elemento al índice
  de su sumando; es natural porque `α` lo es, y cada `c_n(α_σ(t)) = F(α_σ)(c(t))` está en
  la imagen de `F(ι_σ)` porque `α_σ` se factoriza por la fibra.
-/
namespace LeanGaia.Coalgebras

open CategoryTheory CategoryTheory.Endofunctor CategoryTheory.Limits

universe w

section Fibra

variable (X : SSet.{w}) (n : SimplexCategoryᵒᵖ)

/-- La fibra de `π` sobre `n`, como subcategoría discreta de `CostructuredArrow π n`. -/
private noncomputable def inclFibra :
    Discrete (X.obj n) ⥤ CostructuredArrow (CategoryOfElements.π X) n :=
  Discrete.functor fun σ =>
    CostructuredArrow.mk (Y := X.elementsMk n σ)
      (𝟙 n : (CategoryOfElements.π X).obj (X.elementsMk n σ) ⟶ n)

variable {X n}

private lemma hom_inclFibra_sub (d : CostructuredArrow (CategoryOfElements.π X) n)
    (σ : X.obj n) : Subsingleton (d ⟶ (inclFibra X n).obj ⟨σ⟩) := by
  constructor
  intro f g
  apply CostructuredArrow.hom_ext
  apply CategoryOfElements.ext
  have hf := CostructuredArrow.w f
  have hg := CostructuredArrow.w g
  simp [inclFibra] at hf hg
  exact hf.trans hg.symm

private lemma right_eq' (d : CostructuredArrow (CategoryOfElements.π X) n)
    (y : StructuredArrow d (inclFibra X n)) : y.right.as = X.map d.hom d.left.2 := by
  have h1 := y.hom.left.2
  have h2 := CostructuredArrow.w y.hom
  simp [inclFibra] at h2
  rw [← h2]
  exact h1.symm

private instance : (inclFibra X n).Final := by
  constructor
  intro d
  let x : StructuredArrow d (inclFibra X n) :=
    StructuredArrow.mk (Y := ⟨X.map d.hom d.left.2⟩)
      (CostructuredArrow.homMk (CategoryOfElements.homMk _ _ d.hom rfl) (by simp [inclFibra]))
  have ht : IsTerminal x := IsTerminal.ofUniqueHom
    (fun y => StructuredArrow.homMk (Discrete.eqToHom (right_eq' d y))
      (by exact (hom_inclFibra_sub d x.right.as).elim _ _))
    (fun y m => by
      apply StructuredArrow.ext
      exact Subsingleton.elim _ _)
  exact isConnected_of_isTerminal _ ht

end Fibra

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

private lemma q_map {q : S ⋙ Coalgebra.forget F ⟶ X} {a b : SimplexCategoryᵒᵖ} (g : a ⟶ b)
    (t : (S.obj a).V) : q.app b ((S.map g).f t) = X.map g (q.app a t) :=
  congrFun (q.naturality g) t

variable (S) in
/-- La fibra de `q` sobre `σ ∈ X_n`. -/
private abbrev Fib (q : S ⋙ Coalgebra.forget F ⟶ X) (e : X.Elements) : Type w :=
  {t : (S.obj e.1).V // q.app e.1 t = e.2}

/-- La estructura restringida a la fibra. -/
private noncomputable def estr {q : S ⋙ Coalgebra.forget F ⟶ X} (h : FibrasSubcoalgebras S q)
    (e : X.Elements) (t : Fib S q e) : F.obj (Fib S q e) :=
  Classical.choose (h e.1 e.2 t.1 t.2)

private lemma estr_spec {q : S ⋙ Coalgebra.forget F ⟶ X} (h : FibrasSubcoalgebras S q)
    (e : X.Elements) (t : Fib S q e) :
    F.map Subtype.val (estr h e t) = (S.obj e.1).str t.1 :=
  Classical.choose_spec (h e.1 e.2 t.1 t.2)

/-- El operador simplicial restringido a las fibras. -/
private def restr {q : S ⋙ Coalgebra.forget F ⟶ X} {a b : X.Elements} (g : a ⟶ b) :
    Fib S q a → Fib S q b :=
  fun t => ⟨(S.map g.1).f t.1, by rw [q_map, t.2, g.2]⟩

variable (S) in
/-- El diagrama de fibras `M([n], σ) = q_n⁻¹(σ)`. -/
private noncomputable def fibras {q : S ⋙ Coalgebra.forget F ⟶ X}
    (h : FibrasSubcoalgebras S q) : X.Elements ⥤ Coalgebra F where
  obj e := ⟨Fib S q e, estr h e⟩
  map {a b} g := ⟨restr g, by
    funext t
    apply inyectiva_F_val (restr g t)
    change F.map Subtype.val (F.map (restr g) (estr h a t)) =
      F.map Subtype.val (estr h b (restr g t))
    rw [estr_spec, ← FunctorToTypes.map_comp_apply]
    have hv : restr g ≫ (Subtype.val : Fib S q b → _) = Subtype.val ≫ (S.map g.1).f := rfl
    rw [hv, FunctorToTypes.map_comp_apply, estr_spec]
    exact congrFun (S.map g.1).h t.1⟩
  map_id a := by
    ext t
    simp [restr]
  map_comp f g := by
    ext t
    simp [restr]

variable (S) in
/-- Las inclusiones de las fibras, como transformación `M ⟶ π ⋙ S`. -/
private noncomputable def alfa {q : S ⋙ Coalgebra.forget F ⟶ X}
    (h : FibrasSubcoalgebras S q) : fibras S h ⟶ CategoryOfElements.π X ⋙ S where
  app e := ⟨Subtype.val, by funext t; exact estr_spec h e t⟩
  naturality _ _ _ := rfl

private lemma desc_fibra {q : S ⋙ Coalgebra.forget F ⟶ X} {n : SimplexCategoryᵒᵖ}
    {P : Type w} (g : ∀ σ : X.obj n, Fib S q (X.elementsMk n σ) → P)
    (σ : X.obj n) (x : (S.obj n).V) (hx : q.app n x = σ) :
    g (q.app n x) ⟨x, rfl⟩ = g σ ⟨x, hx⟩ := by
  subst hx
  rfl

/-- En cada grado, `S_n` es la suma de las fibras, en `Coalgebra F`. -/
private noncomputable def cofanFibras {q : S ⋙ Coalgebra.forget F ⟶ X}
    (h : FibrasSubcoalgebras S q) (n : SimplexCategoryᵒᵖ) :
    IsColimit (Cofan.mk (S.obj n) fun σ : X.obj n => (alfa S h).app (X.elementsMk n σ)) := by
  refine mkCofanColimit _ (fun s => ⟨fun x => (s.inj (q.app n x)).f ⟨x, rfl⟩, ?_⟩) ?_ ?_
  · funext x
    let σ := q.app n x
    let t : Fib S q (X.elementsMk n σ) := ⟨x, rfl⟩
    have hv : (Subtype.val : Fib S q (X.elementsMk n σ) → _) ≫
        (fun x => (s.inj (q.app n x)).f ⟨x, rfl⟩) = (s.inj σ).f := by
      funext t
      exact desc_fibra (fun σ t => (s.inj σ).f t) σ t.1 t.2
    change F.map _ ((S.obj n).str t.1) = s.pt.str ((s.inj σ).f t)
    rw [← estr_spec h (X.elementsMk n σ) t, ← FunctorToTypes.map_comp_apply]
    erw [hv]
    exact congrFun (s.inj σ).h t
  · intro s σ
    ext t
    exact desc_fibra (fun σ t => (s.inj σ).f t) σ t.1 t.2
  · intro s m hm
    ext x
    exact congrFun (congrArg Coalgebra.Hom.f (hm (q.app n x))) ⟨x, rfl⟩

/-- Si en cada grado los `α_(n,σ)` forman un coproducto, `S` es extensión de Kan izquierda
(puntual) de `M` a lo largo de `π`: la fibra es final en `CostructuredArrow π n`. -/
private lemma esKan_de_cofan {M : X.Elements ⥤ Coalgebra F}
    {α : M ⟶ CategoryOfElements.π X ⋙ S}
    (hα : ∀ n : SimplexCategoryᵒᵖ,
      IsColimit (Cofan.mk (S.obj n) fun σ : X.obj n => α.app (X.elementsMk n σ))) :
    S.IsLeftKanExtension α := by
  have hpw : (Functor.LeftExtension.mk S α).IsPointwiseLeftKanExtension := fun n => by
    let c := ((Functor.LeftExtension.mk S α).coconeAt n).whisker (inclFibra X n)
    let e : Discrete.functor (fun σ : X.obj n => M.obj (X.elementsMk n σ)) ≅
        inclFibra X n ⋙ CostructuredArrow.proj (CategoryOfElements.π X) n ⋙ M :=
      Discrete.natIso fun _ => Iso.refl _
    have h1 : IsColimit ((Cocone.precompose e.hom).obj c) :=
      IsColimit.ofIsoColimit (hα n) (Cocone.ext (Iso.refl _) (by
        rintro ⟨σ⟩
        simp [c, e, inclFibra]))
    exact (Functor.Final.isColimitWhiskerEquiv (inclFibra X n) _)
      ((IsColimit.precomposeHomEquiv e c) h1)
  exact ⟨⟨hpw.isUniversal⟩⟩

section Tipos

variable {ι : Type w} {A : ι → Type w} {P : Type w} {a : ∀ i, A i ⟶ P}
  (T : IsColimit (Cofan.mk P a))

/-- El índice del sumando en que cae cada elemento de un coproducto de tipos. -/
private def indice : P → ι := T.desc (Cofan.mk ι fun i => (fun _ => i : A i ⟶ ι))

private lemma indice_inj (i : ι) (t : A i) : indice T (a i t) = i :=
  congrFun (T.fac (Cofan.mk ι fun i => (fun _ => i : A i ⟶ ι)) ⟨i⟩) t

private def aSigma : P → Σ i, A i := T.desc (Cofan.mk (Σ i, A i) fun i => (fun t => ⟨i, t⟩))

private lemma aSigma_inj (i : ι) (t : A i) : aSigma T (a i t) = ⟨i, t⟩ :=
  congrFun (T.fac (Cofan.mk (Σ i, A i) fun i => (fun t => ⟨i, t⟩)) ⟨i⟩) t

private lemma sobre (p : P) : a (aSigma T p).1 (aSigma T p).2 = p := by
  have := T.hom_ext (f := aSigma T ≫ (fun x : Σ i, A i => a x.1 x.2)) (f' := 𝟙 _) (by
    rintro ⟨i⟩
    funext t
    change a (aSigma T (a i t)).1 (aSigma T (a i t)).2 = a i t
    rw [aSigma_inj])
  exact congrFun this p

end Tipos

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
  -- naturalidad de las inclusiones
  have hnat : ∀ {n m : SimplexCategoryᵒᵖ} (f : n ⟶ m) (σ : X.obj n)
      (t : (M.obj (X.elementsMk n σ)).V),
      (S.map f).f ((α.app (X.elementsMk n σ)).f t) =
        (α.app (X.elementsMk m (X.map f σ))).f
          ((M.map (CategoryOfElements.homMk (X.elementsMk n σ)
            (X.elementsMk m (X.map f σ)) f rfl)).f t) := by
    intro n m f σ t
    exact (congrFun (congrArg Coalgebra.Hom.f (α.naturality
      (CategoryOfElements.homMk (X.elementsMk n σ) (X.elementsMk m (X.map f σ)) f rfl))) t).symm
  let q : S ⋙ Coalgebra.forget F ⟶ X :=
    { app := fun n => indice (hT n)
      naturality := fun n m f => by
        funext s
        change indice (hT m) ((S.map f).f s) = X.map f (indice (hT n) s)
        rw [← sobre (hT n) s, hnat, indice_inj, indice_inj] }
  refine ⟨q, fun n σ s hs => ?_⟩
  change indice (hT n) s = σ at hs
  rw [← sobre (hT n) s] at hs ⊢
  rw [indice_inj] at hs
  subst hs
  set τ := (aSigma (hT n) s).1
  set t := (aSigma (hT n) s).2
  let r : (M.obj (X.elementsMk n τ)).V ⟶ {u : (S.obj n).V // q.app n u = τ} :=
    fun t => ⟨(α.app (X.elementsMk n τ)).f t, indice_inj (hT n) τ t⟩
  refine ⟨F.map r ((M.obj (X.elementsMk n τ)).str t), ?_⟩
  rw [← FunctorToTypes.map_comp_apply]
  exact (congrFun (α.app (X.elementsMk n τ)).h t)

theorem coalgebraPorGradoDesdeFibras : CoalgebraPorGradoDesdeFibras.{w} := by
  intro F X S
  have segundo : ∀ q : S ⋙ Coalgebra.forget F ⟶ X, FibrasSubcoalgebras S q →
      ∃ (M : X.Elements ⥤ Coalgebra F) (α : M ⟶ CategoryOfElements.π X ⋙ S),
        S.IsLeftKanExtension α ∧
        ∀ (n : SimplexCategoryᵒᵖ) (σ : X.obj n),
          Function.Injective (α.app ⟨n, σ⟩).f ∧
          Set.range (α.app ⟨n, σ⟩).f = {s | q.app n s = σ} := fun q h =>
    ⟨fibras S h, alfa S h, esKan_de_cofan (cofanFibras h), fun n σ =>
      ⟨Subtype.val_injective, Subtype.range_coe_subtype⟩⟩
  refine ⟨⟨fun ⟨M, α, hα⟩ => fibras_de_kan hα, fun ⟨q, h⟩ => ?_⟩, segundo⟩
  obtain ⟨M, α, hα, -⟩ := segundo q h
  exact ⟨M, α, hα⟩

end LeanGaia.Coalgebras
