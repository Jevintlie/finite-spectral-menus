import SparseObjective

open Matrix
namespace SpectralMenus.TriObjective
open Binary64 SoftwareInterval BandObjective VerifierMatrices

variable {n r : Nat}

noncomputable def energy (U : Matrix (Fin n) (Fin r) ℝ) (h : Nat → Nat → ℝ) (k : Nat) (c : Fin r) :=
  ∑ j : Fin (n-k),h k j*(U (upper k j) c*U (lower k j) c)

theorem trace_eq (U : Matrix (Fin n) (Fin r) ℝ) (h : Nat → Nat → ℝ) :
    (Uᵀ*matrix (n:=n) 1 h*U).trace=∑ c,(energy U h 0 c+2*energy U h 1 c) := by
  rw [BandObjective.trace,Fin.sum_univ_two,Finset.sum_add_distrib]
  simp [energy]

/-- The tridiagonal implementation folds the diagonal terms first and
then the doubled edge terms for each basis column. -/
theorem raw (u : Words2) (h : Nat → Nat → ℝ) (bands : Array2)
    (diags : Fin r → Fin n → Box) (edges : Fin r → Fin (n-1) → Box)
    (d e doubled : Fin r → Box) {out : Box}
    (finite : ∀ i : Fin n,∀ c : Fin r,finiteWord (u i c)=true)
    (inside : ∀ k≤1,∀ j,j+k<n → Holds (bands k j) (h k j))
    (diagonal : ∀ (c : Fin r) (j : Fin n),term (bands 0 j) (u j c) (u j c)=some (diags c j))
    (edge : ∀ (c : Fin r) (j : Fin (n-1)),
      term (bands 1 j) (u (lower 1 j) c) (u (upper 1 j) c)=some (edges c j))
    (sumD : ∀ c,SparseBranch.sequential (List.ofFn (diags c)) (point 0)=some (d c))
    (sumE : ∀ c,SparseBranch.sequential (List.ofFn (edges c)) (point 0)=some (e c))
    (twice : ∀ c,mul (point 4611686018427387904) (e c)=some (doubled c))
    (fold : SparseBranch.sequential (List.ofFn (fun c => [d c,doubled c])).flatten (point 0)=some out) :
    let U := values n r u
    Holds out ((Uᵀ*matrix (n:=n) 1 h*U).trace) := by
  let U := values n r u
  have diag (c : Fin r) : Holds (d c) (energy U h 0 c) := by
    have vals (j : Fin n) := term_ok (inside 0 (by decide) j (by simpa using j.isLt))
      (finite j c) (finite j c) (diagonal c j)
    have s := SparseBranch.sequential_ok (SparseBranch.ofFn_holds _ _ vals) SoftwareMatmul.zero_ok (sumD c)
    simpa only [zero_add,Fin.sum_ofFn] using s
  have off (c : Fin r) : Holds (doubled c) (2*energy U h 1 c) := by
    have vals (j : Fin (n-1)) : Holds (edges c j)
        (h 1 j*(U (upper 1 j) c*U (lower 1 j) c)) := by
      rw [mul_comm (U (upper 1 j) c)]
      exact term_ok (inside 1 (by decide) j (by have := j.isLt; omega))
        (finite _ c) (finite _ c) (edge c j)
    have s := SparseBranch.sequential_ok (SparseBranch.ofFn_holds _ _ vals) SoftwareMatmul.zero_ok (sumE c)
    exact mul_ok two_ok (by simpa only [energy,zero_add,Fin.sum_ofFn] using s) (twice c)
  have row (c : Fin r) : List.Forall₂ Holds [d c,doubled c] [energy U h 0 c,2*energy U h 1 c] :=
    .cons (diag c) (.cons (off c) .nil)
  have ret := SparseBranch.sequential_ok (List.rel_flatten (BandObjective.relation _ _ row)) SoftwareMatmul.zero_ok fold
  change Holds out ((Uᵀ*matrix 1 h*U).trace)
  rw [trace_eq]
  simpa only [zero_add,List.sum_flatten,List.map_ofFn,Function.comp_def,List.sum_cons,List.sum_nil,add_zero,Fin.sum_ofFn] using ret

end SpectralMenus.TriObjective
