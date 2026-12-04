import SparseBranch
import Mathlib.Data.Matrix.Basis
import Mathlib.Data.List.Forall2

open Matrix
namespace SpectralMenus.BandObjective
open Binary64 SoftwareInterval
set_option maxRecDepth 16000
set_option exponentiation.threshold 2048

variable {n r : Nat}

def lower (k : Nat) (j : Fin (n-k)) : Fin n := ⟨j.val,by have := j.isLt; omega⟩
def upper (k : Nat) (j : Fin (n-k)) : Fin n := ⟨j.val+k,by have := j.isLt; omega⟩

/-- Expand the stored lower band into the symmetric matrix used by the objective. -/
noncomputable def diagonalPair (k : Nat) (j : Fin (n-k)) (h : ℝ) : LDL.Square n :=
  let i := upper k j
  let l := lower k j
  if k=0 then stdBasisMatrix i l h else stdBasisMatrix i l h+stdBasisMatrix l i h

noncomputable def matrix (w : Nat) (h : Nat → Nat → ℝ) : LDL.Square n :=
  ∑ k : Fin (w+1),∑ j : Fin (n-k.val),diagonalPair k.val j (h k.val j.val)

theorem single_trace (U : Matrix (Fin n) (Fin r) ℝ) (i j : Fin n) (h : ℝ) :
    (Uᵀ*stdBasisMatrix i j h*U).trace=∑ c,h*(U i c*U j c) := by
  rw [Matrix.mul_assoc]
  apply Finset.sum_congr rfl
  intro c _
  change (∑ l,U l c*(∑ t,stdBasisMatrix i j h l t*U t c))=_
  have row (l : Fin n) : (∑ t,stdBasisMatrix i j h l t*U t c)=(if i=l then h*U j c else 0) := by
    by_cases e : i=l <;> simp [stdBasisMatrix,e]
  simp only [row,mul_ite,mul_zero,Finset.sum_ite_eq,Finset.mem_univ,if_true]
  ring

theorem pair_trace (U : Matrix (Fin n) (Fin r) ℝ) (k : Nat) (j : Fin (n-k)) (h : ℝ) :
    (Uᵀ*diagonalPair k j h*U).trace=
      ∑ c,(if k=0 then 1 else 2)* (h*(U (upper k j) c*U (lower k j) c)) := by
  by_cases e : k=0
  · simp [diagonalPair,e,single_trace]
  · simp only [diagonalPair,if_neg e,Matrix.mul_add,Matrix.add_mul,Matrix.trace_add,
      single_trace,←Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun _ _ => by ring)

/-- The summation order is bandwidth offset, basis column, then stored
row, exactly the index sets in the banded objective's reduction. -/
theorem trace (U : Matrix (Fin n) (Fin r) ℝ) (w : Nat) (h : Nat → Nat → ℝ) :
    (Uᵀ*matrix (n:=n) w h*U).trace=
    ∑ k : Fin (w+1),∑ c : Fin r,(if k.val=0 then 1 else 2)*
      ∑ j : Fin (n-k.val),h k.val j.val*(U (upper k.val j) c*U (lower k.val j) c) := by
  simp only [matrix,Matrix.mul_sum,Matrix.sum_mul,Matrix.trace_sum,pair_trace,Finset.mul_sum]
  exact Finset.sum_congr rfl (fun _ _ => Finset.sum_comm)

theorem gram_cell (u : Nat → Nat → Nat) (i j : Fin r) (terms : Fin n → Box) (out : Box)
    (finite : ∀ l : Fin n,∀ c : Fin r,finiteWord (u l c)=true)
    (prod : ∀ l : Fin n,mul (point (u l i)) (point (u l j))=some (terms l))
    (ok : SoftwareTree.treeSum (List.ofFn terms)=some out) :
    let U := VerifierMatrices.values n r u
    Holds out ((Uᵀ*U) i j) := by
  have each (l : Fin n) := mul_ok (point_ok (finite l i)) (point_ok (finite l j)) (prod l)
  have s := SoftwareTree.tree_ok (SparseBranch.ofFn_holds _ _ each) ok
  simpa only [Fin.sum_ofFn,Matrix.mul_apply,Matrix.transpose_apply,VerifierMatrices.values] using s

def term (h : Box) (a b : Nat) : Option Box := do
  let u ← mul (point a) (point b)
  mul h u

