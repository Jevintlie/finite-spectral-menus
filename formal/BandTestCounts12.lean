import IntegerLDL

namespace SpectralMenus.BandTestCounts12
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (2)) (.leaf (1))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-4)) (.leaf (1))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (1))) (.fork (.leaf (-2)) (.leaf (1))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (-3)) (.leaf (1))) (.fork (.leaf (5)) (.leaf (1))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1)) (.leaf (1))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (1))) (.fork (.leaf (-1)) (.leaf (1))))
def taskDataPart6 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart0 (.leaf (1))) (.fork taskDataPart4 taskDataPart5)))
def taskDataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-1)) (.leaf (1))))
def taskDataPart8 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (1))) (.leaf (1)))
def taskDataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2)) (.leaf (1))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart13 : Table Int := (.fork (.fork (.fork taskDataPart7 taskDataPart8) (.fork taskDataPart9 taskDataPart10)) (.fork (.fork taskDataPart8 taskDataPart4) (.fork taskDataPart11 taskDataPart12)))
def taskDataTree : Table Int := (.fork taskDataPart6 taskDataPart13)
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*4+j)
noncomputable def H := matrix 9 3 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (81)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-2271304)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (2204910145)) (.leaf (1))))
def l0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-17639281160))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (453545)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart7 : Table Int := (.fork (.fork (.leaf (-776)) (.leaf (1))) (.fork (.leaf (6368183686385)) (.leaf (1))))
def l0DataPart8 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart2 l0DataPart3)) (.fork (.fork l0DataPart4 l0DataPart5) (.fork l0DataPart6 l0DataPart7)))
def l0DataPart9 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (134898249537)) (.leaf (1))))
def l0DataPart10 : Table Int := (.fork (.fork (.leaf (5657)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (170837704)) (.leaf (1))))
def l0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (151078255928597))) (.fork (.leaf (90512)) (.leaf (1))))
def l0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2149827801616))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart14 : Table Int := (.fork (.fork (.leaf (23626017)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart15 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart9) (.fork l0DataPart10 l0DataPart11)) (.fork (.fork l0DataPart12 l0DataPart3) (.fork l0DataPart13 l0DataPart14)))
def l0DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-86813504)) (.leaf (1))))
def l0DataPart17 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-3628360)) (.leaf (1))))
def l0DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1070641805320))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (17639281160))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart21 : Table Int := (.fork (.fork (.leaf (-84816)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart22 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart16) (.fork l0DataPart17 l0DataPart18)) (.fork (.fork l0DataPart19 l0DataPart3) (.fork l0DataPart20 l0DataPart21)))
def l0DataPart23 : Table Int := (.fork (.fork (.leaf (128)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart24 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (-1068023872)) (.leaf (1))))
def l0DataPart25 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-2271304)) (.leaf (1))))
def l0DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4744816170432))) (.fork (.leaf (90512)) (.leaf (1))))
def l0DataPart27 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart23) (.fork l0DataPart6 l0DataPart24)) (.fork (.fork l0DataPart25 l0DataPart3) (.fork l0DataPart26 l0DataPart3)))
def l0DataTree : Table Int := (.fork (.fork l0DataPart8 l0DataPart15) (.fork l0DataPart22 l0DataPart27))
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*9+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (231518167982291706805098130279646976078274257350582003543705)) (.leaf (1096240211010670678742197232529128013461028445785633037314422121))) (.fork (.leaf (359988550562235255638696943560942519182399497)) (.leaf (1096240211010670678742197232529128013461028445785633037314422121))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (7309093773667785903131017782696386327914328204253417)) (.leaf (1096240211010670678742197232529128013461028445785633037314422121))) (.fork (.leaf (21829721745411201603044704954767948729)) (.leaf (1096240211010670678742197232529128013461028445785633037314422121))))
def d0Part2 : Table Int := (.fork (.fork (.leaf (40925962167631555030068610620407809099924740560470568065)) (.leaf (1096240211010670678742197232529128013461028445785633037314422121))) (.fork (.leaf (63048228161448049522285476462719450374377)) (.leaf (1096240211010670678742197232529128013461028445785633037314422121))))
def d0Part3 : Table Int := (.fork (.fork (.leaf (1750085233479628193529707846934735442584814641057)) (.leaf (1096240211010670678742197232529128013461028445785633037314422121))) (.fork (.leaf (97459135771580868421666741292581545)) (.leaf (1096240211010670678742197232529128013461028445785633037314422121))))
def d0Tree : Table Int := (.fork (.fork d0Part0 d0Part1) (.fork d0Part2 d0Part3))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l0 d0 i k=
  18752971606565628251212948552651405062340214845397142287040105*(8*coeff task 3 i k-(if i=k then (-81) else 0)))
