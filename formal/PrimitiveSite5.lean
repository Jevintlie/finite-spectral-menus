import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite5Data
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame
open scoped Matrix
def base : Int := 36028797018963968
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (7892402240712379)) (.leaf (12152488714613068))) (.fork (.leaf (0)) (.leaf (4914297358206234))))
def taskDataTree : Table Int := taskDataPart0
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*2+j)
def cost0DataPart0 : Table Int := (.fork (.fork (.leaf (59587965836496776)) (.leaf (9480983180332190))) (.fork (.leaf (0)) (.leaf (-5505831123163478))))
def cost0DataTree : Table Int := cost0DataPart0
def cost0Data := cost0DataTree.get

def cost0 (i j : Nat) : Int := cost0Data (i*2+j)
def cost : Fin 1 → Entries := ![cost0]
noncomputable def overhead : Fin 1 → ℝ := ![((258725867256211:ℝ)/562949953421312)]
theorem overhead0_eq : overhead (0:Fin 1)=((258725867256211:ℝ)/562949953421312) := rfl
noncomputable def M := MultiCertificate.data 2 1 task cost base overhead
abbrev Preset := ArchiveModel.Preset 2 1
noncomputable abbrev L := @effective 2 1 (Fin 1) M

end SpectralMenus.PrimitiveSite5Data

