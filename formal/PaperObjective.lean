import ArchiveFamily
import Values

open Set Matrix
namespace SpectralMenus.PaperObjective
open ArchiveModel

variable {n r : ℕ} {S : Type} [Fintype S] [Nonempty S]

/-- Cost at a named site, stated in terms of the input matrices. -/
def siteCost (M : Data n S) (P : Preset n r) (s : S) (p : ℝ) : ℝ :=
  -(M.task * P.val).trace + p * ((M.cost s * P.val).trace + M.overhead s)

noncomputable def presetCost (M : Data n S) (P : Preset n r) (p : ℝ) : ℝ :=
  sInf (range (fun s => siteCost M P s p))

noncomputable def adaptive (M : Data n S) (r : ℕ) (p : ℝ) : ℝ :=
  sInf (range (fun P : Preset n r => presetCost M P p))

noncomputable def menuLoss (M : Data n S) {K : ℕ} (Q : Fin K → Preset n r) (B : ℝ) : ℝ :=
  sSup ((fun p => sInf (range (fun i => presetCost M (Q i) p - adaptive M r p))) '' Icc 0 B)

noncomputable def bestMenu (M : Data n S) (r K : ℕ) (B : ℝ) : ℝ :=
  sInf (range (fun Q : Fin K → Preset n r => menuLoss M Q B))

theorem presetCost_eq (M : Data n S) (P : Preset n r) {p : ℝ} (hp : 0 ≤ p) :
    presetCost M P p = (effective M P).eval p := by
  obtain ⟨s, hs, _⟩ := choose_site M P
  apply IsLeast.csInf_eq
  refine ⟨⟨s, ?_⟩, ?_⟩
  · rw [hs]; rfl
  · rintro _ ⟨t,rfl⟩
    exact effective_le M t P hp

/-- A permitted rank always has a projector: select the first r coordinates. -/
theorem preset_nonempty (h : r ≤ n) : Nonempty (Preset n r) := by
  let T := Finset.univ.map (Fin.castLEEmb h)
  have size : T.card = r := by simp [T]
  exact ⟨size ▸ SpectralFamily.diagPreset T⟩

theorem preset_rank (P : Preset n r) : P.val.rank = r := by
  exact_mod_cast (Projectors.trace_eq_rank P.property.1).symm.trans P.property.2

variable [Nonempty (Preset n r)]

theorem adaptive_eq (M : Data n S) {p : ℝ} (hp : 0 ≤ p) :
    adaptive M r p = (family (r := r) M).F p := by
  apply IsLeast.csInf_eq
  obtain ⟨P,h⟩ := (family (r := r) M).attain p
  refine ⟨⟨P, (presetCost_eq M P hp).trans h⟩, ?_⟩
  rintro _ ⟨Q,rfl⟩
  change _ ≤ presetCost M Q p
  rw [presetCost_eq M Q hp]
  exact (family M).above Q p

theorem menuLoss_eq (M : Data n S) {K : ℕ} (Q : Fin K → Preset n r) (B : ℝ) :
    menuLoss M Q B = Greedy.loss (family M) Q B := by
  unfold menuLoss Greedy.loss
  congr 1
  apply image_congr
  intro p hp
  simp only [Greedy.cheapest, Greedy.regretAt, image_univ, adaptive_eq M hp.1]
  congr 1
  apply congrArg range
  funext i
  rw [presetCost_eq M _ hp.1, family_line]

theorem bestMenu_eq (M : Data n S) (K : ℕ) (B : ℝ) :
    bestMenu M r K B = Greedy.optimum (family (r := r) M) B K := by
  simp only [bestMenu, Greedy.optimum, menuLoss_eq, image_univ]

/-- The minimum is achieved by a tuple fixed before the price is quantified. -/
theorem bestMenu_attained (M : Data n S) (K : ℕ) (B : ℝ) :
    ∃ Q : Fin K → Preset n r, menuLoss M Q B = bestMenu M r K B ∧
      ∀ T : Fin K → Preset n r, bestMenu M r K B ≤ menuLoss M T B := by
  let A := family (r := r) M
  have c : Continuous (fun Q : Fin K → Preset n r => Greedy.loss A Q B) :=
    isCompact_Icc.continuous_sSup (Greedy.continuous_cheapest A K)
  obtain ⟨Q,_,eq,lb⟩ := isCompact_univ.exists_sInf_image_eq_and_le univ_nonempty c.continuousOn
  simp only [menuLoss_eq, bestMenu_eq]
  exact ⟨Q,eq.symm,fun T => eq.le.trans (lb T (mem_univ _))⟩

