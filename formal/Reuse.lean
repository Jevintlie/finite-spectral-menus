import PhysicalEndpoint

open Set
namespace SpectralMenus.Reuse
open PhysicalEndpoint

variable {P : Type*} [TopologicalSpace P]

def gap (F : Family P) (a fa s q : ℝ) := F.F q-fa-(q-a)*s

/-- A cached minimizing line supports the site curve at q. Subtracting the
endpoint chord adjusts the supporting slope by its slope s. -/
theorem support (F : Family P) (u : P) {q : ℝ} (active : Active F u q)
    (a fa s x : ℝ) :
    gap F a fa s x ≤ gap F a fa s q+(x-q)*((F.L u).slope-s) := by
  have upper := F.above u x
  unfold Active Line.eval at active
  unfold Line.eval at upper
  unfold gap
  rw [←active]
  linarith

theorem bracket_right (F : Family P) (u : P) {q x s : ℝ} (active : Active F u q)
    (slope : s<(F.L u).slope) (a fa : ℝ) (maximizes : gap F a fa s q≤gap F a fa s x) :
    q≤x := by
  by_contra! bad
  have neg := mul_neg_of_neg_of_pos (sub_neg.mpr bad) (sub_pos.mpr slope)
  linarith [support F u active a fa s x]

theorem bracket_left (F : Family P) (u : P) {q x s : ℝ} (active : Active F u q)
    (slope : (F.L u).slope<s) (a fa : ℝ) (maximizes : gap F a fa s q≤gap F a fa s x) :
    x≤q := by
  by_contra! bad
  have neg := mul_neg_of_pos_of_neg (sub_pos.mpr bad) (sub_neg.mpr slope)
  linarith [support F u active a fa s x]

theorem cache_bounds (F : Family P) (u : P) {a b q fa fb : ℝ} (ab : a<b) (hq : q ∈ Icc a b)
    :
    gap F a fa ((fb-fa)/(b-a)) q ≤ dual F.F a b fa fb ∧
    dual F.F a b fa fb ≤ worst (F.L u) a b fa fb := by
  have cont : Continuous (gap F a fa ((fb-fa)/(b-a))) :=
    (F.cf.sub continuous_const).sub ((continuous_id.sub continuous_const).mul continuous_const)
  obtain ⟨z,hz,eq,maxz⟩ := isCompact_Icc.exists_sSup_image_eq_and_ge
    (nonempty_Icc.mpr ab.le) cont.continuousOn
  refine ⟨(maxz q hq).trans_eq eq.symm,?_⟩
  let s := (fb-fa)/(b-a)
  have chord : fb=fa+(b-a)*s := by dsimp [s]; field_simp [sub_ne_zero.mpr ab.ne']
  have lin (x : ℝ) : (F.L u).eval x-fa-(x-a)*s =
      (F.L u).eval a-fa+(x-a)*((F.L u).slope-s) := by unfold Line.eval; ring
  have linb (x : ℝ) : (F.L u).eval x-fa-(x-a)*s =
      (F.L u).eval b-fb+(x-b)*((F.L u).slope-s) := by
    rw [chord]; unfold Line.eval; ring
  refine eq.le.trans ?_
  have above := F.above u z
  change F.F z-fa-(z-a)*s ≤ _
  refine (sub_le_sub_right (sub_le_sub_right above _) _).trans ?_
  rcases le_total (F.L u).slope s with neg|pos
  · rw [lin]
    apply le_trans _ (le_max_left ..)
    linarith only [mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hz.1) (sub_nonpos.mpr neg)]
  · rw [linb]
    apply le_trans _ (le_max_right ..)
    linarith only [mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hz.2) (sub_nonneg.mpr pos)]

end SpectralMenus.Reuse
