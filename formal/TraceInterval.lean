import CutoffFace
import Rotation

open Matrix Set
open scoped Matrix
namespace SpectralMenus.TraceInterval
open Projectors Rotation

variable {ι κ ν : Type*} [Fintype ι] [DecidableEq ι]

def columns (f : κ → ι) : Matrix ι κ ℝ := fun i k => if i = f k then 1 else 0

theorem inner_entry (f : κ → ι) (g : ν → ι) (i : κ) (j : ν) :
    ((columns f)ᵀ * columns g) i j = if f i = g j then 1 else 0 := by
  classical
  simp [columns,Matrix.mul_apply,Matrix.transpose_apply,ite_mul,eq_comm]

theorem weighted_entry (w : ι → ℝ) (f : κ → ι) (g : ν → ι) (i : κ) (j : ν) :
    ((columns f)ᵀ * diagonal w * columns g) i j = if f i = g j then w (f i) else 0 := by
  classical
  simp [columns,Matrix.mul_apply,Matrix.transpose_apply,Matrix.mul_diagonal,ite_mul,mul_ite,
    Matrix.diagonal_apply]
  by_cases h : f i = g j <;> simp [h,eq_comm]

theorem orthogonal_columns [DecidableEq κ] (f : κ ↪ ι) : (columns f)ᵀ * columns f = 1 := by
  ext i j
  simp [inner_entry,Matrix.one_apply]

theorem separate_columns (f : κ → ι) (g : ν → ι) (h : ∀ i j, f i ≠ g j) :
    (columns f)ᵀ * columns g = 0 := by
  ext i j; simp [inner_entry,h]

theorem separate_cost (w : ι → ℝ) [Fintype κ] (f g : κ → ι) (h : ∀ i j, f i ≠ g j) :
    ((columns f)ᵀ * diagonal w * columns g).trace = 0 := by
  simp [Matrix.trace, Matrix.diag, weighted_entry,h]

theorem columns_cost (w : ι → ℝ) [Fintype κ] (f : κ → ι) :
    energy (diagonal w) (columns f) = ∑ i, w (f i) := by
  simp [energy,Matrix.trace,Matrix.diag,weighted_entry]

/-- Construct one real projector with the interpolated cost, while preserving every
coordinate shared by the two index sets. The two difference sets may be empty. -/
theorem interpolate_subsets (w : ι → ℝ) (S T : Finset ι) (card : S.card = T.card)
    {t : ℝ} (ht : t ∈ Icc 0 1) :
    ∃ P : Matrix ι ι ℝ, Projection P ∧ P.trace = (S.card : ℝ) ∧
      (diagonal w * P).trace = (1-t)*(∑ i ∈ S, w i) + t*(∑ i ∈ T, w i) := by
  classical
  let common := S ∩ T
  let left := S \ T
  let right := T \ S
  have ls : left.card + common.card = S.card := Finset.card_sdiff_add_card_inter S T
  have rs : right.card + common.card = T.card := by
    simpa [right,common,Finset.inter_comm] using Finset.card_sdiff_add_card_inter T S
  let pair : left ≃ right := Fintype.equivOfCardEq (by
    simp only [Fintype.card_coe]; omega)
  let f : left ↪ ι := Function.Embedding.subtype _
  let g : left ↪ ι := pair.toEmbedding.trans (Function.Embedding.subtype _)
  let fixed : common ↪ ι := Function.Embedding.subtype _
  have fg (i j : left) : f i ≠ g j := by
    intro eq
    change i.val = (pair j).val at eq
    exact (Finset.mem_sdiff.mp i.property).2 (eq.symm ▸ (Finset.mem_sdiff.mp (pair j).property).1)
  have wf (i : common) (j : left) : fixed i ≠ f j := by
    intro eq
    change i.val = j.val at eq
    exact (Finset.mem_sdiff.mp j.property).2 (eq ▸ (Finset.mem_inter.mp i.property).2)
  have wg (i : common) (j : left) : fixed i ≠ g j := by
    intro eq
    change i.val = (pair j).val at eq
    exact (Finset.mem_sdiff.mp (pair j).property).2 (eq ▸ (Finset.mem_inter.mp i.property).1)
  let W := columns fixed
  let U := columns f
  let V := columns g
  let R := rotate t U V
  let Z := Matrix.fromCols W R
  have ortho : Zᵀ*Z=1 := full_frame (orthogonal_columns fixed) (orthogonal_columns f)
    (orthogonal_columns g) (separate_columns _ _ fg) (separate_columns _ _ wf)
    (separate_columns _ _ wg) ht.1 ht.2
  obtain ⟨hp,tr⟩ := of_frame ortho
  have normrank : Fintype.card (Sum common left) = S.card := by
    simpa [add_comm] using ls
  have inter := interpolation (diagonal w) U V (separate_cost w _ _ fg)
    (separate_cost w _ _ fun i j => Ne.symm (fg j i)) ht.1 ht.2
  have fw : energy (diagonal w) W = ∑ i ∈ common, w i := by
    rw [columns_cost]; exact Finset.sum_attach common (fun i => w i)
  have fu : energy (diagonal w) U = ∑ i ∈ left, w i := by
    rw [columns_cost]; exact Finset.sum_attach left (fun i => w i)
  have fv : energy (diagonal w) V = ∑ i ∈ right, w i := by
    rw [columns_cost]
    exact (pair.sum_comp (fun j => w j.val)).trans (Finset.sum_attach right w)
  have sumL : (∑ i ∈ left, w i) + (∑ i ∈ common, w i) = ∑ i ∈ S, w i := by
    rw [←Finset.sum_union (Finset.disjoint_sdiff_inter S T),Finset.sdiff_union_inter]
  have sumR : (∑ i ∈ right, w i) + (∑ i ∈ common, w i) = ∑ i ∈ T, w i := by
    change (∑ i ∈ T \ S, w i) + (∑ i ∈ S ∩ T, w i) = _
    rw [Finset.inter_comm S T,←Finset.sum_union (Finset.disjoint_sdiff_inter T S),
      Finset.sdiff_union_inter]
  have cyclic (X : Matrix ι left ℝ) :
      (diagonal w*(X*Xᵀ)).trace = energy (diagonal w) X := by
    rw [←Matrix.mul_assoc, Matrix.trace_mul_comm]; simp only [energy,Matrix.mul_assoc]
  refine ⟨Z*Zᵀ,hp,tr.trans (by rw [normrank]),?_⟩
  change (diagonal w*(Matrix.fromCols W R*(Matrix.fromCols W R)ᵀ)).trace = _
  rw [Matrix.transpose_fromCols,Matrix.fromCols_mul_fromRows,Matrix.mul_add,Matrix.trace_add,cyclic]
  have fixedcost : (diagonal w*(W*Wᵀ)).trace = energy (diagonal w) W := by
    rw [←Matrix.mul_assoc,Matrix.trace_mul_comm]; simp only [energy,Matrix.mul_assoc]
  rw [fixedcost,fw,show energy (diagonal w) R = _ from inter,fu,fv,←sumL,←sumR]
  ring

