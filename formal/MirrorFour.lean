import RaySites
import Mathlib.Data.Matrix.Notation

namespace SpectralMenus.MirrorFour
open Matrix2
open scoped Matrix
noncomputable section

def A : Sym := ⟨(1/1 : ℝ),(5404319552844595/9007199254740992 : ℝ),(2/1 : ℝ)⟩
def C0 : Sym := ⟨(3602879701896397/18014398509481984 : ℝ),(0/1 : ℝ),(3/1 : ℝ)⟩
def C1 : Sym := ⟨(3/1 : ℝ),(0/1 : ℝ),(3602879701896397/18014398509481984 : ℝ)⟩
def d0 : ℝ := (0/1 : ℝ)
def d1 : ℝ := (1/1 : ℝ)
def duration : ℝ := (2/1 : ℝ)
def upper : ℝ := (5938773851784449/576460752303423488 : ℝ)
def lower : ℝ := (5933009244261415/576460752303423488 : ℝ)
def x0 : ℝ := (0/1 : ℝ)
def x1 : ℝ := (5436483145951277/18014398509481984 : ℝ)
def x2 : ℝ := (7917473791704561/9007199254740992 : ℝ)
def x3 : ℝ := (1326242997475193/1125899906842624 : ℝ)
def x4 : ℝ := (8835230815133765/4503599627370496 : ℝ)
def cut0 : ℝ := (0/1 : ℝ)
def cut1 : ℝ := (5066291/16777216 : ℝ)
def cut2 : ℝ := (1981203302175739/2251799813685248 : ℝ)
def cut3 : ℝ := (2687928134845607/2251799813685248 : ℝ)
def cut4 : ℝ := (2/1 : ℝ)
def model : RaySites.Data := ⟨A,fun s => if s then C1 else C0,fun s => if s then d1 else d0⟩
def u0 : Ray := ⟨(786351794988091/2251799813685248 : ℝ),(8440145264562145/9007199254740992 : ℝ),by norm_num⟩
def u1 : Ray := ⟨(490973781717387/2251799813685248 : ℝ),(8790492269791533/9007199254740992 : ℝ),by norm_num⟩
def u2 : Ray := ⟨(-8606680625092943/9007199254740992 : ℝ),(-5312132164115053/18014398509481984 : ℝ),by norm_num⟩
def u3 : Ray := ⟨(-2217742148722081/2251799813685248 : ℝ),(-3121252699229421/18014398509481984 : ℝ),by norm_num⟩
def saved : Fin 4 → Ray := ![u0,u1,u2,u3]

theorem segment0 (p : ℝ) (a : cut0≤p) (b : p≤cut1) :
    Covers (RaySites.effective model) u0 p upper := by
  have pos : 0≤cut0 := by norm_num [cut0]
  apply RaySites.cover model (s:=true) (pos.trans a)
  apply covers_between a b
  all_goals
    rintro ⟨v,s⟩; cases s
    all_goals apply endpointUpper
    all_goals norm_num [upper,cut0,cut1,u0,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]

theorem segment1 (p : ℝ) (a : cut1≤p) (b : p≤cut2) :
    Covers (RaySites.effective model) u1 p upper := by
  have pos : 0≤cut1 := by norm_num [cut1]
  apply RaySites.cover model (s:=true) (pos.trans a)
  apply covers_between a b
  all_goals
    rintro ⟨v,s⟩; cases s
    all_goals apply endpointUpper
    all_goals norm_num [upper,cut1,cut2,u1,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]

theorem segment2 (p : ℝ) (a : cut2≤p) (b : p≤cut3) :
    Covers (RaySites.effective model) u2 p upper := by
  have pos : 0≤cut2 := by norm_num [cut2]
  apply RaySites.cover model (s:=false) (pos.trans a)
  apply covers_between a b
  all_goals
    rintro ⟨v,s⟩; cases s
    all_goals apply endpointUpper
    all_goals norm_num [upper,cut2,cut3,u2,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]

theorem segment3 (p : ℝ) (a : cut3≤p) (b : p≤cut4) :
    Covers (RaySites.effective model) u3 p upper := by
  have pos : 0≤cut3 := by norm_num [cut3]
  apply RaySites.cover model (s:=false) (pos.trans a)
  apply covers_between a b
  all_goals
    rintro ⟨v,s⟩; cases s
    all_goals apply endpointUpper
    all_goals norm_num [upper,cut3,cut4,u3,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]

