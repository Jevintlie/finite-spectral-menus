import BasisEnclosure

open Matrix
namespace SpectralMenus.TraceDual
open Projectors BasisEnclosure

variable {ι κ ν : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [Fintype ν]

theorem square_sum (X : Matrix ι κ ℝ) :
    (Xᵀ*X).trace=∑ j, ∑ i, (X i j)^2 := by
  simp [Matrix.trace,Matrix.mul_apply,pow_two]

theorem gram_nonnegative (X : Matrix ι κ ℝ) : 0≤(Xᵀ*X).trace := by
  rw [square_sum]
  exact Finset.sum_nonneg fun j _ => Finset.sum_nonneg fun i _ => sq_nonneg _

theorem gram_projected (B : Matrix ι κ ℝ) {P : Matrix ι ι ℝ} (proj : Projection P) :
    ((B*Bᵀ)*P).trace=((P*B)ᵀ*(P*B)).trace := by
  rw [Matrix.transpose_mul,proj.symmetric,←Matrix.mul_assoc (Bᵀ*P) P B,
      Matrix.mul_assoc Bᵀ P P,proj.idem,Matrix.trace_mul_comm (Bᵀ*P) B,←Matrix.mul_assoc]

theorem gram_limits (B : Matrix ι κ ℝ) {P : Matrix ι ι ℝ} (proj : Projection P) :
    0≤((B*Bᵀ)*P).trace ∧ ((B*Bᵀ)*P).trace≤(Bᵀ*B).trace := by
  have comp : Projection (1-P) := ⟨by simp [proj.symmetric],by
    simp [Matrix.sub_mul,Matrix.mul_sub,proj.idem]⟩
  have h := gram_nonnegative ((1-P)*B)
  rw [←gram_projected B comp,Matrix.mul_sub,Matrix.mul_one,Matrix.trace_sub,
      Matrix.trace_mul_comm B Bᵀ] at h
  exact ⟨(gram_projected B proj).symm ▸ gram_nonnegative (P*B),sub_nonneg.mp h⟩

theorem residual_trace (R : Matrix ι ι ℝ) (sym : Rᵀ=R) {eta : ℝ}
    (bound : rowBound R eta) {P : Matrix ι ι ℝ} (proj : Projection P) :
    |(R*P).trace|≤eta*P.trace := by
  have tr : (R*P).trace=(Pᵀ*(R*P)).trace := by
    rw [proj.symmetric,Matrix.trace_mul_comm P (R*P),Matrix.mul_assoc,proj.idem]
  have mass : (∑ j,∑ i,(P i j)^2)=P.trace := by rw [←square_sum,proj.symmetric,proj.idem]
  rw [tr,←mass,Finset.mul_sum]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply Finset.sum_le_sum
  intro j _
  simpa [Matrix.mul_apply,Matrix.diag_apply,Finset.mul_sum] using
    (quadratic_bound R sym bound (fun i => P i j))

/-- A shifted difference of Gram matrices certifies a lower bound on a
rank-r trace. Factors can come from any numerical proposal. -/
theorem lower (H : Matrix ι ι ℝ) (B : Matrix ι κ ℝ) (C : Matrix ι ν ℝ)
    (τ η : ℝ) (sym : Hᵀ=H)
    (residual : rowBound (H-τ • (1 : Matrix ι ι ℝ)+B*Bᵀ-C*Cᵀ) η)
    {P : Matrix ι ι ℝ} (proj : Projection P) {r : ℕ} (tr : P.trace=(r:ℝ)) :
    (r:ℝ)*(τ-η)-(Bᵀ*B).trace≤(H*P).trace := by
  have residualSym : (H-τ • (1 : Matrix ι ι ℝ)+B*Bᵀ-C*Cᵀ)ᵀ=H-τ • 1+B*Bᵀ-C*Cᵀ := by
    simp [sym]
  have e := (abs_le.mp (residual_trace _ residualSym residual proj)).1
  simp only [Matrix.sub_mul,Matrix.add_mul,Matrix.smul_mul,Matrix.one_mul,
    Matrix.trace_sub,Matrix.trace_add,Matrix.trace_smul,smul_eq_mul,tr] at e
  have low := (gram_limits C proj).1
  have high := (gram_limits B proj).2
  linarith

end SpectralMenus.TraceDual
