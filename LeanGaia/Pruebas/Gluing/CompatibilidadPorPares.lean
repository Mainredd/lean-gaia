import LeanGaia.Enunciados.Gluing.CompatibilidadPorPares

namespace LeanGaia.CompatibilidadPorPares

open CategoryTheory CategoryTheory.Limits

universe u w
variable {V : Type u} {K : PreAbstractSimplicialComplex V}

private theorem existeVertice (σ : Caras K) :
    ∃ v : Vertices K, caraDeVertice v ≤ σ := by
  obtain ⟨v, hv⟩ := (K.isRelLowerSet_faces σ.2).1
  have h : {v} ⊆ σ.val := Finset.singleton_subset_iff.mpr hv
  exact ⟨⟨v, (K.isRelLowerSet_faces σ.2).2 h (Finset.singleton_nonempty _)⟩, h⟩

private theorem existeCaraDelPar (σ : Caras K) (v w : Vertices K)
    (hv : caraDeVertice v ≤ σ) (hw : caraDeVertice w ≤ σ) :
    ∃ e : Caras K, e ≤ σ ∧ caraDeVertice v ≤ e ∧ caraDeVertice w ≤ e ∧
      e.val.card ≤ 2 ∧ (v ≠ w → e.val.card = 2) := by
  classical
  have h : ({v.val, w.val} : Finset V) ⊆ σ.val :=
    Finset.insert_subset_iff.mpr ⟨Finset.singleton_subset_iff.mp hv, hw⟩
  refine ⟨⟨_, (K.isRelLowerSet_faces σ.2).2 h (Finset.insert_nonempty _ _)⟩, h,
    Finset.singleton_subset_iff.mpr (Finset.mem_insert_self _ _),
    Finset.subset_insert _ _, Finset.card_le_two, ?_⟩
  exact fun hne => Finset.card_pair (fun heq => hne (Subtype.ext heq))

private theorem inclusionInicial (K : PreAbstractSimplicialComplex V) :
    (inclusionEsqueleto K).Initial := by
  constructor
  intro σ
  let objeto (e : Caras K) (hc : e.val.card ≤ 2) (h : e ≤ σ) :
      CostructuredArrow (inclusionEsqueleto K) σ :=
    CostructuredArrow.mk (S := inclusionEsqueleto K) (Y := (⟨e, hc⟩ : Esqueleto K)) (homOfLE h)
  let punto (v : Vertices K) (h : caraDeVertice v ≤ σ) :=
    objeto (caraDeVertice v) (by
      change ({v.val} : Finset V).card ≤ 2
      simp) h
  let flecha {a b : CostructuredArrow (inclusionEsqueleto K) σ}
      (h : a.left.obj ≤ b.left.obj) : a ⟶ b :=
    CostructuredArrow.homMk (ObjectProperty.homMk (homOfLE h)) (Subsingleton.elim _ _)
  obtain ⟨v₀, h₀⟩ := existeVertice σ
  letI : Nonempty (CostructuredArrow (inclusionEsqueleto K) σ) := ⟨punto v₀ h₀⟩
  apply zigzag_isConnected
  intro a b
  obtain ⟨v, hv⟩ := existeVertice a.left.obj
  obtain ⟨w, hw⟩ := existeVertice b.left.obj
  have hvσ := hv.trans (leOfHom a.hom)
  have hwσ := hw.trans (leOfHom b.hom)
  obtain ⟨e, he, hve, hwe, hc, _⟩ := existeCaraDelPar σ v w hvσ hwσ
  let pv := punto v hvσ
  let pw := punto w hwσ
  let par := objeto e hc he
  exact (Zigzag.of_inv_hom (flecha (a := pv) (b := a) hv)
    (flecha (a := pv) (b := par) hve)).trans
    (Zigzag.of_inv_hom (flecha (a := pw) (b := par) hwe) (flecha (a := pw) (b := b) hw))

private theorem imagenIndependiente (D : Caras K ⥤ Type w)
    {p : ∀ v : Vertices K, D.obj (caraDeVertice v)} (hp : CompatiblePorPares D p)
    (σ : Caras K) (v w : Vertices K) (hv : caraDeVertice v ≤ σ) (hw : caraDeVertice w ≤ σ) :
    D.map (homOfLE hv) (p v) = D.map (homOfLE hw) (p w) := by
  by_cases h : v = w
  · subst w
    rfl
  obtain ⟨e, he, hve, hwe, _, hc⟩ := existeCaraDelPar σ v w hv hw
  exact (FunctorToTypes.map_comp_apply D (homOfLE hve) (homOfLE he) _).trans
    ((congrArg (D.map (homOfLE he)) (hp e (hc h) v w hve hwe)).trans
      (FunctorToTypes.map_comp_apply D (homOfLE hwe) (homOfLE he) _).symm)

private theorem restriccionBiyectiva (D : Caras K ⥤ Type w) :
    Function.Bijective (restringirAVertices D) := by
  choose vertice incluido using (existeVertice (K := K))
  constructor
  · intro s t h
    apply Subtype.ext
    funext σ
    let f := homOfLE (incluido σ)
    exact (s.2 f).symm.trans
      ((congrArg (D.map f) (congrArg (fun p => p.val (vertice σ)) h)).trans (t.2 f))
  · intro p
    let valor (σ : Caras K) := D.map (homOfLE (incluido σ)) (p.val (vertice σ))
    have natural {σ τ : Caras K} (f : σ ⟶ τ) : D.map f (valor σ) = valor τ := by
      exact (FunctorToTypes.map_comp_apply D (homOfLE (incluido σ)) f _).symm.trans
        (imagenIndependiente D p.2 τ (vertice σ) (vertice τ)
          ((incluido σ).trans (leOfHom f)) (incluido τ))
    refine ⟨⟨valor, fun f => natural f⟩, Subtype.ext ?_⟩
    funext v
    exact (imagenIndependiente D p.2 (caraDeVertice v) _ v (incluido _) le_rfl).trans
      (FunctorToTypes.map_id_apply D (p.val v))

theorem familiaCompatiblePorParesEsEstadoGlobal : FamiliaCompatiblePorParesEsEstadoGlobal := by
  intro V K
  letI := inclusionInicial K
  refine ⟨inferInstance, ?_, restriccionBiyectiva⟩
  intro C _ D
  exact ⟨fun c => (Functor.Initial.isLimitWhiskerEquiv (inclusionEsqueleto K) c).symm.nonempty_congr,
    (Functor.Initial.hasLimit_comp_iff (inclusionEsqueleto K) (G := D)).symm⟩

end LeanGaia.CompatibilidadPorPares
