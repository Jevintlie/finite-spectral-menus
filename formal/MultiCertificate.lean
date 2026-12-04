import ExactFrame
import IntegerDual
import ArchiveFamily

namespace SpectralMenus.MultiCertificate
open ArchiveModel PackedTrace PackedBand ExactFrame

noncomputable def data {S : Type} (n w : Nat) (a : Entries) (c : S → Entries) (b : Int)
    (d : S → ℝ) : Data n S := ⟨matrix n w a b,fun j => matrix n w (c j) b,d⟩

theorem site_floor {S : Type} [Fintype S] [Nonempty S] {n w r k l : Nat}
    (a : Entries) (cost : S → Entries) (offset : S → ℝ) (site : S)
    (base am cm z s t eta : Int) (b c : Columns) (energy : Int)
    (hb : 0<base) (hm : 0<am) (hs : 0<s) (scale : z*(base*am)=s^2)
    (rows : ∀ i<n, IntegerDual.rowError n w k l (IntegerDual.priced a (cost site) am cm z)
      b c t i≤eta) (amount : IntegerDual.energy n k b=energy) (P : Preset n r) :
    ((r:ℝ)*(t-eta)-(energy:ℝ))/(s:ℝ)^2+((cm:ℝ)/am)*offset site ≤
      (branch (data n w a cost base offset) site P).eval ((cm:ℝ)/am) := by
  have h := IntegerDual.lower _ _ _ hs rows P
  rw [amount] at h
  rw [eval_branch]
  change _≤(Pencils.pencil (matrix n w a base) (matrix n w (cost site) base) _*P.val).trace+_
  rw [IntegerDual.pencil_eq n w a (cost site) base am cm z s hb hm hs scale]
  exact add_le_add_right h _

theorem endpoint {S : Type} [Fintype S] [Nonempty S] {n r : Nat} (M : Data n S) (s : S)
    (P : Preset n r) {p e b : ℝ} (hp : 0≤p)
    (own : (branch M s P).eval p≤b+e) (floor : ∀ t (Q : Preset n r), b≤(branch M t Q).eval p) :
    Covers (effective M) P p e := by
  intro Q
  obtain ⟨t,eq,_⟩ := choose_site M Q
  rw [eq]
  exact ((effective_le M s P hp).trans own).trans (add_le_add_right (floor t Q) e)

theorem pair {S : Type} [Fintype S] [Nonempty S] {n r : Nat} (M : Data n S)
    {a b fa fb e : ℝ} (ab : a<b) (sa sb : S) (U V : Preset n r) (ha : 0≤a) (hb : 0≤b)
    (wa : (branch M sa U).eval a≤fa) (wb : (branch M sb V).eval b≤fb)
    (prices floors : S → ℝ) (inside : ∀ s, prices s ∈ Set.Icc a b)
    (bounds : ∀ s (P : Preset n r), floors s≤(branch M s P).eval (prices s))
    (gaps : ∀ s, let w := (prices s-a)/(b-a); (1-w)*fa+w*fb+e<floors s)
    (P : Preset n r) : ¬ (Covers (effective M) P a e ∧ Covers (effective M) P b e) := by
  apply pair_exclusion M ab ⟨U,(effective_le M sa U ha).trans wa⟩
    ⟨V,(effective_le M sb V hb).trans wb⟩ prices floors inside _ gaps P
  intro s Q
  rw [←eval_branch]; exact bounds s Q

end SpectralMenus.MultiCertificate
