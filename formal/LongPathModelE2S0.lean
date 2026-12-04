import OneSided
import LongPathModelData
import LongPathEndSite0Lo0
import LongPathEndSite0Lo1

namespace SpectralMenus.LongPathModelE2S0
open ArchiveModel LongPathModelData
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((2:ℝ)/1)
noncomputable def value : ℝ := ((-224927673204877695:ℝ)/72057594037927936)
noncomputable def vals : Fin 2 → ℝ := ![LongPathEndSite0Lo0.threshold,LongPathEndSite0Lo1.threshold]
theorem total : ∑ j,vals j=((-876264104627:ℝ)/274877906944) := by
  norm_num [Fin.sum_univ_two,vals,LongPathEndSite0Lo0.threshold,LongPathEndSite0Lo1.threshold,LongPathData.base]
theorem raw : ∀ P : Preset, ((-876264104627:ℝ)/274877906944)≤(LongPathEndSite0Lo0.H*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤4096) LongPathEndSite0Lo0.sym vals (by
    intro j; fin_cases j
    · exact LongPathEndSite0Lo0.strict_count.le
    · exact LongPathEndSite0Lo1.strict_count.le)
  rwa [total] at h
theorem priced (P : Preset) : (branch M (0:Fin 2) P).eval price=(LongPathEndSite0Lo0.H*P.val).trace+price*((4779704238462593:ℝ)/144115188075855872) := by
  rw [eval_branch]
  have eqp : price=LongPathEndSite0Lo0.price := by norm_num [price,LongPathEndSite0Lo0.price]
  rw [eqp]; rfl
theorem floor (P : Preset) : value≤(branch M (0:Fin 2) P).eval price := by
  rw [priced]; exact (by norm_num [value,price] : value≤((-876264104627:ℝ)/274877906944)+price*((4779704238462593:ℝ)/144115188075855872)).trans (add_le_add_right (raw P) _)

end SpectralMenus.LongPathModelE2S0
