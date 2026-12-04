import ExtractedMatrices

namespace SpectralMenus.DenseSiteAudit
open Binary64 SoftwareInterval SoftwareMatmul SoftwareRowNorm VerifierMatrices
open DenseExecution IntervalExpr VerifierExpressions VerifierFormula DenseArithmetic
open MatrixExpr VerifierMatrixExpressions RoundedOps

/-- Numerical witnesses, including outputs of the finite matrix and scalar
operations. All entries can be supplied as words; no real proof is an input. -/
structure Trace where
  words : WordField → Nat
  pencil : Array2
  gram : Evidence siteDefect
  residual : Evidence siteResidual
  delta : Box
  error : Box
  center : Box
  radius : Box
  result : Box

def accepts (d r : Nat) (a c v : Words2) (eigen : Nat → Nat) (t : Trace) : Bool :=
  let n := d+1
  let words := t.words
  let zero := fun _ : BoxField => point 0
  let gram := output v t.pencil eigen siteDefect t.gram
  let residual := output v t.pencil eigen siteResidual t.residual
  decide (
    checkEntries n n (fun i j => run (matrixWords (a i j) (c i j) (words .price)) zero matrix) t.pencil=true ∧
    (∀ i j : Fin n,finiteWord (v i j)=true) ∧ (∀ i : Fin n,finiteWord (eigen i)=true) ∧
    sortedWords (n:=d) eigen=true ∧
    check n n v t.pencil eigen siteDefect t.gram=true ∧
    check n n v t.pencil eigen siteResidual t.residual=true ∧
    finiteWord (words .rank)=true ∧ ticks (words .rank)=(r:ℤ)*scale ∧
    index (words .eta) < index oneWord ∧
    normUpper n gram=some (words .eta) ∧ normUpper n residual=some (words .rho) ∧
    magnitudeMax n eigen=some (words .weight) ∧ run words zero siteDelta=some t.delta ∧
    words .delta=t.delta.hi ∧ run words zero siteError=some t.error ∧
    DenseArithmetic.center r eigen=some t.center ∧ centered t.error.hi=some t.radius ∧
    run words (fields (point 0) t.center t.radius) siteResult=some t.result)

/-- A passing word trace certifies the actual ordered rank-r spectral sum
and resource overhead for the decoded input at this price. -/
theorem sound {d r : Nat} (hr : r≤d+1) (a c v : Words2) (eigen : Nat → Nat) (t : Trace)
    (sym : (physical (d+1) a c (t.words .price)).IsHermitian)
    (ok : accepts d r a c v eigen t=true) :
    Holds t.result ((∑ j : Fin r,sym.eigenvalues (Tuple.sort sym.eigenvalues (Fin.castLE hr j)))+
      value (t.words .price)*value (t.words .overhead)) := by
  obtain ⟨p,fv,fw,order,g,res,_,rank,small,gn,rn,mag,delta,link,err,sum,radius,result⟩ :=
    of_decide_eq_true ok
  have smallReal : value (t.words .eta)<1 := by
    simpa only [index_value,one_value] using (strictMono_int_of_lt_succ ordered_succ) small
  exact ExtractedMatrices.site_from_source hr a c v eigen t.words t.pencil _ _
    t.delta t.error t.center t.radius t.result sym (fun _ hi _ hj => checked_entries p hi hj)
    (fun i hi j hj => fv ⟨i,hi⟩ ⟨j,hj⟩) (fun i hi => fw ⟨i,hi⟩) order
    (checked_run siteDefect t.gram g) (checked_run siteResidual t.residual res)
    (rank_value rank) smallReal gn rn mag delta link err sum radius result

end SpectralMenus.DenseSiteAudit
