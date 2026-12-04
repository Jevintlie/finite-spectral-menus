import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite2Data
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

end SpectralMenus.PrimitiveSite2Data

namespace SpectralMenus.PrimitiveSite2Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite2Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataTree : Table Int := (.fork (.leaf (1552011057036556562307000439471108)) (.leaf (2026560885271667153878878399754440)))
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*1+j)
def posFactorDataTree : Table Int := (.fork (.leaf (2026560885271667153878878399754440)) (.leaf (-1552011057036556562307000439471108)))
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*1+j)
noncomputable def price : ℝ := ((8286623314361713:ℝ)/36028797018963968)
noncomputable def value : ℝ := ((-307882365797349069458279405520721408203789773391607076153242235855:ℝ)/842498333348457493583344221469363458551160763204392890034487820288)
def test (i : Nat) := decide (rowError 2 1 1 1 (priced task cost0 36028797018963968 8286623314361713 20769187434139310514121985316880384)
  negFactor posFactor (-3921307509248091780203322423137393151311664605671572330505337569280) i≤(3425883862225524089972065470709136))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=2) (w:=1) (k:=1) (l:=1)
    task cost overhead (0:Fin 1) base 36028797018963968 8286623314361713 20769187434139310514121985316880384 5192296858534827628530496329220096 (-3921307509248091780203322423137393151311664605671572330505337569280) 3425883862225524089972065470709136 negFactor posFactor 6515687342876812907468309631097876914695863352830410687107066461264
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 1 row0d1 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((8286623314361713:Int):ℝ)/((36028797018963968:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite2Floor

namespace SpectralMenus.PrimitiveSite2Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite2Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataTree : Table Int := (.fork (.leaf (22431814812580513392)) (.leaf (29290666634575719753)))
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*1+j)
def gDataTree : Table Int := (.leaf (1361129467683753853830592016444285726673))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*1+j)
def invDataTree : Table Int := (.leaf (1))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*1+j)
def denom : Int := 1361129467683753853830592016444285726673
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
def taskUDataTree : Table Int := (.fork (.leaf (320983951152450520255573493191219770)) (.leaf (466191103993410851909732382934417932)))
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*1+j)
def taskSmallDataTree : Table Int := (.leaf (20855300765137978355754948168722569497313742528309970636))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*1+j)
noncomputable def taskValue : ℝ := ((579313910142721620993193004686738041592048403564165851:ℝ)/1362218258547456762962272620950329352144553074568986624)
theorem task_value : (matrix 2 1 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 task base)
  have v := trace_value (w:=1) (r:=1) (n:=2) task base denom u inv taskU taskSmall
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 1 inv taskSmall=(20855300765137978355754948168722569497313742528309970636) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataTree : Table Int := (.fork (.leaf (35257091226931337819321280082940382)) (.leaf (250653401235785046037304250745269060)))
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*1+j)
def cost0SmallDataTree : Table Int := (.leaf (8132685757652710379631723821096407250018728355630337924))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*1+j)
noncomputable def cost0Value : ℝ := ((225907937712575288323103439474900201389409120989731609:ℝ)/1362218258547456762962272620950329352144553074568986624)
theorem cost0_value : (matrix 2 1 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 cost0 base)
  have v := trace_value (w:=1) (r:=1) (n:=2) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 1 inv cost0Small=(8132685757652710379631723821096407250018728355630337924) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-579313910142721620993193004686738041592048403564165851:ℝ)/1362218258547456762962272620950329352144553074568986624),((708741163181098617525760160761540364683639880284103653:ℝ)/2724436517094913525924545241900658704289106149137973248)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 2 1 task base*P.val).trace) ((matrix 2 1 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite2Trial

namespace SpectralMenus.PrimitiveSite2Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite2Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataTree : Table Int := (.fork (.leaf (2738258917939697)) (.leaf (3575521186968064)))
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*1+j)
def gDataTree : Table Int := (.leaf (20282413660133793548684284359905))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*1+j)
def invDataTree : Table Int := (.leaf (1))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*1+j)
def denom : Int := 20282413660133793548684284359905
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
def taskUDataTree : Table Int := (.fork (.leaf (39182615142925493919472327120139)) (.leaf (56908099440005033121584734531450)))
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*1+j)
def taskSmallDataTree : Table Int := (.leaf (310768260601138163342733002126306997156429870683))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*1+j)
noncomputable def taskValue : ℝ := ((310768260601138163342733002126306997156429870683:ℝ)/730750964815622484218995834869147394989138903040)
theorem task_value : (matrix 2 1 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 task base)
  have v := trace_value (w:=1) (r:=1) (n:=2) task base denom u inv taskU taskSmall
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 1 inv taskSmall=(310768260601138163342733002126306997156429870683) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataTree : Table Int := (.fork (.leaf (4303844574296944922219516986880)) (.leaf (30597342077774055472489892068878)))
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*1+j)
def cost0SmallDataTree : Table Int := (.leaf (121186485650985568698263692573379160588054487552))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*1+j)
noncomputable def cost0Value : ℝ := ((236692354787081188863796274557381173023543921:ℝ)/1427247978155512664490226239978803505838161920)
theorem cost0_value : (matrix 2 1 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 cost0 base)
  have v := trace_value (w:=1) (r:=1) (n:=2) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 1 inv cost0Small=(121186485650985568698263692573379160588054487552) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-310768260601138163342733002126306997156429870683:ℝ)/730750964815622484218995834869147394989138903040),((95049615865410035860786666715110022513243085051:ℝ)/365375482407811242109497917434573697494569451520)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 2 1 task base*P.val).trace) ((matrix 2 1 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite2Saved

namespace SpectralMenus.PrimitiveSite2
open PrimitiveSite2Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((8286623314361713:ℝ)/36028797018963968)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 2 1 task base) (PackedBand.symmetric 2 1 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 2), J.card=1 ∧
    (∀ T : Finset (Fin 2), T.card=1 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-6583176977302827:ℝ)/18014398509481984)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-6583176977302787:ℝ)/18014398509481984) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite2Floor.value] : ((-6583176977302827:ℝ)/18014398509481984)≤PrimitiveSite2Floor.value).trans (PrimitiveSite2Floor.floor P)) PrimitiveSite2Trial.P
  rw [PrimitiveSite2Trial.branch0]; norm_num [PrimitiveSite2Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-1645794990929251:ℝ)/4503599627370496)≤(branch M 0 PrimitiveSite2Saved.P).eval price ∧
    (branch M 0 PrimitiveSite2Saved.P).eval price≤((-102862137194561:ℝ)/281474976710656) := by
  rw [PrimitiveSite2Saved.branch0]; norm_num [PrimitiveSite2Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 2) (Fin 1) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 2 1 PrimitiveSite2Saved.u PrimitiveSite2Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-1645794990929251:ℝ)/4503599627370496)≤x ∧ x≤((-102862137194561:ℝ)/281474976710656) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite2Saved.P _ PrimitiveSite2Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite2
