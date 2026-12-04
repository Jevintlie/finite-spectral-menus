import OneSided
import BGrid128R2Seed6401E1S1Lo0
import BGrid128R2Seed6401E1S1Lo1

namespace SpectralMenus.BGrid128R2Seed6401E1S1
open ArchiveModel BGrid128R2Seed6401Data
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((27407099:ℝ)/33554432)
noncomputable def value : ℝ := ((-25368502762038222557924449620300863385585068597531914092173681519669:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
noncomputable def vals : Fin 2 → ℝ := ![BGrid128R2Seed6401E1S1Lo0.threshold,BGrid128R2Seed6401E1S1Lo1.threshold]
theorem total : ∑ j,vals j=((-25485143730646547150335803230151391289446337519348979427002651798581:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304) := by
  norm_num [Fin.sum_univ_succ,vals,BGrid128R2Seed6401E1S1Lo0.threshold,BGrid128R2Seed6401E1S1Lo1.threshold]
theorem floor (P : Preset) : value≤(branch M (1:Fin 2) P).eval price := by
  have h := OneSided.minimum_lower (by decide : 2≤128) BGrid128R2Seed6401E1S1Lo0.sym vals (by
    intro j; fin_cases j
    · exact BGrid128R2Seed6401E1S1Lo0.count_le
    · exact BGrid128R2Seed6401E1S1Lo1.count_le) P
  rw [total] at h
  rw [eval_branch]
  change value≤(BGrid128R2Seed6401E1S1Lo0.H*P.val).trace+price*((6106869670253001:ℝ)/288230376151711744)
  exact (by norm_num [value,price] : value≤((-25485143730646547150335803230151391289446337519348979427002651798581:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)+price*((6106869670253001:ℝ)/288230376151711744)).trans (add_le_add_right h _)

end SpectralMenus.BGrid128R2Seed6401E1S1
