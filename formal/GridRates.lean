import GridData
import ArchiveModel

namespace SpectralMenus.GridRates
open PackedBand GridData

noncomputable def pZero : ℝ := ((0:ℝ)/1)
noncomputable def pEnd : ℝ := ((2:ℝ)/1)
noncomputable def pW : ℝ := ((5048167798076439:ℝ)/9007199254740992)
noncomputable def pV : ℝ := ((9006736916139837:ℝ)/4503599627370496)
noncomputable def pSplit : ℝ := ((587703:ℝ)/1048576)
noncomputable def pD00 : ℝ := ((2853964765280143:ℝ)/9007199254740992)
noncomputable def pD01 : ℝ := ((3462254685093985:ℝ)/18014398509481984)
noncomputable def pD10 : ℝ := ((7400477776196861:ℝ)/9007199254740992)
noncomputable def pD11 : ℝ := ((695313151951663:ℝ)/562949953421312)
noncomputable def M : ArchiveModel.Data 128 Bool where
  task := matrix 128 11 task base
  cost := fun s => if s then matrix 128 11 cost1 base else matrix 128 11 cost0 base
  overhead := fun s => if s then ((5853374257704935:ℝ)/72057594037927936) else ((5093261129156003:ℝ)/36028797018963968)
theorem sym0 (p : ℝ) : (Pencils.pencil M.task (M.cost false) p).IsHermitian :=
  Pencils.symmetric_pencil (symmetric 128 11 task base) (symmetric 128 11 cost0 base) p
theorem sym1 (p : ℝ) : (Pencils.pencil M.task (M.cost true) p).IsHermitian :=
  Pencils.symmetric_pencil (symmetric 128 11 task base) (symmetric 128 11 cost1 base) p

end SpectralMenus.GridRates
