import OneSided
import BGrid128R2Seed6401D1S1Lo0
import BGrid128R2Seed6401D1S1Lo1

namespace SpectralMenus.BGrid128R2Seed6401D1S1
open ArchiveModel BGrid128R2Seed6401Data
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((3617892699796875:ℝ)/2251799813685248)
noncomputable def value : ℝ := ((-15319514377385731565434788260612517468995717299246459604678732395517:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
noncomputable def vals : Fin 2 → ℝ := ![BGrid128R2Seed6401D1S1Lo0.threshold,BGrid128R2Seed6401D1S1Lo1.threshold]
theorem total : ∑ j,vals j=((-15548951582648655355087275941012990139362602873213308756539468395517:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304) := by
  norm_num [Fin.sum_univ_succ,vals,BGrid128R2Seed6401D1S1Lo0.threshold,BGrid128R2Seed6401D1S1Lo1.threshold]
theorem floor (P : Preset) : value≤(branch M (1:Fin 2) P).eval price := by
  have h := OneSided.minimum_lower (by decide : 2≤128) BGrid128R2Seed6401D1S1Lo0.sym vals (by
    intro j; fin_cases j
    · exact BGrid128R2Seed6401D1S1Lo0.count_le
    · exact BGrid128R2Seed6401D1S1Lo1.count_le) P
  rw [total] at h
  rw [eval_branch]
  change value≤(BGrid128R2Seed6401D1S1Lo0.H*P.val).trace+price*((6106869670253001:ℝ)/288230376151711744)
  exact (by norm_num [value,price] : value≤((-15548951582648655355087275941012990139362602873213308756539468395517:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)+price*((6106869670253001:ℝ)/288230376151711744)).trans (add_le_add_right h _)

end SpectralMenus.BGrid128R2Seed6401D1S1
