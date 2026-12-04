import WordBand
import SoftwareTree
import VerifierMenu

open Matrix
namespace SpectralMenus.SparseBranch
open Binary64 SoftwareInterval

/-- The tridiagonal verifier folds once from zero; the banded verifier
uses the pairwise reduction with zero padding. -/
inductive Reduction | sequential | pairwise

def sequential : List Box → Box → Option Box
  | [],s => some s
  | x::xs,s => (add s x).bind (sequential xs)

theorem sequential_ok {bs : List Box} {xs : List ℝ} (h : List.Forall₂ Holds bs xs)
    {s out : Box} {v : ℝ} (hs : Holds s v) (ok : sequential bs s=some out) :
    Holds out (v+xs.sum) := by
  induction h generalizing s v with
  | nil => cases ok; simpa using hs
  | cons hx _ ih =>
    obtain ⟨c,hc,done⟩ := Option.bind_eq_some.mp ok
    simpa only [List.sum_cons,add_assoc] using ih (add_ok hs hx hc) done

def reduce (how : Reduction) (bs : List Box) : Option Box :=
  match how with
  | .sequential => sequential bs (point 0)
  | .pairwise => SoftwareTree.treeSum bs

def branch (how : Reduction) (bs : List Box) (price overhead : Nat) : Option Box := do
  let s ← reduce how bs
  let d ← mul (point price) (point overhead)
  add s d

theorem ofFn_holds {r : Nat} (b : Fin r → Box) (x : Fin r → ℝ)
    (h : ∀ j,Holds (b j) (x j)) : List.Forall₂ Holds (List.ofFn b) (List.ofFn x) := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [List.ofFn_succ,List.ofFn_succ]
    exact .cons (h 0) (ih (fun j => b j.succ) (fun j => x j.succ) (fun j => h j.succ))

/-- One finite bracket per requested rank index gives an enclosure of the
real branch minimum, for either implementation of summation. -/
theorem minimum {n r : Nat} (hr : r≤n) {H : LDL.Square n} (hh : H.IsHermitian)
    (b : Fin r → Box) (p d : Nat) (how : Reduction) {out : Box}
    (fin : ∀ j,finiteWord (b j).lo=true ∧ finiteWord (b j).hi=true)
    (low : ∀ j,(Finset.univ.filter fun i => hh.eigenvalues i<value (b j).lo).card≤j.val)
    (high : ∀ j,j.val < (Finset.univ.filter fun i => hh.eigenvalues i<value (b j).hi).card)
    (hp : finiteWord p=true) (hd : finiteWord d=true)
    (ok : branch how (List.ofFn b) p d=some out) :
    (∀ P : ArchiveModel.Preset n r,value out.lo≤(H*P.val).trace+value p*value d) ∧
    (∃ P : ArchiveModel.Preset n r,(H*P.val).trace+value p*value d≤value out.hi) := by
  let x := fun j : Fin r => hh.eigenvalues (Tuple.sort hh.eigenvalues (Fin.castLE hr j))
  have each (j) : Holds (b j) (x j) := by
    have e := Inertia.eigenvalue_bracket hh (Fin.castLE hr j) _ _ (low j) (high j)
    exact ⟨(fin j).1,(fin j).2,e.1,e.2.le⟩
  have xs := ofFn_holds b x each
  simp only [branch,bind,Option.bind_eq_some] at ok
  obtain ⟨total,ht,c,hc,ha⟩ := ok
  have sound : Holds total (List.ofFn x).sum := by
    cases how with
    | sequential => simpa using sequential_ok xs SoftwareMatmul.zero_ok ht
    | pairwise => exact SoftwareTree.tree_ok xs ht
  rw [Fin.sum_ofFn] at sound
  have both := (add_ok sound (mul_ok (point_ok hp) (point_ok hd) hc) ha).2.2
  obtain ⟨lb,P,ub⟩ := VerifierMenu.site_minimum hr hh
  exact ⟨fun Q => both.1.trans (add_le_add_right (lb Q) _),
    P,(add_le_add_right ub _).trans both.2⟩

end SpectralMenus.SparseBranch
