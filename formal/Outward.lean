import BasisEnclosure

open Matrix Set
open scoped BigOperators
namespace SpectralMenus.Outward

structure Interval where
  lo : ℝ
  hi : ℝ

def encloses (a : Interval) (x : ℝ) := a.lo ≤ x ∧ x ≤ a.hi

/-- If a finite rounded value is at least as close to the exact value as
each distinct finite neighbour, widening one step in each direction encloses it. -/
theorem adjacent_nearest {x prev rounded next : ℝ} (hp : prev<rounded) (hn : rounded<next)
    (left : |x-rounded|≤|x-prev|) (right : |x-rounded|≤|x-next|) :
    prev≤x ∧ x≤next := by
  constructor
  · by_contra! bad
    rw [abs_of_neg (sub_neg.mpr (bad.trans hp)),abs_of_neg (sub_neg.mpr bad)] at left
    linarith
  · by_contra! bad
    rw [abs_of_pos (sub_pos.mpr (hn.trans bad)),abs_of_pos (sub_pos.mpr bad)] at right
    linarith

def point (x : ℝ) : Interval := ⟨x,x⟩
theorem point_sound (x : ℝ) : encloses (point x) x := ⟨le_rfl,le_rfl⟩

def neg (a : Interval) : Interval := ⟨-a.hi,-a.lo⟩
theorem neg_sound {a : Interval} {x : ℝ} (ha : encloses a x) : encloses (neg a) (-x) :=
  ⟨neg_le_neg ha.2,neg_le_neg ha.1⟩

def sum (w : ℝ → Interval) (a b : Interval) : Interval :=
  ⟨(w (a.lo+b.lo)).lo,(w (a.hi+b.hi)).hi⟩
theorem sum_sound (w : ℝ → Interval) {a b : Interval} {x y : ℝ}
    (ha : encloses a x) (hb : encloses b y)
    (l : encloses (w (a.lo+b.lo)) (a.lo+b.lo))
    (h : encloses (w (a.hi+b.hi)) (a.hi+b.hi)) :
    encloses (sum w a b) (x+y) :=
  ⟨l.1.trans (add_le_add ha.1 hb.1),(add_le_add ha.2 hb.2).trans h.2⟩

def hull (a b : Interval) : Interval := ⟨min a.lo b.lo,max a.hi b.hi⟩

theorem hull_left {a b : Interval} {x : ℝ} (h : encloses a x) : encloses (hull a b) x :=
  ⟨(min_le_left ..).trans h.1,h.2.trans (le_max_left ..)⟩

theorem hull_right {a b : Interval} {x : ℝ} (h : encloses b x) : encloses (hull a b) x :=
  ⟨(min_le_right ..).trans h.1,h.2.trans (le_max_right ..)⟩

theorem product_segment {a m b c : ℝ} {out : Interval} (am : a≤m) (mb : m≤b)
    (l : encloses out (a*c)) (r : encloses out (b*c)) : encloses out (m*c) := by
  rcases le_total 0 c with pos|neg
  · exact ⟨l.1.trans (mul_le_mul_of_nonneg_right am pos),(mul_le_mul_of_nonneg_right mb pos).trans r.2⟩
  · exact ⟨r.1.trans (mul_le_mul_of_nonpos_right mb neg),(mul_le_mul_of_nonpos_right am neg).trans l.2⟩

theorem corners {a b out : Interval} {x y : ℝ} (hx : encloses a x) (hy : encloses b y)
    (ll : encloses out (a.lo*b.lo)) (lh : encloses out (a.lo*b.hi))
    (hl : encloses out (a.hi*b.lo)) (hh : encloses out (a.hi*b.hi)) :
    encloses out (x*y) := by
  apply product_segment hx.1 hx.2
  · rw [mul_comm a.lo y]
    exact product_segment hy.1 hy.2
      (by simpa only [mul_comm b.lo _] using ll) (by simpa only [mul_comm b.hi _] using lh)
  · rw [mul_comm a.hi y]
    exact product_segment hy.1 hy.2
      (by simpa only [mul_comm b.lo _] using hl) (by simpa only [mul_comm b.hi _] using hh)

def product (w : ℝ → Interval) (a b : Interval) :=
  hull (hull (w (a.lo*b.lo)) (w (a.lo*b.hi))) (hull (w (a.hi*b.lo)) (w (a.hi*b.hi)))

