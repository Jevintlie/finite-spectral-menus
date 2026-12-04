import IntegerLDL

namespace SpectralMenus.BandTestCounts14
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4))) (.fork (.leaf (4)) (.leaf (2))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (5)) (.leaf (2))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (-4)) (.leaf (2))) (.fork (.leaf (-5)) (.leaf (2))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (4)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (2))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (-2)) (.leaf (2))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (2))) (.fork (.leaf (-1)) (.leaf (2))))
def taskDataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (0)) (.leaf (2))))
def taskDataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (-1)) (.leaf (2))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (2))))
def taskDataPart10 : Table Int := (.fork (.leaf (2)) (.fork (.leaf (1)) (.leaf (2))))
def taskDataPart11 : Table Int := (.fork (.leaf (2)) (.fork (.leaf (-1)) (.leaf (2))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.leaf (2)))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (2))))
def taskDataPart14 : Table Int := (.fork (.fork (.fork taskDataPart9 taskDataPart10) (.fork taskDataPart11 taskDataPart10)) (.fork (.fork taskDataPart7 taskDataPart12) (.fork taskDataPart4 taskDataPart13)))
def taskDataTree : Table Int := (.fork taskDataPart8 taskDataPart14)
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*4+j)
noncomputable def H := matrix 9 3 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (81)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (967936)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (131940953)) (.leaf (1))))
def l0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-23651638600))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (280977)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart7 : Table Int := (.fork (.fork (.leaf (128)) (.leaf (1))) (.fork (.leaf (13981625210193)) (.leaf (1))))
def l0DataPart8 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart2 l0DataPart3)) (.fork (.fork l0DataPart4 l0DataPart5) (.fork l0DataPart6 l0DataPart7)))
def l0DataPart9 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (119887496473)) (.leaf (1))))
def l0DataPart10 : Table Int := (.fork (.fork (.leaf (3713)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-11779016)) (.leaf (1))))
def l0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1204328155802729))) (.fork (.leaf (-50064)) (.leaf (1))))
def l0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1575558036752))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart14 : Table Int := (.fork (.fork (.leaf (30527425)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart15 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart9) (.fork l0DataPart10 l0DataPart11)) (.fork (.fork l0DataPart12 l0DataPart3) (.fork l0DataPart13 l0DataPart14)))
def l0DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-13682760)) (.leaf (1))))
def l0DataPart17 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (4495632)) (.leaf (1))))
def l0DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1198277873480))) (.fork (.leaf (-648)) (.leaf (1))))
def l0DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (52776381200))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart21 : Table Int := (.fork (.fork (.leaf (60496)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart22 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart16) (.fork l0DataPart17 l0DataPart18)) (.fork (.fork l0DataPart19 l0DataPart3) (.fork l0DataPart20 l0DataPart21)))
def l0DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (9768776))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart24 : Table Int := (.fork (.fork (.leaf (1168)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart25 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (21415119176)) (.leaf (1))))
def l0DataPart26 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (3141000)) (.leaf (1))))
def l0DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (252091425617168))) (.fork (.leaf (-59408)) (.leaf (1))))
def l0DataPart28 : Table Int := (.fork (.fork (.fork l0DataPart23 l0DataPart24) (.fork l0DataPart6 l0DataPart25)) (.fork (.fork l0DataPart26 l0DataPart3) (.fork l0DataPart27 l0DataPart3)))
def l0DataTree : Table Int := (.fork (.fork l0DataPart8 l0DataPart15) (.fork l0DataPart22 l0DataPart28))
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*9+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (942539127094278960554174549497125850817833264815558932024594225)) (.leaf (2802000905712783818295285311986978182747791646927651685755776994225))) (.fork (.leaf (473864992649195936753561341351089919776058405188225)) (.leaf (2802000905712783818295285311986978182747791646927651685755776994225))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (73179373366389622795243057211806574559046902147649722225)) (.leaf (2802000905712783818295285311986978182747791646927651685755776994225))) (.fork (.leaf (45546274498714676835869545534140260600025)) (.leaf (2802000905712783818295285311986978182747791646927651685755776994225))))
def d0Part2 : Table Int := (.fork (.fork (.leaf (253848404819358728939987759088910813578732363268397234587825)) (.leaf (2802000905712783818295285311986978182747791646927651685755776994225))) (.fork (.leaf (193059372479020875110292284379877476122025081)) (.leaf (2802000905712783818295285311986978182747791646927651685755776994225))))
def d0Part3 : Table Int := (.fork (.fork (.leaf (8900685639532475124866819636030153586086646602988081)) (.leaf (2802000905712783818295285311986978182747791646927651685755776994225))) (.fork (.leaf (4534004122558580445124873974218188425)) (.leaf (2802000905712783818295285311986978182747791646927651685755776994225))))
def d0Tree : Table Int := (.fork (.fork d0Part0 d0Part1) (.fork d0Part2 d0Part3))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l0 d0 i k=
  76345669294636595804888138509267193916244494450060273493992132225*(8*coeff task 3 i k-(if i=k then (-81) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l0 d0 (-81) 8 76345669294636595804888138509267193916244494450060273493992132225
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (27)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (137984)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (22428277)) (.leaf (1))))
def l1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (72353768))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (13053)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart7 : Table Int := (.fork (.fork (.leaf (-128)) (.leaf (1))) (.fork (.leaf (46653669843)) (.leaf (1))))
def l1DataPart8 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart2 l1DataPart3)) (.fork (.fork l1DataPart4 l1DataPart5) (.fork l1DataPart6 l1DataPart7)))
def l1DataPart9 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (835721905)) (.leaf (1))))
def l1DataPart10 : Table Int := (.fork (.fork (.leaf (391)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8743672)) (.leaf (1))))
def l1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1458533084441))) (.fork (.leaf (-8688)) (.leaf (1))))
def l1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (11561200016))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart14 : Table Int := (.fork (.fork (.leaf (569231)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart15 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart9) (.fork l1DataPart10 l1DataPart11)) (.fork (.fork l1DataPart12 l1DataPart3) (.fork l1DataPart13 l1DataPart14)))
def l1DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-13384056)) (.leaf (1))))
def l1DataPart17 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (208848)) (.leaf (1))))
def l1DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (9657239816))) (.fork (.leaf (216)) (.leaf (1))))
def l1DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-358852432))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart21 : Table Int := (.fork (.fork (.leaf (8624)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart22 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart16) (.fork l1DataPart17 l1DataPart18)) (.fork (.fork l1DataPart19 l1DataPart3) (.fork l1DataPart20 l1DataPart21)))
def l1DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4553848))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart24 : Table Int := (.fork (.fork (.leaf (-304)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart25 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (113146904)) (.leaf (1))))
def l1DataPart26 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (261864)) (.leaf (1))))
def l1DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (548236819760))) (.fork (.leaf (-6256)) (.leaf (1))))
def l1DataPart28 : Table Int := (.fork (.fork (.fork l1DataPart23 l1DataPart24) (.fork l1DataPart6 l1DataPart25)) (.fork (.fork l1DataPart26 l1DataPart3) (.fork l1DataPart27 l1DataPart3)))
def l1DataTree : Table Int := (.fork (.fork l1DataPart8 l1DataPart15) (.fork l1DataPart22 l1DataPart28))
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*9+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (17900496897441474187913024114846095626965867077645)) (.leaf (-2887765369637086106428011963730828151306402368087515))) (.fork (.leaf (37856843188614938840918876514367956045)) (.leaf (-2887765369637086106428011963730828151306402368087515))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (94698206824884462396108027630191642831728605)) (.leaf (-2887765369637086106428011963730828151306402368087515))) (.fork (.leaf (12395991039496299544915886383701)) (.leaf (-2887765369637086106428011963730828151306402368087515))))
def d1Part2 : Table Int := (.fork (.fork (.leaf (-45781321988341366209496225357662648662316795595)) (.leaf (-2887765369637086106428011963730828151306402368087515))) (.fork (.leaf (-25785238577776024970118610205807859)) (.leaf (-2887765369637086106428011963730828151306402368087515))))
def d1Part3 : Table Int := (.fork (.fork (.leaf (65047404074145337827486975943694093166405)) (.leaf (-2887765369637086106428011963730828151306402368087515))) (.fork (.leaf (7102753688896414035215960205)) (.leaf (-2887765369637086106428011963730828151306402368087515))))
def d1Tree : Table Int := (.fork (.fork d1Part0 d1Part1) (.fork d1Part2 d1Part3))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l1 d1 i k=
  483313416230919803073651651100844581928078411096415*(8*coeff task 3 i k-(if i=k then (-27) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l1 d1 (-27) 8 483313416230919803073651651100844581928078411096415
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-19712)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (3105133)) (.leaf (1))))
def l2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (115609800))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (791)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart7 : Table Int := (.fork (.fork (.leaf (-128)) (.leaf (1))) (.fork (.leaf (22438192607)) (.leaf (1))))
def l2DataPart8 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart2 l2DataPart3)) (.fork (.fork l2DataPart4 l2DataPart5) (.fork l2DataPart6 l2DataPart7)))
def l2DataPart9 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (534628167)) (.leaf (1))))
def l2DataPart10 : Table Int := (.fork (.fork (.leaf (287)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-368872)) (.leaf (1))))
def l2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (180812949911))) (.fork (.leaf (528)) (.leaf (1))))
def l2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (11821662448))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart14 : Table Int := (.fork (.fork (.leaf (57655)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart15 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart9) (.fork l2DataPart10 l2DataPart11)) (.fork (.fork l2DataPart12 l2DataPart3) (.fork l2DataPart13 l2DataPart14)))
def l2DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-214888)) (.leaf (1))))
def l2DataPart17 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (12656)) (.leaf (1))))
def l2DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3264371640))) (.fork (.leaf (8)) (.leaf (1))))
def l2DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-248410640))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart21 : Table Int := (.fork (.fork (.leaf (-1232)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart22 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart16) (.fork l2DataPart17 l2DataPart18)) (.fork (.fork l2DataPart19 l2DataPart3) (.fork l2DataPart20 l2DataPart21)))
def l2DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (645736))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart24 : Table Int := (.fork (.fork (.leaf (112)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart25 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (-204225736)) (.leaf (1))))
def l2DataPart26 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-12360)) (.leaf (1))))
def l2DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (209195744752))) (.fork (.leaf (656)) (.leaf (1))))
def l2DataPart28 : Table Int := (.fork (.fork (.fork l2DataPart23 l2DataPart24) (.fork l2DataPart6 l2DataPart25)) (.fork (.fork l2DataPart26 l2DataPart3) (.fork l2DataPart27 l2DataPart3)))
def l2DataTree : Table Int := (.fork (.fork l2DataPart8 l2DataPart15) (.fork l2DataPart22 l2DataPart28))
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*9+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (12593509166878773874852750018355536027199567835)) (.leaf (-579329044804493559446310505482654234340530424965))) (.fork (.leaf (50246005752621722833108644826703235)) (.leaf (-579329044804493559446310505482654234340530424965))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (-388317016646997436861421171667711018075285)) (.leaf (-579329044804493559446310505482654234340530424965))) (.fork (.leaf (1049801176329024946893781715)) (.leaf (-579329044804493559446310505482654234340530424965))))
def d2Part2 : Table Int := (.fork (.fork (.leaf (-43879822881110710365340592398451345042507205)) (.leaf (-579329044804493559446310505482654234340530424965))) (.fork (.leaf (-1517206573343288739188345265197)) (.leaf (-579329044804493559446310505482654234340530424965))))
def d2Part3 : Table Int := (.fork (.fork (.leaf (276142532001160262099007337410045126027)) (.leaf (-579329044804493559446310505482654234340530424965))) (.fork (.leaf (3104054653671052103468355)) (.leaf (-579329044804493559446310505482654234340530424965))))
def d2Tree : Table Int := (.fork (.fork d2Part0 d2Part1) (.fork d2Part2 d2Part3))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l2 d2 i k=
  12593509166878773874852750018355536027199567835*(8*coeff task 3 i k-(if i=k then (-1) else 0)))
