import PackedBand
import BasisEnclosure

open Matrix
open scoped BigOperators
namespace SpectralMenus.PackedTrace
open PackedBand BasisEnclosure

def isum : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => isum n f+f n

theorem isum_range (n : Nat) (f : Nat → Int) : isum n f=∑ i ∈ Finset.range n, f i := by
  induction n with
  | zero => simp [isum]
  | succ n ih => rw [isum,Finset.sum_range_succ,ih]

theorem isum_fin (n : Nat) (f : Nat → Int) : isum n f=∑ i : Fin n, f i.val := by
  rw [isum_range,Fin.sum_univ_eq_sum_range]

def bandSum (n w i : Nat) (f : Nat → Int) :=
  let first := i-w
  isum (min n (i+w+1)-first) (fun k => f (first+k))

theorem band_sum_eq (n w i : Nat) (f : Nat → Int)
    (zero : ∀ j<n, w < max i j-min i j → f j=0) :
    bandSum n w i f=∑ j : Fin n, f j.val := by
  rw [bandSum,isum_range,Fin.sum_univ_eq_sum_range,←Finset.sum_Ico_eq_sum_range]
  apply Finset.sum_subset
  · intro j hj; have h := (Finset.mem_Ico.mp hj).2; apply Finset.mem_range.mpr; omega
  · intro j hj outside
    have hj' := Finset.mem_range.mp hj
    apply zero j hj'
    simp only [Finset.mem_Ico,not_and] at outside
    omega

def coeff (a : Entries) (w i j : Nat) : Int :=
  let row := max i j
  let d := row-min i j
  if d≤w then a row d else 0

theorem coeff_scaled (a : Entries) (n w : Nat) (b : Int) (i j : Fin n) :
    matrix n w a b i j=(coeff a w i.val j.val:ℝ)/b := by
  dsimp only [matrix,coeff]; split_ifs <;> simp

abbrev Columns := Nat → Nat → Int
noncomputable def basis (n r : Nat) (u : Columns) (s : Int) : Matrix (Fin n) (Fin r) ℝ :=
  fun i k => (u i.val k.val:ℝ)/s

def gram (n : Nat) (u : Columns) (j k : Nat) := isum n (fun i => u i j*u i k)
def defect (n r : Nat) (u : Columns) (s : Int) (j : Nat) := isum r (fun k =>
  |gram n u j k - (if j=k then s^2 else 0)|)

def rowNorm (n w : Nat) (a : Entries) (i : Nat) := bandSum n w i (fun j => |coeff a w i j|)

def form (n w : Nat) (a : Entries) (u : Columns) (k : Nat) := isum n (fun i =>
  u i k * bandSum n w i (fun j => coeff a w i j * u j k))
def center (n w r : Nat) (a : Entries) (u : Columns) := isum r (form n w a u)

theorem gram_eq (n r : Nat) (u : Columns) (s : Int) (j k : Fin r) :
    ((basis n r u s)ᵀ*basis n r u s) j k=(gram n u j.val k.val:ℝ)/(s:ℝ)^2 := by
  rw [gram,isum_fin,Int.cast_sum,Finset.sum_div,Matrix.mul_apply]
  apply Finset.sum_congr rfl
  intro i _
  simp [basis,div_mul_div_comm,pow_two]

theorem row_norm_bound {n w : Nat} (a : Entries) {b bound : Int} (hb : 0<b)
    (test : ∀ i<n, rowNorm n w a i≤bound) : rowBound (matrix n w a b) ((bound:ℝ)/b) := by
  intro i
  have pos : (0:ℝ)<b := by exact_mod_cast hb
  have eq := band_sum_eq n w i.val (fun j => |coeff a w i.val j|) (by
    intro j hj h; simp [coeff,not_le.mpr h])
  have h := test i.val i.isLt
  rw [rowNorm,eq] at h
  simp only [coeff_scaled,abs_div,abs_of_pos pos,←Int.cast_abs,←Finset.sum_div,←Int.cast_sum]
  exact (div_le_div_iff_of_pos_right pos).mpr (by exact_mod_cast h)

