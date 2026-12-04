import BandEnclosure

namespace SpectralMenus.BandCheck
open Outward LDL

structure Bounds where
  lo : Int
  hi : Int
  deriving Inhabited

def endp (b : Bounds) (s : Bool) : Int := if s then b.hi else b.lo
noncomputable def realBox (b : Bounds) : Interval := ⟨b.lo,b.hi⟩
def away (p : Bounds) := p.hi<0 ∨ 0<p.lo

/-- x-y*z/p is enclosed for all x in a when y*z/p is between
a.hi-u.hi and a.lo-u.lo. Test the corners by integer cross multiplication. -/
def corner (a u : Bounds) (y z p : Int) : Prop :=
  if 0<p then (a.hi-u.hi)*p≤y*z ∧ y*z≤(a.lo-u.lo)*p
  else y*z≤(a.hi-u.hi)*p ∧ (a.lo-u.lo)*p≤y*z

instance (a u : Bounds) (y z p : Int) : Decidable (corner a u y z p) := by
  unfold corner; infer_instance

def accepted (a y z p u : Bounds) : Bool :=
  decide (p.hi<0 ∨ 0<p.lo) &&
  decide (∀ i j k : Bool, corner a u (endp y i) (endp z j) (endp p k))

theorem corner_sound {a u : Bounds} {y z p : Int} (nz : p≠0) (ok : corner a u y z p) :
    encloses ⟨((a.hi-u.hi:Int):ℝ),((a.lo-u.lo:Int):ℝ)⟩ ((y:ℝ)*z/p) := by
  dsimp only [encloses]
  by_cases pos : 0<p
  · rw [corner,if_pos pos] at ok
    have hp : (0:ℝ)<p := by exact_mod_cast pos
    exact ⟨(le_div_iff₀ hp).mpr (by exact_mod_cast ok.1),
      (div_le_iff₀ hp).mpr (by exact_mod_cast ok.2)⟩
  · rw [corner,if_neg pos] at ok
    have hp : (p:ℝ)<0 := by exact_mod_cast (show p<0 by omega)
    exact ⟨(le_div_iff_of_neg hp).mpr (by exact_mod_cast ok.1),
      (div_le_iff_of_neg hp).mpr (by exact_mod_cast ok.2)⟩

theorem update_sound (a y z p u : Bounds) (ok : accepted a y z p u=true)
    {A Y Z P : ℝ} (ha : encloses (realBox a) A) (hy : encloses (realBox y) Y)
    (hz : encloses (realBox z) Z) (hp : encloses (realBox p) P) :
    encloses (realBox u) (A-Y*Z/P) := by
  obtain ⟨hs,ht⟩ := Bool.and_eq_true_iff.mp ok
  have sign : p.hi<0 ∨ 0<p.lo := of_decide_eq_true hs
  have tests : ∀ i j k : Bool, corner a u (endp y i) (endp z j) (endp p k) := of_decide_eq_true ht
  have hp' : (p.lo:ℝ)≤(p.hi:ℝ) := hp.1.trans hp.2
  have ordered : p.lo≤p.hi := by exact_mod_cast hp'
  have nz (k : Bool) : endp p k≠0 := by cases k <;> simp only [endp,cond_false,cond_true] <;> omega
  let out : Interval := ⟨((a.hi-u.hi:Int):ℝ),((a.lo-u.lo:Int):ℝ)⟩
  have fixed (k : Bool) : encloses out (Y*Z/(endp p k:ℝ)) := by
    have col (j : Bool) : encloses out (Y*((endp z j:ℝ)/(endp p k))) := by
      apply product_segment hy.1 hy.2
      · simpa only [mul_div_assoc] using corner_sound (nz k) (tests false j k)
      · simpa only [mul_div_assoc] using corner_sound (nz k) (tests true j k)
    have reduce (j : Bool) : encloses out ((endp z j:ℝ)*(Y/(endp p k))) := by
      convert col j using 1 <;> ring
    have h := product_segment hz.1 hz.2 (reduce false) (reduce true)
    convert h using 1 <;> ring
  have sgn : (realBox p).hi<0 ∨ 0<(realBox p).lo := by dsimp [realBox]; exact_mod_cast sign
  have inv := reciprocal (out:=⟨1/(p.hi:ℝ),1/(p.lo:ℝ)⟩) hp sgn le_rfl le_rfl
  have l : encloses out ((1/(p.hi:ℝ))*(Y*Z)) := by convert fixed true using 1 <;> dsimp [endp] <;> ring
  have h : encloses out ((1/(p.lo:ℝ))*(Y*Z)) := by convert fixed false using 1 <;> dsimp [endp] <;> ring
  have b := product_segment inv.1 inv.2 l h
  have bound : encloses out (Y*Z/P) := by convert b using 1 <;> ring
  obtain ⟨lb,ub⟩ := bound
  dsimp [out] at lb ub
  push_cast at lb ub
  obtain ⟨al,ah⟩ := ha
  change (a.lo:ℝ)≤A at al
  change A≤(a.hi:ℝ) at ah
  constructor <;> change _ ≤ _ <;> dsimp [realBox] <;> linarith

