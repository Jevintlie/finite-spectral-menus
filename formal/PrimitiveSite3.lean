import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite3Data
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

end SpectralMenus.PrimitiveSite3Data

namespace SpectralMenus.PrimitiveSite3Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite3Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataTree : Table Int := (.fork (.leaf (893146928157690135626006820781976)) (.leaf (2589105257917734008178932729704606)))
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*1+j)
def posFactorDataTree : Table Int := (.fork (.leaf (2589105257917734008178932729704606)) (.leaf (-893146928157690135626006820781976)))
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*1+j)
noncomputable def price : ℝ := ((8286623314361713:ℝ)/36028797018963968)
noncomputable def value : ℝ := ((-775929953621491211738098487090341848764376121214275359588445976661:ℝ)/3369993333393829974333376885877453834204643052817571560137951281152)
def test (i : Nat) := decide (rowError 2 1 1 1 (priced task cost0 36028797018963968 8286623314361713 20769187434139310514121985316880384)
  negFactor posFactor (-1556078866856679065209251917767934537125648072245497967584105988096) i≤(3313026510203372744774769079416548))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=2) (w:=1) (k:=1) (l:=1)
    task cost overhead (0:Fin 1) base 36028797018963968 8286623314361713 20769187434139310514121985316880384 5192296858534827628530496329220096 (-1556078866856679065209251917767934537125648072245497967584105988096) 3313026510203372744774769079416548 negFactor posFactor 7501177471854774044495156040673965539739280104320314609160144079812
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 1 row0d1 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((8286623314361713:Int):ℝ)/((36028797018963968:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite3Floor

namespace SpectralMenus.PrimitiveSite3Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite3Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataTree : Table Int := (.fork (.leaf (12031171199825390997)) (.leaf (34876645298024950890)))
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*1+j)
def gDataTree : Table Int := (.leaf (1361129467683753853868521314090840446109))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*1+j)
def invDataTree : Table Int := (.leaf (1))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*1+j)
def denom : Int := 1361129467683753853868521314090840446109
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
def taskUDataTree : Table Int := (.fork (.leaf (266349048387076046064958671834900123)) (.leaf (482962791231239982959797691665105818)))
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*1+j)
def taskSmallDataTree : Table Int := (.leaf (20048612961971520769720269914703215412437895245021670651))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*1+j)
noncomputable def taskValue : ℝ := ((2227623662441280085524474434967023934715321693891296739:ℝ)/5448873034189827052000929035576827155554138687346311168)
theorem task_value : (matrix 2 1 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 task base)
  have v := trace_value (w:=1) (r:=1) (n:=2) task base denom u inv taskU taskSmall
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 1 inv taskSmall=(20048612961971520769720269914703215412437895245021670651) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataTree : Table Int := (.fork (.leaf (524888099274840375737803364538330252)) (.leaf (264423290616879597687635283735741534)))
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*1+j)
def cost0SmallDataTree : Table Int := (.leaf (15537215898508029162035110275931131277708075407496806504))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*1+j)
noncomputable def cost0Value : ℝ := ((215794665257055960583820976054599045523723269548566757:ℝ)/681109129273728381500116129447103394444267335918288896)
theorem cost0_value : (matrix 2 1 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 cost0 base)
  have v := trace_value (w:=1) (r:=1) (n:=2) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 1 inv cost0Small=(15537215898508029162035110275931131277708075407496806504) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-2227623662441280085524474434967023934715321693891296739:ℝ)/5448873034189827052000929035576827155554138687346311168),((528825244789912884762884744632056579375053156696151645:ℝ)/681109129273728381500116129447103394444267335918288896)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 2 1 task base*P.val).trace) ((matrix 2 1 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite3Trial

namespace SpectralMenus.PrimitiveSite3Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite3Data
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
def cost0UDataTree : Table Int := (.fork (.leaf (143481063020934105825551065750280)) (.leaf (18823065060893270493085764393994)))
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*1+j)
def cost0SmallDataTree : Table Int := (.leaf (460190568301442697811784968783858940658292272776))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*1+j)
noncomputable def cost0Value : ℝ := ((57523821037680337226473121097982367582286534097:ℝ)/91343870601952810527374479358643424373642362880)
theorem cost0_value : (matrix 2 1 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 2 1 cost0 base)
  have v := trace_value (w:=1) (r:=1) (n:=2) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=1) (by decide) (by decide)) (checked_mul (depth:=0) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 1 inv cost0Small=(460190568301442697811784968783858940658292272776) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-310768260601138163342733002126306997156429870683:ℝ)/730750964815622484218995834869147394989138903040),((99504501551819029691744221571525650324451493737:ℝ)/91343870601952810527374479358643424373642362880)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 2 1 task base*P.val).trace) ((matrix 2 1 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite3Saved

namespace SpectralMenus.PrimitiveSite3
open PrimitiveSite3Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((8286623314361713:ℝ)/36028797018963968)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 2 1 task base) (PackedBand.symmetric 2 1 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 2), J.card=1 ∧
    (∀ T : Finset (Fin 2), T.card=1 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-8295512790172021:ℝ)/36028797018963968)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-8295512790171947:ℝ)/36028797018963968) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite3Floor.value] : ((-8295512790172021:ℝ)/36028797018963968)≤PrimitiveSite3Floor.value).trans (PrimitiveSite3Floor.floor P)) PrimitiveSite3Trial.P
  rw [PrimitiveSite3Trial.branch0]; norm_num [PrimitiveSite3Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-6295112918635863:ℝ)/36028797018963968)≤(branch M 0 PrimitiveSite3Saved.P).eval price ∧
    (branch M 0 PrimitiveSite3Saved.P).eval price≤((-6295106457635049:ℝ)/36028797018963968) := by
  rw [PrimitiveSite3Saved.branch0]; norm_num [PrimitiveSite3Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 2) (Fin 1) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 2 1 PrimitiveSite3Saved.u PrimitiveSite3Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-6295112918635863:ℝ)/36028797018963968)≤x ∧ x≤((-6295106457635049:ℝ)/36028797018963968) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite3Saved.P _ PrimitiveSite3Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite3
