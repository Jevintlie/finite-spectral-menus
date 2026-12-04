import SpectralFamily
import AnalyticBranches
import Repair

open Matrix Set
open scoped Matrix
namespace SpectralMenus.Pencils
open Projectors SpectralFamily

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Select the bottom r values without choosing an ordering within repeated values. -/
theorem bottom_selection (v : ι → ℝ) (r : ℕ) (hr : r ≤ Fintype.card ι) :
    ∃ S : Finset ι, S.card = r ∧ ∃ c : ℝ, (∀ i ∈ S, v i ≤ c) ∧ (∀ i ∉ S, c ≤ v i) := by
  classical
  induction r with
  | zero =>
    by_cases ne : (Finset.univ : Finset ι).Nonempty
    · obtain ⟨i,_,low⟩ := Finset.univ.exists_min_image v ne
      exact ⟨∅,rfl,v i,by simp,fun j _ => low j (Finset.mem_univ _)⟩
    · exact ⟨∅,rfl,0,by simp,fun j _ => (ne ⟨j,Finset.mem_univ _⟩).elim⟩
  | succ r ih =>
    obtain ⟨S,card,c,low,high⟩ := ih (by omega)
    have ne : Sᶜ.Nonempty := by
      apply Finset.card_pos.mp
      rw [Finset.card_compl,card]
      omega
    obtain ⟨j,hj,least⟩ := Sᶜ.exists_min_image v ne
    have out := Finset.mem_compl.mp hj
    refine ⟨insert j S,by simp [out,card],v j,?_,?_⟩
    · intro i hi
      rcases Finset.mem_insert.mp hi with rfl|inside
      · exact le_rfl
      · exact (low i inside).trans (high j out)
    · intro i hi
      exact least i (Finset.mem_compl.mpr fun mem => hi (Finset.mem_insert_of_mem mem))

/-- For every admissible rank, minimizing the matrix trace and taking the least
sum of that many eigenvalues agree, including ties, rank zero, and full rank. -/
theorem eigenvalue_minimum {H : Matrix ι ι ℝ} (hH : H.IsHermitian) (r : ℕ)
    (hr : r ≤ Fintype.card ι) :
    ∃ S : Finset ι, S.card = r ∧
      (∀ T : Finset ι, T.card = r → ∑ i ∈ S, hH.eigenvalues i ≤ ∑ i ∈ T, hH.eigenvalues i) ∧
      (∀ P : grass ι r, ∑ i ∈ S, hH.eigenvalues i ≤ (H*P.val).trace) ∧
      ∃ P : grass ι r, (H*P.val).trace = ∑ i ∈ S, hH.eigenvalues i := by
  obtain ⟨S,card,c,lo,hi⟩ := bottom_selection hH.eigenvalues r hr
  have lower (P : grass ι r) : ∑ i ∈ S, hH.eigenvalues i ≤ (H*P.val).trace :=
    (spectral_cutoff hH P.property.1 S c (by rw [P.property.2,card]) lo hi).1
  refine ⟨S,card,?_,lower,?_⟩
  · intro T tc
    obtain ⟨Q,hQ,tr,val⟩ := spectral_attainment hH T
    exact (lower ⟨Q,hQ,tc ▸ tr⟩).trans_eq val
  · obtain ⟨Q,hQ,tr,val⟩ := spectral_attainment hH S
    exact ⟨⟨Q,hQ,card ▸ tr⟩,val⟩

def pencil (A C : Matrix ι ι ℝ) (p : ℝ) := -A + p • C

omit [Fintype ι] [DecidableEq ι] in
theorem symmetric_pencil {A C : Matrix ι ι ℝ} (a : A.IsHermitian) (c : C.IsHermitian)
    (p : ℝ) : (pencil A C p).IsHermitian := by
  apply a.neg.add
  simpa [Matrix.IsHermitian,Matrix.conjTranspose_smul] using congrArg (p • ·) c.eq

theorem pencil_cost (A C P : Matrix ι ι ℝ) (p d : ℝ) :
    ((pencil A C p)*P).trace + p*d = -(A*P).trace + p*((C*P).trace+d) := by
  simp [pencil,Matrix.add_mul,Matrix.smul_mul,Matrix.neg_mul,Matrix.trace_add,
    Matrix.trace_neg,Matrix.trace_smul]; ring

