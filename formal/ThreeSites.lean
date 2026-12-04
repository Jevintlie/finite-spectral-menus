import ArchiveFamily
import Values

open Matrix Set
namespace SpectralMenus.ThreeSites
open ArchiveModel Projectors Values

abbrev I := Fin 3
abbrev P := Preset 3 1
def reward (j : I) : ℝ := if j=0 then 2 else if j=1 then 1 else 0
def rate (j : I) : ℝ := if j=0 then 3 else if j=1 then 1 else 0
def cost (s j : I) : ℝ := if s=j then rate j else 8
noncomputable def M : Data 3 I := ⟨diagonal reward,fun s => diagonal (cost s),fun _ => 0⟩
noncomputable def axis (j : I) : P := ⟨diagonal (mark {j}),(selected {j}).1,by simpa using (selected {j}).2⟩
noncomputable abbrev L := @effective 3 1 I M
noncomputable def ideal (j : I) : Line := ⟨-reward j,rate j⟩
noncomputable def F (p : ℝ) := min (-2+3*p) (min (-1+p) 0)

theorem diag_energy (a : I → ℝ) (Q : P) : (diagonal a*Q.val).trace=∑ j,a j*Q.val j j := by
  simp [Matrix.trace,Matrix.diagonal_mul]

theorem axis_energy (a : I → ℝ) (j : I) : (diagonal a*(axis j).val).trace=a j := by
  rw [diag_energy]; simp [axis,mark,Matrix.diagonal_apply_eq,mul_ite]

theorem axis_branch (j s : I) : branch M s (axis j)=⟨-reward j,cost s j⟩ := by
  simp only [branch,M,axis_energy,add_zero]

theorem rate_le (j : I) : rate j≤8 := by unfold rate; split_ifs <;> norm_num

theorem axis_line (j : I) : L (axis j)=ideal j := by
  obtain ⟨s,eq,least⟩ := choose_site M (axis j)
  rw [L,eq,axis_branch]
  have le := least j
  rw [axis_branch,axis_branch] at le
  change cost s j≤cost j j at le
  have eqc : cost s j=rate j := by
    by_cases same : s=j
    · simp [cost,same]
    · simp [cost,same] at le ⊢; exact le_antisymm le (rate_le j)
  rw [eqc]; rfl

theorem weights_sum (Q : P) : ∑ j, Q.val j j=1 := by
  simpa [Matrix.trace] using Q.property.2

theorem branch_sum (s : I) (Q : P) (p : ℝ) :
    (branch M s Q).eval p=∑ j,(-reward j+p*cost s j)*Q.val j j := by
  simp only [branch,M,Line.eval,diag_energy,add_zero,Finset.mul_sum,←Finset.sum_neg_distrib,←Finset.sum_add_distrib]
  exact Finset.sum_congr rfl (fun _ _ => by ring)

theorem mix_ge (s : I) (Q : P) (p b : ℝ) (h : ∀ j, b≤ -reward j+p*cost s j) :
    b≤(branch M s Q).eval p := by
  rw [branch_sum]
  calc
    b = ∑ j,b*Q.val j j := by rw [←Finset.mul_sum,weights_sum,mul_one]
    _ ≤ _ := Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_right (h j) (weights Q.property.1 j).1

theorem ideal_ge (j : I) (p : ℝ) : F p≤(ideal j).eval p := by
  fin_cases j
  · simpa [F,ideal,Line.eval,reward,rate,mul_comm] using (min_le_left (-2+3*p) (min (-1+p) 0))
  · simpa [F,ideal,Line.eval,reward,rate] using (min_le_right (-2+3*p) (min (-1+p) 0)).trans (min_le_left ..)
  · change F p≤ -0+p*0; simpa [F] using (min_le_right (-2+3*p) (min (-1+p) 0)).trans (min_le_right ..)