namespace SpectralMenus.PrimitiveSite5Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite5Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataTree : Table Int := (.fork (.leaf (933204546691253754538174331646906)) (.leaf (6186436925689100572640793393765275)))
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*1+j)
def posFactorDataTree : Table Int := (.fork (.leaf (6186436925689100572640793393765275)) (.leaf (-933204546691253754538174331646906)))
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*1+j)
noncomputable def price : ℝ := ((8601875288277647:ℝ)/4503599627370496)
noncomputable def value : ℝ := ((6595269403379750090832231764487142469236455563867388207463329957437:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
def test (i : Nat) := decide (rowError 2 1 1 1 (priced task cost0 4503599627370496 8601875288277647 166153499473114484112975882535043072)
  negFactor posFactor (41858080976742146418510165484374654280488016734091447020440455741440) i≤(6160668869344088230700917880599567))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=2) (w:=1) (k:=1) (l:=1)
    task cost overhead (0:Fin 1) base 4503599627370496 8601875288277647 166153499473114484112975882535043072 5192296858534827628530496329220096 (41858080976742146418510165484374654280488016734091447020440455741440) 6160668869344088230700917880599567 negFactor posFactor 39142872561494838489549174211014924720798023807181660746200055198461
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 1 row0d1 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((8601875288277647:Int):ℝ)/((4503599627370496:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite5Floor

namespace SpectralMenus.PrimitiveSite5Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite5Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataTree : Table Int := (.fork (.leaf (5503008926481131095)) (.leaf (36480766993565566246)))
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*1+j)
def gDataTree : Table Int := (.leaf (1361129467683753853825137096805190431541))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*1+j)
def invDataTree : Table Int := (.leaf (1))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*1+j)
def denom : Int := 1361129467683753853825137096805190431541
theorem gram_ok : (ints 2 1 u)ᵀ*ints 2 1 u=ints 1 1 g :=
  checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 1 1 inv)ᵀ=ints 1 1 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 1 1 inv*ints 1 1 g=ints 1 1 (diagonalScaled denom) :=
  checked_mul (depth:=0) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 2 1 u)=realMat (ints 2 1 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 1
theorem archived_span : P.val*basis 2 1 u originalScale=basis 2 1 u originalScale := by
  have eq : basis 2 1 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 2 1 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataTree : Table Int := (.fork (.leaf (222709296843836342070592133545502569)) (.leaf (470375531419325991602699658811548958)))
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*1+j)
def taskSmallDataTree : Table Int := (.leaf (18385231409724977986636656992053186428583536636969554723))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*1+j)
noncomputable def taskValue : ℝ := ((18385231409724977986636656992053186428583536636969554723:ℝ)/49039857307708443466445280161780132103759619754649714688)
theorem task_value : (matrix 2 1 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 task base)
  have v := trace_value (w:=1) (r:=1) (n:=2) task base denom u inv taskU taskSmall
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 1 inv taskSmall=(18385231409724977986636656992053186428583536636969554723) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataTree : Table Int := (.fork (.leaf (127056165599046199945039674904086132)) (.leaf (315574900453146596444716935697110330)))
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*1+j)
def cost0SmallDataTree : Table Int := (.leaf (12211605625904905657816935026002631532872036985049395720))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*1+j)
noncomputable def cost0Value : ℝ := ((1526450703238113207227116878250328941609004623131174465:ℝ)/6129982163463555433305660020222516512969952469331214336)
theorem cost0_value : (matrix 2 1 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 cost0 base)
  have v := trace_value (w:=1) (r:=1) (n:=2) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 1 inv cost0Small=(12211605625904905657816935026002631532872036985049395720) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-18385231409724977986636656992053186428583536636969554723:ℝ)/49039857307708443466445280161780132103759619754649714688),((4343725919033825524748893841507753143289836756751583673:ℝ)/6129982163463555433305660020222516512969952469331214336)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 2 1 task base*P.val).trace) ((matrix 2 1 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite5Trial

namespace SpectralMenus.PrimitiveSite5Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite5Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataTree : Table Int := (.fork (.leaf (-6053982194473542)) (.leaf (-6669254398321637)))
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*1+j)
def gDataTree : Table Int := (.leaf (81129654640535183666169040385533))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*1+j)
def invDataTree : Table Int := (.leaf (1))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*1+j)
def denom : Int := 81129654640535183666169040385533
theorem gram_ok : (ints 2 1 u)ᵀ*ints 2 1 u=ints 1 1 g :=
  checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 1 1 inv)ᵀ=ints 1 1 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 1 1 inv*ints 1 1 g=ints 1 1 (diagonalScaled denom) :=
  checked_mul (depth:=0) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 2 1 u)=realMat (ints 2 1 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 9007199254740992
theorem archived_span : P.val*basis 2 1 u originalScale=basis 2 1 u originalScale := by
  have eq : basis 2 1 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 2 1 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataTree : Table Int := (.fork (.leaf (-80555161907773155638169457861476)) (.leaf (-110799107515416167255372159813144)))
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*1+j)
def taskSmallDataTree : Table Int := (.leaf (1226626950989893225716929596063304679546115264720))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*1+j)
noncomputable def taskValue : ℝ := ((76664184436868326607308099753956542471632204045:ℝ)/182687741203905642382517553103407659891434717184)
theorem task_value : (matrix 2 1 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 task base)
  have v := trace_value (w:=1) (r:=1) (n:=2) task base denom u inv taskU taskSmall
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 1 inv taskSmall=(1226626950989893225716929596063304679546115264720) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataTree : Table Int := (.fork (.leaf (-324024695744475017431115724727106)) (.leaf (-29898885190433961200808312895954)))
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*1+j)
def cost0SmallDataTree : Table Int := (.leaf (2161043010167973982881092217670716349909895186150))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*1+j)
noncomputable def cost0Value : ℝ := ((1080521505083986991440546108835358174954947593075:ℝ)/1461501929631245139060140424827261279131477737472)
theorem cost0_value : (matrix 2 1 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 cost0 base)
  have v := trace_value (w:=1) (r:=1) (n:=2) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 1 inv cost0Small=(2161043010167973982881092217670716349909895186150) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-76664184436868326607308099753956542471632204045:ℝ)/182687741203905642382517553103407659891434717184),((1752212393310206149301025580342490196981469047891:ℝ)/1461501929631245139060140424827261279131477737472)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 2 1 task base*P.val).trace) ((matrix 2 1 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite5Saved

namespace SpectralMenus.PrimitiveSite5
open PrimitiveSite5Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((8601875288277647:ℝ)/4503599627370496)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 2 1 task base) (PackedBand.symmetric 2 1 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 2), J.card=1 ∧
    (∀ T : Finset (Fin 2), T.card=1 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((8813801657452047:ℝ)/9007199254740992)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((68857825448845:ℝ)/70368744177664) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite5Floor.value] : ((8813801657452047:ℝ)/9007199254740992)≤PrimitiveSite5Floor.value).trans (PrimitiveSite5Floor.floor P)) PrimitiveSite5Trial.P
  rw [PrimitiveSite5Trial.branch0]; norm_num [PrimitiveSite5Trial.line0,price,Line.eval]
theorem saved_enclosure : ((4211486406262635:ℝ)/2251799813685248)≤(branch M 0 PrimitiveSite5Saved.P).eval price ∧
    (branch M 0 PrimitiveSite5Saved.P).eval price≤((8422978880077979:ℝ)/4503599627370496) := by
  rw [PrimitiveSite5Saved.branch0]; norm_num [PrimitiveSite5Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 2) (Fin 1) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 2 1 PrimitiveSite5Saved.u PrimitiveSite5Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((4211486406262635:ℝ)/2251799813685248)≤x ∧ x≤((8422978880077979:ℝ)/4503599627370496) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite5Saved.P _ PrimitiveSite5Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite5
