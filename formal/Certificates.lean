import Geometry
import Mathlib.Order.Fin.Basic

namespace SpectralMenus

/-- A line below the same affine cost at both endpoints remains below it on
the closed interval. This form keeps the inequalities in the direction used
by the certificate reader. -/
theorem affine_between (l m : Line) {a x b d : ℝ} (ax : a ≤ x) (xb : x ≤ b)
    (ha : l.eval a ≤ m.eval a+d) (hb : l.eval b ≤ m.eval b+d) :
    l.eval x ≤ m.eval x+d := by
  unfold Line.eval at *
  rcases le_total l.slope m.slope with h|h
  · nlinarith [mul_nonneg (sub_nonneg.mpr ax) (sub_nonneg.mpr h)]
  · nlinarith [mul_nonneg (sub_nonneg.mpr xb) (sub_nonneg.mpr h)]

/-- Continuous-price coverage against the lower envelope means the chosen
line costs at most each competitor's cost plus the tolerance. -/
def Covers {P : Type*} (L : P → Line) (u : P) (x d : ℝ) :=
  ∀ v, (L u).eval x ≤ (L v).eval x+d

theorem covers_between {P : Type*} {L : P → Line} {u : P} {a x b d : ℝ}
    (ax : a ≤ x) (xb : x ≤ b) (ha : Covers L u a d) (hb : Covers L u b d) :
    Covers L u x d := fun v => affine_between _ _ ax xb (ha v) (hb v)

/-- Partition endpoint tests suffice for the upper bound. Segments may
overlap provided their union covers the domain. -/
theorem upper_certificate {P : Type*} {K : ℕ} (L : P → Line) (Q : Fin K → P)
    (a b : Fin K → ℝ) (B d : ℝ)
    (span : ∀ x, 0 ≤ x → x ≤ B → ∃ i, a i ≤ x ∧ x ≤ b i)
    (ends : ∀ i, Covers L (Q i) (a i) d ∧ Covers L (Q i) (b i) d) :
    ∀ x, 0 ≤ x → x ≤ B → ∃ i, Covers L (Q i) x d := by
  intro x hx hB
  obtain ⟨i,h₁,h₂⟩ := span x hx hB
  exact ⟨i, covers_between h₁ h₂ (ends i).1 (ends i).2⟩

/-- A lower bound for the fixed site's objective above the endpoint chord
excludes simultaneous endpoint coverage by any preset at that site. -/
theorem dual_exclusion (l : Line) {a b w fa fb low d : ℝ} (hw : UnitPrice w)
    (branch : low ≤ l.eval ((1-w)*a+w*b)) (gap : (1-w)*fa+w*fb+d < low) :
    ¬ (l.eval a ≤ fa+d ∧ l.eval b ≤ fb+d) := by
  rintro ⟨ha,hb⟩
  rw [interpolate] at branch
  have h₁ := mul_le_mul_of_nonneg_left ha (sub_nonneg.mpr hw.2)
  have h₂ := mul_le_mul_of_nonneg_left hb hw.1
  linarith only [branch,gap,h₁,h₂]

/-- Interval acceptance plus adjacent-price exclusion implies the lower
packing bound for every K-menu. -/
theorem lower_certificate {P : Type*} {K : ℕ} (L : P → Line) (Q : Fin K → P)
    (x : Fin (K+1) → ℝ) (order : Monotone x) (d : ℝ)
    (adj : ∀ (i : Fin K) (u : P), ¬ (Covers L u (x i.castSucc) d ∧ Covers L u (x i.succ) d)) :
    ∃ j, ∀ i, ¬ Covers L (Q i) (x j) d := by
  classical
  by_contra! h
  choose f hf using h
  apply witness_obstruction f
  intro i j he
  have separate : ∀ i j : Fin (K+1), i < j → f i ≠ f j := by
    intro i j hij same
    have hi : i.val < K := by omega
    let k : Fin K := ⟨i.val,hi⟩
    have eqi : k.castSucc = i := Fin.ext rfl
    have h₁ : i ≤ k.succ := by change i.val ≤ i.val+1; omega
    have h₂ : k.succ ≤ j := by change i.val+1 ≤ j.val; exact hij
    have right := hf j
    rw [←same] at right
    exact adj k (Q (f i)) ⟨eqi ▸ hf i, covers_between (order h₁) (order h₂) (hf i) right⟩
  exact le_antisymm (le_of_not_gt (fun hj => separate j i hj he.symm))
    (le_of_not_gt (fun hi => separate i j hi he))

end SpectralMenus
