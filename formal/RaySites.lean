import Matrix2

namespace SpectralMenus.RaySites
open Matrix2

structure Data where
  task : Sym
  cost : Bool → Sym
  overhead : Bool → ℝ

noncomputable def L (D : Data) (z : Ray × Bool) : Line :=
  line D.task (D.cost z.2) (D.overhead z.2) z.1

noncomputable def cheap (D : Data) (u : Ray) : Bool := by
  classical exact decide ((L D (u,true)).slope≤(L D (u,false)).slope)

noncomputable def effective (D : Data) (u : Ray) := L D (u,cheap D u)

theorem cheapest_le (D : Data) (u : Ray) (site : Bool) {p : ℝ} (hp : 0≤p) :
    (effective D u).eval p≤(L D (u,site)).eval p := by
  classical
  by_cases h : (L D (u,true)).slope≤(L D (u,false)).slope
  · cases site <;> simp [effective,cheap,h]
    exact add_le_add_left (mul_le_mul_of_nonneg_left h hp) _
  · cases site <;> simp [effective,cheap,h]
    exact add_le_add_left (mul_le_mul_of_nonneg_left (le_of_not_ge h) hp) _

theorem cover (D : Data) {u : Ray} {s : Bool} {p e : ℝ} (hp : 0≤p)
    (h : Covers (L D) (u,s) p e) : Covers (effective D) u p e :=
  fun v => (cheapest_le D u s hp).trans (h (v,cheap D v))

theorem pack (D : Data) {K : Nat} {B e : ℝ}
    (bad : ∀ Q : Fin K → Ray × Bool, ∃ p ∈ Set.Icc 0 B, ∀ i, ¬ Covers (L D) (Q i) p e)
    (Q : Fin K → Ray) : ∃ p ∈ Set.Icc 0 B, ∀ i, ¬ Covers (effective D) (Q i) p e := by
  obtain ⟨p,hp,fail⟩ := bad (fun i => (Q i,cheap D (Q i)))
  refine ⟨p,hp,fun i hits => fail i ?_⟩
  rintro ⟨v,s⟩
  exact (hits v).trans (add_le_add_right (cheapest_le D v s hp.1) e)

end SpectralMenus.RaySites
