import Pencils
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic

open Matrix Polynomial Set
open scoped Polynomial
namespace SpectralMenus.AlgebraicCurve
open Pencils SpectralFamily

/-- The indeterminate of the coefficient ring represents price. The outer
indeterminate in ℝ[X][X] represents the objective value. -/
noncomputable def priceMap : ℝ[X] →+* (ℝ → ℝ) := Pi.ringHom fun p => Polynomial.evalRingHom p
noncomputable local instance : Algebra ℝ[X] (ℝ → ℝ) := priceMap.toAlgebra

def atPoint (P : ℝ[X][X]) (p y : ℝ) := P.eval₂ (Polynomial.evalRingHom p) y

theorem at_function (P : ℝ[X][X]) (f : ℝ → ℝ) (p : ℝ) :
    (P.eval₂ (algebraMap ℝ[X] (ℝ → ℝ)) f) p = atPoint P p (f p) := by
  have h := Polynomial.hom_eval₂ P (algebraMap ℝ[X] (ℝ → ℝ)) (Pi.evalRingHom (fun _ : ℝ => ℝ) p) f
  exact h

variable {ι I : Type*} [Fintype ι] [DecidableEq ι] [Fintype I] [Nonempty I]

theorem root_of_eigenvalue {H : Matrix ι ι ℝ} (h : H.IsHermitian) (j : ι) :
    H.charpoly.eval (h.eigenvalues j)=0 := by
  let y := h.eigenvalues j
  have nonunit := spectrum.mem_iff.mp (h.eigenvalues_mem_spectrum_real j)
  rw [Matrix.isUnit_iff_isUnit_det,isUnit_iff_ne_zero,not_not] at nonunit
  rw [Matrix.charpoly,Matrix.eval_det,Matrix.matPolyEquiv_charmatrix,Polynomial.eval_sub,
    Polynomial.eval_X,Polynomial.eval_C]
  exact nonunit

noncomputable def polyPencil (A C : Matrix ι ι ℝ) : Matrix ι ι ℝ[X] :=
  fun i j => -Polynomial.C (A i j) + X * Polynomial.C (C i j)

omit [Fintype ι] [DecidableEq ι] in
theorem polyPencil_map (A C : Matrix ι ι ℝ) (p : ℝ) :
    (polyPencil A C).map (Polynomial.evalRingHom p)=pencil A C p := by
  ext i j; simp [polyPencil,Matrix.map_apply,pencil]; ring

theorem eigenvalue_integral {A C : Matrix ι ι ℝ} (a : A.IsHermitian) (c : C.IsHermitian) (j : ι) :
    IsIntegral ℝ[X] (fun p : ℝ => (symmetric_pencil a c p).eigenvalues j) := by
  let M := polyPencil A C
  refine ⟨M.charpoly,M.charpoly_monic,?_⟩
  funext p
  rw [at_function]
  change M.charpoly.eval₂ (Polynomial.evalRingHom p) _=0
  rw [Polynomial.eval₂_eq_eval_map,←Matrix.charpoly_map,polyPencil_map]
  exact root_of_eigenvalue (symmetric_pencil a c p) j

theorem branch_integral {A C : Matrix ι ι ℝ} (a : A.IsHermitian) (c : C.IsHermitian)
    (T : Finset ι) (d : ℝ) :
    IsIntegral ℝ[X] (fun p : ℝ => (∑ j ∈ T, (symmetric_pencil a c p).eigenvalues j)+p*d) := by
  have s := IsIntegral.sum (R:=ℝ[X]) (s:=T) (fun j (p : ℝ) => (symmetric_pencil a c p).eigenvalues j)
    (fun j _ => eigenvalue_integral a c j)
  have offset : IsIntegral ℝ[X] (fun p : ℝ => p*d) := by
    have eq : (algebraMap ℝ[X] (ℝ → ℝ)) (X * Polynomial.C d) = fun p : ℝ => p*d := by
      funext p
      change Polynomial.eval p (X * Polynomial.C d) = p*d
      simp; ring
    exact eq ▸ isIntegral_algebraMap
  convert s.add offset using 1
  funext p
  simp [Finset.sum_apply]

/-- A monic bivariate polynomial vanishes on the physical curve at every
nonnegative price. Multiplicities and switching of labels are unrestricted. -/
theorem physical_relation (R : Finset ι) {A : Matrix ι ι ℝ} {C : I → Matrix ι ι ℝ}
    (a : A.IsHermitian) (c : ∀ i, (C i).IsHermitian) (d : I → ℝ) :
    ∃ P : ℝ[X][X], P.Monic ∧ ∀ p ≥ 0, atPoint P p ((family R A C d).F p)=0 := by
  classical
  let J := I × {T : Finset ι // T.card = R.card}
  let f (j : J) (p : ℝ) := (∑ k ∈ j.2.val, (symmetric_pencil a (c j.1) p).eigenvalues k)+p*d j.1
  have integral (j : J) : IsIntegral ℝ[X] (f j) := branch_integral a (c j.1) j.2.val (d j.1)
  choose Q monic zero using integral
  refine ⟨∏ j, Q j,Polynomial.monic_prod_of_monic _ _ (fun j _ => monic j),?_⟩
  intro p hp
  obtain ⟨_,i,T,card,eq⟩ := spectral_curve R a c d p hp
  let j : J := ⟨i,T,card⟩
  have h := congrFun (zero j) p
  rw [at_function] at h
  change atPoint _ p _ = _
  rw [eq]
  change (Polynomial.eval₂RingHom (Polynomial.evalRingHom p) (f j p)) (∏ k, Q k) = 0
  rw [map_prod]
  exact Finset.prod_eq_zero (Finset.mem_univ j) h

end SpectralMenus.AlgebraicCurve
