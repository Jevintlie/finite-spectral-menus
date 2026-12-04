import OneSided
import LongPathModelData
import LongPathWitness2Site1Hi0
import LongPathWitness2Site1Hi1

namespace SpectralMenus.LongPathModelV2
open ArchiveModel LongPathModelData
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((9006291590572541:ℝ)/4503599627370496)
noncomputable def value : ℝ := ((-507676687313786019972203576640221:ℝ)/162259276829213363391578010288128)
noncomputable def vals : Fin 2 → ℝ := ![LongPathWitness2Site1Hi0.threshold,LongPathWitness2Site1Hi1.threshold]
theorem total : ∑ j,vals j=((-109003305971:ℝ)/34359738368) := by
  norm_num [Fin.sum_univ_two,vals,LongPathWitness2Site1Hi0.threshold,LongPathWitness2Site1Hi1.threshold,LongPathData.base]
theorem raw : ∃ P : Preset, (LongPathWitness2Site1Hi0.H*P.val).trace≤((-109003305971:ℝ)/34359738368) := by
  have h := OneSided.minimum_upper (by decide : 2≤4096) LongPathWitness2Site1Hi0.sym vals (by
    intro j; fin_cases j
    · exact (by decide : (0:Nat)<1).trans_eq LongPathWitness2Site1Hi0.strict_count.symm
    · exact (by decide : (1:Nat)<2).trans_eq LongPathWitness2Site1Hi1.strict_count.symm)
  rwa [total] at h
theorem priced (P : Preset) : (branch M (1:Fin 2) P).eval price=(LongPathWitness2Site1Hi0.H*P.val).trace+price*((785769731579295:ℝ)/36028797018963968) := by
  rw [eval_branch]
  have eqp : price=LongPathWitness2Site1Hi0.price := by norm_num [price,LongPathWitness2Site1Hi0.price]
  rw [eqp]; rfl
noncomputable def P : Preset := Classical.choose raw
theorem witness : (branch M (1:Fin 2) P).eval price≤value := by
  rw [priced]; exact (add_le_add_right (Classical.choose_spec raw) _).trans (by norm_num [price,value])

end SpectralMenus.LongPathModelV2
