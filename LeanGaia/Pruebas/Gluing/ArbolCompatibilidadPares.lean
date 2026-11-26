import LeanGaia.Enunciados.Gluing.ArbolCompatibilidadPares

/-!
# Q16.3. Extensión de estados locales en árboles y obstrucción en ciclos
-/

namespace LeanGaia.ArbolCompatibilidadPares

open SimpleGraph

universe u w₁ w₂

variable {V : Type u} {G : SimpleGraph V}

/-- Se transporta el estado por el único camino desde la raíz hasta cada vértice.
En cada arista, uno de esos caminos prolonga al otro por un paso. -/
private theorem extension_en_arbol (hG : G.IsTree) (D : Diagrama G)
    (hD : D.CompatiblePorPares) : D.TodoLocalSeExtiende := by
  classical
  intro raiz x
  let paso {v w : V} (h : G.Adj v w) (y : D.modulo v) :=
    hD ⟨s(v, w), h⟩ v w (Sym2.mem_mk_left ..) (Sym2.mem_mk_right ..) y
  let transportar {a b : V} (c : G.Walk a b) : D.modulo a → D.modulo b :=
    Walk.concatRec (motive := fun i j _ => D.modulo i → D.modulo j) id
      (fun _ h f y => (paso h (f y)).choose) c
  choose camino simple unico using hG.existsUnique_path raiz
  let p (v : V) := transportar (camino v) x
  refine ⟨p, ?_, ?_⟩
  · have prolonga (e : G.edgeSet) (v w : V) (hv : v ∈ e.val) (hw : w ∈ e.val)
        (h : G.Adj v w) (he : e.val = s(v, w)) (hm : v ∈ (camino w).support) :
        D.restr e v hv (p v) = D.restr e w hw (p w) := by
      obtain ⟨arista, harista⟩ := e
      change arista = s(v, w) at he
      subst arista
      have hc := hG.isAcyclic.path_concat (simple v) (simple w) h hm
      have siguiente : p w = (paso h (p v)).choose := by
        change transportar (camino w) x = _
        rw [hc]
        unfold transportar
        rw [Walk.concatRec_concat]
      exact (paso h (p v)).choose_spec.trans (congrArg _ siguiente.symm)
    intro e v w hv hw
    rcases eq_or_ne v w with rfl | hne
    · rfl
    have he := (Sym2.mem_and_mem_iff hne).mp ⟨hv, hw⟩
    have h : s(v, w) ∈ G.edgeSet := he ▸ e.property
    by_cases hm : v ∈ (camino w).support
    · exact prolonga e v w hv hw h he hm
    · have hm' := hG.isAcyclic.mem_support_of_ne_mem_support_of_adj_of_isPath
          (simple v) (simple w) h hm
      exact (prolonga e w v hw hv h.symm (he.trans Sym2.eq_swap) hm').symm
  · have hc := unico raiz Walk.nil (by simp)
    exact congrArg (fun c => transportar c x) hc.symm

/-- A lo largo de un paseo, la igualdad de estados en cada paso implica la
igualdad en los extremos. -/
private theorem iguales_en_paseo (p : V → Bool) {a b : V} (c : G.Walk a b)
    (h : ∀ {v w : V}, s(v, w) ∈ c.edges → p v = p w) : p a = p b := by
  induction c with
  | nil => rfl
  | cons hadj c ih =>
    exact (h (by simp)).trans (ih fun he => h (by simp [he]))

/-- Fuera de una arista que no es puente, todas las restricciones son la identidad.
Un paseo que evita esa arista fuerza la igualdad de los bits en sus extremos. -/
private theorem obstruccion (hG : ¬ G.IsAcyclic) :
    ∃ r : ∀ (e : G.edgeSet) (v : V), v ∈ e.val → Bool → Bool,
      (∀ e v hv, Function.Bijective (r e v hv)) ∧
      (Diagrama.booleano G r).CompatiblePorPares ∧
      ∀ p : V → Bool, ¬ (Diagrama.booleano G r).EsEstadoGlobal p := by
  classical
  rw [isAcyclic_iff_forall_adj_isBridge] at hG
  push_neg at hG
  obtain ⟨a, b, hab, hpuente⟩ := hG
  rw [isBridge_iff_adj_and_forall_walk_mem_edges, and_iff_right hab] at hpuente
  push_neg at hpuente
  obtain ⟨c, evita⟩ := hpuente
  let r (e : G.edgeSet) (v : V) (_ : v ∈ e.val) : Bool → Bool :=
    if e.val = s(a, b) ∧ v = a then Bool.not else id
  have bij e v hv : Function.Bijective (r e v hv) := by
    dsimp only [r]
    split
    · exact Bool.involutive_not.bijective
    · exact Function.bijective_id
  refine ⟨r, bij, ?_, ?_⟩
  · intro e v w hv hw x
    exact ((bij e w hw).surjective (r e v hv x)).imp fun _ hy => hy.symm
  · intro p hp
    have iguales : p a = p b := iguales_en_paseo p c fun {v w} he => by
      have hne : s(v, w) ≠ s(a, b) := fun h => evita (h ▸ he)
      let e : G.edgeSet := ⟨s(v, w), c.edges_subset_edgeSet he⟩
      have hpaso := hp e v w (Sym2.mem_mk_left ..) (Sym2.mem_mk_right ..)
      change r e v (Sym2.mem_mk_left ..) (p v) = r e w (Sym2.mem_mk_right ..) (p w) at hpaso
      simpa [r, e, hne] using hpaso
    have opuestos := hp ⟨s(a, b), hab⟩ a b (Sym2.mem_mk_left ..) (Sym2.mem_mk_right ..)
    change r ⟨s(a, b), hab⟩ a (Sym2.mem_mk_left ..) (p a) =
      r ⟨s(a, b), hab⟩ b (Sym2.mem_mk_right ..) (p b) at opuestos
    simp [r, hab.ne.symm, ← iguales] at opuestos

/-- La obstrucción booleana se levanta a los universos del enunciado. -/
private theorem aciclico_de_extension (hG : G.Connected)
    (extiende : ∀ D : Diagrama.{u, w₁, w₂} G, D.CompatiblePorPares → D.TodoLocalSeExtiende) :
    G.IsAcyclic := by
  classical
  by_contra hc
  obtain ⟨r, _, pares, imposible⟩ := obstruccion hc
  let D : Diagrama.{u, w₁, w₂} G :=
    { modulo := fun _ => ULift.{w₁} Bool
      interfaz := fun _ => ULift.{w₂} Bool
      restr := fun e v hv x => ⟨r e v hv x.down⟩ }
  have hD : D.CompatiblePorPares := by
    intro e v w hv hw x
    obtain ⟨y, hy⟩ := pares e v w hv hw x.down
    exact ⟨⟨y⟩, congrArg ULift.up hy⟩
  obtain ⟨v⟩ := hG.nonempty
  obtain ⟨p, hp, _⟩ := extiende D hD v ⟨false⟩
  exact imposible (fun i => (p i).down) fun e i j hi hj =>
    congrArg ULift.down (hp e i j hi hj)

theorem paresAlcanzanSiYSoloSiArbol : ParesAlcanzanSiYSoloSiArbol := by
  intro V G
  refine ⟨extension_en_arbol, ?_, ?_⟩
  · rintro ⟨_, c, hc⟩
    exact obstruccion fun hG => hG c hc
  · intro hG
    exact ⟨extension_en_arbol, fun h => ⟨hG, aciclico_de_extension hG h⟩⟩

end LeanGaia.ArbolCompatibilidadPares
