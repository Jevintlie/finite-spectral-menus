import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite11Data
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame
open scoped Matrix
def base : Int := 72057594037927936
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (20044890955325448)) (.leaf (69068949016828960))) (.fork (.leaf (41583298379076616)) (.leaf (20943015465533680))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2519209192349799))) (.fork (.leaf (0)) (.leaf (4222614690170382))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (31757841238043748))) (.fork (.leaf (11164757221183536)) (.leaf (16520812980253564))))
def taskDataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-9451496866372346))))
def taskDataTree : Table Int := (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3))
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*4+j)
def cost0DataPart0 : Table Int := (.fork (.fork (.leaf (59162935108613728)) (.leaf (49525988993188200))) (.fork (.leaf (121039583921632304)) (.leaf (22981163474168088))))
def cost0DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (37549251007111344))) (.fork (.leaf (0)) (.leaf (20755386710254120))))
def cost0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (63210632357352088))) (.fork (.leaf (38111416424386600)) (.leaf (6583980853434938))))
def cost0DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-5771668514934602))))
def cost0DataTree : Table Int := (.fork (.fork cost0DataPart0 cost0DataPart1) (.fork cost0DataPart2 cost0DataPart3))
def cost0Data := cost0DataTree.get

def cost0 (i j : Nat) : Int := cost0Data (i*4+j)
def cost : Fin 1 → Entries := ![cost0]
noncomputable def overhead : Fin 1 → ℝ := ![((1092598223151459:ℝ)/9007199254740992)]
theorem overhead0_eq : overhead (0:Fin 1)=((1092598223151459:ℝ)/9007199254740992) := rfl
noncomputable def M := MultiCertificate.data 4 3 task cost base overhead
abbrev Preset := ArchiveModel.Preset 4 2
noncomputable abbrev L := @effective 4 2 (Fin 1) M

end SpectralMenus.PrimitiveSite11Data

namespace SpectralMenus.PrimitiveSite11Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite11Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-1779259297081427893411367467084574)) (.leaf (4654924507259544367601838427330533))) (.fork (.leaf (-1579807764960994508379698468371003)) (.leaf (1296422266958366012430201408695989))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (1176605154848936686129593611385622)) (.leaf (-630374308108279862589642016115790))) (.fork (.leaf (-705837181045720220559944915100360)) (.leaf (3018108772602840796891057556056461))))
def negFactorDataTree : Table Int := (.fork negFactorDataPart0 negFactorDataPart1)
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*2+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (2580111359481801624331214346974536)) (.leaf (776152835595165896859526585426700))) (.fork (.leaf (-1622726728945283869376766744541137)) (.leaf (-1223244971289876120895767613886774))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (3964420558354002944672395918478876)) (.leaf (3749390655753318887365177253716516))) (.fork (.leaf (7371821809223864059641906892051678)) (.leaf (961618026109351632250195022530052))))
def posFactorDataTree : Table Int := (.fork posFactorDataPart0 posFactorDataPart1)
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*2+j)
noncomputable def price : ℝ := ((8601875288277647:ℝ)/4503599627370496)
noncomputable def value : ℝ := ((-7561047391335904565219801676712277252691702862505608906185056351:ℝ)/842498333348457493583344221469363458551160763204392890034487820288)
def test (i : Nat) := decide (rowError 4 3 2 2 (priced task cost0 4503599627370496 8601875288277647 83076749736557242056487941267521536)
  negFactor posFactor (16955644866674328074027226489073681267441743770343548153389076654108) i≤(9923933902113901877316899673775436))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem row2d0 : testBlock test 2 0=true := by decide
theorem row3d0 : testBlock test 3 0=true := by decide
theorem row2d1 : testBlock test 2 1=true := Bool.and_eq_true_iff.mpr ⟨row2d0,row3d0⟩
theorem row0d2 : testBlock test 0 2=true := Bool.and_eq_true_iff.mpr ⟨row0d1,row2d1⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=4) (w:=3) (k:=2) (l:=2)
    task cost overhead (0:Fin 1) base 4503599627370496 8601875288277647 83076749736557242056487941267521536 5192296858534827628530496329220096 (16955644866674328074027226489073681267441743770343548153389076654108) 9923933902113901877316899673775436 negFactor posFactor 40399547231181608336741521890114762910428316484086515925421746364800
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 2 row0d2 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((8601875288277647:Int):ℝ)/((4503599627370496:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite11Floor

namespace SpectralMenus.PrimitiveSite11Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite11Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (-12187389418169242133)) (.leaf (31884828577380382873))) (.fork (.leaf (-10821206593670578208)) (.leaf (8880101424072695068))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (12862887355639459483)) (.leaf (-6891380412256480898))) (.fork (.leaf (-7716355919228360747)) (.leaf (32994580220109506683))))
def uDataTree : Table Int := (.fork uDataPart0 uDataPart1)
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*2+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853843492318717610139706)) (.leaf (7887114652547083627))) (.fork (.leaf (7887114652547083627)) (.leaf (1361129467683753853876729289613829574191))))
def gDataTree : Table Int := gDataPart0
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*2+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853876729289613829574191)) (.leaf (-7887114652547083627))) (.fork (.leaf (-7887114652547083627)) (.leaf (1361129467683753853843492318717610139706))))
def invDataTree : Table Int := invDataPart0
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*2+j)
def denom : Int := 1852673427797059126795136355538609059569187123119761232632756878956775070452717
theorem gram_ok : (ints 4 2 u)ᵀ*ints 4 2 u=ints 2 2 g :=
  checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 2 2 inv)ᵀ=ints 2 2 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 2 2 inv*ints 2 2 g=ints 2 2 (diagonalScaled denom) :=
  checked_mul (depth:=1) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 4 2 u)=realMat (ints 4 2 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 1
theorem archived_span : P.val*basis 4 2 u originalScale=basis 4 2 u originalScale := by
  have eq : basis 4 2 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 4 2 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-368716733909949657389273493179881073)) (.leaf (1974597349835344034400191885422299581))) (.fork (.leaf (464039863966062982529993164345897564)) (.leaf (782234678261491814854580157299718174))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-157525066496171558576517242461265828)) (.leaf (-143533615323920469304620028568903707))) (.fork (.leaf (-256792482009247166387781505633983062)) (.leaf (422998059468429342241841085309710496))))
