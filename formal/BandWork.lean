import BandEnclosure

open scoped BigOperators
namespace SpectralMenus.BandWork

/-- NumPy's lower triangular index pairs on the active trailing block.
The band-storage row is rr-cc and its column is the smaller matrix index. -/
def position (k rr cc : Nat) := (rr-cc,k+1+cc)

theorem packed_position {k rr cc m : Nat} (h : cc≤rr) (hr : rr<m) :
    let p := position k rr cc
    p.2+p.1=k+1+rr ∧ p.2=k+1+cc ∧ p.1<m := by
  dsimp [position]; omega

theorem unique_position {k rr cc rr' cc' : Nat} (h : cc≤rr) (h' : cc'≤rr')
    (eq : position k rr cc=position k rr' cc') : rr=rr' ∧ cc=cc' := by
  have u := congrArg Prod.fst eq
  have v := congrArg Prod.snd eq
  simp only [position] at u v
  omega

def rowUpdates (m : Nat) := ∑ rr ∈ Finset.range m, (rr+1)

theorem twice_rowUpdates (m : Nat) : 2*rowUpdates m=m*(m+1) := by
  induction m with
  | zero => simp [rowUpdates]
  | succ m ih =>
    unfold rowUpdates at *
    rw [Finset.sum_range_succ,Nat.mul_add,ih]
    ring

def totalUpdates (n w : Nat) := ∑ k ∈ Finset.range n, rowUpdates (min (n-(k+1)) w)

theorem work_bound (n w : Nat) : 2*totalUpdates n w≤n*(w*(w+1)) := by
  unfold totalUpdates
  rw [Finset.mul_sum]
  calc
    _ ≤ ∑ _k ∈ Finset.range n, w*(w+1) := by
      apply Finset.sum_le_sum
      intro k _
      rw [twice_rowUpdates]
      exact Nat.mul_le_mul (min_le_right ..) (Nat.succ_le_succ (min_le_right ..))
    _ = _ := by simp

def packedBytes (n w count bytesPerEntry : Nat) := count*(w+1)*n*bytesPerEntry

theorem grid4096_arrays :
    packedBytes 4096 64 3 8=6389760 ∧ packedBytes 4096 64 2 8=4259840 := by decide

end SpectralMenus.BandWork
