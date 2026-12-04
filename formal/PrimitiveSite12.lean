import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite12Data
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame
open scoped Matrix
def base : Int := 144115188075855872
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (61628189334402048)) (.leaf (180202519030246016))) (.fork (.leaf (196708135084967456)) (.leaf (277566349953784800))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (90011964482362640)) (.leaf (72507152467356288))) (.fork (.leaf (76493675947784400)) (.leaf (109263957668525584))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (55178904323376680))) (.fork (.leaf (0)) (.leaf (13137905709983734))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (48812287985782232))) (.fork (.leaf (0)) (.leaf (20274679263158532))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-14401575585759462))) (.fork (.leaf (-16058342589517204)) (.leaf (23700153672543984))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-24497701029974940))) (.fork (.leaf (-17078869928453818)) (.leaf (26911800282243084))))
def taskDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (17059461291763292))))
def taskDataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (15578645423202348))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-66541181856808112))) (.fork (.leaf (-81305000084897776)) (.leaf (52873568830883600))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (6741823882520182)) (.leaf (58304637717365472))) (.fork (.leaf (51857905797034080)) (.leaf (100200693655011024))))
def taskDataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (60353469630122736))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2104496456616915))) (.fork (.leaf (0)) (.leaf (31202083548143256))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (42931829246022968))) (.fork (.leaf (0)) (.leaf (59865895249163088))))
def taskDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-40804058611965016))) (.fork (.leaf (-20444351819160900)) (.leaf (24077755604367636))))
def taskDataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (11211164465008932))))
def taskDataPart16 : Table Int := (.fork (.fork (.fork taskDataPart9 taskDataPart10) (.fork taskDataPart11 taskDataPart12)) (.fork (.fork taskDataPart13 taskDataPart14) (.fork (.leaf (0)) taskDataPart15)))
def taskDataTree : Table Int := (.fork taskDataPart8 taskDataPart16)
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*8+j)
def cost0DataPart0 : Table Int := (.fork (.fork (.leaf (172567082726349568)) (.leaf (97743580181635856))) (.fork (.leaf (181248099267041376)) (.leaf (193342988915907744))))
def cost0DataPart1 : Table Int := (.fork (.fork (.leaf (158074959682141760)) (.leaf (51003965774708960))) (.fork (.leaf (111308104637613392)) (.leaf (186235238859048448))))
def cost0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (32917965563570664))) (.fork (.leaf (0)) (.leaf (-47870339333429320))))
def cost0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-36518016811433320))) (.fork (.leaf (0)) (.leaf (-32470299202456424))))
def cost0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2284934713567116))) (.fork (.leaf (80815207197026384)) (.leaf (75523991654128256))))
def cost0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-28590986415818848))) (.fork (.leaf (42311431809980296)) (.leaf (18821827539015156))))
def cost0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (56180484735456656))))
def cost0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-26105222747118992))))
def cost0DataPart8 : Table Int := (.fork (.fork (.fork cost0DataPart0 cost0DataPart1) (.fork cost0DataPart2 cost0DataPart3)) (.fork (.fork cost0DataPart4 cost0DataPart5) (.fork cost0DataPart6 cost0DataPart7)))
def cost0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (63431025850673504))) (.fork (.leaf (-4565682991398955)) (.leaf (-26216292199558692))))
def cost0DataPart10 : Table Int := (.fork (.fork (.leaf (28748459930321736)) (.leaf (5183433397447801))) (.fork (.leaf (-12270097574470916)) (.leaf (-70886108010326712))))
def cost0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (106678836134552848))))
def cost0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-32940762181640588))) (.fork (.leaf (0)) (.leaf (-29346467728639908))))
def cost0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (30341095480066708))) (.fork (.leaf (0)) (.leaf (62320135235392984))))
def cost0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-9159560657240600))) (.fork (.leaf (22073367264227312)) (.leaf (-42055114714027552))))
def cost0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-101013815705922864))))
def cost0DataPart16 : Table Int := (.fork (.fork (.fork cost0DataPart9 cost0DataPart10) (.fork cost0DataPart11 cost0DataPart12)) (.fork (.fork cost0DataPart13 cost0DataPart14) (.fork (.leaf (0)) cost0DataPart15)))
def cost0DataTree : Table Int := (.fork cost0DataPart8 cost0DataPart16)
def cost0Data := cost0DataTree.get

def cost0 (i j : Nat) : Int := cost0Data (i*8+j)
def cost : Fin 1 → Entries := ![cost0]
noncomputable def overhead : Fin 1 → ℝ := ![((3168226781113169:ℝ)/18014398509481984)]
theorem overhead0_eq : overhead (0:Fin 1)=((3168226781113169:ℝ)/18014398509481984) := rfl
noncomputable def M := MultiCertificate.data 8 7 task cost base overhead
abbrev Preset := ArchiveModel.Preset 8 3
noncomputable abbrev L := @effective 8 3 (Fin 1) M

end SpectralMenus.PrimitiveSite12Data

