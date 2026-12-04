import OneSided
import BGrid128R2Seed6401D1S0Lo0
import BGrid128R2Seed6401D1S0Lo1

namespace SpectralMenus.BGrid128R2Seed6401D1S0
open ArchiveModel BGrid128R2Seed6401Data
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((5752427620067809:ℝ)/4503599627370496)
noncomputable def value : ℝ := ((-77141832877944994702922351018780154569485685531459900579466586830165:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
noncomputable def vals : Fin 2 → ℝ := ![BGrid128R2Seed6401D1S0Lo0.threshold,BGrid128R2Seed6401D1S0Lo1.threshold]
theorem total : ∑ j,vals j=((-81592907149918201817633432319898001580783192724525842569526213293397:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216) := by
  norm_num [Fin.sum_univ_succ,vals,BGrid128R2Seed6401D1S0Lo0.threshold,BGrid128R2Seed6401D1S0Lo1.threshold]
theorem floor (P : Preset) : value≤(branch M (0:Fin 2) P).eval price := by
  have h := OneSided.minimum_lower (by decide : 2≤128) BGrid128R2Seed6401D1S0Lo0.sym vals (by
    intro j; fin_cases j
    · exact BGrid128R2Seed6401D1S0Lo0.count_le
    · exact BGrid128R2Seed6401D1S0Lo1.count_le) P
  rw [total] at h
  rw [eval_branch]
  change value≤(BGrid128R2Seed6401D1S0Lo0.H*P.val).trace+price*((1164244498050471:ℝ)/9007199254740992)
  exact (by norm_num [value,price] : value≤((-81592907149918201817633432319898001580783192724525842569526213293397:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)+price*((1164244498050471:ℝ)/9007199254740992)).trans (add_le_add_right h _)

end SpectralMenus.BGrid128R2Seed6401D1S0
