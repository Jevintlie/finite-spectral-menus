import Asymptotic
import Greedy
import Repair

open Set Filter Topology
namespace SpectralMenus.Values
variable {P : Type*} [TopologicalSpace P] [CompactSpace P]

def tolerances (F : ℝ → ℝ) (allow : Line → Prop) (B : ℝ) (K : ℕ) : Set ℝ :=
  {e | 0 ≤ e ∧ ∃ Q : Fin K → Line, (∀ i, allow (Q i)) ∧ MenuOK F Q B e}

noncomputable def value (F : ℝ → ℝ) (allow : Line → Prop) (B : ℝ) (K : ℕ) :=
  sInf (tolerances F allow B K)

def actual (A : Family P) (l : Line) := ∃ u, A.L u = l

def supported (A : Family P) (B : ℝ) (l : Line) := ∃ u, Supported A B u ∧ A.L u = l

omit [CompactSpace P] in
theorem tolerance_nonempty (A : Family P) {B : ℝ} (hB : 0 ≤ B) {K : ℕ} (hK : 0 < K)
    {allow : Line → Prop} {l : Line} (hl : allow l) :
    (tolerances A.F allow B K).Nonempty := by
  have c : Continuous (fun x => l.eval x - A.F x) :=
    (continuous_const.add (continuous_id.mul continuous_const)).sub A.cf
  obtain ⟨p,hp,maxp⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr hB) c.continuousOn
  refine ⟨max 0 (l.eval p - A.F p),le_max_left _ _,fun _ => l,fun _ => hl,?_⟩
  intro x hx
  exact ⟨⟨0,hK⟩,(maxp hx).trans (le_max_right _ _)⟩

omit [CompactSpace P] in
theorem supported_exists (A : Family P) {B : ℝ} (hB : 0 ≤ B) :
    ∃ u, Supported A B u := by
  obtain ⟨u,hu⟩ := A.attain 0
  exact ⟨u,0,⟨le_rfl,hB⟩,hu⟩

theorem value_le {F allow B K e} (h : e ∈ tolerances F allow B K) : value F allow B K ≤ e :=
  csInf_le ⟨0,fun _ h => h.1⟩ h

omit [CompactSpace P] in
theorem nested (A : Family P) {B : ℝ} (hB : 0 ≤ B) {K : ℕ} (hK : 0 < K) :
    value A.F (Relaxed A.L) B K ≤ value A.F (actual A) B K ∧
    value A.F (actual A) B K ≤ value A.F (supported A B) B K := by
  obtain ⟨u,hu⟩ := supported_exists A hB
  constructor
  · apply le_csInf (tolerance_nonempty A hB hK (show actual A (A.L u) from ⟨u,rfl⟩))
    rintro e ⟨he,Q,allow,ok⟩
    apply value_le (show e ∈ tolerances _ _ _ _ from ⟨he,Q,?_,ok⟩)
    intro i
    obtain ⟨v,hv⟩ := allow i
    exact hv ▸ Relaxed.preset v
  · apply le_csInf (tolerance_nonempty A hB hK (show supported A B (A.L u) from ⟨u,hu,rfl⟩))
    rintro e ⟨he,Q,allow,ok⟩
    apply value_le (show e ∈ tolerances _ _ _ _ from ⟨he,Q,?_,ok⟩)
    intro i
    obtain ⟨v,_,hv⟩ := allow i
    exact ⟨v,hv⟩

omit [CompactSpace P] in
theorem factor_two (A : Family P) {B : ℝ} (hB : 0 ≤ B) {K : ℕ} (hK : 0 < K) :
    value A.F (supported A B) B K ≤ 2 * value A.F (Relaxed A.L) B K := by
  obtain ⟨u,_⟩ := A.attain 0
  suffices h : value A.F (supported A B) B K / 2 ≤ value A.F (Relaxed A.L) B K by linarith
  apply le_csInf (tolerance_nonempty A hB hK (Relaxed.preset (L := A.L) u))
  rintro e ⟨he,Q,allow,ok⟩
  obtain ⟨M,sM,vM⟩ := factor_menu A hB he Q allow ok
  have h := value_le (show 2*e ∈ tolerances A.F (supported A B) B K from
    ⟨by linarith,fun i => A.L (M i),fun i => ⟨M i,sM i,rfl⟩,vM⟩)
  linarith

omit [CompactSpace P] in
/-- Pad a finite selection of supported presets to any sufficiently large budget. -/
theorem pad_supported (A : Family P) {B e : ℝ} (hB : 0 ≤ B) (he : 0 ≤ e)
    {K : ℕ} (M : Finset P) (card : M.card ≤ K) (sup : ∀ u ∈ M, Supported A B u)
    (covers : ∀ x ∈ Icc 0 B, ∃ u ∈ M, (A.L u).eval x - A.F x ≤ e) :
    e ∈ tolerances A.F (supported A B) B K := by
  classical
  obtain ⟨w,hw,_⟩ := covers 0 ⟨le_rfl,hB⟩
  letI : Nonempty M := ⟨⟨w,hw⟩⟩
  let inject : M ↪ Fin K := (Fintype.equivFin M).toEmbedding.trans
    (Fin.castLEEmb (show Fintype.card M ≤ K by simpa using card))
  let pick := Function.invFun inject
  have ret : ∀ u : M, pick (inject u) = u := Function.leftInverse_invFun inject.injective
  refine ⟨he,fun i => A.L (pick i).val,fun i => ⟨_,sup _ (pick i).property,rfl⟩,?_⟩
  intro x hx
  obtain ⟨u,hu,h⟩ := covers x hx
  exact ⟨inject ⟨u,hu⟩,by simpa only [ret] using h⟩

