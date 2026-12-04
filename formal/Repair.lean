import Menus

open Set
namespace SpectralMenus
variable {P : Type*} [TopologicalSpace P] [CompactSpace P]

theorem max_active (A : Family P) (p : ℝ) :
    ∃ v, Active A v p ∧ ∀ u, Active A u p → (A.L u).slope ≤ (A.L v).slope := by
  have compact : IsCompact {u | Active A u p} := (isClosed_eq
    (A.ci.add (continuous_const.mul A.cs)) continuous_const).isCompact
  obtain ⟨u,hu⟩ := A.attain p
  exact compact.exists_isMaxOn ⟨u,hu⟩ A.cs.continuousOn

def Gap (A : Family P) (p : ℝ) :=
  ∃ u v, Active A u p ∧ Active A v p ∧
    ∃ s ∈ Icc (A.L u).slope (A.L v).slope, ¬ ∃ z, Active A z p ∧ (A.L z).slope = s

/-- Each relaxed segment needs one primary supported preset and, only at a
missing slope, a common maximum-slope preset indexed solely by price. -/
theorem repair_segment (A : Family P) {a b B e : ℝ} (ha : 0 ≤ a) (ab : a < b) (hb : b ≤ B)
    (g : Line) (hg : Relaxed A.L g) (ga : g.eval a-A.F a ≤ e) (gb : g.eval b-A.F b ≤ e)
    (top : ℝ → P) (top_spec : ∀ p, Active A (top p) p ∧
      ∀ u, Active A u p → (A.L u).slope ≤ (A.L (top p)).slope) :
    ∃ u, Supported A B u ∧ ∃ key : Option ℝ,
      (∀ p ∈ key, p ∈ Ioo 0 B ∧ Gap A p) ∧
      ∀ x ∈ Icc a b, (A.L u).eval x-A.F x ≤ e ∨
        ∃ p ∈ key, (A.L (top p)).eval x-A.F x ≤ e := by
  classical
  obtain ⟨p,hp,i,j,w,hw,ai,aj,ea,eb,_,opt⟩ := optimal_mix A ab
  let m := mix (A.L i) (A.L j) w
  have mp : m.eval p=A.F p := by change (mix _ _ _).eval p=_; rw [mix_eval,ai,aj]; ring
  have d := (opt g hg).trans (max_le ga gb)
  have me (x : ℝ) (hx : x ∈ Icc a b) : m.eval x-A.F x ≤ e := by
    obtain ⟨v,hv⟩ := A.attain x
    have ma : m.eval a ≤ (A.L v).eval a+e := by change m.eval a-A.F a=_ at ea; linarith [A.above v a]
    have mb : m.eval b ≤ (A.L v).eval b+e := by change m.eval b-A.F b=_ at eb; linarith [A.above v b]
    linarith [affine_between _ _ hx.1 hx.2 ma mb]
  have pp : p ∈ Ioo 0 B := ⟨ha.trans_lt hp.1,hp.2.trans_le hb⟩
  have supported {u} (au : Active A u p) : Supported A B u := ⟨p,⟨pp.1.le,pp.2.le⟩,au⟩
  have br : ∃ lo hi, Active A lo p ∧ Active A hi p ∧
      (A.L lo).slope ≤ m.slope ∧ m.slope ≤ (A.L hi).slope := by
    rcases le_total (A.L i).slope (A.L j).slope with h|h
    · refine ⟨i,j,ai,aj,?_,?_⟩ <;> dsimp [m,mix] <;>
        nlinarith [mul_nonneg hw.1 (sub_nonneg.mpr h),mul_nonneg (sub_nonneg.mpr hw.2) (sub_nonneg.mpr h)]
    · refine ⟨j,i,aj,ai,?_,?_⟩ <;> dsimp [m,mix] <;>
        nlinarith [mul_nonneg hw.1 (sub_nonneg.mpr h),mul_nonneg (sub_nonneg.mpr hw.2) (sub_nonneg.mpr h)]
  obtain ⟨lo,hi,al,ah,sl,sh⟩ := br
  by_cases existsZ : ∃ z, Active A z p ∧ (A.L z).slope=m.slope
  · obtain ⟨z,az,sz⟩ := existsZ
    refine ⟨z,supported az,none,by simp,?_⟩
    intro x hx
    left
    have value := me x hx
    change (A.L z).eval p=A.F p at az
    unfold Line.eval at az mp value ⊢
    rw [sz] at az ⊢; linarith
  · refine ⟨lo,supported al,some p,?_,?_⟩
    · intro y hy; have eq : y=p := by simpa using hy.symm
      subst y; exact ⟨pp,lo,hi,al,ah,m.slope,⟨sl,sh⟩,existsZ⟩
    · intro x hx
      have value := me x hx
      rcases le_total p x with h|h
      · left
        change (A.L lo).eval p=A.F p at al
        unfold Line.eval at al mp value ⊢
        nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr sl)]
      · right
        refine ⟨p,rfl,?_⟩
        have sp := sh.trans ((top_spec p).2 hi ah)
        have ap : (A.L (top p)).eval p=A.F p := (top_spec p).1
        unfold Line.eval at ap mp value ⊢
        nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr sp)]