theorem envelope_lower (Q : P) {p : ℝ} (hp : 0≤p) : F p≤(L Q).eval p := by
  obtain ⟨s,eq,_⟩ := choose_site M Q
  rw [L,eq]; apply mix_ge
  intro j; apply (ideal_ge j p).trans
  exact add_le_add_left (mul_le_mul_of_nonneg_left (show rate j≤cost s j by
    by_cases u : s=j <;> simp [cost,u,rate_le]) hp) _

theorem attained (p : ℝ) : ∃ j, (ideal j).eval p=F p := by
  by_cases x : -2+3*p≤min (-1+p) 0
  · exact ⟨0,by change -2+p*3=F p; rw [F,min_eq_left x]; ring⟩
  · rw [F,min_eq_right (le_of_not_ge x)]
    by_cases y : -1+p≤0
    · exact ⟨1,by change -1+p*1=_; rw [min_eq_left y,mul_one]⟩
    · exact ⟨2,by change -0+p*0=_; rw [min_eq_right (le_of_not_ge y)]; ring⟩

noncomputable def model : Family P := by
  letI : Nonempty P := ⟨axis 0⟩
  exact family M

theorem physical_curve {p : ℝ} (hp : 0≤p) : model.F p=F p := by
  obtain ⟨j,h⟩ := attained p
  obtain ⟨Q,q⟩ := model.attain p
  have a := model.above (axis j) p
  change model.F p≤(L (axis j)).eval p at a
  rw [axis_line,h] at a
  exact le_antisymm a ((envelope_lower Q hp).trans_eq q)

theorem coordinate_supported (j : I) : Supported model 2 (axis j) := by
  have test (p : ℝ) (h : p∈Icc (0:ℝ) 2) (eq : (ideal j).eval p=F p) :
      Supported model 2 (axis j) := by
    refine ⟨p,h,?_⟩
    change (L (axis j)).eval p=model.F p
    rw [axis_line,physical_curve h.1]; exact eq
  fin_cases j
  · apply test 0 (by constructor <;> norm_num); norm_num [ideal,Line.eval,F,reward,rate]
  · apply test (3/4) (by constructor <;> norm_num); norm_num [ideal,Line.eval,F,reward,rate]
  · apply test 2 (by constructor <;> norm_num); change -0+(2:ℝ)*0=F 2; norm_num [F]

/-- Three finite prices suffice for the lower bound against arbitrary
rank-one subspaces, with the cheapest site selected separately for each. -/
theorem one_per_price {e : ℝ} (he : e<1/3) (Q : P) :
    ¬ ((L Q).eval 0≤F 0+e ∧ (L Q).eval (2/3)≤F (2/3)+e) ∧
    ¬ ((L Q).eval (2/3)≤F (2/3)+e ∧ (L Q).eval 2≤F 2+e) := by
  obtain ⟨s,eq,_⟩ := choose_site M Q
  simp only [L,eq]
  have low (p b : ℝ) (h : ∀ j, b≤ -reward j+p*cost s j) := mix_ge s Q p b h
  have affine : (branch M s Q).eval (1/3)=((branch M s Q).eval 0+(branch M s Q).eval (2/3))/2 := by
    unfold Line.eval; ring
  constructor
  · rintro ⟨a,b⟩; norm_num [F] at a b
    fin_cases s
    · have := low (2/3) 0 (by intro j; fin_cases j <;> norm_num [reward,cost,rate]); linarith
    · have := low (1/3) (-2/3) (by intro j; fin_cases j <;> norm_num [reward,cost,rate]); linarith
    · have := low (1/3) 0 (by intro j; fin_cases j <;> norm_num [reward,cost,rate]); linarith
  · rintro ⟨a,b⟩; norm_num [F] at a b
    fin_cases s
    · have := low 2 1 (by intro j; fin_cases j <;> norm_num [reward,cost,rate]); linarith
    · have := low 2 1 (by intro j; fin_cases j <;> norm_num [reward,cost,rate]); linarith
    · have := low (2/3) 0 (by intro j; fin_cases j <;> norm_num [reward,cost,rate]); linarith