theorem product_sound (w : ℝ → Interval) {a b : Interval} {x y : ℝ}
    (ha : encloses a x) (hb : encloses b y)
    (ll : encloses (w (a.lo*b.lo)) (a.lo*b.lo)) (lh : encloses (w (a.lo*b.hi)) (a.lo*b.hi))
    (hl : encloses (w (a.hi*b.lo)) (a.hi*b.lo)) (hh : encloses (w (a.hi*b.hi)) (a.hi*b.hi)) :
    encloses (product w a b) (x*y) :=
  corners ha hb (hull_left (hull_left ll)) (hull_left (hull_right lh))
    (hull_right (hull_left hl)) (hull_right (hull_right hh))

theorem reciprocal {a out : Interval} {x : ℝ} (h : encloses a x)
    (sign : a.hi<0 ∨ 0<a.lo) (l : out.lo ≤ 1/a.hi) (r : 1/a.lo ≤ out.hi) :
    encloses out (1/x) := by
  rcases sign with neg|pos
  · have hx := h.2.trans_lt neg
    exact ⟨l.trans (one_div_le_one_div_of_neg_of_le neg h.2),
      (one_div_le_one_div_of_neg_of_le hx h.1).trans r⟩
  · have hx := pos.trans_le h.1
    have hb := hx.trans_le h.2
    exact ⟨l.trans ((div_le_div_iff₀ hb hx).mpr (by simpa using h.2)),
      ((div_le_div_iff₀ hx pos).mpr (by simpa using h.1)).trans r⟩

theorem abs_bound {a : Interval} {x : ℝ} (h : encloses a x) : |x|≤max |a.lo| |a.hi| := by
  apply abs_le.mpr
  exact ⟨(neg_le_neg (le_max_left ..)).trans ((neg_abs_le a.lo).trans h.1),
    h.2.trans ((le_abs_self _).trans (le_max_right ..))⟩

/-- Every left-to-right accumulation step may receive its own finite endpoint
checks. The result holds at every prefix, including the empty sum. -/
theorem accumulated (f : Nat → ℝ) (out : Nat → Interval) (init : encloses (out 0) 0)
    (next : ∀ k v, encloses (out k) v → encloses (out (k+1)) (v+f k)) (n : Nat) :
    encloses (out n) (∑ i ∈ Finset.range n, f i) := by
  induction n with
  | zero => simpa using init
  | succ k ih => rw [Finset.sum_range_succ]; exact next _ _ ih

theorem dot_enclosure {m n q : Nat} (A : Matrix (Fin m) (Fin n) ℝ)
    (B : Matrix (Fin n) (Fin q) ℝ) (i : Fin m) (j : Fin q)
    (out : Nat → Interval) (init : encloses (out 0) 0)
    (step : ∀ k : Fin n, ∀ v, encloses (out k.val) v →
      encloses (out (k.val+1)) (v+A i k*B k j)) :
    encloses (out n) ((A*B) i j) := by
  let f (k : Nat) := if h : k<n then A i ⟨k,h⟩ * B ⟨k,h⟩ j else 0
  have pref (k : Nat) (hk : k≤n) : encloses (out k) (∑ u ∈ Finset.range k, f u) := by
    induction k with
    | zero => simpa using init
    | succ k ih =>
      rw [Finset.sum_range_succ]
      have lt : k<n := by omega
      simpa only [f,dif_pos lt] using step ⟨k,lt⟩ _ (ih (by omega))
  have eq : (∑ k : Fin n, f k.val)=(A*B) i j := by simp [f,Matrix.mul_apply]
  rw [←eq,Fin.sum_univ_eq_sum_range]
  exact pref _ le_rfl

theorem row_norm {n : Nat} (A : Matrix (Fin n) (Fin n) ℝ)
    (box : Fin n → Fin n → Interval) (bounds : ∀ i j, encloses (box i j) (A i j))
    {r : ℝ} (sum_bound : ∀ i, (∑ j, max |(box i j).lo| |(box i j).hi|)≤r) :
    BasisEnclosure.rowBound A r := fun i =>
  (Finset.sum_le_sum fun j _ => abs_bound (bounds i j)).trans (sum_bound i)

end SpectralMenus.Outward
