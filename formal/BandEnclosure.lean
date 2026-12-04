import Outward
import LDL

open Matrix
namespace SpectralMenus.BandEnclosure
open Outward LDL

variable {n : Nat}
abbrev History (n : Nat) := Nat → Fin n → Fin n → Interval

/-- A packed lower band is sufficient. At step k the algorithm only changes
entries in the trailing block of the next w rows and columns. -/
theorem trailing (A : Square n) (w : Nat) (band : banded A w) (box : History n)
    (start : ∀ i j : Fin n, j.val ≤ i.val → i.val≤j.val+w → encloses (box 0 i j) (A i j))
    (carry : ∀ k i j : Fin n, k.val<j.val → j.val ≤ i.val → i.val≤j.val+w →
      k.val+w < i.val → box (k.val+1) i j=box k.val i j)
    (updateBox : ∀ k i j : Fin n, k.val<j.val → j.val ≤ i.val → i.val≤k.val+w →
      ∀ x y z p : ℝ, encloses (box k.val i j) x → encloses (box k.val i k) y →
      encloses (box k.val j k) z → encloses (box k.val k k) p →
      encloses (box (k.val+1) i j) (x-y*z/p)) (k : Nat) :
    ∀ i j : Fin n, k≤j.val → j.val ≤ i.val → i.val≤j.val+w →
      encloses (box k i j) (stage A k i j) := by
  induction k with
  | zero => intro i j _ hij inband; exact start i j hij inband
  | succ k ih =>
    intro i j hj ji inband
    let p : Fin n := ⟨k,by omega⟩
    rw [update A p]
    by_cases near : i.val≤k+w
    · apply updateBox p i j (by exact hj) ji near
      · exact ih i j (by omega) ji inband
      · exact ih i p le_rfl (by change k ≤ i.val; omega) near
      · exact ih j p le_rfl (by exact Nat.le_of_succ_le hj) (by change j.val≤k+w; omega)
      · exact ih p p le_rfl le_rfl (by omega)
    · have far : k+w < i.val := by omega
      have gone := trailing_band A w band k i p (by omega) le_rfl (Or.inr far)
      rw [gone,zero_mul,zero_div,sub_zero,carry p i j hj ji inband far]
      exact ih i j (by omega) ji inband

theorem signed_count {H : Square n} (hH : H.IsHermitian) (t : ℝ) (box : History n)
    (diag : ∀ k : Fin n, encloses (box k.val k k) (pivot (H-t • 1) k))
    (sign : ∀ k : Fin n, (box k.val k k).hi<0 ∨ 0<(box k.val k k).lo) :
    (Finset.univ.filter fun i => hH.eigenvalues i<t).card=
      (Finset.univ.filter fun k : Fin n => (box k.val k k).hi<0).card := by
  have nz (k : Fin n) : pivot (H-t • 1) k ≠ 0 := by
    rcases sign k with h|h
    · exact ((diag k).2.trans_lt h).ne
    · exact (h.trans_le (diag k).1).ne'
  rw [exact_count hH t nz]
  apply congrArg Finset.card
  ext k
  simp only [Inertia.negatives,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · intro neg
    exact (sign k).resolve_right fun pos => (lt_asymm (pos.trans_le (diag k).1) neg)
  · exact fun h => (diag k).2.trans_lt h

end SpectralMenus.BandEnclosure
