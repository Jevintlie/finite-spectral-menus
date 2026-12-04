import VerifierExpressions
import SoftwareMatmul
import Pencils

open Matrix
namespace SpectralMenus.VerifierFormula
open Binary64 SoftwareInterval IntervalExpr VerifierExpressions

def matrixWords (task cost price : Nat) : WordField → Nat
  | .task => task
  | .cost => cost
  | .price => price
  | _ => 0

/-- At an arbitrary coordinate of the two equally shaped arrays, the
extracted expression encloses the entry of the physical pencil. -/
theorem pencil_entry {n : Nat} (a c : Fin n → Fin n → Nat) (p : Nat) (i j : Fin n) {out : Box}
    (ok : run (matrixWords (a i j) (c i j) p) (fun _ => point 0) matrix=some out) :
    Holds out (Pencils.pencil (fun k l => value (a k l)) (fun k l => value (c k l)) (value p) i j) := by
  exact sound _ _ (fun _ => 0) (fun _ => SoftwareMatmul.zero_ok) _ ok

variable (words : WordField → Nat) (boxes : BoxField → Box) (xs : BoxField → ℝ)
  (inputs : ∀ x, Holds (boxes x) (xs x))

theorem site_delta {out : Box} (ok : run words boxes siteDelta=some out) :
    (value (words .rho)+value (words .weight)*value (words .eta))/(1-value (words .eta))≤value out.hi := by
  have h := (sound words (fun _ => point 0) (fun _ => 0) (fun _ => SoftwareMatmul.zero_ok) siteDelta ok).2.2.2
  simpa only [siteDelta,exactValue,←show oneWord=0x3ff0000000000000 from rfl,one_value] using h

theorem site_error {out : Box} (ok : run words boxes siteError=some out) :
    value (words .rank)*value (words .delta)≤value out.hi :=
  (sound words (fun _ => point 0) (fun _ => 0) (fun _ => SoftwareMatmul.zero_ok) siteError ok).2.2.2

theorem preset_error {out : Box} (ok : run words boxes presetError=some out) :
    value (words .rank)*value (words .norm)*value (words .eta)≤value out.hi :=
  (sound words (fun _ => point 0) (fun _ => 0) (fun _ => SoftwareMatmul.zero_ok) presetError ok).2.2.2

include inputs

theorem site_result {out : Box} (ok : run words boxes siteResult=some out) :
    Holds out (xs .center+xs .correction+value (words .price)*value (words .overhead)) :=
  sound words boxes xs inputs _ ok

theorem preset_result {out : Box} (ok : run words boxes presetResult=some out) :
    Holds out (xs .center+xs .correction+value (words .price)*value (words .overhead)) :=
  sound words boxes xs inputs _ ok

/-- The lower endpoint actually read by pair_lower bounds the site's
objective minus the chord through the supplied endpoint enclosures. -/
theorem pair_lower {out : Box} (ok : run words boxes pairValue=some out) :
    let t := (value (words .price)-value (words .left))/(value (words .right)-value (words .left))
    value out.lo≤xs .site-((1-t)*xs .start+t*xs .finish) := by
  have h := (sound words boxes xs inputs _ ok).2.2.1
  simpa only [pairValue,exactValue,←show oneWord=0x3ff0000000000000 from rfl,one_value] using h

end SpectralMenus.VerifierFormula
