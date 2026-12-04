import Inertia

open Matrix
open scoped Matrix
namespace SpectralMenus.LDL
open Inertia

variable {n : ℕ}
abbrev Square (n : ℕ) := Matrix (Fin n) (Fin n) ℝ

/-- Exact rank-one elimination. After a successful pivot, its row and
column vanish, so the trailing entries agree with in-place Schur updates. -/
noncomputable def stage (A : Square n) : ℕ → Square n
  | 0 => A
  | k+1 => if hk : k<n then
      let M := stage A k
      let p : Fin n := ⟨k,hk⟩
      fun i j => M i j - M i p*M j p/M p p
    else stage A k

noncomputable def pivot (A : Square n) (k : Fin n) := stage A k.val k k
noncomputable def lower (A : Square n) : Square n := fun i k => stage A k.val i k / pivot A k

theorem update (A : Square n) (k : Fin n) (i j : Fin n) :
    stage A (k.val+1) i j = stage A k.val i j - stage A k.val i k * stage A k.val j k / pivot A k := by
  simp [stage,k.isLt,pivot]

theorem symmetry (A : Square n) (s : Aᵀ=A) (k : ℕ) : (stage A k)ᵀ=stage A k := by
  induction k with
  | zero => exact s
  | succ k ih =>
    by_cases hk : k<n
    · ext i j
      simp only [Matrix.transpose_apply,stage,dif_pos hk]
      rw [show stage A k j i=stage A k i j from congrFun (congrFun ih i) j,mul_comm]
    · simpa [stage,hk] using ih

theorem eliminated (A : Square n) (s : Aᵀ=A) (nz : ∀ k, pivot A k ≠ 0) (k : ℕ) :
    ∀ i j : Fin n, i.val<k → stage A k i j=0 := by
  induction k with
  | zero => intro i j h; omega
  | succ k ih =>
    intro i j hi
    by_cases hk : k<n
    · let p : Fin n := ⟨k,hk⟩
      rw [update A p]
      rcases lt_or_eq_of_le (Nat.le_of_lt_succ hi) with lt|eq
      · change stage A k i j - stage A k i p*stage A k j p/pivot A p=0
        simp [ih i j lt,ih i p lt]
      · have same : i=p := Fin.ext eq
        subst i
        have sym : stage A k j p=stage A k p j := congrFun (congrFun (symmetry A s k) p) j
        change stage A k p j - pivot A p * stage A k j p / pivot A p=0
        rw [sym]; field_simp [nz p]
    · simpa [stage,hk] using ih i j (by omega)

theorem factor (A : Square n) (s : Aᵀ=A) (nz : ∀ k, pivot A k ≠ 0) :
    A=lower A*diagonal (pivot A)*(lower A)ᵀ ∧ IsUnit (lower A).det := by
  classical
  let idx (k : ℕ) := Finset.univ.filter fun j : Fin n => j.val<k
  let term (i j k : Fin n) := lower A i k * pivot A k * lower A j k
  have telescopes (k : ℕ) (hk : k ≤ n) (i j : Fin n) :
      stage A k i j + ∑ q ∈ idx k, term i j q = A i j := by
    induction k with
    | zero => simp [stage,idx]
    | succ k ih =>
      let p : Fin n := ⟨k,by omega⟩
      have sub : idx (k+1) = insert p (idx k) := by
        ext q; simp only [idx,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_insert]
        rw [Fin.ext_iff]; change q.val<k+1 ↔ q.val=k ∨ q.val<k; omega
      have notin : p ∉ idx k := by simp [idx,p]
      have t : term i j p = stage A k i p*stage A k j p/pivot A p := by
        dsimp only [term,lower]; field_simp [nz p]; rfl
      rw [sub,Finset.sum_insert notin,t,update A p]
      have prev := ih (by omega)
      linarith only [prev]
  have first : A=lower A*diagonal (pivot A)*(lower A)ᵀ := by
    ext i j
    have h := telescopes n le_rfl i j
    have allIdx : idx n=Finset.univ := Finset.filter_true_of_mem fun i _ => i.isLt
    rw [allIdx,eliminated A s nz n i j i.isLt,zero_add] at h
    rw [Matrix.mul_apply]
    simpa only [Matrix.mul_diagonal,Matrix.transpose_apply,term] using h.symm
  have tri : (lower A).BlockTriangular OrderDual.toDual := by
    intro i j hij
    have lt : i.val<j.val := hij
    simp [lower,eliminated A s nz j.val i j lt]
  have det : (lower A).det=1 := by
    rw [Matrix.det_of_lowerTriangular _ tri]
    apply Finset.prod_eq_one
    intro i _
    exact div_self (nz i)
  exact ⟨first,det ▸ isUnit_one⟩

/-- A successful unpivoted LDL count equals the strict eigenvalue count.
It applies also when the matrix is indefinite and some pivots are negative. -/
theorem exact_count {H : Square n} (hH : H.IsHermitian) (x : ℝ)
    (nz : ∀ k, pivot (H-x • 1) k ≠ 0) :
    (Finset.univ.filter fun i => hH.eigenvalues i < x).card = (negatives (pivot (H-x • 1))).card := by
  have sym : Hᵀ=H := by simpa [Matrix.IsHermitian] using hH
  obtain ⟨eq,unit⟩ := factor (H-x • 1) (by simp [sym]) nz
  exact shifted_inertia hH x _ _ _ (Matrix.nonsing_inv_mul _ unit) eq