private theorem two_lines_obstruction {Q : Fin 2 → Line} {e : ℝ}
    (left : ∀ i, ¬ ((Q i).eval 0≤F 0+e ∧ (Q i).eval (2/3)≤F (2/3)+e))
    (right : ∀ i, ¬ ((Q i).eval (2/3)≤F (2/3)+e ∧ (Q i).eval 2≤F 2+e)) :
    ¬ MenuOK model.F Q 2 e := by
  intro ok
  have hit (p : ℝ) (hp : p∈Icc (0:ℝ) 2) : ∃ i, (Q i).eval p≤F p+e := by
    obtain ⟨i,h⟩ := ok p hp
    rw [physical_curve hp.1] at h
    exact ⟨i,by linarith⟩
  obtain ⟨a,ha⟩ := hit 0 (by constructor <;> norm_num)
  obtain ⟨b,hb⟩ := hit (2/3) (by constructor <;> norm_num)
  obtain ⟨c,hc⟩ := hit 2 (by constructor <;> norm_num)
  have ab : a≠b := fun h => left b ⟨h ▸ ha,hb⟩
  have bc : b≠c := fun h => right b ⟨hb,h.symm ▸ hc⟩
  have ac : a=c := by omega
  subst c
  apply left a ⟨ha,?_⟩
  norm_num [F,Line.eval] at ha hc ⊢
  linarith

private theorem two_upper (l r : Line) {e : ℝ}
    (hl : ∀ p ∈ Icc (0:ℝ) (2/3), l.eval p-F p≤e)
    (hr : ∀ p ∈ Icc (2/3:ℝ) 2, r.eval p-F p≤e) :
    MenuOK model.F ![l,r] 2 e := by
  intro p hp
  rw [physical_curve hp.1]
  by_cases h : p≤2/3
  · exact ⟨0,hl p ⟨hp.1,h⟩⟩
  · exact ⟨1,hr p ⟨le_of_not_ge h,hp.2⟩⟩

private theorem supported_two_feasible :
    (1/3:ℝ)∈tolerances model.F (supported model 2) 2 2 := by
  refine ⟨by norm_num,![ideal 0,ideal 2],?_,two_upper _ _ ?_ ?_⟩
  · intro i; fin_cases i
    · exact ⟨axis 0,coordinate_supported 0,axis_line 0⟩
    · exact ⟨axis 2,coordinate_supported 2,axis_line 2⟩
  · rintro p ⟨lo,hi⟩
    change -2+p*3-F p≤_
    simp only [F,min_def]; split_ifs <;> linarith
  · rintro p ⟨lo,hi⟩
    change -0+p*0-F p≤_
    simp only [F,min_def]; split_ifs <;> linarith

/-- Exact minimax loss for two arbitrary rank-one projectors in the three-site example. -/
theorem two_physical_values :
    value model.F (actual model) 2 2=1/3 ∧ value model.F (supported model 2) 2 2=1/3 := by
  have upper := value_le supported_two_feasible
  have order := (nested model (by norm_num : (0:ℝ)≤2) (by decide : 0<2)).2
  have lower : 1/3≤value model.F (actual model) 2 2 := by
    apply le_csInf (tolerance_nonempty model (by norm_num) (by decide) (show actual model _ from ⟨axis 0,rfl⟩))
    rintro e ⟨_,Q,allow,ok⟩
    by_contra! small
    choose u hu using allow
    change ∀ i, L (u i)=Q i at hu
    apply two_lines_obstruction (fun i => ?_) (fun i => ?_) ok
    · rw [←hu]; exact (one_per_price small _).1
    · rw [←hu]; exact (one_per_price small _).2
  exact ⟨le_antisymm (order.trans upper) lower,le_antisymm upper (lower.trans order)⟩

