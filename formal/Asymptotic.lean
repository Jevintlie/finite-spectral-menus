import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp

namespace SpectralMenus

open Filter Topology

/-- A nonincreasing supported optimum and the repair bound imply the shifted sandwich. -/
theorem shifted_repair_sandwich (rel actual supported : ℕ → ℝ) (q : ℕ)
    (nested : ∀ k > 0, rel k ≤ actual k ∧ actual k ≤ supported k)
    (mono : AntitoneOn supported (Set.Ioi 0))
    (repair : ∀ k > 0, supported (k + min k q) ≤ rel k)
    {k : ℕ} (hk : q < k) :
    rel k ≤ actual k ∧ actual k ≤ supported k ∧ supported k ≤ rel (k-q) := by
  have pos : 0 < k-q := by omega
  have size : k-q + min (k-q) q ≤ k := by omega
  exact ⟨(nested k (by omega)).1,(nested k (by omega)).2,
    (mono (show 0 < k-q + min (k-q) q by omega) (show 0 < k by omega) size).trans
      (repair (k-q) pos)⟩

/-- Shifting the natural-number budget by a fixed number preserves the leading power law. -/
theorem shifted_power_law (rel : ℕ → ℝ) (q : ℕ) (c a : ℝ) (hc : 0 < c)
    (law : Tendsto (fun k : ℕ => rel k / (c * (k : ℝ)^a)) atTop (𝓝 1)) :
    Tendsto (fun k : ℕ => rel (k-q) / (c * (k : ℝ)^a)) atTop (𝓝 1) := by
  have small : Tendsto (fun k : ℕ => (q : ℝ)/(k : ℝ)) atTop (𝓝 0) :=
    tendsto_const_div_atTop_nhds_zero_nat _
  have ratio : Tendsto (fun k : ℕ => ((k-q : ℕ) : ℝ)/(k : ℝ)) atTop (𝓝 1) := by
    have base := (tendsto_const_nhds (x := (1:ℝ))).sub small
    apply (show Tendsto (fun k : ℕ => 1-(q:ℝ)/(k:ℝ)) atTop (𝓝 1) by simpa using base).congr'
    filter_upwards [eventually_ge_atTop (q+1)] with k hk
    have nk : (k:ℝ) ≠ 0 := by exact_mod_cast (show k ≠ 0 by omega)
    rw [Nat.cast_sub (show q ≤ k by omega),sub_div,div_self nk]
  have power := ratio.rpow_const (p := a) (Or.inl one_ne_zero)
  have shifted := law.comp (tendsto_sub_atTop_nat q)
  apply (show Tendsto (fun k : ℕ =>
    (rel (k-q)/(c*((k-q:ℕ):ℝ)^a)) * (((k-q:ℕ):ℝ)/(k:ℝ))^a) atTop (𝓝 1) by
    simpa [Function.comp_def] using shifted.mul power).congr'
  filter_upwards [eventually_ge_atTop (q+1)] with k hk
  have positive : 0 < ((k-q:ℕ):ℝ) := by exact_mod_cast (show 0 < k-q by omega)
  rw [Real.div_rpow positive.le (Nat.cast_nonneg _) a]
  have positiveK : 0 < (k:ℝ) := by exact_mod_cast (show 0 < k by omega)
  field_simp [hc.ne', (Real.rpow_pos_of_pos positive a).ne',
    (Real.rpow_pos_of_pos positiveK a).ne']; ring

/-- The manuscript's conditional law, taking a = -α. Both menu families have the same
leading coefficient as the relaxed family whenever the shifted repair sandwich holds. -/
theorem transfer_power_law (rel actual supported : ℕ → ℝ) (q : ℕ) (c a : ℝ) (hc : 0 < c)
    (law : Tendsto (fun k : ℕ => rel k / (c * (k:ℝ)^a)) atTop (𝓝 1))
    (sandwich : ∀ k > q, rel k ≤ actual k ∧ actual k ≤ supported k ∧ supported k ≤ rel (k-q)) :
    Tendsto (fun k : ℕ => actual k / (c * (k:ℝ)^a)) atTop (𝓝 1) ∧
    Tendsto (fun k : ℕ => supported k / (c * (k:ℝ)^a)) atTop (𝓝 1) := by
  have upper := shifted_power_law rel q c a hc law
  have bounds : ∀ᶠ k in atTop,
      rel k / (c*(k:ℝ)^a) ≤ actual k / (c*(k:ℝ)^a) ∧
      actual k / (c*(k:ℝ)^a) ≤ supported k / (c*(k:ℝ)^a) ∧
      supported k / (c*(k:ℝ)^a) ≤ rel (k-q) / (c*(k:ℝ)^a) := by
    filter_upwards [eventually_ge_atTop (q+1)] with k hk
    obtain ⟨l,m,u⟩ := sandwich k (by omega)
    have den := mul_nonneg hc.le (Real.rpow_nonneg (Nat.cast_nonneg k) a)
    exact ⟨div_le_div_of_nonneg_right l den,div_le_div_of_nonneg_right m den,
      div_le_div_of_nonneg_right u den⟩
  exact ⟨tendsto_of_tendsto_of_tendsto_of_le_of_le' law upper (bounds.mono fun _ h => h.1)
      (bounds.mono fun _ h => h.2.1.trans h.2.2),
    tendsto_of_tendsto_of_tendsto_of_le_of_le' law upper (bounds.mono fun _ h => h.1.trans h.2.1)
      (bounds.mono fun _ h => h.2.2)⟩

end SpectralMenus
