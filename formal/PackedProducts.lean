import DigitRows
import IntegerDual

namespace SpectralMenus.PackedProducts
open PackedBand PackedTrace ExactFrame IntegerDual DigitRows

/-- Read the signed entry in column j from a row of fixed-width biased digits. -/
def unpack (rows : Nat → Nat) (bits : Nat) (offset : Int) (i j : Nat) : Int :=
  Int.ofNat (((rows i) >>> (bits*j)) % (2^bits))-offset

def allRows (n : Nat) (check : Nat → Bool) := (List.range n).all check

theorem atRow {n : Nat} {check : Nat → Bool} (ok : allRows n check=true) {i : Nat}
    (hi : i<n) : check i=true :=
  List.all_eq_true.mp ok i (List.mem_range.mpr hi)

def bounded (n k : Nat) (a : Columns) (bound : Int) :=
  allRows n (fun i => allRows k (fun l => decide (|a i l|≤bound)))

theorem check_mul {n k m : Nat} (a b c : Columns) (A B C base : Int)
    (right : Nat → Int) (ha : bounded n k a A=true) (hb : bounded k m b B=true)
    (hc : bounded n m c C=true) (pos : 0<base) (size : (k:Int)*A*B+C<base)
    (rp : allRows k (fun l => decide (pack base m (b l)=right l))=true)
    (row : allRows n (fun i => decide (isum k (fun l => a i l*right l)=pack base m (c i)))=true) :
    ints n k a*ints k m b=ints n m c := by
  exact multiplication a b c A B C base
    (fun _ hi _ hl => of_decide_eq_true (atRow (atRow ha hi) hl))
    (fun _ hl _ hj => of_decide_eq_true (atRow (atRow hb hl) hj))
    (fun _ hi _ hj => of_decide_eq_true (atRow (atRow hc hi) hj))
    pos size right (fun _ h => of_decide_eq_true (atRow rp h))
    (fun _ h => of_decide_eq_true (atRow row h))

theorem from_grams {n w k l : Nat} (h : Entries) (b c bb cc : Columns) (t eta : Int)
    (hb : ints n k b*ints k n (trans b)=ints n n bb)
    (hc : ints n l c*ints l n (trans c)=ints n n cc)
    (bound : allRows n (fun i => decide (isum n (fun j =>
      |coeff h w i j-(if i=j then t else 0)+bb i j-cc i j|)≤eta))=true) :
    ∀ i<n, rowError n w k l h b c t i≤eta := by
  intro i hi
  rw [product_eq] at hb hc
  have gram {d : Nat} (v out : Columns) (eq : ints n n (product d v (trans v))=ints n n out)
      (j : Fin n) : dot d v i j=out i j :=
    congrArg (fun m : Matrix (Fin n) (Fin n) Int => m ⟨i,hi⟩ j) eq
  have bnd : isum n (fun j => |coeff h w i j-(if i=j then t else 0)+bb i j-cc i j|)≤eta :=
    of_decide_eq_true (atRow bound hi)
  rw [rowError,isum_fin]
  rw [isum_fin] at bnd
  simpa only [entry,gram b bb hb,gram c cc hc] using bnd

end SpectralMenus.PackedProducts
