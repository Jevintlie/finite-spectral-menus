import Relaxation

open Set
namespace SpectralMenus

variable {P : Type*} [TopologicalSpace P] [CompactSpace P]

theorem right_support (A : Family P) {p b s : ℝ} (pb : p<b)
    (peak : ∀ x ∈ Ioc p b, A.F x-x*s ≤ A.F p-p*s) :
    ∃ u, (A.L u).slope ≤ s ∧ Active A u p := by
  have h := closed_active A (isClosed_le A.cs (continuous_const (y:=s)))
  apply h.closure_subset_iff.mpr ?_ (show p ∈ closure (Ioc p b) by rw [closure_Ioc pb.ne]; exact ⟨le_rfl,pb.le⟩)
  intro x hx
  obtain ⟨u,eu⟩ := A.attain x
  refine ⟨u,?_,eu⟩
  have l := A.above u p
  have z := peak x hx
  unfold Line.eval at l eu
  change (A.L u).slope ≤ s
  by_contra! gt
  nlinarith [mul_pos (sub_pos.mpr hx.1) (sub_pos.mpr gt)]

theorem left_support (A : Family P) {a p s : ℝ} (ap : a<p)
    (peak : ∀ x ∈ Ico a p, A.F x-x*s ≤ A.F p-p*s) :
    ∃ u, s ≤ (A.L u).slope ∧ Active A u p := by
  have h := closed_active A (isClosed_le (continuous_const (y:=s)) A.cs)
  apply h.closure_subset_iff.mpr ?_ (show p ∈ closure (Ico a p) by rw [closure_Ico ap.ne]; exact ⟨ap.le,le_rfl⟩)
  intro x hx
  obtain ⟨u,eu⟩ := A.attain x
  refine ⟨u,?_,eu⟩
  have l := A.above u p
  have z := peak x hx
  unfold Line.eval at l eu
  change s ≤ (A.L u).slope
  by_contra! lt
  nlinarith [mul_pos (sub_pos.mpr hx.2) (sub_pos.mpr lt)]

/-- Fixed-site duality permits global endpoint benchmarks different from
the site's own envelope. The fully populated optimal slope intervals apply
only at interior prices. The endpoint cases use a one-sided support. -/
theorem site_endpoint (A : Family P) {B a b : ℝ} (fill : Filled A B)
    (ha : 0 ≤ a) (ab : a<b) (hb : b ≤ B) (fa fb : ℝ) :
    let s := (fb-fa)/(b-a)
    ∃ p ∈ Icc a b, ∃ u : P, Active A u p ∧
      max ((A.L u).eval a-fa) ((A.L u).eval b-fb) = A.F p-fa-(p-a)*s ∧
      (∀ x ∈ Icc a b, A.F x-fa-(x-a)*s ≤ A.F p-fa-(p-a)*s) ∧
      ∀ v, A.F p-fa-(p-a)*s ≤ max ((A.L v).eval a-fa) ((A.L v).eval b-fb) := by
  let s := (fb-fa)/(b-a)
  let H (x : ℝ) := A.F x-x*s
  obtain ⟨p,hp,mx⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr ab.le)
    (show ContinuousOn H (Icc a b) from (A.cf.sub (continuous_id.mul continuous_const)).continuousOn)
  have peak (x : ℝ) (hx : x ∈ Icc a b) : A.F x-x*s ≤ A.F p-p*s := mx hx
  have ch : fb-fa=(b-a)*s := by dsimp [s]; rw [mul_comm,div_mul_cancel₀ _ (sub_pos.mpr ab).ne']
  let d := A.F p-fa-(p-a)*s
  have weak (v : P) : d ≤ max ((A.L v).eval a-fa) ((A.L v).eval b-fb) := by
    let e := max ((A.L v).eval a-fa) ((A.L v).eval b-fb)
    have ea : (A.L v).eval a-fa ≤ e := le_max_left _ _
    have eb : (A.L v).eval b-fb ≤ e := le_max_right _ _
    let l : Line := ⟨fa-a*s,s⟩
    have ca : (A.L v).eval a ≤ l.eval a+e := by change _ ≤ fa-a*s+a*s+e; linarith
    have cb : (A.L v).eval b ≤ l.eval b+e := by change _ ≤ fa-a*s+b*s+e; linarith
    have cp := affine_between _ _ hp.1 hp.2 ca cb
    change (A.L v).eval p ≤ fa-a*s+p*s+e at cp
    change A.F p-fa-(p-a)*s ≤ e
    linarith [A.above v p]
  have actual : ∃ u, Active A u p ∧ max ((A.L u).eval a-fa) ((A.L u).eval b-fb) ≤ d := by
    rcases lt_or_eq_of_le hp.1 with ap|ap
    · rcases lt_or_eq_of_le hp.2 with pb|pb
      · obtain ⟨⟨i,lo,ai⟩,⟨j,hi,aj⟩⟩ := bracket A ap pb peak
        obtain ⟨u,au,su⟩ := fill p ⟨ha.trans_lt ap,pb.trans_le hb⟩ i j ai aj s ⟨lo,hi⟩
        refine ⟨u,au,max_le ?_ ?_⟩ <;> change (A.L u).eval p=A.F p at au <;>
          unfold Line.eval at au ⊢ <;> rw [su] at au ⊢ <;> unfold d <;> linarith
      · obtain ⟨u,hi,au⟩ := left_support A ap (fun x hx => peak x ⟨hx.1,hx.2.le.trans hp.2⟩)
        refine ⟨u,au,max_le ?_ ?_⟩ <;> change (A.L u).eval p=A.F p at au <;>
          unfold Line.eval at au ⊢ <;> unfold d <;> simp only [←pb] at ch ⊢ <;>
          nlinarith [mul_nonneg (sub_nonneg.mpr ap.le) (sub_nonneg.mpr hi)]
    · obtain ⟨u,lo,au⟩ := right_support A (ap ▸ ab) (fun x hx => peak x ⟨hp.1.trans hx.1.le,hx.2⟩)
      refine ⟨u,au,max_le ?_ ?_⟩ <;> change (A.L u).eval p=A.F p at au <;>
        unfold Line.eval at au ⊢ <;> unfold d <;> subst a <;>
        nlinarith [mul_nonneg (sub_nonneg.mpr ab.le) (sub_nonneg.mpr lo)]
  obtain ⟨u,au,ub⟩ := actual
  exact ⟨p,hp,u,au,le_antisymm ub (weak u),fun x hx => by linarith only [peak x hx],weak⟩

end SpectralMenus
