import SoftwareSigned
import LDL

open Matrix Set
namespace SpectralMenus.WordSturm
open Binary64 SoftwareInterval SoftwareSigned

def shifted (diagonal : Box) (cut : Nat) := directSub diagonal (point cut)

def advance (diagonal edge previous : Box) (cut : Nat) : Option Box := do
  let d ← shifted diagonal cut
  let square ← mul edge edge
  let v ← signedDiv square previous
  directSub d v

theorem advance_ok {d e p out : Box} {x y z : ℝ} {cut : Nat}
    (hd : Holds d x) (he : Holds e y) (hp : Holds p z) (finite : finiteWord cut=true)
    (ok : advance d e p cut=some out) : Holds out (x-value cut-y^2/z) := by
  simp only [advance,bind,Option.bind_eq_some] at ok
  obtain ⟨a,ha,b,hb,c,hc,hout⟩ := ok
  have hs := directSub_ok hd (point_ok finite) ha
  have quotient := signedDiv_ok (mul_ok he he hb) hp hc
  simpa only [pow_two] using directSub_ok hs quotient hout

theorem neg_iff (w : Nat) : index w<0 ↔ value w<0 := by
  rw [←index_value,←SoftwareRowNorm.zero_order]
  exact (strictMono_int_of_lt_succ ordered_succ).lt_iff_lt.symm

theorem pos_iff (w : Nat) : 0 < index w ↔ 0<value w := by
  rw [←index_value,←SoftwareRowNorm.zero_order]
  exact (strictMono_int_of_lt_succ ordered_succ).lt_iff_lt.symm

/-- The checked pivot signs from scalar_sub, scalar_mul and scalar_div
give the strict count of the exact real tridiagonal pencil. -/
theorem count {n : Nat} (H : LDL.Square n) (sym : H.IsHermitian) (cut : Nat)
    (diagonal edge pivot : Nat → Box) (finite : finiteWord cut=true)
    (band : LDL.banded (H-value cut • 1) 1)
    (d : ∀ i : Fin n,Holds (diagonal i.val) (H i i))
    (e : ∀ j i : Fin n,i.val=j.val+1 → Holds (edge j.val) (H i j))
    (start : ∀ i : Fin n,i.val=0 → shifted (diagonal i.val) cut=some (pivot i.val))
    (next : ∀ j i : Fin n,i.val=j.val+1 → advance (diagonal i.val) (edge j.val) (pivot j.val) cut=some (pivot i.val))
    (checked : ∀ i : Fin n, finiteWord (pivot i.val).lo=true ∧ finiteWord (pivot i.val).hi=true ∧
      (index (pivot i.val).hi<0 ∨ 0 < index (pivot i.val).lo)) :
    (Finset.univ.filter fun i => sym.eigenvalues i<value cut).card=
      (Finset.univ.filter fun i : Fin n => index (pivot i.val).hi<0).card := by
  have cnt := LDL.tridiagonal_count sym (value cut) band
    (fun i => value (pivot i.val).lo) (fun i => value (pivot i.val).hi)
    (fun i h => (directSub_ok (d i) (point_ok finite) (start i h)).2.2)
    (fun j i succ z hz => (advance_ok (d i) (e j i succ)
      ⟨(checked j).1,(checked j).2.1,hz⟩ finite (next j i succ)).2.2)
    (fun i => (checked i).2.2.imp (neg_iff _).mp (pos_iff _).mp)
  simpa only [neg_iff] using cnt

end SpectralMenus.WordSturm
