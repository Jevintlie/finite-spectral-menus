import TraceInterval

open Matrix
open scoped Matrix
namespace SpectralMenus.BasisEnclosure
open Projectors TraceInterval

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]

def rowBound (H : Matrix ι ι ℝ) (b : ℝ) := ∀ i, ∑ j, |H i j| ≤ b

theorem quadratic_bound (H : Matrix ι ι ℝ) (sym : Hᵀ=H) {b : ℝ} (bound : rowBound H b)
    (x : ι → ℝ) : |∑ i, ∑ j, x i*(H i j*x j)| ≤ b * ∑ i, (x i)^2 := by
  have absSum : |∑ i, ∑ j, x i*(H i j*x j)| ≤ ∑ i, ∑ j, |x i*(H i j*x j)| :=
    (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => Finset.abs_sum_le_sum_abs _ _)
  have terms (i j : ι) : |x i*(H i j*x j)| ≤ (|H i j| *(x i)^2 + |H i j| *(x j)^2)/2 := by
    simp only [abs_mul]
    nlinarith only [mul_nonneg (abs_nonneg (H i j)) (sq_nonneg (|x i| - |x j|)),
      congrArg (fun z => |H i j| *z) (sq_abs (x i)),congrArg (fun z => |H i j| *z) (sq_abs (x j))]
  have swap : (∑ i, ∑ j, |H i j| *(x j)^2) = ∑ i, ∑ j, |H i j| *(x i)^2 := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro i _
    apply Finset.sum_congr rfl; intro j _
    rw [show H j i=H i j from congrFun (congrFun sym i) j]
  have norm : (∑ i, ∑ j, |H i j| *(x i)^2) ≤ b * ∑ i, (x i)^2 := by
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum; intro i _
    rw [←Finset.sum_mul]
    exact mul_le_mul_of_nonneg_right (bound i) (sq_nonneg _)
  apply absSum.trans
  calc
    _ ≤ ∑ i, ∑ j, (|H i j| *(x i)^2 + |H i j| *(x j)^2)/2 :=
      Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => terms i j
    _ = _ := by simp only [←Finset.sum_div,Finset.sum_add_distrib,swap]; ring
    _ ≤ _ := norm

omit [Fintype κ] in
theorem frame_diagonal_bound (H : Matrix ι ι ℝ) (sym : Hᵀ=H) {b : ℝ} (bound : rowBound H b)
    (W : Matrix ι κ ℝ) (orth : Wᵀ*W=1) (j : κ) : |(Wᵀ*H*W) j j| ≤ b := by
  have norm : ∑ i, (W i j)^2 = 1 := by
    simpa [Matrix.mul_apply,pow_two] using congrFun (congrFun orth j) j
  have h := quadratic_bound H sym bound (fun i => W i j)
  rw [norm,mul_one] at h
  rw [Matrix.mul_assoc]
  simpa only [Matrix.mul_apply,Matrix.transpose_apply,Finset.mul_sum] using h

theorem gram_spectrum (U : Matrix ι κ ℝ) {η : ℝ} (bound : rowBound (Uᵀ*U-1) η) :
    ∃ (V : Matrix κ κ ℝ) (w : κ → ℝ), V*Vᵀ=1 ∧ Vᵀ*V=1 ∧
      Vᵀ*(Uᵀ*U)*V=diagonal w ∧ ∀ j, |w j-1| ≤ η := by
  let G := Uᵀ*U
  have sym : Gᵀ=G := by simp [G]
  have hg : G.IsHermitian := by simpa [Matrix.IsHermitian] using sym
  let V := (hg.eigenvectorUnitary : Matrix κ κ ℝ)
  obtain ⟨v,vt,diag⟩ := eigenbasis_data hg
  have changeBasis : Vᵀ*G*V=diagonal hg.eigenvalues := by
    conv_lhs => rw [diag]
    exact undo_basis V _ vt
  refine ⟨V,hg.eigenvalues,v,vt,changeBasis,fun j => ?_⟩
  have h := frame_diagonal_bound (G-1) (by simp [sym]) bound V vt j
  simpa only [Matrix.mul_sub,Matrix.mul_one,Matrix.sub_mul,changeBasis,show Vᵀ*V=1 from vt,Matrix.sub_apply,
    Matrix.diagonal_apply_eq, Matrix.one_apply_eq] using h

theorem rotate_trace (H : Matrix ι ι ℝ) (W : Matrix ι κ ℝ) (V : Matrix κ κ ℝ)
    (v : Vᵀ*V=1) : ((W*Vᵀ)ᵀ*H*(W*Vᵀ)).trace=(Wᵀ*H*W).trace := by
  simp only [Matrix.transpose_mul,Matrix.transpose_transpose]
  calc
    _ = (V*(Wᵀ*H*W)*Vᵀ).trace := by simp only [Matrix.mul_assoc]
    _ = _ := by rw [Matrix.trace_mul_cycle,v,Matrix.one_mul]

