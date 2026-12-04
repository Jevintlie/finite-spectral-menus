import Binary64

namespace SpectralMenus.RoundedOps
open Binary64

def scale : Int := 2^1074
def signedTicks : Int → Int
  | .ofNat m => magnitude m
  | .negSucc m => -(magnitude (m+1):Int)

theorem ordered_ticks (i : Int) : ordered i=(signedTicks i:ℝ)/(scale:ℝ) := by
  cases i <;> simp [ordered,signedTicks,scale,neg_div]

structure Ratio where
  num : Int
  den : Int

noncomputable def exactValue (q : Ratio) : ℝ := (q.num:ℝ)/((q.den:ℝ)*scale)

def lowerMid (i den : Int) := (signedTicks (i-1)+signedTicks i)*den
def upperMid (i den : Int) := (signedTicks i+signedTicks (i+1))*den

/-- Check a proposed interior finite binary64 rounding using integers.
Adjacent midpoint ties require an even least-significant bit. -/
def accepts (q : Ratio) (w : Nat) : Bool :=
  let i := index w
  let l := lowerMid i q.den
  let h := upperMid i q.den
  finiteWord w && decide (0<q.den ∧ |i|<(maxMag:Int) ∧
    l≤2*q.num ∧ 2*q.num≤h ∧ ((l=2*q.num ∨ 2*q.num=h) → i%2=0))

theorem midpoints (q : Ratio) (w : Nat) (ok : accepts q w=true) :
    finiteWord w=true ∧ |index w|<(maxMag:Int) ∧
    ordered (index w-1)+value w≤2*exactValue q ∧
    2*exactValue q≤value w+ordered (index w+1) ∧
    ((ordered (index w-1)+value w=2*exactValue q ∨
      2*exactValue q=value w+ordered (index w+1)) → index w%2=0) := by
  obtain ⟨finite,h⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨den,inside,left,right,tie⟩ := of_decide_eq_true h
  have pos : 0<(q.den:ℝ) := by exact_mod_cast den
  have sp : 0<(scale:ℝ) := by norm_num [scale]
  let i := index w
  have low : (ordered (i-1)+value w)*((q.den:ℝ)*scale)=(lowerMid i q.den:ℝ) := by
    rw [←index_value w]
    simp only [i,ordered_ticks,lowerMid,Int.cast_mul,Int.cast_add]; field_simp; ring
  have high : (value w+ordered (i+1))*((q.den:ℝ)*scale)=(upperMid i q.den:ℝ) := by
    rw [←index_value w]
    simp only [i,ordered_ticks,upperMid,Int.cast_mul,Int.cast_add]; field_simp; ring
  have exact : 2*exactValue q*((q.den:ℝ)*scale)=((2*q.num:Int):ℝ) := by
    simp only [exactValue,Int.cast_mul,Int.cast_ofNat]; field_simp
  have p := mul_pos pos sp
  refine ⟨finite,inside,?_,?_,?_⟩
  · apply (mul_le_mul_iff_of_pos_right p).mp
    rw [low,exact]; exact_mod_cast left
  · apply (mul_le_mul_iff_of_pos_right p).mp
    rw [exact,high]; exact_mod_cast right
  · intro h; apply tie
    rcases h with a|b
    · left; have eq := congrArg (·*((q.den:ℝ)*scale)) a
      change _*_=_*_ at eq; rw [low,exact] at eq; exact_mod_cast eq
    · right; have eq := congrArg (·*((q.den:ℝ)*scale)) b
      change _*_=_*_ at eq; rw [exact,high] at eq; exact_mod_cast eq

theorem nearest (q : Ratio) (w : Nat) (ok : accepts q w=true) (j : Int) :
    |exactValue q-value w|≤|exactValue q-ordered j| := by
  obtain ⟨_,_,l,h,_⟩ := midpoints q w ok
  rw [←index_value w] at *
  have mono : StrictMono ordered := strictMono_int_of_lt_succ ordered_succ
  rcases lt_trichotomy j (index w) with less|same|greater
  · have a := mono.monotone (show j ≤ index w-1 by omega)
    have b := mono (show index w-1 < index w by omega)
    rw [abs_of_nonneg (by linarith : 0≤exactValue q-ordered j)]
    apply abs_le.mpr; constructor <;> linarith
  · rw [same]
  · have a := mono.monotone (show index w+1≤j by omega)
    have b := ordered_succ (index w)
    rw [abs_of_nonpos (by linarith : exactValue q-ordered j≤0)]
    apply abs_le.mpr; constructor <;> linarith

inductive Op where | add | sub | mul | div

def ratio (op : Op) (a b : Nat) : Ratio :=
  let x := ticks a
  let y := ticks b
  match op with
  | .add => ⟨x+y,1⟩
  | .sub => ⟨x-y,1⟩
  | .mul => ⟨x*y,scale⟩
  | .div => ⟨x*y*scale,y^2⟩

noncomputable def eval (op : Op) (a b : ℝ) : ℝ := match op with
  | .add => a+b
  | .sub => a-b
  | .mul => a*b
  | .div => a/b

theorem operation_value (op : Op) (a b : Nat) :
    exactValue (ratio op a b)=eval op (value a) (value b) := by
  have sp : (scale:ℝ)≠0 := by norm_num [scale]
  have atom (w : Nat) : value w=(ticks w:ℝ)/(scale:ℝ) := by simp [value,scale]
  rw [atom a,atom b]
  cases op <;> simp only [eval,ratio,exactValue,Int.cast_mul,Int.cast_one,Int.cast_add,Int.cast_sub,
    Int.cast_pow,one_mul] <;> by_cases zero : (ticks b:ℝ)=0
  all_goals try simp [zero]
  all_goals field_simp [sp,zero] <;> ring

/-- This certificate accepts the original finite operand words, the reported
rounded word, and both nextafter results. No rounding hypothesis is needed. -/
theorem word_enclosure (op : Op) {a b w lo hi : Nat}
    (fa : finiteWord a=true) (fb : finiteWord b=true)
    (ok : accepts (ratio op a b) w=true)
    (flo : finiteWord lo=true) (fhi : finiteWord hi=true)
    (prev : index lo=index w-1) (next : index hi=index w+1) :
    decode a=some (value a) ∧ decode b=some (value b) ∧
    decode lo=some (value lo) ∧ decode hi=some (value hi) ∧
    value lo≤eval op (value a) (value b) ∧ eval op (value a) (value b)≤value hi := by
  obtain ⟨finite,inside,_⟩ := midpoints _ _ ok
  have hit := (nearest_enclosure finite inside (fun j _ => nearest _ _ ok j)).2
  rw [←prev,←next,index_value,index_value,operation_value] at hit
  simpa [decode,fa,fb,flo,fhi] using hit

end SpectralMenus.RoundedOps