theorem t2r0 : ok2 0=true := by decide
theorem t2r1 : ok2 1=true := by decide
theorem t2r2 : ok2 2=true := by decide
theorem t2r3 : ok2 3=true := by decide
theorem t2r4 : ok2 4=true := by decide
theorem t2r5 : ok2 5=true := by decide
theorem t2r6 : ok2 6=true := by decide
theorem t2r7 : ok2 7=true := by decide
theorem t2r8 : ok2 8=true := by decide
theorem count2 : (Finset.univ.filter fun i => sym.eigenvalues i<((-1:ℝ)/8)).card=4 := by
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l2 d2 (-1) 8 12593509166878773874852750018355536027199567835
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (3)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-107264)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (11414573)) (.leaf (1))))
def l3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (68289832))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (7557)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart7 : Table Int := (.fork (.fork (.leaf (-128)) (.leaf (1))) (.fork (.leaf (16488835947)) (.leaf (1))))
def l3DataPart8 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart2 l3DataPart3)) (.fork (.fork l3DataPart4 l3DataPart5) (.fork l3DataPart6 l3DataPart7)))
def l3DataPart9 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (495853775)) (.leaf (1))))
def l3DataPart10 : Table Int := (.fork (.fork (.leaf (151)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-2668808)) (.leaf (1))))
def l3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (23515054039))) (.fork (.leaf (1008)) (.leaf (1))))
def l3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (9865535344))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart14 : Table Int := (.fork (.fork (.leaf (404689)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart15 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart9) (.fork l3DataPart10 l3DataPart11)) (.fork (.fork l3DataPart12 l3DataPart3) (.fork l3DataPart13 l3DataPart14)))
def l3DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-2878344)) (.leaf (1))))
def l3DataPart17 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (120912)) (.leaf (1))))
def l3DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4171940344))) (.fork (.leaf (-24)) (.leaf (1))))
def l3DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-182633168))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart21 : Table Int := (.fork (.fork (.leaf (-6704)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart22 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart16) (.fork l3DataPart17 l3DataPart18)) (.fork (.fork l3DataPart19 l3DataPart3) (.fork l3DataPart20 l3DataPart21)))
def l3DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3237512))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart24 : Table Int := (.fork (.fork (.leaf (176)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart25 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-120742184)) (.leaf (1))))
def l3DataPart26 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-35544)) (.leaf (1))))
def l3DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (144482277040))) (.fork (.leaf (2416)) (.leaf (1))))
def l3DataPart28 : Table Int := (.fork (.fork (.fork l3DataPart23 l3DataPart24) (.fork l3DataPart6 l3DataPart25)) (.fork (.fork l3DataPart26 l3DataPart3) (.fork l3DataPart27 l3DataPart3)))
def l3DataTree : Table Int := (.fork (.fork l3DataPart8 l3DataPart15) (.fork l3DataPart22 l3DataPart28))
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*9+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (-112604185081294902295158929283411869778794759325)) (.leaf (-32041361735348484824436895846315195235482312762725))) (.fork (.leaf (73129855774675592935087447947120675)) (.leaf (-32041361735348484824436895846315195235482312762725))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (-296039333072082378677439353058245729222925)) (.leaf (-32041361735348484824436895846315195235482312762725))) (.fork (.leaf (41317322082844008414042643627)) (.leaf (-32041361735348484824436895846315195235482312762725))))
def d3Part2 : Table Int := (.fork (.fork (.leaf (745723080008575511888469730353720991912548075)) (.leaf (-32041361735348484824436895846315195235482312762725))) (.fork (.leaf (-59684628202331808463710101273853)) (.leaf (-32041361735348484824436895846315195235482312762725))))
def d3Part3 : Table Int := (.fork (.fork (.leaf (110459981106193741812338220984002790075)) (.leaf (-32041361735348484824436895846315195235482312762725))) (.fork (.leaf (871244016436898153293451075)) (.leaf (-32041361735348484824436895846315195235482312762725))))
def d3Tree : Table Int := (.fork (.fork d3Part0 d3Part1) (.fork d3Part2 d3Part3))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l3 d3 i k=
  337812555243884706885476787850235609336384277975*(8*coeff task 3 i k-(if i=k then (3) else 0)))
