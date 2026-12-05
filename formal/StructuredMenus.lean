import AlgebraicRegularity
import Pencils
import Mathlib.Data.Finset.Powerset

open Set Matrix
open scoped Matrix
namespace SpectralMenus.StructuredMenus
open Projectors SpectralFamily

private theorem no_gap_between {X : Type*} [TopologicalSpace X]
    (A : Family X) {w : X} {a p b : ℝ} (left : Active A w a)
    (right : Active A w b) (ap : a < p) (pb : p < b) : ¬ Gap A p := by
  have same (u : X) (hu : Active A u p) : (A.L u).slope = (A.L w).slope := by
    have ha := A.above u a
    have hb := A.above u b
    have hm := A.above w p
    rw [← left] at ha
    rw [← right] at hb
    rw [← hu] at hm
    simp only [Line.eval] at ha hb hm
    rcases lt_trichotomy (A.L u).slope (A.L w).slope with h|h|h
    · nlinarith [mul_pos (sub_pos.mpr pb) (sub_pos.mpr h)]
    · exact h
    · nlinarith [mul_pos (sub_pos.mpr ap) (sub_pos.mpr h)]
  rintro ⟨u,v,hu,hv,s,hs,missing⟩
  have eq := (same u hu).trans (same v hv).symm
  exact missing ⟨u,hu,le_antisymm hs.1 (eq ▸ hs.2)⟩

