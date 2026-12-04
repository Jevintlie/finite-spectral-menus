import SpectralMenus
import Mathlib.Data.Real.Sqrt

namespace SpectralMenus

/-- One real column of a two-dimensional orthonormal frame. -/
structure UnitColumn where
  x : ℝ
  y : ℝ
  norm_sq : x^2+y^2=1

def UnitColumn.weight (u : UnitColumn) := u.x^2

theorem weight_range (u : UnitColumn) : UnitPrice u.weight :=
  ⟨sq_nonneg _, by unfold UnitColumn.weight; nlinarith [u.norm_sq, sq_nonneg u.y]⟩

theorem weight_onto {t : ℝ} (ht : UnitPrice t) :
    ∃ u : UnitColumn, u.weight = t := by
  have a := Real.sq_sqrt ht.1
  have b := Real.sq_sqrt (sub_nonneg.mpr ht.2)
  exact ⟨⟨Real.sqrt t, Real.sqrt (1-t), by linarith⟩, a⟩

def diagonalTrace (u : UnitColumn) (a b : ℝ) := a*u.x^2+b*u.y^2

theorem diagonal_models (u : UnitColumn) (p : ℝ) :
    -diagonalTrace u 1 0 + p*diagonalTrace u 2 0 = modelS u.weight p ∧
    -diagonalTrace u 1 0 + p*min (diagonalTrace u 2 2) (diagonalTrace u 4 0)
      = modelM u.weight p := by
  have h : diagonalTrace u 2 2 = 2 := by unfold diagonalTrace; linarith [u.norm_sq]
  rw [h]
  simp [diagonalTrace, modelS, modelM, UnitColumn.weight]; ring

theorem m_strict_interior {t p : ℝ} (h0 : 0 < t) (h1 : t < 1) (hp : UnitPrice p) :
    curve p < modelM t p := by
  by_cases hz : p=0
  · subst p; norm_num [curve, modelM]; linarith
  have hp' := lt_of_le_of_ne hp.1 (Ne.symm hz)
  have h : 2*t < min 2 (4*t) := lt_min (by linarith) (by linarith)
  have hs := s_lower (p := p) (show UnitPrice t from ⟨h0.le, h1.le⟩)
  unfold modelS at hs
  unfold modelM
  nlinarith [mul_pos hp' (sub_pos.mpr h)]

theorem optimal_m_endpoints {t : ℝ} (ht : UnitPrice t) :
    (∃ p, UnitPrice p ∧ modelM t p = curve p) ↔ t=0 ∨ t=1 := by
  constructor
  · rintro ⟨p,hp,he⟩
    by_contra! hn
    exact (m_strict_interior (lt_of_le_of_ne ht.1 hn.1.symm)
      (lt_of_le_of_ne ht.2 hn.2) hp).ne he.symm
  · rintro (rfl|rfl)
    · exact ⟨1, ⟨by norm_num, le_rfl⟩, by norm_num [modelM,curve]⟩
    · exact ⟨0, ⟨le_rfl, by norm_num⟩, by norm_num [modelM,curve]⟩

theorem supported_cost {t : ℝ} (ht : UnitPrice t)
    (active : ∃ p, UnitPrice p ∧ modelM t p = curve p) :
    Serves modelM t 1 ∧ ∀ d, Serves modelM t d → 1 ≤ d := by
  rcases (optimal_m_endpoints ht).mp active with rfl|rfl
  · constructor
    · intro p hp
      simp [modelM, curve, le_min_iff, neg_le]; linarith [hp.1]
    · intro d hd; have h := hd 0 ⟨le_rfl, by norm_num⟩; norm_num [modelM,curve] at h; linarith
  · constructor
    · intro p hp
      unfold modelM curve
      rcases le_total (-1+2*p) 0 with h|h
      · rw [min_eq_left h]; norm_num; linarith
      · rw [min_eq_right h]; norm_num; linarith [hp.2]
    · intro d hd; have h := hd 1 ⟨by norm_num, le_rfl⟩; norm_num [modelM,curve] at h; linarith

end SpectralMenus
