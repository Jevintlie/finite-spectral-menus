import RoundedOps

namespace SpectralMenus.SoftwareRound
open Binary64 RoundedOps

/-- True if the exact value rounds above this index at the midpoint on its right.
At a tie the odd index yields to its even neighbour. -/
def past (q : Ratio) (i : Int) := decide
  (upperMid i q.den < 2*q.num ∨ (upperMid i q.den=2*q.num ∧ i%2≠0))

def boundary (bad : Int → Bool) : Nat → Int → Int → Int
  | 0, _, hi => hi
  | fuel+1, lo, hi =>
    if hi-lo≤1 then hi else
      let mid := (hi+lo)/2
      if bad mid then boundary bad fuel mid hi else boundary bad fuel lo mid

theorem boundary_spec (bad : Int → Bool) (fuel : Nat) (lo hi : Int)
    (lt : lo<hi) (width : hi-lo≤(2:Int)^fuel)
    (left : bad lo=true) (right : bad hi=false) :
    let v := boundary bad fuel lo hi
    lo<v ∧ v≤hi ∧ bad (v-1)=true ∧ bad v=false := by
  induction fuel generalizing lo hi with
  | zero =>
    simp only [pow_zero] at width
    have h : hi-1=lo := by omega
    exact ⟨lt,le_rfl,h ▸ left,right⟩
  | succ k ih =>
    dsimp only [boundary]
    split
    · have h : hi-1=lo := by omega
      exact ⟨lt,le_rfl,h ▸ left,right⟩
    · rw [pow_succ] at width
      split
      · rename_i h
        obtain ⟨m,u,x,y⟩ := ih ((hi+lo)/2) hi (by omega) (by omega) h right
        exact ⟨by omega,u,x,y⟩
      · rename_i h
        have m0 : bad ((hi+lo)/2)=false := by simpa using h
        obtain ⟨m,u,x,y⟩ := ih lo ((hi+lo)/2) (by omega) (by omega) left m0
        exact ⟨m,by omega,x,y⟩

def word (i : Int) : Nat := if 0 ≤ i then i.toNat else signBit+(-i).toNat

theorem encode {i : Int} (h : |i|≤(maxMag:Int)) :
    finiteWord (word i)=true ∧ index (word i)=i := by
  have size : maxMag<signBit := by decide
  obtain ⟨left,right⟩ := abs_le.mp h
  by_cases p : 0 ≤ i
  · have n : i.toNat<signBit := by omega
    simp [finiteWord,index,word,p,n,Nat.mod_eq_of_lt n]
    omega
  · have n : (-i).toNat<signBit := by omega
    have b : ¬signBit+(-i).toNat<signBit := by omega
    have md : (signBit+(-i).toNat)%signBit=(-i).toNat := by simp [Nat.add_mod,Nat.mod_eq_of_lt n]
    simp [finiteWord,index,word,p,b,md]
    omega

def first : Int := -(maxMag:Int)
def last : Int := (maxMag:Int)-1
def interior (q : Ratio) := decide (0<q.den) && past q first && !past q last

/-- Executable finite binary64 rounding with a 64-comparison bound. The supported
interval consists of results with two finite neighbours. Zero uses the positive word. -/
def round (q : Ratio) : Option Nat :=
  if interior q then some (word (boundary (past q) 64 first last)) else none

theorem rounded {q : Ratio} (good : interior q=true) :
    ∃ w, round q=some w ∧ accepts q w=true := by
  obtain ⟨⟨den,l⟩,u⟩ := show (0<q.den ∧ past q first=true) ∧ past q last=false by
    simpa only [interior,Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true'] using good
  let i := boundary (past q) 64 first last
  obtain ⟨lo,hi,left,right⟩ := boundary_spec (past q) 64 first last (by decide) (by decide) l u
  change first < i at lo
  change i≤last at hi
  change past q (i-1)=true at left
  change past q i=false at right
  have inside : |i|<(maxMag:Int) := by rw [abs_lt]; exact ⟨lo,by unfold last at hi; omega⟩
  have ⟨fin,idx⟩ := encode inside.le
  refine ⟨word i,by simp [round,good,i],?_⟩
  have same : upperMid (i-1) q.den=lowerMid i q.den := by
    simp [upperMid,lowerMid,add_comm]
  simp only [past,decide_eq_true_eq,same] at left
  simp only [past,decide_eq_false_iff_not] at right
  unfold accepts; simp only [idx,fin,Bool.true_and,decide_eq_true_eq]
  refine ⟨den,inside,by omega,by omega,?_⟩
  rintro (hl|hr) <;> omega

theorem round_sound {q : Ratio} {w : Nat} (ret : round q=some w) : accepts q w=true := by
  by_cases h : interior q=true
  · obtain ⟨v,r,hv⟩ := rounded h
    rw [ret] at r; cases r; exact hv
  · simp [round,h] at ret

def neighbours (q : Ratio) : Option (Nat × Nat) := do
  let w ← round q
  return (word (index w-1),word (index w+1))

theorem operation {op : Op} {a b lo hi : Nat} (fa : finiteWord a=true) (fb : finiteWord b=true)
    (computed : neighbours (ratio op a b)=some (lo,hi)) :
    decode lo=some (value lo) ∧ decode hi=some (value hi) ∧
    value lo≤eval op (value a) (value b) ∧ eval op (value a) (value b)≤value hi := by
  cases ret : round (ratio op a b) with
  | none => simp [neighbours,ret] at computed
  | some w =>
    have ok := round_sound ret
    have ⟨_,inside,_,_,_⟩ := midpoints _ _ ok
    rw [abs_lt] at inside
    have pl : |index w-1|≤(maxMag:Int) := abs_le.mpr ⟨by omega,by omega⟩
    have ph : |index w+1|≤(maxMag:Int) := abs_le.mpr ⟨by omega,by omega⟩
    have ⟨lf,li⟩ := encode pl
    have ⟨hf,hi'⟩ := encode ph
    simp [neighbours,ret] at computed
    obtain ⟨rfl,rfl⟩ := computed
    exact (word_enclosure op fa fb ok lf hf li hi').2.2

end SpectralMenus.SoftwareRound