theorem t0r0 : ok0 0=true := by decide
theorem t0r1 : ok0 1=true := by decide
theorem t0r2 : ok0 2=true := by decide
theorem t0r3 : ok0 3=true := by decide
theorem t0r4 : ok0 4=true := by decide
theorem t0r5 : ok0 5=true := by decide
theorem t0r6 : ok0 6=true := by decide
theorem t0r7 : ok0 7=true := by decide
theorem t0r8 : ok0 8=true := by decide
theorem count0 : (Finset.univ.filter fun i => sym.eigenvalues i<((-81:ℝ)/8)).card=0 := by
  have rows (i : Fin 9) : ok0 i.val=true := by
    fin_cases i
    · exact t0r0
    · exact t0r1
    · exact t0r2
    · exact t0r3
    · exact t0r4
    · exact t0r5
    · exact t0r6
    · exact t0r7
    · exact t0r8
  have raw := IntegerLDL.count (n:=9) (w:=3) task l0 d0 (-81) 8 18752971606565628251212948552651405062340214845397142287040105
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (27)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (15832)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (3434597)) (.leaf (1))))
def l1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (27476776))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (5723)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart7 : Table Int := (.fork (.fork (.leaf (-344)) (.leaf (1))) (.fork (.leaf (8100467)) (.leaf (1))))
def l1DataPart8 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart2 l1DataPart3)) (.fork (.fork l1DataPart4 l1DataPart5) (.fork l1DataPart6 l1DataPart7)))
def l1DataPart9 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (13541481)) (.leaf (1))))
def l1DataPart10 : Table Int := (.fork (.fork (.leaf (257)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (987704)) (.leaf (1))))
def l1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (664245145))) (.fork (.leaf (4112)) (.leaf (1))))
def l1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-96707728))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart14 : Table Int := (.fork (.fork (.leaf (107631)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart15 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart9) (.fork l1DataPart10 l1DataPart11)) (.fork (.fork l1DataPart12 l1DataPart3) (.fork l1DataPart13 l1DataPart14)))
def l1DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1193536)) (.leaf (1))))
def l1DataPart17 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (45784)) (.leaf (1))))
def l1DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-11624120))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-27476776))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart21 : Table Int := (.fork (.fork (.leaf (-1872)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart22 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart16) (.fork l1DataPart17 l1DataPart18)) (.fork (.fork l1DataPart19 l1DataPart3) (.fork l1DataPart20 l1DataPart21)))
def l1DataPart23 : Table Int := (.fork (.fork (.leaf (128)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart24 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (-14994496)) (.leaf (1))))
def l1DataPart25 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (15832)) (.leaf (1))))
def l1DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-214506816))) (.fork (.leaf (4112)) (.leaf (1))))
def l1DataPart27 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart23) (.fork l1DataPart6 l1DataPart24)) (.fork (.fork l1DataPart25 l1DataPart3) (.fork l1DataPart26 l1DataPart3)))
def l1DataTree : Table Int := (.fork (.fork l1DataPart8 l1DataPart15) (.fork l1DataPart22 l1DataPart27))
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*9+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (489090945199559728684017835551957130555)) (.leaf (-879206435491718063348134612250653250839629))) (.fork (.leaf (35722366769716750577281097355)) (.leaf (-879206435491718063348134612250653250839629))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (8978349713449323315142789630960635)) (.leaf (-879206435491718063348134612250653250839629))) (.fork (.leaf (120386327172256306871136555)) (.leaf (-879206435491718063348134612250653250839629))))
def d1Part2 : Table Int := (.fork (.fork (.leaf (1903077607780388049354155002147693115)) (.leaf (-879206435491718063348134612250653250839629))) (.fork (.leaf (-283930100244676603791220605)) (.leaf (-879206435491718063348134612250653250839629))))
def d1Part3 : Table Int := (.fork (.fork (.leaf (-21438394852379668422589188385845)) (.leaf (-879206435491718063348134612250653250839629))) (.fork (.leaf (2454228193211547683386779)) (.leaf (-879206435491718063348134612250653250839629))))
def d1Tree : Table Int := (.fork (.fork d1Part0 d1Part1) (.fork d1Part2 d1Part3))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l1 d1 i k=
  13205455520388112674468481559902842524985*(8*coeff task 3 i k-(if i=k then (-27) else 0)))
