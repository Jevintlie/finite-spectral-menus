import WordSturm

namespace SpectralMenus.VerifierSturm
open Binary64 SoftwareInterval

-- Generated from tridiagonal_verifier.py by export_sturm_loop.py.
def subtract (a b : Box) : Option Box := do
  let l ← SoftwareInterval.raw .sub a.lo b.hi
  let h ← SoftwareInterval.raw .sub a.hi b.lo
  box (index l-1) (index h+1)

def multiply (a b : Box) : Option Box := do
  let w0 ← raw .mul a.lo b.lo
  let w1 ← raw .mul a.lo b.hi
  let w2 ← raw .mul a.hi b.lo
  let w3 ← raw .mul a.hi b.hi
  box (min (min (index w0) (index w1)) (min (index w2) (index w3))-1) (max (max (index w0) (index w1)) (max (index w2) (index w3))+1)

def divide (a b : Box) : Option Box := do
  if index b.lo≤0 ∧ 0 ≤ index b.hi then none else
    let w0 ← raw .div a.lo b.lo
    let w1 ← raw .div a.lo b.hi
    let w2 ← raw .div a.hi b.lo
    let w3 ← raw .div a.hi b.hi
    box (min (min (index w0) (index w1)) (min (index w2) (index w3))-1) (max (max (index w0) (index w1)) (max (index w2) (index w3))+1)

def row (i : Nat) (diagonal edge previous : Box) (cut : Nat) : Option Box := do
  let current ← subtract diagonal (point cut)
  if i=0 then return current
  let square ← multiply edge edge
  let quotient ← divide square previous
  subtract current quotient

def resolved (pivot : Box) := finiteWord pivot.lo && finiteWord pivot.hi &&
  decide (index pivot.hi < 0 ∨ 0 < index pivot.lo)

def run (diag edge : Nat → Box) (cut : Nat) : Nat → Option (Box × Nat)
  | 0 => some (point 0,0)
  | i+1 => do
    let (previous,total) ← run diag edge cut i
    let current ← row i (diag i) (edge (i-1)) previous cut
    if resolved current then return (current,total + (if index current.hi < 0 then 1 else 0))
    else none

end SpectralMenus.VerifierSturm
