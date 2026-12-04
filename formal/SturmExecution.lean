import VerifierSturm
import TriBranchAudit

namespace SpectralMenus.SturmExecution
open Binary64 SoftwareInterval VerifierSturm
set_option maxRecDepth 8192

theorem subtract_eq : subtract = SoftwareSigned.directSub := rfl
theorem multiply_eq : multiply = SoftwareInterval.mul := rfl
theorem divide_eq : divide = SoftwareSigned.signedDiv := rfl

theorem first (d e prev : Box) (cut : Nat) : row 0 d e prev cut=WordSturm.shifted d cut := by
  change (SoftwareSigned.directSub d (point cut)).bind (fun v => some v)=SoftwareSigned.directSub d (point cut)
  cases SoftwareSigned.directSub d (point cut) <;> rfl

theorem next (i : Nat) (d e prev : Box) (cut : Nat) :
    row (i+1) d e prev cut=WordSturm.advance d e prev cut := by
  simp [row,WordSturm.advance,WordSturm.shifted,subtract_eq,multiply_eq,divide_eq]

private theorem prefix_run {d e : Nat → Box} {cut : Nat} {n : Nat} {last : Box × Nat}
    (ok : run d e cut n=some last) {k : Nat} (le : k≤n) : ∃ v,run d e cut k=some v := by
  induction n generalizing last with
  | zero =>
    obtain rfl : k=0 := by omega
    exact ⟨_,ok⟩
  | succ n ih =>
    rcases lt_or_eq_of_le le with lt|rfl
    · cases h : run d e cut n with
      | none => simp [run,h] at ok
      | some v => exact ih h (by omega)
    · exact ⟨_,ok⟩

private theorem transition {d e : Nat → Box} {cut i : Nat} {a b : Box × Nat}
    (previous : run d e cut i=some a) (current : run d e cut (i+1)=some b) :
    row i (d i) (e (i-1)) a.1 cut=some b.1 ∧ resolved b.1=true ∧
    b.2=a.2+(if index b.1.hi < 0 then 1 else 0) := by
  cases a with
  | mk p total =>
    cases h : row i (d i) (e (i-1)) p cut with
    | none => simp [run,previous,h] at current
    | some v =>
      cases hr : resolved v <;> simp [run,previous,h,hr] at current
      subst b
      exact ⟨rfl,hr,rfl⟩

/-- For any successful finite execution, the counter returned by the
translated loop is the exact strict eigenvalue count of the real matrix. -/
theorem count {n : Nat} (H : LDL.Square n) (sym : H.IsHermitian) (cut : Nat)
    (d e : Nat → Box) (finite : finiteWord cut=true)
    (band : LDL.banded (H-value cut • 1) 1)
    (diagonal : ∀ i : Fin n,Holds (d i.val) (H i i))
    (edge : ∀ j i : Fin n,i.val=j.val+1 → Holds (e j.val) (H i j))
    {last : Box × Nat} (ok : run d e cut n=some last) :
    (Finset.univ.filter fun i => sym.eigenvalues i<value cut).card=last.2 := by
  let state := fun k => (run d e cut k).getD (point 0,0)
  let piv := fun k => (state (k+1)).1
  have good (k : Nat) (hk : k≤n) : run d e cut k=some (state k) := by
    obtain ⟨v,h⟩ := prefix_run ok hk
    simp [state,h]
  have step (k : Nat) (hk : k<n) := transition (good k hk.le) (good (k+1) hk)
  have signs (k : Fin n) := (step k k.isLt).2.1
  have cnt := WordSturm.count H sym cut d e piv finite band diagonal edge (by
    intro k hk
    simpa only [piv,hk,first] using (step k k.isLt).1) (by
    intro j i succ
    simpa only [piv,succ,Nat.add_sub_cancel,next] using (step i i.isLt).1) (by
    intro k
    simpa only [piv,resolved,Bool.and_eq_true,decide_eq_true_eq,and_assoc] using signs k)
  let f := fun k => if index (piv k).hi < 0 then 1 else 0
  have total (k : Nat) (hk : k≤n) : (state k).2=∑ i ∈ Finset.range k, f i := by
    induction k with
    | zero => simp [state,run]
    | succ k ih =>
      rw [(step k (by omega)).2.2,Finset.sum_range_succ,ih (by omega)]
  have bound := total n le_rfl
  rw [←Fin.sum_univ_eq_sum_range] at bound
  have tally : (state n).2=(Finset.univ.filter fun i : Fin n => index (piv i.val).hi < 0).card := by
    simpa [f,Finset.sum_boole] using bound
  have done : state n=last := by simp [state,ok]
  exact cnt.trans (tally.symm.trans (congrArg Prod.snd done))

def lastPivot (piv : Nat → Box) : Nat → Box
  | 0 => point 0
  | k+1 => piv k

/-- Replay an accepted trace through the translated counter. Both the last
pivot interval and the integer returned by the loop agree with the trace. -/
theorem run_of_trace {n cut : Nat} (bands : VerifierMatrices.Array2) (piv : Nat → Box)
    (ok : TriBranchAudit.pivotOK n bands cut piv=true) :
    run (bands 0) (bands 1) cut n=some (lastPivot piv n,TriBranchAudit.negative n piv) := by
  obtain ⟨_,rows⟩ := of_decide_eq_true ok
  let f := fun k => if index (piv k).hi < 0 then 1 else 0
  have prefix_eq (m : Nat) (hm : m≤n) : run (bands 0) (bands 1) cut m=
      some (lastPivot piv m,∑ i ∈ Finset.range m,f i) := by
    induction m with
    | zero => simp [run,lastPivot]
    | succ m ih =>
      obtain ⟨lo,hi,sign,arithmetic⟩ := rows ⟨m,by omega⟩
      have accepted : resolved (piv m)=true := by
        simpa only [resolved,Bool.and_eq_true,decide_eq_true_eq,and_assoc] using And.intro lo (And.intro hi sign)
      have computed : row m (bands 0 m) (bands 1 (m-1)) (lastPivot piv m) cut=some (piv m) := by
        cases m with
        | zero => exact (first _ _ _ _).trans arithmetic
        | succ k => exact (next _ _ _ _ _).trans arithmetic
      rw [run,ih (by omega)]
      change (do
        let v ← row m (bands 0 m) (bands 1 (m-1)) (lastPivot piv m) cut
        if resolved v then return (v,(∑ i ∈ Finset.range m,f i)+(if index v.hi < 0 then 1 else 0))
        else none) = some (piv m,∑ i ∈ Finset.range (m+1),f i)
      rw [Finset.sum_range_succ,computed]
      simp [accepted,f]
  have h := prefix_eq n le_rfl
  rw [←Fin.sum_univ_eq_sum_range] at h
  simpa [TriBranchAudit.negative,f,Finset.sum_boole] using h

theorem branch_runs {r : Nat} (n p d : Nat) (a c : VerifierMatrices.Words2)
    (t : TriBranchAudit.Trace r) (ok : TriBranchAudit.accepts n p d a c t=true) (j : Fin r) :
    run (t.bands 0) (t.bands 1) (t.bracket j).lo n=
      some (lastPivot (t.lowPivot j) n,TriBranchAudit.negative n (t.lowPivot j)) ∧
    run (t.bands 0) (t.bands 1) (t.bracket j).hi n=
      some (lastPivot (t.highPivot j) n,TriBranchAudit.negative n (t.highPivot j)) := by
  have checks := ((of_decide_eq_true ok).2.2.2.1 j)
  exact ⟨run_of_trace _ _ checks.1,run_of_trace _ _ checks.2.1⟩

end SpectralMenus.SturmExecution
