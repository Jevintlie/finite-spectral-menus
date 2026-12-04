import SpectralMenus

namespace SpectralMenus

structure Line where
  intercept : ℝ
  slope : ℝ

def Line.eval (l : Line) (p : ℝ) := l.intercept+p*l.slope

theorem interpolate (l : Line) (a b w : ℝ) :
    l.eval ((1-w)*a+w*b) = (1-w)*l.eval a+w*l.eval b := by unfold Line.eval; ring

/-- An actual line attaining the chord-gap bound at an interior witness
must be active there and must have exactly the chord slope. -/
theorem forced_slope (l : Line) (F : ℝ → ℝ) {a b w : ℝ} (_hab : a < b)
    (hw : 0 < w) (hw' : w < 1)
    (p : ℝ) (hp : p=(1-w)*a+w*b)
    (above : F p ≤ l.eval p)
    (d : ℝ) (hd : d=F p-((1-w)*F a+w*F b))
    (ha : l.eval a-F a ≤ d) (hb : l.eval b-F b ≤ d) :
    l.eval p = F p ∧ (b-a)*l.slope = F b-F a := by
  have h := interpolate l a b w
  rw [←hp] at h
  have havg : d ≤ (1-w)*(l.eval a-F a)+w*(l.eval b-F b) := by linarith only [hd,h,above]
  obtain ⟨h₁,h₂⟩ := saturation hw hw' ha hb havg
  constructor
  · have h₃ : l.eval a = F a+d := by linarith
    have h₄ : l.eval b = F b+d := by linarith
    rw [h₃,h₄] at h
    linarith only [h,hd]
  · unfold Line.eval at h₁ h₂
    linarith only [h₁,h₂]

/-- If an affine competitor covers the endpoints and an actual preset is
optimal at their midpoint, each endpoint regret is at most twice tolerance. -/
theorem segment_factor (actual relaxed : Line) (F : ℝ → ℝ) {a b e : ℝ}
    (nonnegA : F a ≤ actual.eval a) (nonnegB : F b ≤ actual.eval b)
    (mid : actual.eval ((a+b)/2) ≤ relaxed.eval ((a+b)/2))
    (ha : relaxed.eval a-F a ≤ e) (hb : relaxed.eval b-F b ≤ e) :
    max (actual.eval a-F a) (actual.eval b-F b) ≤ 2*e := by
  apply midpoint_bound (sub_nonneg.mpr nonnegA) (sub_nonneg.mpr nonnegB) _ ha hb
  unfold Line.eval at *
  linarith only [mid]

/-- Distinct segments with disjoint interiors cannot charge the same price. -/
theorem repair_count {K q : ℕ} (charged : Finset (Fin K))
    (lo hi : Fin K → ℝ) (values : Fin q → ℝ) (price : charged → Fin q)
    (inside : ∀ i : charged, lo i.val < values (price i) ∧ values (price i) < hi i.val)
    (apart : ∀ i j : Fin K, i ≠ j → hi i ≤ lo j ∨ hi j ≤ lo i) :
    K+charged.card ≤ K+min K q := by
  classical
  apply repair_budget charged price
  intro i j h
  apply Subtype.ext
  apply Classical.byContradiction
  intro ne
  have h₁ := inside i
  have h₂ := inside j
  rw [h] at h₁
  rcases apart i j ne with h₃|h₃ <;> linarith [h₁.1,h₁.2,h₂.1,h₂.2]

/-- Farthest-extension reaches the terminal price in K steps exactly when
a feasible K-step chain exists. The existence of an attained spectral
extension and conversion of a finite cover to a chain are separate obligations. -/
theorem greedy_chain (T : ℝ → ℝ) (mono : Monotone T) (B : ℝ)
    (bounded : ∀ x, x ≤ B → T x ≤ B) (hB : 0 ≤ B) (K : ℕ) :
    (T^[K]) 0 = B ↔ ∃ x : ℕ → ℝ, x 0=0 ∧ x K=B ∧ ∀ i<K, x (i+1) ≤ T (x i) := by
  constructor
  · intro h
    exact ⟨fun i => (T^[i]) 0, rfl, h, fun i _ => by exact (Function.iterate_succ_apply' T i 0).le⟩
  · rintro ⟨x,h0,hK,step⟩
    have dom : ∀ i ≤ K, x i ≤ (T^[i]) 0 := by
      intro i
      induction i with
      | zero => intro _; simpa using h0.le
      | succ i ih =>
        intro hi
        rw [Function.iterate_succ_apply']
        exact (step i (by omega)).trans (mono (ih (by omega)))
    have ub : ∀ i : ℕ, (T^[i]) 0 ≤ B := by
      intro i
      induction i with
      | zero => exact hB
      | succ i ih => rw [Function.iterate_succ_apply']; exact bounded _ ih
    exact le_antisymm (ub K) (hK ▸ dom K le_rfl)

end SpectralMenus
