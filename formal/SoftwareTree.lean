import SoftwareMatmul

namespace SpectralMenus.SoftwareTree
open Binary64 SoftwareInterval SoftwareMatmul

def level : List Box → Option (List Box)
  | [] => some []
  | [x] => do return [←add x (point 0)]
  | x::y::tail => do return (←add x y)::(←level tail)

noncomputable def sums : List ℝ → List ℝ
  | [] => []
  | [x] => [x]
  | x::y::tail => (x+y)::sums tail

theorem sums_total : ∀ xs : List ℝ,(sums xs).sum=xs.sum
  | [] => rfl
  | [_] => rfl
  | x::y::tail => by simp only [sums,List.sum_cons,sums_total tail,add_assoc]

theorem level_ok : ∀ (bs : List Box) (xs : List ℝ) (out : List Box),
    List.Forall₂ Holds bs xs → level bs=some out → List.Forall₂ Holds out (sums xs)
  | [],_,_,.nil,ok => by cases ok; exact .nil
  | [b],_,_,.cons hb .nil,ok => by
    simp only [level,bind,Option.bind_eq_some,pure,Option.some.injEq] at ok
    obtain ⟨c,hc,rfl⟩ := ok
    exact .cons (by simpa using add_ok hb zero_ok hc) .nil
  | b::d::tail,_,_,.cons hb (.cons hd ht),ok => by
    simp only [level,bind,Option.bind_eq_some,pure,Option.some.injEq] at ok
    obtain ⟨c,hc,cs,hs,rfl⟩ := ok
    exact .cons (add_ok hb hd hc) (level_ok tail _ cs ht hs)

def reduce : Nat → List Box → Option Box
  | _,[] => some (point 0)
  | _,[x] => some x
  | 0,_::_::_ => none
  | k+1,x::y::tail => (level (x::y::tail)).bind (reduce k)

theorem reduce_ok (fuel : Nat) (bs : List Box) (xs : List ℝ) {out : Box}
    (h : List.Forall₂ Holds bs xs) (ok : reduce fuel bs=some out) : Holds out xs.sum := by
  induction fuel generalizing bs xs with
  | zero =>
    cases h with
    | nil => cases ok; simpa using zero_ok
    | cons hb ht =>
      cases ht with
      | nil => cases ok; simpa using hb
      | cons _ _ => contradiction
  | succ k ih =>
    cases h with
    | nil => cases ok; simpa using zero_ok
    | cons hb ht =>
      cases ht with
      | nil => cases ok; simpa using hb
      | cons hd hs =>
        obtain ⟨cs,hc,done⟩ := Option.bind_eq_some.mp ok
        have next := level_ok _ _ cs (.cons hb (.cons hd hs)) hc
        simpa only [sums_total] using ih cs _ next done

def treeSum (bs : List Box) := reduce bs.length bs

theorem tree_ok {bs : List Box} {xs : List ℝ} {out : Box}
    (h : List.Forall₂ Holds bs xs) (ok : treeSum bs=some out) : Holds out xs.sum :=
  reduce_ok _ _ _ h ok

end SpectralMenus.SoftwareTree
