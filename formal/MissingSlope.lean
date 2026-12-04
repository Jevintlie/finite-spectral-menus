import Geometry
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

open Set
namespace SpectralMenus

/-- An interior missing slope yields a specific interval and an explicit
convex mixture that covers it, while every actual line exceeds that error
at one of its endpoints. The domain hypotheses are local to [0,B]. -/
theorem gap_witness {P : Type*} (L : P → Line) (F : ℝ → ℝ) {B p s : ℝ}
    (hp : 0 < p) (hB : p < B) (cont : ContinuousOn F (Icc 0 B))
    (above : ∀ u x, x ∈ Icc 0 B → F x ≤ (L u).eval x)
    (attain : ∀ x ∈ Icc 0 B, ∃ u, (L u).eval x = F x)
    (lo hi : P) (al : (L lo).eval p = F p) (ah : (L hi).eval p = F p)
    (sl : (L lo).slope < s) (sh : s < (L hi).slope)
    (missing : ∀ u, (L u).eval p = F p → (L u).slope ≠ s) :
    ∃ a b d w : ℝ, 0 ≤ a ∧ a < p ∧ p < b ∧ b ≤ B ∧ UnitPrice w ∧
      (∀ x ∈ Icc a b, (1-w)*(L lo).eval x+w*(L hi).eval x-F x ≤ d) ∧
      (∀ u, d < max ((L u).eval a-F a) ((L u).eval b-F b)) := by
  let H (x : ℝ) := F x-x*s
  have cH : ContinuousOn H (Icc 0 B) := cont.sub (continuous_id.mul continuous_const).continuousOn
  have nonnegB := hp.le.trans hB.le
  have l := above hi 0 ⟨le_rfl,nonnegB⟩
  have r := above lo B ⟨nonnegB,le_rfl⟩
  have left : H 0 < H p := by unfold H; unfold Line.eval at l ah; nlinarith [mul_pos hp (sub_pos.mpr sh)]
  have right : H B < H p := by unfold H; unfold Line.eval at r al; nlinarith [mul_pos (sub_pos.mpr hB) (sub_pos.mpr sl)]
  let v := max (H 0) (H B)
  have vp : v < H p := max_lt left right
  obtain ⟨a,ha,ea⟩ := intermediate_value_Icc hp.le
    (cH.mono (Icc_subset_Icc le_rfl hB.le)) (show v ∈ Icc (H 0) (H p) from ⟨le_max_left _ _,vp.le⟩)
  obtain ⟨b,hb,eb⟩ := intermediate_value_Icc' hB.le
    (cH.mono (Icc_subset_Icc hp.le le_rfl)) (show v ∈ Icc (H B) (H p) from ⟨le_max_right _ _,vp.le⟩)
  have ap : a < p := lt_of_le_of_ne ha.2 (fun eq => vp.ne (ea ▸ congrArg H eq))
  have pb : p < b := lt_of_le_of_ne hb.1 (fun eq => vp.ne (eb ▸ congrArg H eq.symm))
  let w := (s-(L lo).slope)/((L hi).slope-(L lo).slope)
  have den := sub_pos.mpr (sl.trans sh)
  have hw : UnitPrice w := ⟨div_nonneg (sub_nonneg.mpr sl.le) den.le,
    (div_le_one den).mpr (by linarith)⟩
  have wm := (div_mul_cancel₀ (s-(L lo).slope) den.ne')
  change w*((L hi).slope-(L lo).slope) = _ at wm
  have mixture (x : ℝ) :
      (1-w)*(L lo).eval x+w*(L hi).eval x = F p + (x-p)*s := by
    unfold Line.eval at al ah ⊢
    linear_combination (1-w)*al + w*ah + (x-p)*wm
  refine ⟨a,b,H p-v,w,ha.1,ap,pb,hb.2,hw,?_,?_⟩
  · intro x hx
    rw [mixture]
    have lowerH : v ≤ H x := by
      obtain ⟨u,active⟩ := attain x ⟨ha.1.trans hx.1,hx.2.trans hb.2⟩
      have aa := above u a ⟨ha.1,ap.le.trans hB.le⟩
      have bb := above u b ⟨hp.le.trans pb.le,hb.2⟩
      unfold H at ea eb ⊢
      unfold Line.eval at active aa bb
      rcases le_total s (L u).slope with h|h
      · nlinarith [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr h)]
      · nlinarith [mul_nonneg (sub_nonneg.mpr hx.2) (sub_nonneg.mpr h)]
    unfold H at lowerH ⊢
    linarith
  · intro u
    by_contra! bad
    have aa := (le_max_left _ _).trans bad
    have bb := (le_max_right _ _).trans bad
    have h := above u p ⟨hp.le,hB.le⟩
    unfold H at ea eb aa bb
    unfold Line.eval at aa bb h
    have slopeEq : (L u).slope = s := by
      rcases lt_trichotomy (L u).slope s with lt|eq|gt
      · nlinarith [mul_pos (sub_pos.mpr ap) (sub_pos.mpr lt)]
      · exact eq
      · nlinarith [mul_pos (sub_pos.mpr pb) (sub_pos.mpr gt)]
    exact missing u (by unfold Line.eval; rw [slopeEq] at aa h ⊢; linarith) slopeEq

end SpectralMenus
