import OneSided
import BGrid128R2Seed6401E1S0Lo0
import BGrid128R2Seed6401E1S0Lo1

namespace SpectralMenus.BGrid128R2Seed6401E1S0
open ArchiveModel BGrid128R2Seed6401Data
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((27407099:ℝ)/33554432)
noncomputable def value : ℝ := ((-25010398119278545416995248687544152518913582313963216190233104615065:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
noncomputable def vals : Fin 2 → ℝ := ![BGrid128R2Seed6401E1S0Lo0.threshold,BGrid128R2Seed6401E1S0Lo1.threshold]
theorem total : ∑ j,vals j=((-25721982879561237984320376209042162148487446036065270734183834584729:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304) := by
  norm_num [Fin.sum_univ_succ,vals,BGrid128R2Seed6401E1S0Lo0.threshold,BGrid128R2Seed6401E1S0Lo1.threshold]
theorem floor (P : Preset) : value≤(branch M (0:Fin 2) P).eval price := by
  have h := OneSided.minimum_lower (by decide : 2≤128) BGrid128R2Seed6401E1S0Lo0.sym vals (by
    intro j; fin_cases j
    · exact BGrid128R2Seed6401E1S0Lo0.count_le
    · exact BGrid128R2Seed6401E1S0Lo1.count_le) P
  rw [total] at h
  rw [eval_branch]
  change value≤(BGrid128R2Seed6401E1S0Lo0.H*P.val).trace+price*((1164244498050471:ℝ)/9007199254740992)
  exact (by norm_num [value,price] : value≤((-25721982879561237984320376209042162148487446036065270734183834584729:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)+price*((1164244498050471:ℝ)/9007199254740992)).trans (add_le_add_right h _)

end SpectralMenus.BGrid128R2Seed6401E1S0
