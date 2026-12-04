import SoftwareRound

namespace SpectralMenus.SoftwareInterval
open Binary64 RoundedOps SoftwareRound

structure Box where
  lo : Nat
  hi : Nat
  deriving DecidableEq

def Holds (b : Box) (x : ℝ) : Prop :=
  finiteWord b.lo=true ∧ finiteWord b.hi=true ∧ value b.lo≤x ∧ x≤value b.hi

def point (a : Nat) : Box := ⟨a,a⟩
theorem point_ok {a : Nat} (h : finiteWord a=true) : Holds (point a) (value a) :=
  ⟨h,h,le_rfl,le_rfl⟩

def box (l h : Int) : Option Box :=
  if |l|≤(maxMag:Int) ∧ |h|≤(maxMag:Int) then some ⟨word l,word h⟩ else none

theorem box_ok {l h : Int} {b : Box} {x : ℝ} (ok : box l h=some b)
    (lower : ordered l≤x) (upper : x≤ordered h) : Holds b x := by
  unfold box at ok
  split at ok
  · rename_i within
    cases ok
    obtain ⟨lf,li⟩ := encode within.1
    obtain ⟨hf,hi⟩ := encode within.2
    exact ⟨lf,hf,by simpa only [←index_value,li] using lower,by simpa only [←index_value,hi] using upper⟩
  · contradiction

def raw (op : Op) (a b : Nat) := SoftwareRound.round (ratio op a b)

theorem raw_ok {op : Op} {a b w : Nat} (h : raw op a b=some w) :
    ordered (index w-1)≤eval op (value a) (value b) ∧
    eval op (value a) (value b)≤ordered (index w+1) := by
  have ok := round_sound h
  obtain ⟨fin,ins,_,_,_⟩ := midpoints _ _ ok
  simpa only [operation_value] using (nearest_enclosure fin ins (fun j _ => nearest _ _ ok j)).2

def add (a b : Box) : Option Box := do
  let l ← raw .add a.lo b.lo
  let h ← raw .add a.hi b.hi
  box (index l-1) (index h+1)

theorem add_ok {a b c : Box} {x y : ℝ} (ha : Holds a x) (hb : Holds b y)
    (ok : add a b=some c) : Holds c (x+y) := by
  simp only [add,bind,Option.bind_eq_some] at ok
  obtain ⟨l,hl,h,hv,out⟩ := ok
  exact box_ok out ((raw_ok hl).1.trans (add_le_add ha.2.2.1 hb.2.2.1))
    ((add_le_add ha.2.2.2 hb.2.2.2).trans (raw_ok hv).2)

def neg (a : Box) := box (-index a.hi) (-index a.lo)

theorem ordered_neg (i : Int) : ordered (-i)= -ordered i := by
  cases i with
  | ofNat m =>
    cases m with
    | zero => norm_num [ordered,magnitude,units,fracBase]
    | succ m => rw [show -Int.ofNat (m+1)=Int.negSucc m from rfl]; rfl
  | negSucc m =>
    rw [Int.neg_negSucc]; exact (neg_neg _).symm

theorem neg_ok {a b : Box} {x : ℝ} (ha : Holds a x) (ok : neg a=some b) : Holds b (-x) := by
  apply box_ok ok <;> rw [ordered_neg,index_value]
  · exact neg_le_neg ha.2.2.2
  · exact neg_le_neg ha.2.2.1

def sub (a b : Box) := (neg b).bind (add a)
theorem sub_ok {a b c : Box} {x y : ℝ} (ha : Holds a x) (hb : Holds b y)
    (ok : sub a b=some c) : Holds c (x-y) := by
  obtain ⟨_,n,s⟩ := Option.bind_eq_some.mp ok
  exact sub_eq_add_neg x y ▸ add_ok ha (neg_ok hb n) s

