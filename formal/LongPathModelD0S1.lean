import OneSided
import LongPathModelData
import LongPathDual0S1Site1Lo0
import LongPathDual0S1Site1Lo1

namespace SpectralMenus.LongPathModelD0S1
open ArchiveModel LongPathModelData
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((6357008281418693:ℝ)/18014398509481984)
noncomputable def value : ℝ := ((-2913276708868829981236320916688805:ℝ)/649037107316853453566312041152512)
noncomputable def vals : Fin 2 → ℝ := ![LongPathDual0S1Site1Lo0.threshold,LongPathDual0S1Site1Lo1.threshold]
theorem total : ∑ j,vals j=((-1235936204505:ℝ)/274877906944) := by
  norm_num [Fin.sum_univ_two,vals,LongPathDual0S1Site1Lo0.threshold,LongPathDual0S1Site1Lo1.threshold,LongPathData.base]
theorem raw : ∀ P : Preset, ((-1235936204505:ℝ)/274877906944)≤(LongPathDual0S1Site1Lo0.H*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤4096) LongPathDual0S1Site1Lo0.sym vals (by
    intro j; fin_cases j
    · exact LongPathDual0S1Site1Lo0.strict_count.le
    · exact LongPathDual0S1Site1Lo1.strict_count.le)
  rwa [total] at h
theorem priced (P : Preset) : (branch M (1:Fin 2) P).eval price=(LongPathDual0S1Site1Lo0.H*P.val).trace+price*((785769731579295:ℝ)/36028797018963968) := by
  rw [eval_branch]
  have eqp : price=LongPathDual0S1Site1Lo0.price := by norm_num [price,LongPathDual0S1Site1Lo0.price]
  rw [eqp]; rfl
theorem floor (P : Preset) : value≤(branch M (1:Fin 2) P).eval price := by
  rw [priced]; exact (by norm_num [value,price] : value≤((-1235936204505:ℝ)/274877906944)+price*((785769731579295:ℝ)/36028797018963968)).trans (add_le_add_right (raw P) _)

end SpectralMenus.LongPathModelD0S1
