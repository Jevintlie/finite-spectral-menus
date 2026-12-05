import SpectralFamily
import Mathlib.Data.Matrix.Notation
import Mathlib.Algebra.BigOperators.Fin

open Matrix Set
namespace SpectralMenus.SiteDependentExample
open SpectralFamily Projectors

abbrev Preset := grass (Fin 2) 1

private def axis (i : Fin 2) : Preset :=
  ⟨diagonal (mark {i}), (selected {i}).1, by simpa using (selected {i}).2⟩

/-- The cheaper of two sites, each with its own reward and resource matrices. -/
noncomputable def cost (P : Preset) (p : ℝ) : ℝ :=
  let traceCost (a c : Fin 2 → ℝ) := -(diagonal a * P.val).trace +
    p*(diagonal c * P.val).trace
  min (traceCost ![2,2] ![2,1]) (traceCost ![1,2] ![0,1])

private theorem cost_formula (P : Preset) (p : ℝ) :
    cost P p = min (-2+p*(1+P.val 0 0)) (-2+P.val 0 0+p*(1-P.val 0 0)) := by
  have mass := P.property.2
  simp [Matrix.trace,Fin.sum_univ_two] at mass
  unfold cost
  simp [Matrix.trace,Matrix.diagonal_mul,Fin.sum_univ_two]
  congr 1 <;> nlinarith [congrArg (p*·) mass]

theorem adaptive_value (p : ℝ) (hp : p ∈ Icc 0 1) :
    IsLeast (Set.range (fun P : Preset => cost P p)) (-2+p) := by
  constructor
  · refine ⟨axis 1,?_⟩
    change cost (axis 1) p = _
    rw [cost_formula]
    simp [axis,mark]
  · rintro _ ⟨P,rfl⟩
    change _ ≤ cost P p
    rw [cost_formula,le_min_iff]
    have t := (weights P.property.1 0).1
    constructor <;> nlinarith [mul_nonneg hp.1 t,mul_nonneg (sub_nonneg.mpr hp.2) t]

theorem first_axis_regret (p : ℝ) : cost (axis 0) p - (-2+p) = min p (1-p) := by
  rw [cost_formula]
  simp only [axis,Matrix.diagonal_apply_eq,mark,Finset.mem_singleton,if_true]
  rcases le_total p (1-p) with h|h
  · rw [min_eq_left h,min_eq_left (by linarith)]; ring
  · rw [min_eq_right h,min_eq_right (by linarith)]; ring

/-- A feasible projector has zero endpoint regret and strictly positive interior regret. -/
theorem endpoint_failure : ∃ P : Preset,
    cost P 0 - (-2+0) = 0 ∧ cost P 1 - (-2+1) = 0 ∧
    cost P (1/2) - (-2+1/2) = 1/2 := by
  refine ⟨axis 0,?_⟩
  rw [first_axis_regret,first_axis_regret,first_axis_regret]
  norm_num

end SpectralMenus.SiteDependentExample
