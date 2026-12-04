import OneSided
import GridZeroSite0Lo0
import GridZeroSite0Lo1
import GridZeroSite0Hi0
import GridZeroSite0Hi1
import GridEndSite0Lo0
import GridEndSite0Lo1
import GridEndSite1Lo0
import GridEndSite1Lo1
import GridWSite1Hi0
import GridWSite1Hi1
import GridVSite0Hi0
import GridVSite0Hi1
import GridD00Site0Lo0
import GridD00Site0Lo1
import GridD01Site1Lo0
import GridD01Site1Lo1
import GridD10Site0Lo0
import GridD10Site0Lo1
import GridD11Site1Lo0
import GridD11Site1Lo1

namespace SpectralMenus.GridBounds
open GridRates

noncomputable def valuesZero0Lo (j : Fin 2) : ℝ := if j=0 then ((-3100581215843:ℝ)/1099511627776) else ((-3069501146281:ℝ)/1099511627776)
noncomputable def sumZero0Lo : ℝ := ((-1542520590531:ℝ)/274877906944)
theorem boundZero0Lo : ∀ P : ArchiveModel.Preset 128 2, sumZero0Lo≤((Pencils.pencil M.task (M.cost false) pZero)*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤128) (sym0 pZero) valuesZero0Lo (by
    intro j; fin_cases j
    · exact GridZeroSite0Lo0.strict_count.le
    · exact GridZeroSite0Lo1.strict_count.le)
  have total : (∑ j, valuesZero0Lo j)=sumZero0Lo := by norm_num [Fin.sum_univ_two,valuesZero0Lo,sumZero0Lo]
  rwa [total] at h

noncomputable def valuesZero0Hi (j : Fin 2) : ℝ := if j=0 then ((-1550290607921:ℝ)/549755813888) else ((-383687643285:ℝ)/137438953472)
noncomputable def sumZero0Hi : ℝ := ((-3085041181061:ℝ)/549755813888)
theorem boundZero0Hi : ∃ P : ArchiveModel.Preset 128 2, ((Pencils.pencil M.task (M.cost false) pZero)*P.val).trace≤sumZero0Hi := by
  have h := OneSided.minimum_upper (by decide : 2≤128) (sym0 pZero) valuesZero0Hi (by
    intro j; fin_cases j
    · exact (by decide : (0:Nat)<1).trans_eq GridZeroSite0Hi0.strict_count.symm
    · exact (by decide : (1:Nat)<2).trans_eq GridZeroSite0Hi1.strict_count.symm)
  have total : (∑ j, valuesZero0Hi j)=sumZero0Hi := by norm_num [Fin.sum_univ_two,valuesZero0Hi,sumZero0Hi]
  rwa [total] at h

noncomputable def valuesEnd0Lo (j : Fin 2) : ℝ := if j=0 then ((-422954412343:ℝ)/274877906944) else ((-9986844789:ℝ)/8589934592)
noncomputable def sumEnd0Lo : ℝ := ((-742533445591:ℝ)/274877906944)
theorem boundEnd0Lo : ∀ P : ArchiveModel.Preset 128 2, sumEnd0Lo≤((Pencils.pencil M.task (M.cost false) pEnd)*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤128) (sym0 pEnd) valuesEnd0Lo (by
    intro j; fin_cases j
    · exact GridEndSite0Lo0.strict_count.le
    · exact GridEndSite0Lo1.strict_count.le)
  have total : (∑ j, valuesEnd0Lo j)=sumEnd0Lo := by norm_num [Fin.sum_univ_two,valuesEnd0Lo,sumEnd0Lo]
  rwa [total] at h

noncomputable def valuesEnd1Lo (j : Fin 2) : ℝ := if j=0 then ((-352107705299:ℝ)/274877906944) else ((-660405564545:ℝ)/549755813888)
noncomputable def sumEnd1Lo : ℝ := ((-1364620975143:ℝ)/549755813888)
theorem boundEnd1Lo : ∀ P : ArchiveModel.Preset 128 2, sumEnd1Lo≤((Pencils.pencil M.task (M.cost true) pEnd)*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤128) (sym1 pEnd) valuesEnd1Lo (by
    intro j; fin_cases j
    · exact GridEndSite1Lo0.strict_count.le
    · exact GridEndSite1Lo1.strict_count.le)
  have total : (∑ j, valuesEnd1Lo j)=sumEnd1Lo := by norm_num [Fin.sum_univ_two,valuesEnd1Lo,sumEnd1Lo]
  rwa [total] at h

noncomputable def valuesW1Hi (j : Fin 2) : ℝ := if j=0 then ((-1188563677099:ℝ)/549755813888) else ((-2289519478307:ℝ)/1099511627776)
noncomputable def sumW1Hi : ℝ := ((-4666646832505:ℝ)/1099511627776)
theorem boundW1Hi : ∃ P : ArchiveModel.Preset 128 2, ((Pencils.pencil M.task (M.cost true) pW)*P.val).trace≤sumW1Hi := by
  have h := OneSided.minimum_upper (by decide : 2≤128) (sym1 pW) valuesW1Hi (by
    intro j; fin_cases j
    · exact (by decide : (0:Nat)<1).trans_eq GridWSite1Hi0.strict_count.symm
    · exact (by decide : (1:Nat)<2).trans_eq GridWSite1Hi1.strict_count.symm)
  have total : (∑ j, valuesW1Hi j)=sumW1Hi := by norm_num [Fin.sum_univ_two,valuesW1Hi,sumW1Hi]
  rwa [total] at h

