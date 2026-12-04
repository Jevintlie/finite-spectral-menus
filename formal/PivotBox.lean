import SturmCheck

open Matrix Set
namespace SpectralMenus.PivotBox
open SturmCheck

structure Box where
  lo : Int
  hi : Int
  count : Nat
  deriving Inhabited

def resolved (q : Box) := q.lo ≤ q.hi ∧ (q.hi<0 ∨ 0<q.lo)
instance (q : Box) : Decidable (resolved q) := inferInstanceAs (Decidable (_ ∧ (_ ∨ _)))

def signCount (q : Box) : Nat := if q.hi<0 then 1 else 0

def initial (r : Row) (q : Box) := q.lo ≤ r.1 ∧ r.1 ≤ q.hi ∧ q.count=signCount q
instance (r : Row) (q : Box) : Decidable (initial r q) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Cross multiplication verifies both endpoints, using the sign of each
denominator. Between them the scalar pivot update is increasing. -/
def step (r : Row) (q u : Box) : Prop :=
  (if q.lo>0 then r.2^2 ≤ (r.1-u.lo)*q.lo else (r.1-u.lo)*q.lo ≤ r.2^2) ∧
  (if q.hi>0 then (r.1-u.hi)*q.hi ≤ r.2^2 else r.2^2 ≤ (r.1-u.hi)*q.hi) ∧
  u.count=q.count+signCount u
instance (r : Row) (q u : Box) : Decidable (step r q u) := by unfold step; infer_instance

theorem step_contains (r : Row) (q u : Box) (valid : resolved q) (h : step r q u)
    {v : ℝ} (hv : v ∈ Icc (q.lo:ℝ) q.hi) :
    (r.1:ℝ)-(r.2:ℝ)^2/v ∈ Icc (u.lo:ℝ) u.hi := by
  obtain ⟨l,b,_⟩ := h
  have elo : (u.lo:ℝ) ≤ r.1-(r.2:ℝ)^2/q.lo := by
    by_cases pos : 0<q.lo
    · rw [if_pos pos] at l
      have a := (div_le_iff₀ (show 0<(q.lo:ℝ) by exact_mod_cast pos)).mpr
        (show (r.2:ℝ)^2 ≤ (r.1-u.lo)*(q.lo:ℝ) by exact_mod_cast l)
      linarith
    · rw [if_neg pos] at l
      have neg : q.lo<0 := valid.2.elim (fun h => valid.1.trans_lt h) (fun h => (pos h).elim)
      have a := (div_le_iff_of_neg (show (q.lo:ℝ)<0 by exact_mod_cast neg)).mpr
        (show (r.1-u.lo:ℝ)*(q.lo:ℝ) ≤ (r.2:ℝ)^2 by exact_mod_cast l)
      linarith
  have ehi : (r.1:ℝ)-(r.2:ℝ)^2/q.hi ≤ u.hi := by
    by_cases pos : 0<q.hi
    · rw [if_pos pos] at b
      have a := (le_div_iff₀ (show 0<(q.hi:ℝ) by exact_mod_cast pos)).mpr
        (show (r.1-u.hi:ℝ)*(q.hi:ℝ) ≤ (r.2:ℝ)^2 by exact_mod_cast b)
      linarith
    · rw [if_neg pos] at b
      have neg : q.hi<0 := valid.2.elim id (fun h => (pos (h.trans_le valid.1)).elim)
      have a := (le_div_iff_of_neg (show (q.hi:ℝ)<0 by exact_mod_cast neg)).mpr
        (show (r.2:ℝ)^2 ≤ (r.1-u.hi)*(q.hi:ℝ) by exact_mod_cast b)
      linarith
  have mono {a b : ℝ} (le : a≤b) (same : 0<a*b) : (r.2:ℝ)^2/b ≤ (r.2:ℝ)^2/a := by
    have na := left_ne_zero_of_mul same.ne'
    have nb := right_ne_zero_of_mul same.ne'
    apply (mul_le_mul_iff_of_pos_right same).mp
    calc
      _ = (r.2:ℝ)^2*a := by field_simp; ring
      _ ≤ (r.2:ℝ)^2*b := mul_le_mul_of_nonneg_left le (sq_nonneg _)
      _ = _ := by field_simp; ring
  have prod : 0<(q.lo:ℝ)*v ∧ 0<v*(q.hi:ℝ) := by
    rcases valid.2 with neg|pos
    · have h : (q.hi:ℝ)<0 := by exact_mod_cast neg
      exact ⟨mul_pos_of_neg_of_neg (hv.1.trans_lt (hv.2.trans_lt h)) (hv.2.trans_lt h),
        mul_pos_of_neg_of_neg (hv.2.trans_lt h) h⟩
    · have h : 0<(q.lo:ℝ) := by exact_mod_cast pos
      exact ⟨mul_pos h (h.trans_le hv.1),mul_pos (h.trans_le hv.1) ((h.trans_le hv.1).trans_le hv.2)⟩
  exact ⟨elo.trans (sub_le_sub_left (mono hv.1 prod.1) _),(sub_le_sub_left (mono hv.2 prod.2) _).trans ehi⟩

