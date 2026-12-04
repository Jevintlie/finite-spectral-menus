import Relaxation

open Set
namespace SpectralMenus
variable {P : Type*} [TopologicalSpace P] [CompactSpace P]

def Supported (A : Family P) (B : ℝ) (u : P) :=
  ∃ p ∈ Icc 0 B, Active A u p

def MenuOK (F : ℝ → ℝ) {K : ℕ} (Q : Fin K → Line) (B e : ℝ) :=
  ∀ x ∈ Icc 0 B, ∃ i, (Q i).eval x-F x ≤ e

omit [CompactSpace P] in
theorem endpoint_transfer (A : Family P) (B : ℝ) (B0 : 0 ≤ B) {K : ℕ} {e d : ℝ}
    (d0 : 0 ≤ d) (Q : Fin K → Line) (ok : MenuOK A.F Q B e)
    (replaceSeg : ∀ i a b, 0 ≤ a → a<b → b ≤ B →
      (Q i).eval a-A.F a ≤ e → (Q i).eval b-A.F b ≤ e →
      ∃ u, Supported A B u ∧ (A.L u).eval a-A.F a ≤ d ∧ (A.L u).eval b-A.F b ≤ d) :
    ∃ M : Fin K → P, (∀ i, Supported A B (M i)) ∧ MenuOK A.F (fun i => A.L (M i)) B d := by
  classical
  have one (i : Fin K) : ∃ u, Supported A B u ∧
      ∀ x ∈ Icc 0 B, (Q i).eval x-A.F x ≤ e → (A.L u).eval x-A.F x ≤ d := by
    let S := Icc 0 B ∩ {x | (Q i).eval x-A.F x ≤ e}
    have comp : IsCompact S := isCompact_Icc.inter_right (isClosed_le
      (((continuous_const.add (continuous_id.mul continuous_const)).sub A.cf) :
        Continuous (fun x => (Q i).eval x-A.F x)) continuous_const)
    by_cases ne : S.Nonempty
    · obtain ⟨a,ha,low⟩ := comp.exists_isMinOn ne continuous_id.continuousOn
      obtain ⟨b,hb,high⟩ := comp.exists_isMaxOn ne continuous_id.continuousOn
      rcases lt_or_eq_of_le (show a ≤ b from low hb) with ab|ab
      · obtain ⟨u,su,ua,ub⟩ := replaceSeg i a b ha.1.1 ab hb.1.2 ha.2 hb.2
        refine ⟨u,su,?_⟩
        intro x hx h
        obtain ⟨v,hv⟩ := A.attain x
        have h₁ : (A.L u).eval a ≤ (A.L v).eval a+d := by linarith [A.above v a]
        have h₂ : (A.L u).eval b ≤ (A.L v).eval b+d := by linarith [A.above v b]
        have bound := affine_between _ _ (show a ≤ x from low ⟨hx,h⟩)
          (show x ≤ b from high ⟨hx,h⟩) h₁ h₂
        linarith
      · obtain ⟨u,hu⟩ := A.attain a
        refine ⟨u,⟨a,ha.1,hu⟩,?_⟩
        intro x hx h
        have eq : a=x := le_antisymm (low ⟨hx,h⟩) (ab ▸ (show x ≤ b from high ⟨hx,h⟩))
        rw [←eq,hu,sub_self]; exact d0
    · obtain ⟨u,hu⟩ := A.attain 0
      exact ⟨u,⟨0,⟨le_rfl,B0⟩,hu⟩,fun x hx h => (ne ⟨x,hx,h⟩).elim⟩
  choose M sup useM using one
  refine ⟨M,sup,fun x hx => ?_⟩
  obtain ⟨i,hi⟩ := ok x hx
  exact ⟨i,useM i x hx hi⟩

omit [CompactSpace P] in
theorem factor_menu (A : Family P) {B e : ℝ} (B0 : 0 ≤ B) (e0 : 0 ≤ e)
    {K : ℕ} (Q : Fin K → Line) (rel : ∀ i, Relaxed A.L (Q i)) (ok : MenuOK A.F Q B e) :
    ∃ M : Fin K → P, (∀ i, Supported A B (M i)) ∧ MenuOK A.F (fun i => A.L (M i)) B (2*e) := by
  apply endpoint_transfer A B B0 (by linarith) Q ok
  intro i a b ha ab hb ga gb
  obtain ⟨u,hu⟩ := A.attain ((a+b)/2)
  have H := segment_factor (A.L u) (Q i) A.F (A.above u a) (A.above u b)
    (hu.le.trans (relaxed_above A (rel i) _)) ga gb
  exact ⟨u,⟨_,⟨by linarith,by linarith⟩,hu⟩,max_le_iff.mp H⟩

theorem exact_menu (A : Family P) {B e : ℝ} (B0 : 0 ≤ B) (e0 : 0 ≤ e)
    (fill : Filled A B) {K : ℕ} (Q : Fin K → Line)
    (rel : ∀ i, Relaxed A.L (Q i)) (ok : MenuOK A.F Q B e) :
    ∃ M : Fin K → P, (∀ i, Supported A B (M i)) ∧ MenuOK A.F (fun i => A.L (M i)) B e := by
  apply endpoint_transfer A B B0 e0 Q ok
  intro i a b ha ab hb ga gb
  obtain ⟨p,hp,u,v,w,hw,au,av,ela,elb,_,optimal⟩ := optimal_mix A ab
  let g := mix (A.L u) (A.L v) w
  have betweenS : ∃ i j, Active A i p ∧ Active A j p ∧ g.slope ∈ Icc (A.L i).slope (A.L j).slope := by
    change ∃ i j, Active A i p ∧ Active A j p ∧
      (1-w)*(A.L u).slope+w*(A.L v).slope ∈ Icc (A.L i).slope (A.L j).slope
    rcases le_total (A.L u).slope (A.L v).slope with h|h
    · refine ⟨u,v,au,av,?_,?_⟩ <;> nlinarith [mul_nonneg hw.1 (sub_nonneg.mpr h),
        mul_nonneg (sub_nonneg.mpr hw.2) (sub_nonneg.mpr h)]
    · refine ⟨v,u,av,au,?_,?_⟩ <;> nlinarith [mul_nonneg hw.1 (sub_nonneg.mpr h),
        mul_nonneg (sub_nonneg.mpr hw.2) (sub_nonneg.mpr h)]
  obtain ⟨j,k,aj,ak,br⟩ := betweenS
  obtain ⟨z,az,sz⟩ := fill p ⟨ha.trans_lt hp.1,hp.2.trans_le hb⟩ j k aj ak _ br
  have gp : g.eval p=A.F p := by change (mix _ _ _).eval p=_; rw [mix_eval,au,av]; ring
  change (A.L z).eval p=A.F p at az
  have same (x : ℝ) : (A.L z).eval x=g.eval x := by
    unfold Line.eval at az gp ⊢; rw [sz] at az ⊢; linarith
  have bd := (optimal (Q i) (rel i)).trans (max_le ga gb)
  exact ⟨z,⟨p,⟨ha.trans hp.1.le,hp.2.le.trans hb⟩,az⟩,
    (same a ▸ ela.le.trans bd), (same b ▸ elb.le.trans bd)⟩

end SpectralMenus
