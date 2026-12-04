import RoundedOps
import PackedTrace

open Matrix
namespace SpectralMenus.PrimitiveWords
open Binary64 RoundedOps PackedTrace

/-- Compare a scaled rational to two finite output words entirely in integers. -/
def enclosed (q : Ratio) (lo hi : Nat) := finiteWord lo && finiteWord hi &&
  decide (0<q.den ∧ ticks lo*q.den≤q.num ∧ q.num≤ticks hi*q.den)

theorem bounds {q : Ratio} {lo hi : Nat} (ok : enclosed q lo hi=true) :
    decode lo=some (value lo) ∧ decode hi=some (value hi) ∧
    value lo≤exactValue q ∧ exactValue q≤value hi := by
  simp only [enclosed,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨l,h⟩,den,a,b⟩ := ok
  have d : (0:ℝ)<q.den := by exact_mod_cast den
  have s : (0:ℝ)<(scale:ℝ) := by norm_num [scale]
  have v (w : Nat) : value w=(ticks w:ℝ)/(scale:ℝ) := by simp [value,scale]
  refine ⟨by simp [decode,l],by simp [decode,h],?_⟩
  rw [v,v,exactValue,←div_div,div_le_div_iff_of_pos_right s,div_le_div_iff_of_pos_right s,
    le_div_iff₀ d,div_le_iff₀ d]
  exact ⟨by exact_mod_cast a,by exact_mod_cast b⟩

structure Scalar where
  op : Op
  a : Nat
  b : Nat
  lo : Nat
  hi : Nat

def scalarOK (r : Scalar) := finiteWord r.a && finiteWord r.b && enclosed (ratio r.op r.a r.b) r.lo r.hi

theorem scalar_sound (r : Scalar) (h : scalarOK r=true) :
    decode r.a=some (value r.a) ∧ decode r.b=some (value r.b) ∧
    decode r.lo=some (value r.lo) ∧ decode r.hi=some (value r.hi) ∧
    value r.lo≤eval r.op (value r.a) (value r.b) ∧ eval r.op (value r.a) (value r.b)≤value r.hi := by
  simp only [scalarOK,Bool.and_eq_true] at h
  obtain ⟨⟨a,b⟩,e⟩ := h
  exact ⟨by simp [decode,a],by simp [decode,b],by simpa only [operation_value] using bounds e⟩

def dotRatio (k : Nat) (a b : Nat → Nat) : Ratio :=
  ⟨isum k (fun i => ticks (a i)*ticks (b i)),scale⟩

theorem dot_value (k : Nat) (a b : Nat → Nat) :
    exactValue (dotRatio k a b)=∑ i : Fin k,value (a i)*value (b i) := by
  simp only [dotRatio,exactValue,isum_fin,Int.cast_sum,Int.cast_mul,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  rw [value,value,div_mul_div_comm]
  simp [scale]

structure ProductRun where
  m : Nat
  k : Nat
  n : Nat
  a : Nat → Nat → Nat
  b : Nat → Nat → Nat
  lo : Nat → Nat → Nat
  hi : Nat → Nat → Nat

def finiteMatrix (m n : Nat) (a : Nat → Nat → Nat) :=
  (List.range m).all fun i => (List.range n).all fun j => finiteWord (a i j)

def productOK (r : ProductRun) :=
  finiteMatrix r.m r.k r.a && finiteMatrix r.k r.n r.b &&
  (List.range r.m).all fun i => (List.range r.n).all fun j =>
    enclosed (dotRatio r.k (r.a i) (fun t => r.b t j)) (r.lo i j) (r.hi i j)

noncomputable def matrixValue (m n : Nat) (f : Nat → Nat → Nat) :
    Matrix (Fin m) (Fin n) ℝ := fun i j => value (f i j)

theorem product_sound (r : ProductRun) (ok : productOK r=true) (i : Fin r.m) (j : Fin r.n) :
    let x := (matrixValue r.m r.k r.a*matrixValue r.k r.n r.b) i j
    decode (r.lo i j)=some (value (r.lo i j)) ∧ decode (r.hi i j)=some (value (r.hi i j)) ∧
      value (r.lo i j)≤x ∧ x≤value (r.hi i j) := by
  simp only [productOK,Bool.and_eq_true] at ok
  have row := List.all_eq_true.mp ok.2 i.val (List.mem_range.mpr i.isLt)
  have out := bounds (List.all_eq_true.mp row j.val (List.mem_range.mpr j.isLt))
  simpa only [dot_value,Matrix.mul_apply,matrixValue] using out

end SpectralMenus.PrimitiveWords