theorem term_ok {h out : Box} {x : ℝ} {a b : Nat}
    (hh : Holds h x) (ha : finiteWord a=true) (hb : finiteWord b=true)
    (ok : term h a b=some out) : Holds out (x*(value a*value b)) := by
  simp only [term,bind,Option.bind_eq_some] at ok
  obtain ⟨u,hu,done⟩ := ok
  exact mul_ok hh (mul_ok (point_ok ha) (point_ok hb) hu) done

def contribution (k : Nat) (xs : List Box) : Option Box := do
  let s ← SoftwareTree.treeSum xs
  if k=0 then return s else mul (point 4611686018427387904) s

theorem two_ok : Holds (point 4611686018427387904) 2 := by
  have w : ticks 4611686018427387904=2*(2:Int)^1074 := by
    norm_num [ticks,magnitude,signBit,units,fracBase]
  have eq : value 4611686018427387904=2 := by
    rw [value,w,Int.cast_mul,Int.cast_pow,Int.cast_ofNat]
    exact mul_div_cancel_right₀ _ (by positivity)
  rw [←eq]; exact point_ok (by decide)

theorem contribution_ok (k : Nat) {xs : List Box} {vs : List ℝ} {out : Box}
    (h : List.Forall₂ Holds xs vs) (ok : contribution k xs=some out) :
    Holds out ((if k=0 then 1 else 2)*vs.sum) := by
  simp only [contribution,bind,Option.bind_eq_some] at ok
  obtain ⟨s,hs,ok⟩ := ok
  have en := SoftwareTree.tree_ok h hs
  by_cases e : k=0
  · simp [e] at ok; subst out; simpa [e] using en
  · simp only [if_neg e] at ok ⊢
    exact mul_ok two_ok en ok

theorem column_band (u : Nat → Nat → Nat) (h : Nat → Nat → ℝ)
    (boxes : Nat → Nat → Box) (k : Nat) (c : Fin r) (ts : Fin (n-k) → Box) (out : Box)
    (input : ∀ j : Fin (n-k),Holds (boxes k j) (h k j))
    (finite : ∀ i : Fin n,finiteWord (u i c)=true)
    (each : ∀ j : Fin (n-k),term (boxes k j) (u (upper k j) c) (u (lower k j) c)=some (ts j))
    (done : contribution k (List.ofFn ts)=some out) :
    Holds out ((if k=0 then 1 else 2)*∑ j : Fin (n-k),
      h k j*(value (u (upper k j) c)*value (u (lower k j) c))) := by
  have en (j) := term_ok (input j) (finite (upper k j)) (finite (lower k j)) (each j)
  simpa only [Fin.sum_ofFn] using contribution_ok k (SparseBranch.ofFn_holds _ _ en) done

theorem relation {α β : Type*} {R : α → β → Prop} {m : Nat}
    (a : Fin m → α) (b : Fin m → β) (h : ∀ i,R (a i) (b i)) :
    List.Forall₂ R (List.ofFn a) (List.ofFn b) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [List.ofFn_succ,List.ofFn_succ]
    exact .cons (h 0) (ih (fun j => a j.succ) (fun j => b j.succ) (fun j => h j.succ))

theorem accumulated (U : Matrix (Fin n) (Fin r) ℝ) (w : Nat) (h : Nat → Nat → ℝ)
    (parts : Fin (w+1) → Fin r → Box) {out : Box}
    (each : ∀ (k : Fin (w+1)) (c : Fin r), Holds (parts k c) ((if k.val=0 then 1 else 2)*
      ∑ j : Fin (n-k.val),h k.val j.val*(U (upper k.val j) c*U (lower k.val j) c)))
    (ok : SparseBranch.sequential (List.ofFn (fun k => List.ofFn (parts k))).flatten (point 0)=some out) :
    Holds out ((Uᵀ*matrix (n:=n) w h*U).trace) := by
  have blocks := relation _ _ (fun k => SparseBranch.ofFn_holds _ _ (each k))
  have total := SparseBranch.sequential_ok (List.rel_flatten blocks) SoftwareMatmul.zero_ok ok
  rw [trace]
  simpa only [zero_add,List.sum_flatten,List.map_ofFn,Function.comp_def,Fin.sum_ofFn] using total

end SpectralMenus.BandObjective
