import OneSided
import LongPathModelData
import LongPathDual1S0Site0Lo0
import LongPathDual1S0Site0Lo1

namespace SpectralMenus.LongPathModelD1S0
open ArchiveModel LongPathModelData
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((6302215869034263:ℝ)/4503599627370496)
noncomputable def value : ℝ := ((-2281587593384402352813045949549417:ℝ)/649037107316853453566312041152512)
noncomputable def vals : Fin 2 → ℝ := ![LongPathDual1S0Site0Lo0.threshold,LongPathDual1S0Site0Lo1.threshold]
theorem total : ∑ j,vals j=((-3916189613273:ℝ)/1099511627776) := by
  norm_num [Fin.sum_univ_two,vals,LongPathDual1S0Site0Lo0.threshold,LongPathDual1S0Site0Lo1.threshold,LongPathData.base]
theorem raw : ∀ P : Preset, ((-3916189613273:ℝ)/1099511627776)≤(LongPathDual1S0Site0Lo0.H*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤4096) LongPathDual1S0Site0Lo0.sym vals (by
    intro j; fin_cases j
    · exact LongPathDual1S0Site0Lo0.strict_count.le
    · exact LongPathDual1S0Site0Lo1.strict_count.le)
  rwa [total] at h
theorem priced (P : Preset) : (branch M (0:Fin 2) P).eval price=(LongPathDual1S0Site0Lo0.H*P.val).trace+price*((4779704238462593:ℝ)/144115188075855872) := by
  rw [eval_branch]
  have eqp : price=LongPathDual1S0Site0Lo0.price := by norm_num [price,LongPathDual1S0Site0Lo0.price]
  rw [eqp]; rfl
theorem floor (P : Preset) : value≤(branch M (0:Fin 2) P).eval price := by
  rw [priced]; exact (by norm_num [value,price] : value≤((-3916189613273:ℝ)/1099511627776)+price*((4779704238462593:ℝ)/144115188075855872)).trans (add_le_add_right (raw P) _)

end SpectralMenus.LongPathModelD1S0
