import ExactFrame

open Matrix
namespace SpectralMenus.SpanIdentity
open Projectors
variable {n r : Nat}

theorem trace_separates {P W : Matrix (Fin n) (Fin n) ℝ}
    (eq : ∀ H, (H*P).trace=(H*W).trace) : P=W := by
  ext i j
  let H : Matrix (Fin n) (Fin n) ℝ := fun a b => if a=j then (if b=i then 1 else 0) else 0
  have cell (X : Matrix (Fin n) (Fin n) ℝ) : (H*X).trace=X i j := by
    simp [Matrix.trace,Matrix.diag,Matrix.mul_apply,H,ite_mul,Finset.sum_ite_irrel]
  rw [←cell P,←cell W]; exact eq H

/-- The traces certified by an inverse Gram matrix identify the entire
orthogonal projector, including its value in any orthonormal basis of the span. -/
theorem projector_formula (P : Matrix (Fin n) (Fin n) ℝ) (U : Matrix (Fin n) (Fin r) ℝ)
    (B : Matrix (Fin r) (Fin r) ℝ)
    (tr : ∀ H, (H*P).trace=(B*(Uᵀ*H*U)).trace) : P=U*B*Uᵀ := by
  apply trace_separates
  intro H
  rw [tr]
  calc
    _ = ((B*Uᵀ)*(H*U)).trace := by simp only [Matrix.mul_assoc]
    _ = ((H*U)*(B*Uᵀ)).trace := Matrix.trace_mul_comm _ _
    _ = _ := by simp only [Matrix.mul_assoc]

theorem same_orthonormal (P : Matrix (Fin n) (Fin n) ℝ) (U Q : Matrix (Fin n) (Fin r) ℝ)
    (B S T : Matrix (Fin r) (Fin r) ℝ) (sym : Bᵀ=B) (inv : B*(Uᵀ*U)=1)
    (tr : ∀ H, (H*P).trace=(B*(Uᵀ*H*U)).trace) (orth : Qᵀ*Q=1)
    (spanU : U=Q*S) (spanQ : Q=U*T) : P=Q*Qᵀ :=
  (projector_formula P U B tr).trans (GramProjector.polar_same U Q B S T sym inv orth spanU spanQ)

theorem zero_of_trace {R : Matrix (Fin n) (Fin n) ℝ} (proj : Projection R)
    (tr : R.trace=0) : R=0 := by
  ext i j
  have diag : R i i=0 := le_antisymm
    ((Finset.single_le_sum (f:=fun k => R k k) (fun k _ => (weights proj k).1)
       (Finset.mem_univ i)).trans_eq tr) (weights proj i).1
  have sq : ∑ k,(R i k)^2=0 := calc
    _ = (R*Rᵀ) i i := by simp [Matrix.mul_apply,pow_two]
    _ = 0 := by rw [proj.symmetric,proj.idem,diag]
  have h := Finset.single_le_sum (f:=fun k => (R i k)^2) (fun k _ => sq_nonneg _) (Finset.mem_univ j)
  rw [sq] at h
  change R i j=0
  exact pow_eq_zero (le_antisymm h (sq_nonneg _))

/-- An orthogonal projector of trace r that fixes r orthonormal columns
is their projector. This also handles rank zero. -/
theorem from_fixed_frame {P : Matrix (Fin n) (Fin n) ℝ} (proj : Projection P)
    (tr : P.trace=r) (Q : Matrix (Fin n) (Fin r) ℝ) (orth : Qᵀ*Q=1)
    (fix : P*Q=Q) : P=Q*Qᵀ := by
  let W := Q*Qᵀ
  have ⟨wp,wt⟩ := of_frame orth
  have pw : P*W=W := by change P*(Q*Qᵀ)=_; rw [←Matrix.mul_assoc,fix]
  have wP := congrArg Matrix.transpose pw
  change (P*W)ᵀ=Wᵀ at wP
  have ws : Wᵀ=W := wp.symmetric
  rw [Matrix.transpose_mul,ws,proj.symmetric] at wP
  apply sub_eq_zero.mp
  apply zero_of_trace
  · constructor
    · change (P-W)ᵀ=P-W; rw [Matrix.transpose_sub,proj.symmetric,ws]
    · change (P-W)*(P-W)=P-W
      rw [Matrix.sub_mul,Matrix.mul_sub,Matrix.mul_sub,proj.idem,pw,wP,wp.idem,sub_self,sub_zero]
  · rw [Matrix.trace_sub,tr,wt]; simp

end SpectralMenus.SpanIdentity