noncomputable def unscale (b : Bounds) (s : ℝ) : Interval := ⟨b.lo/s,b.hi/s⟩

theorem scaled_iff (b : Bounds) {s x : ℝ} (hs : 0<s) :
    encloses (unscale b s) x ↔ encloses (realBox b) (x*s) :=
  and_congr (div_le_iff₀ hs) (le_div_iff₀ hs)

/-- A sign-resolved integer band history certifies the strict eigenvalue count
at a real threshold, with arbitrary positive common scale and half-bandwidth. -/
theorem checked_count {n : Nat} {H : Square n} (hH : H.IsHermitian) (t s : ℝ)
    (hs : 0<s) (w : Nat) (band : banded (H-t • 1) w)
    (box : Nat → Fin n → Fin n → Bounds)
    (start : ∀ i j : Fin n, j.val ≤ i.val → i.val ≤ j.val+w →
      encloses (realBox (box 0 i j)) ((H-t • 1) i j*s))
    (carry : ∀ k i j : Fin n, k.val<j.val → j.val ≤ i.val → i.val ≤ j.val+w →
      k.val+w < i.val → box (k.val+1) i j=box k.val i j)
    (checked : ∀ k i j : Fin n, k.val<j.val → j.val ≤ i.val → i.val ≤ k.val+w →
      accepted (box k.val i j) (box k.val i k) (box k.val j k)
        (box k.val k k) (box (k.val+1) i j)=true)
    (sign : ∀ k : Fin n, away (box k.val k k)) :
    (Finset.univ.filter fun i => hH.eigenvalues i<t).card=
      (Finset.univ.filter fun k : Fin n => (box k.val k k).hi<0).card := by
  let b : BandEnclosure.History n := fun k i j => unscale (box k i j) s
  have en := BandEnclosure.trailing (H-t • 1) w band b
    (fun i j h u => (scaled_iff _ hs).mpr (start i j h u))
    (fun k i j h u v f => congrArg (fun z => unscale z s) (carry k i j h u v f)) (by
      intro k i j h u v x y z p a c d e
      apply (scaled_iff _ hs).mpr
      have step := update_sound _ _ _ _ _ (checked k i j h u v)
        ((scaled_iff _ hs).mp a) ((scaled_iff _ hs).mp c)
        ((scaled_iff _ hs).mp d) ((scaled_iff _ hs).mp e)
      have eq : x*s-(y*s)*(z*s)/(p*s)=(x-y*z/p)*s := by
        by_cases nz : p=0
        · simp [nz]
        · field_simp [nz,hs.ne']; ring
      rw [eq] at step
      exact step)
  have diag (k : Fin n) : encloses (b k.val k k) (pivot (H-t • 1) k) :=
    en k.val k k le_rfl le_rfl (by omega)
  have sig (k : Fin n) : (b k.val k k).hi<0 ∨ 0<(b k.val k k).lo := by
    rcases sign k with neg|pos
    · exact Or.inl (div_neg_of_neg_of_pos (by exact_mod_cast neg) hs)
    · exact Or.inr (div_pos (by exact_mod_cast pos) hs)
  rw [BandEnclosure.signed_count hH t b diag sig]
  apply congrArg Finset.card
  ext k
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,b,unscale]
  rw [div_neg_iff]; simp [hs,not_lt.mpr hs.le]

end SpectralMenus.BandCheck
