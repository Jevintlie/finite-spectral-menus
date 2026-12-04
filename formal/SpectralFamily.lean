import Projectors
import Repair
import Mathlib.Topology.Instances.Matrix

open Set Matrix
open scoped Matrix
namespace SpectralMenus.SpectralFamily
open Projectors

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def grass (ι : Type*) [Fintype ι] (r : ℕ) : Set (Matrix ι ι ℝ) :=
  {P | Projection P ∧ P.trace = (r : ℝ)}

omit [DecidableEq ι] in
theorem compact_grass (r : ℕ) : IsCompact (grass ι r) := by
  have closed : IsClosed (grass ι r) := by
    have eq : grass ι r = ({P : Matrix ι ι ℝ | Pᵀ=P} ∩ {P : Matrix ι ι ℝ | P*P=P}) ∩ {P : Matrix ι ι ℝ | P.trace=(r : ℝ)} := by
      ext P
      exact ⟨fun h => ⟨⟨h.1.symmetric,h.1.idem⟩,h.2⟩,fun h => ⟨⟨h.1.1,h.1.2⟩,h.2⟩⟩
    rw [eq]
    exact ((isClosed_eq continuous_id.matrix_transpose continuous_id).inter
      (isClosed_eq (continuous_id.matrix_mul continuous_id) continuous_id)).inter
      (isClosed_eq continuous_id.matrix_trace continuous_const)
  have box : IsCompact {P : Matrix ι ι ℝ | ∀ i j, P i j ∈ Icc (-1:ℝ) 1} :=
    isCompact_pi_infinite fun _ => isCompact_pi_infinite fun _ => isCompact_Icc
  apply box.of_isClosed_subset closed
  rintro P ⟨hp,_⟩ i j
  have s : ∑ k, (P i k)^2=P i i := by
    calc
      _ = (P*Pᵀ) i i := by simp [Matrix.mul_apply,pow_two]
      _ = _ := by rw [hp.symmetric,hp.idem]
  have h := Finset.single_le_sum (f:=fun k => (P i k)^2)
    (fun k _ => sq_nonneg (P i k)) (Finset.mem_univ j)
  rw [s] at h
  have bound := h.trans (weights hp i).2
  exact abs_le_of_sq_le_sq' (by simpa using bound : (P i j)^2 ≤ (1:ℝ)^2) zero_le_one

instance {r : ℕ} : CompactSpace (grass ι r) := isCompact_iff_compactSpace.mp (compact_grass r)

def diagPreset (S : Finset ι) : grass ι S.card := ⟨diagonal (mark S),selected S⟩

/-- Build the abstract envelope used in the structural theorems from
continuous coefficients on a compact, inhabited preset space. -/
noncomputable def envelope {X : Type*} [TopologicalSpace X] [CompactSpace X] [Nonempty X]
    (a c : X → ℝ) (ha : Continuous a) (hc : Continuous c) : Family X := by
  let f (p : ℝ) (u : X) := a u+p*c u
  have h : Continuous (Function.uncurry f) :=
    (ha.comp continuous_snd).add (continuous_fst.mul (hc.comp continuous_snd))
  have opt (p : ℝ) := isCompact_univ.exists_sInf_image_eq_and_le
    (Set.univ_nonempty : (Set.univ : Set X).Nonempty)
    (show ContinuousOn (f p) univ from (ha.add (continuous_const.mul hc)).continuousOn)
  refine ⟨fun u => ⟨a u,c u⟩,fun p => sInf (f p '' univ),ha,hc,
    isCompact_univ.continuous_sInf h,?_,?_⟩
  · intro u p; obtain ⟨z,_,hz,lb⟩ := opt p; exact hz.le.trans (lb u (mem_univ _))
  · intro p; obtain ⟨z,_,hz,_⟩ := opt p; exact ⟨z,hz.symm⟩

/-- The physical matrices give the compact attained affine family.
The extension to all real prices is the affine envelope of the effective
costs. Its interpretation as cheapest-site selection uses p ≥ 0. -/
noncomputable def family {I : Type*} [Fintype I] [Nonempty I]
    (S : Finset ι) (A : Matrix ι ι ℝ) (C : I → Matrix ι ι ℝ) (d : I → ℝ) :
    Family (grass ι S.card) := by
  letI : Nonempty (grass ι S.card) := ⟨diagPreset S⟩
  letI : TopologicalSpace I := ⊥
  letI : DiscreteTopology I := ⟨rfl⟩
  let a (u : grass ι S.card) := -(A*u.val).trace
  let c (u : grass ι S.card) (i : I) := (C i*u.val).trace+d i
  have ha : Continuous a := (continuous_const.matrix_mul continuous_subtype_val).matrix_trace.neg
  have hc : Continuous (Function.uncurry c) := (((continuous_of_discreteTopology (f:=C)).comp
    continuous_snd).matrix_mul (continuous_subtype_val.comp continuous_fst)).matrix_trace.add
    ((continuous_of_discreteTopology (f:=d)).comp continuous_snd)
  exact envelope a (fun u => sInf (c u '' univ)) ha (isCompact_univ.continuous_sInf hc)

theorem finite_site_min {I : Type*} [Fintype I] [Nonempty I] (g : I → ℝ) :
    ∃ i, sInf (g '' univ)=g i ∧ ∀ j, g i ≤ g j := by
  letI : TopologicalSpace I := ⊥
  letI : DiscreteTopology I := ⟨rfl⟩
  obtain ⟨i,_,hi,lb⟩ := isCompact_univ.exists_sInf_image_eq_and_le
    (Set.univ_nonempty : (Set.univ : Set I).Nonempty)
    (show ContinuousOn g univ from continuous_of_discreteTopology.continuousOn)
  exact ⟨i,hi,fun j => lb j (mem_univ _)⟩

theorem objective_identity {I : Type*} [Fintype I] [Nonempty I]
    (S : Finset ι) (A : Matrix ι ι ℝ) (C : I → Matrix ι ι ℝ) (d : I → ℝ) (p : ℝ) (hp : 0 ≤ p) :
    let F := family S A C d
    (∀ (u : grass ι S.card) (i : I), F.F p ≤ -(A*u.val).trace+p*((C i*u.val).trace+d i)) ∧
    ∃ (u : grass ι S.card) (i : I), F.F p = -(A*u.val).trace+p*((C i*u.val).trace+d i) := by
  let F := family S A C d
  have form (u : grass ι S.card) : (F.L u).eval p =
      -(A*u.val).trace+p*sInf ((fun i => (C i*u.val).trace+d i) '' univ) := rfl
  constructor
  · intro u j
    obtain ⟨i,hi,lb⟩ := finite_site_min (fun i => (C i*u.val).trace+d i)
    apply (F.above u p).trans
    rw [form u,hi]
    exact add_le_add_left (mul_le_mul_of_nonneg_left (lb j) hp) _
  · obtain ⟨u,hu⟩ := F.attain p
    obtain ⟨i,hi,_⟩ := finite_site_min (fun i => (C i*u.val).trace+d i)
    exact ⟨u,i,hu.symm.trans ((form u).trans (by rw [hi]))⟩

end SpectralMenus.SpectralFamily