/-- The same exact polar-normalized basis works for every symmetric objective.
Both right factors are displayed to identify the span and the particular basis. -/
theorem polar_trace_enclosure (U : Matrix ι κ ℝ) {η : ℝ} (eta : η < 1)
    (bound : rowBound (Uᵀ*U-1) η) :
    ∃ (Q : Matrix ι κ ℝ) (V : Matrix κ κ ℝ) (w : κ → ℝ),
      V*Vᵀ=1 ∧ Vᵀ*V=1 ∧ Vᵀ*(Uᵀ*U)*V=diagonal w ∧ (∀ j, 0 < w j) ∧
      Q = U*(V*diagonal (fun j => (Real.sqrt (w j))⁻¹)*Vᵀ) ∧
      U = Q*(V*diagonal (fun j => Real.sqrt (w j))*Vᵀ) ∧ Qᵀ*Q=1 ∧
      Projection (Q*Qᵀ) ∧ (Q*Qᵀ).trace=(Fintype.card κ:ℝ) ∧
      ∀ (H : Matrix ι ι ℝ) (h : ℝ), Hᵀ=H → rowBound H h →
        |(Uᵀ*H*U).trace-(H*(Q*Qᵀ)).trace| ≤ (Fintype.card κ:ℝ)*h*η := by
  obtain ⟨V,w,v,vt,diag,close⟩ := gram_spectrum U bound
  have pos (j : κ) : 0 < w j := by linarith [(abs_le.mp (close j)).1]
  let D := diagonal (fun j => Real.sqrt (w j))
  let E := diagonal (fun j => (Real.sqrt (w j))⁻¹)
  have nz (j : κ) := (Real.sqrt_pos.mpr (pos j)).ne'
  have ed : E*D=1 := by simp [E,D,Matrix.diagonal_mul_diagonal,nz,Matrix.diagonal_one]
  have de : D*E=1 := by simp [E,D,Matrix.diagonal_mul_diagonal,nz,Matrix.diagonal_one]
  have dd : D*D=diagonal w := by
    rw [Matrix.diagonal_mul_diagonal]
    exact congrArg diagonal (funext fun j => Real.mul_self_sqrt (pos j).le)
  have dT : Dᵀ=D := Matrix.diagonal_transpose _
  have eT : Eᵀ=E := Matrix.diagonal_transpose _
  let W := U*V*E
  let Q := W*Vᵀ
  have gram : Wᵀ*W=1 := by
    calc
      _ = E*(Vᵀ*(Uᵀ*U)*V)*E := by simp only [W,Matrix.transpose_mul,eT,Matrix.mul_assoc]
      _ = E*(D*D)*E := by rw [diag,dd]
      _ = (E*D)*(D*E) := by simp only [Matrix.mul_assoc]
      _ = _ := by simp [ed,de]
  have qGram : Qᵀ*Q=1 := by
    calc
      _ = V*(Wᵀ*W)*Vᵀ := by simp only [Q,Matrix.transpose_mul,Matrix.transpose_transpose,Matrix.mul_assoc]
      _ = _ := by rw [gram,Matrix.mul_one,v]
  have back : W*D*Vᵀ=U := by
    calc
      _ = U*(V*(E*D)*Vᵀ) := by simp only [W,Matrix.mul_assoc]
      _ = _ := by rw [ed,Matrix.mul_one,v,Matrix.mul_one]
  obtain ⟨proj,rank⟩ := of_frame qGram
  refine ⟨Q,V,w,v,vt,diag,pos,by simp only [Q,W,E,Matrix.mul_assoc],?_,qGram,proj,rank,?_⟩
  · calc
      U = W*D*Vᵀ := back.symm
      _ = W*(Vᵀ*V)*D*Vᵀ := by rw [vt,Matrix.mul_one]
      _ = _ := by simp only [Q,D,Matrix.mul_assoc]
  intro H h sym b
  let M := Wᵀ*H*W
  have center : (Uᵀ*H*U).trace=(diagonal w*M).trace := by
    calc
      _ = ((W*D)ᵀ*H*(W*D)).trace := back ▸ rotate_trace H (W*D) V vt
      _ = (D*M*D).trace := by simp only [M,Matrix.transpose_mul,dT,Matrix.mul_assoc]
      _ = _ := by rw [Matrix.trace_mul_cycle,dd]
  have exactTrace : (H*(Q*Qᵀ)).trace=M.trace := by
    calc
      _ = (Qᵀ*H*Q).trace := by rw [←Matrix.mul_assoc,Matrix.trace_mul_comm]; simp only [Matrix.mul_assoc]
      _ = _ := rotate_trace H W V vt
  have diff : (diagonal w*M).trace-M.trace = ∑ j, (w j-1)*M j j := by
    simp [Matrix.trace,Matrix.diag,Matrix.diagonal_mul,sub_mul,Finset.sum_sub_distrib]
  rw [center,exactTrace,diff]
  calc
    _ ≤ ∑ j, |(w j-1)*M j j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _j : κ, η*h := Finset.sum_le_sum fun j _ => by
      rw [abs_mul]
      exact mul_le_mul (close j) (frame_diagonal_bound H sym b W gram j) (abs_nonneg _)
        ((abs_nonneg _).trans (close j))
    _ = _ := by simp; ring

end SpectralMenus.BasisEnclosure
