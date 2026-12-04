import Inertia

open Matrix
namespace SpectralMenus.ResidualInertia
open Inertia BasisEnclosure
variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

theorem quadratic_sub (A B : Matrix ι ι ℝ) (x : ι → ℝ) :
    quadratic (A-B) x=quadratic A x-quadratic B x := by
  simp [quadratic,Matrix.sub_mulVec,dotProduct_sub]

theorem quadratic_scalar (a : ℝ) (x : ι → ℝ) :
    quadratic (a • (1 : Matrix ι ι ℝ)) x=a*∑ i,(x i)^2 := by
  simp [quadratic,Matrix.smul_mulVec_assoc,dotProduct,Finset.mul_sum,pow_two]
  exact Finset.sum_congr rfl fun _ _ => by ring

/-- A lower comparison in quadratic form bounds the count below a shift by
the negative diagonal count, even when the proposed factor is singular or rectangular. -/
theorem count_le {H : Matrix ι ι ℝ} (hH : H.IsHermitian) (t : ℝ)
    (L : Matrix ι κ ℝ) (d : κ → ℝ)
    (lower : ∀ x, quadratic (L*diagonal d*Lᵀ) x≤quadratic (H-t • 1) x) :
    (Finset.univ.filter fun i => hH.eigenvalues i<t).card≤(negatives d).card := by
  let V := (hH.eigenvectorUnitary : Matrix ι ι ℝ)
  obtain ⟨_,vt,diag⟩ := TraceInterval.eigenbasis_data hH
  have ortho : Vᵀ*V=1 := vt
  have eq : Vᵀ*(H-t • 1)*V=diagonal (fun i => hH.eigenvalues i-t) := calc
    _ = Vᵀ*H*V-t • (Vᵀ*V) := by simp [Matrix.mul_sub,Matrix.sub_mul]
    _ = diagonal hH.eigenvalues-t • (1 : Matrix ι ι ℝ) := by
      rw [ortho]; congr 1
      conv_lhs => rw [diag]
      exact TraceInterval.undo_basis V _ ortho
    _ = _ := by ext i j; by_cases h : i=j <;> simp [Matrix.diagonal_apply,Matrix.one_apply,h]
  have cmp := negative_count_le (fun i => hH.eigenvalues i-t) d (Lᵀ*V).mulVecLin (by
    intro x hx
    change diagonalForm d ((Lᵀ*V)*ᵥx)<0
    rw [←Matrix.mulVec_mulVec,←diagonal_quadratic,←congruence,Matrix.transpose_transpose]
    apply (lower (V*ᵥx)).trans_lt
    rwa [←congruence,eq,diagonal_quadratic])
  simpa [negatives,sub_neg] using cmp

theorem residual_lower {H : Matrix ι ι ℝ} (hH : H.IsHermitian) (s η : ℝ)
    (L : Matrix ι κ ℝ) (d : κ → ℝ)
    (res : rowBound (H-s • 1-L*diagonal d*Lᵀ) η) :
    (Finset.univ.filter fun i => hH.eigenvalues i<s-η).card≤(negatives d).card := by
  apply count_le hH (s-η) L d
  intro x
  let E := H-s • 1-L*diagonal d*Lᵀ
  have sym : Eᵀ=E := by
    have hh : Hᵀ=H := by simpa [Matrix.IsHermitian] using hH.eq
    simp [E,hh,Matrix.mul_assoc]
  have lb := (abs_le.mp (quadratic_bound E sym res x)).1
  have expand : quadratic E x=∑ i,∑ j,x i*(E i j*x j) := by
    simp [quadratic,dotProduct,Matrix.mulVec,Finset.mul_sum]
  rw [←expand] at lb
  simp only [E,quadratic_sub,quadratic_scalar] at lb ⊢
  linarith

end SpectralMenus.ResidualInertia
