import OneSided
import LongPathModelData
import LongPathSplitSite0Lo0
import LongPathSplitSite0Lo1

namespace SpectralMenus.LongPathModelE1S0
open ArchiveModel LongPathModelData
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((48921289:ℝ)/67108864)
noncomputable def value : ℝ := ((-39918346013702723919747767:ℝ)/9671406556917033397649408)
noncomputable def vals : Fin 2 → ℝ := ![LongPathSplitSite0Lo0.threshold,LongPathSplitSite0Lo1.threshold]
theorem total : ∑ j,vals j=((-4564773838193:ℝ)/1099511627776) := by
  norm_num [Fin.sum_univ_two,vals,LongPathSplitSite0Lo0.threshold,LongPathSplitSite0Lo1.threshold,LongPathData.base]
theorem raw : ∀ P : Preset, ((-4564773838193:ℝ)/1099511627776)≤(LongPathSplitSite0Lo0.H*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤4096) LongPathSplitSite0Lo0.sym vals (by
    intro j; fin_cases j
    · exact LongPathSplitSite0Lo0.strict_count.le
    · exact LongPathSplitSite0Lo1.strict_count.le)
  rwa [total] at h
theorem priced (P : Preset) : (branch M (0:Fin 2) P).eval price=(LongPathSplitSite0Lo0.H*P.val).trace+price*((4779704238462593:ℝ)/144115188075855872) := by
  rw [eval_branch]
  have eqp : price=LongPathSplitSite0Lo0.price := by norm_num [price,LongPathSplitSite0Lo0.price]
  rw [eqp]; rfl
theorem floor (P : Preset) : value≤(branch M (0:Fin 2) P).eval price := by
  rw [priced]; exact (by norm_num [value,price] : value≤((-4564773838193:ℝ)/1099511627776)+price*((4779704238462593:ℝ)/144115188075855872)).trans (add_le_add_right (raw P) _)

end SpectralMenus.LongPathModelE1S0