namespace SpectralMenus.PrimitiveSite12Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite12Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-803133433203425514181610255951481)) (.leaf (-1219499328319651566170000618279434))) (.fork (.leaf (2055758417117538010721509559115274)) (.leaf (475014868716761765928966654130413))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-1637713417301372100482828313932870)) (.leaf (-645872625211395912448987255536866))) (.fork (.leaf (-2092521967097408627609057854418860)) (.leaf (475014868716761765928966654130413))))
def negFactorDataPart2 : Table Int := (.fork (.fork (.leaf (750960925854136563020644434006478)) (.leaf (-5278263925369524331985776341011012))) (.fork (.leaf (2392592896152730179561174001904619)) (.leaf (475014868716761765928966654130413))))
def negFactorDataPart3 : Table Int := (.fork (.fork (.leaf (698918188674162884110595818540560)) (.leaf (1146583686416714724163881874415146))) (.fork (.leaf (2295038631600872267558352402147446)) (.leaf (475014868716761765928966654130413))))
def negFactorDataPart4 : Table Int := (.fork (.fork (.leaf (-827828867445068633586046104769530)) (.leaf (69467853126600880190105555944927))) (.fork (.leaf (-300161826197239180779352667362489)) (.leaf (475014868716761765928966654130413))))
def negFactorDataPart5 : Table Int := (.fork (.fork (.leaf (-795473010419174486364298608298268)) (.leaf (-2423993580727816221806078071925570))) (.fork (.leaf (-2437598398831438743685982083096522)) (.leaf (475014868716761765928966654130413))))
def negFactorDataPart6 : Table Int := (.fork (.fork (.leaf (-2058398786182611131426483991160009)) (.leaf (1987189042557274741923981929694538))) (.fork (.leaf (-689287900789508805214056607622217)) (.leaf (475014868716761765928966654130413))))
def negFactorDataPart7 : Table Int := (.fork (.fork (.leaf (3592844753604866765234105798288932)) (.leaf (475014868716761765928966654130413))) (.fork (.leaf (-1917694939235218802877565962951110)) (.leaf (475014868716761765928966654130413))))
def negFactorDataPart8 : Table Int := (.fork (.fork (.fork negFactorDataPart0 negFactorDataPart1) (.fork negFactorDataPart2 negFactorDataPart3)) (.fork (.fork negFactorDataPart4 negFactorDataPart5) (.fork negFactorDataPart6 negFactorDataPart7)))
def negFactorDataTree : Table Int := negFactorDataPart8
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*3+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-2375099794329909848485570243153291)) (.leaf (1138445748591844338988853473084957))) (.fork (.leaf (-328653008592216783411291504137887)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-1220844020390690036910532373705390)) (.leaf (-467251035808990743996190580010412))) (.fork (.leaf (-2054995124934690759959682996151994)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart2 : Table Int := (.fork (.fork (.leaf (2519212372168646890966651206298719)) (.leaf (3002853158229691515947153346561685))) (.fork (.leaf (-155476775699753459790782906770220)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart3 : Table Int := (.fork (.fork (.leaf (-543701756482586417682848750553126)) (.leaf (-467251035808990743996190580010412))) (.fork (.leaf (2320684177909229590056251060031368)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart4 : Table Int := (.fork (.fork (.leaf (-125589258792065806691643965368210)) (.leaf (-452516774911310583815117704823572))) (.fork (.leaf (3302587969105455593987212753026649)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart5 : Table Int := (.fork (.fork (.leaf (591708842136509507236340728541707)) (.leaf (-467251035808990743996190580010412))) (.fork (.leaf (-564573604889356046645293877259534)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart6 : Table Int := (.fork (.fork (.leaf (-585498759898051519975491993040930)) (.leaf (-182247836340733989376087604858998))) (.fork (.leaf (-765225945525238190275427567383663)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart7 : Table Int := (.fork (.fork (.leaf (1622279664923938658954450112886622)) (.leaf (-467251035808990743996190580010412))) (.fork (.leaf (-917147324292064806187164251229898)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart8 : Table Int := (.fork (.fork (.fork posFactorDataPart0 posFactorDataPart1) (.fork posFactorDataPart2 posFactorDataPart3)) (.fork (.fork posFactorDataPart4 posFactorDataPart5) (.fork posFactorDataPart6 posFactorDataPart7)))
def posFactorDataPart9 : Table Int := (.fork (.fork (.leaf (1103997436276199108547543789032103)) (.leaf (-959751797101576295983930916915501))) (.fork (.leaf (-1968642891118708268578114754562962)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart10 : Table Int := (.fork (.fork (.leaf (1689490885071974959605485033979843)) (.leaf (-467251035808990743996190580010412))) (.fork (.leaf (1744325928493728562122341885963150)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart11 : Table Int := (.fork (.fork (.leaf (689853628420555217804603480419995)) (.leaf (-438837850238366107465942936640218))) (.fork (.leaf (-713280475712708154799992243963845)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart12 : Table Int := (.fork (.fork (.leaf (-740326634914971724944436489303889)) (.leaf (-467251035808990743996190580010412))) (.fork (.leaf (1943823965856224401351351494957131)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart13 : Table Int := (.fork (.fork (.leaf (987563644876783067483755511051338)) (.leaf (1160428744126138572593582528177022))) (.fork (.leaf (-911146390314639098113892857763172)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart14 : Table Int := (.fork (.fork (.leaf (-911581987721082740043492002464915)) (.leaf (-467251035808990743996190580010412))) (.fork (.leaf (1706485377823892511805638481512938)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart15 : Table Int := (.fork (.fork (.leaf (-3062948723628262904009977262706119)) (.leaf (-467251035808990743996190580010412))) (.fork (.leaf (606123363162982573445393324858506)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart16 : Table Int := (.fork (.fork (.leaf (-301798452723121439142891893087995)) (.leaf (-467251035808990743996190580010412))) (.fork (.leaf (-932806941634726819317866293387130)) (.leaf (-467251035808990743996190580010412))))
def posFactorDataPart17 : Table Int := (.fork (.fork (.fork posFactorDataPart9 posFactorDataPart10) (.fork posFactorDataPart11 posFactorDataPart12)) (.fork (.fork posFactorDataPart13 posFactorDataPart14) (.fork posFactorDataPart15 posFactorDataPart16)))
def posFactorDataTree : Table Int := (.fork posFactorDataPart8 posFactorDataPart17)
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*5+j)
noncomputable def price : ℝ := ((0:ℝ)/1)
noncomputable def value : ℝ := ((-82627329127742727359330033601038679413439253100381347350993097096509:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
def test (i : Nat) := decide (rowError 8 7 3 5 (priced task cost0 1 0 187072209578355573530071658587684226515959365500928)
  negFactor posFactor (-23832050256659868246136503188408555708747870448151830795054239250888) i≤(17099338477424404018992959235335673))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem row2d0 : testBlock test 2 0=true := by decide
theorem row3d0 : testBlock test 3 0=true := by decide
theorem row2d1 : testBlock test 2 1=true := Bool.and_eq_true_iff.mpr ⟨row2d0,row3d0⟩
theorem row0d2 : testBlock test 0 2=true := Bool.and_eq_true_iff.mpr ⟨row0d1,row2d1⟩
theorem row4d0 : testBlock test 4 0=true := by decide
theorem row5d0 : testBlock test 5 0=true := by decide
theorem row4d1 : testBlock test 4 1=true := Bool.and_eq_true_iff.mpr ⟨row4d0,row5d0⟩
theorem row6d0 : testBlock test 6 0=true := by decide
theorem row7d0 : testBlock test 7 0=true := by decide
theorem row6d1 : testBlock test 6 1=true := Bool.and_eq_true_iff.mpr ⟨row6d0,row7d0⟩
theorem row4d2 : testBlock test 4 2=true := Bool.and_eq_true_iff.mpr ⟨row4d1,row6d1⟩
theorem row0d3 : testBlock test 0 3=true := Bool.and_eq_true_iff.mpr ⟨row0d2,row4d2⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=8) (w:=7) (k:=3) (l:=5)
    task cost overhead (0:Fin 1) base 1 0 187072209578355573530071658587684226515959365500928 5192296858534827628530496329220096 (-23832050256659868246136503188408555708747870448151830795054239250888) 17099338477424404018992959235335673 negFactor posFactor 93758507485505849980250557636851640402619462583095145337945770433335
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 3 row0d3 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((0:Int):ℝ)/((1:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite12Floor

namespace SpectralMenus.PrimitiveSite12Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite12Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (-4310468069257154130)) (.leaf (-7638531266647193207))) (.fork (.leaf (22067106559948882783)) (.leaf (5098947248981926845))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-10258082848722275708)) (.leaf (-6932983917768831773))) (.fork (.leaf (-11230698101330241388)) (.leaf (5098947248981926845))))
def uDataPart2 : Table Int := (.fork (.fork (.leaf (8061032188994620486)) (.leaf (-28328777225308792436))) (.fork (.leaf (14986392547507961078)) (.leaf (5098947248981926845))))
def uDataPart3 : Table Int := (.fork (.fork (.leaf (3751138242728277793)) (.leaf (7181812351294709801))) (.fork (.leaf (24635609720011227939)) (.leaf (5098947248981926845))))
def uDataPart4 : Table Int := (.fork (.fork (.leaf (-5185239991993518696)) (.leaf (745688065616677516))) (.fork (.leaf (-1610987556914965419)) (.leaf (5098947248981926845))))
def uDataPart5 : Table Int := (.fork (.fork (.leaf (-8538837803274631215)) (.leaf (-13009727273008512778))) (.fork (.leaf (-15268291792057917763)) (.leaf (5098947248981926845))))
def uDataPart6 : Table Int := (.fork (.fork (.leaf (-11047556825330759835)) (.leaf (12447079946512044624))) (.fork (.leaf (-7399016066553650319)) (.leaf (5098947248981926845))))
def uDataPart7 : Table Int := (.fork (.fork (.leaf (22504364167576278044)) (.leaf (5098947248981926845))) (.fork (.leaf (-10292390355583309784)) (.leaf (5098947248981926845))))
def uDataPart8 : Table Int := (.fork (.fork (.fork uDataPart0 uDataPart1) (.fork uDataPart2 uDataPart3)) (.fork (.fork uDataPart4 uDataPart5) (.fork uDataPart6 uDataPart7)))
def uDataTree : Table Int := uDataPart8
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*3+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853858676188925146465115)) (.leaf (1361129467683753853873489706846485974802))) (.fork (.leaf (1361129467683753853852992613410658459695)) (.leaf (1361129467683753853873489706846485974802))))
def gDataPart1 : Table Int := (.fork (.fork (.leaf (-9530941617276213333)) (.leaf (1361129467683753853873489706846485974802))) (.fork (.leaf (-9530941617276213333)) (.leaf (1361129467683753853873489706846485974802))))
def gDataPart2 : Table Int := (.fork (.fork (.leaf (-13153120089289671040)) (.leaf (1361129467683753853873489706846485974802))) (.fork (.leaf (-2084775495127693242)) (.leaf (1361129467683753853873489706846485974802))))
def gDataTree : Table Int := (.fork (.fork gDataPart0 gDataPart1) (.fork gDataPart2 gDataPart2))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*3+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (1852673427797059126803657995029364855426196402505258781109716550146465850134826)) (.leaf (1852673427797059126783494879266568260711883835361894503213058725556968536358325))) (.fork (.leaf (1852673427797059126811394077143940331683139796824211815121819132070767935063341)) (.leaf (1852673427797059126783494879266568260711883835361894503213058725556968536358325))))
def invDataPart1 : Table Int := (.fork (.fork (.leaf (12972845490048108307412489843520189889342150990064213225115)) (.leaf (1852673427797059126783494879266568260711883835361894503213058725556968536358325))) (.fork (.leaf (12972845490048108307412489843520189889342150990064213225115)) (.leaf (1852673427797059126783494879266568260711883835361894503213058725556968536358325))))
def invDataPart2 : Table Int := (.fork (.fork (.leaf (17903099345515338902813037171141967461073904107769283529666)) (.leaf (1852673427797059126783494879266568260711883835361894503213058725556968536358325))) (.fork (.leaf (2837649359923291478772013691796387060972268433700806229150)) (.leaf (1852673427797059126783494879266568260711883835361894503213058725556968536358325))))
def invDataTree : Table Int := (.fork (.fork invDataPart0 invDataPart1) (.fork invDataPart2 invDataPart2))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*3+j)
def denom : Int := 2521728396569246669631551458749091004963327814553703161534732866170734116849811299525534504116622282763755366141064055
theorem gram_ok : (ints 8 3 u)ᵀ*ints 8 3 u=ints 3 3 g :=
  checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 3 3 inv)ᵀ=ints 3 3 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 3 3 inv*ints 3 3 g=ints 3 3 (diagonalScaled denom) :=
  checked_mul_padded (depth:=2) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 8 3 u)=realMat (ints 8 3 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 1
theorem archived_span : P.val*basis 8 3 u originalScale=basis 8 3 u originalScale := by
  have eq : basis 8 3 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 8 3 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-1637914277025322440562895969861502490)) (.leaf (-2389697706767598607578688447331239188))) (.fork (.leaf (4204679485813037155699456907399613088)) (.leaf (971556413107146919428745531446996348))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-3209218657840690821387772890184892336)) (.leaf (-1321014840587321388077981038299982222))) (.fork (.leaf (-4267499599944856614709939112603973206)) (.leaf (971556413107146919428745531446996348))))
def taskUDataPart2 : Table Int := (.fork (.fork (.leaf (1535953822829718365270439409049651050)) (.leaf (-10764517431165995844300779000316128994))) (.fork (.leaf (4688459947774528782805223174105099344)) (.leaf (971556413107146919428745531446996348))))
def taskUDataPart3 : Table Int := (.fork (.fork (.leaf (1425377194342414225548522408935073176)) (.leaf (2246814198596233174869580664850868808))) (.fork (.leaf (4694083591286533336448561512220518706)) (.leaf (971556413107146919428745531446996348))))
def taskUDataPart4 : Table Int := (.fork (.fork (.leaf (-1622190927202350217408085263531125945)) (.leaf (142083843380022761743285612607545138))) (.fork (.leaf (-612151505865556797654755299856332978)) (.leaf (971556413107146919428745531446996348))))
def taskUDataPart5 : Table Int := (.fork (.fork (.leaf (-1626995186096426207504586163951342018)) (.leaf (-4943504440421158188192447067844252080))) (.fork (.leaf (-4776651506429526501711849373907376148)) (.leaf (971556413107146919428745531446996348))))
def taskUDataPart6 : Table Int := (.fork (.fork (.leaf (-4197908616819007537639807121670769798)) (.leaf (3894041585456357770973884426628489272))) (.fork (.leaf (-1409812880801680817970602906197741182)) (.leaf (971556413107146919428745531446996348))))
def taskUDataPart7 : Table Int := (.fork (.fork (.leaf (7040440834265929198000507157871913586)) (.leaf (971556413107146919428745531446996348))) (.fork (.leaf (-3910956498752785351800596482804904378)) (.leaf (971556413107146919428745531446996348))))
def taskUDataPart8 : Table Int := (.fork (.fork (.fork taskUDataPart0 taskUDataPart1) (.fork taskUDataPart2 taskUDataPart3)) (.fork (.fork taskUDataPart4 taskUDataPart5) (.fork taskUDataPart6 taskUDataPart7)))
def taskUDataTree : Table Int := taskUDataPart8
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*3+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (517209117937696342874377339973510617158516249749364967284)) (.leaf (259350410746317454647592474973307432323994712456789648940))) (.fork (.leaf (425826360329265538978537464157956088953357899771238354000)) (.leaf (259350410746317454647592474973307432323994712456789648940))))
def taskSmallDataPart1 : Table Int := (.fork (.fork (.leaf (-478394105411404542474289604795045500)) (.leaf (259350410746317454647592474973307432323994712456789648940))) (.fork (.leaf (-478394105411404542474289604795045500)) (.leaf (259350410746317454647592474973307432323994712456789648940))))
def taskSmallDataPart2 : Table Int := (.fork (.fork (.leaf (-4506820843181864694239953911177908428)) (.leaf (259350410746317454647592474973307432323994712456789648940))) (.fork (.leaf (26098188463949012674175683171273596)) (.leaf (259350410746317454647592474973307432323994712456789648940))))
def taskSmallDataTree : Table Int := (.fork (.fork taskSmallDataPart0 taskSmallDataPart1) (.fork taskSmallDataPart2 taskSmallDataPart2))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*3+j)
noncomputable def taskValue : ℝ := ((556907096633261630909677596628376317932038377337272805484059171378721890009987357060990307392608269074147894682588988526902314655725947:ℝ)/90854840536950861320311735929324187406420812122221406653899459921337051799566215127359761255554100070335434282775878524919257224970240)
theorem task_value : (matrix 8 7 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 task base)
  have v := trace_value (w:=7) (r:=3) (n:=8) task base denom u inv taskU taskSmall
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 3 inv taskSmall=(2227628386533046523638710386513505271728153509349091221936236685514887560039949428243961229570433076296591578730355954107609258622903788) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (-1101870844020049229870837983180049080)) (.leaf (-749074247345207451431290190767512471))) (.fork (.leaf (4899974649442886503368712698893985137)) (.leaf (-579672997107317607204600335291097228))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-283221258288630628365881117141695672)) (.leaf (-1836366095484467276929115843062213400))) (.fork (.leaf (-3331299837422598874389685335078133936)) (.leaf (-579672997107317607204600335291097228))))
def cost0UDataPart2 : Table Int := (.fork (.fork (.leaf (2647455066332684689702134381595441872)) (.leaf (-6833990277895408620232530487935875664))) (.fork (.leaf (635904167993312718437526514844333928)) (.leaf (-579672997107317607204600335291097228))))
def cost0UDataPart3 : Table Int := (.fork (.fork (.leaf (2259574829229450324077116140701018829)) (.leaf (598054297718768779271313333774470100))) (.fork (.leaf (1160320497126587949525235407445532652)) (.leaf (-579672997107317607204600335291097228))))
def cost0UDataPart4 : Table Int := (.fork (.fork (.leaf (682627831408264857415892483888571180)) (.leaf (499163773677941283107930624129259979))) (.fork (.leaf (-2549055895245314195787363081456527228)) (.leaf (-579672997107317607204600335291097228))))
def cost0UDataPart5 : Table Int := (.fork (.fork (.leaf (-1684320029043109131103534275710218945)) (.leaf (529876146236440287447177204631671012))) (.fork (.leaf (-476697873833032214972369897633926543)) (.leaf (-579672997107317607204600335291097228))))
def cost0UDataPart6 : Table Int := (.fork (.fork (.leaf (-4602904271089697931800084029415755395)) (.leaf (-584370634551112958994686059107572428))) (.fork (.leaf (-333979133130948927557501630734313508)) (.leaf (-579672997107317607204600335291097228))))
def cost0UDataPart7 : Table Int := (.fork (.fork (.leaf (2821023517058133051875577664797522692)) (.leaf (-579672997107317607204600335291097228))) (.fork (.leaf (471768271802999540156987066952690068)) (.leaf (-579672997107317607204600335291097228))))
def cost0UDataPart8 : Table Int := (.fork (.fork (.fork cost0UDataPart0 cost0UDataPart1) (.fork cost0UDataPart2 cost0UDataPart3)) (.fork (.fork cost0UDataPart4 cost0UDataPart5) (.fork cost0UDataPart6 cost0UDataPart7)))
def cost0UDataTree : Table Int := cost0UDataPart8
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*3+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (287445144009109316221039771527784390379053691416138757178)) (.leaf (185055933707044628369388635563535932353458305309757332222))) (.fork (.leaf (82402563067468275615809113570724012858813912205407074162)) (.leaf (185055933707044628369388635563535932353458305309757332222))))
def cost0SmallDataPart1 : Table Int := (.fork (.fork (.leaf (67508965237253605865926364462320423261344731226166171480)) (.leaf (185055933707044628369388635563535932353458305309757332222))) (.fork (.leaf (67508965237253605865926364462320423261344731226166171480)) (.leaf (185055933707044628369388635563535932353458305309757332222))))
def cost0SmallDataPart2 : Table Int := (.fork (.fork (.leaf (31581469652054181072252859195944842098476168444329998400)) (.leaf (185055933707044628369388635563535932353458305309757332222))) (.fork (.leaf (60266387739162545152925420958644604377391927911084086195)) (.leaf (185055933707044628369388635563535932353458305309757332222))))
def cost0SmallDataTree : Table Int := (.fork (.fork cost0SmallDataPart0 cost0SmallDataPart1) (.fork cost0SmallDataPart2 cost0SmallDataPart2))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*3+j)
noncomputable def cost0Value : ℝ := ((25701380756691533889153348029517617343732711055169430436721112403317388819066110456993380728081543084970424690044896688950627314097553:ℝ)/9085484053695086132031173592932418740642081212222140665389945992133705179956621512735976125555410007033543428277587852491925722497024)
theorem cost0_value : (matrix 8 7 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 cost0 base)
  have v := trace_value (w:=7) (r:=3) (n:=8) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 3 inv cost0Small=(1028055230267661355566133921180704693749308442206777217468844496132695552762644418279735229123261723398816987601795867558025092563902120) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-556907096633261630909677596628376317932038377337272805484059171378721890009987357060990307392608269074147894682588988526902314655725947:ℝ)/90854840536950861320311735929324187406420812122221406653899459921337051799566215127359761255554100070335434282775878524919257224970240),((6824815561208096337319991297906605332351487513036954547407474988897883851324809180409494547232277905133099096224157731933570580176403:ℝ)/2271371013423771533007793398233104685160520303055535166347486498033426294989155378183994031388852501758385857069396963122981430624256)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 8 7 task base*P.val).trace) ((matrix 8 7 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite12Trial

namespace SpectralMenus.PrimitiveSite12Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite12Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (-16837767579312314)) (.leaf (-29838015744141884))) (.fork (.leaf (-86199643619764096)) (.leaf (-19917764683112108))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-40070640134884928)) (.leaf (27081971136980988))) (.fork (.leaf (-43869918845312488)) (.leaf (-19917764683112108))))
def uDataPart2 : Table Int := (.fork (.fork (.leaf (-31488410137100888)) (.leaf (-110659297102291168))) (.fork (.leaf (58540601742762640)) (.leaf (-19917764683112108))))
def uDataPart3 : Table Int := (.fork (.fork (.leaf (14652885225945872)) (.leaf (28053957302640412))) (.fork (.leaf (-96232860092078816)) (.leaf (-19917764683112108))))
def uDataPart4 : Table Int := (.fork (.fork (.leaf (-20254845744209096)) (.leaf (-2912844297599567))) (.fork (.leaf (-6292920773491215)) (.leaf (-19917764683112108))))
def uDataPart5 : Table Int := (.fork (.fork (.leaf (33354838504525012)) (.leaf (-50819252242114216))) (.fork (.leaf (-59641770776902936)) (.leaf (-19917764683112108))))
def uDataPart6 : Table Int := (.fork (.fork (.leaf (-43154523164400240)) (.leaf (48621410903203440))) (.fork (.leaf (28902409400215656)) (.leaf (-19917764683112108))))
def uDataPart7 : Table Int := (.fork (.fork (.leaf (87907681320361824)) (.leaf (-19917764683112108))) (.fork (.leaf (-40204653846962208)) (.leaf (-19917764683112108))))
def uDataPart8 : Table Int := (.fork (.fork (.fork uDataPart0 uDataPart1) (.fork uDataPart2 uDataPart3)) (.fork (.fork uDataPart4 uDataPart5) (.fork uDataPart6 uDataPart7)))
def uDataTree : Table Int := uDataPart8
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*3+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (20769191587977011958055381609193093)) (.leaf (20769191587977006863542873026405393))) (.fork (.leaf (20769191587977005182299124518931872)) (.leaf (20769191587977006863542873026405393))))
def gDataPart1 : Table Int := (.fork (.fork (.leaf (-771395490883110312)) (.leaf (20769191587977006863542873026405393))) (.fork (.leaf (-771395490883110312)) (.leaf (20769191587977006863542873026405393))))
def gDataPart2 : Table Int := (.fork (.fork (.leaf (-25069986564149756480)) (.leaf (20769191587977006863542873026405393))) (.fork (.leaf (-8245516375295262924)) (.leaf (20769191587977006863542873026405393))))
def gDataTree : Table Int := (.fork (.fork gDataPart0 gDataPart1) (.fork gDataPart2 gDataPart2))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*3+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (431359319218094829113352814518648587309310783468874032685393731355920)) (.leaf (431359319218094934922259152619352785643455958716161892587032857969696))) (.fork (.leaf (431359319218094969840332671460338800494903346856952129662321872813205)) (.leaf (431359319218094934922259152619352785643455958716161892587032857969696))))
def invDataPart1 : Table Int := (.fork (.fork (.leaf (16021260740253093999563064109260808083228727561411584)) (.leaf (431359319218094934922259152619352785643455958716161892587032857969696))) (.fork (.leaf (16021260740253093999563064109260808083228727561411584)) (.leaf (431359319218094934922259152619352785643455958716161892587032857969696))))
def invDataPart2 : Table Int := (.fork (.fork (.leaf (520683354058835713395170806984375017446582563644368928)) (.leaf (431359319218094934922259152619352785643455958716161892587032857969696))) (.fork (.leaf (171252709340309096799973350096275385968638712696605692)) (.leaf (431359319218094934922259152619352785643455958716161892587032857969696))))
def invDataTree : Table Int := (.fork (.fork invDataPart0 invDataPart1) (.fork invDataPart2 invDataPart2))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*3+j)
def denom : Int := 8958984344099945756083957175910869226569580545936487371310952124533723693203515576796210015646403352912
theorem gram_ok : (ints 8 3 u)ᵀ*ints 8 3 u=ints 3 3 g :=
  checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 3 3 inv)ᵀ=ints 3 3 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 3 3 inv*ints 3 3 g=ints 3 3 (diagonalScaled denom) :=
  checked_mul_padded (depth:=2) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 8 3 u)=realMat (ints 8 3 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 144115188075855872
theorem archived_span : P.val*basis 8 3 u originalScale=basis 8 3 u originalScale := by
  have eq : basis 8 3 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 8 3 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-6398103284440418488687352247061668)) (.leaf (-9334757600536590863332089283546696))) (.fork (.leaf (-16424530883910173144328944913588848)) (.leaf (-3795142618214083185001084477465988))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-12536011635791209963378289924268256)) (.leaf (5160214737065514112212451694020464))) (.fork (.leaf (-16669921979276582391958728786031296)) (.leaf (-3795142618214083185001084477465988))))
