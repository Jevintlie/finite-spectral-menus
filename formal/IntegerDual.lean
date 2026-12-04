import PackedTrace
import TraceDual

open Matrix
namespace SpectralMenus.IntegerDual
open PackedBand PackedTrace BasisEnclosure

def dot (k : Nat) (v : Columns) (i j : Nat) := isum k (fun l => v i l*v j l)

theorem dot_scaled (n k : Nat) (v : Columns) (s : Int) (i j : Fin n) :
    (basis n k v s*(basis n k v s)ᵀ) i j=(dot k v i.val j.val:ℝ)/(s:ℝ)^2 := by
  rw [dot,isum_fin,Int.cast_sum,Finset.sum_div,Matrix.mul_apply]
  apply Finset.sum_congr rfl
  intro l _
  simp [basis,div_mul_div_comm,pow_two]

def priced (a c : Entries) (am cm z : Int) : Entries :=
  fun row gap => z*(cm*c row gap-am*a row gap)

theorem pencil_eq (n w : Nat) (a c : Entries) (b am cm z s : Int)
    (hb : 0<b) (hm : 0<am) (hs : 0<s) (scale : z*(b*am)=s^2) :
    Pencils.pencil (matrix n w a b) (matrix n w c b) ((cm:ℝ)/am)=
      matrix n w (priced a c am cm z) (s^2) := by
  have hb' : (b:ℝ)≠0 := by exact_mod_cast hb.ne'
  have hm' : (am:ℝ)≠0 := by exact_mod_cast hm.ne'
  have hs' : (s:ℝ)≠0 := by exact_mod_cast hs.ne'
  have eq : (z:ℝ)*(b*am)=(s:ℝ)^2 := by exact_mod_cast scale
  ext i j
  simp only [Pencils.pencil,Matrix.add_apply,Matrix.neg_apply,Matrix.smul_apply,
    smul_eq_mul,matrix,priced,Int.cast_pow]
  split_ifs
  · push_cast
    field_simp
    rw [←eq]
    ring
  · simp

def entry (w k l : Nat) (h : Entries) (b c : Columns) (t : Int) (i j : Nat) :=
  coeff h w i j-(if i=j then t else 0)+dot k b i j-dot l c i j

def rowError (n w k l : Nat) (h : Entries) (b c : Columns) (t : Int) (i : Nat) :=
  isum n (fun j => |entry w k l h b c t i j|)

theorem residual_bound {n w k l : Nat} (h : Entries) (b c : Columns) {s t eta : Int}
    (hs : 0<s) (rows : ∀ i<n, rowError n w k l h b c t i≤eta) :
    let B := basis n k b s
    let C := basis n l c s
    rowBound (matrix n w h (s^2)-((t:ℝ)/(s:ℝ)^2) • (1 : Matrix (Fin n) (Fin n) ℝ)+B*Bᵀ-C*Cᵀ)
      ((eta:ℝ)/(s:ℝ)^2) := by
  dsimp only
  have pos : 0<(s:ℝ)^2 := sq_pos_of_ne_zero (by exact_mod_cast hs.ne')
  intro i
  have cell (j : Fin n) : (matrix n w h (s^2)-((t:ℝ)/(s:ℝ)^2) • (1 : Matrix (Fin n) (Fin n) ℝ)+
      basis n k b s*(basis n k b s)ᵀ-basis n l c s*(basis n l c s)ᵀ) i j =
      (entry w k l h b c t i.val j.val:ℝ)/(s:ℝ)^2 := by
    simp only [Matrix.sub_apply,Matrix.add_apply,Matrix.smul_apply,Matrix.one_apply,smul_eq_mul,
      coeff_scaled,Int.cast_pow,dot_scaled,entry,Int.cast_sub,Int.cast_add]
    by_cases same : i=j
    · subst j; simp; ring
    · simp only [if_neg same,if_neg (show i.val≠j.val from fun e => same (Fin.ext e)),
        mul_zero,Int.cast_zero]; ring
  simp only [cell,abs_div,abs_of_pos pos,←Int.cast_abs,←Finset.sum_div,←Int.cast_sum]
  apply (div_le_div_iff_of_pos_right pos).mpr
  have claim := rows i.val i.isLt
  rw [rowError,isum_fin] at claim
  exact_mod_cast claim

def energy (n k : Nat) (b : Columns) := isum n (fun i => dot k b i i)

theorem energy_trace (n k : Nat) (b : Columns) (s : Int) :
    ((basis n k b s)ᵀ*basis n k b s).trace=(energy n k b:ℝ)/(s:ℝ)^2 := by
  rw [Matrix.trace_mul_comm,energy,isum_fin,Int.cast_sum,Finset.sum_div]
  exact Finset.sum_congr rfl (fun i _ => dot_scaled ..)

theorem lower {n w r k l : Nat} (h : Entries) (b c : Columns) {s t eta : Int}
    (hs : 0<s) (rows : ∀ i<n, rowError n w k l h b c t i≤eta)
    (P : SpectralFamily.grass (Fin n) r) :
    ((r:ℝ)*(t-eta)-(energy n k b:ℝ))/(s:ℝ)^2 ≤ (matrix n w h (s^2)*P.val).trace := by
  have sym : (matrix n w h (s^2))ᵀ=matrix n w h (s^2) := by
    simpa [Matrix.IsHermitian] using (symmetric n w h (s^2)).eq
  have out := TraceDual.lower _ (basis n k b s) (basis n l c s) _ _ sym
    (residual_bound h b c hs rows) P.property.1 P.property.2
  rw [energy_trace] at out
  convert out using 1 <;> ring

end SpectralMenus.IntegerDual
