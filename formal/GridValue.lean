import GridSite0Lo0
import GridSite0Lo1
import GridSite0Hi0
import GridSite0Hi1
import GridSite1Lo0
import GridSite1Lo1
import GridSite1Hi0
import GridSite1Hi1

namespace SpectralMenus.GridValue
open GridData

noncomputable def lo0 (j : Fin 2) : ℝ := if j=0 then (-148862310045:ℝ)/68719476736 else (-2203917876045:ℝ)/1099511627776
noncomputable def hi0 (j : Fin 2) : ℝ := if j=0 then (-2381796960719:ℝ)/1099511627776 else (-550979469011:ℝ)/274877906944
theorem minimum0 : (∀ P : SpectralFamily.grass (Fin 128) 2, ∑ j, lo0 j≤(H0*P.val).trace) ∧
    (∃ P : SpectralFamily.grass (Fin 128) 2, (H0*P.val).trace≤∑ j, hi0 j) := by
  apply Inertia.minimum_bracket (by decide) sym0
  · intro j; fin_cases j
    · exact GridSite0Lo0.strict_count.le
    · exact GridSite0Lo1.strict_count.le
  · intro j; fin_cases j
    · exact (by decide : (0:Nat)<1).trans_eq GridSite0Hi0.strict_count.symm
    · exact (by decide : (1:Nat)<2).trans_eq GridSite0Hi1.strict_count.symm

noncomputable def lo1 (j : Fin 2) : ℝ := if j=0 then (-2377113033587:ℝ)/1099511627776 else (-2289503818461:ℝ)/1099511627776
noncomputable def hi1 (j : Fin 2) : ℝ := if j=0 then (-1188556516793:ℝ)/549755813888 else (-572375954615:ℝ)/274877906944
theorem minimum1 : (∀ P : SpectralFamily.grass (Fin 128) 2, ∑ j, lo1 j≤(H1*P.val).trace) ∧
    (∃ P : SpectralFamily.grass (Fin 128) 2, (H1*P.val).trace≤∑ j, hi1 j) := by
  apply Inertia.minimum_bracket (by decide) sym1
  · intro j; fin_cases j
    · exact GridSite1Lo0.strict_count.le
    · exact GridSite1Lo1.strict_count.le
  · intro j; fin_cases j
    · exact (by decide : (0:Nat)<1).trans_eq GridSite1Hi0.strict_count.symm
    · exact (by decide : (1:Nat)<2).trans_eq GridSite1Hi1.strict_count.symm

end SpectralMenus.GridValue
