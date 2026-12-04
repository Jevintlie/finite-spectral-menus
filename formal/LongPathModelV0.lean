import OneSided
import LongPathModelData
import LongPathZeroSite0Hi0
import LongPathZeroSite0Hi1

namespace SpectralMenus.LongPathModelV0
open ArchiveModel LongPathModelData
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((0:ℝ)/1)
noncomputable def value : ℝ := ((-2906484760101:ℝ)/549755813888)
noncomputable def vals : Fin 2 → ℝ := ![LongPathZeroSite0Hi0.threshold,LongPathZeroSite0Hi1.threshold]
theorem total : ∑ j,vals j=((-2906484760101:ℝ)/549755813888) := by
  norm_num [Fin.sum_univ_two,vals,LongPathZeroSite0Hi0.threshold,LongPathZeroSite0Hi1.threshold,LongPathData.base]
theorem raw : ∃ P : Preset, (LongPathZeroSite0Hi0.H*P.val).trace≤((-2906484760101:ℝ)/549755813888) := by
  have h := OneSided.minimum_upper (by decide : 2≤4096) LongPathZeroSite0Hi0.sym vals (by
    intro j; fin_cases j
    · exact (by decide : (0:Nat)<1).trans_eq LongPathZeroSite0Hi0.strict_count.symm
    · exact (by decide : (1:Nat)<2).trans_eq LongPathZeroSite0Hi1.strict_count.symm)
  rwa [total] at h
theorem priced (P : Preset) : (branch M (0:Fin 2) P).eval price=(LongPathZeroSite0Hi0.H*P.val).trace+price*((4779704238462593:ℝ)/144115188075855872) := by
  rw [eval_branch]
  have eqp : price=LongPathZeroSite0Hi0.price := by norm_num [price,LongPathZeroSite0Hi0.price]
  rw [eqp]; rfl
noncomputable def P : Preset := Classical.choose raw
theorem witness : (branch M (0:Fin 2) P).eval price≤value := by
  rw [priced]; exact (add_le_add_right (Classical.choose_spec raw) _).trans (by norm_num [price,value])

end SpectralMenus.LongPathModelV0
