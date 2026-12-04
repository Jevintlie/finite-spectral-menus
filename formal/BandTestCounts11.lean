import IntegerLDL

namespace SpectralMenus.BandTestCounts11
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (4))) (.fork (.leaf (-5)) (.leaf (2))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (-4)) (.leaf (5))) (.fork (.leaf (1)) (.leaf (-2))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (-1)) (.leaf (-2))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (-2))) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataTree : Table Int := (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3))
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*2+j)
noncomputable def H := matrix 7 1 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (89)) (.leaf (9801))) (.leaf (1)))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (4297)) (.leaf (1163137))) (.fork (.leaf (89)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart3 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart2 l0DataPart2)) (.fork (.fork l0DataPart2 l0DataPart2) (.fork l0DataPart2 l0DataPart2)))
def l0DataPart4 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-1424))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (-712)) (.leaf (-156816))) (.fork (.leaf (-16)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.fork (.fork l0DataPart2 l0DataPart2) (.fork l0DataPart2 l0DataPart2)) (.fork (.fork l0DataPart2 l0DataPart2) (.fork l0DataPart4 l0DataPart5)))
def l0DataTree : Table Int := (.fork l0DataPart3 l0DataPart6)
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*7+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (48985394951889)) (.leaf (4997999689))) (.fork (.leaf (172968592365505233)) (.leaf (413486406104014089))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (11399905737)) (.leaf (382433))) (.fork (.leaf (48985394951889)) (.leaf (413486406104014089))))
def d0Tree : Table Int := (.fork d0Part0 d0Part1)
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 7).all fun k => decide (IntegerLDL.gram 7 l0 d0 i k=
  4359700150718121*(8*coeff task 1 i k-(if i=k then (-81) else 0)))
theorem t0r0 : ok0 0=true := by decide
theorem t0r1 : ok0 1=true := by decide
theorem t0r2 : ok0 2=true := by decide
theorem t0r3 : ok0 3=true := by decide
theorem t0r4 : ok0 4=true := by decide
theorem t0r5 : ok0 5=true := by decide
theorem t0r6 : ok0 6=true := by decide
theorem count0 : (Finset.univ.filter fun i => sym.eigenvalues i<((-81:ℝ)/8)).card=0 := by
  have rows (i : Fin 7) : ok0 i.val=true := by
    fin_cases i
    · exact t0r0
    · exact t0r1
    · exact t0r2
    · exact t0r3
    · exact t0r4
    · exact t0r5
    · exact t0r6
  have raw := IntegerLDL.count (n:=7) (w:=1) task l0 d0 (-81) 8 4359700150718121
    (by decide) (by decide) (by
      have h : ∀ k : Fin 7, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (35)) (.leaf (1809))) (.leaf (1)))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (239)) (.leaf (112243))) (.fork (.leaf (35)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart3 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart2 l1DataPart2)) (.fork (.fork l1DataPart2 l1DataPart2) (.fork l1DataPart2 l1DataPart2)))
def l1DataPart4 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-560))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (280)) (.leaf (-28944))) (.fork (.leaf (-16)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.fork (.fork l1DataPart2 l1DataPart2) (.fork l1DataPart2 l1DataPart2)) (.fork (.fork l1DataPart2 l1DataPart2) (.fork l1DataPart4 l1DataPart5)))
def l1DataTree : Table Int := (.fork l1DataPart3 l1DataPart6)
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*7+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (48528373293)) (.leaf (26826077))) (.fork (.leaf (-6161479027515)) (.leaf (66027380093325))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (-203047587)) (.leaf (8365))) (.fork (.leaf (48528373293)) (.leaf (66027380093325))))
def d1Tree : Table Int := (.fork d1Part0 d1Part1)
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 7).all fun k => decide (IntegerLDL.gram 7 l1 d1 i k=
  1698493065255*(8*coeff task 1 i k-(if i=k then (-27) else 0)))
