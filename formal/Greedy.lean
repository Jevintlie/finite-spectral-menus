import Menus
open Set
namespace SpectralMenus.Greedy
variable {P : Type*} [TopologicalSpace P] [CompactSpace P]

def feasible (A : Family P) (e : ℝ) (u : P) (x : ℝ) := (A.L u).eval x-A.F x ≤ e

def ends (A : Family P) (B e x : ℝ) :=
  {y ∈ Icc x B | ∃ u, feasible A e u x ∧ feasible A e u y}

noncomputable def reach (A : Family P) (B e x : ℝ) := sSup (ends A B e x)

theorem maximum (A : Family P) {B e x : ℝ} (hx : x ≤ B) (he : 0 ≤ e) :
    IsGreatest (ends A B e x) (reach A B e x) := by
  let D := {z : ℝ × P | feasible A e z.2 x ∧ feasible A e z.2 z.1}
  have hc : IsClosed D := (isClosed_le (((A.ci.comp continuous_snd).add
    (continuous_const.mul (A.cs.comp continuous_snd))).sub continuous_const) continuous_const).inter
    (isClosed_le (((A.ci.comp continuous_snd).add (continuous_fst.mul (A.cs.comp continuous_snd))).sub
    (A.cf.comp continuous_fst)) continuous_const)
  have eq : ends A B e x = Icc x B ∩ (Prod.fst '' D) := by
    ext y
    constructor
    · rintro ⟨hy,u,h₁,h₂⟩; exact ⟨hy,(y,u),⟨h₁,h₂⟩,rfl⟩
    · rintro ⟨hy,⟨_,u⟩,⟨h₁,h₂⟩,rfl⟩; exact ⟨hy,u,h₁,h₂⟩
  have comp : IsCompact (ends A B e x) := eq ▸ isCompact_Icc.inter_right (isClosedMap_fst_of_compactSpace _ hc)
  obtain ⟨u,hu⟩ := A.attain x
  have ok : feasible A e u x := by unfold feasible; rw [hu,sub_self]; exact he
  exact comp.isGreatest_sSup ⟨x,⟨le_rfl,hx⟩,u,ok,ok⟩

omit [CompactSpace P] in
theorem between (A : Family P) {e a x b : ℝ} {u : P} (ax : a≤x) (xb : x≤b)
    (left : feasible A e u a) (right : feasible A e u b) : feasible A e u x := by
  obtain ⟨v,hv⟩ := A.attain x
  unfold feasible at *
  have h₁ : (A.L u).eval a ≤ (A.L v).eval a+e := by linarith [A.above v a]
  have h₂ : (A.L u).eval b ≤ (A.L v).eval b+e := by linarith [A.above v b]
  linarith [affine_between _ _ ax xb h₁ h₂]

theorem monotone_on (A : Family P) {B e : ℝ} (he : 0≤e) :
    MonotoneOn (reach A B e) (Iic B) := by
  intro x hx y hy xy
  obtain ⟨⟨h,u,ux,ur⟩,_⟩ := maximum A hx he
  obtain ⟨⟨h',_⟩,bound⟩ := maximum A hy he
  rcases le_total y (reach A B e x) with le|le
  · exact bound ⟨⟨le,h.2⟩,u,between A xy le ux ur,ur⟩
  · exact le.trans h'.1

omit [CompactSpace P] in
/-- A finite cover of (x,B] must also cover x because acceptance is closed. -/
theorem cover_left (A : Family P) {e x B : ℝ} (xb : x < B) {I : Type*}
    (Q : I → P) (S : Finset I)
    (cover : ∀ y ∈ Ioc x B, ∃ i ∈ S, feasible A e (Q i) y) :
    ∃ i ∈ S, feasible A e (Q i) x := by
  let D (i : I) := {y | feasible A e (Q i) y}
  have closed (i : I) : IsClosed (D i) := isClosed_le
    ((continuous_const.add (continuous_id.mul continuous_const)).sub A.cf) continuous_const
  have h : Ioc x B ⊆ ⋃ i ∈ S, D i := by
    intro y hy; obtain ⟨i,hi,ok⟩ := cover y hy
    exact mem_iUnion.mpr ⟨i,mem_iUnion.mpr ⟨hi,ok⟩⟩
  have hx : x ∈ closure (Ioc x B) := by rw [closure_Ioc xb.ne]; exact ⟨le_rfl,xb.le⟩
  have mem := (isClosed_biUnion_finset (fun i _ => closed i)).closure_subset_iff.mpr h hx
  simpa only [mem_iUnion,exists_prop] using mem

