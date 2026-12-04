import Outward

namespace SpectralMenus.Binary64

/-- Integer units of 2^-1074 for a nonnegative magnitude. -/
def fracBase : Nat := 2^52
def signBit : Nat := 2^63
def maxMag : Nat := 2047*fracBase-1
def units (e f : Nat) : Nat :=
  if e=0 then f else (fracBase+f)*2^(e-1)
def magnitude (m : Nat) := units (m/fracBase) (m%fracBase)
def ticks (w : Nat) : Int :=
  let m : Int := magnitude (w%signBit)
  if w<signBit then m else -m
def finiteWord (w : Nat) : Bool := decide (w < 2*signBit ∧ w%signBit ≤ maxMag)
noncomputable def value (w : Nat) : ℝ := (ticks w:ℝ)/(2:ℝ)^1074
noncomputable def decode (w : Nat) : Option ℝ :=
  if finiteWord w then some (value w) else none

theorem subnormal (f : Nat) : units 0 f=f := by simp [units]

theorem normal (e f : Nat) :
    (units (e+1) f : ℝ)/(2:ℝ)^1074 =
    (1+(f:ℝ)/(2:ℝ)^52)*((2:ℝ)^e/(2:ℝ)^1022) := by
  simp only [units,Nat.succ_ne_zero,if_false,Nat.add_sub_cancel,Nat.cast_mul,
    Nat.cast_add,Nat.cast_pow,Nat.cast_ofNat,fracBase]
  ring

theorem next_fraction (e f : Nat) : units e f < units e (f+1) := by
  cases e with
  | zero => simp [units]
  | succ e =>
    simp only [units,Nat.succ_ne_zero,if_false,Nat.add_sub_cancel]
    exact Nat.mul_lt_mul_of_pos_right (by omega) (by positivity)

theorem next_exponent (e : Nat) : units e (fracBase-1)<units (e+1) 0 := by
  cases e with
  | zero => decide
  | succ e =>
    simp only [units,Nat.succ_ne_zero,if_false,Nat.add_sub_cancel,Nat.add_zero,pow_succ]
    rw [←Nat.mul_assoc, Nat.mul_comm fracBase (2^e),Nat.mul_assoc]
    rw [Nat.mul_comm (fracBase+(fracBase-1)) (2^e)]
    exact Nat.mul_lt_mul_of_pos_left (by decide) (by positivity)

theorem mag_strict : StrictMono magnitude := by
  apply strictMono_nat_of_lt_succ
  intro m
  have pos : 0<fracBase := by decide
  have h := Nat.mod_lt m pos
  have decomp := Nat.mod_add_div m fracBase
  by_cases last : m%fracBase+1=fracBase
  · have repr : m+1=(m/fracBase+1)*fracBase := by nlinarith only [last,decomp]
    have frac : m%fracBase=fracBase-1 := by omega
    unfold magnitude
    rw [repr,Nat.mul_div_cancel _ pos,Nat.mul_mod_left,frac]
    exact next_exponent _
  · have lt : m%fracBase+1<fracBase := by omega
    have repr : m+1=(m%fracBase+1)+fracBase*(m/fracBase) := by omega
    unfold magnitude
    rw [repr,Nat.add_mul_div_left _ _ pos,Nat.div_eq_of_lt lt,Nat.zero_add,
        Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt lt]
    exact next_fraction _ _

/-- Use a signed magnitude index so both representations of zero denote
the same real. Adjacent indices at the origin denote the least subnormals. -/
noncomputable def ordered : Int → ℝ
  | .ofNat m => (magnitude m:ℝ)/(2:ℝ)^1074
  | .negSucc m => -((magnitude (m+1):ℝ)/(2:ℝ)^1074)

theorem ordered_succ (k : Int) : ordered k < ordered (k+1) := by
  cases k with
  | ofNat m =>
    change (magnitude m:ℝ)/_ < (magnitude (m+1):ℝ)/_
    exact div_lt_div_of_pos_right (by exact_mod_cast mag_strict (Nat.lt_succ_self m)) (by positivity)
  | negSucc m =>
    cases m with
    | zero =>
      change -((magnitude 1:ℝ)/(2:ℝ)^1074)<(magnitude 0:ℝ)/(2:ℝ)^1074
      norm_num [magnitude,units,fracBase]
    | succ m =>
      change -((magnitude (m+2):ℝ)/_) < -((magnitude (m+1):ℝ)/_)
      apply neg_lt_neg
      exact div_lt_div_of_pos_right (by exact_mod_cast mag_strict (Nat.lt_succ_self (m+1))) (by positivity)

def index (w : Nat) : Int :=
  if w<signBit then (w%signBit:Nat) else -((w%signBit:Nat):Int)

theorem index_value (w : Nat) : ordered (index w)=value w := by
  unfold index value ticks
  by_cases pos : w<signBit
  · simp only [pos,if_true]
    rfl
  · simp only [pos,if_false,Int.cast_neg,neg_div]
    generalize w%signBit=m
    cases m with
    | zero => norm_num [ordered,magnitude,units,fracBase]
    | succ m => rfl

/-- Every interior finite nearest result has an outward enclosure given
by the immediately adjacent finite values, including subnormal inputs. -/
theorem nearest_enclosure {w : Nat} {x : ℝ} (finite : finiteWord w=true)
    (interior : |index w|<(maxMag:Int))
    (nearest : ∀ j : Int, |j|≤(maxMag:Int) → |x-value w|≤|x-ordered j|) :
    decode w=some (value w) ∧ ordered (index w-1)≤x ∧ x≤ordered (index w+1) := by
  have sides := abs_lt.mp interior
  refine ⟨by simp [decode,finite],?_⟩
  apply Outward.adjacent_nearest (rounded:=value w)
  · rw [←index_value w]
    simpa using ordered_succ (index w-1)
  · rw [←index_value w]; exact ordered_succ _
  · exact nearest _ (abs_le.mpr ⟨by omega,by omega⟩)
  · exact nearest _ (abs_le.mpr ⟨by omega,by omega⟩)

/-- The first stored byte carries the least significant eight bits. -/
def littleEndian : List (Fin 256) → Nat
  | [] => 0
  | b::bs => b.val+256*littleEndian bs

theorem byte_bound (bs : List (Fin 256)) : littleEndian bs < 256^bs.length := by
  induction bs with
  | nil => decide
  | cons b bs ih =>
    simp only [littleEndian,List.length_cons,pow_succ]
    have := b.isLt
    omega

theorem byte_value {bs : List (Fin 256)} {a b : Int}
    (finite : finiteWord (littleEndian bs)=true) (den : b≠0)
    (check : ticks (littleEndian bs)*b=a*2^1074) :
    decode (littleEndian bs)=some ((a:ℝ)/(b:ℝ)) := by
  simp only [decode,finite,if_true,Option.some.injEq,value]
  apply (div_eq_div_iff (by positivity) (by exact_mod_cast den)).mpr
  exact_mod_cast check

end SpectralMenus.Binary64
