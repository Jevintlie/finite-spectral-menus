import OneSided
import BGrid128R2Seed6401D0S1Lo0
import BGrid128R2Seed6401D0S1Lo1

namespace SpectralMenus.BGrid128R2Seed6401D0S1
open ArchiveModel BGrid128R2Seed6401Data
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((6352252248855229:ℝ)/18014398509481984)
noncomputable def value : ℝ := ((-64399973676096863854609743947247466487869493552306991004767086002005:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
noncomputable def vals : Fin 2 → ℝ := ![BGrid128R2Seed6401D0S1Lo0.threshold,BGrid128R2Seed6401D0S1Lo1.threshold]
theorem total : ∑ j,vals j=((-64500684443664977049629429787244214469921254336202816924496387718997:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608) := by
  norm_num [Fin.sum_univ_succ,vals,BGrid128R2Seed6401D0S1Lo0.threshold,BGrid128R2Seed6401D0S1Lo1.threshold]
theorem floor (P : Preset) : value≤(branch M (1:Fin 2) P).eval price := by
  have h := OneSided.minimum_lower (by decide : 2≤128) BGrid128R2Seed6401D0S1Lo0.sym vals (by
    intro j; fin_cases j
    · exact BGrid128R2Seed6401D0S1Lo0.count_le
    · exact BGrid128R2Seed6401D0S1Lo1.count_le) P
  rw [total] at h
  rw [eval_branch]
  change value≤(BGrid128R2Seed6401D0S1Lo0.H*P.val).trace+price*((6106869670253001:ℝ)/288230376151711744)
  exact (by norm_num [value,price] : value≤((-64500684443664977049629429787244214469921254336202816924496387718997:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)+price*((6106869670253001:ℝ)/288230376151711744)).trans (add_le_add_right h _)

end SpectralMenus.BGrid128R2Seed6401D0S1