/-- The four binary64 products are rounded individually. Widening occurs
after the minimum and maximum are selected, as in the Python verifier. -/
def mul (a b : Box) : Option Box := do
  let ll ← raw .mul a.lo b.lo
  let lh ← raw .mul a.lo b.hi
  let hl ← raw .mul a.hi b.lo
  let hh ← raw .mul a.hi b.hi
  box (min (min (index ll) (index lh)) (min (index hl) (index hh))-1)
      (max (max (index ll) (index lh)) (max (index hl) (index hh))+1)

theorem mul_ok {a b c : Box} {x y : ℝ} (ha : Holds a x) (hb : Holds b y)
    (ok : mul a b=some c) : Holds c (x*y) := by
  simp only [mul,bind,Option.bind_eq_some] at ok
  obtain ⟨u,hu,v,hv,w,hw,z,hz,out⟩ := ok
  let l := min (min (index u) (index v)) (min (index w) (index z))
  let h := max (max (index u) (index v)) (max (index w) (index z))
  let wide : Outward.Interval := ⟨ordered (l-1),ordered (h+1)⟩
  have corner {i j k : Nat} (rawk : raw .mul i j=some k) (kl : l ≤ index k) (kh : index k≤h) :
      Outward.encloses wide (value i*value j) := by
    have mono := (strictMono_int_of_lt_succ ordered_succ).monotone
    exact ⟨(mono (sub_le_sub_right kl 1)).trans (raw_ok rawk).1,
      (raw_ok rawk).2.trans (mono (add_le_add_right kh 1))⟩
  have enclosed := Outward.corners (a:=⟨value a.lo,value a.hi⟩) (b:=⟨value b.lo,value b.hi⟩)
    (out:=wide) ha.2.2 hb.2.2
    (corner hu (by dsimp [l]; omega) (by dsimp [h]; omega))
    (corner hv (by dsimp [l]; omega) (by dsimp [h]; omega))
    (corner hw (by dsimp [l]; omega) (by dsimp [h]; omega))
    (corner hz (by dsimp [l]; omega) (by dsimp [h]; omega))
  exact box_ok out enclosed.1 enclosed.2

def oneWord : Nat := 0x3ff0000000000000
set_option exponentiation.threshold 4096 in
set_option maxRecDepth 16000 in
theorem one_value : value oneWord=1 := by
  have t : ticks oneWord=(2:Int)^1074 := by norm_num [ticks,oneWord,signBit,magnitude,fracBase,units]
  rw [value,t,Int.cast_pow,Int.cast_ofNat]
  exact div_self (by positivity : (2:ℝ)^1074≠0)

def reciprocal (b : Box) : Option Box := do
  if index b.lo≤0 then none else
    let l ← raw .div oneWord b.hi
    let h ← raw .div oneWord b.lo
    box (index l-1) (index h+1)

theorem reciprocal_ok {b c : Box} {y : ℝ} (hb : Holds b y) (ok : reciprocal b=some c) :
    Holds c (1/y) := by
  unfold reciprocal at ok; split at ok
  · contradiction
  · rename_i positive
    have pos : 0<value b.lo := by
      have inc := strictMono_int_of_lt_succ ordered_succ (lt_of_not_ge positive)
      rw [index_value] at inc
      simpa [ordered,magnitude,units,fracBase] using inc
    simp only [bind,Option.bind_eq_some] at ok
    obtain ⟨l,hl,h,hh,out⟩ := ok
    have low := (raw_ok hl).1
    have high := (raw_ok hh).2
    simp only [eval,one_value] at low high
    have enc := Outward.reciprocal (a:=⟨value b.lo,value b.hi⟩)
      (out:=⟨ordered (index l-1),ordered (index h+1)⟩) hb.2.2 (Or.inr pos) low high
    exact box_ok out enc.1 enc.2

def dividePositive (a b : Box) := (reciprocal b).bind (mul a)
theorem divide_ok {a b c : Box} {x y : ℝ} (ha : Holds a x) (hb : Holds b y)
    (ok : dividePositive a b=some c) : Holds c (x/y) := by
  obtain ⟨_,r,m⟩ := Option.bind_eq_some.mp ok
  simpa only [one_div,div_eq_mul_inv,one_mul] using mul_ok ha (reciprocal_ok hb r) m

end SpectralMenus.SoftwareInterval