theorem t1r0 : ok1 0=true := by decide
theorem t1r1 : ok1 1=true := by decide
theorem t1r2 : ok1 2=true := by decide
theorem t1r3 : ok1 3=true := by decide
theorem t1r4 : ok1 4=true := by decide
theorem t1r5 : ok1 5=true := by decide
theorem t1r6 : ok1 6=true := by decide
theorem t1r7 : ok1 7=true := by decide
theorem t1r8 : ok1 8=true := by decide
theorem count1 : (Finset.univ.filter fun i => sym.eigenvalues i<((-27:ℝ)/8)).card=3 := by
  have rows (i : Fin 9) : ok1 i.val=true := by
    fin_cases i
    · exact t1r0
    · exact t1r1
    · exact t1r2
    · exact t1r3
    · exact t1r4
    · exact t1r5
    · exact t1r6
    · exact t1r7
    · exact t1r8
  have raw := IntegerLDL.count (n:=9) (w:=3) task l1 d1 (-27) 8 13205455520388112674468481559902842524985
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-78024)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (310725)) (.leaf (1))))
def l2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2485800))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (185)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart7 : Table Int := (.fork (.fork (.leaf (136)) (.leaf (1))) (.fork (.leaf (885943745)) (.leaf (1))))
def l2DataPart8 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart2 l2DataPart3)) (.fork (.fork l2DataPart4 l2DataPart5) (.fork l2DataPart6 l2DataPart7)))
def l2DataPart9 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (8707381)) (.leaf (1))))
def l2DataPart10 : Table Int := (.fork (.fork (.leaf (263)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-15768)) (.leaf (1))))
def l2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7016377109))) (.fork (.leaf (-4208)) (.leaf (1))))
def l2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (351861744))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart14 : Table Int := (.fork (.fork (.leaf (83937)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart15 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart9) (.fork l2DataPart10 l2DataPart11)) (.fork (.fork l2DataPart12 l2DataPart3) (.fork l2DataPart13 l2DataPart14)))
def l2DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (786368)) (.leaf (1))))
def l2DataPart17 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1480)) (.leaf (1))))
def l2DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-142884600))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2485800))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart21 : Table Int := (.fork (.fork (.leaf (4784)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart22 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart16) (.fork l2DataPart17 l2DataPart18)) (.fork (.fork l2DataPart19 l2DataPart3) (.fork l2DataPart20 l2DataPart21)))
def l2DataPart23 : Table Int := (.fork (.fork (.leaf (-128)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart24 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (-2753856)) (.leaf (1))))
def l2DataPart25 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-78024)) (.leaf (1))))
def l2DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (19746240))) (.fork (.leaf (-4208)) (.leaf (1))))
def l2DataPart27 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart23) (.fork l2DataPart6 l2DataPart24)) (.fork (.fork l2DataPart25 l2DataPart3) (.fork l2DataPart26 l2DataPart3)))
def l2DataTree : Table Int := (.fork (.fork l2DataPart8 l2DataPart15) (.fork l2DataPart22 l2DataPart27))
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*9+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (130829123037506795094864302130647296575)) (.leaf (-1561376574290124263986330815221545403505))) (.fork (.leaf (-15048598154822430984228516793)) (.leaf (-1561376574290124263986330815221545403505))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (-2688914254187787382486163850182865)) (.leaf (-1561376574290124263986330815221545403505))) (.fork (.leaf (-5653136622823506928545)) (.leaf (-1561376574290124263986330815221545403505))))
def d2Part2 : Table Int := (.fork (.fork (.leaf (-497449137024740665759940312283830025)) (.leaf (-1561376574290124263986330815221545403505))) (.fork (.leaf (48354921850069130603993287)) (.leaf (-1561376574290124263986330815221545403505))))
def d2Part3 : Table Int := (.fork (.fork (.leaf (8425181372355315076710641226135)) (.leaf (-1561376574290124263986330815221545403505))) (.fork (.leaf (105233827205860858575)) (.leaf (-1561376574290124263986330815221545403505))))
def d2Tree : Table Int := (.fork (.fork d2Part0 d2Part1) (.fork d2Part2 d2Part3))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l2 d2 i k=
  130829123037506795094864302130647296575*(8*coeff task 3 i k-(if i=k then (-1) else 0)))
