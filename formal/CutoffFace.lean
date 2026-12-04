import Pencils

open Matrix
open scoped Matrix
namespace SpectralMenus.CutoffFace
open Projectors

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

noncomputable def lowerSet (v : ι → ℝ) (c : ℝ) := Finset.univ.filter (fun i => v i < c)

def onTie (v : ι → ℝ) (c : ℝ) (T : Matrix ι ι ℝ) :=
  ∀ i j, v i ≠ c ∨ v j ≠ c → T i j = 0

/-- Any optimizer splits into the occupied lower eigenspace and an orthogonal
projector supported entirely on the tied block. Works also for an empty block. -/
theorem split {P : Matrix ι ι ℝ} (hp : Projection P) (v : ι → ℝ) (c : ℝ)
    (weights : ∀ i, (v i < c → P i i = 1) ∧ (c < v i → P i i = 0)) :
    let D := diagonal (mark (lowerSet v c))
    ∃ T : Matrix ι ι ℝ, P = D + T ∧ Projection T ∧ onTie v c T ∧
      T.trace = P.trace - ((lowerSet v c).card : ℝ) := by
  classical
  let D := diagonal (mark (lowerSet v c))
  have d := selected (lowerSet v c)
  have dp : D*P = D := by
    ext i j
    by_cases h : v i < c
    · rw [show (D*P) i j = mark (lowerSet v c) i * P i j from Matrix.diagonal_mul ..,
        row_fixed hp i ((weights i).1 h)]
      by_cases eq : i=j <;> simp [D,mark,lowerSet,h,Matrix.one_apply,Matrix.diagonal_apply,eq]
    · simp [D,Matrix.diagonal_mul,Matrix.diagonal_apply,mark,lowerSet,h]
  have pd : P*D = D := by
    simpa only [Matrix.transpose_mul,hp.symmetric,show Dᵀ = D from d.1.symmetric] using
      congrArg Matrix.transpose dp
  let T := P-D
  have symm : Tᵀ = T := by simp [T,hp.symmetric,show Dᵀ=D from d.1.symmetric]
  have row (i j : ι) (h : v i ≠ c) : T i j=0 := by
    rcases lt_or_gt_of_ne h with lt|gt
    · have eq := row_fixed hp i ((weights i).1 lt) j
      by_cases ij : i=j
      · subst j
        simp [T,D,mark,lowerSet,lt,(weights i).1 lt]
      · simp [T,D,Matrix.diagonal_apply,Matrix.one_apply,eq,ij]
    · have eq := row_vanish hp i ((weights i).2 gt) j
      simp [T,D,Matrix.diagonal_apply,eq,mark,lowerSet,not_lt.mpr gt.le]
  refine ⟨T,by simp [T,D],⟨symm,?_⟩,?_,?_⟩
  · simp only [T,Matrix.sub_mul,Matrix.mul_sub,hp.idem,dp,pd,show D*D=D from d.1.idem]
    abel
  · intro i j h
    rcases h with h|h
    · exact row i j h
    · have eq := congrFun (congrFun symm j) i
      exact eq.trans (row j i h)
  · simp only [T,Matrix.trace_sub,show D.trace = _ from d.2]

