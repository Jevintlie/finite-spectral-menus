import OneSided
import LongPathModelData
import LongPathDual0S0Site0Lo0
import LongPathDual0S0Site0Lo1

namespace SpectralMenus.LongPathModelD0S0
open ArchiveModel LongPathModelData
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((2929241062141487:ℝ)/9007199254740992)
noncomputable def value : ℝ := ((-6080589870711239113238120956964945:ℝ)/1298074214633706907132624082305024)
noncomputable def vals : Fin 2 → ℝ := ![LongPathDual0S0Site0Lo0.threshold,LongPathDual0S0Site0Lo1.threshold]
theorem total : ∑ j,vals j=((-5162319187839:ℝ)/1099511627776) := by
  norm_num [Fin.sum_univ_two,vals,LongPathDual0S0Site0Lo0.threshold,LongPathDual0S0Site0Lo1.threshold,LongPathData.base]
theorem raw : ∀ P : Preset, ((-5162319187839:ℝ)/1099511627776)≤(LongPathDual0S0Site0Lo0.H*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤4096) LongPathDual0S0Site0Lo0.sym vals (by
    intro j; fin_cases j
    · exact LongPathDual0S0Site0Lo0.strict_count.le
    · exact LongPathDual0S0Site0Lo1.strict_count.le)
  rwa [total] at h
theorem priced (P : Preset) : (branch M (0:Fin 2) P).eval price=(LongPathDual0S0Site0Lo0.H*P.val).trace+price*((4779704238462593:ℝ)/144115188075855872) := by
  rw [eval_branch]
  have eqp : price=LongPathDual0S0Site0Lo0.price := by norm_num [price,LongPathDual0S0Site0Lo0.price]
  rw [eqp]; rfl
theorem floor (P : Preset) : value≤(branch M (0:Fin 2) P).eval price := by
  rw [priced]; exact (by norm_num [value,price] : value≤((-5162319187839:ℝ)/1099511627776)+price*((4779704238462593:ℝ)/144115188075855872)).trans (add_le_add_right (raw P) _)

end SpectralMenus.LongPathModelD0S0
