import OneSided
import LongPathModelData
import LongPathWitness1Site0Hi0
import LongPathWitness1Site0Hi1

namespace SpectralMenus.LongPathModelV1
open ArchiveModel LongPathModelData
open scoped Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((6565539872699415:ℝ)/9007199254740992)
noncomputable def value : ℝ := ((-5357850435389362061146984262583913:ℝ)/1298074214633706907132624082305024)
noncomputable def vals : Fin 2 → ℝ := ![LongPathWitness1Site0Hi0.threshold,LongPathWitness1Site0Hi1.threshold]
theorem total : ∑ j,vals j=((-1141214218273:ℝ)/274877906944) := by
  norm_num [Fin.sum_univ_two,vals,LongPathWitness1Site0Hi0.threshold,LongPathWitness1Site0Hi1.threshold,LongPathData.base]
theorem raw : ∃ P : Preset, (LongPathWitness1Site0Hi0.H*P.val).trace≤((-1141214218273:ℝ)/274877906944) := by
  have h := OneSided.minimum_upper (by decide : 2≤4096) LongPathWitness1Site0Hi0.sym vals (by
    intro j; fin_cases j
    · exact (by decide : (0:Nat)<1).trans_eq LongPathWitness1Site0Hi0.strict_count.symm
    · exact (by decide : (1:Nat)<2).trans_eq LongPathWitness1Site0Hi1.strict_count.symm)
  rwa [total] at h
theorem priced (P : Preset) : (branch M (0:Fin 2) P).eval price=(LongPathWitness1Site0Hi0.H*P.val).trace+price*((4779704238462593:ℝ)/144115188075855872) := by
  rw [eval_branch]
  have eqp : price=LongPathWitness1Site0Hi0.price := by norm_num [price,LongPathWitness1Site0Hi0.price]
  rw [eqp]; rfl
noncomputable def P : Preset := Classical.choose raw
theorem witness : (branch M (0:Fin 2) P).eval price≤value := by
  rw [priced]; exact (add_le_add_right (Classical.choose_spec raw) _).trans (by norm_num [price,value])

end SpectralMenus.LongPathModelV1
