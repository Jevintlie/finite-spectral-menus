import MissingSlope
import Certificates

open Set
namespace SpectralMenus

/-- A compact continuous family of preset coefficients. The globally
continuous envelope can equivalently be extended outside the price domain
by taking the minimum of these same affine functions. -/
structure Family (P : Type*) [TopologicalSpace P] where
  L : P → Line
  F : ℝ → ℝ
  ci : Continuous (fun u => (L u).intercept)
  cs : Continuous (fun u => (L u).slope)
  cf : Continuous F
  above : ∀ u x, F x ≤ (L u).eval x
  attain : ∀ x, ∃ u, (L u).eval x = F x

variable {P : Type*} [TopologicalSpace P] [CompactSpace P]

def Active (A : Family P) (u : P) (x : ℝ) := (A.L u).eval x=A.F x

def Filled (A : Family P) (B : ℝ) :=
  ∀ p ∈ Ioo 0 B, ∀ u v, Active A u p → Active A v p →
    ∀ s ∈ Icc (A.L u).slope (A.L v).slope, ∃ z, Active A z p ∧ (A.L z).slope=s

theorem closed_active (A : Family P) {D : Set P} (hc : IsClosed D) :
    IsClosed {x | ∃ u ∈ D, Active A u x} := by
  let T := {z : ℝ × P | z.2 ∈ D ∧ Active A z.2 z.1}
  have hT : IsClosed T := (hc.preimage continuous_snd).inter
    (isClosed_eq ((A.ci.comp continuous_snd).add (continuous_fst.mul (A.cs.comp continuous_snd)))
      (A.cf.comp continuous_fst))
  have eq : Prod.fst '' T = {x | ∃ u ∈ D, Active A u x} := by
    ext x
    constructor
    · rintro ⟨⟨y,u⟩,⟨hu,ha⟩,rfl⟩; exact ⟨u,hu,ha⟩
    · rintro ⟨u,hu,ha⟩; exact ⟨(x,u),⟨hu,ha⟩,rfl⟩
  exact eq ▸ isClosedMap_fst_of_compactSpace T hT

theorem bracket (A : Family P) {a p b s : ℝ} (ap : a<p) (pb : p<b)
    (peak : ∀ x ∈ Icc a b, A.F x-x*s ≤ A.F p-p*s) :
    (∃ u, (A.L u).slope ≤ s ∧ Active A u p) ∧
    (∃ v, s ≤ (A.L v).slope ∧ Active A v p) := by
  constructor
  · have h := closed_active A (isClosed_le A.cs (continuous_const (y:=s)))
    apply h.closure_subset_iff.mpr ?_ (show p ∈ closure (Ioc p b) by rw [closure_Ioc pb.ne]; exact ⟨le_rfl,pb.le⟩)
    intro x hx
    obtain ⟨u,eu⟩ := A.attain x
    refine ⟨u,?_,eu⟩
    have a₁ := A.above u p
    have a₂ := peak x ⟨ap.le.trans hx.1.le,hx.2⟩
    change (A.L u).slope ≤ s
    unfold Line.eval at eu a₁
    by_contra! hh
    nlinarith [mul_pos (sub_pos.mpr hx.1) (sub_pos.mpr hh)]
  · have h := closed_active A (isClosed_le (continuous_const (y:=s)) A.cs)
    apply h.closure_subset_iff.mpr ?_ (show p ∈ closure (Ico a p) by rw [closure_Ico ap.ne]; exact ⟨ap.le,le_rfl⟩)
    intro x hx
    obtain ⟨v,ev⟩ := A.attain x
    refine ⟨v,?_,ev⟩
    have a₁ := A.above v p
    have a₂ := peak x ⟨hx.1,hx.2.le.trans pb.le⟩
    change s ≤ (A.L v).slope
    unfold Line.eval at ev a₁
    by_contra! hh
    nlinarith [mul_pos (sub_pos.mpr hx.2) (sub_pos.mpr hh)]

omit [CompactSpace P] in
/-- An interior contact price even when both endpoints maximize the
chord-gap function. The latter case permits the midpoint. -/
theorem contact (A : Family P) {a b : ℝ} (hab : a<b) (s : ℝ)
    (chord : A.F b-A.F a=(b-a)*s) :
    ∃ p ∈ Ioo a b, ∀ x ∈ Icc a b, A.F x-x*s ≤ A.F p-p*s := by
  let H (x : ℝ) := A.F x-x*s
  obtain ⟨z,hz,peak⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr hab.le)
    (show ContinuousOn H (Icc a b) from (A.cf.sub (continuous_id.mul continuous_const)).continuousOn)
  have pp : ∀ x ∈ Icc a b, H x ≤ H z := fun x hx => peak hx
  by_cases iz : z ∈ Ioo a b
  · exact ⟨z,iz,pp⟩
  let m := (a+b)/2
  have am : a<m := by dsimp [m]; linarith
  have mb : m<b := by dsimp [m]; linarith
  obtain ⟨u,eu⟩ := A.attain m
  have aa := A.above u a
  have bb := A.above u b
  have mid : H a ≤ H m := by
    unfold H m at *
    unfold Line.eval at aa bb eu
    linarith
  have he : H a=H b := by unfold H; linarith
  have cases : z=a ∨ z=b := by
    by_contra! h; exact iz ⟨lt_of_le_of_ne hz.1 h.1.symm,lt_of_le_of_ne hz.2 h.2⟩
  refine ⟨m,⟨am,mb⟩,fun x hx => (pp x hx).trans ?_⟩
  rcases cases with rfl|rfl
  · exact mid
  · exact he ▸ mid

