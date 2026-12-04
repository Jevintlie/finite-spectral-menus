import PathTrace

open Matrix
open scoped BigOperators
namespace SpectralMenus.DyadicTrace
open SturmCheck PathTrace

def sumBlock (f : Nat → Int) (start : Nat) : Nat → Int
  | 0 => f start
  | d+1 => sumBlock f start d + sumBlock f (start+2^d) d

theorem sum_range (f : Nat → Int) (s d : Nat) :
    sumBlock f s d=∑ i ∈ Finset.range (2^d), f (s+i) := by
  induction d generalizing s with
  | zero => simp [sumBlock]
  | succ d ih =>
    rw [sumBlock,pow_succ,Nat.mul_two,Finset.sum_range_add,ih,ih]
    simp only [Nat.add_assoc]

theorem sum_fin (f : Nat → Int) (d : Nat) :
    sumBlock f 0 d=∑ i : Fin (2^d), f i.val := by
  rw [sum_range,Fin.sum_univ_eq_sum_range]
  simp

abbrev Columns := Nat → Fin 2 → Int
noncomputable def basis (d : Nat) (u : Columns) (s : Int) : Matrix (Fin (2^d)) (Fin 2) ℝ :=
  fun i k => (u i.val k:ℝ)/s

def gramTerm (u : Columns) (j k : Fin 2) (i : Nat) := u i j * u i k
def prior (u : Columns) (i : Nat) (k : Fin 2) := if i=0 then 0 else u (i-1) k
def matrixTerm (a : Nat → Row) (u : Columns) (j k : Fin 2) (i : Nat) : Int :=
  u i j*(a i).1*u i k + u i j*((a i).2*prior u i k) + u i k*((a i).2*prior u i j)

theorem previous_eq (d : Nat) (u : Columns) (s : Int) (i : Fin (2^d)) (k : Fin 2) :
    previous (basis d u s) i k=(prior u i.val k:ℝ)/s := by
  by_cases z : i.val=0 <;> simp [previous,basis,prior,z]

theorem gram_scaled (d : Nat) (u : Columns) (s : Int) (j k : Fin 2) :
    let U := basis d u s
    (Uᵀ*U) j k=(sumBlock (gramTerm u j k) 0 d:ℝ)/(s:ℝ)^2 := by
  dsimp only
  rw [gram_entry,sum_fin,Int.cast_sum,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  simp [basis,gramTerm,div_mul_div_comm,pow_two]

theorem compressed_scaled (d : Nat) (a : Nat → Row) (base : Int) (u : Columns)
    (s : Int) (j k : Fin 2) :
    let U := basis d u s
    (Uᵀ*matrix (fun i : Fin (2^d) => a i.val) base*U) j k =
      (sumBlock (matrixTerm a u j k) 0 d:ℝ)/((s:ℝ)^2*base) := by
  dsimp only
  rw [compressed_entry,sum_fin,Int.cast_sum,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  simp only [previous_eq,basis,matrixTerm,Int.cast_mul,Int.cast_add]
  simp only [div_eq_mul_inv,_root_.mul_inv_rev,inv_pow]
  ring

def gramSum (d : Nat) (u : Columns) (j k : Fin 2) := sumBlock (gramTerm u j k) 0 d
def entrySum (d : Nat) (a : Nat → Row) (u : Columns) (j k : Fin 2) :=
  sumBlock (matrixTerm a u j k) 0 d

/-- Using the archived dyadic columns, the exact trace depends on seven
integer dot products. The common basis scale cancels under normalization. -/
theorem rank_two_trace (d : Nat) (u : Columns) (s : Int) (hs : s ≠ 0)
    (g h k : Int) (g00 : gramSum d u 0 0=g) (g01 : gramSum d u 0 1=h)
    (g11 : gramSum d u 1 1=k) (full : g*k-h^2 ≠ 0) :
    ∃ P : SpectralFamily.grass (Fin (2^d)) 2, P.val*basis d u s=basis d u s ∧
      ∀ (a : Nat → Row) (base : Int), base ≠ 0 →
      ((matrix (fun i : Fin (2^d) => a i.val) base)*P.val).trace =
        ((k*entrySum d a u 0 0-h*entrySum d a u 0 1-h*entrySum d a u 1 0+
           g*entrySum d a u 1 1:Int):ℝ) / (((g*k-h^2)*base:Int):ℝ) := by
  let U := basis d u s
  let m := (s:ℝ)^2
  have sm : m ≠ 0 := pow_ne_zero _ (by exact_mod_cast hs)
  have det : (g:ℝ)*k-(h:ℝ)^2 ≠ 0 := by exact_mod_cast full
  have adj : (Uᵀ*U)ᵀ=Uᵀ*U := by simp
  have cross := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ => M 0 1) adj
  change (Uᵀ*U) 1 0=(Uᵀ*U) 0 1 at cross
  have ent (j l : Fin 2) : (Uᵀ*U) j l=(gramSum d u j l:ℝ)/m := gram_scaled ..
  have gram : Uᵀ*U=!![(g:ℝ)/m,(h:ℝ)/m;(h:ℝ)/m,(k:ℝ)/m] := by
    ext i j; fin_cases i <;> fin_cases j
    · exact (ent 0 0).trans (by rw [g00]; rfl)
    · exact (ent 0 1).trans (by rw [g01]; rfl)
    · exact cross.trans ((ent 0 1).trans (by rw [g01]; rfl))
    · exact (ent 1 1).trans (by rw [g11]; rfl)
  have den : (g:ℝ)/m*(k/m)-((h:ℝ)/m)^2=(g*k-h^2)/m^2 := by ring
  have nz : (g:ℝ)/m*(k/m)-((h:ℝ)/m)^2 ≠ 0 := den ▸ div_ne_zero det (pow_ne_zero _ sm)
  obtain ⟨proj,tr,fix,cost⟩ := GramProjector.rank_two U _ _ _ gram nz
  refine ⟨⟨_,proj,by simpa using tr⟩,fix,?_⟩
  intro a base hb
  have hb' : (base:ℝ) ≠ 0 := by exact_mod_cast hb
  rw [cost]
  simp only [U,compressed_scaled,entrySum,Int.cast_mul,Int.cast_add,Int.cast_sub,Int.cast_pow]
  change (_ / _) = _
  rw [den]
  dsimp only [m] at *
  field_simp [sm,hs,hb',det] <;> ring

end SpectralMenus.DyadicTrace
