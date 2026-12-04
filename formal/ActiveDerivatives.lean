import Repair
import Mathlib.Analysis.Calculus.Deriv.Slope

open Set Filter Topology
namespace SpectralMenus
variable {P : Type*} [TopologicalSpace P] [CompactSpace P]

theorem min_active (A : Family P) (p : ℝ) :
    ∃ u, Active A u p ∧ ∀ v, Active A v p → (A.L u).slope ≤ (A.L v).slope := by
  have compact : IsCompact {u | Active A u p} := (isClosed_eq
    (A.ci.add (continuous_const.mul A.cs)) continuous_const).isCompact
  obtain ⟨u,hu⟩ := A.attain p
  exact compact.exists_isMinOn ⟨u,hu⟩ A.cs.continuousOn

omit [CompactSpace P] in
theorem chord_bracket (A : Family P) {p x : ℝ} (lt : p<x) {u v}
    (au : Active A u p) (av : Active A v x) :
    (A.L v).slope ≤ slope A.F p x ∧ slope A.F p x ≤ (A.L u).slope := by
  rw [slope_def_field]
  have a := A.above v p
  have b := A.above u x
  change (A.L u).eval p=A.F p at au
  change (A.L v).eval x=A.F x at av
  unfold Line.eval at au av a b
  exact ⟨(le_div_iff₀ (sub_pos.mpr lt)).mpr (by linarith),
    (div_le_iff₀ (sub_pos.mpr lt)).mpr (by linarith)⟩

theorem right_derivative_min (A : Family P) {p : ℝ} {u : P} (au : Active A u p)
    (low : ∀ v, Active A v p → (A.L u).slope ≤ (A.L v).slope) :
    HasDerivWithinAt A.F (A.L u).slope (Ioi p) p := by
  rw [hasDerivWithinAt_iff_tendsto_slope' not_mem_Ioi_self]
  apply Metric.tendsto_nhds.mpr
  intro ε e
  let m := (A.L u).slope
  let bad := {y | ∃ v, (A.L v).slope ≤ m-ε ∧ Active A v y}
  have closed : IsClosed bad := closed_active A (isClosed_le A.cs continuous_const)
  have out : p ∈ badᶜ := by
    rintro ⟨v,h,hv⟩
    have le : m ≤ (A.L v).slope := low v hv
    linarith
  filter_upwards [mem_nhdsWithin_of_mem_nhds (closed.isOpen_compl.mem_nhds out),
    (self_mem_nhdsWithin : Ioi p ∈ 𝓝[>] p)] with y outside hy
  obtain ⟨v,hv⟩ := A.attain y
  have greater : m-ε < (A.L v).slope := lt_of_not_ge fun h => outside ⟨v,h,hv⟩
  have b := chord_bracket A hy au hv
  rw [Real.dist_eq,abs_lt]
  change -(ε) < slope A.F p y - m ∧ slope A.F p y - m < ε
  constructor <;> linarith [b.1,b.2,show (A.L u).slope=m from rfl]

theorem left_derivative_max (A : Family P) {p : ℝ} {u : P} (au : Active A u p)
    (high : ∀ v, Active A v p → (A.L v).slope ≤ (A.L u).slope) :
    HasDerivWithinAt A.F (A.L u).slope (Iio p) p := by
  rw [hasDerivWithinAt_iff_tendsto_slope' not_mem_Iio_self]
  apply Metric.tendsto_nhds.mpr
  intro ε e
  let m := (A.L u).slope
  let bad := {y | ∃ v, m+ε ≤ (A.L v).slope ∧ Active A v y}
  have closed : IsClosed bad := closed_active A (isClosed_le continuous_const A.cs)
  have out : p ∈ badᶜ := by
    rintro ⟨v,h,hv⟩
    have le : (A.L v).slope ≤ m := high v hv
    linarith
  filter_upwards [mem_nhdsWithin_of_mem_nhds (closed.isOpen_compl.mem_nhds out),
    (self_mem_nhdsWithin : Iio p ∈ 𝓝[<] p)] with y outside hy
  obtain ⟨v,hv⟩ := A.attain y
  have less : (A.L v).slope < m+ε := lt_of_not_ge fun h => outside ⟨v,h,hv⟩
  have b := chord_bracket A hy hv au
  rw [slope_comm] at b
  rw [Real.dist_eq,abs_lt]
  change -(ε) < slope A.F p y - m ∧ slope A.F p y - m < ε
  constructor <;> linarith [b.1,b.2,show (A.L u).slope=m from rfl]

theorem filled_derivative_interval (A : Family P) (B p : ℝ) (hp : p ∈ Ioo 0 B) (fill : Filled A B) :
    {s | ∃ u, Active A u p ∧ (A.L u).slope=s} =
      Icc (derivWithin A.F (Ioi p) p) (derivWithin A.F (Iio p) p) := by
  obtain ⟨u,au,low⟩ := min_active A p
  obtain ⟨v,av,high⟩ := max_active A p
  rw [(right_derivative_min A au low).derivWithin (uniqueDiffWithinAt_Ioi p),
    (left_derivative_max A av high).derivWithin (uniqueDiffWithinAt_Iio p)]
  ext s
  constructor
  · rintro ⟨w,aw,rfl⟩; exact ⟨low w aw,high w aw⟩
  · exact fill p hp u v au av s

end SpectralMenus
