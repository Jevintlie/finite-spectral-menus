import GramProjector

namespace SpectralMenus.Timing

abbrev SampleRatio := Nat × Nat
def middle (a b c : Nat) := max (min a b) (min (max a b) c)
def ratio (a b c d e f : Nat) : SampleRatio := (middle a b c,middle d e f)
def atMost (x y : SampleRatio) : Bool := decide (x.1*y.2 ≤ y.1*x.2)
def insertRatio (x : SampleRatio) : List SampleRatio → List SampleRatio
  | [] => [x]
  | y::ys => if atMost x y then x::y::ys else y::insertRatio x ys
def ordered (xs : List SampleRatio) := xs.foldr insertRatio []
def average (x y : SampleRatio) : SampleRatio := (x.1*y.2+y.1*x.2,2*x.2*y.2)
def median (xs : List SampleRatio) : SampleRatio :=
  let ys := ordered xs
  average (ys.getD ((ys.length-1)/2) (0,1)) (ys.getD (ys.length/2) (0,1))
def rounds (x : SampleRatio) (t : Nat) : Bool :=
  decide (2*t*x.2 < 2000*x.1+x.2 ∧ 2000*x.1 < (2*t+1)*x.2)

noncomputable def value (x : SampleRatio) : ℝ := (x.1:ℝ)/x.2

theorem atMost_iff (x y : SampleRatio) (hx : 0<x.2) (hy : 0<y.2) :
    atMost x y=true ↔ value x≤value y := by
  simp only [atMost,decide_eq_true_eq,value]
  rw [div_le_div_iff₀ (by exact_mod_cast hx) (by exact_mod_cast hy)]
  exact_mod_cast Iff.rfl

theorem insert_perm (x : SampleRatio) (xs : List SampleRatio) :
    (insertRatio x xs).Perm (x::xs) := by
  induction xs with
  | nil => exact .refl _
  | cons y ys ih =>
    simp only [insertRatio]
    split
    · exact .refl _
    · exact (ih.cons y).trans (.swap x y ys)

theorem ordered_perm (xs : List SampleRatio) : (ordered xs).Perm xs := by
  induction xs with
  | nil => exact .refl _
  | cons x xs ih => exact (insert_perm x _).trans (ih.cons _)

theorem insert_sorted (x : SampleRatio) (xs : List SampleRatio) (hx : 0<x.2)
    (pos : ∀ z ∈ xs, 0<z.2) (sort : xs.Pairwise (fun u v => value u≤value v)) :
    (insertRatio x xs).Pairwise (fun u v => value u≤value v) := by
  induction xs with
  | nil => simp [insertRatio]
  | cons y ys ih =>
    have hy := pos y (.head _)
    obtain ⟨least,tail⟩ := List.pairwise_cons.mp sort
    simp only [insertRatio]
    split
    next h =>
      have xy := (atMost_iff _ _ hx hy).mp h
      apply List.pairwise_cons.mpr
      refine ⟨?_,sort⟩
      intro z hz
      rcases List.mem_cons.mp hz with rfl|hm
      · exact xy
      · exact xy.trans (least _ hm)
    next h =>
      have yx : value y ≤ value x := le_of_not_ge fun eq => h ((atMost_iff _ _ hx hy).mpr eq)
      apply List.pairwise_cons.mpr
      refine ⟨?_,ih (fun z hz => pos z (.tail _ hz)) tail⟩
      intro z hz
      rcases List.mem_cons.mp ((insert_perm x ys).mem_iff.mp hz) with rfl|hm
      · exact yx
      · exact least _ hm

theorem ordered_sorted (xs : List SampleRatio) (pos : ∀ z ∈ xs, 0<z.2) :
    (ordered xs).Pairwise (fun u v => value u≤value v) := by
  induction xs with
  | nil => exact .nil
  | cons x xs ih =>
    have tail (z) (hz : z∈xs) := pos z (.tail _ hz)
    exact insert_sorted x _ (pos x (.head _))
      (fun z hz => tail z ((ordered_perm xs).mem_iff.mp hz)) (ih tail)

theorem value_average (x y : SampleRatio) (hx : 0<x.2) (hy : 0<y.2) :
    value (average x y)=(value x+value y)/2 := by
  simp only [value,average,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat]
  have a : (x.2:ℝ) ≠ 0 := by exact_mod_cast hx.ne'
  have b : (y.2:ℝ) ≠ 0 := by exact_mod_cast hy.ne'
  field_simp [a,b] <;> ring <;> simp

theorem rounds_iff (x : SampleRatio) (t : Nat) (hx : 0<x.2) :
    rounds x t=true ↔ |1000*value x-t| < 1/2 := by
  simp only [rounds,decide_eq_true_eq,abs_lt,value]
  have pos : (0:ℝ)<x.2 := by exact_mod_cast hx
  have eq : (1000:ℝ)*(x.1/x.2)-t=(1000*x.1-t*x.2)/x.2 := by field_simp; ring
  rw [eq,lt_div_iff₀ pos,div_lt_iff₀ pos]
  constructor
  · rintro ⟨a,b⟩
    have ha : (2:ℝ)*t*x.2<2000*x.1+x.2 := by exact_mod_cast a
    have hb : (2000:ℝ)*x.1<(2*t+1)*x.2 := by exact_mod_cast b
    constructor <;> linarith
  · rintro ⟨a,b⟩
    constructor
    · exact_mod_cast (show (2:ℝ)*t*x.2<2000*x.1+x.2 by linarith)
    · exact_mod_cast (show (2000:ℝ)*x.1<(2*t+1)*x.2 by linarith)

end SpectralMenus.Timing