theorem t1r0 : ok1 0=true := by decide
theorem t1r1 : ok1 1=true := by decide
theorem t1r2 : ok1 2=true := by decide
theorem t1r3 : ok1 3=true := by decide
theorem t1r4 : ok1 4=true := by decide
theorem t1r5 : ok1 5=true := by decide
theorem t1r6 : ok1 6=true := by decide
theorem count1 : (Finset.univ.filter fun i => sym.eigenvalues i<((-27:ℝ)/8)).card=2 := by
  have rows (i : Fin 7) : ok1 i.val=true := by
    fin_cases i
    · exact t1r0
    · exact t1r1
    · exact t1r2
    · exact t1r3
    · exact t1r4
    · exact t1r5
    · exact t1r6
  have raw := IntegerLDL.count (n:=7) (w:=1) task l1 d1 (-27) 8 1698493065255
    (by decide) (by decide) (by
      have h : ∀ k : Fin 7, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (9)) (.leaf (41))) (.leaf (1)))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (343)) (.leaf (623))) (.fork (.leaf (9)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart3 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart2 l2DataPart2)) (.fork (.fork l2DataPart2 l2DataPart2) (.fork l2DataPart2 l2DataPart2)))
def l2DataPart4 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-144))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (72)) (.leaf (656))) (.fork (.leaf (-16)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.fork (.fork l2DataPart2 l2DataPart2) (.fork l2DataPart2 l2DataPart2)) (.fork (.fork l2DataPart2 l2DataPart2) (.fork l2DataPart4 l2DataPart5)))
def l2DataTree : Table Int := (.fork l2DataPart3 l2DataPart6)
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*7+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (1251607)) (.leaf (30527))) (.fork (.leaf (-420397641)) (.leaf (381274047))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (-3649)) (.leaf (-441))) (.fork (.leaf (1251607)) (.leaf (381274047))))
def d2Tree : Table Int := (.fork d2Part0 d2Part1)
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 7).all fun k => decide (IntegerLDL.gram 7 l2 d2 i k=
  11264463*(8*coeff task 1 i k-(if i=k then (-1) else 0)))
theorem t2r0 : ok2 0=true := by decide
theorem t2r1 : ok2 1=true := by decide
theorem t2r2 : ok2 2=true := by decide
theorem t2r3 : ok2 3=true := by decide
theorem t2r4 : ok2 4=true := by decide
theorem t2r5 : ok2 5=true := by decide
theorem t2r6 : ok2 6=true := by decide
theorem count2 : (Finset.univ.filter fun i => sym.eigenvalues i<((-1:ℝ)/8)).card=3 := by
  have rows (i : Fin 7) : ok2 i.val=true := by
    fin_cases i
    · exact t2r0
    · exact t2r1
    · exact t2r2
    · exact t2r3
    · exact t2r4
    · exact t2r5
    · exact t2r6
  have raw := IntegerLDL.count (n:=7) (w:=1) task l2 d2 (-1) 8 11264463
    (by decide) (by decide) (by
      have h : ∀ k : Fin 7, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (5)) (.leaf (111))) (.leaf (1)))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (239)) (.leaf (5387))) (.fork (.leaf (5)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart3 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart2 l3DataPart2)) (.fork (.fork l3DataPart2 l3DataPart2) (.fork l3DataPart2 l3DataPart2)))
def l3DataPart4 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (80))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (40)) (.leaf (-1776))) (.fork (.leaf (-16)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.fork (.fork l3DataPart2 l3DataPart2) (.fork l3DataPart2 l3DataPart2)) (.fork (.fork l3DataPart2 l3DataPart2) (.fork l3DataPart4 l3DataPart5)))
def l3DataTree : Table Int := (.fork l3DataPart3 l3DataPart6)
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*7+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (142911723)) (.leaf (-1287493))) (.fork (.leaf (-29769289245)) (.leaf (5520021675))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (-597957)) (.leaf (1195))) (.fork (.leaf (142911723)) (.leaf (5520021675))))
def d3Tree : Table Int := (.fork d3Part0 d3Part1)
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 7).all fun k => decide (IntegerLDL.gram 7 l3 d3 i k=
  714558615*(8*coeff task 1 i k-(if i=k then (3) else 0)))
theorem t3r0 : ok3 0=true := by decide
theorem t3r1 : ok3 1=true := by decide
theorem t3r2 : ok3 2=true := by decide
theorem t3r3 : ok3 3=true := by decide
theorem t3r4 : ok3 4=true := by decide
theorem t3r5 : ok3 5=true := by decide
theorem t3r6 : ok3 6=true := by decide
theorem count3 : (Finset.univ.filter fun i => sym.eigenvalues i<((3:ℝ)/8)).card=3 := by
  have rows (i : Fin 7) : ok3 i.val=true := by
    fin_cases i
    · exact t3r0
    · exact t3r1
    · exact t3r2
    · exact t3r3
    · exact t3r4
    · exact t3r5
    · exact t3r6
  have raw := IntegerLDL.count (n:=7) (w:=1) task l3 d3 (3) 8 714558615
    (by decide) (by decide) (by
      have h : ∀ k : Fin 7, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (25)) (.leaf (231))) (.leaf (1)))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (1561)) (.leaf (4783))) (.fork (.leaf (25)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart3 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart2 l4DataPart2)) (.fork (.fork l4DataPart2 l4DataPart2) (.fork l4DataPart2 l4DataPart2)))
