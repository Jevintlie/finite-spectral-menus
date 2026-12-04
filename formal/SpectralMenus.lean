import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Data.Fintype.Card

namespace SpectralMenus

def UnitPrice (p : ℝ) := 0 ≤ p ∧ p ≤ 1
def curve (p : ℝ) := min (-1 + 2*p) 0
def modelS (t p : ℝ) := -t + 2*p*t
def modelM (t p : ℝ) := -t + p*min 2 (4*t)

/-- A lower envelope with explicit attainment at every price. -/
def Envelope (J : ℝ → ℝ → ℝ) (F : ℝ → ℝ) :=
  ∀ p, UnitPrice p → (∀ t, UnitPrice t → F p ≤ J t p) ∧
    ∃ t, UnitPrice t ∧ J t p = F p

def Serves (J : ℝ → ℝ → ℝ) (t e : ℝ) :=
  ∀ p, UnitPrice p → J t p - curve p ≤ e

def OptimalOne (J : ℝ → ℝ → ℝ) (e : ℝ) :=
  (∃ t, UnitPrice t ∧ Serves J t e) ∧
  ∀ t d, UnitPrice t → Serves J t d → e ≤ d

theorem s_lower {t p : ℝ} (ht : UnitPrice t) : curve p ≤ modelS t p := by
  obtain ⟨ht0, ht1⟩ := ht
  unfold curve modelS
  by_cases h : -1 + 2*p ≤ 0
  · rw [min_eq_left h]
    nlinarith [mul_nonneg (sub_nonneg.mpr ht1) (neg_nonneg.mpr h)]
  · rw [min_eq_right (le_of_not_ge h)]
    nlinarith [mul_nonneg ht0 (le_of_not_ge h)]

theorem m_ge_s {t p : ℝ} (ht : UnitPrice t) (hp : UnitPrice p) :
    modelS t p ≤ modelM t p := by
  have h : 2*t ≤ min 2 (4*t) := le_min (by linarith [ht.2]) (by linarith [ht.1])
  unfold modelS modelM
  nlinarith [mul_le_mul_of_nonneg_left h hp.1]

theorem shared_curve : Envelope modelS curve ∧ Envelope modelM curve := by
  have general (J : ℝ → ℝ → ℝ)
      (lo : ∀ t p, UnitPrice t → UnitPrice p → curve p ≤ J t p)
      (ends : ∀ p, J 1 p = -1+2*p ∧ J 0 p = 0) : Envelope J curve := by
    intro p hp
    refine ⟨fun t ht => lo t p ht hp, ?_⟩
    by_cases h : -1+2*p ≤ 0
    · exact ⟨1, ⟨by norm_num, le_rfl⟩, (ends p).1.trans (min_eq_left h).symm⟩
    · exact ⟨0, ⟨le_rfl, by norm_num⟩, (ends p).2.trans (min_eq_right (le_of_not_ge h)).symm⟩
  exact ⟨general _ (fun _ _ ht _ => s_lower ht) (by intro p; constructor <;> simp [modelS]),
    general _ (fun _ _ ht hp => (s_lower ht).trans (m_ge_s ht hp))
      (by intro p; constructor <;> norm_num [modelM, mul_comm])⟩

theorem exact_regrets : OptimalOne modelS (1/2) ∧ OptimalOne modelM (3/4) := by
  constructor
  · constructor
    · refine ⟨1/2, ⟨by norm_num, by norm_num⟩, ?_⟩
      intro p hp
      unfold modelS curve
      rcases le_total (-1+2*p) 0 with h|h
      · rw [min_eq_left h]; linarith [hp.1]
      · rw [min_eq_right h]; linarith [hp.2]
    · intro t d _ hd
      have a := hd 0 ⟨le_rfl, by norm_num⟩
      have b := hd 1 ⟨by norm_num, le_rfl⟩
      norm_num [modelS, curve] at a b
      linarith
  · constructor
    · refine ⟨1/4, ⟨by norm_num, by norm_num⟩, ?_⟩
      intro p hp
      unfold modelM curve
      norm_num
      rcases le_total (-1+2*p) 0 with h|h
      · rw [min_eq_left h]; linarith [hp.1]
      · rw [min_eq_right h]; linarith [hp.2]
    · intro t d ht hd
      have a := hd 0 ⟨le_rfl, by norm_num⟩
      have b := hd 1 ⟨by norm_num, le_rfl⟩
      norm_num [modelM, curve] at a b
      rcases b with h|h <;> linarith [ht.2]

/-- At a strict interior mixture, both endpoint errors must saturate
if their weighted average reaches their common upper bound. -/
theorem saturation {w x y d : ℝ} (hw : 0 < w) (hw' : w < 1)
    (hx : x ≤ d) (hy : y ≤ d) (h : d ≤ (1-w)*x+w*y) : x = d ∧ y = d := by
  constructor
  · by_contra! hn
    have lt := mul_pos (sub_pos.mpr hw') (sub_pos.mpr (lt_of_le_of_ne hx hn))
    nlinarith [mul_nonneg hw.le (sub_nonneg.mpr hy)]
  · by_contra! hn
    have lt := mul_pos hw (sub_pos.mpr (lt_of_le_of_ne hy hn))
    nlinarith [mul_nonneg (sub_nonneg.mpr hw'.le) (sub_nonneg.mpr hx)]

theorem midpoint_bound {ra rb coverA coverB e : ℝ}
    (ha : 0 ≤ ra) (hb : 0 ≤ rb) (h : ra+rb ≤ coverA+coverB)
    (h₁ : coverA ≤ e) (h₂ : coverB ≤ e) : max ra rb ≤ 2*e :=
  max_le (by linarith) (by linarith)

theorem two_line_repair {x y w : ℝ} (hw : UnitPrice w) :
    min x y ≤ (1-w)*x + w*y := by
  rcases le_total x y with h|h
  · rw [min_eq_left h]; nlinarith [mul_nonneg hw.1 (sub_nonneg.mpr h)]
  · rw [min_eq_right h]; nlinarith [mul_nonneg (sub_nonneg.mpr hw.2) (sub_nonneg.mpr h)]

theorem repair_budget {K q : ℕ} (charged : Finset (Fin K))
    (price : charged → Fin q) (uniquePrice : Function.Injective price) :
    K + charged.card ≤ K + min K q := by
  have h := Fintype.card_le_of_injective price uniquePrice
  have hq : charged.card ≤ q := by simpa using h
  have hk : charged.card ≤ K := by simpa using charged.card_le_univ
  exact Nat.add_le_add_left (le_min hk hq) K

theorem witness_obstruction {K : ℕ} (assign : Fin (K+1) → Fin K)
    (onePerPreset : Function.Injective assign) : False := by
  have h := Fintype.card_le_of_injective assign onePerPreset
  simp at h

end SpectralMenus
