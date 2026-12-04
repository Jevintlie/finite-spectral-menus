import OneSided
import LongPathModelData
import LongPathDual1S1Site1Lo0
import LongPathDual1S1Site1Lo1

namespace SpectralMenus.LongPathModelD1S1
open ArchiveModel LongPathModelData
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((4358506426383007:ℝ)/4503599627370496)
noncomputable def value : ℝ := ((-622599898809763339095807708419135:ℝ)/162259276829213363391578010288128)
noncomputable def vals : Fin 2 → ℝ := ![LongPathDual1S1Site1Lo0.threshold,LongPathDual1S1Site1Lo1.threshold]
theorem total : ∑ j,vals j=((-33141470675:ℝ)/8589934592) := by
  norm_num [Fin.sum_univ_two,vals,LongPathDual1S1Site1Lo0.threshold,LongPathDual1S1Site1Lo1.threshold,LongPathData.base]
theorem raw : ∀ P : Preset, ((-33141470675:ℝ)/8589934592)≤(LongPathDual1S1Site1Lo0.H*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤4096) LongPathDual1S1Site1Lo0.sym vals (by
    intro j; fin_cases j
    · exact LongPathDual1S1Site1Lo0.strict_count.le
    · exact LongPathDual1S1Site1Lo1.strict_count.le)
  rwa [total] at h
theorem priced (P : Preset) : (branch M (1:Fin 2) P).eval price=(LongPathDual1S1Site1Lo0.H*P.val).trace+price*((785769731579295:ℝ)/36028797018963968) := by
  rw [eval_branch]
  have eqp : price=LongPathDual1S1Site1Lo0.price := by norm_num [price,LongPathDual1S1Site1Lo0.price]
  rw [eqp]; rfl
theorem floor (P : Preset) : value≤(branch M (1:Fin 2) P).eval price := by
  rw [priced]; exact (by norm_num [value,price] : value≤((-33141470675:ℝ)/8589934592)+price*((785769731579295:ℝ)/36028797018963968)).trans (add_le_add_right (raw P) _)

end SpectralMenus.LongPathModelD1S1
