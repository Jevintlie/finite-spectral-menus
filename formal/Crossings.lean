import MinimaxCertificate
import Mathlib.Topology.Order.IntermediateValue

open Set
namespace SpectralMenus.Crossings

noncomputable def root (f g : Line) := (g.intercept-f.intercept)/(f.slope-g.slope)

theorem tie_root {f g : Line} {p : ℝ} (s : f.slope≠g.slope) (h : f.eval p=g.eval p) :
    p=root f g := by
  unfold root
  apply (eq_div_iff (sub_ne_zero.mpr s)).mpr
  unfold Line.eval at h
  linarith

noncomputable def candidates {K : Nat} (L : Fin K → Line) (B : ℝ) : Finset ℝ :=
  insert 0 (insert B (((Finset.univ.product Finset.univ).filter (fun ij =>
    (L ij.1).slope≠(L ij.2).slope)).image (fun ij => root (L ij.1) (L ij.2))
    |>.filter (fun p => 0≤p ∧ p≤B)))

theorem tie_mem {K : Nat} (L : Fin K → Line) (B : ℝ) (i j : Fin K) {p : ℝ}
    (hp : p ∈ Icc 0 B) (s : (L i).slope≠(L j).slope) (h : (L i).eval p=(L j).eval p) :
    p ∈ candidates L B := by
  apply Finset.mem_insert_of_mem
  apply Finset.mem_insert_of_mem
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_image.mpr ⟨(i,j),Finset.mem_filter.mpr ⟨by simp,s⟩,
    (tie_root s h).symm⟩,hp⟩

theorem adjacent {D : Finset ℝ} {x B : ℝ} (z : 0∈D) (endp : B∈D) (hx : x ∈ Icc 0 B) :
    ∃ l ∈ D, ∃ r ∈ D, l≤x ∧ x≤r ∧ ∀ p ∈ D, ¬(l<p ∧ p<r) := by
  let low := D.filter (· ≤ x)
  let high := D.filter (x ≤ ·)
  have hl : low.Nonempty := ⟨0,Finset.mem_filter.mpr ⟨z,hx.1⟩⟩
  have hr : high.Nonempty := ⟨B,Finset.mem_filter.mpr ⟨endp,hx.2⟩⟩
  have a := Finset.mem_filter.mp (low.max'_mem hl)
  have b := Finset.mem_filter.mp (high.min'_mem hr)
  refine ⟨_,a.1,_,b.1,a.2,b.2,?_⟩
  intro p hp
  rintro ⟨lt,gt⟩
  rcases le_total p x with h|h
  · exact (not_le_of_gt lt) (Finset.le_max' _ _ (Finset.mem_filter.mpr ⟨hp,h⟩))
  · exact (not_le_of_gt gt) (Finset.min'_le _ _ (Finset.mem_filter.mpr ⟨hp,h⟩))

theorem dominates_ends {f g : Line} {l m r : ℝ} (lm : l<m) (mr : m<r)
    (cheap : f.eval m≤g.eval m)
    (no_tie : ∀ p ∈ Ioo l r, f.slope≠g.slope → f.eval p≠g.eval p) :
    f.eval l≤g.eval l ∧ f.eval r≤g.eval r := by
  let d (p : ℝ) := f.eval p-g.eval p
  have cont : Continuous d := (continuous_const.add (continuous_id.mul continuous_const)).sub
    (continuous_const.add (continuous_id.mul continuous_const))
  have zero : d m≤0 := sub_nonpos.mpr cheap
  have slopes (p : ℝ) (h : 0<d p) : f.slope≠g.slope := by
    intro eq
    have flat : d p=d m := by simp [d,Line.eval,eq]
    linarith
  constructor
  · apply le_of_not_gt; intro bad
    have h : 0<d l := sub_pos.mpr bad
    obtain ⟨p,hp,eq⟩ := intermediate_value_Icc' lm.le cont.continuousOn
      (show (0:ℝ)∈Icc (d m) (d l) from ⟨zero,h.le⟩)
    have ne : p≠l := by rintro rfl; linarith
    exact no_tie p ⟨lt_of_le_of_ne hp.1 ne.symm,hp.2.trans_lt mr⟩ (slopes l h) (sub_eq_zero.mp eq)
  · apply le_of_not_gt; intro bad
    have h : 0<d r := sub_pos.mpr bad
    obtain ⟨p,hp,eq⟩ := intermediate_value_Icc mr.le cont.continuousOn
      (show (0:ℝ)∈Icc (d m) (d r) from ⟨zero,h.le⟩)
    have ne : p≠r := by rintro rfl; linarith
    exact no_tie p ⟨lm.trans_le hp.1,lt_of_le_of_ne hp.2 ne⟩ (slopes r h) (sub_eq_zero.mp eq)

variable {P : Type*} [TopologicalSpace P]

/-- Checking the endpoints and the in-domain intersections of distinct-slope
menu lines certifies a continuous-price regret threshold. Coincident lines
and ties at either endpoint are allowed. -/
theorem finite_test (F : Family P) {K : Nat} (hk : 0<K) (Q : Fin K → P) {B e : ℝ} (hB : 0≤B) :
    MenuOK F.F (fun i => F.L (Q i)) B e ↔
    ∀ p ∈ candidates (fun i => F.L (Q i)) B, ∃ i, (F.L (Q i)).eval p-F.F p≤e := by
  let L := fun i => F.L (Q i)
  let D := candidates L B
  have domain (p) (hp : p∈D) : p ∈ Icc 0 B := by
    rcases Finset.mem_insert.mp hp with rfl|hp
    · exact ⟨le_rfl,hB⟩
    rcases Finset.mem_insert.mp hp with rfl|hp
    · exact ⟨hB,le_rfl⟩
    exact (Finset.mem_filter.mp hp).2
  constructor
  · intro h p hp; exact h p (domain _ hp)
  · intro test x hx
    by_cases mem : x∈D
    · exact test x mem
    obtain ⟨l,hl,r,hr,lx,xr,gap⟩ := adjacent (D:=D) (by simp [D,candidates]) (by simp [D,candidates]) hx
    have lr : l<r := lt_of_le_of_ne (lx.trans xr) (by
      intro eq; have ex : x=l := le_antisymm (xr.trans_eq eq.symm) lx; exact mem (ex.symm ▸ hl))
    let m := (l+r)/2
    have lm : l<m := by dsimp [m]; linarith
    have mr : m<r := by dsimp [m]; linarith
    obtain ⟨i,_,cheapest⟩ := Finset.exists_min_image (Finset.univ : Finset (Fin K))
      (fun j => (L j).eval m) ⟨⟨0,hk⟩,Finset.mem_univ _⟩
    have ends (j : Fin K) := dominates_ends lm mr (cheapest j (Finset.mem_univ _)) (by
      intro p hp s tie
      have inD := tie_mem L B i j ⟨(domain l hl).1.trans hp.1.le,hp.2.le.trans (domain r hr).2⟩ s tie
      exact gap _ inD hp)
    obtain ⟨u,hu⟩ := test l hl
    obtain ⟨v,hv⟩ := test r hr
    apply Exists.intro i
    apply Greedy.between F lx xr
    · exact (sub_le_sub_right (ends u).1 _).trans hu
    · exact (sub_le_sub_right (ends v).2 _).trans hv

end SpectralMenus.Crossings