def mix (l m : Line) (w : ℝ) : Line :=
  ⟨(1-w)*l.intercept+w*m.intercept,(1-w)*l.slope+w*m.slope⟩

theorem mix_eval (l m : Line) (w x : ℝ) :
    (mix l m w).eval x=(1-w)*l.eval x+w*m.eval x := by unfold mix Line.eval; ring

inductive Relaxed (L : P → Line) : Line → Prop
  | preset (u : P) : Relaxed L (L u)
  | combine {l m} (hl : Relaxed L l) (hm : Relaxed L m) {w : ℝ} (hw : UnitPrice w) :
      Relaxed L (mix l m w)

omit [CompactSpace P] in
theorem relaxed_above (A : Family P) {g : Line} (h : Relaxed A.L g) (x : ℝ) :
    A.F x ≤ g.eval x := by
  induction h with
  | preset u => exact A.above u x
  | combine _ _ hw il ir =>
    rw [mix_eval]; exact (le_min il ir).trans (two_line_repair hw)

def ExactIntervals (A : Family P) (B : ℝ) :=
  ∀ a b : ℝ, 0 ≤ a → a<b → b ≤ B → ∀ g, Relaxed A.L g → ∀ e : ℝ,
    g.eval a-A.F a ≤ e → g.eval b-A.F b ≤ e →
    ∃ u, (A.L u).eval a-A.F a ≤ e ∧ (A.L u).eval b-A.F b ≤ e

theorem exactness_iff (A : Family P) (B : ℝ) : ExactIntervals A B ↔ Filled A B := by
  constructor
  · intro exactI p hp u v au av s hs
    by_contra! missing
    have sl : (A.L u).slope < s := lt_of_le_of_ne hs.1 (missing u au)
    have sh : s < (A.L v).slope := lt_of_le_of_ne hs.2 (missing v av).symm
    obtain ⟨a,b,d,w,h0,ap,pb,bB,hw,good,bad⟩ := gap_witness A.L A.F hp.1 hp.2
      A.cf.continuousOn (fun u x _ => A.above u x) (fun x _ => A.attain x) u v au av sl sh missing
    have ab := ap.trans pb
    obtain ⟨z,ha,hb⟩ := exactI a b h0 ab bB _ (.combine (.preset u) (.preset v) hw) d
      (by rw [mix_eval]; exact good a ⟨le_rfl,ab.le⟩)
      (by rw [mix_eval]; exact good b ⟨ab.le,le_rfl⟩)
    exact (not_lt_of_ge (max_le ha hb)) (bad z)
  · intro fill a b h0 ab bB g hg e ga gb
    let s := (A.F b-A.F a)/(b-a)
    have ch : A.F b-A.F a=(b-a)*s := by
      dsimp [s]; rw [mul_comm,div_mul_cancel₀ _ (sub_pos.mpr ab).ne']
    obtain ⟨p,hp,peak⟩ := contact A ab s ch
    obtain ⟨⟨u,lo,au⟩,⟨v,hi,av⟩⟩ := bracket A hp.1 hp.2 peak
    obtain ⟨z,az,sz⟩ := fill p ⟨h0.trans_lt hp.1,hp.2.trans_le bB⟩ u v au av s ⟨lo,hi⟩
    let chord : Line := ⟨A.F a-a*s+e,s⟩
    unfold Line.eval at ga gb
    have ca : g.eval a ≤ chord.eval a+0 := by dsimp [chord,Line.eval]; linarith
    have cb : g.eval b ≤ chord.eval b+0 := by dsimp [chord,Line.eval]; linarith
    have cp := affine_between g chord hp.1.le hp.2.le ca cb
    have above := relaxed_above A hg p
    change (A.L z).eval p=A.F p at az
    unfold Line.eval at az
    change g.eval p ≤ A.F a-a*s+e+p*s+0 at cp
    rw [sz] at az
    refine ⟨z,?_,?_⟩ <;> unfold Line.eval <;> rw [sz] <;> linarith

end SpectralMenus
