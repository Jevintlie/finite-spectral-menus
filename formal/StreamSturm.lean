import PivotBox

namespace SpectralMenus.StreamSturm
open SturmCheck PivotBox
deriving instance DecidableEq for Box

def accept (good : Box → Prop) [DecidablePred good] (q : Box) : Option Box :=
  if good q then some q else none

theorem accept_ok (good : Box → Prop) [DecidablePred good] {q u : Box}
    (h : accept good q=some u) : good u := by
  unfold accept at h
  split at h
  · cases h; assumption
  · contradiction

def initialBox (r : Row) : Option Box :=
  let q : Box := ⟨r.1,r.1,if r.1<0 then 1 else 0⟩
  accept (fun u => resolved u ∧ initial r u) q

/-- Directed integer division follows the monotone pivot update on one side
of zero. The sign and endpoint inequalities are checked at each step. -/
def update (r : Row) (q : Box) : Option Box :=
  let sq := r.2^2
  let l := r.1+(-sq).fdiv q.lo
  let h := r.1-sq.fdiv q.hi
  let u : Box := ⟨l,h,q.count+(if h<0 then 1 else 0)⟩
  accept (fun v => resolved v ∧ step r q v) u

theorem initial_ok {r : Row} {q : Box} (h : initialBox r=some q) : resolved q ∧ initial r q := by
  exact accept_ok (fun u => resolved u ∧ initial r u) h

theorem update_ok {r : Row} {q u : Box} (h : update r q=some u) : resolved u ∧ step r q u := by
  exact accept_ok (fun v => resolved v ∧ step r q v) h

def state (rows : Nat → Row) : Nat → Option Box
  | 0 => initialBox (rows 0)
  | t+1 => (state rows t).bind (update (rows (t+1)))

def advance (rows : Nat → Row) (start : Nat) (q : Box) : Nat → Option Box
  | 0 => some q
  | k+1 => (advance rows start q k).bind (update (rows (start+k+1)))

theorem state_advance (rows : Nat → Row) (start : Nat) (q : Box)
    (h : state rows start=some q) (length : Nat) :
    state rows (start+length)=advance rows start q length := by
  induction length with
  | zero => exact h
  | succ k ih =>
    change (state rows (start+k)).bind (update (rows (start+k+1)))=
      (advance rows start q k).bind (update (rows (start+k+1)))
    rw [ih]

def history (rows : Nat → Row) (t : Nat) : Box := (state rows t).getD default

theorem checked {rows : Nat → Row} {t : Nat} {q : Box} (h : state rows t=some q) :
    history rows t=q ∧ ∀ i≤t, checkAt rows (history rows) i=true := by
  have last : history rows t=q := by simp [history,h]
  refine ⟨last,?_⟩
  induction t generalizing q with
  | zero =>
    intro i hi
    have eq : i=0 := by omega
    subst i; simpa [checkAt,last] using initial_ok h
  | succ k ih =>
    obtain ⟨prev,hp,step⟩ := Option.bind_eq_some.mp h
    have pred : history rows k=prev := by simp [history,hp]
    intro i hi
    by_cases eq : i=k+1
    · subst i; simpa [checkAt,last,pred] using update_ok step
    · exact ih hp pred i (by omega)

theorem pencil_count {n : Nat} (a c : Nat → Row) (base am cm shift : Int)
    (bp : 0<base) (ap : 0<am) (hn : 0<n) {q : Box}
    (checkedLast : state (rowAt a c am cm shift) (n-1)=some q) :
    let p := (cm:ℝ)/am
    let t := (shift:ℝ)/((base:ℝ)*am)
    let h := Pencils.symmetric_pencil (matrix_symmetric (fun i : Fin n => a i.val) base)
      (matrix_symmetric (fun i : Fin n => c i.val) base) p
    (Finset.univ.filter fun i => h.eigenvalues i<t).card=q.count := by
  have ⟨last,valid⟩ := checked checkedLast
  simpa only [last] using PivotBox.pencil_count a c _ base am cm shift bp ap hn
    (fun i hi => valid i (by omega))

end SpectralMenus.StreamSturm