/-- The physical price curve is exactly the minimum over sites and rank-sized
index sets of pencil eigenvalues. No analytic parameterization is assumed. -/
theorem spectral_curve {I : Type*} [Fintype I] [Nonempty I] (R : Finset ι)
    {A : Matrix ι ι ℝ} {C : I → Matrix ι ι ℝ} (a : A.IsHermitian) (c : ∀ i, (C i).IsHermitian)
    (d : I → ℝ) (p : ℝ) (hp : 0 ≤ p) :
    let F := (family R A C d).F p
    let cost := fun (i : I) (T : Finset ι) =>
      (∑ j ∈ T, (symmetric_pencil a (c i) p).eigenvalues j) + p*d i
    (∀ i T, T.card = R.card → F ≤ cost i T) ∧ ∃ i T, T.card = R.card ∧ F = cost i T := by
  let F := (family R A C d).F p
  obtain ⟨below,⟨u,i,att⟩⟩ := objective_identity R A C d p hp
  have bound (j : I) (T : Finset ι) (card : T.card = R.card) :
      F ≤ (∑ k ∈ T, (symmetric_pencil a (c j) p).eigenvalues k) + p*d j := by
    obtain ⟨Q,hQ,tr,val⟩ := spectral_attainment (symmetric_pencil a (c j) p) T
    let z : grass ι R.card := ⟨Q,hQ,card ▸ tr⟩
    have b := below z j
    rw [←pencil_cost] at b
    exact b.trans_eq (congrArg (· + p*d j) val)
  refine ⟨bound,?_⟩
  obtain ⟨S,cs,_,lo,_⟩ := eigenvalue_minimum (symmetric_pencil a (c i) p) R.card R.card_le_univ
  refine ⟨i,S,cs,le_antisymm (bound i S cs) ?_⟩
  rw [←pencil_cost] at att
  exact (add_le_add_right (lo u) _).trans att.symm.le

/-- Only the analytic labeling of each pencil is supplied. The finite branch
family for the actual minimum, its analyticity and the slope-gap conclusion
are derived. The label permutation may change at each price and each site. -/
theorem finite_gaps_of_analytic_eigenvalues {I : Type*} [Fintype I] [Nonempty I] (R : Finset ι)
    {A : Matrix ι ι ℝ} {C : I → Matrix ι ι ℝ} (a : A.IsHermitian) (c : ∀ i, (C i).IsHermitian)
    (d : I → ℝ) (B : ℝ) {U : Set ℝ} (op : IsOpen U) (conn : IsPreconnected U)
    (sub : Icc 0 B ⊆ U) (branch : I → ι → ℝ → ℝ)
    (analytic : ∀ i j, AnalyticOnNhd ℝ (branch i j) U)
    (spectrum : ∀ i p, p ∈ Icc 0 B → ∃ σ : Equiv.Perm ι, ∀ j,
      branch i j p = (symmetric_pencil a (c i) p).eigenvalues (σ j)) :
    {p ∈ Ioo 0 B | Gap (family R A C d) p}.Finite := by
  classical
  let J := I × {T : Finset ι // T.card = R.card}
  letI : Nonempty J := ⟨Classical.choice (inferInstance : Nonempty I),R,rfl⟩
  let f (j : J) (p : ℝ) := (∑ k ∈ j.2.val, branch j.1 k p) + p*d j.1
  have an (j : J) : AnalyticOnNhd ℝ (f j) U := by
    intro x hx
    exact (j.2.val.analyticAt_sum fun k _ => analytic j.1 k x hx).add
      (analyticAt_id.mul analyticAt_const)
  let E (p : ℝ) := sInf ((fun j : J => f j p) '' univ)
  have least (p : ℝ) : ∃ j, E p = f j p ∧ ∀ i, f j p ≤ f i p :=
    finite_site_min (fun j => f j p)
  have below (x : ℝ) (j : J) : E x ≤ f j x := by
    obtain ⟨z,h,b⟩ := least x
    exact h.le.trans (b j)
  let F := family R A C d
  have agree (p : ℝ) (hp : p ∈ Icc 0 B) : E p = F.F p := by
    obtain ⟨lb,⟨i,T,card,hit⟩⟩ := spectral_curve R a c d p hp.1
    apply le_antisymm
    · obtain ⟨σ,matchσ⟩ := spectrum i p hp
      let j : J := ⟨i,T.map σ.symm.toEmbedding,by simpa using card⟩
      have eq : f j p = F.F p := by
        rw [hit]
        simp [f,j,matchσ]
      exact (below p j).trans_eq eq
    · obtain ⟨j,hj,_⟩ := least p
      obtain ⟨σ,matchσ⟩ := spectrum j.1 p hp
      have b := lb j.1 (j.2.val.map σ.toEmbedding) (by simpa using j.2.property)
      rw [hj]
      simpa [f,matchσ] using b
  have fin := finite_singular_envelope f E op conn isCompact_Icc sub an
    (fun p _ => (least p).imp fun _ h => h.1) (fun p _ j => below p j)
  apply fin.subset
  rintro p ⟨hp,u,v,au,av,s,hs,miss⟩
  refine ⟨⟨hp.1.le,hp.2.le⟩,fun diff => ?_⟩
  have eq : F.F =ᶠ[nhds p] E := by
    filter_upwards [Ioo_mem_nhds hp.1 hp.2] with x hx
    exact (agree x ⟨hx.1.le,hx.2.le⟩).symm
  have df := diff.congr_of_eventuallyEq eq
  have slope (w) (hw : Active F w p) := active_slope (F.L w) df hw
    (Filter.Eventually.of_forall (fun x => F.above w x))
  exact miss ⟨u,au,le_antisymm hs.1 (hs.2.trans ((slope v av).trans (slope u au).symm).le)⟩

end SpectralMenus.Pencils