theorem t2r0 : ok2 0=true := by decide
theorem t2r1 : ok2 1=true := by decide
theorem t2r2 : ok2 2=true := by decide
theorem t2r3 : ok2 3=true := by decide
theorem t2r4 : ok2 4=true := by decide
theorem t2r5 : ok2 5=true := by decide
theorem t2r6 : ok2 6=true := by decide
theorem t2r7 : ok2 7=true := by decide
theorem t2r8 : ok2 8=true := by decide
theorem count2 : (Finset.univ.filter fun i => sym.eigenvalues i<((-1:ℝ)/8)).card=5 := by
  have rows (i : Fin 9) : ok2 i.val=true := by
    fin_cases i
    · exact t2r0
    · exact t2r1
    · exact t2r2
    · exact t2r3
    · exact t2r4
    · exact t2r5
    · exact t2r6
    · exact t2r7
    · exact t2r8
  have raw := IntegerLDL.count (n:=9) (w:=3) task l2 d2 (-1) 8 130829123037506795094864302130647296575
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (3)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-73192)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (1838147)) (.leaf (1))))
def l3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (14705176))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (1373)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart7 : Table Int := (.fork (.fork (.leaf (104)) (.leaf (1))) (.fork (.leaf (101673163)) (.leaf (1))))
def l3DataPart8 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart2 l3DataPart3)) (.fork (.fork l3DataPart4 l3DataPart5) (.fork l3DataPart6 l3DataPart7)))
def l3DataPart9 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (4639161)) (.leaf (1))))
def l3DataPart10 : Table Int := (.fork (.fork (.leaf (223)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (283064)) (.leaf (1))))
def l3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (9725287895))) (.fork (.leaf (-3568)) (.leaf (1))))
def l3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (162429328))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart14 : Table Int := (.fork (.fork (.leaf (37809)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart15 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart9) (.fork l3DataPart10 l3DataPart11)) (.fork (.fork l3DataPart12 l3DataPart3) (.fork l3DataPart13 l3DataPart14)))
def l3DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2329664)) (.leaf (1))))
def l3DataPart17 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-10984)) (.leaf (1))))
def l3DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-125316040))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-14705176))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart21 : Table Int := (.fork (.fork (.leaf (3888)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart22 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart16) (.fork l3DataPart17 l3DataPart18)) (.fork (.fork l3DataPart19 l3DataPart3) (.fork l3DataPart20 l3DataPart21)))
def l3DataPart23 : Table Int := (.fork (.fork (.leaf (-128)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart24 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (11025344)) (.leaf (1))))
def l3DataPart25 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-73192)) (.leaf (1))))
def l3DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-6965909184))) (.fork (.leaf (-3568)) (.leaf (1))))
def l3DataPart27 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart23) (.fork l3DataPart6 l3DataPart24)) (.fork (.fork l3DataPart25 l3DataPart3) (.fork l3DataPart26 l3DataPart3)))
def l3DataTree : Table Int := (.fork (.fork l3DataPart8 l3DataPart15) (.fork l3DataPart22 l3DataPart27))
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*9+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (-10845674525853682850835892478426121596805)) (.leaf (430132743850707535770075987823744450573731))) (.fork (.leaf (-468168717506277686575840619605)) (.leaf (430132743850707535770075987823744450573731))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (-106267979115357514893273795509418885)) (.leaf (430132743850707535770075987823744450573731))) (.fork (.leaf (-68981406119785955222484405)) (.leaf (430132743850707535770075987823744450573731))))
def d3Part2 : Table Int := (.fork (.fork (.leaf (48635311775128622649488307078144043035)) (.leaf (430132743850707535770075987823744450573731))) (.fork (.leaf (-3815558684036801708702491245)) (.leaf (430132743850707535770075987823744450573731))))
def d3Part3 : Table Int := (.fork (.fork (.leaf (626775618046621857790474659435595)) (.leaf (430132743850707535770075987823744450573731))) (.fork (.leaf (32905539913178306153979)) (.leaf (430132743850707535770075987823744450573731))))
def d3Tree : Table Int := (.fork (.fork d3Part0 d3Part1) (.fork d3Part2 d3Part3))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l3 d3 i k=
  32537023577561048552507677435278364790415*(8*coeff task 3 i k-(if i=k then (3) else 0)))
