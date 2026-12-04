import PathRecord
import Certificates

open Matrix
open scoped Matrix
namespace SpectralMenus.PathModel
open PathRecord SturmCheck

abbrev Preset := SpectralFamily.grass (Fin 1024) 2
noncomputable def A := matrix (fun i : Fin 1024 => task i.val) base
noncomputable def C : Bool → LDL.Square 1024
  | false => matrix (fun i => cost0 i.val) base
  | true => matrix (fun i => cost1 i.val) base

-- Encoded from the same archived input as the CSR matrices.
noncomputable def overhead : Bool → ℝ
  | false => 6990413257181621/144115188075855872
  | true => 90183558537879/4503599627370496

noncomputable def branch (s : Bool) (P : Preset) : Line :=
  ⟨-(A*P.val).trace,((C s)*P.val).trace+overhead s⟩
noncomputable def effective (P : Preset) : Line :=
  ⟨-(A*P.val).trace,min (branch false P).slope (branch true P).slope⟩

theorem eval_branch (s : Bool) (P : Preset) (p : ℝ) :
    (branch s P).eval p=((Pencils.pencil A (C s) p)*P.val).trace+p*overhead s :=
  (Pencils.pencil_cost ..).symm

theorem choose_site (P : Preset) : ∃ s, effective P=branch s P := by
  rcases le_total (branch false P).slope (branch true P).slope with h|h
  · exact ⟨false,by unfold effective; rw [min_eq_left h]; rfl⟩
  · exact ⟨true,by unfold effective; rw [min_eq_right h]; rfl⟩

theorem effective_le (s : Bool) (P : Preset) {p : ℝ} (hp : 0≤p) :
    (effective P).eval p ≤ (branch s P).eval p := by
  apply add_le_add_left
  apply mul_le_mul_of_nonneg_left _ hp
  cases s
  · exact min_le_left _ _
  · exact min_le_right _ _

theorem endpoint_cover (P : Preset) (s : Bool) {p v b e : ℝ} (hp : 0≤p)
    (preset_bound : (branch s P).eval p≤v)
    (low : ∀ t (Q : Preset), b ≤ ((Pencils.pencil A (C t) p)*Q.val).trace+p*overhead t)
    (margin : v≤b+e) : Covers effective P p e := by
  intro Q
  obtain ⟨t,ht⟩ := choose_site Q
  rw [ht,eval_branch]
  exact ((effective_le s P hp).trans preset_bound).trans (margin.trans (add_le_add_right (low t Q) _))

theorem witness_upper {p high : ℝ} (hp : 0≤p) (s : Bool)
    (attains : ∃ P : Preset, ((Pencils.pencil A (C s) p)*P.val).trace+p*overhead s ≤ high) :
    ∃ P : Preset, (effective P).eval p≤high := by
  obtain ⟨P,h⟩ := attains
  exact ⟨P,(effective_le s P hp).trans ((eval_branch ..).le.trans h)⟩

theorem site_excludes (s : Bool) (P : Preset) {a b p fa fb low e : ℝ}
    (hab : a<b) (ap : a≤p) (pb : p≤b)
    (branch_bound : low ≤ ((Pencils.pencil A (C s) p)*P.val).trace+p*overhead s)
    (gap : (1-(p-a)/(b-a))*fa+(p-a)/(b-a)*fb+e < low) :
    ¬ ((branch s P).eval a≤fa+e ∧ (branch s P).eval b≤fb+e) := by
  let w := (p-a)/(b-a)
  have den := sub_pos.mpr hab
  have hw : UnitPrice w := ⟨div_nonneg (sub_nonneg.mpr ap) den.le,
    (div_le_one den).mpr (sub_le_sub_right pb _)⟩
  have eq : (1-w)*a+w*b=p := by dsimp [w]; field_simp [den.ne']; ring
  apply dual_exclusion _ hw _ gap
  rw [eq,eval_branch]
  exact branch_bound

theorem both_exclude {a b fa fb e : ℝ} (upperA : ∃ P, (effective P).eval a≤fa)
    (upperB : ∃ P, (effective P).eval b≤fb)
    (each : ∀ s P, ¬ ((branch s P).eval a≤fa+e ∧ (branch s P).eval b≤fb+e))
    (P : Preset) : ¬ (Covers effective P a e ∧ Covers effective P b e) := by
  obtain ⟨U,hu⟩ := upperA
  obtain ⟨V,hv⟩ := upperB
  obtain ⟨s,hs⟩ := choose_site P
  rintro ⟨ha,hb⟩
  apply each s P
  rw [←hs]
  exact ⟨(ha U).trans (add_le_add_right hu _),(hb V).trans (add_le_add_right hv _)⟩

end SpectralMenus.PathModel
