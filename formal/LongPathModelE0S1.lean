import LongPathModelE0S0

namespace SpectralMenus.LongPathModelE0S1
open LongPathModelData ArchiveModel
noncomputable def value : ℝ := ((-1453242380051:ℝ)/274877906944)
theorem floor (P : Preset) : value≤(branch M (1:Fin 2) P).eval ((0:ℝ)/1) := by
  simpa [value,LongPathModelE0S0.value,Line.eval,branch,LongPathModelE0S0.price] using LongPathModelE0S0.floor P

end SpectralMenus.LongPathModelE0S1