noncomputable def valuesV0Hi (j : Fin 2) : ℝ := if j=0 then ((-845927096237:ℝ)/549755813888) else ((-639187745019:ℝ)/549755813888)
noncomputable def sumV0Hi : ℝ := ((-185639355157:ℝ)/68719476736)
theorem boundV0Hi : ∃ P : ArchiveModel.Preset 128 2, ((Pencils.pencil M.task (M.cost false) pV)*P.val).trace≤sumV0Hi := by
  have h := OneSided.minimum_upper (by decide : 2≤128) (sym0 pV) valuesV0Hi (by
    intro j; fin_cases j
    · exact (by decide : (0:Nat)<1).trans_eq GridVSite0Hi0.strict_count.symm
    · exact (by decide : (1:Nat)<2).trans_eq GridVSite0Hi1.strict_count.symm)
  have total : (∑ j, valuesV0Hi j)=sumV0Hi := by norm_num [Fin.sum_univ_two,valuesV0Hi,sumV0Hi]
  rwa [total] at h

noncomputable def valuesD000Lo (j : Fin 2) : ℝ := if j=0 then ((-2586966977821:ℝ)/1099511627776) else ((-1282589237201:ℝ)/549755813888)
noncomputable def sumD000Lo : ℝ := ((-5152145452223:ℝ)/1099511627776)
theorem boundD000Lo : ∀ P : ArchiveModel.Preset 128 2, sumD000Lo≤((Pencils.pencil M.task (M.cost false) pD00)*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤128) (sym0 pD00) valuesD000Lo (by
    intro j; fin_cases j
    · exact GridD00Site0Lo0.strict_count.le
    · exact GridD00Site0Lo1.strict_count.le)
  have total : (∑ j, valuesD000Lo j)=sumD000Lo := by norm_num [Fin.sum_univ_two,valuesD000Lo,sumD000Lo]
  rwa [total] at h

noncomputable def valuesD011Lo (j : Fin 2) : ℝ := if j=0 then ((-2766927032517:ℝ)/1099511627776) else ((-1343842926385:ℝ)/549755813888)
noncomputable def sumD011Lo : ℝ := ((-5454612885287:ℝ)/1099511627776)
theorem boundD011Lo : ∀ P : ArchiveModel.Preset 128 2, sumD011Lo≤((Pencils.pencil M.task (M.cost true) pD01)*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤128) (sym1 pD01) valuesD011Lo (by
    intro j; fin_cases j
    · exact GridD01Site1Lo0.strict_count.le
    · exact GridD01Site1Lo1.strict_count.le)
  have total : (∑ j, valuesD011Lo j)=sumD011Lo := by norm_num [Fin.sum_univ_two,valuesD011Lo,sumD011Lo]
  rwa [total] at h

noncomputable def valuesD100Lo (j : Fin 2) : ℝ := if j=0 then ((-552359236343:ℝ)/274877906944) else ((-248469600529:ℝ)/137438953472)
noncomputable def sumD100Lo : ℝ := ((-1049298437401:ℝ)/274877906944)
theorem boundD100Lo : ∀ P : ArchiveModel.Preset 128 2, sumD100Lo≤((Pencils.pencil M.task (M.cost false) pD10)*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤128) (sym0 pD10) valuesD100Lo (by
    intro j; fin_cases j
    · exact GridD10Site0Lo0.strict_count.le
    · exact GridD10Site0Lo1.strict_count.le)
  have total : (∑ j, valuesD100Lo j)=sumD100Lo := by norm_num [Fin.sum_univ_two,valuesD100Lo,sumD100Lo]
  rwa [total] at h

noncomputable def valuesD111Lo (j : Fin 2) : ℝ := if j=0 then ((-466811712743:ℝ)/274877906944) else ((-1753388217435:ℝ)/1099511627776)
noncomputable def sumD111Lo : ℝ := ((-3620635068407:ℝ)/1099511627776)
theorem boundD111Lo : ∀ P : ArchiveModel.Preset 128 2, sumD111Lo≤((Pencils.pencil M.task (M.cost true) pD11)*P.val).trace := by
  have h := OneSided.minimum_lower (by decide : 2≤128) (sym1 pD11) valuesD111Lo (by
    intro j; fin_cases j
    · exact GridD11Site1Lo0.strict_count.le
    · exact GridD11Site1Lo1.strict_count.le)
  have total : (∑ j, valuesD111Lo j)=sumD111Lo := by norm_num [Fin.sum_univ_two,valuesD111Lo,sumD111Lo]
  rwa [total] at h

end SpectralMenus.GridBounds
