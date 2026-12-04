import RaySites
import Mathlib.Data.Matrix.Notation

namespace SpectralMenus.CollisionOne
open Matrix2
open scoped Matrix
noncomputable section

def A : Sym := ⟨(2/1 : ℝ),(0/1 : ℝ),(1/1 : ℝ)⟩
def C0 : Sym := ⟨(2/1 : ℝ),(0/1 : ℝ),(0/1 : ℝ)⟩
def C1 : Sym := ⟨(2/1 : ℝ),(0/1 : ℝ),(0/1 : ℝ)⟩
def d0 : ℝ := (0/1 : ℝ)
def d1 : ℝ := (0/1 : ℝ)
def duration : ℝ := (1/1 : ℝ)
def upper : ℝ := (4503599627370577/9007199254740992 : ℝ)
def lower : ℝ := (9007019110756059/18014398509481984 : ℝ)
def x0 : ℝ := (0/1 : ℝ)
def x1 : ℝ := (9007028116583447/9007199254740992 : ℝ)
def cut0 : ℝ := (0/1 : ℝ)
def cut1 : ℝ := (1/1 : ℝ)
def model : RaySites.Data := ⟨A,fun s => if s then C1 else C0,fun s => if s then d1 else d0⟩
def u0 : Ray := ⟨(6369051672525773/9007199254740992 : ℝ),(-6369051672525773/9007199254740992 : ℝ),by norm_num⟩
def saved : Fin 1 → Ray := ![u0]

theorem segment0 (p : ℝ) (a : cut0≤p) (b : p≤cut1) :
    Covers (RaySites.effective model) u0 p upper := by
  have pos : 0≤cut0 := by norm_num [cut0]
  apply RaySites.cover model (s:=false) (pos.trans a)
  apply covers_between a b
  all_goals
    rintro ⟨v,s⟩; cases s
    all_goals apply endpointUpper
    all_goals norm_num [upper,cut0,cut1,u0,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]

theorem saved_upper (p : ℝ) (l : 0≤p) (r : p≤duration) :
    ∃ i, Covers (RaySites.effective model) (saved i) p upper := by
  have left0 : cut0≤p := by simpa [cut0] using l
  exact ⟨0,segment0 p left0 (by simpa [cut1,duration] using r)⟩
def v0 : Ray := ⟨(1/1 : ℝ),(0/1 : ℝ),by norm_num⟩
def alt0 : Ray × Bool := (v0,false)
def cap0 : ℝ := (-2/1 : ℝ)
theorem cap0_value : (RaySites.L model alt0).eval x0=cap0 := by
  norm_num [alt0,v0,x0,cap0,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
def v1 : Ray := ⟨(0/1 : ℝ),(1/1 : ℝ),by norm_num⟩
def alt1 : Ray × Bool := (v1,false)
def cap1 : ℝ := (-1/1 : ℝ)
theorem cap1_value : (RaySites.L model alt1).eval x1=cap1 := by
  norm_num [alt1,v1,x1,cap1,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]

theorem pair0 (z : Ray × Bool) : ¬ (Covers (RaySites.L model) z x0 lower ∧
    Covers (RaySites.L model) z x1 lower) := by
  rintro ⟨ha,hb⟩
  have l := ha alt0
  have r := hb alt1
  rw [cap0_value] at l
  rw [cap1_value] at r
  obtain ⟨u,s⟩ := z; cases s
  · apply pair_block A C0 d0 x0 x1 (9007199158353179/18014056233166894 : ℝ) cap0 cap1 lower u
    · constructor <;> norm_num
    · norm_num [cap0,cap1,x0,x1,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · norm_num [cap0,cap1,x0,x1,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · exact ⟨l,r⟩
  · apply pair_block A C1 d1 x0 x1 (9007199158353179/18014056233166894 : ℝ) cap0 cap1 lower u
    · constructor <;> norm_num
    · norm_num [cap0,cap1,x0,x1,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · norm_num [cap0,cap1,x0,x1,lower,model,RaySites.L,line,rq,pencil,Line.eval,A,C0,C1,d0,d1]
    · exact ⟨l,r⟩

def w : Fin 2 → ℝ := ![x0,x1]
theorem every_menu_lower (Q : Fin 1 → Ray) :
    ∃ p ∈ Set.Icc 0 duration, ∀ i, ¬ Covers (RaySites.effective model) (Q i) p lower := by
  apply RaySites.pack model _ Q
  intro T
  have ord : Monotone w := by
    apply Fin.monotone_iff_le_succ.mpr; intro i; fin_cases i
    · change x0≤x1; norm_num [x0,x1]
  have adj (i : Fin 1) (z : Ray × Bool) : ¬ (Covers (RaySites.L model) z (w i.castSucc) lower ∧
      Covers (RaySites.L model) z (w i.succ) lower) := by
    fin_cases i
    · exact pair0 z
  obtain ⟨i,fail⟩ := lower_certificate _ T w ord lower adj
  exact ⟨w i,⟨(by change 0≤x0; norm_num [x0] : 0≤w 0).trans (ord (Fin.zero_le i)),
    (ord (Fin.le_last i)).trans (by change x1≤duration; norm_num [x1,duration])⟩,fail⟩

end
end SpectralMenus.CollisionOne
