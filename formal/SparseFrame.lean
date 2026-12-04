import ExactFrame

namespace SpectralMenus.SparseFrame
open PackedBand PackedTrace ExactFrame

def applyRow (n w r : Nat) (h : Entries) (u hu : Columns) (i : Nat) :=
  (List.range r).all fun j => decide (bandSum n w i (fun k => coeff h w i k*u k j)=hu i j)

theorem checked_apply {n w r depth : Nat} (h : Entries) (u hu : Columns)
    (hn : n≤2^depth) (rows : PivotBox.testBlock (applyRow n w r h u hu) 0 depth=true) :
    ints n n (coeff h w)*ints n r u=ints n r hu := by
  apply stored_mul
  intro i hi j hj
  have row := PivotBox.block_sound _ 0 depth rows i (Nat.zero_le _) (by omega)
  have cell := of_decide_eq_true (List.all_eq_true.mp row j (List.mem_range.mpr hj))
  rw [band_sum_eq] at cell
  · simpa only [product,isum_fin] using cell
  · intro k _ far; simp [coeff,not_le.mpr far]

end SpectralMenus.SparseFrame
