import Matrix2

namespace SpectralMenus.Mirror
open Matrix2
noncomputable section

-- v9 NPZ SHA-256 6d699c40099c64852af71ff514cc5b737b2a3cdf59878a17b267866fb55fe1aa
def A : Sym := ⟨(1/1 : ℝ), (5404319552844595/9007199254740992 : ℝ), (2/1 : ℝ)⟩
def C0 : Sym := ⟨(3602879701896397/18014398509481984 : ℝ), (0/1 : ℝ), (3/1 : ℝ)⟩
def C1 : Sym := ⟨(3/1 : ℝ), (0/1 : ℝ), (3602879701896397/18014398509481984 : ℝ)⟩
def d0 : ℝ := (0/1 : ℝ)
def d1 : ℝ := (1/1 : ℝ)
def U : ℝ := (5971243871264577/144115188075855872 : ℝ)
def ell : ℝ := (2984901359691909/72057594037927936 : ℝ)
def splitPrice : ℝ := (29287081/33554432 : ℝ)
def x0 : ℝ := (0/1 : ℝ)
def x1 : ℝ := (7859908219171863/9007199254740992 : ℝ)
def x2 : ℝ := (8990379862228103/4503599627370496 : ℝ)
def u0 : Ray := ⟨(4881948147254525/18014398509481984 : ℝ), (8670137483713059/9007199254740992 : ℝ), by norm_num⟩
def u1 : Ray := ⟨(-8787999402546785/9007199254740992 : ℝ), (-7900080926617409/36028797018963968 : ℝ), by norm_num⟩
abbrev Preset := Ray × Bool
def L (z : Preset) : Line := if z.2 then line A C1 d1 z.1 else line A C0 d0 z.1
def preset0 : Preset := (u0,true)
theorem upper0 (p : ℝ) (ha : 0 ≤ p) (hb : p ≤ splitPrice) : Covers L preset0 p U := by
  apply covers_between ha hb
  all_goals
    rintro ⟨v,flag⟩
    cases flag
    all_goals simp only [L,preset0,Bool.false_eq_true,ite_false,ite_true]
    all_goals apply endpointUpper
    all_goals norm_num [A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
def preset1 : Preset := (u1,false)
theorem upper1 (p : ℝ) (ha : splitPrice ≤ p) (hb : p ≤ 2) : Covers L preset1 p U := by
  apply covers_between ha hb
  all_goals
    rintro ⟨v,flag⟩
    cases flag
    all_goals simp only [L,preset1,Bool.false_eq_true,ite_false,ite_true]
    all_goals apply endpointUpper
    all_goals norm_num [A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
theorem upper_menu (p : ℝ) (h0 : 0 ≤ p) (h2 : p ≤ 2) :
    Covers L preset0 p U ∨ Covers L preset1 p U := by
  rcases le_total p splitPrice with h|h
  · exact Or.inl (upper0 p h0 h)
  · exact Or.inr (upper1 p h h2)
def v0 : Ray := ⟨(-5404319552844595/9007199254740992 : ℝ), (-692559380867/540629104341 : ℝ), by norm_num⟩
def alt0 : Preset := (v0,false)
def cap0 : ℝ := (-108233307611819797649092187230503477818033260003315247567/47449418199986351577490930940560278630730446723633945121 : ℝ)
theorem cap0_value : (L alt0).eval x0 = cap0 := by norm_num [L,alt0,v0,cap0,A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
def v1 : Ray := ⟨(-5404319552844595/9007199254740992 : ℝ), (-1653412388029/466419442273 : ℝ), by norm_num⟩
def alt1 : Preset := (v1,true)
def cap1 : ℝ := (-541683410979976641038090988736244170471760887209759196382210922716514577/513734172325305193337654547722589848196328790610836780366892716787761152 : ℝ)
theorem cap1_value : (L alt1).eval x1 = cap1 := by norm_num [L,alt1,v1,cap1,A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
def v2 : Ray := ⟨(-5404319552844595/9007199254740992 : ℝ), (-28476626446/369142944519 : ℝ), by norm_num⟩
def alt2 : Preset := (v2,false)
def cap2 : ℝ := (-222500003711001415126894600139584644527290463433882045057642575990004582222865504833053/328224602023859639861471957306451702038489588389726565256175976756844021630229635137536 : ℝ)
theorem cap2_value : (L alt2).eval x2 = cap2 := by norm_num [L,alt2,v2,cap2,A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
theorem exclude0 (z : Preset) : ¬ (Covers L z x0 ell ∧ Covers L z x1 ell) := by
  rintro ⟨ha,hb⟩
  have l := ha alt0
  have r := hb alt1
  rw [cap0_value] at l
  rw [cap1_value] at r
  obtain ⟨u,j⟩ := z
  cases j
  · apply pair_block A C0 d0 x0 x1 (7515857263423031/15719816438343726 : ℝ) cap0 cap1 ell u
    · constructor <;> norm_num
    · norm_num [cap0,cap1,A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
    · norm_num [cap0,cap1,A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
    · exact ⟨l,r⟩
  · apply pair_block A C1 d1 x0 x1 (2063190299177973/5239938812781242 : ℝ) cap0 cap1 ell u
    · constructor <;> norm_num
    · norm_num [cap0,cap1,A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
    · norm_num [cap0,cap1,A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
    · exact ⟨l,r⟩
theorem exclude1 (z : Preset) : ¬ (Covers L z x1 ell ∧ Covers L z x2 ell) := by
  rintro ⟨ha,hb⟩
  have l := ha alt1
  have r := hb alt2
  rw [cap1_value] at l
  rw [cap2_value] at r
  obtain ⟨u,j⟩ := z
  cases j
  · apply pair_block A C0 d0 x1 x2 (3495174015677215/10120851505284343 : ℝ) cap1 cap2 ell u
    · constructor <;> norm_num
    · norm_num [cap1,cap2,A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
    · norm_num [cap1,cap2,A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
    · exact ⟨l,r⟩
  · apply pair_block A C1 d1 x1 x2 (1/1 : ℝ) cap1 cap2 ell u
    · constructor <;> norm_num
    · norm_num [cap1,cap2,A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
    · norm_num [cap1,cap2,A,C0,C1,d0,d1,U,ell,x0,x1,x2,splitPrice,line,rq,pencil,Line.eval,u0,u1]
    · exact ⟨l,r⟩
def prices (i : Fin 3) := if i=0 then x0 else if i=1 then x1 else x2
theorem lower_menu (M : Fin 2 → Preset) :
    ∃ p ∈ Set.Icc (0:ℝ) 2, ∀ i, ¬ Covers L (M i) p ell := by
  have ord : Monotone prices := by
    intro i j h; fin_cases i <;> fin_cases j <;> norm_num [prices,x0,x1,x2,Fin.le_def] at *
  have block (i : Fin 2) (z : Preset) :
      ¬ (Covers L z (prices i.castSucc) ell ∧ Covers L z (prices i.succ) ell) := by
    fin_cases i
    · exact exclude0 z
    · exact exclude1 z
  obtain ⟨j,hj⟩ := lower_certificate L M prices ord ell block
  refine ⟨prices j,?_,hj⟩
  fin_cases j <;> norm_num [Set.mem_Icc,prices,x0,x1,x2]

def cheapest (u : Ray) : Bool := decide (rq C1 u+d1 ≤ rq C0 u+d0)
theorem cheapest_le (u : Ray) (j : Bool) {p : ℝ} (hp : 0 ≤ p) :
    (L (u,cheapest u)).eval p ≤ (L (u,j)).eval p := by
  by_cases h : rq C1 u+d1 ≤ rq C0 u+d0
  · cases j <;> simp [cheapest,h,L,line,Line.eval]; exact mul_le_mul_of_nonneg_left h hp
  · cases j <;> simp [cheapest,h,L,line,Line.eval]; exact mul_le_mul_of_nonneg_left (le_of_not_ge h) hp
theorem lower_two_rays (M : Fin 2 → Ray) :
    ∃ p ∈ Set.Icc (0:ℝ) 2, ∀ i, ∃ v : Ray,
      (L (v,cheapest v)).eval p + ell < (L (M i,cheapest (M i))).eval p := by
  obtain ⟨p,hp,bad⟩ := lower_menu (fun i => (M i,cheapest (M i)))
  refine ⟨p,hp,fun i => ?_⟩
  have ne := bad i; unfold Covers at ne; push_neg at ne
  obtain ⟨⟨v,j⟩,h⟩ := ne
  exact ⟨v,(add_le_add_right (cheapest_le v j hp.1) ell).trans_lt h⟩
end
end SpectralMenus.Mirror
