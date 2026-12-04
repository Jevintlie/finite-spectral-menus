import Mathlib.LinearAlgebra.Matrix.Spectrum
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Matrix
open scoped BigOperators Matrix

namespace SpectralMenus.Projectors

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

structure Projection (P : Matrix ι ι ℝ) : Prop where
  symmetric : Pᵀ=P
  idem : P*P=P

omit [DecidableEq ι] in
theorem of_frame {U : Matrix ι κ ℝ} (orth : Uᵀ*U=1) :
    Projection (U*Uᵀ) ∧ (U*Uᵀ).trace=(Fintype.card κ : ℝ) := by
  constructor
  · constructor
    · simp
    · calc
        U*Uᵀ*(U*Uᵀ) = U*(Uᵀ*U)*Uᵀ := by simp only [Matrix.mul_assoc]
        _ = _ := by rw [orth,Matrix.mul_one]
  · rw [Matrix.trace_mul_comm,orth,Matrix.trace_one]

omit [DecidableEq ι] in
theorem weights {P : Matrix ι ι ℝ} (hp : Projection P) (i : ι) :
    0 ≤ P i i ∧ P i i ≤ 1 := by
  have diag : ∑ j, (P i j)^2 = P i i := by
    calc
      _ = (P*Pᵀ) i i := by simp [Matrix.mul_apply,pow_two]
      _ = _ := by rw [hp.symmetric,hp.idem]
  have h := Finset.single_le_sum (f:=fun j => (P i j)^2)
    (fun j _ => sq_nonneg (P i j)) (Finset.mem_univ i)
  rw [diag] at h
  change (P i i)^2 ≤ P i i at h
  refine ⟨(sq_nonneg _).trans h,?_⟩
  by_contra! hh
  nlinarith only [h,mul_pos (sub_pos.mpr hh) (show 0 < P i i by linarith)]

def mark (S : Finset ι) (i : ι) : ℝ := if i ∈ S then 1 else 0

theorem mass (S : Finset ι) : ∑ i, mark S i = (S.card : ℝ) := by
  classical
  simp [mark]

