import OneSided
import BGrid128R2Seed6401D0S0Lo0
import BGrid128R2Seed6401D0S0Lo1

namespace SpectralMenus.BGrid128R2Seed6401D0S0
open ArchiveModel BGrid128R2Seed6401Data
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((7229053818502963:ℝ)/18014398509481984)
noncomputable def value : ℝ := ((-15457139636252074570492813664446699221142478015176453186745907466001:ℝ)/3369993333393829974333376885877453834204643052817571560137951281152)
noncomputable def vals : Fin 2 → ℝ := ![BGrid128R2Seed6401D0S0Lo0.threshold,BGrid128R2Seed6401D0S0Lo1.threshold]
theorem total : ∑ j,vals j=((-15631941137393501086149544988938278915766562026651217377107105206033:ℝ)/3369993333393829974333376885877453834204643052817571560137951281152) := by
  norm_num [Fin.sum_univ_succ,vals,BGrid128R2Seed6401D0S0Lo0.threshold,BGrid128R2Seed6401D0S0Lo1.threshold]
theorem floor (P : Preset) : value≤(branch M (0:Fin 2) P).eval price := by
  have h := OneSided.minimum_lower (by decide : 2≤128) BGrid128R2Seed6401D0S0Lo0.sym vals (by
    intro j; fin_cases j
    · exact BGrid128R2Seed6401D0S0Lo0.count_le
    · exact BGrid128R2Seed6401D0S0Lo1.count_le) P
  rw [total] at h
  rw [eval_branch]
  change value≤(BGrid128R2Seed6401D0S0Lo0.H*P.val).trace+price*((1164244498050471:ℝ)/9007199254740992)
  exact (by norm_num [value,price] : value≤((-15631941137393501086149544988938278915766562026651217377107105206033:ℝ)/3369993333393829974333376885877453834204643052817571560137951281152)+price*((1164244498050471:ℝ)/9007199254740992)).trans (add_le_add_right h _)

end SpectralMenus.BGrid128R2Seed6401D0S0
