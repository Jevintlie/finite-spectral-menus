import ExactFrame

namespace SpectralMenus.ChunkProducts
open PackedTrace ExactFrame

def dot (a b : Columns) (i j first count : Nat) :=
  isum count (fun k => a i (first+k)*b (first+k) j)

theorem join (a b : Columns) (i j first l r : Nat) :
    dot a b i j first (l+r)=dot a b i j first l+dot a b i j (first+l) r := by
  simp only [dot,isum_range,Finset.sum_range_add,Nat.add_assoc]

theorem join_values {a b : Columns} {i j first l r : Nat} {u v z : Int}
    (left : dot a b i j first l=u) (right : dot a b i j (first+l) r=v) (sum : u+v=z) :
    dot a b i j first (l+r)=z := by rw [join,left,right,sum]

theorem cells {n k m : Nat} (a b c : Columns)
    (checked : ∀ i : Fin n, ∀ j : Fin m, dot a b i j 0 k=c i j) :
    ints n k a*ints k m b=ints n m c := by
  apply stored_mul
  intro i hi j hj
  simpa only [dot,Nat.zero_add,product] using checked ⟨i,hi⟩ ⟨j,hj⟩

end SpectralMenus.ChunkProducts
