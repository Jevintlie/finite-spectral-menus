import BandCheck
import PivotBox

open Matrix
namespace SpectralMenus.PackedBand
open BandCheck LDL Outward

abbrev Entries := Nat → Nat → Int
abbrev Store := Nat → Nat → Nat → Bounds

/-- Lower-band coordinates are the larger row index and its distance from
the smaller one. Entries outside the half-bandwidth are exactly zero. -/
noncomputable def matrix (n w : Nat) (a : Entries) (base : Int) : Square n :=
  fun i j => let row := max i.val j.val; let gap := row-min i.val j.val
    if gap≤w then (a row gap:ℝ)/base else 0

theorem symmetric (n w : Nat) (a : Entries) (base : Int) :
    (matrix n w a base).IsHermitian := by
  have eq : (matrix n w a base)ᵀ=matrix n w a base := by
    ext i j; simp [matrix,max_comm,min_comm]
  simpa [Matrix.IsHermitian] using eq

/-- The first possible update of a lower-triangle entry in row i occurs
at pivot i-w. Earlier stages use its initial value. -/
def cell (store : Store) (w k i j : Nat) := store i (i-j) (k-(i-w))

def initialCheck (a c : Entries) (store : Store) (am cm shift : Int)
    (i gap : Nat) : Bool :=
  let v := cm*c i gap-am*a i gap-(if gap=0 then shift else 0)
  let b := store i gap 0
  decide (b.lo≤v ∧ v≤b.hi)

def updateCheck (store : Store) (w k i j : Nat) :=
  accepted (cell store w k i j) (cell store w k i k) (cell store w k j k)
    (cell store w k k k) (cell store w (k+1) i j)

def countNeg (store : Store) (w : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => countNeg store w n + (if (cell store w n n n).hi<0 then 1 else 0)

theorem count_eq (store : Store) (w n : Nat) : countNeg store w n =
    (Finset.univ.filter fun k : Fin n => (cell store w k.val k.val k.val).hi<0).card := by
  let f (i : Nat) : Nat := if (cell store w i i i).hi<0 then 1 else 0
  have eq (m : Nat) : countNeg store w m=∑ i ∈ Finset.range m, f i := by
    induction m with
    | zero => simp [countNeg]
    | succ m ih => rw [countNeg,Finset.sum_range_succ,ih]
  rw [eq,←Fin.sum_univ_eq_sum_range]
  simp [f,Finset.sum_boole]

theorem pencil_count {n w : Nat} (a c : Entries) (store : Store) (base am cm shift : Int)
    (hb : 0<base) (hm : 0<am)
    (first : ∀ i<n, ∀ gap≤min i w, initialCheck a c store am cm shift i gap=true)
    (steps : ∀ k i j : Fin n, k.val<j.val → j.val ≤ i.val → i.val≤k.val+w →
      updateCheck store w k.val i.val j.val=true)
    (sign : ∀ k<n, away (cell store w k k k)) :
    let p := (cm:ℝ)/am
    let h := Pencils.symmetric_pencil (symmetric n w a base) (symmetric n w c base) p
    (Finset.univ.filter fun i => h.eigenvalues i<(shift:ℝ)/((base:ℝ)*am)).card=countNeg store w n := by
  have hb' : (0:ℝ)<base := by exact_mod_cast hb
  have hm' : (0:ℝ)<am := by exact_mod_cast hm
  rw [count_eq]
  apply checked_count _ _ _ (mul_pos hb' hm') w _ (fun k i j => cell store w k i.val j.val) _ _ steps
    (fun k => sign k k.isLt)
  · intro i j outside
    have off : w < max i.val j.val-min i.val j.val := by omega
    have ne : i ≠ j := by intro eq; subst j; omega
    simp [Pencils.pencil,matrix,Matrix.one_apply,ne,not_le.mpr off]
  · intro i j ji width
    have chk := of_decide_eq_true (first i i.isLt (i.val-j.val) (by omega))
    let v := cm*c i.val (i.val-j.val)-am*a i.val (i.val-j.val)-(if i.val-j.val=0 then shift else 0)
    have eq : (((Pencils.pencil (matrix n w a base) (matrix n w c base) ((cm:ℝ)/am))-
      ((shift:ℝ)/((base:ℝ)*am)) • 1) i j)*((base:ℝ)*am)=(v:ℝ) := by
      have near : i.val-j.val≤w := by omega
      by_cases same : i=j
      · subst j; simp [v,Pencils.pencil,matrix,Matrix.one_apply]; field_simp; ring
      · have non : i.val-j.val ≠ 0 := by intro z; apply same; apply Fin.ext; omega
        simp [v,Pencils.pencil,matrix,Matrix.one_apply,same,max_eq_left ji,min_eq_right ji,near,non]
        field_simp; ring
    rw [eq]
    simp only [cell,Nat.zero_sub,realBox,encloses]
    exact_mod_cast chk
  · intro k i j _ _ _ far
    simp only [cell,Nat.sub_eq_zero_of_le (show k.val+1 ≤ i.val-w by omega),
      Nat.sub_eq_zero_of_le (show k.val ≤ i.val-w by omega)]

def rowCheck (n w : Nat) (a c : Entries) (store : Store) (am cm shift : Int)
    (k : Nat) : Bool :=
  let p := cell store w k k k
  decide (p.hi<0 ∨ 0<p.lo) &&
  ((List.range (min k w+1)).all (initialCheck a c store am cm shift k) &&
   (List.range (min (n-(k+1)) w)).all (fun di =>
    (List.range (di+1)).all (fun dj => updateCheck store w k (k+1+di) (k+1+dj))))

theorem pencil_count_rows {n w : Nat} (a c : Entries) (store : Store) (base am cm shift : Int)
    (hb : 0<base) (hm : 0<am)
    (ok : ∀ k<n, rowCheck n w a c store am cm shift k=true) :
    let p := (cm:ℝ)/am
    let h := Pencils.symmetric_pencil (symmetric n w a base) (symmetric n w c base) p
    (Finset.univ.filter fun i => h.eigenvalues i<(shift:ℝ)/((base:ℝ)*am)).card=countNeg store w n := by
  have checks (k : Nat) (hk : k<n) := Bool.and_eq_true_iff.mp (ok k hk)
  apply pencil_count a c store base am cm shift hb hm
  · intro k hk gap hg
    exact List.all_eq_true.mp (Bool.and_eq_true_iff.mp (checks k hk).2).1 gap
      (List.mem_range.mpr (by omega))
  · intro k i j kj ji iw
    let di := i.val-(k.val+1)
    let dj := j.val-(k.val+1)
    have hi : k.val+1+di=i.val := by dsimp [di]; omega
    have hj : k.val+1+dj=j.val := by dsimp [dj]; omega
    have outer := List.all_eq_true.mp (Bool.and_eq_true_iff.mp (checks k k.isLt).2).2 di
      (List.mem_range.mpr (by dsimp [di]; omega))
    have inner := List.all_eq_true.mp outer dj (List.mem_range.mpr (by dsimp [di,dj]; omega))
    simpa only [hi,hj] using inner
  · intro k hk; unfold away; exact of_decide_eq_true (checks k hk).1

end SpectralMenus.PackedBand
