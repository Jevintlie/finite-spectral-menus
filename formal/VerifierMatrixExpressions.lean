import MatrixExpr

namespace SpectralMenus.VerifierMatrixExpressions
open MatrixExpr

def siteDefect : Term .frame .frame := (.sub (.mul (.transpose .basis) .basis) .identity)
def siteCompressed : Term .frame .frame := (.mul (.transpose .basis) (.mul .pencil .basis))
def siteResidual : Term .frame .frame := (.sub (.mul (.transpose .basis) (.mul .pencil .basis)) .eigenDiag)
def presetDefect : Term .frame .frame := (.sub (.mul (.transpose .basis) .basis) .identity)
def presetCompressed : Term .frame .frame := (.mul (.transpose .basis) (.mul .pencil .basis))

open SoftwareInterval Binary64

def kernelAdd (a b : Box) : Option Box := do
  let l ← SoftwareInterval.raw .add a.lo b.lo
  let h ← SoftwareInterval.raw .add a.hi b.hi
  SoftwareInterval.box (Binary64.index l-1) (Binary64.index h+1)

def kernelNeg (a : Box) := box (-index a.hi) (-index a.lo)

def kernelSub (a b : Box) := (kernelNeg b).bind (kernelAdd a)

def kernelMul (a b : Box) : Option Box := do
  let w0 ← SoftwareInterval.raw .mul a.lo b.lo
  let w1 ← SoftwareInterval.raw .mul a.lo b.hi
  let w2 ← SoftwareInterval.raw .mul a.hi b.lo
  let w3 ← SoftwareInterval.raw .mul a.hi b.hi
  box (min (min (index w0) (index w1)) (min (index w2) (index w3))-1) (max (max (index w0) (index w1)) (max (index w2) (index w3))+1)

def kernelReciprocal (b : Box) : Option Box := do
  if index b.lo ≤ 0 then none else
    let l ← SoftwareInterval.raw .div SoftwareInterval.oneWord b.hi
    let h ← SoftwareInterval.raw .div SoftwareInterval.oneWord b.lo
    SoftwareInterval.box (Binary64.index l-1) (Binary64.index h+1)

def kernelDiv (a b : Box) := (kernelReciprocal b).bind (kernelMul a)

def broadcastEntry (k i j : Nat) (a b : VerifierMatrices.Array2) :=
  SoftwareMatmul.accumulate (fun t => kernelMul
    ⟨(a i t).lo,(a i t).hi⟩ ⟨(b t j).lo,(b t j).hi⟩) k

end SpectralMenus.VerifierMatrixExpressions