/-- Conversely every tied-block projector of the residual trace gives a minimizing
projector. No assumption about distinct eigenvalues or the size of the tie is needed. -/
theorem assemble (v : ι → ℝ) (c : ℝ) (S : Finset ι)
    (lo : ∀ i ∈ S, v i ≤ c) (hi : ∀ i ∉ S, c ≤ v i)
    (T : Matrix ι ι ℝ) (proj : Projection T) (tie : onTie v c T)
    (tr : T.trace = (S.card : ℝ) - ((lowerSet v c).card : ℝ)) :
    let P := diagonal (mark (lowerSet v c)) + T
    Projection P ∧ P.trace = (S.card : ℝ) ∧ (diagonal v * P).trace = ∑ i ∈ S, v i := by
  classical
  let D := diagonal (mark (lowerSet v c))
  have d := selected (lowerSet v c)
  have dt : D*T=0 := by
    ext i j
    by_cases h : v i < c <;> simp [D,Matrix.diagonal_mul,mark,lowerSet,h]
    exact tie i j (.inl h.ne)
  have td : T*D=0 := by simpa only [Matrix.transpose_mul,proj.symmetric,
    show Dᵀ=D from d.1.symmetric,Matrix.transpose_zero] using congrArg Matrix.transpose dt
  have p : Projection (D+T) := ⟨by simp [proj.symmetric,show Dᵀ=D from d.1.symmetric],
    by simp only [Matrix.add_mul,Matrix.mul_add,show D*D=D from d.1.idem,dt,td,proj.idem,
      add_zero,zero_add]⟩
  have trace : (D+T).trace = (S.card : ℝ) := by rw [Matrix.trace_add,show D.trace=_ from d.2,tr]; ring
  refine ⟨p,trace,(cutoff p v S c trace lo hi).2.mpr ?_⟩
  intro i
  constructor
  · intro h
    simp [D,mark,lowerSet,h,tie i i (.inl h.ne)]
  · intro h
    simp [D,mark,lowerSet,not_lt.mpr h.le,tie i i (.inl h.ne')]

/-- Coordinate inclusion of a selected eigenspace into the full eigenbasis. -/
def inclusion (S : Finset ι) : Matrix ι S ℝ := fun i j => if i = j.val then 1 else 0

theorem inclusion_gram (S : Finset ι) : (inclusion S)ᵀ * inclusion S = 1 := by
  classical
  ext i j
  by_cases eq : i=j
  · subst j
    simp [Matrix.mul_apply,Matrix.transpose_apply,inclusion,Matrix.one_apply]
  · have ne : i.val ≠ j.val := fun h => eq (Subtype.ext h)
    simp [Matrix.mul_apply,Matrix.transpose_apply,inclusion,Matrix.one_apply,eq,ne,ne.symm]

omit [Fintype ι] in
theorem inclusion_range (S : Finset ι) : inclusion S * (inclusion S)ᵀ = diagonal (mark S) := by
  classical
  ext i j
  by_cases hi : i ∈ S
  · let k : S := ⟨i,hi⟩
    have test (z : S) : i = z.val ↔ z=k := by
      exact ⟨fun h => Subtype.ext h.symm,fun h => congrArg Subtype.val h.symm⟩
    simp only [Matrix.mul_apply,Matrix.transpose_apply,inclusion,ite_mul,one_mul,zero_mul,test]
    by_cases ij : i=j
    · subst j; simp [Matrix.diagonal_apply,mark,hi,k]
    · simp [Matrix.diagonal_apply,mark,k,ij,Ne.symm ij]
  · have none (z : S) : i ≠ z.val := fun eq => hi (eq ▸ z.property)
    simp [Matrix.mul_apply,Matrix.transpose_apply,inclusion,none,Matrix.diagonal_apply,mark,hi]

theorem compress (v : ι → ℝ) (c : ℝ) (T C : Matrix ι ι ℝ) (proj : Projection T)
    (tie : onTie v c T) :
    let J := Finset.univ.filter (fun i => v i = c)
    let E := inclusion J
    let Q := Eᵀ*T*E
    Projection Q ∧ Q.trace=T.trace ∧ E*Q*Eᵀ=T ∧ (C*T).trace=(Eᵀ*C*E*Q).trace := by
  classical
  let J := Finset.univ.filter (fun i => v i = c)
  let E := inclusion J
  let D := diagonal (mark J)
  change Projection (Eᵀ*T*E) ∧ (Eᵀ*T*E).trace=T.trace ∧ E*(Eᵀ*T*E)*Eᵀ=T ∧
    (C*T).trace=(Eᵀ*C*E*(Eᵀ*T*E)).trace
  have range : E*Eᵀ=D := inclusion_range J
  have left : D*T=T := by
    ext i j
    by_cases eq : v i=c <;> simp [D,J,Matrix.diagonal_mul,mark,eq]
    exact (tie i j (.inl eq)).symm
  have right : T*D=T := by simpa only [Matrix.transpose_mul,proj.symmetric,
    show Dᵀ=D from (selected J).1.symmetric] using congrArg Matrix.transpose left
  have back : E*(Eᵀ*T*E)*Eᵀ=T := calc
    _ = (E*Eᵀ)*T*(E*Eᵀ) := by simp only [Matrix.mul_assoc]
    _ = _ := by rw [range,left,right]
  refine ⟨⟨?_,?_⟩,?_,back,?_⟩
  · simp only [Matrix.transpose_mul,Matrix.transpose_transpose,proj.symmetric,Matrix.mul_assoc]
  · calc
      _ = Eᵀ*(T*(E*Eᵀ)*T)*E := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [range,right,proj.idem]
  · rw [Matrix.trace_mul_cycle,range,left]
  · calc
      _ = (C*(E*(Eᵀ*T*E)*Eᵀ)).trace := by rw [back]
      _ = ((C*(E*(Eᵀ*T*E)))*Eᵀ).trace := by simp only [Matrix.mul_assoc]
      _ = (Eᵀ*(C*(E*(Eᵀ*T*E)))).trace := Matrix.trace_mul_comm _ _
      _ = _ := by simp only [Matrix.mul_assoc]

/-- Lifting a compressed projector preserves trace and gives exactly its compressed cost. -/
theorem lift (v : ι → ℝ) (c : ℝ) (C : Matrix ι ι ℝ)
    (Q : Matrix ↥(Finset.univ.filter (fun i => v i = c)) ↥(Finset.univ.filter (fun i => v i = c)) ℝ)
    (proj : Projection Q) :
    let E := inclusion (Finset.univ.filter (fun i => v i = c))
    let T := E*Q*Eᵀ
    Projection T ∧ T.trace = Q.trace ∧ onTie v c T ∧ (C*T).trace = (Eᵀ*C*E*Q).trace := by
  classical
  let J := Finset.univ.filter (fun i => v i = c)
  let E := inclusion J
  let T := E*Q*Eᵀ
  change Projection T ∧ T.trace = Q.trace ∧ onTie v c T ∧ (C*T).trace = (Eᵀ*C*E*Q).trace
  have gram : Eᵀ*E=1 := inclusion_gram J
  have symm : Tᵀ = T := by simp [T,proj.symmetric,Matrix.mul_assoc]
  have vanish (i j : ι) (h : v i ≠ c) : T i j = 0 := by
    have out (k : J) : i ≠ k.val := fun eq => h (eq ▸ (Finset.mem_filter.mp k.property).2)
    simp [T,E,Matrix.mul_apply,inclusion,out]
  refine ⟨⟨symm,?_⟩,?_,?_,?_⟩
  · calc
      _ = E*(Q*(Eᵀ*E)*Q)*Eᵀ := by simp only [T,Matrix.mul_assoc]
      _ = _ := by rw [gram,Matrix.mul_one,proj.idem]
  · simp only [T,Matrix.trace_mul_cycle E Q Eᵀ,gram,Matrix.one_mul]
  · intro i j h
    rcases h with h|h
    · exact vanish i j h
    · exact (congrFun (congrFun symm j) i).trans (vanish j i h)
  · calc
      _ = ((C*(E*Q))*Eᵀ).trace := by simp only [T,Matrix.mul_assoc]
      _ = (Eᵀ*(C*(E*Q))).trace := Matrix.trace_mul_comm _ _
      _ = _ := by simp only [Matrix.mul_assoc]

/-- Exact equality of attainable resource costs on a diagonal cutoff face and
on the smaller Grassmannian, after accounting for the forced lower block. -/
theorem cost_iff (v : ι → ℝ) (c : ℝ) (S : Finset ι) (C : Matrix ι ι ℝ)
    (lo : ∀ i ∈ S, v i ≤ c) (hi : ∀ i ∉ S, c ≤ v i) (z : ℝ) :
    let J := Finset.univ.filter (fun i => v i = c)
    let E := inclusion J
    let D := diagonal (mark (lowerSet v c))
    (∃ P : Matrix ι ι ℝ, Projection P ∧ P.trace = (S.card : ℝ) ∧
      (diagonal v * P).trace = ∑ i ∈ S, v i ∧ (C*P).trace = z) ↔
    ∃ Q : Matrix J J ℝ, Projection Q ∧ Q.trace = (S.card : ℝ) - ((lowerSet v c).card : ℝ) ∧
      (C*D).trace + (Eᵀ*C*E*Q).trace = z := by
  classical
  let J := Finset.univ.filter (fun i => v i = c)
  let E := inclusion J
  let D := diagonal (mark (lowerSet v c))
  constructor
  · rintro ⟨P,hP,tr,eig,cost⟩
    obtain ⟨T,eq,proj,tie,trace⟩ := split hP v c ((cutoff hP v S c tr lo hi).2.mp eig)
    obtain ⟨q,t,_,energy⟩ := compress v c T C proj tie
    refine ⟨Eᵀ*T*E,q,t.trans (trace.trans (by rw [tr])),?_⟩
    rw [eq,Matrix.mul_add,Matrix.trace_add,energy] at cost
    exact cost
  · rintro ⟨Q,hQ,tr,cost⟩
    obtain ⟨proj,trace,tie,energy⟩ := lift v c C Q hQ
    obtain ⟨active,rank,minimum⟩ := assemble v c S lo hi _ proj tie (trace.trans tr)
    refine ⟨_,active,rank,minimum,?_⟩
    rw [Matrix.mul_add,Matrix.trace_add,energy]
    exact cost

end SpectralMenus.CutoffFace
