import Greedy

open Set
namespace SpectralMenus.MinimaxCertificate
open Greedy

variable {P : Type*} [TopologicalSpace P] [CompactSpace P]

theorem covers_iff (F : Family P) (u : P) (x e : ℝ) :
    Covers F.L u x e ↔ feasible F e u x := by
  constructor
  · intro h
    obtain ⟨v,hv⟩ := F.attain x
    have bound := h v
    rw [hv] at bound
    exact sub_le_iff_le_add'.mpr bound
  · intro h v
    exact (sub_le_iff_le_add'.mp h).trans (add_le_add_right (F.above v x) _)

/-- In a compact attained family a strict witness obstruction gives a
strict bound on the infimum over all K-menus. -/
theorem optimum_bounds (F : Family P) {B lo hi : ℝ} (hB : 0≤B) (hl : 0≤lo) (hh : 0≤hi)
    {K : Nat} (hk : 0<K)
    (lower : ∀ Q : Fin K → P, ∃ x ∈ Icc 0 B, ∀ i, ¬ Covers F.L (Q i) x lo)
    (upper : ∃ Q : Fin K → P, ∀ x ∈ Icc 0 B, ∃ i, Covers F.L (Q i) x hi) :
    lo < optimum F B K ∧ optimum F B K ≤ hi := by
  have link {e : ℝ} (he : 0≤e) := (minimax_greedy F hk hB he).trans (menu_iff F hB he hk).symm
  constructor
  · by_contra! h
    obtain ⟨Q,works⟩ := (link hl).mp h
    obtain ⟨x,hx,fail⟩ := lower Q
    obtain ⟨i,feas⟩ := works x hx
    exact fail i ((covers_iff F _ _ _).mpr feas)
  · obtain ⟨Q,hQ⟩ := upper
    apply (link hh).mpr
    refine ⟨Q,?_⟩
    intro x hx
    obtain ⟨i,works⟩ := hQ x hx
    exact ⟨i,(covers_iff F _ _ _).mp works⟩

end SpectralMenus.MinimaxCertificate