def taskUDataTree : Table Int := (.fork taskUDataPart0 taskUDataPart1)
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*2+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (69378244474718952368873680849889371923260629461789405442)) (.leaf (3878344778606069972512346912799710716929849834267067537))) (.fork (.leaf (3878344778606069972512346912799710716929849834267067537)) (.leaf (14901063153760892305971499668842670981752634330479354044))))
def taskSmallDataTree : Table Int := taskSmallDataPart0
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*2+j)
noncomputable def taskValue : ℝ := ((199158071404701573602419945486603767263663413766662473935480562896524889647359689496881601363:ℝ)/231769426640723750262128361512747499554340122514152925443925643491581173584436787189972467712)
theorem task_value : (matrix 4 3 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 task base)
  have v := trace_value (w:=3) (r:=2) (n:=4) task base denom u inv taskU taskSmall
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 2 inv taskSmall=(114715049129108106394993888600283769943870126329597584986836804228398336436879181150203802385088) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (12545189775776669206807354826653752)) (.leaf (495951430885973595634579690974029328))) (.fork (.leaf (425497099194970580077262929204819952)) (.leaf (259747407623245014802416604419375964))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (17724963509413780610396216238740346)) (.leaf (-128830697164679906923504292602327530))) (.fork (.leaf (-194554895286800504200474720236774352)) (.leaf (478484852052618526940289056441759374))))
def cost0UDataTree : Table Int := (.fork cost0UDataPart0 cost0UDataPart1)
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*2+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (13362624552321606366054246516025900791083938445775705864)) (.leaf (2030547004505795881960589321735172853174655244658496940))) (.fork (.leaf (2030547004505795881960589321735172853174655244658496940)) (.leaf (18404477204960938911382861525620646005079342445632980444))))
def cost0SmallDataTree : Table Int := cost0SmallDataPart0
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*2+j)
noncomputable def cost0Value : ℝ := ((16230907772051663841694353718960078992487731552978992210482486977637257854915971303185803477:ℝ)/50112308462859189245865591678431891795532999462519551447335274268449983477716062095129182208)
theorem cost0_value : (matrix 4 3 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 cost0 base)
  have v := trace_value (w:=3) (r:=2) (n:=4) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 2 inv cost0Small=(43239138304745632474273758307309650435987316857136035248725345308425654925496147551686980462728) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-199158071404701573602419945486603767263663413766662473935480562896524889647359689496881601363:ℝ)/231769426640723750262128361512747499554340122514152925443925643491581173584436787189972467712),((2788708702471544193148360448124306054109959381745655877451240186796445242343945585239662771:ℝ)/6264038557857398655733198959803986474441624932814943930916909283556247934714507761891147776)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 4 3 task base*P.val).trace) ((matrix 4 3 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite11Trial

namespace SpectralMenus.PrimitiveSite11Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite11Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (5328249330805091)) (.leaf (-25713278892271552))) (.fork (.leaf (-22961022026523952)) (.leaf (-9016817033914036))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-11102843612567526)) (.leaf (5543715130074326))) (.fork (.leaf (-19607874906429996)) (.leaf (27560838197954180))))
def uDataTree : Table Int := (.fork uDataPart0 uDataPart1)
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*2+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1298074474248563037685154607514585)) (.leaf (430661340600944894))) (.fork (.leaf (430661340600944894)) (.leaf (1298074474248563849017203222147368))))
def gDataTree : Table Int := gDataPart0
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*2+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (185439210606937692716743317449624)) (.leaf (-61523048657277842))) (.fork (.leaf (-61523048657277842)) (.leaf (185439210606937576812164943930655))))
def invDataTree : Table Int := invDataPart0
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*2+j)
def denom : Int := 240713905813669199718457788524066561950895098103664801072493527292
theorem gram_ok : (ints 4 2 u)ᵀ*ints 4 2 u=ints 2 2 g :=
  checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 2 2 inv)ᵀ=ints 2 2 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 2 2 inv*ints 2 2 g=ints 2 2 (diagonalScaled denom) :=
  checked_mul (depth:=1) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 4 2 u)=realMat (ints 4 2 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 36028797018963968
theorem archived_span : P.val*basis 4 2 u originalScale=basis 4 2 u originalScale := by
  have eq : basis 4 2 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 4 2 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-129104770267786929297076480768096)) (.leaf (-2640723814248543848649791100195611))) (.fork (.leaf (-1749979192661408744870368866063304)) (.leaf (-760959091043349641534261728946958))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-687997850208682756623043723893310)) (.leaf (187551867146528526191759035486198))) (.fork (.leaf (-646885440994840480205374855314864)) (.leaf (690935732491675475261261521637788))))
