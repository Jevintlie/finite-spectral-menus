import VerifierMatrices

open Matrix
namespace SpectralMenus.DenseExecution
open Binary64 SoftwareInterval SoftwareMatmul SoftwareRowNorm VerifierMatrices DenseArithmetic
open IntervalExpr VerifierExpressions VerifierFormula

structure FrameTrace where
  h : Array2
  gram : Array2
  defect : Array2
  hu : Array2
  compressed : Array2

/-- Equality to the successful elementwise and matrix calls of the word
interpreter. No hypothesis in this record asserts a real spectral bound. -/
structure FrameOK (n r : Nat) (a c u : Words2) (p : Nat) (t : FrameTrace) : Prop where
  finite : ∀ i<n, ∀ j<r, finiteWord (u i j)=true
  pencil : ∀ i<n, ∀ j<n, run (matrixWords (a i j) (c i j) p) (fun _ => point 0) matrix=some (t.h i j)
  gram : product r n r (trans (pointArray u)) (pointArray u) t.gram
  defect : difference r r t.gram eye t.defect
  inner : product n n r t.h (pointArray u) t.hu
  outer : product r n r (trans (pointArray u)) t.hu t.compressed

noncomputable abbrev physical (n : Nat) (a c : Words2) (p : Nat) :=
  Pencils.pencil (values n n a) (values n n c) (value p)

theorem frame_ok {n r : Nat} {a c u : Words2} {p : Nat} {t : FrameTrace} (cal : FrameOK n r a c u p t) :
    let U := values n r u
    let H := physical n a c p
    encloses t.h H ∧ encloses t.defect (Uᵀ*U-1) ∧ encloses t.compressed (Uᵀ*H*U) := by
  have hu := points u cal.finite
  have hh := VerifierMatrices.pencil a c p t.h cal.pencil
  exact ⟨hh,gram_defect hu cal.gram cal.defect,congruence hu hh cal.inner cal.outer⟩

theorem site {n r : Nat} (hr : r≤n+1) (a c v : Words2) (w : Nat → Nat) (words : WordField → Nat)
    (t : FrameTrace) (residual : Array2) (δ err ctr corr out : Box)
    (sym : (physical (n+1) a c (words .price)).IsHermitian)
    (cal : FrameOK (n+1) (n+1) a c v (words .price) t)
    (finite : ∀ i<n+1,finiteWord (w i)=true) (sort : sortedWords (n:=n) w=true)
    (rank : value (words .rank)=(r:ℝ)) (small : value (words .eta)<1)
    (diff : difference (n+1) (n+1) t.compressed (VerifierMatrices.diag w) residual)
    (gn : normUpper (n+1) t.defect=some (words .eta)) (rn : normUpper (n+1) residual=some (words .rho))
    (mag : magnitudeMax (n+1) w=some (words .weight))
    (computeDelta : run words (fun _ => point 0) siteDelta=some δ) (useDelta : words .delta=δ.hi)
    (computeError : run words (fun _ => point 0) siteError=some err)
    (sum : center r w=some ctr) (radius : centered err.hi=some corr)
    (result : run words (fields (point 0) ctr corr) siteResult=some out) :
    Holds out ((∑ j : Fin r,sym.eigenvalues (Tuple.sort sym.eigenvalues (Fin.castLE hr j)))+
      value (words .price)*value (words .overhead)) := by
  obtain ⟨_,gram,compressed⟩ := frame_ok cal
  exact DenseArithmetic.branch hr _ _ sym w words _ residual δ err ctr corr out finite sort rank small gram
    (difference_ok compressed (diag_ok w finite) diff) gn rn mag computeDelta useDelta computeError sum radius result

/-- A single quantifier for the saved projector allows the same archived
span to be used at different sites and prices. -/
theorem saved_of_defect {n r : Nat} (u : Words2) (eta : Nat) (d : Array2)
    (gram : encloses d ((values n r u)ᵀ*values n r u-1))
    (norm : normUpper r d=some eta) (small : value eta<1) :
    let U := values n r u
    ∃ P : SpectralFamily.grass (Fin n) r, P.val*U=U ∧
      ∀ (H : Matrix (Fin n) (Fin n) ℝ) (b : ℝ), Hᵀ=H → BasisEnclosure.rowBound H b →
        |(Uᵀ*H*U).trace-(H*P.val).trace|≤(r:ℝ)*b*value eta := by
  let U := values n r u
  obtain ⟨Q,V,w,_,_,_,_,_,repr,orth,proj,tr,energy⟩ :=
    BasisEnclosure.polar_trace_enclosure U small (normUpper_ok _ _ gram norm)
  refine ⟨⟨Q*Qᵀ,proj,by simpa using tr⟩,?_,?_⟩
  · change Q*Qᵀ*U=U; rw [repr]
    simp only [←Matrix.mul_assoc,show Q*Qᵀ*Q=Q by rw [Matrix.mul_assoc,orth,Matrix.mul_one]]
  · simpa using energy

