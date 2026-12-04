import IntegerLDL

namespace SpectralMenus.BandTestCounts13
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (-5))) (.fork (.leaf (-5)) (.leaf (1))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (-3)) (.leaf (1))) (.fork (.leaf (4)) (.leaf (1))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (3)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (2)) (.leaf (1))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.leaf (1)))
def taskDataPart7 : Table Int := (.fork (.fork (.leaf (2)) (.leaf (1))) (.leaf (1)))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (1))) (.fork (.leaf (-1)) (.leaf (1))))
def taskDataPart11 : Table Int := (.fork (.leaf (1)) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (2)) (.leaf (1))) (.fork (.leaf (-2)) (.leaf (1))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2)) (.leaf (1))))
def taskDataPart14 : Table Int := (.fork (.fork (.leaf (2)) (.leaf (1))) (.fork (.leaf (2)) (.leaf (1))))
def taskDataPart15 : Table Int := (.fork (.fork (.fork taskDataPart9 taskDataPart10) (.fork taskDataPart11 taskDataPart12)) (.fork (.fork taskDataPart13 taskDataPart6) (.fork taskDataPart3 taskDataPart14)))
def taskDataTree : Table Int := (.fork taskDataPart8 taskDataPart15)
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*4+j)
noncomputable def H := matrix 9 3 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (89)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (4012488)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (1078949233)) (.leaf (1))))
def l0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8061627272))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (501561)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart7 : Table Int := (.fork (.fork (.leaf (1296)) (.leaf (1))) (.fork (.leaf (9588714691697)) (.leaf (1))))
def l0DataPart8 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart2 l0DataPart3)) (.fork (.fork l0DataPart4 l0DataPart5) (.fork l0DataPart6 l0DataPart7)))
def l0DataPart9 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (86357483649)) (.leaf (1))))
def l0DataPart10 : Table Int := (.fork (.fork (.leaf (9281)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (35622912)) (.leaf (1))))
def l0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (669996101293441))) (.fork (.leaf (170256)) (.leaf (1))))
def l0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1459071723088))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart14 : Table Int := (.fork (.fork (.leaf (34608649)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart15 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart9) (.fork l0DataPart10 l0DataPart11)) (.fork (.fork l0DataPart12 l0DataPart3) (.fork l0DataPart13 l0DataPart14)))
def l0DataPart16 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1355094780368))) (.fork (.leaf (1424)) (.leaf (1))))
def l0DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8631593864))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart19 : Table Int := (.fork (.fork (.leaf (181648)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart20 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart11) (.fork l0DataPart16 l0DataPart1)) (.fork (.fork l0DataPart17 l0DataPart3) (.fork l0DataPart18 l0DataPart19)))
def l0DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (553738384))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart22 : Table Int := (.fork (.fork (.leaf (-1360)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart23 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-9668998088)) (.leaf (1))))
def l0DataPart24 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-4452864)) (.leaf (1))))
def l0DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (169153743986640))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart26 : Table Int := (.fork (.fork (.fork l0DataPart21 l0DataPart22) (.fork l0DataPart6 l0DataPart23)) (.fork (.fork l0DataPart24 l0DataPart3) (.fork l0DataPart25 l0DataPart3)))
def l0DataTree : Table Int := (.fork (.fork l0DataPart8 l0DataPart15) (.fork l0DataPart20 l0DataPart26))
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*9+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (10715053181631141540905527057242824869291150852800205947403198809)) (.leaf (31637609171795919030181276918369924964064672002139601602805261417305))) (.fork (.leaf (25538693771762603289737845564050121684393069178553)) (.leaf (31637609171795919030181276918369924964064672002139601602805261417305))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (204864074131098557118723810612714667219652973918436731961)) (.leaf (31637609171795919030181276918369924964064672002139601602805261417305))) (.fork (.leaf (1151659148681701722798317445668006580278017)) (.leaf (31637609171795919030181276918369924964064672002139601602805261417305))))
def d0Part2 : Table Int := (.fork (.fork (.leaf (1154514942531100263000272282862064957363554665747247704708889)) (.leaf (31637609171795919030181276918369924964064672002139601602805261417305))) (.fork (.leaf (10234893970021936165468669666452078811225303553)) (.leaf (31637609171795919030181276918369924964064672002139601602805261417305))))
def d0Part3 : Table Int := (.fork (.fork (.leaf (54938390458718157666855926282953282182890157051117809)) (.leaf (31637609171795919030181276918369924964064672002139601602805261417305))) (.fork (.leaf (148440246009644856429895303261386317313)) (.leaf (31637609171795919030181276918369924964064672002139601602805261417305))))
def d0Tree : Table Int := (.fork (.fork d0Part0 d0Part1) (.fork d0Part2 d0Part3))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l0 d0 i k=
  953639733165171597140591908094611413366912425899218329318884694001*(8*coeff task 3 i k-(if i=k then (-81) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l0 d0 (-81) 8 953639733165171597140591908094611413366912425899218329318884694001
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (35)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (40104)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (261557)) (.leaf (1))))
def l1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-104918440))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (5013)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart7 : Table Int := (.fork (.fork (.leaf (432)) (.leaf (1))) (.fork (.leaf (3777052787)) (.leaf (1))))
def l1DataPart8 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart2 l1DataPart3)) (.fork (.fork l1DataPart4 l1DataPart5) (.fork l1DataPart6 l1DataPart7)))
def l1DataPart9 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (33888681)) (.leaf (1))))
def l1DataPart10 : Table Int := (.fork (.fork (.leaf (1721)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-6426624)) (.leaf (1))))
def l1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (462918416353))) (.fork (.leaf (-35472)) (.leaf (1))))
def l1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (197873488))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart14 : Table Int := (.fork (.fork (.leaf (1010615)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart15 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart9) (.fork l1DataPart10 l1DataPart11)) (.fork (.fork l1DataPart12 l1DataPart3) (.fork l1DataPart13 l1DataPart14)))
def l1DataPart16 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4485473744))) (.fork (.leaf (560)) (.leaf (1))))
def l1DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2092456))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart19 : Table Int := (.fork (.fork (.leaf (-39952)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart20 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart11) (.fork l1DataPart16 l1DataPart1)) (.fork (.fork l1DataPart17 l1DataPart3) (.fork l1DataPart18 l1DataPart19)))
def l1DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16169840))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart22 : Table Int := (.fork (.fork (.leaf (-496)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart23 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (43043176)) (.leaf (1))))
def l1DataPart24 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (803328)) (.leaf (1))))
def l1DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (180172418544))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart26 : Table Int := (.fork (.fork (.fork l1DataPart21 l1DataPart22) (.fork l1DataPart6 l1DataPart23)) (.fork (.fork l1DataPart24 l1DataPart3) (.fork l1DataPart25 l1DataPart3)))
def l1DataTree : Table Int := (.fork (.fork l1DataPart8 l1DataPart15) (.fork l1DataPart20 l1DataPart26))
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*9+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (3002827105860362578838917273673520498644242497)) (.leaf (-3297791037781138058426324519259462477126828014535))) (.fork (.leaf (397599916428446019585614360111017089)) (.leaf (-3297791037781138058426324519259462477126828014535))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (-12182033708883653257991987199182557361615)) (.leaf (-3297791037781138058426324519259462477126828014535))) (.fork (.leaf (821089789626589717202852087785)) (.leaf (-3297791037781138058426324519259462477126828014535))))
def d1Part2 : Table Int := (.fork (.fork (.leaf (1744815285218107250923252337985776001536457)) (.leaf (-3297791037781138058426324519259462477126828014535))) (.fork (.leaf (-11857069312946525540003036900243935)) (.leaf (-3297791037781138058426324519259462477126828014535))))
def d1Part3 : Table Int := (.fork (.fork (.leaf (20745071083438072121435175581000857121)) (.leaf (-3297791037781138058426324519259462477126828014535))) (.fork (.leaf (60109187645267637840936945)) (.leaf (-3297791037781138058426324519259462477126828014535))))
def d1Tree : Table Int := (.fork (.fork d1Part0 d1Part1) (.fork d1Part2 d1Part3))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l1 d1 i k=
  105098948705112690259362104578573217452548487395*(8*coeff task 3 i k-(if i=k then (-27) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l1 d1 (-27) 8 105098948705112690259362104578573217452548487395
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (9)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (44472)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (2302433)) (.leaf (1))))
def l2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-599736))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (5559)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart7 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (103454089)) (.leaf (1))))
def l2DataPart8 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart2 l2DataPart3)) (.fork (.fork l2DataPart4 l2DataPart5) (.fork l2DataPart6 l2DataPart7)))
def l2DataPart9 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (1536233)) (.leaf (1))))
def l2DataPart10 : Table Int := (.fork (.fork (.leaf (161)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (888832)) (.leaf (1))))
def l2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6721140481))) (.fork (.leaf (-3856)) (.leaf (1))))
def l2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-11392304))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart14 : Table Int := (.fork (.fork (.leaf (2231)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart15 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart9) (.fork l2DataPart10 l2DataPart11)) (.fork (.fork l2DataPart12 l2DataPart3) (.fork l2DataPart13 l2DataPart14)))
def l2DataPart16 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-42267216))) (.fork (.leaf (144)) (.leaf (1))))
def l2DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2631352))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart19 : Table Int := (.fork (.fork (.leaf (-5008)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart20 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart11) (.fork l2DataPart16 l2DataPart1)) (.fork (.fork l2DataPart17 l2DataPart3) (.fork l2DataPart18 l2DataPart19)))
def l2DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-35696))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart22 : Table Int := (.fork (.fork (.leaf (-80)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart23 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (4496504)) (.leaf (1))))
def l2DataPart24 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (111104)) (.leaf (1))))
def l2DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-11654478640))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart26 : Table Int := (.fork (.fork (.fork l2DataPart21 l2DataPart22) (.fork l2DataPart6 l2DataPart23)) (.fork (.fork l2DataPart24 l2DataPart3) (.fork l2DataPart25 l2DataPart3)))
def l2DataTree : Table Int := (.fork (.fork l2DataPart8 l2DataPart15) (.fork l2DataPart20 l2DataPart26))
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*9+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (104818509579785946715056371574677419)) (.leaf (1690726688334680867291327443974798795))) (.fork (.leaf (-183651262436729078197393077)) (.leaf (1690726688334680867291327443974798795))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (-1054042056156569471513942858229)) (.leaf (1690726688334680867291327443974798795))) (.fork (.leaf (5935751881628637104883)) (.leaf (1690726688334680867291327443974798795))))
def d2Part2 : Table Int := (.fork (.fork (.leaf (651046643352707743571778705432779)) (.leaf (1690726688334680867291327443974798795))) (.fork (.leaf (-1866957528886827723534573)) (.leaf (1690726688334680867291327443974798795))))
def d2Part3 : Table Int := (.fork (.fork (.leaf (76064890650474085573171134099)) (.leaf (1690726688334680867291327443974798795))) (.fork (.leaf (-193816977217475517)) (.leaf (1690726688334680867291327443974798795))))
def d2Tree : Table Int := (.fork (.fork d2Part0 d2Part1) (.fork d2Part2 d2Part3))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l2 d2 i k=
  943366586218073520435507344172096771*(8*coeff task 3 i k-(if i=k then (-1) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l2 d2 (-1) 8 943366586218073520435507344172096771
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (5)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-13464)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (14009)) (.leaf (1))))
def l3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (13273240))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (1683)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart7 : Table Int := (.fork (.fork (.leaf (-48)) (.leaf (1))) (.fork (.leaf (190271563)) (.leaf (1))))
def l3DataPart8 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart2 l3DataPart3)) (.fork (.fork l3DataPart4 l3DataPart5) (.fork l3DataPart6 l3DataPart7)))
def l3DataPart9 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (4888839)) (.leaf (1))))
def l3DataPart10 : Table Int := (.fork (.fork (.leaf (41)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-12288)) (.leaf (1))))
def l3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8329828513))) (.fork (.leaf (-912)) (.leaf (1))))
def l3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (63206192))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart14 : Table Int := (.fork (.fork (.leaf (51385)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart15 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart9) (.fork l3DataPart10 l3DataPart11)) (.fork (.fork l3DataPart12 l3DataPart3) (.fork l3DataPart13 l3DataPart14)))
def l3DataPart16 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-50965936))) (.fork (.leaf (80)) (.leaf (1))))
def l3DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4819096))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart19 : Table Int := (.fork (.fork (.leaf (-1552)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart20 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart11) (.fork l3DataPart16 l3DataPart1)) (.fork (.fork l3DataPart17 l3DataPart3) (.fork l3DataPart18 l3DataPart19)))
def l3DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-19120))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart22 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart23 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (1876904)) (.leaf (1))))
def l3DataPart24 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-66048)) (.leaf (1))))
def l3DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (429444624))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart26 : Table Int := (.fork (.fork (.fork l3DataPart21 l3DataPart22) (.fork l3DataPart6 l3DataPart23)) (.fork (.fork l3DataPart24 l3DataPart3) (.fork l3DataPart25 l3DataPart3)))
def l3DataTree : Table Int := (.fork (.fork l3DataPart8 l3DataPart15) (.fork l3DataPart20 l3DataPart26))
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*9+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (25658773401454399160046949144619250513)) (.leaf (-7064409540652016156057738247660255418695))) (.fork (.leaf (-7663565174167592548856652267063)) (.leaf (-7064409540652016156057738247660255418695))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (-1859250568921235247746253724085855)) (.leaf (-7064409540652016156057738247660255418695))) (.fork (.leaf (137919690774125804869545)) (.leaf (-7064409540652016156057738247660255418695))))
def d3Part2 : Table Int := (.fork (.fork (.leaf (625823741498887784391389003527298793)) (.leaf (-7064409540652016156057738247660255418695))) (.fork (.leaf (43563681042369103003818705)) (.leaf (-7064409540652016156057738247660255418695))))
def d3Part3 : Table Int := (.fork (.fork (.leaf (-1483492718220699526274134527343)) (.leaf (-7064409540652016156057738247660255418695))) (.fork (.leaf (-80946103760982243135)) (.leaf (-7064409540652016156057738247660255418695))))
def d3Tree : Table Int := (.fork (.fork d3Part0 d3Part1) (.fork d3Part2 d3Part3))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l3 d3 i k=
  128293867007271995800234745723096252565*(8*coeff task 3 i k-(if i=k then (3) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l3 d3 (3) 8 128293867007271995800234745723096252565
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (25)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1224)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (32677183)) (.leaf (1))))
def l4DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-229370360))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (153)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart7 : Table Int := (.fork (.fork (.leaf (-528)) (.leaf (1))) (.fork (.leaf (1175303713)) (.leaf (1))))
def l4DataPart8 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart2 l4DataPart3)) (.fork (.fork l4DataPart4 l4DataPart5) (.fork l4DataPart6 l4DataPart7)))
def l4DataPart9 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (1069329759)) (.leaf (1))))
def l4DataPart10 : Table Int := (.fork (.fork (.leaf (161)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2002944)) (.leaf (1))))
def l4DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (404685084673))) (.fork (.leaf (4848)) (.leaf (1))))
def l4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (15090074672))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart14 : Table Int := (.fork (.fork (.leaf (409415)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart15 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart9) (.fork l4DataPart10 l4DataPart11)) (.fork (.fork l4DataPart12 l4DataPart3) (.fork l4DataPart13 l4DataPart14)))
def l4DataPart16 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-19929655216))) (.fork (.leaf (-400)) (.leaf (1))))
def l4DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-261417464))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart19 : Table Int := (.fork (.fork (.leaf (8048)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart20 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart11) (.fork l4DataPart16 l4DataPart1)) (.fork (.fork l4DataPart17 l4DataPart3) (.fork l4DataPart18 l4DataPart19)))
def l4DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-6550640))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart22 : Table Int := (.fork (.fork (.leaf (464)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart23 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (252400184)) (.leaf (1))))
def l4DataPart24 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (250368)) (.leaf (1))))
def l4DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-302063247696))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart26 : Table Int := (.fork (.fork (.fork l4DataPart21 l4DataPart22) (.fork l4DataPart6 l4DataPart23)) (.fork (.fork l4DataPart24 l4DataPart3) (.fork l4DataPart25 l4DataPart3)))
def l4DataTree : Table Int := (.fork (.fork l4DataPart8 l4DataPart15) (.fork l4DataPart20 l4DataPart26))
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*9+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (-1596302991979345105454872680667844126310740727)) (.leaf (-2410156773394339402469577402797067204995013866775))) (.fork (.leaf (-2982956882895603094943745517168215)) (.leaf (-2410156773394339402469577402797067204995013866775))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-1620085852290976642567767507680595264797975)) (.leaf (-2410156773394339402469577402797067204995013866775))) (.fork (.leaf (31753644253238956062444917025)) (.leaf (-2410156773394339402469577402797067204995013866775))))
def d4Part2 : Table Int := (.fork (.fork (.leaf (-9914925416020777052514737147005243020563607)) (.leaf (-2410156773394339402469577402797067204995013866775))) (.fork (.leaf (-1142086696766757934318737659775)) (.leaf (-2410156773394339402469577402797067204995013866775))))
def d4Part3 : Table Int := (.fork (.fork (.leaf (637089071526073151822504228561669302865)) (.leaf (-2410156773394339402469577402797067204995013866775))) (.fork (.leaf (-83905036391753095510720575)) (.leaf (-2410156773394339402469577402797067204995013866775))))
def d4Tree : Table Int := (.fork (.fork d4Part0 d4Part1) (.fork d4Part2 d4Part3))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l4 d4 i k=
  39907574799483627636371817016696103157768518175*(8*coeff task 3 i k-(if i=k then (33) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l4 d4 (33) 8 39907574799483627636371817016696103157768518175
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (91)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-6411672)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (9788494067)) (.leaf (1))))
def l5DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-78807140248))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (801459)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart7 : Table Int := (.fork (.fork (.leaf (-1584)) (.leaf (1))) (.fork (.leaf (63267645996523)) (.leaf (1))))
def l5DataPart8 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart2 l5DataPart3)) (.fork (.fork l5DataPart4 l5DataPart5) (.fork l5DataPart6 l5DataPart7)))
def l5DataPart9 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (962174435769)) (.leaf (1))))
def l5DataPart10 : Table Int := (.fork (.fork (.leaf (6761)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-31199232)) (.leaf (1))))
def l5DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5837470299941281))) (.fork (.leaf (-83856)) (.leaf (1))))
def l5DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-14823419166928))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart14 : Table Int := (.fork (.fork (.leaf (73050169)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart15 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart9) (.fork l5DataPart10 l5DataPart11)) (.fork (.fork l5DataPart12 l5DataPart3) (.fork l5DataPart13 l5DataPart14)))
def l5DataPart16 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (15920736695888))) (.fork (.leaf (-1456)) (.leaf (1))))
def l5DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-78307952536))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart19 : Table Int := (.fork (.fork (.leaf (-72208)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart20 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart11) (.fork l5DataPart16 l5DataPart1)) (.fork (.fork l5DataPart17 l5DataPart3) (.fork l5DataPart18 l5DataPart19)))
def l5DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1168802704))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart22 : Table Int := (.fork (.fork (.leaf (1520)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart23 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (71421475672)) (.leaf (1))))
def l5DataPart24 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-3899904)) (.leaf (1))))
def l5DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-808460442336240))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart26 : Table Int := (.fork (.fork (.fork l5DataPart21 l5DataPart22) (.fork l5DataPart6 l5DataPart23)) (.fork (.fork l5DataPart24 l5DataPart3) (.fork l5DataPart25 l5DataPart3)))
def l5DataTree : Table Int := (.fork (.fork l5DataPart8 l5DataPart15) (.fork l5DataPart20 l5DataPart26))
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*9+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-152984354138028750134441551466926999532276595066511962514891260690291)) (.leaf (-1851145629749627479420701511278765631867827227616735833548742080334030955))) (.fork (.leaf (-19469343287345756210089518132210185304183219085620147)) (.leaf (-1851145629749627479420701511278765631867827227616735833548742080334030955))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-2569189648661166537092055641937887275905809006651029774165219)) (.leaf (-1851145629749627479420701511278765631867827227616735833548742080334030955))) (.fork (.leaf (-228693025424532994921058827274442914177959163)) (.leaf (-1851145629749627479420701511278765631867827227616735833548742080334030955))))
def d5Part2 : Table Int := (.fork (.fork (.leaf (-22627474358531097490673206843207661519342788798478326063436068731)) (.leaf (-1851145629749627479420701511278765631867827227616735833548742080334030955))) (.fork (.leaf (-1478150701772621055886496519427688344839476247347)) (.leaf (-1851145629749627479420701511278765631867827227616735833548742080334030955))))
def d5Part3 : Table Int := (.fork (.fork (.leaf (-237785777259435867386965089637808447402759255683140340211)) (.leaf (-1851145629749627479420701511278765631867827227616735833548742080334030955))) (.fork (.leaf (-37694852632375536048588372077898366297987)) (.leaf (-1851145629749627479420701511278765631867827227616735833548742080334030955))))
def d5Tree : Table Int := (.fork (.fork d5Part0 d5Part1) (.fork d5Part2 d5Part3))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 9).all fun k => decide (IntegerLDL.gram 9 l5 d5 i k=
  13921576226560616262234181183490356957437170151052588588855104722816481*(8*coeff task 3 i k-(if i=k then (99) else 0)))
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
  have raw := IntegerLDL.count (n:=9) (w:=3) task l5 d5 (99) 8 13921576226560616262234181183490356957437170151052588588855104722816481
    (by decide) (by decide) (by
      have h : ∀ k : Fin 9, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts13
