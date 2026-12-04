import ExtractedMatrices

namespace SpectralMenus.DensePresetAudit
open Binary64 SoftwareInterval SoftwareRowNorm VerifierMatrices DenseExecution
open IntervalExpr VerifierExpressions VerifierFormula DenseArithmetic MatrixExpr
open VerifierMatrixExpressions

/-- This evidence depends only on the stored basis. It is shared by every
site and price for which the preset is evaluated. -/
structure Frame where
  eta : Nat
  defect : Evidence presetDefect

def acceptsFrame (n r : Nat) (u : Words2) (f : Frame) : Bool :=
  let zero := fun _ _ : Nat => point 0
  let unused := fun _ : Nat => 0
  decide ((∀ i : Fin n,∀ j : Fin r,finiteWord (u i j)=true) ∧
    check n r u zero unused presetDefect f.defect=true ∧
    normUpper r (output u zero unused presetDefect f.defect)=some f.eta ∧ index f.eta < index oneWord)

structure Trace where
  words : WordField → Nat
  pencil : Array2
  compressed : Evidence presetCompressed
  center : Box
  error : Box
  radius : Box
  result : Box

def accepts (n r : Nat) (a c u : Words2) (f : Frame) (t : Trace) : Bool :=
  let w := t.words
  let compressed := output u t.pencil (fun _ => 0) presetCompressed t.compressed
  decide (
    checkEntries n n (fun i j => run (matrixWords (a i j) (c i j) (w .price))
      (fun _ => point 0) matrix) t.pencil=true ∧
    check n r u t.pencil (fun _ => 0) presetCompressed t.compressed=true ∧
    w .eta=f.eta ∧ finiteWord (w .rank)=true ∧ ticks (w .rank)=(r:ℤ)*RoundedOps.scale ∧
    normUpper n t.pencil=some (w .norm) ∧ traceSum r compressed=some t.center ∧
    run w (fun _ => point 0) presetError=some t.error ∧ centered t.error.hi=some t.radius ∧
    run w (fields (point 0) t.center t.radius) presetResult=some t.result)

theorem sound {n r : Nat} (u : Words2) (f : Frame) (frameOK : acceptsFrame n r u f=true) :
    ∃ P : SpectralFamily.grass (Fin n) r, P.val*values n r u=values n r u ∧
      ∀ (a c : Words2) (t : Trace), (physical n a c (t.words .price)).IsHermitian →
        accepts n r a c u f t=true →
        Holds t.result ((physical n a c (t.words .price)*P.val).trace+
          value (t.words .price)*value (t.words .overhead)) := by
  obtain ⟨fin,gram,norm,small⟩ := of_decide_eq_true frameOK
  have smallReal : value f.eta<1 := by
    simpa only [index_value,one_value] using (strictMono_int_of_lt_succ ordered_succ) small
  obtain ⟨P,span,calls⟩ := ExtractedMatrices.preset_from_source u f.eta _
    (fun i hi j hj => fin ⟨i,hi⟩ ⟨j,hj⟩) (checked_run presetDefect f.defect gram) norm smallReal
  refine ⟨P,span,?_⟩
  intro a c t sym ok
  obtain ⟨p,comp,eta,_,rank,hn,sum,err,radius,result⟩ := of_decide_eq_true ok
  exact calls a c t.words t.pencil _ t.center t.error t.radius t.result sym
    (fun _ hi _ hj => checked_entries p hi hj) (checked_run presetCompressed t.compressed comp)
    eta (rank_value rank) hn sum err radius result

end SpectralMenus.DensePresetAudit
