import PackedBand

open Matrix
namespace SpectralMenus.ControlHistory
open PackedBand

private theorem eigen_eq {n : Nat} {A B : LDL.Square n} (a : A.IsHermitian)
    (b : B.IsHermitian) (eq : A=B) : a.eigenvalues=b.eigenvalues := by cases eq; rfl

/-- Specialization of the packed checker to an integral test matrix H.
The scale m can be any common positive denominator for the history. -/
theorem count {n w : Nat} (a : Entries) (store : Store) (m t : Int)
    (hm : 0<m)
    (checks : ∀ i<n,rowCheck n w (fun j k => -a j k) (fun _ _ => 0) store m 0 t i=true) :
    let s := symmetric n w a 1
    (Finset.univ.filter fun i => s.eigenvalues i<(t:ℝ)/m).card=countNeg store w n := by
  let neg := fun j k => -a j k
  let zero : Entries := fun _ _ => 0
  have h := pencil_count_rows (n:=n) (w:=w) neg zero store 1 m 0 t (by decide) hm checks
  have same : Pencils.pencil (matrix n w neg 1) (matrix n w zero 1) (((0:Int):ℝ)/(m:ℝ))=matrix n w a 1 := by
    ext i j; simp [Pencils.pencil,matrix,neg]; split_ifs <;> simp
  have ev := eigen_eq (Pencils.symmetric_pencil (symmetric n w neg 1) (symmetric n w zero 1) _)
    (symmetric n w a 1) same
  dsimp only at h ⊢
  simpa only [ev,Int.cast_one,one_mul] using h

end SpectralMenus.ControlHistory