theorem diagonal_interval (w : ι → ℝ) {P Q : Matrix ι ι ℝ} (p : Projection P)
    (q : Projection Q) (tr : P.trace=Q.trace) {z : ℝ}
    (hz : z ∈ Icc (diagonal w*P).trace (diagonal w*Q).trace) :
    ∃ Z : Matrix ι ι ℝ, Projection Z ∧ Z.trace=P.trace ∧ (diagonal w*Z).trace=z := by
  let r := P.rank
  have hr : r ≤ Fintype.card ι := P.rank_le_card_width
  obtain ⟨S,cs,c,lo,hi⟩ := Pencils.bottom_selection w r hr
  obtain ⟨T,ct,b,up,down⟩ := Pencils.bottom_selection (fun i => -w i) r hr
  have tp : P.trace=(S.card:ℝ) := (trace_eq_rank p).trans (by rw [cs])
  have tq : Q.trace=(T.card:ℝ) := tr.symm.trans ((trace_eq_rank p).trans (by rw [ct]))
  let low := ∑ i ∈ S, w i
  let high := ∑ i ∈ T, w i
  have l : low ≤ z := ((cutoff p w S c tp lo hi).1).trans hz.1
  have n := (cutoff q (fun i => -w i) T b tq up down).1
  have negdiag : diagonal (fun i => -w i) = -diagonal w := by
    ext i j; by_cases h : i=j <;> simp [diagonal_apply,h]
  rw [negdiag,Matrix.neg_mul,Matrix.trace_neg,Finset.sum_neg_distrib,neg_le_neg_iff] at n
  have h : z ≤ high := hz.2.trans n
  by_cases gap : low < high
  · let t := (z-low)/(high-low)
    have pos := sub_pos.mpr gap
    have ht : t ∈ Icc 0 1 := ⟨div_nonneg (sub_nonneg.mpr l) pos.le,
      (div_le_one pos).mpr (by linarith)⟩
    obtain ⟨Z,proj,rank,cost⟩ := interpolate_subsets w S T (cs.trans ct.symm) ht
    refine ⟨Z,proj,rank.trans tp.symm,cost.trans ?_⟩
    change (1-t)*low+t*high=z
    have eq : t*(high-low)=z-low := div_mul_cancel₀ _ pos.ne'
    linarith only [eq]
  · have eq : low = z := le_antisymm l (h.trans (le_of_not_gt gap))
    obtain ⟨Z,proj,rank,cost⟩ := interpolate_subsets w S S rfl (t:=0) ⟨le_rfl,by norm_num⟩
    exact ⟨Z,proj,rank.trans tp.symm,(by simpa using cost : (diagonal w*Z).trace=low).trans eq⟩

