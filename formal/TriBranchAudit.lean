import TriObjective

open Matrix
namespace SpectralMenus.TriBranchAudit
open Binary64 SoftwareInterval VerifierMatrices

structure Trace (r : Nat) where
  bands : Array2
  bracket : Fin r → Box
  lowPivot : Fin r → Nat → Box
  highPivot : Fin r → Nat → Box
  result : Box

def negative (n : Nat) (pivot : Nat → Box) :=
  (Finset.univ.filter fun i : Fin n => index (pivot i.val).hi<0).card

/-- Each pivot is checked once, including sign resolution at both ends of the bracket. -/
def pivotOK (n : Nat) (b : Array2) (cut : Nat) (pivot : Nat → Box) : Bool := decide
  (finiteWord cut=true ∧ ∀ i : Fin n,
    finiteWord (pivot i.val).lo=true ∧ finiteWord (pivot i.val).hi=true ∧
    (index (pivot i.val).hi < 0 ∨ 0 < index (pivot i.val).lo) ∧
    (if i.val=0 then WordSturm.shifted (b 0 i.val) cut
     else WordSturm.advance (b 0 i.val) (b 1 (i.val-1)) (pivot (i.val-1)) cut)=some (pivot i.val))

def accepts {r : Nat} (n p d : Nat) (a c : Words2) (t : Trace r) : Bool := decide
  (finiteWord p=true ∧ finiteWord d=true ∧
    (∀ k : Fin 2, ∀ j : Fin (n-k.val), finiteWord (a k j)=true ∧ finiteWord (c k j)=true ∧
      SparseObjective.bandCell p (a k j) (c k j)=some (t.bands k j)) ∧
    (∀ j, pivotOK n t.bands (t.bracket j).lo (t.lowPivot j)=true ∧
      pivotOK n t.bands (t.bracket j).hi (t.highPivot j)=true ∧
      negative n (t.lowPivot j)≤j.val ∧ j.val<negative n (t.highPivot j)) ∧
    SparseBranch.branch .sequential (List.ofFn t.bracket) p d=some t.result)

private theorem count {n cut : Nat} (h : Nat → Nat → ℝ) (b : Array2) (pivot : Nat → Box)
    (inside : ∀ k : Fin 2,∀ j : Fin (n-k.val),Holds (b k j) (h k j))
    (sym : (BandObjective.matrix (n:=n) 1 h).IsHermitian)
    (ok : pivotOK n b cut pivot=true) :
    (Finset.univ.filter fun i => sym.eigenvalues i<value cut).card=negative n pivot := by
  obtain ⟨finite,rows⟩ := of_decide_eq_true ok
  apply WordSturm.count _ sym cut (b 0) (b 1) pivot finite
  · intro i j far
    have ne : i≠j := by rintro rfl; omega
    have zero : BandObjective.matrix 1 h i j=0 := by
      rcases far with lt|lt
      · rw [BandEntries.symmetric,BandEntries.lower_entry _ _ _ _ (by omega),if_neg (by omega)]
      · rw [BandEntries.lower_entry _ _ _ _ (by omega),if_neg (by omega)]
    simp [Matrix.sub_apply,Matrix.smul_apply,Matrix.one_apply,ne,zero]
  · intro i
    simpa [BandEntries.lower_entry _ _ i i le_rfl] using inside 0 ⟨i.val,by simpa using i.isLt⟩
  · intro j i succ
    rw [BandEntries.lower_entry _ _ _ _ (by omega),show i.val-j.val=1 by omega,if_pos le_rfl]
    exact inside 1 ⟨j.val,by have := i.isLt; omega⟩
  · intro i z; simpa only [if_pos z] using (rows i).2.2.2
  · intro j i succ
    simpa only [if_neg (show i.val≠0 by omega),show i.val-1=j.val by omega] using (rows i).2.2.2
  · exact fun i => ⟨(rows i).1,(rows i).2.1,(rows i).2.2.1⟩

/-- Successful replay brackets the exact rank-r minimum of the physical pencil and overhead. -/
theorem sound {n r : Nat} (hr : r≤n) (p d : Nat) (a c : Words2) (t : Trace r)
    (ok : accepts n p d a c t=true) :
    let H := Pencils.pencil (BandObjective.matrix (n:=n) 1 (fun k j => value (a k j)))
      (BandObjective.matrix 1 (fun k j => value (c k j))) (value p)
    (∀ P : ArchiveModel.Preset n r,value t.result.lo≤(H*P.val).trace+value p*value d) ∧
    (∃ P : ArchiveModel.Preset n r,(H*P.val).trace+value p*value d≤value t.result.hi) := by
  obtain ⟨hp,hd,cells,brackets,ret⟩ := of_decide_eq_true ok
  let h := fun k j => value p*value (c k j)-value (a k j)
  have inside (k : Fin 2) (j : Fin (n-k.val)) : Holds (t.bands k j) (h k j) :=
    SparseObjective.bandCell_ok hp (cells k j).1 (cells k j).2.1 (cells k j).2.2
  have sym : (BandObjective.matrix (n:=n) 1 h).IsHermitian := by
    ext i j
    exact BandEntries.symmetric 1 h j i
  dsimp only
  rw [←SparseObjective.pencil]
  apply SparseBranch.minimum hr sym t.bracket p d .sequential _ _ _ hp hd ret
  · exact fun j => ⟨(of_decide_eq_true (brackets j).1).1,(of_decide_eq_true (brackets j).2.1).1⟩
  · intro j; rw [count h _ _ inside sym (brackets j).1]; exact (brackets j).2.2.1
  · intro j; rw [count h _ _ inside sym (brackets j).2.1]; exact (brackets j).2.2.2

end SpectralMenus.TriBranchAudit
