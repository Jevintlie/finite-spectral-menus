import ResidualInertia
import IntegerDual

open Matrix
namespace SpectralMenus.BandFactor
open PackedTrace PackedBand BasisEnclosure ResidualInertia

/-- Lower triangular matrix entries in diagonal-and-subdiagonal storage. -/
def leg (b : Entries) (w i k : Nat) : Int :=
  if k ≤ i ∧ i-k≤w then b i (i-k) else 0

def signedGram (n w : Nat) (b : Entries) (d : Nat → Int) (i j : Nat) :=
  bandSum n w i (fun k => leg b w i k*d k*leg b w j k)

theorem gram_sum (n w : Nat) (b : Entries) (d : Nat → Int) (i j : Nat) :
    signedGram n w b d i j=∑ k : Fin n,leg b w i k*d k*leg b w j k := by
  apply band_sum_eq
  intro k _ far
  have outside : ¬(k ≤ i ∧ i-k≤w) := by omega
  rw [show leg b w i k=0 from if_neg outside]; simp

theorem gram_far {n w i j : Nat} (b : Entries) (d : Nat → Int) (h : w<max i j-min i j) :
    signedGram n w b d i j=0 := by
  rw [gram_sum]
  apply Finset.sum_eq_zero
  intro k _
  by_cases a : k.val ≤ i ∧ i-k.val≤w
  · have b' : ¬(k.val≤j ∧ j-k.val≤w) := by omega
    rw [show leg b w j k=0 from if_neg b']; simp
  · rw [show leg b w i k=0 from if_neg a]; simp

def error (n w : Nat) (h b : Entries) (d : Nat → Int) (t : Int) (i j : Nat) :=
  coeff h w i j-(if i=j then t else 0)-signedGram n w b d i j

def rowError (n w : Nat) (h b : Entries) (d : Nat → Int) (t : Int) (i : Nat) :=
  bandSum n w i (fun j => |error n w h b d t i j|)

theorem error_sum (n w : Nat) (h b : Entries) (d : Nat → Int) (t : Int) (i : Nat) :
    rowError n w h b d t i=∑ j : Fin n, |error n w h b d t i j| := by
  apply band_sum_eq
  intro j _ far
  have ne : i≠j := by omega
  simp [error,coeff,not_le.mpr far,ne,gram_far b d far]

theorem gram_scaled (n w : Nat) (b : Entries) (d : Nat → Int) (s : Int) (i j : Fin n) :
    let X := basis n n (leg b w) s
    (X*diagonal (fun k : Fin n => (d k:ℝ))*Xᵀ) i j=(signedGram n w b d i j:ℝ)/(s:ℝ)^2 := by
  dsimp only
  rw [Matrix.mul_apply]
  simp only [gram_sum,Int.cast_sum,Int.cast_mul,Finset.sum_div,Matrix.mul_diagonal,Matrix.transpose_apply,basis]
  exact Finset.sum_congr rfl (fun k _ => by ring)

theorem certified_lower {n w : Nat} (h b : Entries) (d : Nat → Int) (s t eta : Int)
    (pos : 0<s) (rows : ∀ i<n, rowError n w h b d t i≤eta) :
    let sym := symmetric n w h (s^2)
    (Finset.univ.filter fun j => sym.eigenvalues j < ((t-eta: Int):ℝ)/(s:ℝ)^2).card ≤
      (Finset.univ.filter fun j : Fin n => d j<0).card := by
  let X := basis n n (leg b w) s
  let D (k : Fin n) := (d k:ℝ)
  let E := matrix n w h (s^2)-((t:ℝ)/(s:ℝ)^2) • (1 : Matrix (Fin n) (Fin n) ℝ)-X*diagonal D*Xᵀ
  have cell (i j : Fin n) : E i j=(error n w h b d t i j:ℝ)/(s:ℝ)^2 := by
    simp only [E,X,D,Matrix.sub_apply,Matrix.smul_apply,smul_eq_mul,Matrix.one_apply,
      coeff_scaled,Int.cast_pow,gram_scaled,error,Int.cast_sub]
    by_cases eq : i=j
    · subst j; simp; ring
    · simp [eq,show i.val≠j.val from fun e => eq (Fin.ext e)]; ring
  have sp : (0:ℝ)<(s:ℝ)^2 := sq_pos_of_ne_zero (by exact_mod_cast pos.ne')
  have rb : rowBound E ((eta:ℝ)/(s:ℝ)^2) := by
    intro i
    simp only [cell,abs_div,abs_of_pos sp,←Int.cast_abs,←Finset.sum_div,←Int.cast_sum,←error_sum]
    exact (div_le_div_iff_of_pos_right sp).mpr (by exact_mod_cast rows i.val i.isLt)
  have result := residual_lower (symmetric n w h (s^2)) ((t:ℝ)/(s:ℝ)^2) ((eta:ℝ)/(s:ℝ)^2) X D rb
  simpa only [D,Inertia.negatives,Int.cast_lt_zero,Int.cast_sub,sub_div] using result

theorem transport {n : Nat} {H M : Matrix (Fin n) (Fin n) ℝ}
    (hH : H.IsHermitian) (hM : M.IsHermitian) (eq : H=M) (t : ℝ) :
    (Finset.univ.filter fun j => hH.eigenvalues j<t)=(Finset.univ.filter fun j => hM.eigenvalues j<t) := by
  subst M; rfl

theorem priced_lower {n w : Nat} (a c b : Entries) (d : Nat → Int)
    (base am cm z s t eta : Int) (bp : 0<base) (ap : 0<am) (sp : 0<s) (sc : z*(base*am)=s^2)
    (rows : ∀ i<n, rowError n w (IntegerDual.priced a c am cm z) b d t i≤eta) :
    let sym := Pencils.symmetric_pencil (symmetric n w a base) (symmetric n w c base) ((cm:ℝ)/am)
    (Finset.univ.filter fun j => sym.eigenvalues j < ((t-eta:Int):ℝ)/(s:ℝ)^2).card ≤
      (Finset.univ.filter fun j : Fin n => d j<0).card := by
  have eq := IntegerDual.pencil_eq n w a c base am cm z s bp ap sp sc
  dsimp only
  rw [transport _ (symmetric ..) eq]
  exact certified_lower _ b d s t eta sp rows

end SpectralMenus.BandFactor