theorem t3r0 : ok3 0=true := by decide
theorem t3r1 : ok3 1=true := by decide
theorem t3r2 : ok3 2=true := by decide
theorem t3r3 : ok3 3=true := by decide
theorem t3r4 : ok3 4=true := by decide
theorem t3r5 : ok3 5=true := by decide
theorem t3r6 : ok3 6=true := by decide
theorem t3r7 : ok3 7=true := by decide
theorem t3r8 : ok3 8=true := by decide
theorem count3 : (Finset.univ.filter fun i => sym.eigenvalues i<((3:ℝ)/8)).card=4 := by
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l3 d3 (3) 8 337812555243884706885476787850235609336384277975
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (33)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-384256)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (5218177)) (.leaf (1))))
def l4DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (50410568))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (45633)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart7 : Table Int := (.fork (.fork (.leaf (128)) (.leaf (1))) (.fork (.leaf (6707961537)) (.leaf (1))))
def l4DataPart8 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart2 l4DataPart3)) (.fork (.fork l4DataPart4 l4DataPart5) (.fork l4DataPart6 l4DataPart7)))
def l4DataPart9 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (375761545)) (.leaf (1))))
def l4DataPart10 : Table Int := (.fork (.fork (.leaf (1889)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1902712)) (.leaf (1))))
def l4DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (168024441881))) (.fork (.leaf (35472)) (.leaf (1))))
def l4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8196762896))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart14 : Table Int := (.fork (.fork (.leaf (360191)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart15 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart9) (.fork l4DataPart10 l4DataPart11)) (.fork (.fork l4DataPart12 l4DataPart3) (.fork l4DataPart13 l4DataPart14)))
def l4DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1083144)) (.leaf (1))))
def l4DataPart17 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (730128)) (.leaf (1))))
def l4DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2783191496))) (.fork (.leaf (264)) (.leaf (1))))
def l4DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-83490832))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart21 : Table Int := (.fork (.fork (.leaf (-24016)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart22 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart16) (.fork l4DataPart17 l4DataPart18)) (.fork (.fork l4DataPart19 l4DataPart3) (.fork l4DataPart20 l4DataPart21)))
def l4DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2881528))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart24 : Table Int := (.fork (.fork (.leaf (-656)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart25 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-136536136)) (.leaf (1))))
def l4DataPart26 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-61176)) (.leaf (1))))
def l4DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-153640602640))) (.fork (.leaf (30224)) (.leaf (1))))
def l4DataPart28 : Table Int := (.fork (.fork (.fork l4DataPart23 l4DataPart24) (.fork l4DataPart6 l4DataPart25)) (.fork (.fork l4DataPart26 l4DataPart3) (.fork l4DataPart27 l4DataPart3)))
def l4DataTree : Table Int := (.fork (.fork l4DataPart8 l4DataPart15) (.fork l4DataPart22 l4DataPart28))
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*9+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (-7624221251729368806804879080302859759609593588615)) (.leaf (-3483710252315778083830987116550993879610990185625895))) (.fork (.leaf (133862141193560773380239353170751420185)) (.leaf (-3483710252315778083830987116550993879610990185625895))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-2918760442930658129112759321883690763190535)) (.leaf (-3483710252315778083830987116550993879610990185625895))) (.fork (.leaf (-99817464538535998757069916171823)) (.leaf (-3483710252315778083830987116550993879610990185625895))))
def d4Part2 : Table Int := (.fork (.fork (.leaf (-4036115008856203709266743822288438199899202535)) (.leaf (-3483710252315778083830987116550993879610990185625895))) (.fork (.leaf (-128315255087238499949753487568628463)) (.leaf (-3483710252315778083830987116550993879610990185625895))))
def d4Part3 : Table Int := (.fork (.fork (.leaf (15307263303902688312295427589912829170265)) (.leaf (-3483710252315778083830987116550993879610990185625895))) (.fork (.leaf (-223226836959512072233256444735)) (.leaf (-3483710252315778083830987116550993879610990185625895))))
def d4Tree : Table Int := (.fork (.fork d4Part0 d4Part1) (.fork d4Part2 d4Part3))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l4 d4 i k=
  251599301307069170624561009649994372067116588424295*(8*coeff task 3 i k-(if i=k then (33) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l4 d4 (33) 8 251599301307069170624561009649994372067116588424295
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (99)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (3087616)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (983698007)) (.leaf (1))))
def l5DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (42699594200))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (1220763)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart7 : Table Int := (.fork (.fork (.leaf (128)) (.leaf (1))) (.fork (.leaf (35948677540107)) (.leaf (1))))
def l5DataPart8 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart2 l5DataPart3)) (.fork (.fork l5DataPart4 l5DataPart5) (.fork l5DataPart6 l5DataPart7)))
def l5DataPart9 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (667816738033)) (.leaf (1))))
def l5DataPart10 : Table Int := (.fork (.fork (.leaf (12713)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (103870312)) (.leaf (1))))
def l5DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3185348002357289))) (.fork (.leaf (217104)) (.leaf (1))))
def l5DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-11309429009552))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart14 : Table Int := (.fork (.fork (.leaf (78056785)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart15 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart9) (.fork l5DataPart10 l5DataPart11)) (.fork (.fork l5DataPart12 l5DataPart3) (.fork l5DataPart13 l5DataPart14)))
def l5DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (83791848)) (.leaf (1))))
def l5DataPart17 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-19532208)) (.leaf (1))))
def l5DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4439634557960))) (.fork (.leaf (792)) (.leaf (1))))
def l5DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-78695840560))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart21 : Table Int := (.fork (.fork (.leaf (-192976)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart22 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart16) (.fork l5DataPart17 l5DataPart18)) (.fork (.fork l5DataPart19 l5DataPart3) (.fork l5DataPart20 l5DataPart21)))
def l5DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-124890856))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart24 : Table Int := (.fork (.fork (.leaf (-1712)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart25 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-39022575064)) (.leaf (1))))
def l5DataPart26 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-6568920)) (.leaf (1))))
def l5DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-613587325055152))) (.fork (.leaf (203408)) (.leaf (1))))
def l5DataPart28 : Table Int := (.fork (.fork (.fork l5DataPart23 l5DataPart24) (.fork l5DataPart6 l5DataPart25)) (.fork (.fork l5DataPart26 l5DataPart3) (.fork l5DataPart27 l5DataPart3)))
def l5DataTree : Table Int := (.fork (.fork l5DataPart8 l5DataPart15) (.fork l5DataPart22 l5DataPart28))
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*9+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-10125266229393971047044857282261303068912634191801973170463078887655)) (.leaf (-120788339298792991446438114066135690709560726504016670576766096615504255))) (.fork (.leaf (-65273845474568287063175586052654861039571083052024655)) (.leaf (-120788339298792991446438114066135690709560726504016670576766096615504255))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-64589547350749746384124014446641060013052602312204463267255)) (.leaf (-120788339298792991446438114066135690709560726504016670576766096615504255))) (.fork (.leaf (-41754321168702334180963815386610269806260495)) (.leaf (-120788339298792991446438114066135690709560726504016670576766096615504255))))
def d5Part2 : Table Int := (.fork (.fork (.leaf (-796449793864073865102246305534594750956708423802562193853777935)) (.leaf (-120788339298792991446438114066135690709560726504016670576766096615504255))) (.fork (.leaf (-305177527435967218358273924102543424419893961799)) (.leaf (-120788339298792991446438114066135690709560726504016670576766096615504255))))
def d5Part3 : Table Int := (.fork (.fork (.leaf (-10519609736297511174478536307383756529889589139432982559)) (.leaf (-120788339298792991446438114066135690709560726504016670576766096615504255))) (.fork (.leaf (-8753905237678755533292380601169110123015)) (.leaf (-120788339298792991446438114066135690709560726504016670576766096615504255))))
def d5Tree : Table Int := (.fork (.fork d5Part0 d5Part1) (.fork d5Part2 d5Part3))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l5 d5 i k=
  1002401356710003133657440870943869003822350784988395343875844809877845*(8*coeff task 3 i k-(if i=k then (99) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l5 d5 (99) 8 1002401356710003133657440870943869003822350784988395343875844809877845
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts14