theorem three_supported_exact : value model.F (supported model 2) 2 3=0 := by
  have feasible : (0:ℝ)∈tolerances model.F (supported model 2) 2 3 := by
    refine ⟨le_rfl,ideal,fun j => ⟨axis j,coordinate_supported j,axis_line j⟩,?_⟩
    intro p hp
    obtain ⟨j,h⟩ := attained p
    exact ⟨j,by rw [physical_curve hp.1,h,sub_self]⟩
  exact le_antisymm (value_le feasible) (le_csInf ⟨0,feasible⟩ (fun _ h => h.1))

theorem two_relaxed_exact : value model.F (Relaxed model.L) 2 2=1/4 := by
  have ax (j : I) : Relaxed model.L (ideal j) := by
    rw [←axis_line]; exact Relaxed.preset _
  let l := mix (ideal 0) (ideal 1) (1/4)
  let r := mix (ideal 1) (ideal 2) (3/4)
  have feasible : (1/4:ℝ)∈tolerances model.F (Relaxed model.L) 2 2 := by
    refine ⟨by norm_num,![l,r],?_,two_upper _ _ ?_ ?_⟩
    · intro i; fin_cases i
      · exact Relaxed.combine (ax 0) (ax 1) (by constructor <;> norm_num)
      · exact Relaxed.combine (ax 1) (ax 2) (by constructor <;> norm_num)
    · rintro p ⟨lo,hi⟩
      change ((1-1/4)*(-2)+(1/4)*(-1))+p*((1-1/4)*3+(1/4)*1)-F p≤_
      simp only [F,min_def]; split_ifs <;> linarith
    · rintro p ⟨lo,hi⟩
      change ((1-3/4)*(-1)+(3/4)*(-0))+p*((1-3/4)*1+(3/4)*0)-F p≤_
      simp only [F,min_def]; split_ifs <;> linarith
  apply le_antisymm (value_le feasible) (le_csInf ⟨_,feasible⟩ ?_)
  rintro e ⟨_,Q,allow,ok⟩
  by_contra! small
  apply two_lines_obstruction (fun i => ?_) (fun i => ?_) ok
  · rintro ⟨a,b⟩
    have h := relaxed_above model (allow i) (1/2)
    rw [physical_curve (by norm_num)] at h
    norm_num [F,Line.eval] at a b h
    linarith
  · rintro ⟨a,b⟩
    have h := relaxed_above model (allow i) 1
    rw [physical_curve (by norm_num)] at h
    norm_num [F,Line.eval] at a b h
    linarith

