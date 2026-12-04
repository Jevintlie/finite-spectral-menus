import Certificates
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases

namespace SpectralMenus.Matrix2

structure Sym where
  a : ℝ
  off : ℝ
  c : ℝ

structure Ray where
  x : ℝ
  y : ℝ
  nz : 0 < x^2+y^2

noncomputable def rq (H : Sym) (u : Ray) :=
  (H.a*u.x^2 + 2*H.off*u.x*u.y + H.c*u.y^2)/(u.x^2+u.y^2)

theorem psd_lower (H : Sym) (t : ℝ) (ha : t<H.a)
    (det : 0 ≤ (H.a-t)*(H.c-t)-H.off^2) (u : Ray) : t ≤ rq H u := by
  apply (le_div_iff₀ u.nz).mpr
  by_contra! bad
  have neg := mul_neg_of_pos_of_neg (sub_pos.mpr ha) (sub_neg.mpr bad)
  nlinarith only [neg,sq_nonneg ((H.a-t)*u.x+H.off*u.y),mul_nonneg det (sq_nonneg u.y)]

def pencil (A C : Sym) (d p : ℝ) : Sym :=
  ⟨-A.a+p*(C.a+d),-A.off+p*C.off,-A.c+p*(C.c+d)⟩

noncomputable def line (A C : Sym) (d : ℝ) (u : Ray) : Line := ⟨-rq A u,rq C u+d⟩

theorem pencil_line (A C : Sym) (d p : ℝ) (u : Ray) :
    rq (pencil A C d p) u = (line A C d u).eval p := by
  simp only [rq,pencil,Line.eval,line]
  field_simp [u.nz.ne']; ring

/-- A finite endpoint box is certified from the exact matrix entries. -/
theorem endpointUpper (A C D : Sym) (d f x U : ℝ) (saved competitor : Ray)
    (ha : (line A C d saved).eval x-U < (pencil A D f x).a)
    (det : let h := pencil A D f x; let t := (line A C d saved).eval x-U
           0 ≤ (h.a-t)*(h.c-t)-h.off^2) :
    (line A C d saved).eval x ≤ (line A D f competitor).eval x+U := by
  have b := psd_lower _ _ ha det competitor
  rw [pencil_line] at b
  linarith

/-- A strict determinant gives a strict lower Rayleigh bound. -/
theorem pd_lower (H : Sym) (t : ℝ) (ha : t<H.a)
    (det : 0 < (H.a-t)*(H.c-t)-H.off^2) (u : Ray) : t < rq H u := by
  apply (lt_div_iff₀ u.nz).mpr
  by_contra! bad
  have nonpos := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr ha.le) (sub_nonpos.mpr bad)
  by_cases hy : u.y = 0
  · have hx := u.nz
    rw [hy] at hx bad
    nlinarith [mul_pos (sub_pos.mpr ha) (show 0 < u.x^2 by linarith)]
  · nlinarith only [nonpos,sq_nonneg ((H.a-t)*u.x+H.off*u.y),
      mul_pos det (sq_pos_of_ne_zero hy)]

theorem pair_block (A D : Sym) (f a b w la lb e : ℝ) (u : Ray) (hw : UnitPrice w)
    (ha : let H := pencil A D f ((1-w)*a+w*b); (1-w)*la+w*lb+e < H.a)
    (det : let H := pencil A D f ((1-w)*a+w*b); let t := (1-w)*la+w*lb+e
           0 < (H.a-t)*(H.c-t)-H.off^2) :
    ¬ ((line A D f u).eval a ≤ la+e ∧ (line A D f u).eval b ≤ lb+e) := by
  rintro ⟨l,r⟩
  have h := pd_lower _ _ ha det u
  rw [pencil_line,interpolate] at h
  have h₁ := mul_le_mul_of_nonneg_left l (sub_nonneg.mpr hw.2)
  have h₂ := mul_le_mul_of_nonneg_left r hw.1
  linarith only [h,h₁,h₂]

end SpectralMenus.Matrix2
