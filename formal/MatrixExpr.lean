import VerifierMatrices

open Matrix
namespace SpectralMenus.MatrixExpr
open Binary64 SoftwareInterval SoftwareMatmul VerifierMatrices

inductive Axis where
  | ambient
  | frame

def Axis.size (n r : Nat) : Axis → Nat
  | .ambient => n
  | .frame => r

inductive Term : Axis → Axis → Type where
  | basis : Term .ambient .frame
  | pencil : Term .ambient .ambient
  | identity : Term .frame .frame
  | eigenDiag : Term .frame .frame
  | transpose {x y} : Term x y → Term y x
  | sub {x y} : Term x y → Term x y → Term x y
  | mul {x k y} : Term x k → Term k y → Term x y

variable {x y : Axis}

noncomputable def meaning {n r : Nat} (U : Matrix (Fin n) (Fin r) ℝ)
    (H : Matrix (Fin n) (Fin n) ℝ) (w : Nat → Nat) :
    {x y : Axis} → Term x y → Matrix (Fin (x.size n r)) (Fin (y.size n r)) ℝ
  | _,_,.basis => U
  | _,_,.pencil => H
  | _,_,.identity => 1
  | _,_,.eigenDiag => diagonal (fun i => value (w i.val))
  | _,_,.transpose t => (meaning U H w t)ᵀ
  | _,_,.sub a b => meaning U H w a-meaning U H w b
  | _,_,.mul a b => meaning U H w a*meaning U H w b

/-- The evaluation relation retains every intermediate array. A product
uses the left-to-right binary64 dot products of the dense verifier. -/
inductive Runs (n r : Nat) (u : Words2) (h : Array2) (w : Nat → Nat) :
    {x y : Axis} → Term x y → Array2 → Prop where
  | basis : Runs n r u h w .basis (pointArray u)
  | pencil : Runs n r u h w .pencil h
  | identity : Runs n r u h w .identity eye
  | eigenDiag : Runs n r u h w .eigenDiag (VerifierMatrices.diag w)
  | transpose {x y a v} : @Runs n r u h w x y a v → Runs n r u h w (.transpose a) (trans v)
  | sub {x y a b v z out} : @Runs n r u h w x y a v → Runs n r u h w b z →
      difference (x.size n r) (y.size n r) v z out → Runs n r u h w (.sub a b) out
  | mul {x k y a b v z out} : @Runs n r u h w x k a v → @Runs n r u h w k y b z →
      product (x.size n r) (k.size n r) (y.size n r) v z out → Runs n r u h w (.mul a b) out

theorem sound {n r : Nat} {u : Words2} {h : Array2} {w : Nat → Nat} {H : Matrix (Fin n) (Fin n) ℝ}
    (hu : ∀ i<n, ∀ j<r, finiteWord (u i j)=true) (hh : encloses h H)
    (hw : ∀ j<r, finiteWord (w j)=true) {t : Term x y} {out : Array2} (ok : Runs n r u h w t out) :
    encloses out (meaning (values n r u) H w t) := by
  induction ok with
  | basis => exact points u hu
  | pencil => exact hh
  | identity => exact eye_ok r
  | eigenDiag => exact diag_ok w hw
  | transpose _ ih => exact transposed ih
  | sub _ _ diff a b => exact difference_ok a b diff
  | mul _ _ prod a b => exact product_ok a b prod

/-- Store only arrays produced by arithmetic. Leaves and transpose views
are recovered from the inputs, so a trace cannot substitute a new basis. -/
def Evidence : {x y : Axis} → Term x y → Type
  | _,_,.transpose a => Evidence a
  | _,_,.sub a b => Evidence a × Evidence b × Array2
  | _,_,.mul a b => Evidence a × Evidence b × Array2
  | _,_,.basis | _,_,.pencil | _,_,.identity | _,_,.eigenDiag => Unit

def output (u : Words2) (h : Array2) (w : Nat → Nat) :
    {x y : Axis} → (t : Term x y) → Evidence t → Array2
  | _,_,.basis,_ => pointArray u
  | _,_,.pencil,_ => h
  | _,_,.identity,_ => eye
  | _,_,.eigenDiag,_ => VerifierMatrices.diag w
  | _,_,.transpose a,e => trans (output u h w a e)
  | _,_,.sub _ _,e => e.2.2
  | _,_,.mul _ _,e => e.2.2

def checkEntries (m n : Nat) (op : Nat → Nat → Option Box) (reported : Array2) : Bool :=
  (List.range m).all fun i => (List.range n).all fun j => decide (op i j=some (reported i j))

theorem checked_entries {m n : Nat} {op : Nat → Nat → Option Box} {reported : Array2}
    (ok : checkEntries m n op reported=true) {i j : Nat} (hi : i<m) (hj : j<n) :
    op i j=some (reported i j) := by
  have row := List.all_eq_true.mp ok i (List.mem_range.mpr hi)
  exact of_decide_eq_true (List.all_eq_true.mp row j (List.mem_range.mpr hj))

def check (n r : Nat) (u : Words2) (h : Array2) (w : Nat → Nat) :
    {x y : Axis} → (t : Term x y) → Evidence t → Bool
  | _,_,.basis,_ | _,_,.pencil,_ | _,_,.identity,_ | _,_,.eigenDiag,_ => true
  | _,_,.transpose a,e => check n r u h w a e
  | x,y,.sub a b,e =>
    let lhs := output u h w a e.1
    let rhs := output u h w b e.2.1
    check n r u h w a e.1 && check n r u h w b e.2.1 &&
      checkEntries (x.size n r) (y.size n r) (fun i j => SoftwareInterval.sub (lhs i j) (rhs i j)) e.2.2
  | x,y,@Term.mul _ k _ a b,e =>
    let lhs := output u h w a e.1
    let rhs := output u h w b e.2.1
    check n r u h w a e.1 && check n r u h w b e.2.1 &&
      checkEntries (x.size n r) (y.size n r) (fun i j => entry (k.size n r) i j lhs rhs) e.2.2

/-- An accepted finite trace discharges the matrix evaluation hypothesis in
the source-level spectral and saved-preset theorems. -/
theorem checked_run {n r : Nat} {u : Words2} {h : Array2} {w : Nat → Nat}
    {x y : Axis} (t : Term x y) (e : Evidence t) (ok : check n r u h w t e=true) :
    Runs n r u h w t (output u h w t e) := by
  induction t with
  | basis => exact .basis
  | pencil => exact .pencil
  | identity => exact .identity
  | eigenDiag => exact .eigenDiag
  | transpose a ih => exact .transpose (ih e ok)
  | sub a b ihA ihB =>
    obtain ⟨⟨ha,hb⟩,entries⟩ := (by simpa only [check,Bool.and_eq_true] using ok)
    exact .sub (ihA _ ha) (ihB _ hb) (fun _ hi _ hj => checked_entries entries hi hj)
  | mul a b ihA ihB =>
    obtain ⟨⟨ha,hb⟩,entries⟩ := (by simpa only [check,Bool.and_eq_true] using ok)
    exact .mul (ihA _ ha) (ihB _ hb) (fun _ hi _ hj => checked_entries entries hi hj)

end SpectralMenus.MatrixExpr