theorem cover_iterate (A : Family P) {e B : ℝ} (he : 0≤e) {I : Type*} (Q : I → P)
    (S : Finset I) (x : ℝ) (hx : x ≤ B)
    (cover : ∀ y ∈ Ioc x B, ∃ i ∈ S, feasible A e (Q i) y) :
    (reach A B e)^[S.card] x=B := by
  classical
  induction n : S.card generalizing S x with
  | zero =>
    have eq : S=∅ := Finset.card_eq_zero.mp n
    have xb : x=B := by
      apply le_antisymm hx
      by_contra! lt
      obtain ⟨i,hi,_⟩ := cover B ⟨lt,le_rfl⟩
      simp [eq] at hi
    exact xb
  | succ n ih =>
    rw [Function.iterate_succ_apply]
    let y := reach A B e x
    obtain ⟨⟨hy,_⟩,bound⟩ := maximum A hx he
    rcases lt_or_eq_of_le hx with lt|eq
    · obtain ⟨i,hi,ux⟩ := cover_left A lt Q S cover
      apply ih (S.erase i) y hy.2
      · intro z hz
        obtain ⟨j,hj,uz⟩ := cover z ⟨hy.1.trans_lt hz.1,hz.2⟩
        have ne : j ≠ i := by
          rintro rfl
          exact (not_le_of_gt hz.1) (bound ⟨⟨hy.1.trans hz.1.le,hz.2⟩,Q j,ux,uz⟩)
        exact ⟨j,Finset.mem_erase.mpr ⟨ne,hj⟩,uz⟩
      · rw [Finset.card_erase_of_mem hi]; omega
    · have fixB : reach A B e B=B := by
        have h := (maximum A (le_refl B) he).1.1
        exact le_antisymm h.2 h.1
      subst x
      simp [fixB,Function.iterate_fixed]

theorem menu_iff (A : Family P) {B e : ℝ} (hB : 0≤B) (he : 0≤e) {K : ℕ} (hk : 0<K) :
    (∃ Q : Fin K → P, MenuOK A.F (fun i => A.L (Q i)) B e) ↔
    (reach A B e)^[K] 0 = B := by
  constructor
  · rintro ⟨Q,cover⟩
    simpa using cover_iterate A he Q Finset.univ 0 hB (fun x hx => by
      obtain ⟨i,hi⟩ := cover x ⟨hx.1.le,hx.2⟩
      exact ⟨i,Finset.mem_univ _,hi⟩)
  · intro done
    let g (n : ℕ) := (reach A B e)^[n] 0
    have step (n : ℕ) : g (n+1)=reach A B e (g n) := Function.iterate_succ_apply' _ _ _
    have ub (n : ℕ) : g n ≤ B := by
      induction n with
      | zero => exact hB
      | succ n ih => rw [step]; exact (maximum A ih he).1.1.2
    have seg (n : ℕ) : ∃ u, feasible A e u (g n) ∧ feasible A e u (g (n+1)) := by
      rw [step]; exact (maximum A (ub n) he).1.2
    choose u hu using seg
    refine ⟨fun i => u i.val,?_⟩
    intro x hx
    have covers (n : ℕ) (hn : 0<n) (h : x ≤ g n) : ∃ i<n, feasible A e (u i) x := by
      induction n with
      | zero => omega
      | succ n ih =>
        rcases le_total (g n) x with le|le
        · exact ⟨n,Nat.lt_succ_self _,between A le h (hu n).1 (hu n).2⟩
        · by_cases z : n=0
          · subst n; exact ⟨0,by decide,between A hx.1 h (hu 0).1 (hu 0).2⟩
          · obtain ⟨i,hi,ok⟩ := ih (by omega) le
            exact ⟨i,by omega,ok⟩
    obtain ⟨i,hi,ok⟩ := covers K hk (show x ≤ g K from hx.2.trans_eq done.symm)
    exact ⟨⟨i,hi⟩,ok⟩

def regretAt (A : Family P) {K : ℕ} (Q : Fin K → P) (x : ℝ) (i : Fin K) :=
  (A.L (Q i)).eval x-A.F x

noncomputable def cheapest (A : Family P) {K : ℕ} (Q : Fin K → P) (x : ℝ) :=
  sInf (regretAt A Q x '' univ)

noncomputable def loss (A : Family P) {K : ℕ} (Q : Fin K → P) (B : ℝ) :=
  sSup (cheapest A Q '' Icc 0 B)

noncomputable def optimum (A : Family P) (B : ℝ) (K : ℕ) :=
  sInf ((fun Q : Fin K → P => loss A Q B) '' univ)

