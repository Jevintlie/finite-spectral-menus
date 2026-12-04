import OneSided
import LongPathModelData
import LongPathSplitSite1Lo0
import LongPathSplitSite1Lo1

namespace SpectralMenus.LongPathModelE1S1
open ArchiveModel LongPathModelData
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((48921289:ℝ)/67108864)
noncomputable def value : ℝ := ((-9786800084410077072406569:ℝ)/2417851639229258349412352)
noncomputable def vals : Fin 2 → ℝ := ![LongPathSplitSite1Lo0.threshold,LongPathSplitSite1Lo1.threshold]
theorem total : ∑ j,vals j=((-4468002294987:ℝ)/1099511627776) := by
  norm_num [Fin.sum_univ_two,vals,LongPathSplitSite1Lo0.threshold,LongPathSplitSite1Lo1.threshold,LongPathData.base]
theorem raw : ∀ P : Preset, ((-4468002294987:ℝ)/1099511627776)≤(LongPathSplitSite1Lo0.H*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤4096) LongPathSplitSite1Lo0.sym vals (by
    intro j; fin_cases j
    · exact LongPathSplitSite1Lo0.strict_count.le
    · exact LongPathSplitSite1Lo1.strict_count.le)
  rwa [total] at h
theorem priced (P : Preset) : (branch M (1:Fin 2) P).eval price=(LongPathSplitSite1Lo0.H*P.val).trace+price*((785769731579295:ℝ)/36028797018963968) := by
  rw [eval_branch]
  have eqp : price=LongPathSplitSite1Lo0.price := by norm_num [price,LongPathSplitSite1Lo0.price]
  rw [eqp]; rfl
theorem floor (P : Preset) : value≤(branch M (1:Fin 2) P).eval price := by
  rw [priced]; exact (by norm_num [value,price] : value≤((-4468002294987:ℝ)/1099511627776)+price*((785769731579295:ℝ)/36028797018963968)).trans (add_le_add_right (raw P) _)

end SpectralMenus.LongPathModelE1S1
