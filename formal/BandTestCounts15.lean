import IntegerLDL

namespace SpectralMenus.BandTestCounts15
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (4))) (.fork (.leaf (0)) (.leaf (2))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (2))) (.leaf (2)))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (-5)) (.leaf (2))) (.fork (.leaf (4)) (.leaf (2))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (2))) (.fork (.leaf (-3)) (.leaf (2))))
def taskDataPart4 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (2))))
def taskDataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (-2)) (.leaf (2))))
def taskDataPart7 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (2))) (.fork (.leaf (0)) (.leaf (2))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1)) (.leaf (2))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (2))) (.leaf (2)))
def taskDataPart11 : Table Int := (.fork (.leaf (2)) (.fork (.leaf (1)) (.leaf (2))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (-1)) (.leaf (2))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (2))))
def taskDataPart14 : Table Int := (.fork (.leaf (2)) (.fork (.leaf (-2)) (.leaf (2))))
def taskDataPart15 : Table Int := (.fork (.fork (.fork taskDataPart9 taskDataPart10) (.fork taskDataPart10 taskDataPart11)) (.fork (.fork taskDataPart6 taskDataPart12) (.fork taskDataPart13 taskDataPart14)))
def taskDataTree : Table Int := (.fork taskDataPart8 taskDataPart15)
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*4+j)
noncomputable def H := matrix 9 3 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (73)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-3421072)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (684206729)) (.leaf (1))))
def l0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1555624192))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (182065)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart7 : Table Int := (.fork (.fork (.leaf (-1296)) (.leaf (1))) (.fork (.leaf (6682915615769)) (.leaf (1))))
def l0DataPart8 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart2 l0DataPart3)) (.fork (.fork l0DataPart4 l0DataPart5) (.fork l0DataPart6 l0DataPart7)))
def l0DataPart9 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (71183292985)) (.leaf (1))))
def l0DataPart10 : Table Int := (.fork (.fork (.leaf (2929)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (54999944)) (.leaf (1))))
def l0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (350192011229777))) (.fork (.leaf (10368)) (.leaf (1))))
def l0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-136034318592))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart14 : Table Int := (.fork (.fork (.leaf (9845241)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart15 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart9) (.fork l0DataPart10 l0DataPart11)) (.fork (.fork l0DataPart12 l0DataPart3) (.fork l0DataPart13 l0DataPart14)))
def l0DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (97226512)) (.leaf (1))))
def l0DataPart17 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1456520)) (.leaf (1))))
def l0DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (641688801864))) (.fork (.leaf (-1168)) (.leaf (1))))
def l0DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (10947307664))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart21 : Table Int := (.fork (.fork (.leaf (63504)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart22 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart16) (.fork l0DataPart17 l0DataPart18)) (.fork (.fork l0DataPart19 l0DataPart3) (.fork l0DataPart20 l0DataPart21)))
def l0DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-157523856))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart24 : Table Int := (.fork (.fork (.leaf (648)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart25 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (8502144912)) (.leaf (1))))
def l0DataPart26 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-2970248)) (.leaf (1))))
def l0DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (52352867948744))) (.fork (.leaf (23432)) (.leaf (1))))
def l0DataPart28 : Table Int := (.fork (.fork (.fork l0DataPart23 l0DataPart24) (.fork l0DataPart6 l0DataPart25)) (.fork (.fork l0DataPart26 l0DataPart3) (.fork l0DataPart27 l0DataPart3)))
def l0DataTree : Table Int := (.fork (.fork l0DataPart8 l0DataPart15) (.fork l0DataPart22 l0DataPart28))
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*9+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (589581400406797520244985662901450516719948720113899181090055)) (.leaf (4705472666676941742686634087865480051912599207252467076031250895))) (.fork (.leaf (6389295020310169298239515287786463659923939135)) (.leaf (4705472666676941742686634087865480051912599207252467076031250895))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (80708782744914118578178890900884528754796248737518239)) (.leaf (4705472666676941742686634087865480051912599207252467076031250895))) (.fork (.leaf (90473748052548788618424650891275395471)) (.leaf (4705472666676941742686634087865480051912599207252467076031250895))))
def d0Part2 : Table Int := (.fork (.fork (.leaf (201291020965106698615563558518760845585506562005428194295)) (.leaf (4705472666676941742686634087865480051912599207252467076031250895))) (.fork (.leaf (883692600570036855425042735278034022658431)) (.leaf (4705472666676941742686634087865480051912599207252467076031250895))))
def d0Part3 : Table Int := (.fork (.fork (.leaf (24011197355133658314254163148336418044291471641191)) (.leaf (4705472666676941742686634087865480051912599207252467076031250895))) (.fork (.leaf (18390537501010927005020590030271655)) (.leaf (4705472666676941742686634087865480051912599207252467076031250895))))
def d0Tree : Table Int := (.fork (.fork d0Part0 d0Part1) (.fork d0Part2 d0Part3))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l0 d0 i k=
  43039442229696218977883953391805887720556256568314640219574015*(8*coeff task 3 i k-(if i=k then (-81) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l0 d0 (-81) 8 43039442229696218977883953391805887720556256568314640219574015
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (19)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-94544)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (3916189)) (.leaf (1))))
def l1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-86114048))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (4829)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart7 : Table Int := (.fork (.fork (.leaf (432)) (.leaf (1))) (.fork (.leaf (327283163)) (.leaf (1))))
def l1DataPart8 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart2 l1DataPart3)) (.fork (.fork l1DataPart4 l1DataPart5) (.fork l1DataPart6 l1DataPart7)))
def l1DataPart9 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (5649553)) (.leaf (1))))
def l1DataPart10 : Table Int := (.fork (.fork (.leaf (311)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2055160)) (.leaf (1))))
def l1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (77773150289))) (.fork (.leaf (-3456)) (.leaf (1))))
def l1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-363909888))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart14 : Table Int := (.fork (.fork (.leaf (164199)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart15 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart9) (.fork l1DataPart10 l1DataPart11)) (.fork (.fork l1DataPart12 l1DataPart3) (.fork l1DataPart13 l1DataPart14)))
def l1DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (5382128)) (.leaf (1))))
def l1DataPart17 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-38632)) (.leaf (1))))
def l1DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-407498232))) (.fork (.leaf (304)) (.leaf (1))))
def l1DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-62659024))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart21 : Table Int := (.fork (.fork (.leaf (2160)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart22 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart16) (.fork l1DataPart17 l1DataPart18)) (.fork (.fork l1DataPart19 l1DataPart3) (.fork l1DataPart20 l1DataPart21)))
def l1DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2627184))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart24 : Table Int := (.fork (.fork (.leaf (-216)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart25 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (22744368)) (.leaf (1))))
def l1DataPart26 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (92696)) (.leaf (1))))
def l1DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (56188204760))) (.fork (.leaf (2488)) (.leaf (1))))
def l1DataPart28 : Table Int := (.fork (.fork (.fork l1DataPart23 l1DataPart24) (.fork l1DataPart6 l1DataPart25)) (.fork (.fork l1DataPart26 l1DataPart3) (.fork l1DataPart27 l1DataPart3)))
def l1DataTree : Table Int := (.fork (.fork l1DataPart8 l1DataPart15) (.fork l1DataPart22 l1DataPart28))
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*9+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (2834151796981855105170344118482059516360611)) (.leaf (2197035876418844803428483646122556460049090819))) (.fork (.leaf (83741851201215091471228770147019)) (.leaf (2197035876418844803428483646122556460049090819))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (35855774991963243905048836278645516411)) (.leaf (2197035876418844803428483646122556460049090819))) (.fork (.leaf (29123190922819540296301546731)) (.leaf (2197035876418844803428483646122556460049090819))))
def d1Part2 : Table Int := (.fork (.fork (.leaf (-9113028286115289727235833178398905197301)) (.leaf (2197035876418844803428483646122556460049090819))) (.fork (.leaf (-2433878968015401714876255312477)) (.leaf (2197035876418844803428483646122556460049090819))))
def d1Part3 : Table Int := (.fork (.fork (.leaf (67912386935977495931584163622547979)) (.leaf (2197035876418844803428483646122556460049090819))) (.fork (.leaf (2115550289993318626434987)) (.leaf (2197035876418844803428483646122556460049090819))))
def d1Tree : Table Int := (.fork (.fork d1Part0 d1Part1) (.fork d1Part2 d1Part3))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l1 d1 i k=
  53848884142655246998236538251159130810851609*(8*coeff task 3 i k-(if i=k then (-27) else 0)))
