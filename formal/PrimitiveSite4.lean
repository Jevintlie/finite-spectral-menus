import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite4Data
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame
open scoped Matrix
def base : Int := 36028797018963968
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (7892402240712379)) (.leaf (12152488714613068))) (.fork (.leaf (0)) (.leaf (4914297358206234))))
def taskDataTree : Table Int := taskDataPart0
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*2+j)
def cost0DataPart0 : Table Int := (.fork (.fork (.leaf (21397803878296064)) (.leaf (20185494500780548))) (.fork (.leaf (0)) (.leaf (-15183487911536402))))
def cost0DataTree : Table Int := cost0DataPart0
def cost0Data := cost0DataTree.get

def cost0 (i j : Nat) : Int := cost0Data (i*2+j)
def cost : Fin 1 → Entries := ![cost0]
noncomputable def overhead : Fin 1 → ℝ := ![((1698830011915355:ℝ)/18014398509481984)]
theorem overhead0_eq : overhead (0:Fin 1)=((1698830011915355:ℝ)/18014398509481984) := rfl
noncomputable def M := MultiCertificate.data 2 1 task cost base overhead
abbrev Preset := ArchiveModel.Preset 2 1
noncomputable abbrev L := @effective 2 1 (Fin 1) M

end SpectralMenus.PrimitiveSite4Data

namespace SpectralMenus.PrimitiveSite4Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite4Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataTree : Table Int := (.fork (.leaf (3393875704186642573364809391301436)) (.leaf (3738798651929637896315093007771483)))
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*1+j)
def posFactorDataTree : Table Int := (.fork (.leaf (3738798651929637896315093007771483)) (.leaf (-3393875704186642573364809391301436)))
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*1+j)
noncomputable def price : ℝ := ((8601875288277647:ℝ)/4503599627370496)
noncomputable def value : ℝ := ((196929416861771458243432445731874976221044970508108548202045687783:ℝ)/3369993333393829974333376885877453834204643052817571560137951281152)
def test (i : Nat) := decide (rowError 2 1 1 1 (priced task cost0 4503599627370496 8601875288277647 166153499473114484112975882535043072)
  negFactor posFactor (22216399642100416417154515397201275592588828474478399925586149507072) i≤(4460689194925779278616030333268063))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=2) (w:=1) (k:=1) (l:=1)
    task cost overhead (0:Fin 1) base 4503599627370496 8601875288277647 166153499473114484112975882535043072 5192296858534827628530496329220096 (22216399642100416417154515397201275592588828474478399925586149507072) 4460689194925779278616030333268063 negFactor posFactor 25497007655139256633371485528706441348465237372637396094495763681385
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 1 row0d1 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((8601875288277647:Int):ℝ)/((4503599627370496:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite4Floor

namespace SpectralMenus.PrimitiveSite4Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite4Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataTree : Table Int := (.fork (.leaf (24797108588852767505)) (.leaf (27317263283799095882)))
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*1+j)
def gDataTree : Table Int := (.leaf (1361129467683753853871881633738213282949))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*1+j)
def invDataTree : Table Int := (.leaf (1))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*1+j)
def denom : Int := 1361129467683753853871881633738213282949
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
def taskUDataTree : Table Int := (.fork (.leaf (329953910178847810277851859358572783)) (.leaf (453833098999834702209804233305812146)))
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*1+j)
def taskSmallDataTree : Table Int := (.leaf (20579381192302406319205315533156969124899258467053999187))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*1+j)
noncomputable def taskValue : ℝ := ((20579381192302406319205315533156969124899258467053999187:ℝ)/49039857307708443468129429594685476916072279428019781632)
theorem task_value : (matrix 2 1 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 task base)
  have v := trace_value (w:=1) (r:=1) (n:=2) task base denom u inv taskU taskSmall
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 1 inv taskSmall=(20579381192302406319205315533156969124899258467053999187) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataTree : Table Int := (.fork (.leaf (115832329487261618109738205017303756)) (.leaf (174905869291599540840387531442286326)))
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*1+j)
def cost0SmallDataTree : Table Int := (.leaf (7650256533715774670874280315862012704280485915602758312))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*1+j)
noncomputable def cost0Value : ℝ := ((956282066714471833859285039482751588035060739450344789:ℝ)/6129982163463555433516178699335684614509034928502472704)
theorem cost0_value : (matrix 2 1 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 cost0 base)
  have v := trace_value (w:=1) (r:=1) (n:=2) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 1 inv cost0Small=(7650256533715774670874280315862012704280485915602758312) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-20579381192302406319205315533156969124899258467053999187:ℝ)/49039857307708443468129429594685476916072279428019781632),((6137455856661419703423263735276089407583280959854161051:ℝ)/24519928653854221734064714797342738458036139714009890816)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 2 1 task base*P.val).trace) ((matrix 2 1 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite4Trial

namespace SpectralMenus.PrimitiveSite4Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite4Data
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
def cost0UDataTree : Table Int := (.fork (.leaf (-28279380144163717883421661008614)) (.leaf (-42701632515182241953166898241192)))
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*1+j)
def cost0SmallDataTree : Table Int := (.leaf (455990914330909169214245795712183449228475362092))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*1+j)
noncomputable def cost0Value : ℝ := ((113997728582727292303561448928045862307118840523:ℝ)/730750964815622569530070212413630639565738868736)
theorem cost0_value : (matrix 2 1 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 cost0 base)
  have v := trace_value (w:=1) (r:=1) (n:=2) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 1 inv cost0Small=(455990914330909169214245795712183449228475362092) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-76664184436868326607308099753956542471632204045:ℝ)/182687741203905642382517553103407659891434717184),((365820949325123606744094952106852357207200240261:ℝ)/1461501929631245139060140424827261279131477737472)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 2 1 task base*P.val).trace) ((matrix 2 1 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite4Saved

namespace SpectralMenus.PrimitiveSite4
open PrimitiveSite4Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((8601875288277647:ℝ)/4503599627370496)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 2 1 task base) (PackedBand.symmetric 2 1 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 2), J.card=1 ∧
    (∀ T : Finset (Fin 2), T.card=1 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((8421535932274241:ℝ)/144115188075855872)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((8421535932275455:ℝ)/144115188075855872) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite4Floor.value] : ((8421535932274241:ℝ)/144115188075855872)≤PrimitiveSite4Floor.value).trans (PrimitiveSite4Floor.floor P)) PrimitiveSite4Trial.P
  rw [PrimitiveSite4Trial.branch0]; norm_num [PrimitiveSite4Trial.line0,price,Line.eval]
theorem saved_enclosure : ((8421478911224381:ℝ)/144115188075855872)≤(branch M 0 PrimitiveSite4Saved.P).eval price ∧
    (branch M 0 PrimitiveSite4Saved.P).eval price≤((8421585938690267:ℝ)/144115188075855872) := by
  rw [PrimitiveSite4Saved.branch0]; norm_num [PrimitiveSite4Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 2) (Fin 1) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 2 1 PrimitiveSite4Saved.u PrimitiveSite4Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((8421478911224381:ℝ)/144115188075855872)≤x ∧ x≤((8421585938690267:ℝ)/144115188075855872) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite4Saved.P _ PrimitiveSite4Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite4
