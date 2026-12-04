import SoftwareInterval
import PackedTrace

open Matrix
namespace SpectralMenus.SoftwareMatmul
open Binary64 SoftwareInterval

def accumulate (term : Nat → Option Box) : Nat → Option Box
  | 0 => some (point 0)
  | n+1 => do
    let s ← accumulate term n
    let x ← term n
    add s x

theorem zero_ok : Holds (point 0) 0 := by
  have h := point_ok (a:=0) (by decide)
  simpa [value,ticks,magnitude,units,signBit,fracBase] using h

theorem accumulate_ok (term : Nat → Option Box) (x : Nat → ℝ) {n : Nat}
    (each : ∀ j<n, ∀ b, term j=some b → Holds b (x j)) {out : Box}
    (ok : accumulate term n=some out) : Holds out (∑ j∈Finset.range n,x j) := by
  induction n generalizing out with
  | zero =>
    simp only [accumulate,Option.some.injEq] at ok; subst out
    simpa using zero_ok
  | succ n ih =>
    simp only [accumulate,bind,Option.bind_eq_some] at ok
    obtain ⟨s,hs,t,ht,add⟩ := ok
    rw [Finset.sum_range_succ]
    exact add_ok (ih (fun j hj => each j (by omega)) hs) (each n (by omega) t ht) add

def entry (k i j : Nat) (a b : Nat → Nat → Box) : Option Box :=
  accumulate (fun t => mul (a i t) (b t j)) k

/-- The broadcast and left-to-right accumulation used by the interval matrix
product enclose the exact real matrix product, at every output coordinate. -/
theorem entry_ok {m k n : Nat} (A : Matrix (Fin m) (Fin k) ℝ) (B : Matrix (Fin k) (Fin n) ℝ)
    (a b : Nat → Nat → Box) (ha : ∀ i j, Holds (a i.val j.val) (A i j))
    (hb : ∀ i j, Holds (b i.val j.val) (B i j)) (i : Fin m) (j : Fin n) {out : Box}
    (ok : entry k i j a b=some out) : Holds out ((A*B) i j) := by
  let f (t : Nat) := if h : t<k then A i ⟨t,h⟩*B ⟨t,h⟩ j else 0
  have each (t : Nat) (h : t<k) (v : Box) (ret : mul (a i t) (b t j)=some v) : Holds v (f t) := by
    simpa only [f,dif_pos h] using mul_ok (ha i ⟨t,h⟩) (hb ⟨t,h⟩ j) ret
  have covered := accumulate_ok _ f each ok
  simpa only [Matrix.mul_apply,←Fin.sum_univ_eq_sum_range,f,dif_pos,Fin.is_lt] using covered

end SpectralMenus.SoftwareMatmul