theorem tolerance_iff (M : Data n S) {K : ℕ} (hK : 0 < K) {B : ℝ} (hB : 0 ≤ B)
    (Q : Fin K → Preset n r) (e : ℝ) :
    menuLoss M Q B ≤ e ↔ ∀ p ∈ Icc 0 B, ∃ i, presetCost M (Q i) p - adaptive M r p ≤ e := by
  rw [menuLoss_eq, Greedy.loss_le _ hK _ hB]
  unfold MenuOK
  apply forall_congr'
  intro p
  apply forall_congr'
  intro hp
  simp only [adaptive_eq M hp.1, presetCost_eq M _ hp.1, family_line]

/-- The least feasible tolerance, with every decision explicitly quantified. -/
theorem least_fixed_tolerance (M : Data n S) {K : ℕ} (hK : 0 < K) {B : ℝ} (hB : 0 ≤ B) :
    IsLeast {e : ℝ | ∃ Q : Fin K → Preset n r, ∀ p ∈ Icc 0 B, ∃ i,
      presetCost M (Q i) p - adaptive M r p ≤ e} (bestMenu M r K B) := by
  obtain ⟨Q,attains,lower⟩ := bestMenu_attained (r := r) M K B
  refine ⟨⟨Q,(tolerance_iff M hK hB Q _).mp attains.le⟩,?_⟩
  rintro e ⟨T,works⟩
  exact (lower T).trans ((tolerance_iff M hK hB T e).mpr works)

/-- What happens if we grant a fresh projector at each price? -/
theorem price_first (M : Data n S) {B : ℝ} (hB : 0 ≤ B) :
    IsLeast {e : ℝ | ∀ p ∈ Icc 0 B, ∃ P : Preset n r, presetCost M P p - adaptive M r p ≤ e} 0 := by
  constructor
  · intro p hp
    obtain ⟨P,h⟩ := (family (r := r) M).attain p
    exact ⟨P, by rw [presetCost_eq M _ hp.1, adaptive_eq M hp.1, ← family_line, h, sub_self]⟩
  · intro e he
    obtain ⟨P,h⟩ := he 0 ⟨le_rfl,hB⟩
    rw [presetCost_eq M _ le_rfl, adaptive_eq M le_rfl] at h
    exact (sub_nonneg.mpr ((family M).above P 0)).trans h

theorem factor_two (M : Data n S) {K : ℕ} (hK : 0 < K) {B : ℝ} (hB : 0 ≤ B) :
    let A := family (r := r) M
    let relaxed := Values.value A.F (Relaxed A.L) B K
    let supported := Values.value A.F (Values.supported A B) B K
    relaxed ≤ bestMenu M r K B ∧ bestMenu M r K B ≤ supported ∧ supported ≤ 2 * relaxed := by
  dsimp only
  rw [bestMenu_eq, ← Values.actual_minimax _ hB hK]
  obtain ⟨lo, hi⟩ := Values.nested (family (r := r) M) hB hK
  exact ⟨lo, hi, Values.factor_two _ hB hK⟩

/-- The inductive mixing rule describes exactly Mathlib's convex hull in coefficient space. -/
theorem relaxed_iff_convexHull {X : Type*} (L : X → Line) (l : Line) :
    Relaxed L l ↔ (l.intercept,l.slope) ∈
      convexHull ℝ (range (fun u => ((L u).intercept,(L u).slope))) := by
  let C := range (fun u => ((L u).intercept,(L u).slope))
  constructor
  · intro h
    induction h with
    | preset u => exact subset_convexHull ℝ C ⟨u,rfl⟩
    | combine hl hm hw il im =>
      exact (convex_convexHull ℝ C) il im (sub_nonneg.mpr hw.2) hw.1 (sub_add_cancel _ _)
  · intro h
    let T : Set (ℝ × ℝ) := {z | Relaxed L ⟨z.1,z.2⟩}
    have contains : C ⊆ T := by
      rintro _ ⟨u,rfl⟩
      exact Relaxed.preset u
    have closed : Convex ℝ T := by
      intro x hx y hy a b ha hb hab
      have w : UnitPrice b := ⟨hb, by linarith⟩
      have ab : a = 1-b := by linarith
      subst a
      exact Relaxed.combine hx hy w
    exact convexHull_min contains closed h

def globallyOptimal (M : Data n S) (B : ℝ) (P : Preset n r) :=
  ∃ p ∈ Icc 0 B, presetCost M P p = adaptive M r p

theorem globallyOptimal_iff (M : Data n S) (B : ℝ) (P : Preset n r) :
    globallyOptimal M B P ↔ Supported (family M) B P := by
  unfold globallyOptimal Supported Active
  apply exists_congr
  intro p
  by_cases hp : p ∈ Icc 0 B
  · simp only [hp, true_and, presetCost_eq M _ hp.1, adaptive_eq M hp.1, family_line]
  · simp [hp]

end SpectralMenus.PaperObjective
