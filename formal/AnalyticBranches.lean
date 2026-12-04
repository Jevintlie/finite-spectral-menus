import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Calculus.Deriv.Mul
import Geometry

open Set Filter
open scoped Topology

namespace SpectralMenus

theorem finite_collisions {U C : Set ℝ} {f g : ℝ → ℝ}
    (hu : IsPreconnected U) (hc : IsCompact C) (sub : C ⊆ U)
    (hf : AnalyticOnNhd ℝ f U) (hg : AnalyticOnNhd ℝ g U)
    (distinct : ¬ EqOn f g U) : {x ∈ C | f x=g x}.Finite := by
  by_contra inf
  obtain ⟨p,hp,acc⟩ := Set.Infinite.exists_accPt_of_subset_isCompact inf hc
    (show {x ∈ C | f x=g x} ⊆ C from fun _ h => h.1)
  apply distinct (hf.eqOn_of_preconnected_of_frequently_eq hg hu (sub hp) ?_)
  apply frequently_nhdsWithin_iff.mpr
  exact (accPt_iff_frequently.mp acc).mono fun x hx => ⟨hx.2.2,hx.1⟩

/-- The lower envelope of a finite family of analytic functions has only
finitely many interior nondifferentiability points on a compact price set.
Duplicate analytic functions are allowed. -/
theorem finite_singular_envelope {ι : Type*} [Finite ι] (f : ι → ℝ → ℝ)
    (F : ℝ → ℝ) {U C : Set ℝ} (op : IsOpen U) (hu : IsPreconnected U)
    (hc : IsCompact C) (sub : C ⊆ U) (analytic : ∀ i, AnalyticOnNhd ℝ (f i) U)
    (attain : ∀ x ∈ U, ∃ i, F x=f i x) (below : ∀ x ∈ U, ∀ i, F x ≤ f i x) :
    {x ∈ C | ¬ DifferentiableAt ℝ F x}.Finite := by
  classical
  let bad (i j : ι) := {x ∈ C | f i x=f j x ∧ ¬ EqOn (f i) (f j) U}
  have finiteBad : ∀ i j, (bad i j).Finite := by
    intro i j
    by_cases h : EqOn (f i) (f j) U
    · simp [bad,h]
    · exact (finite_collisions hu hc sub (analytic i) (analytic j) h).subset
        fun _ hx => ⟨hx.1,hx.2.1⟩
  apply (Set.finite_iUnion fun i => Set.finite_iUnion (finiteBad i)).subset
  intro p hp
  by_contra outside
  obtain ⟨i,hi⟩ := attain p (sub hp.1)
  have each (j : ι) : ∀ᶠ x in 𝓝 p, f i x ≤ f j x := by
    rcases (below p (sub hp.1) j).lt_or_eq with lt|eq
    · rw [hi] at lt
      exact (((analytic i p (sub hp.1)).continuousAt).eventually_lt
        ((analytic j p (sub hp.1)).continuousAt) lt).mono fun _ h => h.le
    · have same : EqOn (f i) (f j) U := by
        by_contra h
        exact outside (mem_iUnion.mpr ⟨i,mem_iUnion.mpr ⟨j,hp.1,hi.symm.trans eq,h⟩⟩)
      filter_upwards [op.mem_nhds (sub hp.1)] with x hx
      exact (same hx).le
  have localEq : F =ᶠ[𝓝 p] f i := by
    filter_upwards [eventually_all.mpr each,op.mem_nhds (sub hp.1)] with x hx hU
    obtain ⟨j,hj⟩ := attain x hU
    exact le_antisymm (below x hU i) (hj ▸ hx j)
  exact hp.2 (((analytic i p (sub hp.1)).differentiableAt).congr_of_eventuallyEq localEq)

theorem active_slope (l : Line) {F : ℝ → ℝ} {p : ℝ}
    (diff : DifferentiableAt ℝ F p) (active : l.eval p = F p)
    (dominates : ∀ᶠ x in 𝓝 p, F x ≤ l.eval x) : l.slope = deriv F p := by
  have dl : HasDerivAt l.eval l.slope p := by
    change HasDerivAt (fun x : ℝ => l.intercept+x*l.slope) l.slope p
    simpa using (((hasDerivAt_id p).mul_const l.slope).const_add l.intercept)
  have lm : IsLocalMin (fun x => l.eval x-F x) p := by
    filter_upwards [dominates] with x hx
    simpa [active] using sub_nonneg.mpr hx
  exact sub_eq_zero.mp (lm.hasDerivAt_eq_zero (dl.sub diff.hasDerivAt))

/-- Applies to spectra once analytic branches for the site pencils and
their lower envelope representation have been established. -/
theorem finite_active_slope_gaps {ι P : Type*} [Finite ι] (f : ι → ℝ → ℝ)
    (L : P → Line) (F : ℝ → ℝ) {U C : Set ℝ} (op : IsOpen U) (hu : IsPreconnected U)
    (hc : IsCompact C) (sub : C ⊆ U) (analytic : ∀ i, AnalyticOnNhd ℝ (f i) U)
    (attain : ∀ x ∈ U, ∃ i, F x=f i x) (below : ∀ x ∈ U, ∀ i, F x ≤ f i x)
    (lower : ∀ x ∈ C, ∀ u, F x ≤ (L u).eval x) :
    {p ∈ interior C | ∃ u v : P, (L u).eval p=F p ∧ (L v).eval p=F p ∧
      ∃ s ∈ Icc (L u).slope (L v).slope,
        ¬ ∃ z : P, (L z).eval p=F p ∧ (L z).slope=s}.Finite := by
  apply (finite_singular_envelope f F op hu hc sub analytic attain below).subset
  rintro p ⟨hp,u,v,au,av,s,hs,miss⟩
  refine ⟨interior_subset hp, fun diff => ?_⟩
  have dom (w : P) : ∀ᶠ x in 𝓝 p, F x ≤ (L w).eval x := by
    filter_upwards [mem_interior_iff_mem_nhds.mp hp] with x hx
    exact lower x hx w
  have su := active_slope (L u) diff au (dom u)
  have sv := active_slope (L v) diff av (dom v)
  exact miss ⟨u,au,le_antisymm hs.1 (hs.2.trans (sv.trans su.symm).le)⟩

end SpectralMenus
