import OneSided
import LongPathModelData
import LongPathZeroSite0Lo0
import LongPathZeroSite0Lo1

namespace SpectralMenus.LongPathModelE0S0
open ArchiveModel LongPathModelData
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((0:ℝ)/1)
noncomputable def value : ℝ := ((-1453242380051:ℝ)/274877906944)
noncomputable def vals : Fin 2 → ℝ := ![LongPathZeroSite0Lo0.threshold,LongPathZeroSite0Lo1.threshold]
theorem total : ∑ j,vals j=((-1453242380051:ℝ)/274877906944) := by
  norm_num [Fin.sum_univ_two,vals,LongPathZeroSite0Lo0.threshold,LongPathZeroSite0Lo1.threshold,LongPathData.base]
theorem raw : ∀ P : Preset, ((-1453242380051:ℝ)/274877906944)≤(LongPathZeroSite0Lo0.H*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤4096) LongPathZeroSite0Lo0.sym vals (by
    intro j; fin_cases j
    · exact LongPathZeroSite0Lo0.strict_count.le
    · exact LongPathZeroSite0Lo1.strict_count.le)
  rwa [total] at h
theorem priced (P : Preset) : (branch M (0:Fin 2) P).eval price=(LongPathZeroSite0Lo0.H*P.val).trace+price*((4779704238462593:ℝ)/144115188075855872) := by
  rw [eval_branch]
  have eqp : price=LongPathZeroSite0Lo0.price := by norm_num [price,LongPathZeroSite0Lo0.price]
  rw [eqp]; rfl
theorem floor (P : Preset) : value≤(branch M (0:Fin 2) P).eval price := by
  rw [priced]; exact (by norm_num [value,price] : value≤((-1453242380051:ℝ)/274877906944)+price*((4779704238462593:ℝ)/144115188075855872)).trans (add_le_add_right (raw P) _)

end SpectralMenus.LongPathModelE0S0
