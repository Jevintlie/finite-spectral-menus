import SoftwareMatmul
import BasisEnclosure

open Matrix
namespace SpectralMenus.SoftwareRowNorm
open Binary64 RoundedOps SoftwareRound SoftwareInterval

def encoded (i : Int) : Option Nat :=
  if |i|≤(maxMag:Int) then some (word i) else none

theorem encoded_value {i : Int} {w : Nat} (h : encoded i=some w) : value w=ordered i := by
  unfold encoded at h; split at h
  · rename_i finite; cases h; rw [←index_value,(encode finite).2]
  · contradiction

theorem zero_order : ordered 0=0 := by norm_num [ordered,magnitude,units,fracBase]

theorem ordered_abs (i : Int) : ordered |i|=|ordered i| := by
  have mono := (strictMono_int_of_lt_succ ordered_succ).monotone
  by_cases h : 0 ≤ i
  · rw [abs_of_nonneg h,abs_of_nonneg (zero_order ▸ mono h)]
  · have neg := le_of_not_ge h
    rw [abs_of_nonpos neg,ordered_neg,abs_of_nonpos (zero_order ▸ mono neg)]

def absolute (b : Box) := encoded (max |index b.lo| |index b.hi|)

theorem absolute_ok {b : Box} {x : ℝ} (hb : Holds b x) {w : Nat}
    (h : absolute b=some w) : |x|≤value w := by
  rw [encoded_value h]
  have mono := (strictMono_int_of_lt_succ ordered_succ).monotone
  have lo := mono (le_max_left |index b.lo| |index b.hi|)
  have hi := mono (le_max_right |index b.lo| |index b.hi|)
  rw [ordered_abs,index_value] at lo hi
  exact abs_le.mpr ⟨(neg_le_neg lo).trans ((neg_abs_le _).trans hb.2.2.1),
    hb.2.2.2.trans ((le_abs_self _).trans hi)⟩

def addUp (a b : Nat) : Option Nat := do
  let s ← raw .add a b
  encoded (index s+1)

theorem addUp_ok {a b c : Nat} (h : addUp a b=some c) : value a+value b≤value c := by
  obtain ⟨s,hs,hw⟩ := Option.bind_eq_some.mp h
  rw [encoded_value hw]
  exact (raw_ok hs).2

def row (b : Nat → Box) : Nat → Option Nat
  | 0 => some 0
  | k+1 => do
    let s ← row b k
    let x ← absolute (b k)
    addUp s x

theorem row_ok (b : Nat → Box) (x : Nat → ℝ) {n : Nat} (inside : ∀ j<n, Holds (b j) (x j))
    {w : Nat} (h : row b n=some w) : ∑ j∈Finset.range n, |x j|≤value w := by
  induction n generalizing w with
  | zero =>
    cases h; simp [value,ticks,signBit,fracBase,units,magnitude]
  | succ k ih =>
    simp only [row,bind,Option.bind_eq_some] at h
    obtain ⟨s,hs,t,ht,hw⟩ := h
    rw [Finset.sum_range_succ]
    exact (add_le_add (ih (fun j hj => inside j (by omega)) hs)
      (absolute_ok (inside k (by omega)) ht)).trans (addUp_ok hw)

def maximum (r : Nat → Option Nat) : Nat → Option Nat
  | 0 => none
  | 1 => r 0
  | k+2 => do
    let a ← maximum r (k+1)
    let b ← r (k+1)
    encoded (max (index a) (index b))

theorem maximum_ok (r : Nat → Option Nat) {n w : Nat} (ok : maximum r n=some w) :
    ∀ i<n, ∃ v, r i=some v ∧ value v≤value w := by
  induction n generalizing w with
  | zero => contradiction
  | succ k ih =>
    cases k with
    | zero =>
      intro i hi
      have e : i=0 := by omega
      exact ⟨w,e ▸ ok,le_rfl⟩
    | succ k =>
      simp only [maximum,bind,Option.bind_eq_some] at ok
      obtain ⟨u,hu,v,hv,hw⟩ := ok
      have mono := (strictMono_int_of_lt_succ ordered_succ).monotone
      intro i hi
      rw [encoded_value hw]
      by_cases h : i<k+1
      · obtain ⟨z,hz,le⟩ := ih hu i h
        exact ⟨z,hz,le.trans ((index_value u) ▸ mono (le_max_left _ _))⟩
      · have eq : i=k+1 := by omega
        exact ⟨v,eq ▸ hv,(index_value v) ▸ mono (le_max_right _ _)⟩

def normUpper (n : Nat) (b : Nat → Nat → Box) := maximum (fun i => row (b i) n) n

theorem normUpper_ok {n : Nat} (A : Matrix (Fin n) (Fin n) ℝ) (b : Nat → Nat → Box)
    (inside : ∀ i j, Holds (b i.val j.val) (A i j)) {w : Nat} (ok : normUpper n b=some w) :
    BasisEnclosure.rowBound A (value w) := by
  intro i
  obtain ⟨v,hv,hw⟩ := maximum_ok _ ok i.val i.isLt
  let x (j : Nat) := if h : j<n then A i ⟨j,h⟩ else 0
  have bound := row_ok (b i.val) x (n:=n) (fun j hj => by simpa [x,hj] using inside i ⟨j,hj⟩) hv
  apply le_trans _ hw
  simpa only [←Fin.sum_univ_eq_sum_range,x,dif_pos,Fin.is_lt] using bound

end SpectralMenus.SoftwareRowNorm
