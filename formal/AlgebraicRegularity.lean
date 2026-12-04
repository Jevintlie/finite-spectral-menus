import AlgebraicCurve
import ActiveDerivatives
import Values
import Mathlib.FieldTheory.Perfect
import Mathlib.RingTheory.Localization.Integral
import Mathlib.Algebra.Squarefree.Basic
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.CharP.Algebra

open Polynomial Filter Set Topology
open scoped Polynomial nonZeroDivisors
namespace SpectralMenus.AlgebraicRegularity
open AlgebraicCurve

abbrev Base := ℝ[X]
abbrev K := FractionRing Base

/-- Clear all price denominators in a polynomial over the rational function field. -/
theorem clear_price_denominator (g : K[X]) : ∃ G : Base[X], ∃ d : Base, d ≠ 0 ∧
    G.map (algebraMap Base K) = C (algebraMap Base K d) * g := by
  obtain ⟨b,h⟩ := IsLocalization.integerNormalization_map_to_map (nonZeroDivisors Base) g
  refine ⟨IsLocalization.integerNormalization (nonZeroDivisors Base) g,
    b.val,mem_nonZeroDivisors_iff_ne_zero.mp b.property,?_⟩
  rw [h, C_mul', IsScalarTower.algebraMap_smul]

/-- Remove persistent repeated value-roots over the price fraction field.
The two identities are over ordinary bivariate polynomials and remain valid
after every real specialization, even when the denominators vanish. -/
theorem squarefree_certificate (P : Base[X]) (nonzero : P ≠ 0) :
    ∃ (S U A B : Base[X]) (n : ℕ) (d e : Base), d ≠ 0 ∧ e ≠ 0 ∧
      C d * S^n = P*U ∧ A*S+B*S.derivative=C e := by
  classical
  let f := algebraMap Base K
  have inj := Polynomial.map_injective f (IsFractionRing.injective Base K)
  have nz : P.map f ≠ 0 := fun h => nonzero (inj (h.trans (Polynomial.map_zero _).symm))
  obtain ⟨s,n,sq,_,t,ht⟩ := exists_squarefree_dvd_pow_of_ne_zero nz
  obtain ⟨a,b,hab⟩ := (Polynomial.separable_def' s).mp (PerfectField.separable_iff_squarefree.mpr sq)
  obtain ⟨S,ds,ds0,hs⟩ := clear_price_denominator s
  obtain ⟨T,dt,dt0,ht'⟩ := clear_price_denominator t
  obtain ⟨A,da,da0,ha⟩ := clear_price_denominator a
  obtain ⟨B,db,db0,hb⟩ := clear_price_denominator b
  change S.map f=C (f ds)*s at hs
  change T.map f=C (f dt)*t at ht'
  change A.map f=C (f da)*a at ha
  change B.map f=C (f db)*b at hb
  refine ⟨S,(C ds)^n*T,C db*A,C da*B,n,dt,da*db*ds,dt0,mul_ne_zero (mul_ne_zero da0 db0) ds0,?_,?_⟩
  · apply inj
    simp only [Polynomial.map_mul,Polynomial.map_pow,Polynomial.map_C,hs,ht',mul_pow,ht]
    ring
  · apply inj
    simp only [Polynomial.map_add,Polynomial.map_mul,Polynomial.map_C,←Polynomial.derivative_map,
      hs,ha,hb,Polynomial.derivative_C_mul,map_mul]
    linear_combination C (f da) * C (f db) * C (f ds) * hab

/-- Along any one-sided differentiable graph, the slope contribution from
the price coordinate is independent of the chosen side. -/
theorem polynomial_chain (P : Base[X]) (p y : ℝ) :
    ∃ h : ℝ, ∀ f : ℝ → ℝ, f p=y → ∀ s : Set ℝ, ∀ v : ℝ, HasDerivWithinAt f v s p →
      HasDerivWithinAt (fun x => atPoint P x (f x)) (h+atPoint P.derivative p y*v) s p := by
  induction P using Polynomial.induction_on' with
  | add a b ia ib =>
    obtain ⟨ha,da⟩ := ia
    obtain ⟨hb,db⟩ := ib
    refine ⟨ha+hb,fun f eq s v d => ?_⟩
    convert (da f eq s v d).add (db f eq s v d) using 1
    · funext x; simp [atPoint]
    · simp [atPoint]; ring
  | monomial n a =>
    refine ⟨a.derivative.eval p * y^n,fun f eq s v d => ?_⟩
    convert (a.hasDerivAt p).hasDerivWithinAt.mul (d.pow n) using 1
    · funext x; simp [atPoint]
    · simp [atPoint,Polynomial.derivative_monomial,eq]; ring

/-- Every gap of a compact affine envelope satisfying a monic algebraic
relation is a zero of a fixed nonzero price polynomial. -/
theorem finite_gaps_of_relation {X : Type*} [TopologicalSpace X] [CompactSpace X]
    (F : Family X) (P : Base[X]) (nz : P ≠ 0)
    (relation : ∀ p ≥ 0, atPoint P p (F.F p)=0) (B : ℝ) :
    {p ∈ Ioo 0 B | Gap F p}.Finite := by
  obtain ⟨S,U,A,D,n,d,e,nd,ne,hpow,bez⟩ := squarefree_certificate P nz
  apply (Polynomial.finite_setOf_isRoot (mul_ne_zero nd ne : d*e ≠ 0)).subset
  rintro p ⟨hp,gap⟩
  by_contra notRoot
  have good : d.eval p ≠ 0 ∧ e.eval p ≠ 0 := by
    simpa [Polynomial.IsRoot,Polynomial.eval_mul,not_or] using notRoot
  have vanish (x : ℝ) (hx : 0 ≤ x) (dx : d.eval x ≠ 0) : atPoint S x (F.F x)=0 := by
    have eq := congrArg (fun Q => atPoint Q x (F.F x)) hpow
    have r := relation x hx
    change P.eval₂ (Polynomial.evalRingHom x) (F.F x)=0 at r
    simp [atPoint,r,dx] at eq
    rw [Polynomial.eval₂_pow] at eq
    exact Classical.byContradiction (fun h => pow_ne_zero n h eq)
  have simple : atPoint S.derivative p (F.F p) ≠ 0 := by
    intro z
    have v := vanish p hp.1.le good.1
    have eq := congrArg (fun Q => atPoint Q p (F.F p)) bez
    simp only [atPoint] at v z eq
    simp [v,z] at eq
    exact good.2 eq.symm
  have localZero : (fun x => atPoint S x (F.F x)) =ᶠ[𝓝 p] (fun _ => 0) := by
    have cont := (d.hasDerivAt p).continuousAt
    filter_upwards [cont.eventually_ne good.1, Ioi_mem_nhds hp.1] with x dx hx
    exact vanish x hx.le dx
  obtain ⟨h,chain⟩ := polynomial_chain S p (F.F p)
  have flat {s : Set ℝ} (us : UniqueDiffWithinAt ℝ s p) {v : ℝ}
      (dv : HasDerivWithinAt F.F v s p) : h+atPoint S.derivative p (F.F p)*v=0 := by
    have deriv := chain F.F rfl s v dv
    have zero : HasDerivWithinAt (fun _ : ℝ => (0:ℝ)) (h+atPoint S.derivative p (F.F p)*v) s p :=
      deriv.congr_of_eventuallyEq (localZero.symm.filter_mono nhdsWithin_le_nhds) localZero.symm.eq_of_nhds
    simpa using (zero.derivWithin us).symm
  obtain ⟨u,au,low⟩ := min_active F p
  obtain ⟨v,av,high⟩ := max_active F p
  have l := flat (uniqueDiffWithinAt_Ioi p) (right_derivative_min F au low)
  have r := flat (uniqueDiffWithinAt_Iio p) (left_derivative_max F av high)
  have equal : (F.L u).slope=(F.L v).slope := mul_left_cancel₀ simple (by linarith only [l,r])
  obtain ⟨i,j,ai,aj,s,hs,missing⟩ := gap
  exact missing ⟨i,ai,le_antisymm hs.1 (hs.2.trans ((high j aj).trans (equal ▸ low i ai)))⟩

theorem physical_gaps_finite {ι I : Type*} [Fintype ι] [DecidableEq ι] [Fintype I] [Nonempty I]
    (R : Finset ι) {A : Matrix ι ι ℝ} {C : I → Matrix ι ι ℝ}
    (a : A.IsHermitian) (c : ∀ i, (C i).IsHermitian) (d : I → ℝ) (B : ℝ) :
    {p ∈ Ioo 0 B | Gap (SpectralFamily.family R A C d) p}.Finite := by
  obtain ⟨P,monic,roots⟩ := physical_relation R a c d
  exact finite_gaps_of_relation _ P monic.ne_zero roots B

/-- The gap set here is exactly the set of exceptional interior prices for
the supplied matrices. Neither its finiteness nor its size is supplied as input. -/
theorem physical_repair {ι I : Type*} [Fintype ι] [DecidableEq ι] [Fintype I] [Nonempty I]
    (R : Finset ι) {A : Matrix ι ι ℝ} {C : I → Matrix ι ι ℝ}
    (a : A.IsHermitian) (c : ∀ i, (C i).IsHermitian) (d : I → ℝ) {B : ℝ} (hB : 0 ≤ B) :
    let F := SpectralFamily.family R A C d
    ∃ G : Finset ℝ, (∀ p, p ∈ G ↔ p ∈ Ioo 0 B ∧ Gap F p) ∧
      (∀ K > 0, Values.value F.F (Values.supported F B) B (K+min K G.card) ≤
        Values.value F.F (Relaxed F.L) B K) ∧
      (∀ e > 0, let N := Values.leastBudget F.F (Relaxed F.L) B e
        Values.leastBudget F.F (Values.supported F B) B e ≤ N+min N G.card) := by
  classical
  let F := SpectralFamily.family R A C d
  have finite := physical_gaps_finite R a c d B
  let G := finite.toFinset
  have mem (p) : p ∈ G ↔ p ∈ Ioo 0 B ∧ Gap F p := Set.Finite.mem_toFinset finite
  have allGaps (p) (hp : p ∈ Ioo 0 B) (h : Gap F p) : p ∈ G := (mem p).mpr ⟨hp,h⟩
  exact ⟨G,mem,fun _ hK => Values.repair_value F hB hK G allGaps,
    fun _ he => (Values.cardinality_repair F hB he G allGaps).2.2⟩

end SpectralMenus.AlgebraicRegularity
