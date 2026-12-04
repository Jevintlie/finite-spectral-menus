import VerifierFormula
import SoftwareRowNorm
import DenseBounds

open Matrix
namespace SpectralMenus.DenseArithmetic
theorem rank_value {w r : Nat} (h : Binary64.ticks w=(r:ℤ)*RoundedOps.scale) :
    Binary64.value w=(r:ℝ) := by
  unfold Binary64.value
  rw [h]
  simp [RoundedOps.scale]

open Binary64 SoftwareInterval SoftwareMatmul SoftwareRowNorm IntervalExpr VerifierExpressions

def sortedWords {n : Nat} (v : Nat → Nat) :=
  (List.finRange n).all fun i => decide (index (v i.val) ≤ index (v (i.val+1)))

theorem sorted_ok {n : Nat} (v : Nat → Nat) (ok : sortedWords (n:=n) v=true) :
    Monotone (fun i : Fin (n+1) => value (v i.val)) := by
  apply Fin.monotone_iff_le_succ.mpr
  intro i
  have le := of_decide_eq_true (List.all_eq_true.mp ok i (List.mem_finRange i))
  change value (v i.val)≤value (v (i.val+1))
  rw [←index_value,←index_value]
  exact (strictMono_int_of_lt_succ ordered_succ).monotone le

def magnitudeMax (n : Nat) (v : Nat → Nat) := maximum (fun i => absolute (point (v i))) n

theorem magnitude_ok {n : Nat} (v : Nat → Nat) (finite : ∀ j<n,finiteWord (v j)=true) {w : Nat}
    (ok : magnitudeMax n v=some w) (j : Fin n) : |value (v j)|≤value w := by
  obtain ⟨b,hb,le⟩ := maximum_ok _ ok j.val j.isLt
  exact (absolute_ok (point_ok (finite _ j.isLt)) hb).trans le

def center (r : Nat) (v : Nat → Nat) := accumulate (fun j => checkedPoint (v j)) r

theorem center_ok {r : Nat} (v : Nat → Nat) {out : Box} (ok : center r v=some out) :
    Holds out (∑ j : Fin r,value (v j.val)) := by
  have h := accumulate_ok _ (fun j => value (v j)) (fun j _ b hb => checkedPoint_ok (w:=v j) hb) ok
  rw [←Fin.sum_univ_eq_sum_range] at h
  exact h

def fields {α : Type} (zero c e : α) : BoxField → α
  | .center => c
  | .correction => e
  | _ => zero

def centered (error : Nat) := box (-index error) (index error)

theorem centered_ok {error : Nat} {b : Box} {x : ℝ} (h : centered error=some b)
    (bound : |x|≤value error) : Holds b x := by
  apply box_ok h
  · rw [ordered_neg,index_value]; exact (abs_le.mp bound).1
  · rw [index_value]; exact (abs_le.mp bound).2

/-- A successful execution of the dense scalar formulas encloses the
rank-r Ky Fan minimum. The two row-norm input arrays enclose the exact
Gram and congruence residuals at every coordinate. -/
theorem branch {n r : Nat} (hr : r≤n+1) (H V : Matrix (Fin (n+1)) (Fin (n+1)) ℝ)
    (hh : H.IsHermitian) (w : Nat → Nat) (words : WordField → Nat)
    (gram residual : Nat → Nat → Box) (δ err ctr correction out : Box)
    (finite : ∀ i<n+1,finiteWord (w i)=true) (sort : sortedWords (n:=n) w=true)
    (rank : value (words .rank)=(r:ℝ)) (small : value (words .eta)<1)
    (g : ∀ i j : Fin (n+1), Holds (gram i.val j.val) ((Vᵀ*V-1) i j))
    (res : ∀ i j : Fin (n+1), Holds (residual i.val j.val) ((Vᵀ*H*V-diagonal (fun i : Fin (n+1) => value (w i.val))) i j))
    (gn : normUpper (n+1) gram=some (words .eta)) (rn : normUpper (n+1) residual=some (words .rho))
    (mag : magnitudeMax (n+1) w=some (words .weight))
    (computeDelta : run words (fun _ => point 0) siteDelta=some δ) (useDelta : words .delta=δ.hi)
    (computeError : run words (fun _ => point 0) siteError=some err)
    (sum : center r w=some ctr) (radius : centered err.hi=some correction)
    (result : run words (fields (point 0) ctr correction) siteResult=some out) :
    Holds out ((∑ j : Fin r,hh.eigenvalues (Tuple.sort hh.eigenvalues (Fin.castLE hr j)))+
      value (words .price)*value (words .overhead)) := by
  let D (i : Fin (n+1)) := value (w i.val)
  let C := ∑ j : Fin r,D (Fin.castLE hr j)
  let S := ∑ j : Fin r,hh.eigenvalues (Tuple.sort hh.eigenvalues (Fin.castLE hr j))
  have bound (i : Fin (n+1)) := magnitude_ok w finite mag i
  have hb := (abs_nonneg _).trans (bound 0)
  have close := DenseBounds.ordered_eigenvalues H V hh D (sorted_ok w sort) small hb bound
    (normUpper_ok _ gram g gn) (normUpper_ok _ residual res rn)
  have delta := VerifierFormula.site_delta words _ computeDelta
  have error := VerifierFormula.site_error words _ computeError
  rw [rank,useDelta] at error
  have each (j : Fin r) := (close (Fin.castLE hr j)).trans delta
  have near : |S-C|≤value err.hi := by
    dsimp only [S,C]; rw [←Finset.sum_sub_distrib]
    exact (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum (fun j _ => each j)).trans
      (by simpa using error))
  have inputs (i : BoxField) : Holds (fields (point 0) ctr correction i) (fields 0 C (S-C) i) := by
    cases i <;> first | exact zero_ok | exact center_ok w sum | exact centered_ok radius near
  have certified := VerifierFormula.site_result words _ _ inputs result
  change Holds out (C+(S-C)+_) at certified
  rwa [show C+(S-C)=S by ring] at certified

end SpectralMenus.DenseArithmetic
