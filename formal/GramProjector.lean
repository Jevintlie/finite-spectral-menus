import BasisEnclosure
import Mathlib.LinearAlgebra.Matrix.Adjugate

open Matrix
open scoped Matrix
namespace SpectralMenus.GramProjector
open Projectors

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]

/-- A checked inverse Gram matrix supplies a single exact projector for all
prices. Its energy can be computed with matrices of size equal to the rank. -/
theorem from_inverse (U : Matrix ι κ ℝ) (B : Matrix κ κ ℝ) (sym : Bᵀ=B)
    (inv : B*(Uᵀ*U)=1) :
    let P := U*B*Uᵀ
    Projection P ∧ P.trace=(Fintype.card κ:ℝ) ∧ P*U=U ∧
    ∀ H : Matrix ι ι ℝ, (H*P).trace=(B*(Uᵀ*H*U)).trace := by
  let P := U*B*Uᵀ
  have fix : P*U=U := calc
    _ = U*(B*(Uᵀ*U)) := by simp only [P,Matrix.mul_assoc]
    _ = _ := by rw [inv,Matrix.mul_one]
  refine ⟨⟨by simp [sym,Matrix.mul_assoc],?_⟩,?_,fix,?_⟩
  · change P*(U*B*Uᵀ)=P
    rw [←Matrix.mul_assoc,←Matrix.mul_assoc,fix]
  · rw [Matrix.trace_mul_cycle,Matrix.trace_mul_comm,inv,Matrix.trace_one]
  · intro H
    calc
      _ = ((H*U)*(B*Uᵀ)).trace := by simp only [Matrix.mul_assoc]
      _ = ((B*Uᵀ)*(H*U)).trace := Matrix.trace_mul_comm _ _
      _ = _ := by simp only [Matrix.mul_assoc]

theorem polar_same (U Q : Matrix ι κ ℝ) (B S T : Matrix κ κ ℝ) (sym : Bᵀ=B)
    (inv : B*(Uᵀ*U)=1) (orth : Qᵀ*Q=1) (spanU : U=Q*S) (spanQ : Q=U*T) :
    U*B*Uᵀ=Q*Qᵀ := by
  let P := U*B*Uᵀ
  have ⟨proj,_,fix,_⟩ := from_inverse U B sym inv
  have qfix : P*Q=Q := by calc
    _ = P*(U*T) := by rw [←spanQ]
    _ = _ := by rw [←Matrix.mul_assoc,fix,←spanQ]
  have ufix : (Q*Qᵀ)*U=U := by calc
    _ = Q*((Qᵀ*Q)*S) := by rw [spanU]; simp only [Matrix.mul_assoc]
    _ = _ := by rw [orth,Matrix.one_mul,←spanU]
  have left : P*(Q*Qᵀ)=Q*Qᵀ := by rw [←Matrix.mul_assoc,qfix]
  have right : (Q*Qᵀ)*P=P := by simp only [P,←Matrix.mul_assoc,ufix]
  have sP : Pᵀ=P := proj.symmetric
  have sQ : (Q*Qᵀ)ᵀ=Q*Qᵀ := by simp
  have eq := congrArg Matrix.transpose right
  rw [Matrix.transpose_mul,sP,sQ,left] at eq
  exact eq.symm

noncomputable def inverseTwo (a b c : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  (a*c-b^2)⁻¹ • !![c,-b;-b,a]

theorem rank_two (U : Matrix ι (Fin 2) ℝ) (a b c : ℝ) (gram : Uᵀ*U = !![a,b;b,c])
    (full : a*c-b^2 ≠ 0) :
    let P := U*inverseTwo a b c*Uᵀ
    Projection P ∧ P.trace=2 ∧ P*U=U ∧ ∀ H : Matrix ι ι ℝ,
      let M := Uᵀ*H*U
      (H*P).trace=(c*M 0 0-b*M 0 1-b*M 1 0+a*M 1 1)/(a*c-b^2) := by
  have sym : (inverseTwo a b c)ᵀ=inverseTwo a b c := by
    ext i j; fin_cases i <;> fin_cases j <;> rfl
  have inv : inverseTwo a b c*(Uᵀ*U)=1 := by
    rw [gram]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [inverseTwo,Matrix.smul_mul,Matrix.mul_apply,Fin.sum_univ_two,Matrix.one_apply] <;>
      field_simp [full] <;> ring
  obtain ⟨pr,tr,fix,cost⟩ := from_inverse U _ sym inv
  refine ⟨pr,by simpa using tr,fix,fun H => ?_⟩
  rw [cost]
  generalize Uᵀ*H*U=M
  simp [inverseTwo,Matrix.smul_mul,Matrix.trace,Matrix.diag,Fin.sum_univ_two,Matrix.mul_apply]
  ring

end SpectralMenus.GramProjector
