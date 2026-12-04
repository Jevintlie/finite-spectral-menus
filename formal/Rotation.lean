import Projectors
import Mathlib.Data.Real.Sqrt
import Mathlib.Data.Matrix.ColumnRowPartitioned

open Matrix
open scoped Matrix
namespace SpectralMenus.Rotation

variable {ι κ τ : Type*} [Fintype ι] [Fintype κ] [Fintype τ] [DecidableEq κ] [DecidableEq τ]

noncomputable def rotate (t : ℝ) (U V : Matrix ι κ ℝ) :=
  Real.sqrt (1-t) • U + Real.sqrt t • V

omit [Fintype κ] in
theorem gram {U V : Matrix ι κ ℝ} (u : Uᵀ*U=1) (v : Vᵀ*V=1) (cross : Uᵀ*V=0)
    {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1) :
    (rotate t U V)ᵀ * rotate t U V=1 := by
  have back : Vᵀ*U=0 := by simpa using congrArg Matrix.transpose cross
  have a := Real.mul_self_sqrt (sub_nonneg.mpr ht')
  have b := Real.mul_self_sqrt ht
  simp only [rotate,Matrix.transpose_add,Matrix.transpose_smul,Matrix.add_mul,Matrix.mul_add,
    Matrix.smul_mul,Matrix.mul_smul,u,v,cross,back,smul_zero,add_zero,zero_add,smul_smul]
  rw [a,b,←add_smul]; simp

omit [Fintype τ] [Fintype κ] in
/-- A common set of fixed columns can be retained when the low and high
subspaces overlap. The changing columns are paired orthogonal frames. -/
theorem full_frame {W : Matrix ι τ ℝ} {U V : Matrix ι κ ℝ}
    (w : Wᵀ*W=1) (u : Uᵀ*U=1) (v : Vᵀ*V=1) (uv : Uᵀ*V=0)
    (wu : Wᵀ*U=0) (wv : Wᵀ*V=0) {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1) :
    let Z := Matrix.fromCols W (rotate t U V)
    Zᵀ*Z=1 := by
  have zero : Wᵀ*rotate t U V=0 := by simp [rotate,Matrix.mul_add,Matrix.mul_smul,wu,wv]
  have back : (rotate t U V)ᵀ*W=0 := by simpa using congrArg Matrix.transpose zero
  simp only [Matrix.transpose_fromCols,Matrix.fromRows_mul_fromCols,w,zero,back,gram u v uv ht ht',
    Matrix.fromBlocks_one]

def energy (C : Matrix ι ι ℝ) (U : Matrix ι κ ℝ) := (Uᵀ*C*U).trace

omit [DecidableEq κ] in
theorem interpolation (C : Matrix ι ι ℝ) (U V : Matrix ι κ ℝ)
    (uv : (Uᵀ*C*V).trace=0) (vu : (Vᵀ*C*U).trace=0) {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1) :
    energy C (rotate t U V)=(1-t)*energy C U+t*energy C V := by
  simp only [energy,rotate,Matrix.transpose_add,Matrix.transpose_smul,Matrix.add_mul,
    Matrix.mul_add,Matrix.smul_mul,Matrix.mul_smul,Matrix.trace_add,Matrix.trace_smul,
    smul_eq_mul,uv,vu,mul_zero,add_zero,zero_add]
  nlinarith only [congrArg (fun z => z*(Uᵀ*C*U).trace) (Real.mul_self_sqrt (sub_nonneg.mpr ht')),
    congrArg (fun z => z*(Vᵀ*C*V).trace) (Real.mul_self_sqrt ht)]

omit [Fintype κ] [DecidableEq κ] in
theorem stays_in_cutoff (H : Matrix ι ι ℝ) (U V : Matrix ι κ ℝ) (c t : ℝ)
    (hu : H*U=c • U) (hv : H*V=c • V) :
    H*rotate t U V=c • rotate t U V := by
  simp only [rotate,Matrix.mul_add,Matrix.mul_smul,hu,hv,smul_add,smul_smul]
  rw [mul_comm (Real.sqrt (1-t)) c,mul_comm (Real.sqrt t) c]

end SpectralMenus.Rotation