theorem active_coordinate {p : ℝ} (hp : 0<p) (Q : P) (h : Active model Q p) :
    ∃ j, model.L Q=ideal j ∧ (ideal j).eval p=F p := by
  obtain ⟨s,eq,_⟩ := choose_site M Q
  change (L Q).eval p=model.F p at h
  rw [L,eq,physical_curve hp.le,branch_sum] at h
  let d (j : I) := -reward j+p*cost s j-F p
  have non (j : I) : 0≤d j := by
    have a := ideal_ge j p
    change F p≤ -reward j+p*rate j at a
    have b : rate j≤cost s j := by by_cases v : s=j <;> simp [cost,v,rate_le]
    exact sub_nonneg.mpr (a.trans (by nlinarith [mul_nonneg hp.le (sub_nonneg.mpr b)]))
  have sum0 : ∑ j,d j*Q.val j j=0 := by
    simp only [d,sub_mul,Finset.sum_sub_distrib,←Finset.mul_sum,h,weights_sum,mul_one,sub_self]
  have other (j : I) (ne : j≠s) : Q.val j j=0 := by
    have a := ideal_ge j p
    change F p≤ -reward j+p*rate j at a
    have lt : rate j<8 := by unfold rate; split_ifs <;> norm_num
    have pos : 0<d j := by
      change 0< -reward j+p*cost s j-F p
      rw [cost,if_neg (Ne.symm ne)]
      nlinarith [mul_pos hp (sub_pos.mpr lt)]
    have b := Finset.single_le_sum (f:=fun k => d k*Q.val k k)
      (fun k _ => mul_nonneg (non k) (weights Q.property.1 k).1) (Finset.mem_univ j)
    rw [sum0] at b
    exact le_antisymm (nonpos_of_mul_nonpos_right b pos) (weights Q.property.1 j).1
  have onlyS (a : I → ℝ) : ∑ j,a j*Q.val j j=a s*Q.val s s :=
    Finset.sum_eq_single s (fun j _ ne => by rw [other j ne,mul_zero]) (by simp)
  have one : Q.val s s=1 := by simpa [weights_sum] using (onlyS (fun _ => 1)).symm
  have val (x : ℝ) : (branch M s Q).eval x=(ideal s).eval x := by
    rw [branch_sum,onlyS,one,mul_one]; simp [ideal,Line.eval,cost]
  have line : model.L Q=ideal s := by
    change L Q=ideal s; rw [L,eq]
    have a := val 0
    have b := val 1
    simp [Line.eval] at a b
    have ext (x y : Line) (ai : x.intercept=y.intercept) (as : x.slope=y.slope) : x=y := by
      cases x; cases y; congr
    exact ext _ _ a (by linarith)
  exact ⟨s,line,(val p).symm.trans (by rw [branch_sum]; exact h)⟩

theorem exceptional_prices {p : ℝ} (hp : 0<p) :
    Gap model p ↔ p=1/2 ∨ p=1 := by
  have ax (j : I) : model.L (axis j)=ideal j := axis_line j
  have coord (j : I) (v : (ideal j).eval p=F p) : Active model (axis j) p := by
    change (model.L (axis j)).eval p=model.F p; rw [ax,physical_curve hp.le,v]
  constructor
  · rintro ⟨u,v,hu,hv,w,hw,miss⟩
    obtain ⟨j,hj,aj⟩ := active_coordinate hp u hu
    obtain ⟨k,hk,ak⟩ := active_coordinate hp v hv
    have ne : j≠k := by
      rintro rfl; apply miss; refine ⟨u,hu,?_⟩
      rw [hj,hk] at hw; rw [hj]; exact le_antisymm hw.1 hw.2
    have eq := aj.trans ak.symm
    have mid := ideal_ge 1 p
    rw [←aj] at mid
    fin_cases j <;> fin_cases k <;> norm_num [ideal,Line.eval,reward,rate] at ne eq mid ⊢ <;>
      first | left; linarith | right; linarith | exfalso; linarith
  · rintro (rfl|rfl)
    · refine ⟨axis 1,axis 0,coord 1 ?_,coord 0 ?_,2,?_,?_⟩
      · norm_num [ideal,Line.eval,reward,rate,F]
      · norm_num [ideal,Line.eval,reward,rate,F]
      · rw [ax,ax]; change (1:ℝ)≤2 ∧ (2:ℝ)≤3; norm_num
      · rintro ⟨z,hz,sl⟩
        obtain ⟨j,eq,_⟩ := active_coordinate hp z hz
        rw [eq] at sl; fin_cases j <;> norm_num [ideal,rate] at sl
    · refine ⟨axis 2,axis 1,coord 2 ?_,coord 1 ?_,1/2,?_,?_⟩
      · change -0+1*0=F 1; norm_num [F]
      · norm_num [ideal,Line.eval,reward,rate,F]
      · rw [ax,ax]; change (0:ℝ)≤1/2 ∧ (1/2:ℝ)≤1; norm_num
      · rintro ⟨z,hz,sl⟩
        obtain ⟨j,eq,_⟩ := active_coordinate hp z hz
        rw [eq] at sl; fin_cases j <;> norm_num [ideal,rate] at sl

end SpectralMenus.ThreeSites
