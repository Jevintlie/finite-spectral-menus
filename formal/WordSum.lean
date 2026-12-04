import PrimitiveWords

namespace SpectralMenus.WordSum
open Binary64 RoundedOps PrimitiveWords

/-- Keep length and finiteness together with each exact integer subtotal. -/
def Good (xs : List Nat) (n : Nat) (z : Int) :=
  xs.length=n ∧ xs.all finiteWord=true ∧ (xs.map ticks).sum=z

theorem join {xs ys : List Nat} {l r : Nat} {u v : Int}
    (a : Good xs l u) (b : Good ys r v) : Good (xs++ys) (l+r) (u+v) := by
  simp only [Good,List.length_append,List.all_append,List.map_append,List.sum_append,
    a.1,b.1,a.2.1,b.2.1,a.2.2,b.2.2,Bool.and_self,true_and,and_self]

theorem sum_value (xs : List Nat) :
    (xs.map value).sum=(((xs.map ticks).sum:Int):ℝ)/(scale:ℝ) := by
  induction xs with
  | nil => simp
  | cons w xs ih =>
    simp only [List.map_cons,List.sum_cons,Int.cast_add,add_div,ih]
    simp [value,scale]

theorem enclosure {xs : List Nat} {n : Nat} {z : Int} {lo hi : Nat}
    (h : Good xs n z) (ok : enclosed ⟨z,1⟩ lo hi=true) :
    xs.length=n ∧ (∀ w ∈ xs, decode w=some (value w)) ∧
    decode lo=some (value lo) ∧ decode hi=some (value hi) ∧
    value lo≤(xs.map value).sum ∧ (xs.map value).sum≤value hi := by
  refine ⟨h.1,fun w hw => ?_,?_⟩
  · simp [decode,List.all_eq_true.mp h.2.1 w hw]
  · simpa only [sum_value,h.2.2,exactValue,Int.cast_one,one_mul] using bounds ok

end SpectralMenus.WordSum