/-- With a finite dictionary attaining the envelope, each interior gap separates
the labels used on its two sides. The statement includes repeated dictionary lines. -/
theorem finite_dictionary_gap_count {X D : Type*} [TopologicalSpace X] [Fintype D]
    (A : Family X) (preset : D → X) {B : ℝ} (hB : 0 ≤ B)
    (hit : ∀ x ∈ Icc 0 B, ∃ i, Active A (preset i) x)
    (G : Finset ℝ) (gaps : ∀ p ∈ G, p ∈ Ioo 0 B ∧ Gap A p) :
    G.card + 1 ≤ Fintype.card D := by
  classical
  have after (p : G) : ∃ x ∈ Icc 0 B, (p : ℝ) < x ∧
      ∀ q ∈ G, (p : ℝ) < q → x < q := by
    let candidates := insert B (G.filter fun q => (p : ℝ) < q)
    have ne : candidates.Nonempty := ⟨B,Finset.mem_insert_self ..⟩
    let y := candidates.min' ne
    have py : (p : ℝ) < y := by
      have mem := Finset.min'_mem candidates ne
      rcases Finset.mem_insert.mp mem with h|h
      · simpa only [y,h] using (gaps p p.property).1.2
      · exact (Finset.mem_filter.mp h).2
    obtain ⟨x,px,xy⟩ := exists_between py
    have yB : y ≤ B := Finset.min'_le _ _ (Finset.mem_insert_self ..)
    refine ⟨x,⟨(gaps p p.property).1.1.le.trans px.le,xy.le.trans yB⟩,px,?_⟩
    intro q hq pq
    exact xy.trans_le (Finset.min'_le _ _ (Finset.mem_insert_of_mem (Finset.mem_filter.mpr ⟨hq,pq⟩)))
  choose x hx px before using after
  choose label active using fun (p : G) => hit (x p) (hx p)
  obtain ⟨first,hfirst⟩ := hit 0 ⟨le_rfl,hB⟩
  have different (p q : G) (pq : (p : ℝ) < q) : label p ≠ label q := by
    intro eq
    have ha := active p
    rw [eq] at ha
    exact no_gap_between A ha (active q) (before p q q.property pq) (px q) (gaps q q.property).2
  have fresh (p : G) : first ≠ label p := by
    intro eq
    rw [eq] at hfirst
    exact no_gap_between A hfirst (active p) (gaps p p.property).1.1 (px p) (gaps p p.property).2
  let f : Option G → D := fun o => o.elim first label
  have inj : Function.Injective f := by
    intro i j eq
    cases i with
    | none =>
      cases j with
      | none => rfl
      | some j => exact (fresh j eq).elim
    | some i =>
      cases j with
      | none => exact (fresh i eq.symm).elim
      | some j =>
        rcases lt_trichotomy (i : ℝ) (j : ℝ) with h|h|h
        · exact (different i j h eq).elim
        · exact congrArg some (Subtype.ext h)
        · exact (different j i h eq.symm).elim
  simpa using Fintype.card_le_of_injective f inj

variable {ι S : Type*} [Fintype ι] [DecidableEq ι] [Fintype S] [Nonempty S]

/-- The physical family for simultaneously orthogonally diagonalized matrices
has at most choose(n,r)-1 interior prices with a missing active slope. -/
theorem common_basis_gap_count (R : Finset ι) (A : Matrix ι ι ℝ)
    (C : S → Matrix ι ι ℝ) (d : S → ℝ) (aSym : A.IsHermitian)
    (cSym : ∀ s, (C s).IsHermitian) (V : Matrix ι ι ℝ)
    (orth : Vᵀ*V = 1) (inv : V*Vᵀ = 1) (a : ι → ℝ) (c : S → ι → ℝ)
    (ha : A = V*diagonal a*Vᵀ) (hc : ∀ s, C s = V*diagonal (c s)*Vᵀ)
    (B : ℝ) (hB : 0 ≤ B) :
    {p ∈ Ioo 0 B | Gap (family R A C d) p}.ncard + 1 ≤
      (Fintype.card ι).choose R.card := by
  classical
  let familySets := (Finset.univ : Finset ι).powersetCard R.card
  have card (T : familySets) : T.val.card = R.card := (Finset.mem_powersetCard.mp T.property).2
  let preset (T : familySets) : grass ι R.card := by
    have h := conjugate (selected T.val).1 (V := Vᵀ) (by simpa using orth)
    simp only [Matrix.transpose_transpose] at h
    exact ⟨_,h.1,h.2.trans ((selected T.val).2.trans (by rw [card]))⟩
  let F := family R A C d
  have hit (p : ℝ) (hp : p ∈ Icc 0 B) : ∃ T, Active F (preset T) p := by
    obtain ⟨_,P,s,hP⟩ := objective_identity R A C d p hp.1
    let v (i : ι) := -a i + p*c s i
    obtain ⟨T,hT,b,lo,hi⟩ := Pencils.bottom_selection v R.card (Finset.card_le_univ _)
    let t : familySets := ⟨T,Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _,hT⟩⟩
    let Q := preset t
    have diagH : Pencils.pencil A (C s) p = V * diagonal v * Vᵀ := by
      have diagv : diagonal v = -(diagonal a) + p • diagonal (c s) := by
        ext i j
        by_cases eq : i=j
        · subst j; simp [v]
        · simp [Matrix.diagonal_apply_ne _ eq,eq,Matrix.smul_apply]
      rw [Pencils.pencil,ha,hc,diagv,Matrix.mul_add,Matrix.add_mul]
      rw [Matrix.mul_neg,Matrix.neg_mul,Matrix.mul_smul,Matrix.smul_mul]
    have cancel : Vᵀ*Q.val*V = diagonal (mark T) := by
      change Vᵀ*(V*diagonal (mark T)*Vᵀ)*V = _
      calc
        _ = (Vᵀ*V)*diagonal (mark T)*(Vᵀ*V) := by simp only [Matrix.mul_assoc]
        _ = _ := by rw [orth,Matrix.one_mul,Matrix.mul_one]
    have hcon := conjugate P.property.1 inv
    have lb := (cutoff hcon.1 v T b (hcon.2.trans (by rw [P.property.2,hT])) lo hi).1
    have cmp : (Pencils.pencil A (C s) p * Q.val).trace ≤
        (Pencils.pencil A (C s) p * P.val).trace := by
      rw [trace_in_basis diagH,trace_in_basis (P := P.val) diagH,cancel,
        Matrix.diagonal_mul_diagonal,Matrix.trace_diagonal]
      simpa [mark,mul_ite] using lb
    obtain ⟨i,heq,hle⟩ := finite_site_min (fun j => (C j*Q.val).trace+d j)
    refine ⟨t,le_antisymm ?_ (F.above Q p)⟩
    change -(A*Q.val).trace+p*sInf ((fun j => (C j*Q.val).trace+d j) '' univ) ≤ _
    rw [heq]
    calc
      _ ≤ -(A*Q.val).trace+p*((C s*Q.val).trace+d s) :=
        add_le_add_left (mul_le_mul_of_nonneg_left (hle s) hp.1) _
      _ ≤ -(A*P.val).trace+p*((C s*P.val).trace+d s) := by
        rw [← Pencils.pencil_cost,← Pencils.pencil_cost]
        exact add_le_add_right cmp _
      _ = _ := hP.symm
  have fin := AlgebraicRegularity.physical_gaps_finite R aSym cSym d B
  have count := finite_dictionary_gap_count F preset hB hit fin.toFinset
    (fun p hp => fin.mem_toFinset.mp hp)
  rw [Set.ncard_eq_toFinset_card _ fin]
  simpa [familySets,Finset.card_powersetCard] using count

end SpectralMenus.StructuredMenus