def taskUDataPart2 : Table Int := (.fork (.fork (.leaf (-5999820220410541644641266047912101)) (.leaf (-42048900420381818176497770253684776))) (.fork (.leaf (18314298502423936128440204887801120)) (.leaf (-3795142618214083185001084477465988))))
def taskUDataPart3 : Table Int := (.fork (.fork (.leaf (5567880222188045778280225612738904)) (.leaf (8776618840928337195578709300760624))) (.fork (.leaf (-18336265862089403670328932897449520)) (.leaf (-3795142618214083185001084477465988))))
def taskUDataPart4 : Table Int := (.fork (.fork (.leaf (-6336683943052519905818677227857476)) (.leaf (-555015068704720873097849327161560))) (.fork (.leaf (-2391217058909034916866415561816840)) (.leaf (-3795142618214083185001084477465988))))
def taskUDataPart5 : Table Int := (.fork (.fork (.leaf (6355450581234160837688674546680104)) (.leaf (-19310566151451571174574805718955332))) (.fork (.leaf (-18658796812869868234690094154143184)) (.leaf (-3795142618214083185001084477465988))))
def taskUDataPart6 : Table Int := (.fork (.fork (.leaf (-16398082174257311827237880193414006)) (.leaf (15211101464298936329395634706350560))) (.fork (.leaf (5507082116339662578517421548829964)) (.leaf (-3795142618214083185001084477465988))))
def taskUDataPart7 : Table Int := (.fork (.fork (.leaf (27501724759023439009788747973595664)) (.leaf (-3795142618214083185001084477465988))) (.fork (.leaf (-15277175350970444126481886051094026)) (.leaf (-3795142618214083185001084477465988))))
def taskUDataPart8 : Table Int := (.fork (.fork (.fork taskUDataPart0 taskUDataPart1) (.fork taskUDataPart2 taskUDataPart3)) (.fork (.fork taskUDataPart4 taskUDataPart5) (.fork taskUDataPart6 taskUDataPart7)))
def taskUDataTree : Table Int := taskUDataPart8
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*3+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (7891986410210041426607492267239565236663310878458016)) (.leaf (3957374002325473331590909067377058090037091423258704))) (.fork (.leaf (6497595909035367830487910562915582482879941413802176)) (.leaf (3957374002325473331590909067377058090037091423258704))))
def taskSmallDataPart1 : Table Int := (.fork (.fork (.leaf (8070216656175105983728487636513238734)) (.leaf (3957374002325473331590909067377058090037091423258704))) (.fork (.leaf (8070216656175105983728487636513238734)) (.leaf (3957374002325473331590909067377058090037091423258704))))
def taskSmallDataPart2 : Table Int := (.fork (.fork (.leaf (-8858189686778049865299559991307459192)) (.leaf (3957374002325473331590909067377058090037091423258704))) (.fork (.leaf (-9160082528918852514826706395032536744)) (.leaf (3957374002325473331590909067377058090037091423258704))))
def taskSmallDataTree : Table Int := (.fork (.fork taskSmallDataPart0 taskSmallDataPart1) (.fork taskSmallDataPart2 taskSmallDataPart2))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*3+j)
noncomputable def taskValue : ℝ := ((10304857537235597083984763225841200877608890608622798423774875234222654339484284860973106851640307860635010870192381961:ℝ)/1681153273071109300890483167540093576327950618383047675211395804757756587165152570007717957859145622084290100852686848)
theorem task_value : (matrix 8 7 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 task base)
  have v := trace_value (w:=7) (r:=3) (n:=8) task base denom u inv taskU taskSmall
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 3 inv taskSmall=(7914130588596938560500298157446042274003627987422309189459104179882998532723930773227346062059756436967688348307749346048) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (-4304183414871602781467419398307536)) (.leaf (-2926071571299351408442646747644296))) (.fork (.leaf (-19140527888438893538537732367415684)) (.leaf (2264347871385220309944486605785492))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-1106333150823241300888681664043808)) (.leaf (7173305777816658720415689926437308))) (.fork (.leaf (-13012891291221020744951482726217040)) (.leaf (2264347871385220309944486605785492))))
def cost0UDataPart2 : Table Int := (.fork (.fork (.leaf (-10341622387024201310034995567202732)) (.leaf (-26695277192556417579700732675164296))) (.fork (.leaf (2484000904623954335793984394835616)) (.leaf (2264347871385220309944486605785492))))
def cost0UDataPart3 : Table Int := (.fork (.fork (.leaf (8826465059323994853591139667226732)) (.leaf (2336149834078905845358396236942032))) (.fork (.leaf (-4532502395150949518442549886335495)) (.leaf (2264347871385220309944486605785492))))
def cost0UDataPart4 : Table Int := (.fork (.fork (.leaf (2666515233090008632466272946157520)) (.leaf (-1949858685915294385288721552704864))) (.fork (.leaf (-9957250586526979717441481340264336)) (.leaf (2264347871385220309944486605785492))))
def cost0UDataPart5 : Table Int := (.fork (.fork (.leaf (6579375771387116228474723366957080)) (.leaf (2069828903218961832090908188948536))) (.fork (.leaf (-1862101255870391411673756683726876)) (.leaf (2264347871385220309944486605785492))))
def cost0UDataPart6 : Table Int := (.fork (.fork (.leaf (-17980096606953636418301243337478040)) (.leaf (-2282698019485025760479124064929712))) (.fork (.leaf (1304606119253340082710389494525120)) (.leaf (2264347871385220309944486605785492))))
def cost0UDataPart7 : Table Int := (.fork (.fork (.leaf (11019624215470583649320176668233040)) (.leaf (2264347871385220309944486605785492))) (.fork (.leaf (1842844996014959229673654330966544)) (.leaf (2264347871385220309944486605785492))))
def cost0UDataPart8 : Table Int := (.fork (.fork (.fork cost0UDataPart0 cost0UDataPart1) (.fork cost0UDataPart2 cost0UDataPart3)) (.fork (.fork cost0UDataPart4 cost0UDataPart5) (.fork cost0UDataPart6 cost0UDataPart7)))
def cost0UDataTree : Table Int := cost0UDataPart8
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*3+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (4386065696687949710512834698726438561622768393562768)) (.leaf (2823730021945699194999307199446010335727987481002336))) (.fork (.leaf (1257363579528523840724392051318242605884067977564608)) (.leaf (2823730021945699194999307199446010335727987481002336))))
def cost0SmallDataPart1 : Table Int := (.fork (.fork (.leaf (-1030105266403918525874049563626653681037108171243344)) (.leaf (2823730021945699194999307199446010335727987481002336))) (.fork (.leaf (-1030105266403918525874049563626653681037108171243344)) (.leaf (2823730021945699194999307199446010335727987481002336))))
def cost0SmallDataPart2 : Table Int := (.fork (.fork (.leaf (481895080083437005236486797831552635699723828959840)) (.leaf (2823730021945699194999307199446010335727987481002336))) (.fork (.leaf (-919592281989141168241390161476642563549822347491464)) (.leaf (2823730021945699194999307199446010335727987481002336))))
def cost0SmallDataTree : Table Int := (.fork (.fork cost0SmallDataPart0 cost0SmallDataPart1) (.fork cost0SmallDataPart2 cost0SmallDataPart2))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*3+j)
noncomputable def cost0Value : ℝ := ((7133570450324994291333817538981767232857300525011624947360727991507408828634468833674960731945340223476176539201718219:ℝ)/2521729909606663951335724751310140364491925927574571512817093707136634880747728855011576936788718433126435151279030272)
theorem cost0_value : (matrix 8 7 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 cost0 base)
  have v := trace_value (w:=7) (r:=3) (n:=8) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 3 inv cost0Small=(3652388070566397077162914579958664823222937868805951973048692731651793320260848042841579894756014194419802388071279728128) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-10304857537235597083984763225841200877608890608622798423774875234222654339484284860973106851640307860635010870192381961:ℝ)/1681153273071109300890483167540093576327950618383047675211395804757756587165152570007717957859145622084290100852686848),((30308287684459417589354641004080082012819649537863639344171582962209665294753060504099378140605224295172498691639229009:ℝ)/10086919638426655805342899005240561457967703710298286051268374828546539522990915420046307747154873732505740605116121088)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 8 7 task base*P.val).trace) ((matrix 8 7 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite12Saved

namespace SpectralMenus.PrimitiveSite12
open PrimitiveSite12Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((0:ℝ)/1)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 8 7 task base) (PackedBand.symmetric 8 7 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 8), J.card=3 ∧
    (∀ T : Finset (Fin 8), T.card=3 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-6901356543181477:ℝ)/1125899906842624)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-6901356543181257:ℝ)/1125899906842624) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite12Floor.value] : ((-6901356543181477:ℝ)/1125899906842624)≤PrimitiveSite12Floor.value).trans (PrimitiveSite12Floor.floor P)) PrimitiveSite12Trial.P
  rw [PrimitiveSite12Trial.branch0]; norm_num [PrimitiveSite12Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-862670094781715:ℝ)/140737488355328)≤(branch M 0 PrimitiveSite12Saved.P).eval price ∧
    (branch M 0 PrimitiveSite12Saved.P).eval price≤((-6901355088651771:ℝ)/1125899906842624) := by
  rw [PrimitiveSite12Saved.branch0]; norm_num [PrimitiveSite12Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 8) (Fin 3) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 8 3 PrimitiveSite12Saved.u PrimitiveSite12Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-862670094781715:ℝ)/140737488355328)≤x ∧ x≤((-6901355088651771:ℝ)/1125899906842624) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite12Saved.P _ PrimitiveSite12Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite12