theorem t1r0 : ok1 0=true := by decide
theorem t1r1 : ok1 1=true := by decide
theorem t1r2 : ok1 2=true := by decide
theorem t1r3 : ok1 3=true := by decide
theorem t1r4 : ok1 4=true := by decide
theorem t1r5 : ok1 5=true := by decide
theorem t1r6 : ok1 6=true := by decide
theorem t1r7 : ok1 7=true := by decide
theorem t1r8 : ok1 8=true := by decide
theorem count1 : (Finset.univ.filter fun i => sym.eigenvalues i<((-27:ℝ)/8)).card=2 := by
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l1 d1 (-27) 8 53848884142655246998236538251159130810851609
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (7)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-23408)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (250631)) (.leaf (1))))
def l2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6508288))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (1215)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart7 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (35952151)) (.leaf (1))))
def l2DataPart8 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart2 l2DataPart3)) (.fork (.fork l2DataPart4 l2DataPart5) (.fork l2DataPart6 l2DataPart7)))
def l2DataPart9 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (3567655)) (.leaf (1))))
def l2DataPart10 : Table Int := (.fork (.fork (.leaf (209)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (206456)) (.leaf (1))))
def l2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4996175057))) (.fork (.leaf (-128)) (.leaf (1))))
def l2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8034048))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart14 : Table Int := (.fork (.fork (.leaf (37319)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart15 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart9) (.fork l2DataPart10 l2DataPart11)) (.fork (.fork l2DataPart12 l2DataPart3) (.fork l2DataPart13 l2DataPart14)))
def l2DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (406768)) (.leaf (1))))
def l2DataPart17 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-9720)) (.leaf (1))))
def l2DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (62523576))) (.fork (.leaf (112)) (.leaf (1))))
def l2DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4010096))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart21 : Table Int := (.fork (.fork (.leaf (496)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart22 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart16) (.fork l2DataPart17 l2DataPart18)) (.fork (.fork l2DataPart19 l2DataPart3) (.fork l2DataPart20 l2DataPart21)))
def l2DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-597104))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart24 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart25 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (502128)) (.leaf (1))))
def l2DataPart26 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-11512)) (.leaf (1))))
def l2DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (620955464))) (.fork (.leaf (-1672)) (.leaf (1))))
def l2DataPart28 : Table Int := (.fork (.fork (.fork l2DataPart23 l2DataPart24) (.fork l2DataPart6 l2DataPart25)) (.fork (.fork l2DataPart26 l2DataPart3) (.fork l2DataPart27 l2DataPart3)))
def l2DataTree : Table Int := (.fork (.fork l2DataPart8 l2DataPart15) (.fork l2DataPart22 l2DataPart28))
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*9+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (-1890761911115428453998808105252700355)) (.leaf (220489799868889052405599553145980897205))) (.fork (.leaf (1415044508242989402857443365)) (.leaf (220489799868889052405599553145980897205))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (-52120949761978455817400739310331)) (.leaf (220489799868889052405599553145980897205))) (.fork (.leaf (103187515382431154874837)) (.leaf (220489799868889052405599553145980897205))))
def d2Part2 : Table Int := (.fork (.fork (.leaf (-9046707708686260545448842608864595)) (.leaf (220489799868889052405599553145980897205))) (.fork (.leaf (14801892560553114447791877)) (.leaf (220489799868889052405599553145980897205))))
def d2Part3 : Table Int := (.fork (.fork (.leaf (291896312876912491380711018941)) (.leaf (220489799868889052405599553145980897205))) (.fork (.leaf (-73683858349983236355)) (.leaf (220489799868889052405599553145980897205))))
def d2Tree : Table Int := (.fork (.fork d2Part0 d2Part1) (.fork d2Part2 d2Part3))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l2 d2 i k=
  13235333377807999177991656736768902485*(8*coeff task 3 i k-(if i=k then (-1) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l2 d2 (-1) 8 13235333377807999177991656736768902485
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (11)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-71984)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (77179)) (.leaf (1))))
def l3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-11157248))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (5339)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart7 : Table Int := (.fork (.fork (.leaf (48)) (.leaf (1))) (.fork (.leaf (25638173)) (.leaf (1))))
def l3DataPart8 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart2 l3DataPart3)) (.fork (.fork l3DataPart4 l3DataPart5) (.fork l3DataPart6 l3DataPart7)))
def l3DataPart9 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (4849873)) (.leaf (1))))
def l3DataPart10 : Table Int := (.fork (.fork (.leaf (409)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (327160)) (.leaf (1))))
def l3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1343301809))) (.fork (.leaf (384)) (.leaf (1))))
def l3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-38270208))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart14 : Table Int := (.fork (.fork (.leaf (75159)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart15 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart9) (.fork l3DataPart10 l3DataPart11)) (.fork (.fork l3DataPart12 l3DataPart3) (.fork l3DataPart13 l3DataPart14)))
def l3DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (697328)) (.leaf (1))))
def l3DataPart17 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-42712)) (.leaf (1))))
def l3DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (21955848))) (.fork (.leaf (176)) (.leaf (1))))
def l3DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1234864))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart21 : Table Int := (.fork (.fork (.leaf (-1680)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart22 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart16) (.fork l3DataPart17 l3DataPart18)) (.fork (.fork l3DataPart19 l3DataPart3) (.fork l3DataPart20 l3DataPart21)))
def l3DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1202544))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart24 : Table Int := (.fork (.fork (.leaf (-24)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart25 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (2391888)) (.leaf (1))))
def l3DataPart26 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-34264)) (.leaf (1))))
def l3DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1322057960))) (.fork (.leaf (-3272)) (.leaf (1))))
def l3DataPart28 : Table Int := (.fork (.fork (.fork l3DataPart23 l3DataPart24) (.fork l3DataPart6 l3DataPart25)) (.fork (.fork l3DataPart26 l3DataPart3) (.fork l3DataPart27 l3DataPart3)))
def l3DataTree : Table Int := (.fork (.fork l3DataPart8 l3DataPart15) (.fork l3DataPart22 l3DataPart28))
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*9+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (-27476643788685425406213689730803039223)) (.leaf (-8902721059893952806361196220292612976247))) (.fork (.leaf (52104619455201601776823361873)) (.leaf (-8902721059893952806361196220292612976247))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (-138411807415901020569839496805503)) (.leaf (-8902721059893952806361196220292612976247))) (.fork (.leaf (2430742356303287631790257)) (.leaf (-8902721059893952806361196220292612976247))))
def d3Part2 : Table Int := (.fork (.fork (.leaf (-67180058163045049892943006676780047)) (.leaf (-8902721059893952806361196220292612976247))) (.fork (.leaf (-807470854109684354197371159)) (.leaf (-8902721059893952806361196220292612976247))))
def d3Part3 : Table Int := (.fork (.fork (.leaf (753208920197228773840316584753)) (.leaf (-8902721059893952806361196220292612976247))) (.fork (.leaf (8775981424879994706129)) (.leaf (-8902721059893952806361196220292612976247))))
def d3Tree : Table Int := (.fork (.fork d3Part0 d3Part1) (.fork d3Part2 d3Part3))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l3 d3 i k=
  302243081675539679468350587038833431453*(8*coeff task 3 i k-(if i=k then (3) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l3 d3 (3) 8 302243081675539679468350587038833431453
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (41)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1921424)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (114825769)) (.leaf (1))))
def l4DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1189073152))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (137249)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart7 : Table Int := (.fork (.fork (.leaf (528)) (.leaf (1))) (.fork (.leaf (14644979969)) (.leaf (1))))
def l4DataPart8 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart2 l4DataPart3)) (.fork (.fork l4DataPart4 l4DataPart5) (.fork l4DataPart6 l4DataPart7)))
def l4DataPart9 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (2168630807)) (.leaf (1))))
def l4DataPart10 : Table Int := (.fork (.fork (.leaf (2929)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-38408840)) (.leaf (1))))
def l4DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4882847544271))) (.fork (.leaf (4224)) (.leaf (1))))
def l4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6806781696))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart14 : Table Int := (.fork (.fork (.leaf (4049481)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart15 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart9) (.fork l4DataPart10 l4DataPart11)) (.fork (.fork l4DataPart12 l4DataPart3) (.fork l4DataPart13 l4DataPart14)))
def l4DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-74317072)) (.leaf (1))))
def l4DataPart17 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1097992)) (.leaf (1))))
def l4DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5225836296))) (.fork (.leaf (656)) (.leaf (1))))
def l4DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1837212304))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart21 : Table Int := (.fork (.fork (.leaf (-34320)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart22 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart16) (.fork l4DataPart17 l4DataPart18)) (.fork (.fork l4DataPart19 l4DataPart3) (.fork l4DataPart20 l4DataPart21)))
def l4DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (64791696))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart24 : Table Int := (.fork (.fork (.leaf (-264)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart25 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (2977966992)) (.leaf (1))))
def l4DataPart26 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (751624)) (.leaf (1))))
def l4DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-915744866360))) (.fork (.leaf (-23432)) (.leaf (1))))
def l4DataPart28 : Table Int := (.fork (.fork (.fork l4DataPart23 l4DataPart24) (.fork l4DataPart6 l4DataPart25)) (.fork (.fork l4DataPart26 l4DataPart3) (.fork l4DataPart27 l4DataPart3)))
def l4DataTree : Table Int := (.fork (.fork l4DataPart8 l4DataPart15) (.fork l4DataPart22 l4DataPart28))
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*9+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (-4141110491666475480367685533089979916507320073699302431)) (.leaf (-452922463116322488291405498062380670390465434152557080119))) (.fork (.leaf (-365142131867337611559325362774631536160039)) (.leaf (-452922463116322488291405498062380670390465434152557080119))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-422349626579209463556990525078807135983675385351)) (.leaf (-452922463116322488291405498062380670390465434152557080119))) (.fork (.leaf (-37421768701163417742478159209820393959)) (.leaf (-452922463116322488291405498062380670390465434152557080119))))
def d4Part2 : Table Int := (.fork (.fork (.leaf (-1413830826789510235700814453086370746503011291805839)) (.leaf (-452922463116322488291405498062380670390465434152557080119))) (.fork (.leaf (681829346204744834926099262673610855737)) (.leaf (-452922463116322488291405498062380670390465434152557080119))))
def d4Part3 : Table Int := (.fork (.fork (.leaf (-305486568834501141938541074265029543612177759)) (.leaf (-452922463116322488291405498062380670390465434152557080119))) (.fork (.leaf (-339188163455591562283622414777247)) (.leaf (-452922463116322488291405498062380670390465434152557080119))))
def d4Tree : Table Int := (.fork (.fork d4Part0 d4Part1) (.fork d4Part2 d4Part3))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l4 d4 i k=
  169785530158325494695075106856689176576800123021671399671*(8*coeff task 3 i k-(if i=k then (33) else 0)))
