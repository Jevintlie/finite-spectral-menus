import IntegerLDL

namespace SpectralMenus.BandTestCounts1
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataTree : Table Int := (.leaf (-5))
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*1+j)
noncomputable def H := matrix 1 0 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataTree : Table Int := (.leaf (1))
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*1+j)
def d0Tree : Table Int := (.leaf (41))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 1).all fun k => decide (IntegerLDL.gram 1 l0 d0 i k=
  1*(8*coeff task 0 i k-(if i=k then (-81) else 0)))
theorem t0r0 : ok0 0=true := by decide
theorem count0 : (Finset.univ.filter fun i => sym.eigenvalues i<((-81:ℝ)/8)).card=0 := by
  have rows (i : Fin 1) : ok0 i.val=true := by
    fin_cases i
    · exact t0r0
  have raw := IntegerLDL.count (n:=1) (w:=0) task l0 d0 (-81) 8 1
    (by decide) (by decide) (by
      have h : ∀ k : Fin 1, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataTree : Table Int := (.leaf (1))
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*1+j)
def d1Tree : Table Int := (.leaf (-13))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 1).all fun k => decide (IntegerLDL.gram 1 l1 d1 i k=
  1*(8*coeff task 0 i k-(if i=k then (-27) else 0)))
theorem t1r0 : ok1 0=true := by decide
theorem count1 : (Finset.univ.filter fun i => sym.eigenvalues i<((-27:ℝ)/8)).card=1 := by
  have rows (i : Fin 1) : ok1 i.val=true := by
    fin_cases i
    · exact t1r0
  have raw := IntegerLDL.count (n:=1) (w:=0) task l1 d1 (-27) 8 1
    (by decide) (by decide) (by
      have h : ∀ k : Fin 1, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataTree : Table Int := (.leaf (1))
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*1+j)
def d2Tree : Table Int := (.leaf (-39))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 1).all fun k => decide (IntegerLDL.gram 1 l2 d2 i k=
  1*(8*coeff task 0 i k-(if i=k then (-1) else 0)))
theorem t2r0 : ok2 0=true := by decide
theorem count2 : (Finset.univ.filter fun i => sym.eigenvalues i<((-1:ℝ)/8)).card=1 := by
  have rows (i : Fin 1) : ok2 i.val=true := by
    fin_cases i
    · exact t2r0
  have raw := IntegerLDL.count (n:=1) (w:=0) task l2 d2 (-1) 8 1
    (by decide) (by decide) (by
      have h : ∀ k : Fin 1, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataTree : Table Int := (.leaf (1))
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*1+j)
def d3Tree : Table Int := (.leaf (-43))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 1).all fun k => decide (IntegerLDL.gram 1 l3 d3 i k=
  1*(8*coeff task 0 i k-(if i=k then (3) else 0)))
theorem t3r0 : ok3 0=true := by decide
theorem count3 : (Finset.univ.filter fun i => sym.eigenvalues i<((3:ℝ)/8)).card=1 := by
  have rows (i : Fin 1) : ok3 i.val=true := by
    fin_cases i
    · exact t3r0
  have raw := IntegerLDL.count (n:=1) (w:=0) task l3 d3 (3) 8 1
    (by decide) (by decide) (by
      have h : ∀ k : Fin 1, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataTree : Table Int := (.leaf (1))
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*1+j)
def d4Tree : Table Int := (.leaf (-73))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 1).all fun k => decide (IntegerLDL.gram 1 l4 d4 i k=
  1*(8*coeff task 0 i k-(if i=k then (33) else 0)))
theorem t4r0 : ok4 0=true := by decide
theorem count4 : (Finset.univ.filter fun i => sym.eigenvalues i<((33:ℝ)/8)).card=1 := by
  have rows (i : Fin 1) : ok4 i.val=true := by
    fin_cases i
    · exact t4r0
  have raw := IntegerLDL.count (n:=1) (w:=0) task l4 d4 (33) 8 1
    (by decide) (by decide) (by
      have h : ∀ k : Fin 1, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataTree : Table Int := (.leaf (1))
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*1+j)
def d5Tree : Table Int := (.leaf (-139))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 1).all fun k => decide (IntegerLDL.gram 1 l5 d5 i k=
  1*(8*coeff task 0 i k-(if i=k then (99) else 0)))
theorem t5r0 : ok5 0=true := by decide
theorem count5 : (Finset.univ.filter fun i => sym.eigenvalues i<((99:ℝ)/8)).card=1 := by
  have rows (i : Fin 1) : ok5 i.val=true := by
    fin_cases i
    · exact t5r0
  have raw := IntegerLDL.count (n:=1) (w:=0) task l5 d5 (99) 8 1
    (by decide) (by decide) (by
      have h : ∀ k : Fin 1, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts1