theorem saved {n r : Nat} (u : Words2) (eta : Nat) (g d : Array2)
    (finite : ∀ i<n,∀ j<r,finiteWord (u i j)=true)
    (prod : product r n r (trans (pointArray u)) (pointArray u) g)
    (diff : difference r r g eye d) (norm : normUpper r d=some eta) (small : value eta<1) :
    let U := values n r u
    ∃ P : SpectralFamily.grass (Fin n) r, P.val*U=U ∧
      ∀ (H : Matrix (Fin n) (Fin n) ℝ) (b : ℝ), Hᵀ=H → BasisEnclosure.rowBound H b →
        |(Uᵀ*H*U).trace-(H*P.val).trace|≤(r:ℝ)*b*value eta :=
  saved_of_defect u eta d (gram_defect (points u finite) prod diff) norm small

theorem objective_of_enclosures {n r : Nat} (a c u : Words2) (words : WordField → Nat)
    (h compressedBox : Array2) (P : SpectralFamily.grass (Fin n) r) (ctr err corr out : Box)
    (hh : encloses h (physical n a c (words .price)))
    (compressed : encloses compressedBox ((values n r u)ᵀ*physical n a c (words .price)*values n r u))
    (sym : (physical n a c (words .price)).IsHermitian)
    (energy : ∀ (H : Matrix (Fin n) (Fin n) ℝ) (b : ℝ), Hᵀ=H → BasisEnclosure.rowBound H b →
      |((values n r u)ᵀ*H*values n r u).trace-(H*P.val).trace|≤(r:ℝ)*b*value (words .eta))
    (rank : value (words .rank)=(r:ℝ)) (hn : normUpper n h=some (words .norm))
    (sum : traceSum r compressedBox=some ctr) (e : run words (fun _ => point 0) presetError=some err)
    (radius : centered err.hi=some corr) (result : run words (fields (point 0) ctr corr) presetResult=some out) :
    Holds out ((physical n a c (words .price)*P.val).trace+value (words .price)*value (words .overhead)) := by
  let H := physical n a c (words .price)
  let C := ((values n r u)ᵀ*H*values n r u).trace
  let S := (H*P.val).trace
  have near := energy H _ (by simpa [H,Matrix.IsHermitian] using sym.eq) (normUpper_ok _ _ hh hn)
  have er := VerifierFormula.preset_error words _ e
  rw [rank] at er
  have bound : |S-C|≤value err.hi := (abs_sub_comm S C).trans_le (near.trans er)
  have inputs (i : BoxField) : Holds (fields (point 0) ctr corr i) (fields 0 C (S-C) i) := by
    cases i <;> first | exact zero_ok | exact trace_ok compressed sum | exact centered_ok radius bound
  have certified := VerifierFormula.preset_result words _ _ inputs result
  change Holds out (C+(S-C)+_) at certified
  rwa [show C+(S-C)=S by ring] at certified

theorem objective {n r : Nat} (a c u : Words2) (words : WordField → Nat)
    (t : FrameTrace) (P : SpectralFamily.grass (Fin n) r) (ctr err corr out : Box)
    (cal : FrameOK n r a c u (words .price) t)
    (sym : (physical n a c (words .price)).IsHermitian)
    (energy : ∀ (H : Matrix (Fin n) (Fin n) ℝ) (b : ℝ), Hᵀ=H → BasisEnclosure.rowBound H b →
      |((values n r u)ᵀ*H*values n r u).trace-(H*P.val).trace|≤(r:ℝ)*b*value (words .eta))
    (rank : value (words .rank)=(r:ℝ)) (hn : normUpper n t.h=some (words .norm))
    (sum : traceSum r t.compressed=some ctr) (e : run words (fun _ => point 0) presetError=some err)
    (radius : centered err.hi=some corr) (result : run words (fields (point 0) ctr corr) presetResult=some out) :
    Holds out ((physical n a c (words .price)*P.val).trace+value (words .price)*value (words .overhead)) := by
  obtain ⟨hh,_,compressed⟩ := frame_ok cal
  exact objective_of_enclosures a c u words _ _ P ctr err corr out hh compressed sym energy rank hn sum e radius result

end SpectralMenus.DenseExecution