theorem t4r0 : ok4 0=true := by decide
theorem t4r1 : ok4 1=true := by decide
theorem t4r2 : ok4 2=true := by decide
theorem t4r3 : ok4 3=true := by decide
theorem t4r4 : ok4 4=true := by decide
theorem t4r5 : ok4 5=true := by decide
theorem t4r6 : ok4 6=true := by decide
theorem t4r7 : ok4 7=true := by decide
theorem t4r8 : ok4 8=true := by decide
theorem count4 : (Finset.univ.filter fun i => sym.eigenvalues i<((33:ℝ)/8)).card=8 := by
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l4 d4 (33) 8 169785530158325494695075106856689176576800123021671399671
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (107)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (25353008)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (16545450331)) (.leaf (1))))
def l5DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (46212858112))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (1688315)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart7 : Table Int := (.fork (.fork (.leaf (1584)) (.leaf (1))) (.fork (.leaf (76966964626051)) (.leaf (1))))
def l5DataPart8 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart2 l5DataPart3)) (.fork (.fork l5DataPart4 l5DataPart5) (.fork l5DataPart6 l5DataPart7)))
def l5DataPart9 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (1013649062545)) (.leaf (1))))
def l5DataPart10 : Table Int := (.fork (.fork (.leaf (14809)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1454593544)) (.leaf (1))))
def l5DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (9220038869108657))) (.fork (.leaf (12672)) (.leaf (1))))
def l5DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4942612654848))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart14 : Table Int := (.fork (.fork (.leaf (171029481)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart15 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart9) (.fork l5DataPart10 l5DataPart11)) (.fork (.fork l5DataPart12 l5DataPart3) (.fork l5DataPart13 l5DataPart14)))
def l5DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-2888303632)) (.leaf (1))))
def l5DataPart17 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (13506520)) (.leaf (1))))
def l5DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5820531663624))) (.fork (.leaf (1712)) (.leaf (1))))
def l5DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-264727205296))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart21 : Table Int := (.fork (.fork (.leaf (-207504)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart22 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart16) (.fork l5DataPart17 l5DataPart18)) (.fork (.fork l5DataPart19 l5DataPart3) (.fork l5DataPart20 l5DataPart21)))
def l5DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2736471696))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart24 : Table Int := (.fork (.fork (.leaf (-792)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart25 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (-308913290928)) (.leaf (1))))
def l5DataPart26 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (10794712)) (.leaf (1))))
def l5DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-587973464538136))) (.fork (.leaf (-118472)) (.leaf (1))))
def l5DataPart28 : Table Int := (.fork (.fork (.fork l5DataPart23 l5DataPart24) (.fork l5DataPart6 l5DataPart25)) (.fork (.fork l5DataPart26 l5DataPart3) (.fork l5DataPart27 l5DataPart3)))
def l5DataTree : Table Int := (.fork (.fork l5DataPart8 l5DataPart15) (.fork l5DataPart22 l5DataPart28))
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*9+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-1454070528999532446020986116821616405788489446009834719236772220144665)) (.leaf (-9649587319466097507154584467485534832256831841440369446834144946539629785))) (.fork (.leaf (-54981891938821480617137234919503823300438594790747105)) (.leaf (-9649587319466097507154584467485534832256831841440369446834144946539629785))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-6222860105378561987892062804654128552766239541073505453346193)) (.leaf (-9649587319466097507154584467485534832256831841440369446834144946539629785))) (.fork (.leaf (-1994239285723761169229120065680789021427759809)) (.leaf (-9649587319466097507154584467485534832256831841440369446834144946539629785))))
def d5Part2 : Table Int := (.fork (.fork (.leaf (-98188299615067354042878392654576028481902184212967433266039045185)) (.leaf (-9649587319466097507154584467485534832256831841440369446834144946539629785))) (.fork (.leaf (-9276903407856958313170617538025038016920765640889)) (.leaf (-9649587319466097507154584467485534832256831841440369446834144946539629785))))
def d5Part3 : Table Int := (.fork (.fork (.leaf (-538821346832895578269886453518051602681968270509793234177)) (.leaf (-9649587319466097507154584467485534832256831841440369446834144946539629785))) (.fork (.leaf (-219246232164715863647651301815376085621665)) (.leaf (-9649587319466097507154584467485534832256831841440369446834144946539629785))))
def d5Tree : Table Int := (.fork (.fork d5Part0 d5Part1) (.fork d5Part2 d5Part3))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l5 d5 i k=
  155585546602949971724245514499912955419368370723052314958334627555479155*(8*coeff task 3 i k-(if i=k then (99) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l5 d5 (99) 8 155585546602949971724245514499912955419368370723052314958334627555479155
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts15
