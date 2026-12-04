import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite7Data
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

end SpectralMenus.PrimitiveSite7Data

namespace SpectralMenus.PrimitiveSite7Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite7Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (414291877460002630585622446234341)) (.leaf (4154597867444474960912864058346834))) (.fork (.leaf (2688642964977649959407618917603039)) (.leaf (1041132055925864115842124725482844))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (1262872475111839414638006499147407)) (.leaf (-481163135612076192109178196044252))) (.fork (.leaf (964986482192673163894205892589909)) (.leaf (-1074467529722601811332257276011607))))
def negFactorDataTree : Table Int := (.fork negFactorDataPart0 negFactorDataPart1)
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*2+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-581590252949341378930089423049869)) (.leaf (-1013596009366469026651708280780354))) (.fork (.leaf (1294576621749561755054496612617075)) (.leaf (933001346515701052810416695163655))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (1832388365356290006417255073516480)) (.leaf (-228377977508377984435458222412842))) (.fork (.leaf (-595823828771771390761999658103543)) (.leaf (1720850470028284901122074369848166))))
def posFactorDataTree : Table Int := (.fork posFactorDataPart0 posFactorDataPart1)
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*2+j)
noncomputable def price : ℝ := ((0:ℝ)/1)
noncomputable def value : ℝ := ((-48515309944082048885357656219589694057003347559147944458087866100053:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
def test (i : Nat) := decide (rowError 4 3 2 2 (priced task cost0 1 0 374144419156711147060143317175368453031918731001856)
  negFactor posFactor (-9429093779234190693011388297999691226305683825580198523625926109283) i≤(6972056479734219841470955131787955))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem row2d0 : testBlock test 2 0=true := by decide
theorem row3d0 : testBlock test 3 0=true := by decide
theorem row2d1 : testBlock test 2 1=true := Bool.and_eq_true_iff.mpr ⟨row2d0,row3d0⟩
theorem row0d2 : testBlock test 0 2=true := Bool.and_eq_true_iff.mpr ⟨row0d1,row2d1⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=4) (w:=3) (k:=2) (l:=2)
    task cost overhead (0:Fin 1) base 1 0 374144419156711147060143317175368453031918731001856 5192296858534827628530496329220096 (-9429093779234190693011388297999691226305683825580198523625926109283) 6972056479734219841470955131787955 negFactor posFactor 29657122385613667499334879623590297660279020439547864468925750305577
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 2 row0d2 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((0:Int):ℝ)/((1:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite7Floor

namespace SpectralMenus.PrimitiveSite7Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite7Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (3012374964583459067)) (.leaf (30208669985353097249))) (.fork (.leaf (19549504098554390340)) (.leaf (7570218753321244335))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (23556314147091701625)) (.leaf (-8975118392277875375))) (.fork (.leaf (17999857602577352651)) (.leaf (-20042003582945865142))))
def uDataTree : Table Int := (.fork uDataPart0 uDataPart1)
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*2+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853867746843577970786315)) (.leaf (21545038976033861270))) (.fork (.leaf (21545038976033861270)) (.leaf (1361129467683753853888967475704526439215))))
def gDataTree : Table Int := gDataPart0
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*2+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (272225893536750770777793495140905287843)) (.leaf (-4309007795206772254))) (.fork (.leaf (-4309007795206772254)) (.leaf (272225893536750770773549368715594157263))))
def invDataTree : Table Int := invDataPart0
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*2+j)
def denom : Int := 370534685559411825368961531953951813043048379661909579651382719611434999065965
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (283200255027514140308355055016322297)) (.leaf (2839986105473751821901198648428862833))) (.fork (.leaf (1837893559554792732331130507543345574)) (.leaf (711693566292500394561114099285696934))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (839964521840276215273262732398470443)) (.leaf (-320032284412385609786774933981226765))) (.fork (.leaf (641833934202672840248252820737625272)) (.leaf (-714652209643275119948241121324448628))))
def taskUDataTree : Table Int := (.fork taskUDataPart0 taskUDataPart1)
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*2+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (127962892038841997340847500929146587291364297686791287366)) (.leaf (910052070823425872110003054126337296))) (.fork (.leaf (910052070823425872110003054126337296)) (.leaf (48534777357214333851504991144773292296540320314250702998))))
def taskSmallDataTree : Table Int := taskSmallDataPart0
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*2+j)
noncomputable def taskValue : ℝ := ((12011808939623866381438333522280695439021855538590156454756323278821642900583710590590740123911:ℝ)/6674959487252844007728256545348258952557830994054110485987651430795291755253534175235995074560)
theorem task_value : (matrix 4 3 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 task base)
  have v := trace_value (w:=3) (r:=2) (n:=4) task base denom u inv taskU taskSmall
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 2 inv taskSmall=(48047235758495465525753334089122781756087422154360625819025293115286571602334842362362960495644) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (2013900374784025026674562598082828762)) (.leaf (2894805372536585274261796446984223998))) (.fork (.leaf (4547701668820037440603583409710461672)) (.leaf (761236827317518596634943836540331508))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (1858327581679703982545348060974474084)) (.leaf (1445846551549615233860635269808213092))) (.fork (.leaf (2093157328877748038683758428279944864)) (.leaf (-282045799761287906667410886029296376))))
def cost0UDataTree : Table Int := (.fork cost0UDataPart0 cost0UDataPart1)
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*2+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (188182884960427284661654847926105364110379612720154922216)) (.leaf (88060120185436309790810758803814773328770610843765487336))) (.fork (.leaf (88060120185436309790810758803814773328770610843765487336)) (.leaf (74128001113989029023510628460074351059035793980213336856))))
def cost0SmallDataTree : Table Int := cost0SmallDataPart0
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*2+j)
noncomputable def cost0Value : ℝ := ((1115747114781637745773245548896331626719099031866593475743246133705787345035140573488335422727:ℝ)/417184967953302750483016034084266184534864437128381905374228214424705734703345885952249692160)
theorem cost0_value : (matrix 4 3 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 cost0 base)
  have v := trace_value (w:=3) (r:=2) (n:=4) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 2 inv cost0Small=(71407815346024815729487715129365224110022338039461982447567752557170390082248996703253467054528) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-12011808939623866381438333522280695439021855538590156454756323278821642900583710590590740123911:ℝ)/6674959487252844007728256545348258952557830994054110485987651430795291755253534175235995074560),((9330822457311299900449421035997456027179468724706066617994959951611078666070232940210410374751:ℝ)/3337479743626422003864128272674129476278915497027055242993825715397645877626767087617997537280)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 4 3 task base*P.val).trace) ((matrix 4 3 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite7Trial

namespace SpectralMenus.PrimitiveSite7Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite7Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (-2941772720528291)) (.leaf (-29500657232636804))) (.fork (.leaf (-19091314505375780)) (.leaf (-7392792490569430))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-23004215334690540)) (.leaf (8764764931435283))) (.fork (.leaf (-17577987697815520)) (.leaf (19572271081197496))))
def uDataTree : Table Int := (.fork uDataPart0 uDataPart1)
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*2+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1298074474248562016494665367848397)) (.leaf (-99754035183930072))) (.fork (.leaf (-99754035183930072)) (.leaf (1298074474248562698300913292322105))))
def gDataTree : Table Int := gDataPart0
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*2+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (1298074474248562698300913292322105)) (.leaf (99754035183930072))) (.fork (.leaf (99754035183930072)) (.leaf (1298074474248562016494665367848397))))
def invDataTree : Table Int := invDataPart0
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*2+j)
def denom : Int := 1684997340695681578732454032341469324267603661137058775192345990501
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-276562776706582144228945969827064)) (.leaf (-2773424208469102916847547383279309))) (.fork (.leaf (-1794818108734519941140470329701108)) (.leaf (-695013317833843995832083585079130))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-820277935387429866362360888428139)) (.leaf (312531558999624964231304072501004))) (.fork (.leaf (-626791014048891443679561400305604)) (.leaf (697902618270016260440277235642092))))
def taskUDataTree : Table Int := (.fork taskUDataPart0 taskUDataPart1)
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*2+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (122034947997495275553501977610608255669966405916200)) (.leaf (-57135826326814993776822557083947207))) (.fork (.leaf (-57135826326814993776822557083947207)) (.leaf (46286379875345503131745634283527906857062808404904))))
def taskSmallDataTree : Table Int := taskSmallDataPart0
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*2+j)
noncomputable def taskValue : ℝ := ((6827925599479928267403945073928439018427691749657781925277855544712586718763922565:ℝ)/3794276697838674126614319177520873237284953457622271190934980992024456281611829248)
theorem task_value : (matrix 4 3 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 task base)
  have v := trace_value (w:=3) (r:=2) (n:=4) task base denom u inv taskU taskSmall
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 2 inv taskSmall=(218493619183357704556926242365710048589686135989049021608891377430802775000445522080) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (-1966699781419983515902927961414564)) (.leaf (-2826958654313596097128483441919884))) (.fork (.leaf (-4441115355068558275322818587096072)) (.leaf (-743395413516797482306626189996410))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-1814773210461387376890747810771360)) (.leaf (-1411959664193621227016934570515672))) (.fork (.leaf (-2044099158392067486614090502717656)) (.leaf (275435378872918626805724354947782))))
def cost0UDataTree : Table Int := (.fork cost0UDataPart0 cost0UDataPart1)
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*2+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (179465220067030066207343125732720624457621056923320)) (.leaf (83980691716633884823333389242961294325698403805468))) (.fork (.leaf (83980691716633884823333389242961294325698403805468)) (.leaf (70693984927739961767001664630195167771479533654216))))
def cost0SmallDataTree : Table Int := cost0SmallDataPart0
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*2+j)
noncomputable def cost0Value : ℝ := ((10147664953188265386478105668736253958868186542833161083460814544759344536570010867:ℝ)/3794276697838674126614319177520873237284953457622271190934980992024456281611829248)
theorem cost0_value : (matrix 4 3 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 cost0 base)
  have v := trace_value (w:=3) (r:=2) (n:=4) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 2 inv cost0Small=(324725278502024492367299381399560126683781969370661154670746065432299025170240347744) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-6827925599479928267403945073928439018427691749657781925277855544712586718763922565:ℝ)/3794276697838674126614319177520873237284953457622271190934980992024456281611829248),((42431684913212096834833763779343728503660947310343535893977129676491803157378334427:ℝ)/15177106791354696506457276710083492949139813830489084763739923968097825126447316992)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 4 3 task base*P.val).trace) ((matrix 4 3 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite7Saved

namespace SpectralMenus.PrimitiveSite7
open PrimitiveSite7Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((0:ℝ)/1)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 4 3 task base) (PackedBand.symmetric 4 3 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 4), J.card=2 ∧
    (∀ T : Finset (Fin 4), T.card=2 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-8104375519858039:ℝ)/4503599627370496)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-8104375519857893:ℝ)/4503599627370496) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite7Floor.value] : ((-8104375519858039:ℝ)/4503599627370496)≤PrimitiveSite7Floor.value).trans (PrimitiveSite7Floor.floor P)) PrimitiveSite7Trial.P
  rw [PrimitiveSite7Trial.branch0]; norm_num [PrimitiveSite7Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-8104380137403637:ℝ)/4503599627370496)≤(branch M 0 PrimitiveSite7Saved.P).eval price ∧
    (branch M 0 PrimitiveSite7Saved.P).eval price≤((-8104374144062659:ℝ)/4503599627370496) := by
  rw [PrimitiveSite7Saved.branch0]; norm_num [PrimitiveSite7Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 4) (Fin 2) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 4 2 PrimitiveSite7Saved.u PrimitiveSite7Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-8104380137403637:ℝ)/4503599627370496)≤x ∧ x≤((-8104374144062659:ℝ)/4503599627370496) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite7Saved.P _ PrimitiveSite7Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite7
