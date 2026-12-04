import Inertia

open Matrix
namespace SpectralMenus.OneSided

theorem cut {n : Nat} {H : Matrix (Fin n) (Fin n) ℝ} (hH : H.IsHermitian)
    (j : Fin n) (t : ℝ) :
    j.val<(Finset.univ.filter fun i => hH.eigenvalues i<t).card ↔
      hH.eigenvalues (Tuple.sort hH.eigenvalues j)<t := by
  rw [←Inertia.count_reindex hH.eigenvalues (Tuple.sort hH.eigenvalues) t]
  exact Inertia.ordered_cut (hH.eigenvalues ∘ Tuple.sort hH.eigenvalues) (Tuple.monotone_sort _) j t

theorem minimum_lower {n r : Nat} (hr : r≤n) {H : Matrix (Fin n) (Fin n) ℝ}
    (hH : H.IsHermitian) (lo : Fin r → ℝ)
    (h : ∀ j, (Finset.univ.filter fun i => hH.eigenvalues i<lo j).card≤j.val) :
    ∀ P : SpectralFamily.grass (Fin n) r, ∑ j, lo j≤(H*P.val).trace := by
  let v (j : Fin r) := hH.eigenvalues (Tuple.sort hH.eigenvalues (Fin.castLE hr j))
  apply (Inertia.minimum_from_ordered hr hH lo v ?_).1
  intro j
  exact ⟨le_of_not_gt (fun bad => (Nat.not_lt.mpr (h j)) ((cut hH (Fin.castLE hr j) _).mpr bad)),le_rfl⟩

theorem minimum_upper {n r : Nat} (hr : r≤n) {H : Matrix (Fin n) (Fin n) ℝ}
    (hH : H.IsHermitian) (hi : Fin r → ℝ)
    (h : ∀ j, j.val<(Finset.univ.filter fun i => hH.eigenvalues i<hi j).card) :
    ∃ P : SpectralFamily.grass (Fin n) r, (H*P.val).trace≤∑ j, hi j := by
  let v (j : Fin r) := hH.eigenvalues (Tuple.sort hH.eigenvalues (Fin.castLE hr j))
  apply (Inertia.minimum_from_ordered hr hH v hi ?_).2
  intro j
  exact ⟨le_rfl,((cut hH (Fin.castLE hr j) _).mp (h j)).le⟩

end SpectralMenus.OneSided
