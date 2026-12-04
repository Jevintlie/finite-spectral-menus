import DenseArithmetic

open Matrix
namespace SpectralMenus.VerifierMatrices
open Binary64 SoftwareInterval SoftwareMatmul SoftwareRowNorm VerifierFormula VerifierExpressions

abbrev Array2 := Nat → Nat → Box
abbrev Words2 := Nat → Nat → Nat

def encloses {m n : Nat} (b : Array2) (A : Matrix (Fin m) (Fin n) ℝ) :=
  ∀ i j, Holds (b i.val j.val) (A i j)

def pointArray (w : Words2) : Array2 := fun i j => point (w i j)
def trans (a : Array2) : Array2 := fun i j => a j i
noncomputable def values (m n : Nat) (w : Words2) : Matrix (Fin m) (Fin n) ℝ :=
  fun i j => value (w i.val j.val)

theorem points {m n : Nat} (w : Words2) (ok : ∀ i<m, ∀ j<n, finiteWord (w i j)=true) :
    encloses (pointArray w) (values m n w) :=
  fun i j => point_ok (ok _ i.isLt _ j.isLt)

theorem transposed {m n : Nat} {a : Array2} {A : Matrix (Fin m) (Fin n) ℝ} (h : encloses a A) :
    encloses (trans a) Aᵀ := fun i j => h j i

def product (m k n : Nat) (a b c : Array2) :=
  ∀ i<m, ∀ j<n, entry k i j a b=some (c i j)

theorem product_ok {m k n : Nat} {a b c : Array2} {A : Matrix (Fin m) (Fin k) ℝ}
    {B : Matrix (Fin k) (Fin n) ℝ} (ha : encloses a A) (hb : encloses b B)
    (ok : product m k n a b c) : encloses c (A*B) :=
  fun i j => entry_ok _ _ a b ha hb i j (ok i i.isLt j j.isLt)

def difference (m n : Nat) (a b c : Array2) :=
  ∀ i<m, ∀ j<n, sub (a i j) (b i j)=some (c i j)

theorem difference_ok {m n : Nat} {a b c : Array2} {A B : Matrix (Fin m) (Fin n) ℝ}
    (ha : encloses a A) (hb : encloses b B) (ok : difference m n a b c) : encloses c (A-B) :=
  fun i j => sub_ok (ha i j) (hb i j) (ok i i.isLt j j.isLt)

def eye : Array2 := fun i j => point (if i=j then oneWord else 0)
def diag (w : Nat → Nat) : Array2 := fun i j => point (if i=j then w i else 0)

theorem eye_ok (n : Nat) : encloses eye (1 : Matrix (Fin n) (Fin n) ℝ) := by
  intro i j
  by_cases eq : i=j
  · subst j; simpa [eye,one_value] using (point_ok (a:=oneWord) (by decide))
  · have ne : i.val≠j.val := fun h => eq (Fin.ext h)
    simpa [eye,ne,Matrix.one_apply,eq] using zero_ok

theorem diag_ok {n : Nat} (w : Nat → Nat) (finite : ∀ i<n,finiteWord (w i)=true) :
    encloses (diag w) (diagonal (fun i : Fin n => value (w i.val))) := by
  intro i j
  by_cases eq : i=j
  · subst j; simpa [diag] using point_ok (finite _ i.isLt)
  · have ne : i.val≠j.val := fun h => eq (Fin.ext h)
    simpa [diag,ne,Matrix.diagonal_apply,eq] using zero_ok

theorem pencil {n : Nat} (a c : Words2) (p : Nat) (h : Array2)
    (ok : ∀ i<n, ∀ j<n, IntervalExpr.run (matrixWords (a i j) (c i j) p) (fun _ => point 0) matrix=some (h i j)) :
    encloses h (Pencils.pencil (values n n a) (values n n c) (value p)) :=
  fun i j => pencil_entry (fun k l => a k.val l.val) (fun k l => c k.val l.val) p i j (ok i i.isLt j j.isLt)

/-- The same two nested matmul calls form the spectral and saved-preset
congruences. The output encloses their real matrix product entrywise. -/
theorem congruence {n r : Nat} {u h hu b : Array2} {H : Matrix (Fin n) (Fin n) ℝ}
    {U : Matrix (Fin n) (Fin r) ℝ} (uu : encloses u U) (hh : encloses h H)
    (p : product n n r h u hu) (q : product r n r (trans u) hu b) : encloses b (Uᵀ*H*U) := by
  rw [Matrix.mul_assoc]
  exact product_ok (transposed uu) (product_ok hh uu p) q

theorem gram_defect {n r : Nat} {u g d : Array2} {U : Matrix (Fin n) (Fin r) ℝ}
    (uu : encloses u U) (p : product r n r (trans u) u g) (q : difference r r g eye d) :
    encloses d (Uᵀ*U-1) := difference_ok (product_ok (transposed uu) uu p) (eye_ok r) q

def traceSum (r : Nat) (b : Array2) := accumulate (fun i => some (b i i)) r

theorem trace_ok {r : Nat} {b : Array2} {M : Matrix (Fin r) (Fin r) ℝ} (enc : encloses b M) {v : Box}
    (ok : traceSum r b=some v) : Holds v M.trace := by
  let x (j : Nat) := if h : j<r then M ⟨j,h⟩ ⟨j,h⟩ else 0
  have h := accumulate_ok _ x (n:=r) (fun j hj t ht => by
    cases ht
    simpa only [x,dif_pos hj] using enc ⟨j,hj⟩ ⟨j,hj⟩) ok
  simpa only [Matrix.trace,Matrix.diag_apply,←Fin.sum_univ_eq_sum_range,x,dif_pos,Fin.is_lt] using h

end SpectralMenus.VerifierMatrices
