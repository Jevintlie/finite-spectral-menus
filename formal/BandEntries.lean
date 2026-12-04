import BandObjective

open Matrix
namespace SpectralMenus.BandEntries
open BandObjective

variable {n : Nat}

theorem forward (k : Nat) (h : Nat → Nat → ℝ) (a b : Fin n) :
    (∑ j : Fin (n-k), stdBasisMatrix (upper k j) (lower k j) (h k j.val) a b)=
      if a.val=b.val+k then h k b.val else 0 := by
  by_cases eq : a.val=b.val+k
  · let j : Fin (n-k) := ⟨b.val,by have := a.isLt; omega⟩
    have hu : upper k j=a := Fin.ext eq.symm
    have hl : lower k j=b := Fin.ext rfl
    rw [if_pos eq,Finset.sum_eq_single j]
    · simp [stdBasisMatrix,hu,hl,j]
    · intro x _ ne
      have hx : lower k x≠b := fun e => ne (Fin.ext (congrArg (fun z : Fin n => z.val) e))
      simp [stdBasisMatrix,hx]
    · simp
  · rw [if_neg eq]
    apply Finset.sum_eq_zero
    intro x _
    have ne : ¬(upper k x=a ∧ lower k x=b) := by
      rintro ⟨rfl,rfl⟩; exact eq rfl
    simp [stdBasisMatrix,ne]

theorem layer (k : Nat) (h : Nat → Nat → ℝ) (a b : Fin n) :
    (∑ j : Fin (n-k),diagonalPair k j (h k j.val) a b)=
      (if a.val=b.val+k then h k b.val else 0)+
      (if k=0 then 0 else if b.val=a.val+k then h k a.val else 0) := by
  by_cases e : k=0
  · simp only [diagonalPair,if_pos e,add_zero,forward]
  · simp only [diagonalPair,if_neg e,Matrix.add_apply,Finset.sum_add_distrib,forward]
    congr 1
    convert forward k h b a using 1
    apply Finset.sum_congr rfl
    intro j _
    simp only [stdBasisMatrix,Matrix.of_apply,and_comm]

theorem symmetric (w : Nat) (h : Nat → Nat → ℝ) (a b : Fin n) :
    matrix w h a b=matrix w h b a := by
  simp only [matrix,Matrix.sum_apply,layer]
  apply Finset.sum_congr rfl
  intro k _
  by_cases z : k.val=0
  · by_cases e : a=b
    · subst b; rfl
    · have ne : a.val≠b.val := fun eq => e (Fin.ext eq)
      simp [z,ne,ne.symm]
  · simp [z,add_comm]

theorem lower_entry (w : Nat) (h : Nat → Nat → ℝ) (a b : Fin n) (le : b.val≤a.val) :
    matrix w h a b=if a.val-b.val≤w then h (a.val-b.val) b.val else 0 := by
  simp only [matrix,Matrix.sum_apply,layer]
  have back (k : Fin (w+1)) : (if k.val=0 then 0 else if b.val=a.val+k.val then h k.val a.val else 0)=0 := by
    by_cases z : k.val=0 <;> simp [z,show k.val≠0 → b.val≠a.val+k.val by omega]
  simp only [back,add_zero]
  by_cases inband : a.val-b.val≤w
  · let k : Fin (w+1) := ⟨a.val-b.val,by omega⟩
    rw [if_pos inband,Finset.sum_eq_single k]
    · simp [k,Nat.add_sub_of_le le]
    · intro l _ ne
      rw [if_neg (by intro e; exact ne (Fin.ext (by dsimp [k]; omega)))]
    · simp
  · rw [if_neg inband]
    apply Finset.sum_eq_zero
    intro k _
    rw [if_neg (by have := k.isLt; omega)]

/-- Identify the reconstructed matrix with the input pencil using exactly
the stored lower triangle, symmetry, and the declared half-bandwidth. -/
theorem reconstruct (H : LDL.Square n) (sym : H.IsHermitian) (w : Nat)
    (band : LDL.banded H w) (h : Nat → Nat → ℝ)
    (entry : ∀ a b : Fin n,b.val≤a.val → a.val-b.val≤w → h (a.val-b.val) b.val=H a b) :
    matrix w h=H := by
  have lo (a b : Fin n) (hb : b.val≤a.val) : matrix w h a b=H a b := by
    rw [lower_entry w h a b hb]
    split_ifs with inside
    · exact entry a b hb inside
    · exact (band a b (Or.inr (by omega))).symm
  ext a b
  rcases le_total b.val a.val with hab|hba
  · exact lo a b hab
  · rw [symmetric,lo b a hba]
    simpa [Matrix.IsHermitian,Matrix.conjTranspose_apply] using congrFun (congrFun sym.eq a) b

end SpectralMenus.BandEntries
