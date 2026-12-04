import ExactFrame
import Mathlib.Algebra.Order.Group.Unbundled.Int

namespace SpectralMenus.DigitRows
open PackedTrace ExactFrame

/-- Evaluate a row as a polynomial in an integer base. Signed coefficients
are allowed. The soundness bound below rules out cancellation from carries. -/
def pack (base : Int) : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => f 0+base*pack base n (fun j => f (j+1))

theorem pack_zero {base : Int} (pos : 0<base) (n : Nat) (f : Nat → Int)
    (small : ∀ j<n, |f j|<base) (zero : pack base n f=0) : ∀ j<n, f j=0 := by
  induction n generalizing f with
  | zero => omega
  | succ n ih =>
    rw [pack] at zero
    have head : f 0=0 := Int.eq_zero_of_abs_lt_dvd
      ⟨-pack base n (fun j => f (j+1)),by rw [mul_neg]; omega⟩ (small 0 (by omega))
    rw [head,zero_add] at zero
    have tail := (mul_eq_zero.mp zero).resolve_left pos.ne'
    intro j hj
    cases j with
    | zero => exact head
    | succ j =>
      exact ih (fun j => f (j+1)) (fun j h => small (j+1) (by omega)) tail j (by omega)

theorem pack_add (base : Int) (n : Nat) (f g : Nat → Int) :
    pack base n (fun j => f j+g j)=pack base n f+pack base n g := by
  induction n generalizing f g with
  | zero => simp [pack]
  | succ n ih => simp only [pack,ih]; ring

theorem pack_sub (base : Int) (n : Nat) (f g : Nat → Int) :
    pack base n (fun j => f j-g j)=pack base n f-pack base n g := by
  induction n generalizing f g with
  | zero => simp [pack]
  | succ n ih => simp only [pack,ih]; ring

theorem pack_scale (base a : Int) (n : Nat) (f : Nat → Int) :
    pack base n (fun j => a*f j)=a*pack base n f := by
  induction n generalizing f with
  | zero => simp [pack]
  | succ n ih => simp only [pack,ih]; ring

theorem pack_zeros (base : Int) (n : Nat) : pack base n (fun _ => 0)=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [pack,ih]

theorem packed_product (base : Int) (k m : Nat) (a b : Columns) (i : Nat) :
    pack base m (product k a b i)=isum k (fun l => a i l*pack base m (b l)) := by
  induction k with
  | zero => exact pack_zeros base m
  | succ k ih =>
    change pack base m (fun j => product k a b i j+a i k*b k j)=_
    rw [pack_add,ih,pack_scale]; rfl

theorem product_bound {a b : Columns} {A B : Int} (k : Nat) (i j : Nat)
    (ha : ∀ t<k, |a i t|≤A) (hb : ∀ t<k, |b t j|≤B) :
    |product k a b i j|≤(k:Int)*A*B := by
  induction k with
  | zero => simp [product,isum]
  | succ k ih =>
    have h := ih (fun t ht => ha t (by omega)) (fun t ht => hb t (by omega))
    have atom := mul_le_mul (ha k (by omega)) (hb k (by omega)) (abs_nonneg _)
      ((abs_nonneg _).trans (ha k (by omega)))
    rw [←abs_mul] at atom
    change |product k a b i j+_|≤_
    exact (abs_add_le ..).trans ((add_le_add h atom).trans_eq (by push_cast; ring))

/-- Deterministic product certificate. A bound for all coefficients and one
integer equality per row imply equality at every matrix entry. -/
theorem multiplication {n k m : Nat} (a b c : Columns) (A B C base : Int)
    (ha : ∀ i<n, ∀ l<k, |a i l|≤A) (hb : ∀ l<k, ∀ j<m, |b l j|≤B)
    (hc : ∀ i<n, ∀ j<m, |c i j|≤C)
    (pos : 0<base) (size : (k:Int)*A*B+C<base) (right : Nat → Int)
    (rp : ∀ l<k, pack base m (b l)=right l)
    (row : ∀ i<n, isum k (fun l => a i l*right l)=pack base m (c i)) :
    ints n k a*ints k m b=ints n m c := by
  apply stored_mul
  intro i hi j hj
  have packed := packed_product base k m a b i
  have equal : isum k (fun l => a i l*pack base m (b l))=isum k (fun l => a i l*right l) := by
    rw [isum_fin,isum_fin]; exact Finset.sum_congr rfl (fun l _ => by rw [rp l l.isLt])
  have eq := pack_zero pos m (fun v => product k a b i v-c i v) (fun v hv =>
    ((abs_sub _ _).trans (add_le_add (product_bound k i v (ha i hi) (fun l h => hb l h v hv))
      (hc i hi v hv))).trans_lt size) (by rw [pack_sub,packed,equal,row i hi,sub_self]) j hj
  exact sub_eq_zero.mp eq

end SpectralMenus.DigitRows