theorem repair_value (A : Family P) {B : ℝ} (hB : 0 ≤ B) {K : ℕ} (hK : 0 < K)
    (gaps : Finset ℝ) (allGaps : ∀ p ∈ Ioo 0 B, Gap A p → p ∈ gaps) :
    value A.F (supported A B) B (K+min K gaps.card) ≤ value A.F (Relaxed A.L) B K := by
  obtain ⟨u,_⟩ := A.attain 0
  apply le_csInf (tolerance_nonempty A hB hK (Relaxed.preset (L := A.L) u))
  rintro e ⟨he,Q,allow,ok⟩
  obtain ⟨M,card,sup,covers⟩ := finite_repair_menu A hB he Q allow ok gaps allGaps
  exact value_le (pad_supported A hB he M card sup covers)

omit [CompactSpace P] in
theorem budget_antitone (A : Family P) {B : ℝ} (hB : 0 ≤ B) {allow : Line → Prop}
    {l : Line} (hl : allow l) : AntitoneOn (value A.F allow B) (Ioi 0) := by
  intro k hk j _ hkj
  change 0 < k at hk
  apply le_csInf (tolerance_nonempty A hB hk hl)
  rintro e ⟨he,Q,hQ,ok⟩
  let pick (i : Fin j) : Fin k := ⟨if i.val < k then i.val else 0,by split <;> omega⟩
  refine value_le (show e ∈ tolerances A.F allow B j from ⟨he,Q ∘ pick,fun i => hQ _,?_⟩)
  intro x hx
  obtain ⟨i,hi⟩ := ok x hx
  exact ⟨Fin.castLE hkj i,by simpa [Function.comp_def,pick,i.isLt] using hi⟩

theorem menu_power_law (A : Family P) {B : ℝ} (hB : 0 ≤ B)
    (gaps : Finset ℝ) (allGaps : ∀ p ∈ Ioo 0 B, Gap A p → p ∈ gaps)
    (c a : ℝ) (hc : 0 < c) (law : Tendsto
      (fun k : ℕ => value A.F (Relaxed A.L) B k / (c*(k:ℝ)^a)) atTop (𝓝 1)) :
    Tendsto (fun k : ℕ => value A.F (actual A) B k / (c*(k:ℝ)^a)) atTop (𝓝 1) ∧
    Tendsto (fun k : ℕ => value A.F (supported A B) B k / (c*(k:ℝ)^a)) atTop (𝓝 1) := by
  obtain ⟨u,hu⟩ := supported_exists A hB
  apply transfer_power_law _ _ _ gaps.card c a hc law
  intro k hk
  exact shifted_repair_sandwich _ _ _ gaps.card (fun _ h => nested A hB h)
    (budget_antitone A hB (show supported A B (A.L u) from ⟨u,hu,rfl⟩))
    (fun _ h => repair_value A hB h gaps allGaps) hk

/-- Identifies the infimum of feasible tolerances with the nested min-max-min objective. -/
theorem actual_minimax (A : Family P) {B : ℝ} (hB : 0 ≤ B) {K : ℕ} (hK : 0 < K) :
    value A.F (actual A) B K = Greedy.optimum A B K := by
  obtain ⟨u,_⟩ := A.attain 0
  letI : Nonempty (Fin K → P) := ⟨fun _ => u⟩
  apply le_antisymm
  · apply le_csInf ((univ_nonempty : (univ : Set (Fin K → P)).Nonempty).image _)
    rintro e ⟨Q,_,rfl⟩
    have ok := (Greedy.loss_le A hK Q hB).mp le_rfl
    obtain ⟨i,hi⟩ := ok 0 ⟨le_rfl,hB⟩
    exact value_le (show Greedy.loss A Q B ∈ tolerances A.F (actual A) B K from
      ⟨(sub_nonneg.mpr (A.above (Q i) 0)).trans hi,fun i => A.L (Q i),fun i => ⟨Q i,rfl⟩,ok⟩)
  · apply le_csInf (tolerance_nonempty A hB hK (show actual A (A.L u) from ⟨u,rfl⟩))
    rintro e ⟨he,Q,allow,ok⟩
    choose M hM using allow
    apply (Greedy.minimax_greedy A hK hB he).mpr
    exact (Greedy.menu_iff A hB he hK).mp ⟨M,by simpa only [hM] using ok⟩