theorem t3r0 : ok3 0=true := by decide
theorem t3r1 : ok3 1=true := by decide
theorem t3r2 : ok3 2=true := by decide
theorem t3r3 : ok3 3=true := by decide
theorem t3r4 : ok3 4=true := by decide
theorem t3r5 : ok3 5=true := by decide
theorem t3r6 : ok3 6=true := by decide
theorem t3r7 : ok3 7=true := by decide
theorem t3r8 : ok3 8=true := by decide
theorem count3 : (Finset.univ.filter fun i => sym.eigenvalues i<((3:ℝ)/8)).card=5 := by
  have rows (i : Fin 9) : ok3 i.val=true := by
    fin_cases i
    · exact t3r0
    · exact t3r1
    · exact t3r2
    · exact t3r3
    · exact t3r4
    · exact t3r5
    · exact t3r6
    · exact t3r7
    · exact t3r8
  have raw := IntegerLDL.count (n:=9) (w:=3) task l3 d3 (3) 8 32537023577561048552507677435278364790415
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (33)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (575048)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (3082097)) (.leaf (1))))
def l4DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-24656776))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (33577)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart7 : Table Int := (.fork (.fork (.leaf (136)) (.leaf (1))) (.fork (.leaf (22377770207)) (.leaf (1))))
def l4DataPart8 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart2 l4DataPart3)) (.fork (.fork l4DataPart4 l4DataPart5) (.fork l4DataPart6 l4DataPart7)))
def l4DataPart9 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (229286559)) (.leaf (1))))
def l4DataPart10 : Table Int := (.fork (.fork (.leaf (1097)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-16578376)) (.leaf (1))))
def l4DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (203446957465))) (.fork (.leaf (-17552)) (.leaf (1))))
def l4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5725989872))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart14 : Table Int := (.fork (.fork (.leaf (1497249)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart15 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart9) (.fork l4DataPart10 l4DataPart11)) (.fork (.fork l4DataPart12 l4DataPart3) (.fork l4DataPart13 l4DataPart14)))
def l4DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-22371136)) (.leaf (1))))
def l4DataPart17 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (268616)) (.leaf (1))))
def l4DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3891697400))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (24656776))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart21 : Table Int := (.fork (.fork (.leaf (19152)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart22 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart16) (.fork l4DataPart17 l4DataPart18)) (.fork (.fork l4DataPart19 l4DataPart3) (.fork l4DataPart20 l4DataPart21)))
def l4DataPart23 : Table Int := (.fork (.fork (.leaf (128)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart24 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (257175616)) (.leaf (1))))
def l4DataPart25 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (575048)) (.leaf (1))))
def l4DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-77936145216))) (.fork (.leaf (-17552)) (.leaf (1))))
def l4DataPart27 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart23) (.fork l4DataPart6 l4DataPart24)) (.fork (.fork l4DataPart25 l4DataPart3) (.fork l4DataPart26 l4DataPart3)))
def l4DataTree : Table Int := (.fork (.fork l4DataPart8 l4DataPart15) (.fork l4DataPart22 l4DataPart27))
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*9+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (-1516525079734227908127973898801738372625337391445)) (.leaf (-2242250354526276241916339676900975163811977150163877))) (.fork (.leaf (-10844841331870725464552502876849908645)) (.leaf (-2242250354526276241916339676900975163811977150163877))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-1358673229898996792016172318015942465951365)) (.leaf (-2242250354526276241916339676900975163811977150163877))) (.fork (.leaf (-9753671625713116635277352656245)) (.leaf (-2242250354526276241916339676900975163811977150163877))))
def d4Part2 : Table Int := (.fork (.fork (.leaf (-1382429425464200463197788421879433338765120685)) (.leaf (-2242250354526276241916339676900975163811977150163877))) (.fork (.leaf (70817181391352782397836806386285595)) (.leaf (-2242250354526276241916339676900975163811977150163877))))
def d4Part3 : Table Int := (.fork (.fork (.leaf (-995468711750149427945345786080664528845)) (.leaf (-2242250354526276241916339676900975163811977150163877))) (.fork (.leaf (10992476036710615816180361187)) (.leaf (-2242250354526276241916339676900975163811977150163877))))
def d4Tree : Table Int := (.fork (.fork d4Part0 d4Part1) (.fork d4Part2 d4Part3))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l4 d4 i k=
  50045327631229520968223138660457366296636133917685*(8*coeff task 3 i k-(if i=k then (33) else 0)))
