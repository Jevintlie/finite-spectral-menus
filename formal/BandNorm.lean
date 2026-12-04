import BandEntries

open Matrix
namespace SpectralMenus.BandNorm
open Binary64 SoftwareInterval SoftwareRowNorm

noncomputable def mass (n a k : Nat) (h : Nat → Nat → ℝ) :=
  (if k≤a then |h k (a-k)| else 0)+
  (if k=0 then 0 else if a+k<n then |h k a| else 0)

theorem incoming {n : Nat} (a : Fin n) (k : Nat) (h : Nat → Nat → ℝ) :
    (∑ b : Fin n,if a.val=b.val+k then |h k b.val| else 0)=
    if k≤a.val then |h k (a.val-k)| else 0 := by
  by_cases yes : k≤a.val
  · let b : Fin n := ⟨a.val-k,by have := a.isLt; omega⟩
    rw [if_pos yes,Finset.sum_eq_single b]
    · simp [b,Nat.sub_add_cancel yes]
    · intro l _ ne; rw [if_neg (by intro eq; exact ne (Fin.ext (by dsimp [b]; omega)))]
    · simp
  · rw [if_neg yes]; exact Finset.sum_eq_zero fun _ _ => if_neg (by omega)

theorem outgoing {n : Nat} (a : Fin n) (k : Nat) (h : Nat → Nat → ℝ) :
    (∑ b : Fin n,if b.val=a.val+k then |h k a.val| else 0)=
    if a.val+k<n then |h k a.val| else 0 := by
  by_cases yes : a.val+k<n
  · let b : Fin n := ⟨a.val+k,yes⟩
    rw [if_pos yes,Finset.sum_eq_single b]
    · simp [b]
    · intro l _ ne; exact if_neg fun eq => ne (Fin.ext eq)
    · simp
  · rw [if_neg yes]; exact Finset.sum_eq_zero fun b _ => if_neg (by have := b.isLt; omega)

theorem layer_le {n : Nat} (a : Fin n) (k : Nat) (h : Nat → Nat → ℝ) :
    (∑ b : Fin n, |∑ j : Fin (n-k),BandObjective.diagonalPair k j (h k j.val) a b|)≤mass n a.val k h := by
  simp only [BandEntries.layer]
  apply (Finset.sum_le_sum fun b _ => abs_add_le _ _).trans
  rw [Finset.sum_add_distrib]
  have absif (c : Prop) [Decidable c] (x : ℝ) : |if c then x else 0|=if c then |x| else 0 := by
    by_cases t : c <;> simp [t]
  by_cases z : k=0
  · simp only [z,if_true,abs_zero,Finset.sum_const_zero,add_zero,absif,incoming,mass]
    simpa using (incoming a 0 h).le
  · simp only [if_neg z,absif,incoming,outgoing,mass,le_refl]

theorem mass_bound {n : Nat} (w : Nat) (h : Nat → Nat → ℝ) (a : Fin n) :
    (∑ b,|BandObjective.matrix w h a b|)≤∑ k∈Finset.range (w+1),mass n a.val k h := by
  simp only [BandObjective.matrix,Matrix.sum_apply]
  apply (Finset.sum_le_sum fun b _ => Finset.abs_sum_le_sum_abs _ _).trans
  rw [Finset.sum_comm,←Fin.sum_univ_eq_sum_range]
  exact Finset.sum_le_sum fun k _ => layer_le a k h

def addCell (s : Nat) (b : Box) : Option Nat := do
  let x ← absolute b
  addUp s x

theorem addCell_ok {s v : Nat} {b : Box} {x : ℝ} (inside : Holds b x)
    (ok : addCell s b=some v) : value s+|x|≤value v := by
  simp only [addCell,bind,Option.bind_eq_some] at ok
  obtain ⟨u,hu,hv⟩ := ok
  exact (add_le_add_left (absolute_ok inside hu) _).trans (addUp_ok hv)

def addIf (c : Prop) [Decidable c] (s : Nat) (b : Box) :=
  if c then addCell s b else some s

theorem addIf_ok (c : Prop) [Decidable c] {s v : Nat} {b : Box} {x : ℝ}
    (hb : c → Holds b x) (ok : addIf c s b=some v) :
    value s+(if c then |x| else 0)≤value v := by
  by_cases yes : c
  · rw [if_pos yes]; exact addCell_ok (hb yes) (by simpa [addIf,yes] using ok)
  · simp [addIf,yes] at ok; subst v; simp [yes]

/-- In one row the first slice adds the entry to its right, and the
second slice adds the entry to its left, both towards positive infinity. -/
def row (n a : Nat) (b : Nat → Nat → Box) : Nat → Option Nat
  | 0 => absolute (b 0 a)
  | k+1 => do
    let prev ← row n a b k
    let s ← addIf (a+(k+1)<n) prev (b (k+1) a)
    addIf (k+1≤a) s (b (k+1) (a-(k+1)))

theorem row_ok {n : Nat} (a : Fin n) (w : Nat) (h : Nat → Nat → ℝ) (b : Nat → Nat → Box)
    (en : ∀ k≤w,∀ j,j+k<n → Holds (b k j) (h k j)) {out : Nat}
    (ok : row n a.val b w=some out) : (∑ k∈Finset.range (w+1),mass n a.val k h)≤value out := by
  induction w generalizing out with
  | zero =>
    simpa [mass] using absolute_ok (en 0 le_rfl a.val (by simpa using a.isLt)) ok
  | succ k ih =>
    simp only [row,bind,Option.bind_eq_some] at ok
    obtain ⟨prev,hp,s,hs,done⟩ := ok
    have before := ih (fun l hl => en l (by omega)) hp
    rw [Finset.sum_range_succ]
    have right : value prev+(if a.val+(k+1)<n then |h (k+1) a.val| else 0)≤value s := by
      exact addIf_ok _ (fun t => en _ le_rfl _ t) hs
    have left : value s+(if k+1≤a.val then |h (k+1) (a.val-(k+1))| else 0)≤value out := by
      exact addIf_ok _ (fun t => en _ le_rfl _ (by have := a.isLt; omega)) done
    simp only [mass,Nat.succ_ne_zero,if_false] at *
    linarith

theorem norm_ok {n : Nat} (w : Nat) (h : Nat → Nat → ℝ) (b : Nat → Nat → Box)
    (en : ∀ k≤w,∀ j,j+k<n → Holds (b k j) (h k j)) {v : Nat}
    (ok : maximum (fun a => row n a b w) n=some v) :
    BasisEnclosure.rowBound (BandObjective.matrix (n:=n) w h) (value v) := by
  intro a
  obtain ⟨out,hr,m⟩ := maximum_ok _ ok a.val a.isLt
  exact (mass_bound w h a).trans ((row_ok a w h b en hr).trans m)

end SpectralMenus.BandNorm