theorem doubling (A : Family P) {B : ℝ} (hB : 0 ≤ B) {K : ℕ} (hK : 0 < K) :
    value A.F (supported A B) B (2*K) ≤ value A.F (Relaxed A.L) B K := by
  obtain ⟨u,_⟩ := A.attain 0
  apply le_csInf (tolerance_nonempty A hB hK (Relaxed.preset (L := A.L) u))
  rintro e ⟨he,Q,allow,ok⟩
  obtain ⟨keys,size,_,M,card,sup,covers⟩ := repair_menu A hB he Q allow ok
  exact value_le (pad_supported A hB he M (by omega) sup covers)

theorem filled_values (A : Family P) {B : ℝ} (hB : 0 ≤ B) (fill : Filled A B)
    {K : ℕ} (hK : 0 < K) :
    value A.F (Relaxed A.L) B K = value A.F (actual A) B K ∧
    value A.F (actual A) B K = value A.F (supported A B) B K := by
  obtain ⟨u,_⟩ := A.attain 0
  obtain ⟨l,m⟩ := nested A hB hK
  have right : value A.F (supported A B) B K ≤ value A.F (Relaxed A.L) B K := by
    apply le_csInf (tolerance_nonempty A hB hK (Relaxed.preset (L := A.L) u))
    rintro e ⟨he,Q,allow,ok⟩
    obtain ⟨M,sup,covers⟩ := exact_menu A hB he fill Q allow ok
    exact value_le (show e ∈ tolerances _ _ _ _ from
      ⟨he,fun i => A.L (M i),fun i => ⟨M i,sup i,rfl⟩,covers⟩)
  exact ⟨le_antisymm l (m.trans right),le_antisymm m (right.trans l)⟩

omit [CompactSpace P] in
theorem positive_tolerance_finite (A : Family P) {B e : ℝ} (hB : 0 ≤ B) (he : 0 < e) :
    ∃ K, e ∈ tolerances A.F (supported A B) B K := by
  classical
  let U (u : {u // Supported A B u}) := {x | (A.L u).eval x - A.F x < e}
  have op (u) : IsOpen (U u) := isOpen_lt
    ((continuous_const.add (continuous_id.mul continuous_const)).sub A.cf) continuous_const
  have cover : Icc 0 B ⊆ ⋃ u, U u := by
    intro x hx
    obtain ⟨u,hu⟩ := A.attain x
    exact mem_iUnion.mpr ⟨⟨u,x,hx,hu⟩,by simpa [U,hu] using he⟩
  obtain ⟨indices,sub⟩ := isCompact_Icc.elim_finite_subcover U op cover
  let M := indices.image Subtype.val
  apply Exists.intro M.card
  apply pad_supported A hB he.le M le_rfl
  · intro u hu
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hu
    exact i.property
  · intro x hx
    obtain ⟨i,hi⟩ := mem_iUnion.mp (sub hx)
    obtain ⟨mem,h⟩ := mem_iUnion.mp hi
    exact ⟨i.val,Finset.mem_image.mpr ⟨i,mem,rfl⟩,le_of_lt h⟩

noncomputable def leastBudget (F : ℝ → ℝ) (allow : Line → Prop) (B e : ℝ) :=
  sInf {K | e ∈ tolerances F allow B K}

theorem cardinality_repair (A : Family P) {B e : ℝ} (hB : 0 ≤ B) (he : 0 < e)
    (gaps : Finset ℝ) (allGaps : ∀ p ∈ Ioo 0 B, Gap A p → p ∈ gaps) :
    let R := leastBudget A.F (Relaxed A.L) B e
    let N := leastBudget A.F (actual A) B e
    let G := leastBudget A.F (supported A B) B e
    R ≤ N ∧ N ≤ G ∧ G ≤ R + min R gaps.card := by
  let budgets (allow : Line → Prop) := {K | e ∈ tolerances A.F allow B K}
  have asub : budgets (actual A) ⊆ budgets (Relaxed A.L) := by
    rintro k ⟨pos,Q,allow,ok⟩
    refine ⟨pos,Q,?_,ok⟩
    intro i
    obtain ⟨u,hu⟩ := allow i
    exact hu ▸ Relaxed.preset u
  have ssub : budgets (supported A B) ⊆ budgets (actual A) := by
    rintro k ⟨pos,Q,allow,ok⟩
    refine ⟨pos,Q,?_,ok⟩
    intro i
    obtain ⟨u,_,hu⟩ := allow i
    exact ⟨u,hu⟩
  have ne : (budgets (supported A B)).Nonempty := positive_tolerance_finite A hB he
  have found := Nat.sInf_mem ((ne.mono ssub).mono asub)
  obtain ⟨pos,Q,allow,ok⟩ := found
  obtain ⟨M,c,s,v⟩ := finite_repair_menu A hB pos Q allow ok gaps allGaps
  exact ⟨Nat.sInf_le (asub (Nat.sInf_mem (ne.mono ssub))),Nat.sInf_le (ssub (Nat.sInf_mem ne)),
    Nat.sInf_le (pad_supported A hB pos M c s v)⟩

end SpectralMenus.Values
