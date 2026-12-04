import GramProjector
import PackedTrace

open Matrix
namespace SpectralMenus.ExactFrame
open PackedTrace PackedBand

def ints (n r : Nat) (v : Columns) : Matrix (Fin n) (Fin r) Int := fun i j => v i j
def product (k : Nat) (a b : Columns) (i j : Nat) := isum k (fun l => a i l*b l j)
def trans (u : Columns) : Columns := fun i j => u j i

theorem product_eq (n k m : Nat) (a b : Columns) :
    ints n k a*ints k m b=ints n m (product k a b) := by
  ext i j; simp [Matrix.mul_apply,ints,product,isum_fin]

theorem stored_mul {n k m : Nat} {a b out : Columns}
    (test : ∀ i<n, ∀ j<m, product k a b i j=out i j) :
    ints n k a*ints k m b=ints n m out := by
  rw [product_eq]; ext i j; exact test i i.isLt j j.isLt

def validRow (k m : Nat) (a b out : Columns) (i : Nat) : Bool :=
  (List.range m).all fun j => decide (product k a b i j=out i j)

theorem checked_mul {n k m : Nat} {a b out : Columns} {depth : Nat} (hn : n≤2^depth)
    (check : PivotBox.testBlock (validRow k m a b out) 0 depth=true) :
    ints n k a*ints k m b=ints n m out := by
  apply stored_mul
  intro i hi j hj
  have row := PivotBox.block_sound _ 0 depth check i (Nat.zero_le _) (by omega)
  exact of_decide_eq_true (List.all_eq_true.mp row j (List.mem_range.mpr hj))

noncomputable def realMat {n r : Nat} (v : Matrix (Fin n) (Fin r) Int) : Matrix (Fin n) (Fin r) ℝ :=
  v.map (Int.castRingHom ℝ)

theorem checked_mul_padded {n k m : Nat} {a b out : Columns} {depth : Nat} (hn : n≤2^depth)
    (check : PivotBox.testBlock (fun i => if i<n then validRow k m a b out i else true) 0 depth=true) :
    ints n k a*ints k m b=ints n m out := by
  apply stored_mul
  intro i hi j hj
  have row := PivotBox.block_sound _ 0 depth check i (Nat.zero_le _) (by omega)
  simp only [if_pos hi] at row
  exact of_decide_eq_true (List.all_eq_true.mp row j (List.mem_range.mpr hj))

theorem real_mul {n k m : Nat} (a : Matrix (Fin n) (Fin k) Int) (b : Matrix (Fin k) (Fin m) Int) :
    realMat (a*b)=realMat a*realMat b := Matrix.map_mul

def diagonalScaled (d : Int) (i j : Nat) : Int := if i=j then d else 0

theorem scaled_identity (r : Nat) (d : Int) :
    realMat (ints r r (diagonalScaled d))=(d:ℝ) • (1 : Matrix (Fin r) (Fin r) ℝ) := by
  ext i j; by_cases eq : i=j
  · subst j; simp [realMat,ints,diagonalScaled,Matrix.one_apply]
  · simp [realMat,ints,diagonalScaled,Matrix.one_apply,eq,show i.val≠j.val from fun e => eq (Fin.ext e)]

/-- Certify an exact inverse of an integer Gram matrix with one shared
denominator. All rank-sized products can be checked before applying this
theorem. The conclusion identifies one projector shared by all objectives. -/
theorem projector {n r : Nat} (u g inv : Columns) (d : Int) (hd : d≠0)
    (gram : (ints n r u)ᵀ*ints n r u=ints r r g)
    (sym : (ints r r inv)ᵀ=ints r r inv)
    (inverse : ints r r inv*ints r r g=ints r r (diagonalScaled d)) :
    let U := realMat (ints n r u)
    let B := (d:ℝ)⁻¹ • realMat (ints r r inv)
    ∃ P : SpectralFamily.grass (Fin n) r, P.val*U=U ∧
      ∀ H : Matrix (Fin n) (Fin n) ℝ, (H*P.val).trace=(B*(Uᵀ*H*U)).trace := by
  let U := realMat (ints n r u)
  let B := (d:ℝ)⁻¹ • realMat (ints r r inv)
  have basisT : Uᵀ=realMat (ints n r u)ᵀ := rfl
  have symmetry : Bᵀ=B := by
    change ((d:ℝ)⁻¹ • (realMat (ints r r inv)))ᵀ=_
    rw [Matrix.transpose_smul]
    change _ • realMat ((ints r r inv)ᵀ)=_; rw [sym]
  have pair : B*(Uᵀ*U)=1 := by
    rw [basisT]
    change ((d:ℝ)⁻¹ • realMat (ints r r inv))*(realMat ((ints n r u)ᵀ)*realMat (ints n r u))=_
    rw [Matrix.smul_mul,←real_mul,gram,←real_mul,inverse,scaled_identity,smul_smul,
      inv_mul_cancel₀ (by exact_mod_cast hd),one_smul]
  obtain ⟨proj,tr,fix,h⟩ := GramProjector.from_inverse U B symmetry pair
  exact ⟨⟨_,proj,by simpa using tr⟩,fix,h⟩

def sumDiagProduct (n : Nat) (a b : Columns) := isum n (fun i => product n a b i i)

theorem trace_int (n : Nat) (a b : Columns) :
    (realMat (ints n n a)*realMat (ints n n b)).trace=(sumDiagProduct n a b:ℝ) := by
  rw [←real_mul,product_eq,sumDiagProduct,isum_fin,Int.cast_sum]
  rfl

theorem matrix_scaled (n w : Nat) (a : Entries) (b : Int) :
    matrix n w a b=(b:ℝ)⁻¹ • realMat (ints n n (coeff a w)) := by
  ext i j; rw [coeff_scaled]; simp [ints,realMat,div_eq_mul_inv,mul_comm]

theorem trace_value {n w r : Nat} (a : Entries) (b d : Int) (u inv au small : Columns)
    (applied : ints n n (coeff a w)*ints n r u=ints n r au)
    (compressed : (ints n r u)ᵀ*ints n r au=ints r r small) :
    let U := realMat (ints n r u)
    let B := (d:ℝ)⁻¹ • realMat (ints r r inv)
    (B*(Uᵀ*matrix n w a b*U)).trace=(sumDiagProduct r inv small:ℝ)/((d:ℝ)*b) := by
  dsimp only
  rw [matrix_scaled,Matrix.mul_assoc (realMat (ints n r u))ᵀ]
  simp only [Matrix.smul_mul,Matrix.mul_smul,Matrix.trace_smul]
  change _ • (_ • (realMat (ints r r inv)*(realMat ((ints n r u)ᵀ)*
    (realMat (ints n n (coeff a w))*realMat (ints n r u)))).trace)=_
  rw [←real_mul,applied,←real_mul,compressed,trace_int]
  simp only [smul_eq_mul,div_eq_mul_inv,_root_.mul_inv_rev]; ring

end SpectralMenus.ExactFrame