theorem t4r0 : ok4 0=true := by decide
theorem t4r1 : ok4 1=true := by decide
theorem t4r2 : ok4 2=true := by decide
theorem t4r3 : ok4 3=true := by decide
theorem t4r4 : ok4 4=true := by decide
theorem t4r5 : ok4 5=true := by decide
theorem t4r6 : ok4 6=true := by decide
theorem t4r7 : ok4 7=true := by decide
theorem t4r8 : ok4 8=true := by decide
theorem count4 : (Finset.univ.filter fun i => sym.eigenvalues i<((33:ℝ)/8)).card=7 := by
  have rows (i : Fin 9) : ok4 i.val=true := by
    fin_cases i
    · exact t4r0
    · exact t4r1
    · exact t4r2
    · exact t4r3
    · exact t4r4
    · exact t4r5
    · exact t4r6
    · exact t4r7
    · exact t4r8
  have raw := IntegerLDL.count (n:=9) (w:=3) task l4 d4 (33) 8 50045327631229520968223138660457366296636133917685
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (99)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (10871576)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (9619799075)) (.leaf (1))))
def l5DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (76958392600))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (1016515)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart7 : Table Int := (.fork (.fork (.leaf (664)) (.leaf (1))) (.fork (.leaf (138619114024555)) (.leaf (1))))
def l5DataPart8 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart2 l5DataPart3)) (.fork (.fork l5DataPart4 l5DataPart5) (.fork l5DataPart6 l5DataPart7)))
def l5DataPart9 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (1070459995257)) (.leaf (1))))
def l5DataPart10 : Table Int := (.fork (.fork (.leaf (10337)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1055775304)) (.leaf (1))))
def l5DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1606330321051349))) (.fork (.leaf (-165392)) (.leaf (1))))
def l5DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (17041992263056))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart14 : Table Int := (.fork (.fork (.leaf (121100337)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart15 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart9) (.fork l5DataPart10 l5DataPart11)) (.fork (.fork l5DataPart12 l5DataPart3) (.fork l5DataPart13 l5DataPart14)))
def l5DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-431528896)) (.leaf (1))))
def l5DataPart17 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8132120)) (.leaf (1))))
def l5DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8478312301000))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-76958392600))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart21 : Table Int := (.fork (.fork (.leaf (171216)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart22 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart16) (.fork l5DataPart17 l5DataPart18)) (.fork (.fork l5DataPart19 l5DataPart3) (.fork l5DataPart20 l5DataPart21)))
def l5DataPart23 : Table Int := (.fork (.fork (.leaf (128)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart24 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-10670957632)) (.leaf (1))))
def l5DataPart25 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (10871576)) (.leaf (1))))
def l5DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (42940524120000))) (.fork (.leaf (-165392)) (.leaf (1))))
def l5DataPart27 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart23) (.fork l5DataPart6 l5DataPart24)) (.fork (.fork l5DataPart25 l5DataPart3) (.fork l5DataPart26 l5DataPart3)))
def l5DataTree : Table Int := (.fork (.fork l5DataPart8 l5DataPart15) (.fork l5DataPart22 l5DataPart27))
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*9+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-1440864199663197637665409323589391349992035125710270026534903192575)) (.leaf (-16037097650928785693666683031035810734039926687043880626325674087965895))) (.fork (.leaf (-122446645685679921027871151630032536160500925157487)) (.leaf (-16037097650928785693666683031035810734039926687043880626325674087965895))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-13575315683034452499402047530525272545713812619979769963135)) (.leaf (-16037097650928785693666683031035810734039926687043880626325674087965895))) (.fork (.leaf (-961312711356334064844735189835455711223055)) (.leaf (-16037097650928785693666683031035810734039926687043880626325674087965895))))
def d5Part2 : Table Int := (.fork (.fork (.leaf (-139389010318583499822521942883756539614204810458573089536122975)) (.leaf (-16037097650928785693666683031035810734039926687043880626325674087965895))) (.fork (.leaf (-13852297257960951745153837585934730041374523767)) (.leaf (-16037097650928785693666683031035810734039926687043880626325674087965895))))
def d5Part3 : Table Int := (.fork (.fork (.leaf (-1158774960432415109516325832545286329839393271488013135)) (.leaf (-16037097650928785693666683031035810734039926687043880626325674087965895))) (.fork (.leaf (-3203098350797114766183843181426593025575)) (.leaf (-16037097650928785693666683031035810734039926687043880626325674087965895))))
def d5Tree : Table Int := (.fork (.fork d5Part0 d5Part1) (.fork d5Part2 d5Part3))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l5 d5 i k=
  142645555766656566128875523035349743649211477445316732626955416064925*(8*coeff task 3 i k-(if i=k then (99) else 0)))
theorem t5r0 : ok5 0=true := by decide
theorem t5r1 : ok5 1=true := by decide
theorem t5r2 : ok5 2=true := by decide
theorem t5r3 : ok5 3=true := by decide
theorem t5r4 : ok5 4=true := by decide
theorem t5r5 : ok5 5=true := by decide
theorem t5r6 : ok5 6=true := by decide
theorem t5r7 : ok5 7=true := by decide
theorem t5r8 : ok5 8=true := by decide
theorem count5 : (Finset.univ.filter fun i => sym.eigenvalues i<((99:ℝ)/8)).card=9 := by
  have rows (i : Fin 9) : ok5 i.val=true := by
    fin_cases i
    · exact t5r0
    · exact t5r1
    · exact t5r2
    · exact t5r3
    · exact t5r4
    · exact t5r5
    · exact t5r6
    · exact t5r7
    · exact t5r8
  have raw := IntegerLDL.count (n:=9) (w:=3) task l5 d5 (99) 8 142645555766656566128875523035349743649211477445316732626955416064925
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts12
