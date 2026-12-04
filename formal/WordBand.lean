import WordSturm
import BandEnclosure

open Matrix
namespace SpectralMenus.WordBand
open Binary64 SoftwareInterval SoftwareSigned

def update (cell left right pivot : Box) : Option Box := do
  let v ← mul left right
  let q ← signedDiv v pivot
  sub cell q

theorem update_ok {cell left right pivot out : Box} {x y z p : ℝ}
    (a : Holds cell x) (b : Holds left y) (c : Holds right z) (d : Holds pivot p)
    (ok : update cell left right pivot=some out) : Holds out (x-y*z/p) := by
  simp only [update,bind,Option.bind_eq_some] at ok
  obtain ⟨v,hv,q,hq,ret⟩ := ok
  exact sub_ok a (signedDiv_ok (mul_ok b c hv) d hq) ret

noncomputable def realBox (b : Box) : Outward.Interval := ⟨value b.lo,value b.hi⟩

/-- At step k, the in-place band address (i-j,j) stores the (i,j)
entry of the lower triangle. The pivot column only contributes inside
the next w rows. The supplied arithmetic equalities are on binary64 words. -/
theorem count {n w : Nat} (H : LDL.Square n) (sym : H.IsHermitian) (t : ℝ)
    (buf : Nat → Nat → Nat → Box) (band : LDL.banded (H-t • 1) w)
    (initial : ∀ i j : Fin n,j.val ≤ i.val → i.val≤j.val+w →
      Holds (buf 0 (i.val-j.val) j.val) ((H-t • 1) i j))
    (finite : ∀ k gap j, k≤n → gap≤w → j<n →
      finiteWord (buf k gap j).lo=true ∧ finiteWord (buf k gap j).hi=true)
    (carry : ∀ k i j : Fin n,k.val<j.val → j.val ≤ i.val → i.val≤j.val+w →
      k.val+w < i.val → buf (k.val+1) (i.val-j.val) j.val=buf k.val (i.val-j.val) j.val)
    (step : ∀ k i j : Fin n,k.val<j.val → j.val ≤ i.val → i.val≤k.val+w →
      update (buf k.val (i.val-j.val) j.val) (buf k.val (i.val-k.val) k.val)
        (buf k.val (j.val-k.val) k.val) (buf k.val 0 k.val)=some (buf (k.val+1) (i.val-j.val) j.val))
    (resolved : ∀ k : Fin n,index (buf k.val 0 k.val).hi<0 ∨ 0 < index (buf k.val 0 k.val).lo) :
    (Finset.univ.filter fun i => sym.eigenvalues i<t).card=
      (Finset.univ.filter fun k : Fin n => index (buf k.val 0 k.val).hi<0).card := by
  let hist : BandEnclosure.History n := fun k i j => realBox (buf k (i.val-j.val) j.val)
  have full {k gap j : Nat} {v : ℝ} (hk : k≤n) (hg : gap≤w) (hj : j<n)
      (b : Outward.encloses (realBox (buf k gap j)) v) : Holds (buf k gap j) v :=
    ⟨(finite _ _ _ hk hg hj).1,(finite _ _ _ hk hg hj).2,b⟩
  have trail := BandEnclosure.trailing (H-t • 1) w band hist
    (fun i j a b => (initial i j a b).2.2)
    (fun k i j a b c d => congrArg realBox (carry k i j a b c d)) (by
      intro k i j kj ji near x y z p hx hy hz hp
      have a := full k.isLt.le (by omega : i.val-j.val≤w) j.isLt hx
      have b := full k.isLt.le (by omega : i.val-k.val≤w) k.isLt hy
      have c := full k.isLt.le (by omega : j.val-k.val≤w) k.isLt hz
      have d := full k.isLt.le (Nat.zero_le w) k.isLt (by simpa [hist] using hp)
      exact (update_ok a b c d (step k i j kj ji near)).2.2)
  have diag (k : Fin n) := trail k.val k k le_rfl le_rfl (by omega)
  have sign (k : Fin n) : (hist k.val k k).hi<0 ∨ 0<(hist k.val k k).lo := by
    simpa [hist,realBox] using (resolved k).imp (WordSturm.neg_iff _).mp (WordSturm.pos_iff _).mp
  have cnt := BandEnclosure.signed_count sym t hist diag sign
  simpa only [hist,Nat.sub_self,realBox,WordSturm.neg_iff] using cnt

end SpectralMenus.WordBand
