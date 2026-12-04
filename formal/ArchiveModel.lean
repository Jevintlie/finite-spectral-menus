import MinimaxCertificate
import Pencils

open Set Matrix
namespace SpectralMenus.ArchiveModel
open SpectralFamily

structure Data (n : Nat) (S : Type) where
  task : Matrix (Fin n) (Fin n) ℝ
  cost : S → Matrix (Fin n) (Fin n) ℝ
  overhead : S → ℝ

variable {n r : Nat} {S : Type} [Fintype S] [Nonempty S]
abbrev Preset (n r : Nat) := grass (Fin n) r

noncomputable def branch (M : Data n S) (s : S) (P : Preset n r) : Line :=
  ⟨-(M.task*P.val).trace,(M.cost s*P.val).trace+M.overhead s⟩

noncomputable def effective (M : Data n S) (P : Preset n r) : Line :=
  ⟨-(M.task*P.val).trace,sInf ((fun s => (branch M s P).slope) '' univ)⟩

theorem eval_branch (M : Data n S) (s : S) (P : Preset n r) (p : ℝ) :
    (branch M s P).eval p=(Pencils.pencil M.task (M.cost s) p*P.val).trace+p*M.overhead s :=
  (Pencils.pencil_cost ..).symm

theorem choose_site (M : Data n S) (P : Preset n r) :
    ∃ s, effective M P=branch M s P ∧ ∀ t, (branch M s P).slope≤(branch M t P).slope := by
  obtain ⟨s,eq,least⟩ := finite_site_min (fun t => (branch M t P).slope)
  exact ⟨s,by unfold effective; rw [eq]; rfl,least⟩

theorem effective_le (M : Data n S) (s : S) (P : Preset n r) {p : ℝ} (hp : 0≤p) :
    (effective M P).eval p≤(branch M s P).eval p := by
  obtain ⟨t,eq,least⟩ := choose_site M P
  rw [eq]
  exact add_le_add_left (mul_le_mul_of_nonneg_left (least s) hp) _

theorem endpoint_cover (M : Data n S) (P : Preset n r) (s : S) {p v b e : ℝ} (hp : 0≤p)
    (preset_bound : (branch M s P).eval p≤v)
    (floor : ∀ t (Q : Preset n r), b ≤ (Pencils.pencil M.task (M.cost t) p*Q.val).trace+p*M.overhead t)
    (margin : v≤b+e) : Covers (effective M) P p e := by
  intro Q
  obtain ⟨t,ht,_⟩ := choose_site M Q
  rw [ht,eval_branch]
  exact ((effective_le M s P hp).trans preset_bound).trans (margin.trans (add_le_add_right (floor t Q) _))

theorem upper_from_traces (M : Data n S) (P : Preset n r) (s : S) {p a c ea ec : ℝ}
    (hp : 0≤p) (ta : |(M.task*P.val).trace-a|≤ea) (tc : |(M.cost s*P.val).trace-c|≤ec) :
    (branch M s P).eval p≤-(a-ea)+p*(c+ec+M.overhead s) := by
  have l := (abs_le.mp ta).1
  have h := (abs_le.mp tc).2
  exact add_le_add (by linarith : -(M.task*P.val).trace ≤ -(a-ea))
    (mul_le_mul_of_nonneg_left (add_le_add_right (by linarith : (M.cost s*P.val).trace≤c+ec) _) hp)

theorem witness_upper (M : Data n S) {p high : ℝ} (hp : 0≤p) (s : S)
    (hit : ∃ P : Preset n r, (Pencils.pencil M.task (M.cost s) p*P.val).trace+p*M.overhead s≤high) :
    ∃ P : Preset n r, (effective M P).eval p≤high := by
  obtain ⟨P,h⟩ := hit
  exact ⟨P,(effective_le M s P hp).trans ((eval_branch ..).le.trans h)⟩

theorem pair_exclusion (M : Data n S) {a b fa fb e : ℝ} (ab : a<b)
    (A : ∃ U : Preset n r, (effective M U).eval a≤fa)
    (B : ∃ V : Preset n r, (effective M V).eval b≤fb)
    (prices floor : S → ℝ) (inside : ∀ s, prices s ∈ Icc a b)
    (bounds : ∀ s (P : Preset n r),
      floor s ≤ (Pencils.pencil M.task (M.cost s) (prices s)*P.val).trace+prices s*M.overhead s)
    (gaps : ∀ s, let w := (prices s-a)/(b-a); (1-w)*fa+w*fb+e<floor s)
    (P : Preset n r) : ¬ (Covers (effective M) P a e ∧ Covers (effective M) P b e) := by
  obtain ⟨U,ua⟩ := A
  obtain ⟨V,vb⟩ := B
  obtain ⟨s,eq,_⟩ := choose_site M P
  let w := (prices s-a)/(b-a)
  have den := sub_pos.mpr ab
  have hw : UnitPrice w := ⟨div_nonneg (sub_nonneg.mpr (inside s).1) den.le,
    (div_le_one den).mpr (sub_le_sub_right (inside s).2 _)⟩
  have price : (1-w)*a+w*b=prices s := by dsimp [w]; field_simp [den.ne']; ring
  have exc := dual_exclusion (branch M s P) hw (by rw [price,eval_branch]; exact bounds s P) (gaps s)
  rintro ⟨ca,cb⟩
  apply exc
  rw [←eq]
  exact ⟨(ca U).trans (add_le_add_right ua _),(cb V).trans (add_le_add_right vb _)⟩

end SpectralMenus.ArchiveModel
