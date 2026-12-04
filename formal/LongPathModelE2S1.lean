import OneSided
import LongPathModelData
import LongPathEndSite1Lo0
import LongPathEndSite1Lo1

namespace SpectralMenus.LongPathModelE2S1
open ArchiveModel LongPathModelData
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((2:ℝ)/1)
noncomputable def value : ℝ := ((-56361303987544673:ℝ)/18014398509481984)
noncomputable def vals : Fin 2 → ℝ := ![LongPathEndSite1Lo0.threshold,LongPathEndSite1Lo1.threshold]
theorem total : ∑ j,vals j=((-3487980573677:ℝ)/1099511627776) := by
  norm_num [Fin.sum_univ_two,vals,LongPathEndSite1Lo0.threshold,LongPathEndSite1Lo1.threshold,LongPathData.base]
theorem raw : ∀ P : Preset, ((-3487980573677:ℝ)/1099511627776)≤(LongPathEndSite1Lo0.H*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤4096) LongPathEndSite1Lo0.sym vals (by
    intro j; fin_cases j
    · exact LongPathEndSite1Lo0.strict_count.le
    · exact LongPathEndSite1Lo1.strict_count.le)
  rwa [total] at h
theorem priced (P : Preset) : (branch M (1:Fin 2) P).eval price=(LongPathEndSite1Lo0.H*P.val).trace+price*((785769731579295:ℝ)/36028797018963968) := by
  rw [eval_branch]
  have eqp : price=LongPathEndSite1Lo0.price := by norm_num [price,LongPathEndSite1Lo0.price]
  rw [eqp]; rfl
theorem floor (P : Preset) : value≤(branch M (1:Fin 2) P).eval price := by
  rw [priced]; exact (by norm_num [value,price] : value≤((-3487980573677:ℝ)/1099511627776)+price*((785769731579295:ℝ)/36028797018963968)).trans (add_le_add_right (raw P) _)

end SpectralMenus.LongPathModelE2S1