def checkAt (rows : Nat → Row) (boxes : Nat → Box) (i : Nat) : Bool :=
  decide (resolved (boxes i)) && (if i=0 then decide (initial (rows i) (boxes i))
    else decide (step (rows i) (boxes (i-1)) (boxes i)))

def testBlock (f : Nat → Bool) (start : Nat) : Nat → Bool
  | 0 => f start
  | k+1 => testBlock f start k && testBlock f (start+2^k) k

theorem block_sound (f : Nat → Bool) (start depth : Nat) (ok : testBlock f start depth=true) :
    ∀ i, start ≤ i → i < start+2^depth → f i=true := by
  induction depth generalizing start with
  | zero => intro i h u; have eq : i=start := by simp at u; omega
            exact eq ▸ ok
  | succ k ih =>
    obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp ok
    intro i h u
    by_cases low : i<start+2^k
    · exact ih start a i h low
    · apply ih _ b i (by omega)
      rw [pow_succ] at u; omega

theorem count {n : Nat} {H : LDL.Square n} (hH : H.IsHermitian) (t scale : ℝ)
    (pos : 0<scale) (rows : Nat → Row) (boxes : Nat → Box)
    (diag : ∀ i : Fin n, ((rows i.val).1:ℝ)=(H i i-t)*scale)
    (edge : ∀ j i : Fin n, i.val=j.val+1 → ((rows i.val).2:ℝ)=H i j*scale)
    (band : LDL.banded (H-t • 1) 1) (ok : ∀ i<n, checkAt rows boxes i=true) (hn : 0<n) :
    (Finset.univ.filter fun i => hH.eigenvalues i<t).card=(boxes (n-1)).count := by
  have good (i : Fin n) : resolved (boxes i.val) := of_decide_eq_true (Bool.and_eq_true_iff.mp (ok i i.isLt)).1
  have first (i : Fin n) (zero : i.val=0) : initial (rows i.val) (boxes i.val) := by
    have h := (Bool.and_eq_true_iff.mp (ok i i.isLt)).2; simpa [zero] using h
  have next (j i : Fin n) (succ : i.val=j.val+1) : step (rows i.val) (boxes j.val) (boxes i.val) := by
    have h := (Bool.and_eq_true_iff.mp (ok i i.isLt)).2; simpa [succ] using h
  let lo (i : Fin n) := ((boxes i.val).lo:ℝ)/scale
  let hi (i : Fin n) := ((boxes i.val).hi:ℝ)/scale
  have eq := LDL.tridiagonal_count hH t band lo hi (by
    intro i z; obtain ⟨a,b,_⟩ := first i z
    exact ⟨(div_le_iff₀ pos).mpr ((by exact_mod_cast a : ((boxes i.val).lo:ℝ) ≤ (rows i.val).1).trans_eq (diag i)),
      (le_div_iff₀ pos).mpr ((diag i).symm.le.trans (by exact_mod_cast b))⟩) (by
    intro j i succ p hp
    have cell := step_contains _ _ _ (good j) (next j i succ)
      (v:=p*scale) ⟨(div_le_iff₀ pos).mp hp.1,(le_div_iff₀ pos).mp hp.2⟩
    rw [diag i,edge j i succ] at cell
    have id : (H i i-t)*scale-(H i j*scale)^2/(p*scale)=(H i i-t-(H i j)^2/p)*scale := by
      by_cases z : p=0
      · simp [z]
      · field_simp [z,pos.ne']; ring
    rw [id] at cell
    exact ⟨(div_le_iff₀ pos).mpr cell.1,(le_div_iff₀ pos).mpr cell.2⟩) (by
    intro i
    rcases (good i).2 with h|h
    · exact Or.inl (div_neg_of_neg_of_pos (by exact_mod_cast h) pos)
    · exact Or.inr (div_pos (by exact_mod_cast h) pos))
  rw [eq]
  let upto (k : Nat) := Finset.univ.filter fun i : Fin n => i.val<k ∧ hi i<0
  have pred (i : Fin n) : hi i<0 ↔ (boxes i.val).hi<0 := by
    change _/scale<0 ↔ _
    rw [div_neg_iff]; simp [pos,not_lt.mpr pos.le]
  have totals (k : Nat) (hk : k<n) : (upto (k+1)).card=(boxes k).count := by
    induction k with
    | zero =>
      let j : Fin n := ⟨0,hk⟩
      have h := (first j rfl).2.2
      by_cases neg : hi j<0
      · have e : upto 1={j} := by
          ext i
          simp [upto]
          constructor
          · intro h; exact Fin.ext h.1
          · rintro rfl; exact ⟨rfl,neg⟩
        rw [e]; simpa [signCount,(pred j).mp neg,j] using h.symm
      · have e : upto 1=∅ := by
          apply Finset.eq_empty_iff_forall_not_mem.mpr; intro i mem
          obtain ⟨lt,neg'⟩ := (Finset.mem_filter.mp mem).2
          exact neg ((show i=j from Fin.ext (by change i.val=0; omega)) ▸ neg')
        have nz : ¬ (boxes 0).hi<0 := fun z => neg ((pred j).mpr z)
        rw [e]; simpa [signCount,nz,j] using h.symm
    | succ k ih =>
      let j : Fin n := ⟨k+1,hk⟩
      have h := (next (⟨k,by omega⟩ : Fin n) j rfl).2.2
      have prev := ih (by omega)
      have none : j ∉ upto (k+1) := by simp [upto,j]
      by_cases neg : hi j<0
      · have e : upto (k+1+1)=insert j (upto (k+1)) := by
          ext i; simp [upto]; constructor
          · rintro ⟨lt,sg⟩
            by_cases eq : i.val=k+1
            · exact Or.inl (Fin.ext eq)
            · exact Or.inr ⟨by omega,sg⟩
          · rintro (rfl|⟨lt,sg⟩)
            · exact ⟨by simp [j],neg⟩
            · exact ⟨by omega,sg⟩
        rw [e,Finset.card_insert_of_not_mem none,prev]
        simpa [signCount,(pred j).mp neg,j] using h.symm
      · have e : upto (k+1+1)=upto (k+1) := by
          ext i
          simp only [upto,Finset.mem_filter,Finset.mem_univ,true_and]
          constructor
          · rintro ⟨lt,sg⟩
            have neq : i.val ≠ k+1 := fun eq => neg ((show i=j from Fin.ext eq) ▸ sg)
            exact ⟨by omega,sg⟩
          · rintro ⟨lt,sg⟩; exact ⟨by omega,sg⟩
        have nz : ¬ (boxes (k+1)).hi<0 := fun z => neg ((pred j).mpr z)
        rw [e,prev]; simpa [signCount,nz,j] using h.symm
  have e : upto (n-1+1)=Finset.univ.filter (fun i : Fin n => hi i<0) := by
    ext i; simp [upto,show n-1+1=n by omega]
  exact e ▸ totals (n-1) (by omega)

def rowAt (a c : Nat → Row) (aMul cMul shift : Int) (i : Nat) : Row :=
  (cMul*(c i).1-aMul*(a i).1-shift,cMul*(c i).2-aMul*(a i).2)

theorem pencil_count {n : Nat} (a c : Nat → Row) (boxes : Nat → Box)
    (base aMul cMul shift : Int) (basePos : 0<base) (mulPos : 0<aMul) (hn : 0<n)
    (ok : ∀ i<n, checkAt (rowAt a c aMul cMul shift) boxes i=true) :
    let price := (cMul:ℝ)/aMul
    let threshold := (shift:ℝ)/((base:ℝ)*aMul)
    let h := Pencils.symmetric_pencil (matrix_symmetric (fun i : Fin n => a i.val) base)
      (matrix_symmetric (fun i : Fin n => c i.val) base) price
    (Finset.univ.filter fun i => h.eigenvalues i<threshold).card=(boxes (n-1)).count := by
  have hb : (0:ℝ)<base := by exact_mod_cast basePos
  have hm : (0:ℝ)<aMul := by exact_mod_cast mulPos
  apply count _ _ _ (mul_pos hb hm) _ _ _ _ _ ok hn
  · intro i; simp [rowAt,Pencils.pencil,matrix]; field_simp; ring
  · intro j i succ
    have ne : i ≠ j := by intro eq; subst i; omega
    simp [rowAt,Pencils.pencil,matrix,ne,succ]
    field_simp; ring
  · intro i j off
    have ne : i ≠ j := by intro eq; subst j; omega
    have a : i.val ≠ j.val+1 := by omega
    have b : j.val ≠ i.val+1 := by omega
    simp [Pencils.pencil,matrix,Matrix.one_apply,ne,a,b]

/-- Index a power-of-two table by successive low bits of its row number. -/
inductive Table (α : Type) where
  | leaf (value : α)
  | fork (even odd : Table α)

def Table.get {α : Type} : Table α → Nat → α
  | .leaf x, _ => x
  | .fork x y, i => if i%2=0 then x.get (i/2) else y.get (i/2)

end SpectralMenus.PivotBox