def banded (A : Square n) (w : ℕ) := ∀ i j : Fin n, i.val+w < j.val ∨ j.val+w < i.val → A i j=0

/-- Elimination introduces no entries outside the original half-bandwidth.
Only the trailing band is needed by the banded implementation. -/
theorem band_preserved (A : Square n) (w : ℕ) (band : banded A w) (s : Aᵀ=A)
    (nz : ∀ k, pivot A k ≠ 0) (k : ℕ) : banded (stage A k) w := by
  induction k with
  | zero => exact band
  | succ k ih =>
    intro i j off
    by_cases hk : k<n
    · let p : Fin n := ⟨k,hk⟩
      by_cases li : i.val<k+1
      · exact eliminated A s nz _ i j li
      by_cases lj : j.val<k+1
      · exact (congrFun (congrFun (symmetry A s _) j) i).trans (eliminated A s nz _ j i lj)
      rw [update A p,ih i j off]
      rcases off with l|r
      · rw [ih j p (Or.inr (show k+w<j.val by omega))]; simp
      · rw [ih i p (Or.inr (show k+w < i.val by omega))]; simp
    · simpa [stage,hk] using ih i j off

/-- The trailing-band invariant only uses the preceding updates. This lets
an interval checker prove nonzero pivots sequentially. -/
theorem trailing_band (A : Square n) (w : ℕ) (band : banded A w) (k : ℕ) :
    ∀ i j : Fin n, k ≤ i.val → k ≤ j.val →
      i.val+w < j.val ∨ j.val+w < i.val → stage A k i j=0 := by
  induction k with
  | zero => intro i j _ _; exact band i j
  | succ k ih =>
    intro i j hi hj off
    let p : Fin n := ⟨k,by omega⟩
    rw [update A p,ih i j (by omega) (by omega) off]
    rcases off with l|l
    · rw [ih j p (by omega) le_rfl (.inr (show k+w < j.val by omega))]; simp
    · rw [ih i p (by omega) le_rfl (.inr (show k+w < i.val by omega))]; simp

theorem tridiagonal_row (A : Square n) (band : banded A 1) (k : ℕ) (i j : Fin n) (hi : k < i.val) :
    stage A k i j = A i j := by
  induction k with
  | zero => rfl
  | succ k ih =>
    let p : Fin n := ⟨k,by omega⟩
    rw [update A p,trailing_band A 1 band k i p (by omega) le_rfl (.inr hi)]
    simpa using ih (by omega)

theorem tridiagonal_pivot (A : Square n) (band : banded A 1) (j i : Fin n) (succ : i.val=j.val+1) :
    pivot A i=A i i-(A i j)^2/pivot A j := by
  unfold pivot
  rw [succ,update A j,tridiagonal_row A band j.val i i (by omega),
    tridiagonal_row A band j.val i j (by omega),pow_two]
  rfl

/-- Any sequence of sign-resolved interval enclosures satisfying the scalar
Sturm recurrence certifies the count returned from its upper endpoints. -/
theorem tridiagonal_count {H : Square n} (hH : H.IsHermitian) (t : ℝ)
    (band : banded (H-t • 1) 1) (lo hi : Fin n → ℝ)
    (start : ∀ j : Fin n, j.val=0 → H j j-t ∈ Set.Icc (lo j) (hi j))
    (next : ∀ j i : Fin n, i.val=j.val+1 → ∀ p ∈ Set.Icc (lo j) (hi j),
      H i i-t-(H i j)^2/p ∈ Set.Icc (lo i) (hi i))
    (resolved : ∀ j, hi j<0 ∨ 0<lo j) :
    (Finset.univ.filter fun i => hH.eigenvalues i<t).card=(Finset.univ.filter fun i => hi i<0).card := by
  let A := H-t • (1 : Square n)
  have enclosed (i : Fin n) : pivot A i ∈ Set.Icc (lo i) (hi i) := by
    obtain ⟨i,hin⟩ := i
    induction i with
    | zero => simpa [A,pivot,stage] using start ⟨0,hin⟩ rfl
    | succ k ih =>
      let j : Fin n := ⟨k,by omega⟩
      let i : Fin n := ⟨k+1,hin⟩
      have neq : i ≠ j := by intro h; have h' := congrArg Fin.val h; change k+1=k at h'; omega
      rw [tridiagonal_pivot A band j i rfl]
      simpa [A,Matrix.one_apply,neq] using next j i rfl (pivot A j) (ih j.isLt)
  have nz (j : Fin n) : pivot A j ≠ 0 := by
    rcases resolved j with l|r
    · exact ((enclosed j).2.trans_lt l).ne
    · exact (r.trans_le (enclosed j).1).ne'
  rw [exact_count hH t nz]
  apply congrArg Finset.card
  ext j
  simp only [negatives,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · intro neg
    exact (resolved j).resolve_right fun pos => (not_lt_of_ge ((enclosed j).1.trans neg.le)) pos
  · exact fun neg => (enclosed j).2.trans_lt neg

end SpectralMenus.LDL
