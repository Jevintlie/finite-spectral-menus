import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite1Data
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

end SpectralMenus.PrimitiveSite1Data

namespace SpectralMenus.PrimitiveSite1Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite1Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataTree : Table Int := (.fork (.leaf (1098634154754714131854974890966991)) (.leaf (1673584352618218090036593107230854)))
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*1+j)
def posFactorDataTree : Table Int := (.fork (.leaf (1673584352618218090036593107230854)) (.leaf (-1098634154754714131854974890966991)))
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*1+j)
noncomputable def price : ℝ := ((0:ℝ)/1)
noncomputable def value : ℝ := ((-2876891418715499371432107765790595077733901851804074099337153357375:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
def test (i : Nat) := decide (rowError 2 1 1 1 (priced task cost0 1 0 748288838313422294120286634350736906063837462003712)
  negFactor posFactor (-7499684083539852178034835792129521715116622234288060277860841029632) i≤(1618227427830850047191540671236471))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=2) (w:=1) (k:=1) (l:=1)
    task cost overhead (0:Fin 1) base 1 0 748288838313422294120286634350736906063837462003712 5192296858534827628530496329220096 (-7499684083539852178034835792129521715116622234288060277860841029632) 1618227427830850047191540671236471 negFactor posFactor 4007881591322145307693595271032856977591557342078188927947101163397
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 1 row0d1 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((0:Int):ℝ)/((1:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite1Floor

namespace SpectralMenus.PrimitiveSite1Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite1Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataTree : Table Int := (.fork (.leaf (20246286280140503748)) (.leaf (30841811871975813886)))
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*1+j)
def gDataTree : Table Int := (.leaf (1361129467683753853839056790335312468500))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*1+j)
def invDataTree : Table Int := (.leaf (1))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*1+j)
def denom : Int := 1361129467683753853839056790335312468500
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
def taskUDataTree : Table Int := (.fork (.leaf (311357669808229615118878380628461816)) (.leaf (474301041892387017093591945305427280)))
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*1+j)
def taskSmallDataTree : Table Int := (.leaf (20932140023181996158393913574592400307697183291610096448))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*1+j)
noncomputable def taskValue : ℝ := ((327064687862218689974904899603006254807768488931407757:ℝ)/766247770432944429171043593352235702832140147228672000)
theorem task_value : (matrix 2 1 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 task base)
  have v := trace_value (w:=1) (r:=1) (n:=2) task base denom u inv taskU taskSmall
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 1 inv taskSmall=(20932140023181996158393913574592400307697183291610096448) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataTree : Table Int := (.fork (.leaf (1036625207477468446410755796137460940)) (.leaf (180938066479497041568586724819074796)))
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*1+j)
def cost0SmallDataTree : Table Int := (.leaf (26568268522638573455156965119717298278411357724883020376))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*1+j)
noncomputable def cost0Value : ℝ := ((3321033565329821681894620639964662284801419715610377547:ℝ)/6129982163463555433368348746817885622657121177829376000)
theorem cost0_value : (matrix 2 1 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 cost0 base)
  have v := trace_value (w:=1) (r:=1) (n:=2) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 1 inv cost0Small=(26568268522638573455156965119717298278411357724883020376) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-327064687862218689974904899603006254807768488931407757:ℝ)/766247770432944429171043593352235702832140147228672000),((6138308781125533999445208681466258432298807174545205547:ℝ)/6129982163463555433368348746817885622657121177829376000)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 2 1 task base*P.val).trace) ((matrix 2 1 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite1Trial

namespace SpectralMenus.PrimitiveSite1Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite1Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataTree : Table Int := (.fork (.leaf (2471470740328264)) (.leaf (3764869989765259)))
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*1+j)
def gDataTree : Table Int := (.leaf (20282413660133798749508400590777))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*1+j)
def invDataTree : Table Int := (.leaf (1))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*1+j)
def denom : Int := 20282413660133798749508400590777
theorem gram_ok : (ints 2 1 u)ᵀ*ints 2 1 u=ints 1 1 g :=
  checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 1 1 inv)ᵀ=ints 1 1 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 1 1 inv*ints 1 1 g=ints 1 1 (diagonalScaled denom) :=
  checked_mul (depth:=0) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 2 1 u)=realMat (ints 2 1 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 4503599627370496
theorem archived_span : P.val*basis 2 1 u originalScale=basis 2 1 u originalScale := by
  have eq : basis 2 1 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 2 1 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataTree : Table Int := (.fork (.leaf (38007531853515216524790638804662)) (.leaf (57898082192686919946259705002388)))
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*1+j)
def taskSmallDataTree : Table Int := (.leaf (311913255000266656881358923303563092970608005260))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*1+j)
noncomputable def taskValue : ℝ := ((77978313750066664220339730825890773242652001315:ℝ)/182687741203905667899608062470975482450919030784)
theorem task_value : (matrix 2 1 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 task base)
  have v := trace_value (w:=1) (r:=1) (n:=2) task base denom u inv taskU taskSmall
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 1 inv taskSmall=(311913255000266656881358923303563092970608005260) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataTree : Table Int := (.fork (.leaf (126541175676268262123143315666062)) (.leaf (22087168527014606627795885445018)))
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*1+j)
def cost0SmallDataTree : Table Int := (.leaf (395898131076880667477637399475857990664255206030))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*1+j)
noncomputable def cost0Value : ℝ := ((197949065538440333738818699737928995332127603015:ℝ)/365375482407811335799216124941950964901838061568)
theorem cost0_value : (matrix 2 1 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 cost0 base)
  have v := trace_value (w:=1) (r:=1) (n:=2) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 1 inv cost0Small=(395898131076880667477637399475857990664255206030) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-77978313750066664220339730825890773242652001315:ℝ)/182687741203905667899608062470975482450919030784),((365871787594995146658710459035285422609649713319:ℝ)/365375482407811335799216124941950964901838061568)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 2 1 task base*P.val).trace) ((matrix 2 1 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite1Saved

namespace SpectralMenus.PrimitiveSite1
open PrimitiveSite1Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((0:ℝ)/1)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 2 1 task base) (PackedBand.symmetric 2 1 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 2), J.card=1 ∧
    (∀ T : Finset (Fin 2), T.card=1 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-3844626929354939:ℝ)/9007199254740992)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-1922313464677459:ℝ)/4503599627370496) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite1Floor.value] : ((-3844626929354939:ℝ)/9007199254740992)≤PrimitiveSite1Floor.value).trans (PrimitiveSite1Floor.floor P)) PrimitiveSite1Trial.P
  rw [PrimitiveSite1Trial.branch0]; norm_num [PrimitiveSite1Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-7689257103239417:ℝ)/18014398509481984)≤(branch M 0 PrimitiveSite1Saved.P).eval price ∧
    (branch M 0 PrimitiveSite1Saved.P).eval price≤((-7689253689881999:ℝ)/18014398509481984) := by
  rw [PrimitiveSite1Saved.branch0]; norm_num [PrimitiveSite1Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 2) (Fin 1) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 2 1 PrimitiveSite1Saved.u PrimitiveSite1Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-7689257103239417:ℝ)/18014398509481984)≤x ∧ x≤((-7689253689881999:ℝ)/18014398509481984) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite1Saved.P _ PrimitiveSite1Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite1