def l4DataPart4 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-400))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (200)) (.leaf (3696))) (.fork (.leaf (16)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.fork (.fork l4DataPart2 l4DataPart2) (.fork l4DataPart2 l4DataPart2)) (.fork (.fork l4DataPart2 l4DataPart2) (.fork l4DataPart4 l4DataPart5)))
def l4DataTree : Table Int := (.fork l4DataPart3 l4DataPart6)
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*7+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (-246386679)) (.leaf (1066609))) (.fork (.leaf (-443342129175)) (.leaf (-28557519375))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-157839)) (.leaf (-5575))) (.fork (.leaf (-246386679)) (.leaf (-28557519375))))
def d4Tree : Table Int := (.fork d4Part0 d4Part1)
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 7).all fun k => decide (IntegerLDL.gram 7 l4 d4 i k=
  6159666975*(8*coeff task 1 i k-(if i=k then (33) else 0)))
theorem t4r0 : ok4 0=true := by decide
theorem t4r1 : ok4 1=true := by decide
theorem t4r2 : ok4 2=true := by decide
theorem t4r3 : ok4 3=true := by decide
theorem t4r4 : ok4 4=true := by decide
theorem t4r5 : ok4 5=true := by decide
theorem t4r6 : ok4 6=true := by decide
theorem count4 : (Finset.univ.filter fun i => sym.eigenvalues i<((33:ℝ)/8)).card=6 := by
  have rows (i : Fin 7) : ok4 i.val=true := by
    fin_cases i
    · exact t4r0
    · exact t4r1
    · exact t4r2
    · exact t4r3
    · exact t4r4
    · exact t4r5
    · exact t4r6
  have raw := IntegerLDL.count (n:=7) (w:=1) task l4 d4 (33) 8 6159666975
    (by decide) (by decide) (by
      have h : ∀ k : Fin 7, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (91)) (.leaf (5841))) (.leaf (1)))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (11857)) (.leaf (321323))) (.fork (.leaf (91)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart3 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart2 l5DataPart2)) (.fork (.fork l5DataPart2 l5DataPart2) (.fork l5DataPart2 l5DataPart2)))
def l5DataPart4 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1456))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (728)) (.leaf (93456))) (.fork (.leaf (16)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.fork (.fork l5DataPart2 l5DataPart2) (.fork l5DataPart2 l5DataPart2)) (.fork (.fork l5DataPart2 l5DataPart2) (.fork l5DataPart4 l5DataPart5)))
def l5DataTree : Table Int := (.fork l5DataPart3 l5DataPart6)
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*7+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-22253782503051)) (.leaf (-3809926811))) (.fork (.leaf (-280493395659864387)) (.leaf (-158658920960911371))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-1876847643)) (.leaf (-1078987))) (.fork (.leaf (-22253782503051)) (.leaf (-158658920960911371))))
def d5Tree : Table Int := (.fork d5Part0 d5Part1)
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 7).all fun k => decide (IntegerLDL.gram 7 l5 d5 i k=
  2025094207777641*(8*coeff task 1 i k-(if i=k then (99) else 0)))
theorem t5r0 : ok5 0=true := by decide
theorem t5r1 : ok5 1=true := by decide
theorem t5r2 : ok5 2=true := by decide
theorem t5r3 : ok5 3=true := by decide
theorem t5r4 : ok5 4=true := by decide
theorem t5r5 : ok5 5=true := by decide
theorem t5r6 : ok5 6=true := by decide
theorem count5 : (Finset.univ.filter fun i => sym.eigenvalues i<((99:ℝ)/8)).card=7 := by
  have rows (i : Fin 7) : ok5 i.val=true := by
    fin_cases i
    · exact t5r0
    · exact t5r1
    · exact t5r2
    · exact t5r3
    · exact t5r4
    · exact t5r5
    · exact t5r6
  have raw := IntegerLDL.count (n:=7) (w:=1) task l5 d5 (99) 8 2025094207777641
    (by decide) (by decide) (by
      have h : ∀ k : Fin 7, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts11
