import GramProjector
import PivotBox

open Matrix
open scoped Matrix BigOperators

namespace SpectralMenus.PathTrace
open SturmCheck

variable {n : Nat}

def lower (v : Fin n → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  fun i j => if i.val=j.val+1 then v i else 0

theorem decompose (a : Fin n → Row) (scale : Int) :
    let d := fun i => ((a i).1:ℝ)/scale
    let b := fun i => ((a i).2:ℝ)/scale
    matrix a scale = diagonal d + lower b + (lower b)ᵀ := by
  ext i j
  simp only [matrix,Matrix.add_apply,diagonal_apply,lower,transpose_apply]
  split_ifs <;> first | omega | simp_all

def previous (U : Matrix (Fin n) (Fin 2) ℝ) (i : Fin n) (k : Fin 2) : ℝ :=
  if i.val=0 then 0 else U ⟨i.val-1,by omega⟩ k

theorem lower_apply (v : Fin n → ℝ) (U : Matrix (Fin n) (Fin 2) ℝ) (i : Fin n) (k : Fin 2) :
    (lower v * U) i k=v i * previous U i k := by
  rw [Matrix.mul_apply]
  by_cases zero : i.val=0
  · have h (j : Fin n) : i.val ≠ j.val+1 := by omega
    simp [lower,h,previous,zero]
  · let j : Fin n := ⟨i.val-1,by omega⟩
    have succ : i.val=j.val+1 := by dsimp [j]; omega
    rw [Finset.sum_eq_single j]
    · simp only [lower,if_pos succ,previous,if_neg zero]; rfl
    · intro u _ ne
      have h : i.val ≠ u.val+1 := by intro eq; apply ne; apply Fin.ext; omega
      simp [lower,h]
    · simp

theorem gram_entry (U : Matrix (Fin n) (Fin 2) ℝ) (j k : Fin 2) :
    (Uᵀ*U) j k=∑ i, U i j * U i k := rfl

theorem lower_entry (v : Fin n → ℝ) (U : Matrix (Fin n) (Fin 2) ℝ) (j k : Fin 2) :
    (Uᵀ*lower v*U) j k=∑ i, U i j * (v i * previous U i k) := by
  rw [Matrix.mul_assoc]
  simp only [Matrix.mul_apply,transpose_apply] at *
  apply Finset.sum_congr rfl
  intro i _
  rw [←lower_apply,Matrix.mul_apply]

/-- A tridiagonal compressed matrix entry needs one diagonal term and
two terms per incoming edge. The latter both vanish in row zero. -/
theorem compressed_entry (a : Fin n → Row) (scale : Int)
    (U : Matrix (Fin n) (Fin 2) ℝ) (j k : Fin 2) :
    (Uᵀ * matrix a scale * U) j k =
      ∑ i, (U i j * (((a i).1:ℝ)/scale) * U i k +
        U i j * ((((a i).2:ℝ)/scale) * previous U i k) +
        U i k * ((((a i).2:ℝ)/scale) * previous U i j)) := by
  let d := fun i => ((a i).1:ℝ)/scale
  let b := fun i => ((a i).2:ℝ)/scale
  have tr : Uᵀ*(lower b)ᵀ*U=(Uᵀ*lower b*U)ᵀ := by simp [Matrix.mul_assoc]
  rw [decompose]
  simp only [Matrix.mul_add,Matrix.add_mul,Matrix.add_apply]
  change (Uᵀ*diagonal d*U) j k+(Uᵀ*lower b*U) j k+(Uᵀ*(lower b)ᵀ*U) j k=_
  rw [tr,transpose_apply,lower_entry,lower_entry,Matrix.mul_apply]
  simp [Matrix.mul_diagonal,Finset.sum_add_distrib,d,b]

end SpectralMenus.PathTrace