def taskUDataTree : Table Int := (.fork taskUDataPart0 taskUDataPart1)
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*2+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (114256505190341450145232727826466588535890463341432)) (.leaf (134712225574676006092838358209119270319423549654))) (.fork (.leaf (134712225574676006092838358209119270319423549654)) (.leaf (40405283394429217936663222101461522604722616617992))))
def taskSmallDataTree : Table Int := taskSmallDataPart0
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*2+j)
noncomputable def taskValue : ℝ := ((896261249569279847988478431665988898406093858545098286110316773704530235541357281:ℝ)/542039528262668639300888092615560392871118060536176017855063221805160040985788416)
theorem task_value : (matrix 4 3 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 task base)
  have v := trace_value (w:=3) (r:=2) (n:=4) task base denom u inv taskU taskSmall
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 2 inv taskSmall=(28680359986216955135631309813311644748995003473443145155530136758544967537323432992) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (-1473314486943626109744351950766168)) (.leaf (-2584151068424430902149625683235640))) (.fork (.leaf (-4388625566642552641262481125793704)) (.leaf (-883830462504286974491690327107966))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-1355070373068910250674620405832744)) (.leaf (-1200311628206916317832401055752552))) (.fork (.leaf (-1874016522836802696227499350228096)) (.leaf (326992749041244526998857435760760))))
def cost0UDataTree : Table Int := (.fork cost0UDataPart0 cost0UDataPart1)
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*2+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (167333476064282663099193580551208587644142661160976)) (.leaf (63724695714626956340026684605487646944425396629032))) (.fork (.leaf (63724695714626956340026684605487646944425396629032)) (.leaf (54148624502709729915954398105386913276853916035808))))
def cost0SmallDataTree : Table Int := cost0SmallDataPart0
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*2+j)
noncomputable def cost0Value : ℝ := ((160435413643396259436632915525142993728265295799930861110387687109645190882924021:ℝ)/67754941032833579912611011576945049108889757567022002231882902725645005123223552)
theorem cost0_value : (matrix 4 3 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 cost0 base)
  have v := trace_value (w:=3) (r:=2) (n:=4) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 2 inv cost0Small=(41071465892709442415778026374436606394435915724782300444259247900069168866028549376) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-896261249569279847988478431665988898406093858545098286110316773704530235541357281:ℝ)/542039528262668639300888092615560392871118060536176017855063221805160040985788416),((1349234205592135731538776225041659653954455865112945751908885969178131526879921925:ℝ)/542039528262668639300888092615560392871118060536176017855063221805160040985788416)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 4 3 task base*P.val).trace) ((matrix 4 3 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite11Saved

namespace SpectralMenus.PrimitiveSite11
open PrimitiveSite11Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((8601875288277647:ℝ)/4503599627370496)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 4 3 task base) (PackedBand.symmetric 4 3 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 4), J.card=2 ∧
    (∀ T : Finset (Fin 4), T.card=2 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-5173478563586721:ℝ)/576460752303423488)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-5173478563528703:ℝ)/576460752303423488) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite11Floor.value] : ((-5173478563586721:ℝ)/576460752303423488)≤PrimitiveSite11Floor.value).trans (PrimitiveSite11Floor.floor P)) PrimitiveSite11Trial.P
  rw [PrimitiveSite11Trial.branch0]; norm_num [PrimitiveSite11Trial.line0,price,Line.eval]
theorem saved_enclosure : ((3491230093753013:ℝ)/1125899906842624)≤(branch M 0 PrimitiveSite11Saved.P).eval price ∧
    (branch M 0 PrimitiveSite11Saved.P).eval price≤((6982469578131513:ℝ)/2251799813685248) := by
  rw [PrimitiveSite11Saved.branch0]; norm_num [PrimitiveSite11Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 4) (Fin 2) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 4 2 PrimitiveSite11Saved.u PrimitiveSite11Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((3491230093753013:ℝ)/1125899906842624)≤x ∧ x≤((6982469578131513:ℝ)/2251799813685248) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite11Saved.P _ PrimitiveSite11Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite11