theorem gram_bound {n r : Nat} (u : Columns) {s err : Int} (hs : s≠0)
    (test : ∀ j<r, defect n r u s j≤err) :
    rowBound ((basis n r u s)ᵀ*basis n r u s-1) ((err:ℝ)/(s:ℝ)^2) := by
  have pos : 0<(s:ℝ)^2 := sq_pos_of_ne_zero (by exact_mod_cast hs)
  intro j
  have term (k : Fin r) :
      |(((basis n r u s)ᵀ*basis n r u s)-(1 : Matrix (Fin r) (Fin r) ℝ)) j k| =
      ((|gram n u j.val k.val-(if j.val=k.val then s^2 else 0)|:Int):ℝ)/(s:ℝ)^2 := by
    simp only [Matrix.sub_apply,gram_eq,Matrix.one_apply]
    by_cases eq : j=k
    · subst k; simp only [if_pos rfl,Int.cast_abs,Int.cast_sub,Int.cast_pow]
      rw [←abs_of_pos pos,←abs_div,abs_of_pos pos]
      congr 1
      field_simp
    · simp [eq,show j.val≠k.val from fun h => eq (Fin.ext h),abs_div,abs_of_pos pos]
  simp only [term,←Finset.sum_div,←Int.cast_sum]
  apply (div_le_div_iff_of_pos_right pos).mpr
  have h := test j.val j.isLt
  rw [defect,isum_fin] at h
  exact_mod_cast h

theorem trace_eq (n w r : Nat) (a : Entries) (u : Columns) (b s : Int) :
    let U := basis n r u s
    (Uᵀ*matrix n w a b*U).trace=(center n w r a u:ℝ)/((s:ℝ)^2*b) := by
  dsimp only
  rw [center,isum_fin,Int.cast_sum,Finset.sum_div,Matrix.mul_assoc]
  apply Finset.sum_congr rfl
  intro k _
  change ((basis n r u s)ᵀ * (matrix n w a b * basis n r u s)) k k=_
  rw [Matrix.mul_apply,form,isum_fin,Int.cast_sum,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  rw [band_sum_eq,Int.cast_mul,Int.cast_sum,Matrix.mul_apply]
  · simp only [basis,transpose_apply,coeff_scaled,Int.cast_mul,Finset.mul_sum,Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    simp only [div_eq_mul_inv,_root_.mul_inv_rev,inv_pow]
    ring
  · intro j hj h; simp [coeff,not_le.mpr h]

/-- The same normalized preset works for all price pencils. The verified
inputs are integer dot products, absolute row sums and a Gram defect. -/
theorem actual_preset {n r : Nat} (u : Columns) {s err : Int} (hs : s≠0)
    (small : err<s^2) (rows : ∀ j<r, defect n r u s j≤err) :
    let U := basis n r u s
    ∃ P : SpectralFamily.grass (Fin n) r, P.val*U=U ∧
      ∀ (w : Nat) (a : Entries) (b bound : Int), 0<b → (∀ i<n, rowNorm n w a i≤bound) →
      |(matrix n w a b*P.val).trace - (center n w r a u:ℝ)/((s:ℝ)^2*b)| ≤
        (r:ℝ)*((bound:ℝ)/b)*((err:ℝ)/(s:ℝ)^2) := by
  let U := basis n r u s
  have spos : 0<(s:ℝ)^2 := sq_pos_of_ne_zero (by exact_mod_cast hs)
  have eta : (err:ℝ)/(s:ℝ)^2<1 := (div_lt_one spos).mpr (by exact_mod_cast small)
  obtain ⟨Q,V,v,_,_,_,_,_,uQ,ortho,proj,tr,energy⟩ :=
    polar_trace_enclosure U eta (gram_bound u hs rows)
  refine ⟨⟨Q*Qᵀ,proj,by simpa using tr⟩,?_,?_⟩
  · change Q*Qᵀ*U=U
    rw [uQ]
    simp only [←Matrix.mul_assoc,show Q*Qᵀ*Q=Q by rw [Matrix.mul_assoc,ortho,Matrix.mul_one]]
  · intro w a b bound hb h
    have sym : (matrix n w a b)ᵀ=matrix n w a b := by simpa [Matrix.IsHermitian] using (symmetric n w a b).eq
    have bound' := energy (matrix n w a b) ((bound:ℝ)/b) sym (row_norm_bound a hb h)
    rw [abs_sub_comm]
    simpa only [U,trace_eq,Fintype.card_fin] using bound'

end SpectralMenus.PackedTrace
