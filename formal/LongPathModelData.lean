import LongPathData
import MultiCertificate

namespace SpectralMenus.LongPathModelData
open LongPathData SturmCheck ArchiveModel
open scoped Matrix
noncomputable def A := matrix (fun i : Fin 4096 => task i.val) base
noncomputable def C (s : Fin 2) := if s=0 then matrix (fun i : Fin 4096 => cost0 i.val) base
  else matrix (fun i : Fin 4096 => cost1 i.val) base
noncomputable def d : Fin 2 → ℝ := ![((4779704238462593:ℝ)/144115188075855872),((785769731579295:ℝ)/36028797018963968)]
noncomputable def M : Data 4096 (Fin 2) := ⟨A,C,d⟩
abbrev Preset := ArchiveModel.Preset 4096 2
noncomputable abbrev L := @effective 4096 2 (Fin 2) M

end SpectralMenus.LongPathModelData
