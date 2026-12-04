import Exactness

namespace SpectralMenus

/-- The least site cost for a fixed preset, with a shared reward.
The witness equations explicitly express the two attained minima. -/
structure SiteCosts (P I : Type*) where
  intercept : P → ℝ
  cost : I → P → ℝ
  cheapest : P → ℝ
  chooseSite : ∀ u, ∃ i, cost i u = cheapest u
  leastSite : ∀ i u, cheapest u ≤ cost i u
  branch : I → ℝ → ℝ
  branchBelow : ∀ i u p, branch i p ≤ intercept u+p*cost i u
  global : ℝ → ℝ
  globalBelow : ∀ i p, global p ≤ branch i p

namespace SiteCosts
variable {P I : Type*} (C : SiteCosts P I)

theorem cheapest_objective (u : P) {p : ℝ} (hp : 0 ≤ p) :
    (∃ i, C.intercept u+p*C.cost i u = C.intercept u+p*C.cheapest u) ∧
    ∀ i, C.intercept u+p*C.cheapest u ≤ C.intercept u+p*C.cost i u := by
  obtain ⟨i,hi⟩ := C.chooseSite u
  exact ⟨⟨i,by rw [hi]⟩,fun j => by linarith [mul_le_mul_of_nonneg_left (C.leastSite j u) hp]⟩

/-- Exact set equality for the active slopes, before the matrix-specific
identification of each active face with a cost interval. -/
theorem active_union {p : ℝ} (hp : 0 < p) :
    {s | ∃ u, C.intercept u+p*C.cheapest u=C.global p ∧ C.cheapest u=s} =
    {s | ∃ i u, C.branch i p=C.global p ∧ C.intercept u+p*C.cost i u=C.branch i p ∧ C.cost i u=s} := by
  ext s
  constructor
  · rintro ⟨u,hu,hs⟩
    obtain ⟨i,hi⟩ := C.chooseSite u
    have b := C.branchBelow i u p
    rw [hi,hu] at b
    have eq := le_antisymm b (C.globalBelow i p)
    exact ⟨i,u,eq,by rw [hi,hu,eq],hi.trans hs⟩
  · rintro ⟨i,u,br,act,hs⟩
    obtain ⟨j,hj⟩ := C.chooseSite u
    have bj := C.branchBelow j u p
    rw [hj] at bj
    have hjlow := (C.globalBelow j p).trans bj
    have eqc : C.cheapest u=C.cost i u := by
      apply le_antisymm (C.leastSite i u)
      by_contra! lt
      nlinarith [mul_pos hp (sub_pos.mpr lt)]
    exact ⟨u,by rw [eqc,act,br],eqc.trans hs⟩

end SiteCosts
end SpectralMenus