theorem saved_upper (p : ℝ) (l : 0≤p) (r : p≤duration) :
    ∃ i, Covers (RaySites.effective model) (saved i) p upper := by
  have left0 : cut0≤p := by simpa [cut0] using l
  by_cases h0 : p≤cut1
  · exact ⟨0,segment0 p left0 h0⟩
  have left1 := le_of_not_ge h0
  by_cases h1 : p≤cut2
  · exact ⟨1,segment1 p left1 h1⟩
  have left2 := le_of_not_ge h1
  by_cases h2 : p≤cut3
  · exact ⟨2,segment2 p left2 h2⟩
  have left3 := le_of_not_ge h2
  exact ⟨3,segment3 p left3 (by simpa [cut4,duration] using r)⟩
def v0 : Ray := ⟨(-5404319552844595/9007199254740992 : ℝ),(-71690593716133/55963463265644 : ℝ),by norm_num⟩
def alt0 : Ray × Bool := (v0,false)
def cap0 : ℝ := (-144971043622864296689274469472755455354967071769338543715649/63555219992173117599080836271967895069880662552280044050562 : ℝ)
theorem cap0_value : (RaySites.L model alt0).eval x0=cap0 := by
  norm_num [alt0,v0,x0,cap0,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
def v1 : Ray := ⟨(-5404319552844595/9007199254740992 : ℝ),(-102770321824068/50802040348381 : ℝ),by norm_num⟩
def alt1 : Ray × Bool := (v1,true)
def cap1 : ℝ := (-7623647455763729186970448074657112139165796312102249653534999965720227205475/4198471858250247039086708477062725321306361616761631819533596287986781126656 : ℝ)
theorem cap1_value : (RaySites.L model alt1).eval x1=cap1 := by
  norm_num [alt1,v1,x1,cap1,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
def v2 : Ray := ⟨(-5404319552844595/9007199254740992 : ℝ),(-280360955614151/78702153537149 : ℝ),by norm_num⟩
def alt2 : Ray × Bool := (v2,true)
def cap2 : ℝ := (-15449843660883612881193623829744981764684575373013994745587526187519660223135/14767033710259972902013884106114392552392316226152424513334168318426503708672 : ℝ)
theorem cap2_value : (RaySites.L model alt2).eval x2=cap2 := by
  norm_num [alt2,v2,x2,cap2,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
def v3 : Ray := ⟨(-5404319552844595/9007199254740992 : ℝ),(-14686747196266/99765669587957 : ℝ),by norm_num⟩
def alt3 : Ray × Bool := (v3,false)
def cap3 : ℝ := (-5698584395267111688117952267457569406151376422789051663553397243602363253978471643481870139/6251022554548232365567169110675643933157446112882867078450824993021444104726878503246495744 : ℝ)
theorem cap3_value : (RaySites.L model alt3).eval x3=cap3 := by
  norm_num [alt3,v3,x3,cap3,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
def v4 : Ray := ⟨(-5404319552844595/9007199254740992 : ℝ),(-4263975458751/54150428504041 : ℝ),by norm_num⟩
def alt4 : Ray × Bool := (v4,false)
def cap4 : ℝ := (-4851169672728545441786238060302971469709234280908324154136000682391586180545691164477949447/7067759941039218536848328315166555563623846355143635815270322596133754892803922605895581696 : ℝ)
theorem cap4_value : (RaySites.L model alt4).eval x4=cap4 := by
  norm_num [alt4,v4,x4,cap4,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]

theorem pair0 (z : Ray × Bool) : ¬ (Covers (RaySites.L model) z x0 lower ∧
    Covers (RaySites.L model) z x1 lower) := by
  rintro ⟨ha,hb⟩
  have l := ha alt0
  have r := hb alt1
  rw [cap0_value] at l
  rw [cap1_value] at r
  obtain ⟨u,s⟩ := z; cases s
  · apply pair_block A C0 d0 x0 x1 (1/1 : ℝ) cap0 cap1 lower u
    · constructor <;> norm_num
    · norm_num [cap0,cap1,x0,x1,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · norm_num [cap0,cap1,x0,x1,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · exact ⟨l,r⟩
  · apply pair_block A C1 d1 x0 x1 (354929927836059/776640449421611 : ℝ) cap0 cap1 lower u
    · constructor <;> norm_num
    · norm_num [cap0,cap1,x0,x1,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · norm_num [cap0,cap1,x0,x1,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · exact ⟨l,r⟩

theorem pair1 (z : Ray × Bool) : ¬ (Covers (RaySites.L model) z x1 lower ∧
    Covers (RaySites.L model) z x2 lower) := by
  rintro ⟨ha,hb⟩
  have l := ha alt1
  have r := hb alt2
  rw [cap1_value] at l
  rw [cap2_value] at r
  obtain ⟨u,s⟩ := z; cases s
  · apply pair_block A C0 d0 x1 x2 (2495875209819094/10398464437457845 : ℝ) cap1 cap2 lower u
    · constructor <;> norm_num
    · norm_num [cap1,cap2,x1,x2,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · norm_num [cap1,cap2,x1,x2,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · exact ⟨l,r⟩
  · apply pair_block A C1 d1 x1 x2 (4538131605523057/10398464437457845 : ℝ) cap1 cap2 lower u
    · constructor <;> norm_num
    · norm_num [cap1,cap2,x1,x2,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · norm_num [cap1,cap2,x1,x2,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · exact ⟨l,r⟩

theorem pair2 (z : Ray × Bool) : ¬ (Covers (RaySites.L model) z x2 lower ∧
    Covers (RaySites.L model) z x3 lower) := by
  rintro ⟨ha,hb⟩
  have l := ha alt2
  have r := hb alt3
  rw [cap2_value] at l
  rw [cap3_value] at r
  obtain ⟨u,s⟩ := z; cases s
  · apply pair_block A C0 d0 x2 x3 (854435385865596/2692470188096983 : ℝ) cap2 cap3 lower u
    · constructor <;> norm_num
    · norm_num [cap2,cap3,x2,x3,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · norm_num [cap2,cap3,x2,x3,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · exact ⟨l,r⟩
  · apply pair_block A C1 d1 x2 x3 (1/1 : ℝ) cap2 cap3 lower u
    · constructor <;> norm_num
    · norm_num [cap2,cap3,x2,x3,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · norm_num [cap2,cap3,x2,x3,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · exact ⟨l,r⟩

theorem pair3 (z : Ray × Bool) : ¬ (Covers (RaySites.L model) z x3 lower ∧
    Covers (RaySites.L model) z x4 lower) := by
  rintro ⟨ha,hb⟩
  have l := ha alt3
  have r := hb alt4
  rw [cap3_value] at l
  rw [cap4_value] at r
  obtain ⟨u,s⟩ := z; cases s
  · apply pair_block A C0 d0 x3 x4 (1508342779038472/3530258825232993 : ℝ) cap3 cap4 lower u
    · constructor <;> norm_num
    · norm_num [cap3,cap4,x3,x4,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · norm_num [cap3,cap4,x3,x4,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · exact ⟨l,r⟩
  · apply pair_block A C1 d1 x3 x4 (1/1 : ℝ) cap3 cap4 lower u
    · constructor <;> norm_num
    · norm_num [cap3,cap4,x3,x4,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · norm_num [cap3,cap4,x3,x4,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · exact ⟨l,r⟩

def w : Fin 5 → ℝ := ![x0,x1,x2,x3,x4]
theorem every_menu_lower (Q : Fin 4 → Ray) :
    ∃ p ∈ Set.Icc 0 duration, ∀ i, ¬ Covers (RaySites.effective model) (Q i) p lower := by
  apply RaySites.pack model _ Q
  intro T
  have ord : Monotone w := by
    apply Fin.monotone_iff_le_succ.mpr; intro i; fin_cases i
    · change x0≤x1; norm_num [x0,x1]
    · change x1≤x2; norm_num [x1,x2]
    · change x2≤x3; norm_num [x2,x3]
    · change x3≤x4; norm_num [x3,x4]
  have adj (i : Fin 4) (z : Ray × Bool) : ¬ (Covers (RaySites.L model) z (w i.castSucc) lower ∧
      Covers (RaySites.L model) z (w i.succ) lower) := by
    fin_cases i
    · exact pair0 z
    · exact pair1 z
    · exact pair2 z
    · exact pair3 z
  obtain ⟨i,fail⟩ := lower_certificate _ T w ord lower adj
  exact ⟨w i,⟨(by change 0≤x0; norm_num [x0] : 0≤w 0).trans (ord (Fin.zero_le i)),
    (ord (Fin.le_last i)).trans (by change x4≤duration; norm_num [x4,duration])⟩,fail⟩

end
end SpectralMenus.MirrorFour