/-- Any relaxed K-menu has a supported repair at the same tolerance.
Its extra indices form a finite subset of the actual gap prices with
cardinality at most K. This also applies to infinitely many gap prices. -/
theorem repair_menu (A : Family P) {B e : ℝ} (hB : 0 ≤ B) (he : 0 ≤ e)
    {K : ℕ} (Q : Fin K → Line) (rel : ∀ i, Relaxed A.L (Q i)) (ok : MenuOK A.F Q B e) :
    ∃ keys : Finset ℝ, keys.card ≤ K ∧ (∀ p ∈ keys, p ∈ Ioo 0 B ∧ Gap A p) ∧
    ∃ M : Finset P, M.card ≤ K+keys.card ∧ (∀ u ∈ M, Supported A B u) ∧
      ∀ x ∈ Icc 0 B, ∃ u ∈ M, (A.L u).eval x-A.F x ≤ e := by
  classical
  choose top ts using max_active A
  have one (i : Fin K) : ∃ u, Supported A B u ∧ ∃ key : Option ℝ,
      (∀ p ∈ key, p ∈ Ioo 0 B ∧ Gap A p) ∧ ∀ x ∈ Icc 0 B, (Q i).eval x-A.F x ≤ e →
      (A.L u).eval x-A.F x ≤ e ∨ ∃ p ∈ key, (A.L (top p)).eval x-A.F x ≤ e := by
    let S := Icc 0 B ∩ {x | (Q i).eval x-A.F x ≤ e}
    have comp : IsCompact S := isCompact_Icc.inter_right (isClosed_le
      (((continuous_const.add (continuous_id.mul continuous_const)).sub A.cf) :
        Continuous (fun x => (Q i).eval x-A.F x)) continuous_const)
    by_cases ne : S.Nonempty
    · obtain ⟨a,ha,low⟩ := comp.exists_isMinOn ne continuous_id.continuousOn
      obtain ⟨b,hb,high⟩ := comp.exists_isMaxOn ne continuous_id.continuousOn
      rcases lt_or_eq_of_le (show a ≤ b from low hb) with ab|ab
      · obtain ⟨u,su,key,hkey,serv⟩ := repair_segment A ha.1.1 ab hb.1.2 (Q i) (rel i)
          ha.2 hb.2 top ts
        exact ⟨u,su,key,hkey,fun x hx he => serv x ⟨low ⟨hx,he⟩,high ⟨hx,he⟩⟩⟩
      · obtain ⟨u,hu⟩ := A.attain a
        refine ⟨u,⟨a,ha.1,hu⟩,none,by simp,?_⟩
        intro x hx h
        have eq : a=x := le_antisymm (low ⟨hx,h⟩) (ab ▸ (show x ≤ b from high ⟨hx,h⟩))
        left; rw [←eq,hu,sub_self]; exact he
    · obtain ⟨u,hu⟩ := A.attain 0
      exact ⟨u,⟨0,⟨le_rfl,hB⟩,hu⟩,none,by simp,fun x hx h => (ne ⟨x,hx,h⟩).elim⟩
  choose u su key hk serve using one
  let base := Finset.univ.image u
  let allKeys := Finset.univ.image (fun i => (key i).getD 0)
  let keys := allKeys.filter (fun y => ∃ i, y ∈ key i)
  have km {i p} (h : p ∈ key i) : p ∈ keys := by
    apply Finset.mem_filter.mpr
    exact ⟨Finset.mem_image.mpr ⟨i,Finset.mem_univ _,by change key i=some p at h; simp [h]⟩,i,h⟩
  have gaps : ∀ p ∈ keys, p ∈ Ioo 0 B ∧ Gap A p := by
    intro p h; obtain ⟨i,hi⟩ := (Finset.mem_filter.mp h).2; exact hk i p hi
  have cBase : base.card ≤ K := by simpa [base] using
    (Finset.card_image_le (s := Finset.univ) (f := u))
  have cKeys : keys.card ≤ K := by
    apply (Finset.card_le_card (Finset.filter_subset _ _)).trans
    simpa [allKeys] using (Finset.card_image_le (s := Finset.univ) (f := fun i => (key i).getD 0))
  refine ⟨keys,cKeys,gaps,base ∪ keys.image top,(Finset.card_union_le _ _).trans
    (Nat.add_le_add cBase Finset.card_image_le),?_,?_⟩
  · intro v hv
    rcases Finset.mem_union.mp hv with h|h
    · obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp h; exact su i
    · obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp h
      exact ⟨p,⟨(gaps p hp).1.1.le,(gaps p hp).1.2.le⟩,(ts p).1⟩
  · intro x hx
    obtain ⟨i,hi⟩ := ok x hx
    rcases serve i x hx hi with h|⟨p,hp,h⟩
    · exact ⟨u i,Finset.mem_union_left _ (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩),h⟩
    · exact ⟨top p,Finset.mem_union_right _ (Finset.mem_image.mpr ⟨p,km hp,rfl⟩),h⟩

theorem finite_repair_menu (A : Family P) {B e : ℝ} (hB : 0 ≤ B) (he : 0 ≤ e)
    {K : ℕ} (Q : Fin K → Line) (rel : ∀ i, Relaxed A.L (Q i)) (ok : MenuOK A.F Q B e)
    (gaps : Finset ℝ) (allGaps : ∀ p ∈ Ioo 0 B, Gap A p → p ∈ gaps) :
    ∃ M : Finset P, M.card ≤ K+min K gaps.card ∧ (∀ u ∈ M, Supported A B u) ∧
      ∀ x ∈ Icc 0 B, ∃ u ∈ M, (A.L u).eval x-A.F x ≤ e := by
  obtain ⟨keys,k,hkeys,M,c,s,v⟩ := repair_menu A hB he Q rel ok
  have sub : keys ⊆ gaps := fun p hp => allGaps p (hkeys p hp).1 (hkeys p hp).2
  exact ⟨M,c.trans (Nat.add_le_add_left (le_min k (Finset.card_le_card sub)) K),s,v⟩

end SpectralMenus
