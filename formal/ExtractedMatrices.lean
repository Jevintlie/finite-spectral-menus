import VerifierMatrixExpressions
import DenseExecution

open Matrix
namespace SpectralMenus.ExtractedMatrices
open MatrixExpr VerifierMatrixExpressions VerifierMatrices Binary64 SoftwareInterval

/-- The endpoint reads, rounded corner operations, and nextafter directions
of the extracted scalar kernels implement the verified finite arithmetic. -/
theorem scalar_kernels :
    kernelAdd = SoftwareInterval.add ∧ kernelNeg = SoftwareInterval.neg ∧
    kernelSub = SoftwareInterval.sub ∧ kernelMul = SoftwareInterval.mul ∧
    kernelDiv = SoftwareInterval.dividePositive := ⟨rfl,rfl,rfl,rfl,rfl⟩

/-- The dense verifier's broadcast slices and ordered accumulation give
the verified matrix product at every entry, including empty inner axes. -/
theorem broadcast_product {m k n : Nat} {a b c : Array2} {A : Matrix (Fin m) (Fin k) ℝ}
    {B : Matrix (Fin k) (Fin n) ℝ} (ha : encloses a A) (hb : encloses b B)
    (run : ∀ i<m,∀ j<n,broadcastEntry k i j a b=some (c i j)) : encloses c (A*B) :=
  product_ok ha hb run

variable {n r : Nat} {u : Words2} {h out : Array2} {w : Nat → Nat}
    {H : Matrix (Fin n) (Fin n) ℝ}

theorem site_defect (hu : ∀ i<n,∀ j<r,finiteWord (u i j)=true) (hh : encloses h H)
    (hw : ∀ j<r,finiteWord (w j)=true) (ok : Runs n r u h w siteDefect out) :
    encloses out ((values n r u)ᵀ*values n r u-1) :=
  sound hu hh hw ok

theorem site_residual (hu : ∀ i<n,∀ j<r,finiteWord (u i j)=true) (hh : encloses h H)
    (hw : ∀ j<r,finiteWord (w j)=true) (ok : Runs n r u h w siteResidual out) :
    encloses out ((values n r u)ᵀ*H*values n r u-Matrix.diagonal (fun i : Fin r => value (w i.val))) := by
  rw [Matrix.mul_assoc]
  exact sound hu hh hw ok

theorem preset_defect (hu : ∀ i<n,∀ j<r,finiteWord (u i j)=true) (hh : encloses h H)
    (ok : Runs n r u h (fun _ => 0) presetDefect out) :
    encloses out ((values n r u)ᵀ*values n r u-1) :=
  sound hu hh (by intros; decide) ok

theorem preset_compressed (hu : ∀ i<n,∀ j<r,finiteWord (u i j)=true) (hh : encloses h H)
    (ok : Runs n r u h (fun _ => 0) presetCompressed out) :
    encloses out ((values n r u)ᵀ*H*values n r u) := by
  rw [Matrix.mul_assoc]
  exact sound hu hh (by intros; decide) ok

open DenseExecution
open IntervalExpr VerifierExpressions VerifierFormula DenseArithmetic SoftwareRowNorm

/-- Both the matrix expression trees and the scalar expression trees here
are generated from the corresponding assignments of the Python routine. -/
theorem site_from_source {d r : Nat} (hr : r≤d+1) (a c v : Words2) (eigen : Nat → Nat)
    (words : WordField → Nat) (pencilBox gram residual : Array2) (δ err ctr corr out : Box)
    (sym : (physical (d+1) a c (words .price)).IsHermitian)
    (pencilRun : ∀ i<d+1,∀ j<d+1,run (matrixWords (a i j) (c i j) (words .price))
      (fun _ => point 0) matrix=some (pencilBox i j))
    (finiteV : ∀ i<d+1,∀ j<d+1,finiteWord (v i j)=true)
    (finite : ∀ i<d+1,finiteWord (eigen i)=true) (sort : sortedWords (n:=d) eigen=true)
    (g : Runs (d+1) (d+1) v pencilBox eigen siteDefect gram)
    (res : Runs (d+1) (d+1) v pencilBox eigen siteResidual residual)
    (rank : value (words .rank)=(r:ℝ)) (small : value (words .eta)<1)
    (gn : normUpper (d+1) gram=some (words .eta)) (rn : normUpper (d+1) residual=some (words .rho))
    (mag : magnitudeMax (d+1) eigen=some (words .weight))
    (calcDelta : run words (fun _ => point 0) siteDelta=some δ) (useDelta : words .delta=δ.hi)
    (calcError : run words (fun _ => point 0) siteError=some err)
    (sum : center r eigen=some ctr) (radius : centered err.hi=some corr)
    (result : run words (fields (point 0) ctr corr) siteResult=some out) :
    Holds out ((∑ j : Fin r,sym.eigenvalues (Tuple.sort sym.eigenvalues (Fin.castLE hr j)))+
      value (words .price)*value (words .overhead)) := by
  have hh := VerifierMatrices.pencil a c _ _ pencilRun
  exact DenseArithmetic.branch hr _ _ sym eigen words gram residual δ err ctr corr out finite sort rank small
    (site_defect finiteV hh finite g) (site_residual finiteV hh finite res)
    gn rn mag calcDelta useDelta calcError sum radius result

/-- Evaluating the Gram expression once fixes a single projector for this
basis. Every successful evaluation of the extracted objective expressions,
at any site and price, encloses the objective of that same projector. -/
theorem preset_from_source {n r : Nat} (u : Words2) (eta : Nat) (defect : Array2)
    (finite : ∀ i<n,∀ j<r,finiteWord (u i j)=true)
    (gramRun : Runs n r u (fun _ _ => point 0) (fun _ => 0) presetDefect defect)
    (gramNorm : normUpper r defect=some eta) (small : value eta<1) :
    ∃ P : SpectralFamily.grass (Fin n) r, P.val*values n r u=values n r u ∧
      ∀ (a c : Words2) (words : WordField → Nat) (h compressed : Array2) (ctr err corr out : Box),
        (physical n a c (words .price)).IsHermitian →
        (∀ i<n,∀ j<n,run (matrixWords (a i j) (c i j) (words .price))
          (fun _ => point 0) matrix=some (h i j)) →
        Runs n r u h (fun _ => 0) presetCompressed compressed →
        words .eta=eta → value (words .rank)=(r:ℝ) → normUpper n h=some (words .norm) →
        traceSum r compressed=some ctr → run words (fun _ => point 0) presetError=some err →
        centered err.hi=some corr → run words (fields (point 0) ctr corr) presetResult=some out →
        Holds out ((physical n a c (words .price)*P.val).trace+value (words .price)*value (words .overhead)) := by
  have zero : encloses (fun _ _ => point 0) (0 : Matrix (Fin n) (Fin n) ℝ) :=
    fun _ _ => SoftwareMatmul.zero_ok
  obtain ⟨P,span,energy⟩ := saved_of_defect u eta defect (preset_defect finite zero gramRun) gramNorm small
  refine ⟨P,span,?_⟩
  intro a c words h compressed ctr err corr out sym pencilRun comp etaEq rank hn sum e radius result
  have hh := VerifierMatrices.pencil a c _ _ pencilRun
  exact objective_of_enclosures a c u words h compressed P ctr err corr out hh
    (preset_compressed finite hh comp) sym (etaEq.symm ▸ energy) rank hn sum e radius result

end SpectralMenus.ExtractedMatrices
