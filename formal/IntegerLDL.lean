import ExactFrame
import LDL

open Matrix
namespace SpectralMenus.IntegerLDL
open PackedTrace PackedBand

def lower (l : Columns) (i k : Nat) : Int := if k ≤ i then l i k else 0
def gram (n : Nat) (l : Columns) (d : Nat → Int) (i j : Nat) :=
  isum n fun k => lower l i k*d k*lower l j k

theorem count {n w : Nat} (a l : Columns) (d : Nat → Int) (t den z : Int)
    (hd : 0<den) (hz : 0<z) (nonsing : ∀ i<n,l i i≠0)
    (exactRows : ∀ i<n,∀ j<n, gram n l d i j=z*(den*coeff a w i j-(if i=j then t else 0))) :
    let hh := symmetric n w a 1
    (Finset.univ.filter fun i => hh.eigenvalues i<(t:ℝ)/den).card=
      (Finset.univ.filter fun i : Fin n => d i<0).card := by
  let L : Matrix (Fin n) (Fin n) ℝ := fun i j => (lower l i j:ℝ)
  let D (k : Fin n) := (d k:ℝ)/((z:ℝ)*den)
  have tri : L.BlockTriangular OrderDual.toDual := by
    intro i j hij
    have lt : i.val<j.val := hij
    simp only [L,lower,if_neg (not_le.mpr lt),Int.cast_zero]
  have unit : IsUnit L.det := by
    rw [Matrix.det_of_lowerTriangular _ tri]
    apply isUnit_iff_ne_zero.mpr
    apply Finset.prod_ne_zero_iff.mpr
    intro i _
    simpa [L,lower] using (nonsing i.val i.isLt)
  have pos : 0<(z:ℝ)*(den:ℝ) := mul_pos (by exact_mod_cast hz) (by exact_mod_cast hd)
  have factor : matrix n w a 1-((t:ℝ)/den) • 1=L*diagonal D*Lᵀ := by
    ext i j
    rw [Matrix.mul_apply]
    simp only [Matrix.mul_diagonal,Matrix.transpose_apply,L,D]
    have eq := exactRows i.val i.isLt j.val j.isLt
    rw [gram,isum_fin] at eq
    have cast := congrArg (fun v : Int => (v:ℝ)) eq
    simp only [Int.cast_sum,Int.cast_mul,Int.cast_sub] at cast
    have sum : (∑ k : Fin n, (lower l i k:ℝ)*((d k:ℝ)/((z:ℝ)*den))*(lower l j k:ℝ))=
        (∑ k : Fin n,(lower l i k:ℝ)*(d k:ℝ)*(lower l j k:ℝ))/((z:ℝ)*den) := by
      rw [Finset.sum_div]; exact Finset.sum_congr rfl (fun k _ => by ring)
    rw [sum,cast]
    simp only [Matrix.sub_apply,Matrix.smul_apply,smul_eq_mul,Matrix.one_apply,coeff_scaled,Int.cast_one,div_one]
    by_cases eqij : i=j
    · subst j; simp; field_simp [pos.ne',(by exact_mod_cast hd.ne' : (den:ℝ)≠0),(by exact_mod_cast hz.ne' : (z:ℝ)≠0)] <;> ring
    · simp [eqij,show i.val≠j.val from fun e => eqij (Fin.ext e)]
      field_simp [(by exact_mod_cast hd.ne' : (den:ℝ)≠0),(by exact_mod_cast hz.ne' : (z:ℝ)≠0)] <;> ring
  have result := Inertia.shifted_inertia (symmetric n w a 1) ((t:ℝ)/den) L L⁻¹ D (Matrix.nonsing_inv_mul _ unit) factor
  simpa [D,Inertia.negatives,div_neg_iff,pos,not_lt.mpr pos.le] using result

end SpectralMenus.IntegerLDL