omit [CompactSpace P] in
theorem continuous_cheapest (A : Family P) (K : ℕ) :
    Continuous (fun z : (Fin K → P) × ℝ => cheapest A z.1 z.2) := by
  letI : TopologicalSpace (Fin K) := ⊥
  letI : DiscreteTopology (Fin K) := ⟨rfl⟩
  apply isCompact_univ.continuous_sInf (f:=fun (z : (Fin K → P) × ℝ) i => regretAt A z.1 z.2 i)
  apply continuous_prod_of_discrete_right.mpr
  intro i
  have c : Continuous (fun z : (Fin K → P) × ℝ => z.1 i) := (continuous_apply i).comp continuous_fst
  exact ((A.ci.comp c).add (continuous_snd.mul (A.cs.comp c))).sub (A.cf.comp continuous_snd)

omit [CompactSpace P] in
theorem min_price_le (A : Family P) {K : ℕ} (hk : 0<K) (Q : Fin K → P) (x e : ℝ) :
    cheapest A Q x ≤ e ↔ ∃ i, feasible A e (Q i) x := by
  letI : Nonempty (Fin K) := ⟨⟨0,hk⟩⟩
  letI : TopologicalSpace (Fin K) := ⊥
  letI : DiscreteTopology (Fin K) := ⟨rfl⟩
  obtain ⟨j,_,eq,lb⟩ := isCompact_univ.exists_sInf_image_eq_and_le
    (univ_nonempty : (univ : Set (Fin K)).Nonempty)
    (show ContinuousOn (regretAt A Q x) univ from continuous_of_discreteTopology.continuousOn)
  constructor
  · intro h; exact ⟨j,eq.symm.le.trans h⟩
  · rintro ⟨i,h⟩; exact (eq.le.trans (lb i (mem_univ _))).trans h

omit [CompactSpace P] in
theorem loss_le (A : Family P) {K : ℕ} (hk : 0<K) (Q : Fin K → P) {B e : ℝ} (hB : 0≤B) :
    loss A Q B ≤ e ↔ MenuOK A.F (fun i => A.L (Q i)) B e := by
  obtain ⟨p,hp,eq,ub⟩ := isCompact_Icc.exists_sSup_image_eq_and_ge (nonempty_Icc.mpr hB)
    (show ContinuousOn (cheapest A Q) (Icc 0 B) from
      ((continuous_cheapest A K).comp (continuous_const.prodMk continuous_id)).continuousOn)
  constructor
  · intro h x hx; exact (min_price_le A hk Q x e).mp ((ub x hx).trans (eq ▸ h))
  · intro h; exact eq.le.trans ((min_price_le A hk Q p e).mpr (h p hp))

theorem minimax_greedy (A : Family P) {K : ℕ} (hk : 0<K) {B e : ℝ} (hB : 0≤B) (he : 0≤e) :
    optimum A B K ≤ e ↔ (reach A B e)^[K] 0=B := by
  obtain ⟨u,_⟩ := A.attain 0
  letI : Nonempty (Fin K → P) := ⟨fun _ => u⟩
  have c : Continuous (fun Q : Fin K → P => loss A Q B) :=
    isCompact_Icc.continuous_sSup (continuous_cheapest A K)
  obtain ⟨M,_,eq,lb⟩ := isCompact_univ.exists_sInf_image_eq_and_le
    (univ_nonempty : (univ : Set (Fin K → P)).Nonempty) c.continuousOn
  rw [←menu_iff A hB he hk]
  constructor
  · intro h; exact ⟨M,(loss_le A hk M hB).mp (eq ▸ h)⟩
  · rintro ⟨Q,h⟩
    exact (eq.le.trans (lb Q (mem_univ _))).trans ((loss_le A hk Q hB).mpr h)

noncomputable def endpointError (A : Family P) (x y : ℝ) :=
  sInf ((fun u => max ((A.L u).eval x-A.F x) ((A.L u).eval y-A.F y)) '' univ)

theorem reach_endpoint_formula (A : Family P) (x B e : ℝ) :
    reach A B e x = sSup {y ∈ Icc x B | endpointError A x y ≤ e} := by
  obtain ⟨u,_⟩ := A.attain x
  letI : Nonempty P := ⟨u⟩
  unfold reach
  apply congrArg sSup
  ext y
  have c (p : ℝ) : Continuous (fun u => (A.L u).eval p-A.F p) :=
    (A.ci.add (continuous_const.mul A.cs)).sub continuous_const
  obtain ⟨z,_,eq,lb⟩ := isCompact_univ.exists_sInf_image_eq_and_le
    (univ_nonempty : (univ : Set P).Nonempty) ((c x).max (c y)).continuousOn
  constructor
  · rintro ⟨hy,v,a,b⟩; exact ⟨hy,(eq.le.trans (lb v (mem_univ _))).trans (max_le a b)⟩
  · rintro ⟨hy,h⟩; exact ⟨hy,z,max_le_iff.mp (eq ▸ h)⟩

end SpectralMenus.Greedy