theorem eigenbasis_data {H : Matrix ι ι ℝ} (hH : H.IsHermitian) :
    let V := (hH.eigenvectorUnitary : Matrix ι ι ℝ)
    V*Vᵀ=1 ∧ Vᵀ*V=1 ∧ H=V*diagonal hH.eigenvalues*Vᵀ := by
  exact ⟨by simpa [Matrix.star_eq_conjTranspose] using
    (Matrix.mem_unitaryGroup_iff.mp hH.eigenvectorUnitary.property),
    by simpa [Matrix.star_eq_conjTranspose] using
      (Matrix.mem_unitaryGroup_iff'.mp hH.eigenvectorUnitary.property),
    by simpa [Matrix.star_eq_conjTranspose,Function.comp_def] using hH.spectral_theorem⟩

theorem undo_basis (V Z : Matrix ι ι ℝ) (v : Vᵀ*V=1) :
    Vᵀ*(V*Z*Vᵀ)*V=Z := calc
  _ = (Vᵀ*V)*Z*(Vᵀ*V) := by simp only [Matrix.mul_assoc]
  _ = _ := by simp [v]

theorem lift_basis {V Z : Matrix ι ι ℝ} (v : Vᵀ*V=1) (p : Projection Z) :
    Projection (V*Z*Vᵀ) ∧ (V*Z*Vᵀ).trace=Z.trace := by
  simpa using conjugate (V:=Vᵀ) p (by simpa using v)

/-- The attainable trace of any real symmetric resource on an arbitrary real
fixed-rank Grassmannian fills the whole interval between any two attained costs. -/
theorem symmetric_interval {C P Q : Matrix ι ι ℝ} (c : C.IsHermitian) (p : Projection P)
    (q : Projection Q) (tr : P.trace=Q.trace) {z : ℝ} (hz : z ∈ Icc (C*P).trace (C*Q).trace) :
    ∃ Z : Matrix ι ι ℝ, Projection Z ∧ Z.trace=P.trace ∧ (C*Z).trace=z := by
  let V := (c.eigenvectorUnitary : Matrix ι ι ℝ)
  obtain ⟨v,w,diag⟩ := eigenbasis_data c
  obtain ⟨p',tp⟩ := conjugate p v
  obtain ⟨q',tq⟩ := conjugate q v
  rw [trace_in_basis (P:=P) diag,trace_in_basis (P:=Q) diag] at hz
  obtain ⟨Z,proj,rank,cost⟩ := diagonal_interval c.eigenvalues p' q' (tp.trans (tr.trans tq.symm)) hz
  obtain ⟨proj',rank'⟩ := lift_basis w proj
  exact ⟨V*Z*Vᵀ,proj',rank'.trans (rank.trans tp),by rw [trace_in_basis diag,undo_basis V Z w,cost]⟩

omit [DecidableEq ι] in
theorem compressed_symmetric [Fintype κ] (E : Matrix ι κ ℝ) {C : Matrix ι ι ℝ}
    (h : C.IsHermitian) : (Eᵀ*C*E).IsHermitian := by
  have symm : Cᵀ=C := by simpa [Matrix.IsHermitian] using h
  simp [Matrix.IsHermitian, Matrix.conjTranspose_eq_transpose_of_trivial,
    Matrix.transpose_mul, symm, Matrix.mul_assoc]

theorem diagonal_face_interval (w : ι → ℝ) (S : Finset ι) (c : ℝ)
    (lo : ∀ i ∈ S, w i ≤ c) (hi : ∀ i ∉ S, c ≤ w i)
    {C : Matrix ι ι ℝ} (hc : C.IsHermitian) (x y z : ℝ) (hz : z ∈ Icc x y)
    (ends : ∀ a ∈ ({x,y} : Set ℝ), ∃ P : Matrix ι ι ℝ, Projection P ∧ P.trace = (S.card:ℝ) ∧
      (diagonal w*P).trace = ∑ i ∈ S, w i ∧ (C*P).trace=a) :
    ∃ P : Matrix ι ι ℝ, Projection P ∧ P.trace = (S.card:ℝ) ∧
      (diagonal w*P).trace = ∑ i ∈ S, w i ∧ (C*P).trace=z := by
  let J := Finset.univ.filter (fun i => w i=c)
  let E := CutoffFace.inclusion J
  let fixed := (C * diagonal (mark (CutoffFace.lowerSet w c))).trace
  have iff := CutoffFace.cost_iff w c S C lo hi
  obtain ⟨P,p,tp,costp⟩ := (iff x).mp (ends x (by simp))
  obtain ⟨Q,q,tq,costq⟩ := (iff y).mp (ends y (by simp))
  change fixed + (Eᵀ*C*E*P).trace = x at costp
  change fixed + (Eᵀ*C*E*Q).trace = y at costq
  obtain ⟨Z,proj,tr,cost⟩ := symmetric_interval (compressed_symmetric E hc) p q (tp.trans tq.symm)
    (show z-fixed ∈ Icc (Eᵀ*C*E*P).trace (Eᵀ*C*E*Q).trace from
      ⟨by linarith [hz.1],by linarith [hz.2]⟩)
  exact (iff z).mpr ⟨Z,proj,tr.trans tp,show fixed + (Eᵀ*C*E*Z).trace=z by linarith⟩

omit [DecidableEq ι] in
theorem trace_lift_basis (C V Z : Matrix ι ι ℝ) :
    (C*(V*Z*Vᵀ)).trace = (Vᵀ*C*V*Z).trace := by
  calc
    _ = ((C*(V*Z))*Vᵀ).trace := by simp only [Matrix.mul_assoc]
    _ = (Vᵀ*(C*(V*Z))).trace := Matrix.trace_mul_comm _ _
    _ = _ := by simp only [Matrix.mul_assoc]

/-- A fixed-rank trace-minimizing face fills the entire interval of resource costs.
Both the objective and the resource may be arbitrary real symmetric matrices. -/
theorem face_interval {H C : Matrix ι ι ℝ} (hh : H.IsHermitian) (hc : C.IsHermitian)
    (r : ℕ) {m x y z : ℝ} (hz : z ∈ Icc x y)
    (minimum : ∀ P : SpectralFamily.grass ι r, m ≤ (H*P.val).trace)
    (ends : ∀ a ∈ ({x,y} : Set ℝ), ∃ P : SpectralFamily.grass ι r,
      (H*P.val).trace=m ∧ (C*P.val).trace=a) :
    ∃ P : SpectralFamily.grass ι r, (H*P.val).trace=m ∧ (C*P.val).trace=z := by
  let V := (hh.eigenvectorUnitary : Matrix ι ι ℝ)
  obtain ⟨v,v',diag⟩ := eigenbasis_data hh
  obtain ⟨P,hp,_⟩ := ends x (by simp)
  have rank : P.val.rank = r := by
    exact_mod_cast (trace_eq_rank P.property.1).symm.trans P.property.2
  obtain ⟨S,card,c,lo,hi⟩ := Pencils.bottom_selection hh.eigenvalues r (rank ▸ P.val.rank_le_card_width)
  obtain ⟨Q,hQ,tr,costQ⟩ := spectral_attainment hh S
  have mt : m = ∑ i ∈ S, hh.eigenvalues i := le_antisymm
    ((minimum ⟨Q,hQ,card ▸ tr⟩).trans_eq costQ)
    ((spectral_cutoff hh P.property.1 S c (card ▸ P.property.2) lo hi).1.trans_eq hp)
  have liftback (Y : Matrix ι ι ℝ) : V*(Vᵀ*Y*V)*Vᵀ=Y := by
    simpa only [Matrix.transpose_transpose] using undo_basis Vᵀ Y
      (show Vᵀᵀ*Vᵀ=1 by simpa using v)
  obtain ⟨Z,proj,tZ,obj,cost⟩ := diagonal_face_interval hh.eigenvalues S c lo hi
      (compressed_symmetric V hc) x y z hz (by
        intro a ha
        obtain ⟨Y,hy,cy⟩ := ends a ha
        obtain ⟨proj,tr⟩ := conjugate Y.property.1 v
        refine ⟨Vᵀ*Y.val*V,proj,tr.trans (by rw [Y.property.2,card]),
          (trace_in_basis diag).symm.trans (hy.trans mt),?_⟩
        rw [←trace_lift_basis,liftback,cy])
  obtain ⟨proj',tr'⟩ := lift_basis v' proj
  exact ⟨⟨V*Z*Vᵀ,proj',tr'.trans (tZ.trans (by rw [card]))⟩,by
    change (H*(V*Z*Vᵀ)).trace=m; rw [trace_in_basis diag,undo_basis V Z v',obj,mt],
    (trace_lift_basis C V Z).trans cost⟩

end SpectralMenus.TraceInterval