/-- In an eigenbasis, the trace gap is a sum of nonnegative terms.
A zero gap characterizes all forced weights, with complete freedom
in this identity at the cutoff value. -/
theorem cutoff {P : Matrix ι ι ℝ} (hp : Projection P) (eig : ι → ℝ)
    (S : Finset ι) (c : ℝ) (tr : P.trace=(S.card : ℝ))
    (low : ∀ i ∈ S, eig i ≤ c) (high : ∀ i ∉ S, c ≤ eig i) :
    (∑ i ∈ S, eig i) ≤ (diagonal eig * P).trace ∧
    ((diagonal eig * P).trace = ∑ i ∈ S, eig i ↔
      ∀ i, (eig i<c → P i i=1) ∧ (c<eig i → P i i=0)) := by
  classical
  let term (i : ι) := (eig i-c)*(P i i-mark S i)
  have positive (i : ι) : 0 ≤ term i := by
    by_cases h : i ∈ S
    · simpa [term,mark,h] using mul_nonneg_of_nonpos_of_nonpos
        (sub_nonpos.mpr (low i h)) (sub_nonpos.mpr (weights hp i).2)
    · simpa [term,mark,h] using mul_nonneg (sub_nonneg.mpr (high i h)) (weights hp i).1
  have sumMark : ∑ i, eig i*mark S i = ∑ i ∈ S, eig i := by simp [mark,mul_ite]
  have ident : ∑ i, term i = (diagonal eig * P).trace-∑ i ∈ S, eig i := by
    calc
      _ = ∑ i, (eig i*P i i-eig i*mark S i-(c*P i i-c*mark S i)) := by
        apply Finset.sum_congr rfl; intro i _; unfold term; ring
      _ = _ := by
        simp only [Finset.sum_sub_distrib,←Finset.mul_sum,sumMark,mass]
        change _ - (c*P.trace-c*(S.card : ℝ)) = _
        rw [tr]; simp [Matrix.trace,Matrix.diag_apply,Matrix.diagonal_mul]
  constructor
  · have h := Finset.sum_nonneg (s:=Finset.univ) (fun i _ => positive i)
    rw [ident] at h; linarith
  · constructor
    · intro eq i
      have st : ∑ j, term j=0 := by rw [ident,eq,sub_self]
      have z : term i=0 := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => positive j)).mp st i (Finset.mem_univ _)
      change (eig i-c)*(P i i-mark S i)=0 at z
      constructor
      · intro h; have mem : i ∈ S := by by_contra h'; exact (not_lt_of_ge (high i h')) h
        simpa [mark,mem] using sub_eq_zero.mp ((mul_eq_zero.mp z).resolve_left (sub_ne_zero.mpr h.ne))
      · intro h; have mem : i ∉ S := fun hi => (not_lt_of_ge (low i hi)) h
        simpa [mark,mem] using sub_eq_zero.mp ((mul_eq_zero.mp z).resolve_left (sub_ne_zero.mpr h.ne'))
    · intro w
      have zero (i : ι) : term i=0 := by
        by_cases mem : i ∈ S
        · rcases lt_or_eq_of_le (low i mem) with lt|eq
          · simp [term,mark,mem,(w i).1 lt]
          · simp [term,eq]
        · rcases lt_or_eq_of_le (high i mem) with lt|eq
          · simp [term,mark,mem,(w i).2 lt]
          · simp [term,eq]
      simp only [zero,Finset.sum_const_zero] at ident
      linarith

theorem conjugate {P V : Matrix ι ι ℝ} (hp : Projection P) (v : V*Vᵀ=1) :
    Projection (Vᵀ*P*V) ∧ (Vᵀ*P*V).trace=P.trace := by
  constructor
  · constructor
    · simp only [Matrix.transpose_mul,Matrix.transpose_transpose,hp.symmetric,Matrix.mul_assoc]
    · calc
        Vᵀ*P*V*(Vᵀ*P*V) = Vᵀ*(P*(V*Vᵀ)*P)*V := by simp only [Matrix.mul_assoc]
        _ = _ := by rw [v,Matrix.mul_one,hp.idem]
  · rw [Matrix.trace_mul_cycle,v,Matrix.one_mul]

theorem trace_in_basis {H P V : Matrix ι ι ℝ} {eig : ι → ℝ}
    (diag : H=V*diagonal eig*Vᵀ) :
    (H*P).trace=(diagonal eig*(Vᵀ*P*V)).trace := by
  rw [diag]
  calc
    _ = (V*(diagonal eig*(Vᵀ*P))).trace := by simp only [Matrix.mul_assoc]
    _ = ((diagonal eig*(Vᵀ*P))*V).trace := Matrix.trace_mul_comm _ _
    _ = _ := by simp only [Matrix.mul_assoc]

/-- Minimum-trace inequality and equality conditions in the actual
orthonormal eigenbasis selected by mathlib for a real symmetric matrix.
S selects a prescribed number of eigenvalues at or below the cutoff. -/
theorem spectral_cutoff {H P : Matrix ι ι ℝ} (hH : H.IsHermitian)
    (hp : Projection P) (S : Finset ι) (c : ℝ) (tr : P.trace=(S.card : ℝ))
    (low : ∀ i ∈ S, hH.eigenvalues i ≤ c) (high : ∀ i ∉ S, c ≤ hH.eigenvalues i) :
    let V := (hH.eigenvectorUnitary : Matrix ι ι ℝ)
    (∑ i ∈ S, hH.eigenvalues i) ≤ (H*P).trace ∧
    ((H*P).trace=∑ i ∈ S, hH.eigenvalues i ↔ ∀ i,
      (hH.eigenvalues i<c → (Vᵀ*P*V) i i=1) ∧ (c<hH.eigenvalues i → (Vᵀ*P*V) i i=0)) := by
  let V := (hH.eigenvectorUnitary : Matrix ι ι ℝ)
  have v : V*Vᵀ=1 := by simpa [V,Matrix.star_eq_conjTranspose] using
    (Matrix.mem_unitaryGroup_iff.mp hH.eigenvectorUnitary.property)
  have dh : H=V*diagonal hH.eigenvalues*Vᵀ := by
    simpa [V,Matrix.star_eq_conjTranspose,Function.comp_def] using hH.spectral_theorem
  obtain ⟨qp,qt⟩ := conjugate hp v
  have res := cutoff qp hH.eigenvalues S c (qt.trans tr) low high
  rwa [←trace_in_basis (P:=P) dh] at res

theorem selected (S : Finset ι) : Projection (diagonal (mark S)) ∧
    (diagonal (mark S)).trace = (S.card : ℝ) := by
  classical
  refine ⟨⟨by simp,?_⟩,by simpa [Matrix.trace_diagonal] using mass S⟩
  rw [diagonal_mul_diagonal]
  apply congrArg diagonal
  funext i
  by_cases h : i ∈ S <;> simp [mark,h]

omit [DecidableEq ι] in
theorem row_vanish {P : Matrix ι ι ℝ} (hp : Projection P) (i : ι) (z : P i i=0) :
    ∀ j, P i j=0 := by
  have s : ∑ j, (P i j)^2 = 0 := by
    calc
      _ = (P*Pᵀ) i i := by simp [Matrix.mul_apply,pow_two]
      _ = _ := by rw [hp.symmetric,hp.idem,z]
  intro j
  have := (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => sq_nonneg (P i k))).mp s j (Finset.mem_univ _)
  nlinarith only [this,sq_nonneg (P i j)]

theorem row_fixed {P : Matrix ι ι ℝ} (hp : Projection P) (i : ι) (z : P i i=1) :
    ∀ j, P i j=(1 : Matrix ι ι ℝ) i j := by
  have cp : Projection (1-P) := by
    constructor
    · simp [hp.symmetric]
    · simp [Matrix.sub_mul,Matrix.mul_sub,hp.idem]
  have diag : (1-P) i i=0 := by simp [z]
  intro j
  have h := row_vanish cp i diag j
  exact (sub_eq_zero.mp h).symm

/-- The selected spectral projector exists for every split of a tied
eigenvalue. Its trace and its objective are both attained exactly. -/
theorem spectral_attainment {H : Matrix ι ι ℝ} (hH : H.IsHermitian) (S : Finset ι) :
    ∃ P : Matrix ι ι ℝ, Projection P ∧ P.trace=(S.card : ℝ) ∧
      (H*P).trace=∑ i ∈ S, hH.eigenvalues i := by
  let V := (hH.eigenvectorUnitary : Matrix ι ι ℝ)
  have v : Vᵀ*V=1 := by simpa [V,Matrix.star_eq_conjTranspose] using
    (Matrix.mem_unitaryGroup_iff'.mp hH.eigenvectorUnitary.property)
  have dh : H=V*diagonal hH.eigenvalues*Vᵀ := by
    simpa [V,Matrix.star_eq_conjTranspose,Function.comp_def] using hH.spectral_theorem
  let D := diagonal (mark S)
  obtain ⟨dp,dt⟩ := selected S
  have hV : Vᵀ*Vᵀᵀ=1 := by simpa using v
  obtain ⟨qp,qt⟩ := conjugate dp hV
  simp only [Matrix.transpose_transpose] at qp qt
  refine ⟨V*D*Vᵀ,qp,qt.trans dt,?_⟩
  rw [trace_in_basis dh]
  have cancel : Vᵀ*(V*D*Vᵀ)*V=D := by
    calc
      _ = (Vᵀ*V)*D*(Vᵀ*V) := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [v,Matrix.one_mul,Matrix.mul_one]
  rw [cancel,Matrix.diagonal_mul_diagonal,Matrix.trace_diagonal]
  simp [mark,mul_ite]

theorem trace_eq_rank {P : Matrix ι ι ℝ} (hp : Projection P) :
    P.trace = (P.rank : ℝ) := by
  classical
  have hP : P.IsHermitian := by simpa [Matrix.IsHermitian] using hp.symmetric
  let V := (hP.eigenvectorUnitary : Matrix ι ι ℝ)
  have v : V*Vᵀ=1 := by simpa [V,Matrix.star_eq_conjTranspose] using
    (Matrix.mem_unitaryGroup_iff.mp hP.eigenvectorUnitary.property)
  have diag : Vᵀ*P*V = diagonal hP.eigenvalues := by
    simpa [V,Matrix.star_eq_conjTranspose,Function.comp_def] using hP.star_mul_self_mul_eq_diagonal
  obtain ⟨proj,tr⟩ := conjugate hp v
  rw [diag] at proj tr
  have ids := proj.idem
  rw [Matrix.diagonal_mul_diagonal] at ids
  have bit (i : ι) : hP.eigenvalues i=0 ∨ hP.eigenvalues i=1 := by
    have self := congrArg (fun M : Matrix ι ι ℝ => M i i) ids
    simp only [Matrix.diagonal_apply_eq] at self
    have eq : hP.eigenvalues i*(hP.eigenvalues i-1)=0 := by linarith
    exact (mul_eq_zero.mp eq).imp_right sub_eq_zero.mp
  let S := Finset.univ.filter fun i => hP.eigenvalues i ≠ 0
  have markEq : hP.eigenvalues = mark S := by
    funext i
    rcases bit i with eq|eq <;> simp [S,mark,eq]
  calc
    _ = ∑ i, hP.eigenvalues i := by simpa only [Matrix.trace_diagonal] using tr.symm
    _ = (S.card : ℝ) := by rw [markEq,mass]
    _ = _ := by rw [hP.rank_eq_card_non_zero_eigs,Fintype.card_subtype]

theorem fixed_rank_minimum {H : Matrix ι ι ℝ} (hH : H.IsHermitian) (S : Finset ι) (c : ℝ)
    (lo : ∀ i ∈ S, hH.eigenvalues i ≤ c) (hi : ∀ i ∉ S, c ≤ hH.eigenvalues i) :
    (∀ P : Matrix ι ι ℝ, Projection P → P.rank=S.card → ∑ i ∈ S, hH.eigenvalues i ≤ (H*P).trace) ∧
    ∃ P : Matrix ι ι ℝ, Projection P ∧ P.rank=S.card ∧ (H*P).trace=∑ i ∈ S, hH.eigenvalues i := by
  constructor
  · intro P hp r
    exact (spectral_cutoff hH hp S c (by rw [trace_eq_rank hp,r]) lo hi).1
  · obtain ⟨P,hp,tr,eq⟩ := spectral_attainment hH S
    rw [trace_eq_rank hp] at tr
    exact ⟨P,hp,by exact_mod_cast tr,eq⟩

end SpectralMenus.Projectors
