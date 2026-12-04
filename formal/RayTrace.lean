import PackedTrace

open Matrix
namespace SpectralMenus.RayTrace
open PackedTrace PackedBand

/-- Exact rank-one projection for every nonzero stored direction. Both
the saved span and all task/cost traces use that same projector. -/
theorem actual_ray {n : Nat} (u : Columns) {d : Int}
    (pos : 0<d) (check : gram n u 0 0=d) :
    let U := basis n 1 u 1
    ∃ P : SpectralFamily.grass (Fin n) 1, P.val*U=U ∧
      ∀ (w : Nat) (a : Entries) (b : Int),
        (matrix n w a b*P.val).trace=(center n w 1 a u:ℝ)/((d:ℝ)*b) := by
  let U := basis n 1 u 1
  let P := (d:ℝ)⁻¹ • (U*Uᵀ)
  have nz : (d:ℝ)≠0 := by exact_mod_cast pos.ne'
  have G : Uᵀ*U=(d:ℝ) • (1 : Matrix (Fin 1) (Fin 1) ℝ) := by
    ext i j
    fin_cases i; fin_cases j
    simpa [U,check] using gram_eq n 1 u 1 (0:Fin 1) (0:Fin 1)
  have fix : P*U=U := by
    simp only [P,Matrix.smul_mul,Matrix.mul_assoc,G,Matrix.mul_smul,Matrix.mul_one,smul_smul,
      inv_mul_cancel₀ nz,one_smul]
  have idem : P*P=P := by
    change P*((d:ℝ)⁻¹ • (U*Uᵀ))=_
    rw [Matrix.mul_smul,←Matrix.mul_assoc,fix]
  have tr : P.trace=1 := by
    simp only [P,Matrix.trace_smul,Matrix.trace_mul_comm U Uᵀ,G,Matrix.trace_one,
      Matrix.trace_smul,Fintype.card_fin,smul_eq_mul,Nat.cast_one,mul_one,inv_mul_cancel₀ nz]
  refine ⟨⟨P,⟨by simp [P],idem⟩,by simpa using tr⟩,fix,?_⟩
  intro w a b
  change (matrix n w a b*((d:ℝ)⁻¹ • (U*Uᵀ))).trace=_
  rw [Matrix.mul_smul,Matrix.trace_smul,←Matrix.mul_assoc,Matrix.trace_mul_comm _ Uᵀ,
    ←Matrix.mul_assoc]
  simp only [U,trace_eq,Int.cast_one,one_pow,one_mul,smul_eq_mul]
  ring

theorem fix_scaled {n : Nat} {P : Matrix (Fin n) (Fin n) ℝ} {u : Columns}
    (h : P*basis n 1 u 1=basis n 1 u 1) (s : Int) :
    P*basis n 1 u s=basis n 1 u s := by
  have eq : basis n 1 u s=(s:ℝ)⁻¹ • basis n 1 u 1 := by
    ext i j; simp [basis,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,h]

end SpectralMenus.RayTrace
