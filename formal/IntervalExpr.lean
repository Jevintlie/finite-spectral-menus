import SoftwareInterval

namespace SpectralMenus.IntervalExpr
open Binary64 SoftwareInterval

/-- Point inputs and existing interval inputs have separate index types.
The binary operators act on one broadcast coordinate at a time. -/
inductive Expr (α β : Type) where
  | scalar (x : α)
  | literal (word : Nat)
  | interval (x : β)
  | neg (x : Expr α β)
  | add (x y : Expr α β)
  | sub (x y : Expr α β)
  | mul (x y : Expr α β)
  | divPos (x y : Expr α β)

variable {α β : Type}

def checkedPoint (w : Nat) : Option Box := if finiteWord w then some (point w) else none

theorem checkedPoint_ok {w : Nat} {out : Box} (ok : checkedPoint w=some out) : Holds out (value w) := by
  unfold checkedPoint at ok
  split at ok
  · rename_i fin; cases ok; exact point_ok fin
  · contradiction

def run (words : α → Nat) (boxes : β → Box) : Expr α β → Option Box
  | .scalar x => checkedPoint (words x)
  | .literal w => checkedPoint w
  | .interval x => some (boxes x)
  | .neg x => (run words boxes x).bind SoftwareInterval.neg
  | .add x y => do add (←run words boxes x) (←run words boxes y)
  | .sub x y => do sub (←run words boxes x) (←run words boxes y)
  | .mul x y => do mul (←run words boxes x) (←run words boxes y)
  | .divPos x y => do dividePositive (←run words boxes x) (←run words boxes y)

noncomputable def exactValue (words : α → Nat) (xs : β → ℝ) : Expr α β → ℝ
  | .scalar x => value (words x)
  | .literal w => value w
  | .interval x => xs x
  | .neg x => -exactValue words xs x
  | .add x y => exactValue words xs x+exactValue words xs y
  | .sub x y => exactValue words xs x-exactValue words xs y
  | .mul x y => exactValue words xs x*exactValue words xs y
  | .divPos x y => exactValue words xs x/exactValue words xs y

theorem sound (words : α → Nat) (boxes : β → Box) (xs : β → ℝ)
    (inputs : ∀ x, Holds (boxes x) (xs x)) (e : Expr α β) {out : Box}
    (ok : run words boxes e=some out) : Holds out (exactValue words xs e) := by
  induction e generalizing out with
  | scalar x => exact checkedPoint_ok (w:=words x) ok
  | interval x => cases ok; exact inputs x
  | literal w => exact checkedPoint_ok (w:=w) ok
  | neg x ih =>
    obtain ⟨_,hx,h⟩ := Option.bind_eq_some.mp ok
    exact neg_ok (ih hx) h
  | add x y ix iy =>
    simp only [run,bind,Option.bind_eq_some] at ok
    obtain ⟨_,hx,_,hy,h⟩ := ok
    exact add_ok (ix hx) (iy hy) h
  | sub x y ix iy =>
    simp only [run,bind,Option.bind_eq_some] at ok
    obtain ⟨_,hx,_,hy,h⟩ := ok
    exact sub_ok (ix hx) (iy hy) h
  | mul x y ix iy =>
    simp only [run,bind,Option.bind_eq_some] at ok
    obtain ⟨_,hx,_,hy,h⟩ := ok
    exact mul_ok (ix hx) (iy hy) h
  | divPos x y ix iy =>
    simp only [run,bind,Option.bind_eq_some] at ok
    obtain ⟨_,hx,_,hy,h⟩ := ok
    exact divide_ok (ix hx) (iy hy) h

end SpectralMenus.IntervalExpr
