import BasisEnclosure
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Data.Real.StarOrdered

open Matrix
namespace SpectralMenus.PolarNuclear
open BasisEnclosure

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

noncomputable def nuclear (X : Matrix ι ι ℝ) : ℝ :=
  (Matrix.posSemidef_conjTranspose_mul_self X).sqrt.trace

noncomputable def liftDiag (W : Matrix ι κ ℝ) (x : κ → ℝ) := W*diagonal x*Wᵀ

theorem lift_mul (W : Matrix ι κ ℝ) (orth : Wᵀ*W=1) (a b : κ → ℝ) :
    liftDiag W a*liftDiag W b=liftDiag W (fun j => a j*b j) := by
  unfold liftDiag
  calc
    _ = W*(diagonal a*(Wᵀ*W)*diagonal b)*Wᵀ := by simp only [Matrix.mul_assoc]
    _ = _ := by rw [orth,Matrix.mul_one,Matrix.diagonal_mul_diagonal]

theorem frame_nuclear (W : Matrix ι κ ℝ) (orth : Wᵀ*W=1) (a : κ → ℝ) :
    nuclear (liftDiag W a)=∑ j, |a j| := by
  let X := liftDiag W a
  let D := liftDiag W (fun j => |a j|)
  have sym : Xᴴ=X := by simp [X,liftDiag,Matrix.mul_assoc]
  have psd : D.PosSemidef := by
    have d := (Matrix.posSemidef_diagonal_iff.mpr (fun j => abs_nonneg (a j))).mul_mul_conjTranspose_same W
    simpa [D,liftDiag] using d
  have eq : D^2=Xᴴ*X := by
    rw [sym,pow_two]
    simp only [X,D,lift_mul W orth,←sq, sq_abs]
  have sqrtEq := psd.eq_sqrt_of_sq_eq (Matrix.posSemidef_conjTranspose_mul_self X) eq
  change (Matrix.posSemidef_conjTranspose_mul_self X).sqrt.trace=_
  rw [←sqrtEq]
  change (W*diagonal (fun j => |a j|)*Wᵀ).trace=_
  rw [Matrix.trace_mul_cycle,orth,Matrix.one_mul,Matrix.trace_diagonal]

/-- For the polar basis Q, the nonzero contributions to the trace norm are
the deviations of the Gram eigenvalues (the squared singular values) from one. -/
theorem polar_nuclear (U : Matrix ι κ ℝ) {η : ℝ} (eta : η<1) (bound : rowBound (Uᵀ*U-1) η) :
    ∃ (Q : Matrix ι κ ℝ) (V : Matrix κ κ ℝ) (w : κ → ℝ),
      Vᵀ*V=1 ∧ Vᵀ*(Uᵀ*U)*V=diagonal w ∧
      Q=U*(V*diagonal (fun j => (Real.sqrt (w j))⁻¹)*Vᵀ) ∧ Qᵀ*Q=1 ∧
      nuclear (U*Uᵀ-Q*Qᵀ)=∑ j, |w j-1| ∧ (∑ j, |w j-1|)≤(Fintype.card κ:ℝ)*η := by
  obtain ⟨Q,V,w,v,vt,diag,pos,qEq,back,orth,_⟩ := polar_trace_enclosure U eta bound
  let W := Q*V
  let D := diagonal (fun j => Real.sqrt (w j))
  have wOrth : Wᵀ*W=1 := by
    calc
      _ = Vᵀ*(Qᵀ*Q)*V := by simp only [W,Matrix.transpose_mul,Matrix.mul_assoc]
      _ = _ := by rw [orth,Matrix.mul_one,vt]
  have dd : D*D=diagonal w := by
    dsimp only [D]; rw [Matrix.diagonal_mul_diagonal]
    exact congrArg diagonal (funext fun j => Real.mul_self_sqrt (pos j).le)
  have cov : U*Uᵀ=liftDiag W w := by
    calc
      _ = W*(D*(Vᵀ*V)*D)*Wᵀ := by
        rw [back]; simp only [W,D,Matrix.transpose_mul,Matrix.transpose_transpose,Matrix.diagonal_transpose,Matrix.mul_assoc]
      _ = _ := by rw [vt,Matrix.mul_one,dd]; rfl
  have base : W*Wᵀ=Q*Qᵀ := by
    calc
      _ = Q*(V*Vᵀ)*Qᵀ := by simp only [W,Matrix.transpose_mul,Matrix.mul_assoc]
      _ = _ := by rw [v,Matrix.mul_one]
  have diff : U*Uᵀ-Q*Qᵀ=liftDiag W (fun j => w j-1) := by
    rw [cov,←base]
    have sub : diagonal (fun j => w j-1)=diagonal w-1 := by
      rw [←Matrix.diagonal_one,←Matrix.diagonal_sub]
    simp [liftDiag,sub,Matrix.mul_sub,Matrix.sub_mul]
  refine ⟨Q,V,w,vt,diag,qEq,orth,diff ▸ frame_nuclear W wOrth _,?_⟩
  have close (j : κ) := frame_diagonal_bound (Uᵀ*U-1) (by simp) bound V vt j
  have h (j : κ) : |w j-1|≤η := by
    simpa only [Matrix.mul_sub,Matrix.mul_one,Matrix.sub_mul,diag,vt,Matrix.sub_apply,
      Matrix.diagonal_apply_eq,Matrix.one_apply_eq] using close j
  simpa using (Finset.sum_le_sum (s:=Finset.univ) (fun j _ => h j))

end SpectralMenus.PolarNuclear
