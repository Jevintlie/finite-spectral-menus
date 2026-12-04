import SoftwareRowNorm

namespace SpectralMenus.SoftwareSigned
open Binary64 RoundedOps SoftwareRound SoftwareInterval

def signedDiv (a b : Box) : Option Box := do
  if index b.lo≤0 ∧ 0 ≤ index b.hi then none else
    let ll ← raw .div a.lo b.lo
    let lh ← raw .div a.lo b.hi
    let hl ← raw .div a.hi b.lo
    let hh ← raw .div a.hi b.hi
    box (min (min (index ll) (index lh)) (min (index hl) (index hh))-1)
        (max (max (index ll) (index lh)) (max (index hl) (index hh))+1)

theorem signedDiv_ok {a b c : Box} {x y : ℝ} (ha : Holds a x) (hb : Holds b y)
    (ok : signedDiv a b=some c) : Holds c (x/y) := by
  unfold signedDiv at ok
  split at ok
  · contradiction
  · rename_i resolved
    simp only [bind,Option.bind_eq_some] at ok
    obtain ⟨u,hu,v,hv,w,hw,z,hz,out⟩ := ok
    let l := min (min (index u) (index v)) (min (index w) (index z))
    let h := max (max (index u) (index v)) (max (index w) (index z))
    let range : Outward.Interval := ⟨ordered (l-1),ordered (h+1)⟩
    have corner {i j t : Nat} (ret : raw .div i j=some t) (a : l ≤ index t) (b : index t≤h) :
        Outward.encloses range (value i/value j) := by
      have mono := (strictMono_int_of_lt_succ ordered_succ).monotone
      exact ⟨(mono (sub_le_sub_right a 1)).trans (raw_ok ret).1,
        (raw_ok ret).2.trans (mono (add_le_add_right b 1))⟩
    have sg : value b.hi<0 ∨ 0<value b.lo := by
      have inc := strictMono_int_of_lt_succ ordered_succ
      by_cases neg : index b.hi<0
      · exact Or.inl (by simpa only [index_value,SoftwareRowNorm.zero_order] using inc neg)
      · have pos : 0 < index b.lo := by omega
        exact Or.inr (by simpa only [index_value,SoftwareRowNorm.zero_order] using inc pos)
    let recBox : Outward.Interval := ⟨1/value b.hi,1/value b.lo⟩
    have inv := Outward.reciprocal (a:=⟨value b.lo,value b.hi⟩) (out:=recBox) hb.2.2 sg le_rfl le_rfl
    have bounded := Outward.corners (a:=⟨value a.lo,value a.hi⟩) (b:=recBox) (out:=range) ha.2.2 inv
      (by simpa [recBox,div_eq_mul_inv] using corner hv (by dsimp [l]; omega) (by dsimp [h]; omega))
      (by simpa [recBox,div_eq_mul_inv] using corner hu (by dsimp [l]; omega) (by dsimp [h]; omega))
      (by simpa [recBox,div_eq_mul_inv] using corner hz (by dsimp [l]; omega) (by dsimp [h]; omega))
      (by simpa [recBox,div_eq_mul_inv] using corner hw (by dsimp [l]; omega) (by dsimp [h]; omega))
    have enc : Outward.encloses range (x/y) := by simpa only [one_div,div_eq_mul_inv,one_mul] using bounded
    exact box_ok out enc.1 enc.2

/-- The scalar tridiagonal implementation subtracts endpoints directly. -/
def directSub (a b : Box) : Option Box := do
  let l ← raw .sub a.lo b.hi
  let h ← raw .sub a.hi b.lo
  box (index l-1) (index h+1)

theorem directSub_ok {a b c : Box} {x y : ℝ} (ha : Holds a x) (hb : Holds b y)
    (ok : directSub a b=some c) : Holds c (x-y) := by
  simp only [directSub,bind,Option.bind_eq_some] at ok
  obtain ⟨l,hl,h,hh,out⟩ := ok
  exact box_ok out ((raw_ok hl).1.trans (sub_le_sub ha.2.2.1 hb.2.2.2))
    ((sub_le_sub ha.2.2.2 hb.2.2.1).trans (raw_ok hh).2)

end SpectralMenus.SoftwareSigned
