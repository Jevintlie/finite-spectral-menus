import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite13Data
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame
open scoped Matrix
def base : Int := 1152921504606846976
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (493025514675216384)) (.leaf (1441620152241968128))) (.fork (.leaf (1573665080679739648)) (.leaf (2220530799630278400))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (720095715858901120)) (.leaf (580057219738850304))) (.fork (.leaf (611949407582275200)) (.leaf (874111661348204672))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (441431234587013440))) (.fork (.leaf (0)) (.leaf (105103245679869872))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (390498303886257856))) (.fork (.leaf (0)) (.leaf (162197434105268256))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-115212604686075696))) (.fork (.leaf (-128466740716137632)) (.leaf (189601229380351872))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-195981608239799520))) (.fork (.leaf (-136630959427630544)) (.leaf (215294402257944672))))
def taskDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (136475690334106336))))
def taskDataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (124629163385618784))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-532329454854464896))) (.fork (.leaf (-650440000679182208)) (.leaf (422988550647068800))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (53934591060161456)) (.leaf (466437101738923776))) (.fork (.leaf (414863246376272640)) (.leaf (801605549240088192))))
def taskDataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (482827757040981888))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16835971652935320))) (.fork (.leaf (0)) (.leaf (249616668385146048))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (343454633968183744))) (.fork (.leaf (0)) (.leaf (478927161993304704))))
def taskDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-326432468895720128))) (.fork (.leaf (-163554814553287200)) (.leaf (192622044834941088))))
def taskDataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (89689315720071456))))
def taskDataPart16 : Table Int := (.fork (.fork (.fork taskDataPart9 taskDataPart10) (.fork taskDataPart11 taskDataPart12)) (.fork (.fork taskDataPart13 taskDataPart14) (.fork (.leaf (0)) taskDataPart15)))
def taskDataTree : Table Int := (.fork taskDataPart8 taskDataPart16)
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*8+j)
def cost0DataPart0 : Table Int := (.fork (.fork (.leaf (1831384069337440512)) (.leaf (875815344983461888))) (.fork (.leaf (1349060434641024512)) (.leaf (1082525233081507072))))
def cost0DataPart1 : Table Int := (.fork (.fork (.leaf (567211958953568000)) (.leaf (2013878635562790656))) (.fork (.leaf (1078301960239144192)) (.leaf (1786583544816783104))))
def cost0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-133229339215825584))) (.fork (.leaf (0)) (.leaf (261996551477848864))))
def cost0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (224750532205414944))) (.fork (.leaf (0)) (.leaf (-728398567558371072))))
def cost0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-19949296753869068))) (.fork (.leaf (-191426097770455040)) (.leaf (273586891197142400))))
def cost0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (215447646388612000))) (.fork (.leaf (175666875833675424)) (.leaf (572504863744615232))))
def cost0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-192440973267778144))))
def cost0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (108693811605885248))))
def cost0DataPart8 : Table Int := (.fork (.fork (.fork cost0DataPart0 cost0DataPart1) (.fork cost0DataPart2 cost0DataPart3)) (.fork (.fork cost0DataPart4 cost0DataPart5) (.fork cost0DataPart6 cost0DataPart7)))
def cost0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (767994139217268864))) (.fork (.leaf (162385514351564160)) (.leaf (414324905456621568))))
def cost0DataPart10 : Table Int := (.fork (.fork (.leaf (203446145454445792)) (.leaf (257277092123369824))) (.fork (.leaf (-185531816579768160)) (.leaf (275600228737830432))))
def cost0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-8001453065325495))))
def cost0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (924471340895821440))) (.fork (.leaf (0)) (.leaf (116133730605852608))))
def cost0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (124090461935271632))) (.fork (.leaf (0)) (.leaf (53982335530210416))))
def cost0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (432671059700509056))) (.fork (.leaf (-43229643092074944)) (.leaf (-578264627967336064))))
def cost0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1211057262641335808))))
def cost0DataPart16 : Table Int := (.fork (.fork (.fork cost0DataPart9 cost0DataPart10) (.fork cost0DataPart11 cost0DataPart12)) (.fork (.fork cost0DataPart13 cost0DataPart14) (.fork (.leaf (0)) cost0DataPart15)))
def cost0DataTree : Table Int := (.fork cost0DataPart8 cost0DataPart16)
def cost0Data := cost0DataTree.get

def cost0 (i j : Nat) : Int := cost0Data (i*8+j)
def cost : Fin 1 → Entries := ![cost0]
noncomputable def overhead : Fin 1 → ℝ := ![((2354409876660561:ℝ)/18014398509481984)]
theorem overhead0_eq : overhead (0:Fin 1)=((2354409876660561:ℝ)/18014398509481984) := rfl
noncomputable def M := MultiCertificate.data 8 7 task cost base overhead
abbrev Preset := ArchiveModel.Preset 8 3
noncomputable abbrev L := @effective 8 3 (Fin 1) M

end SpectralMenus.PrimitiveSite13Data

namespace SpectralMenus.PrimitiveSite13Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite13Data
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
def test (i : Nat) := decide (rowError 8 7 3 5 (priced task cost0 1 0 23384026197294446691258957323460528314494920687616)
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
    task cost overhead (0:Fin 1) base 1 0 23384026197294446691258957323460528314494920687616 5192296858534827628530496329220096 (-23832050256659868246136503188408555708747870448151830795054239250888) 17099338477424404018992959235335673 negFactor posFactor 93758507485505849980250557636851640402619462583095145337945770433335
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 3 row0d3 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((0:Int):ℝ)/((1:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite13Floor

namespace SpectralMenus.PrimitiveSite13Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite13Data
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-13103314216202579524503167758892019920)) (.leaf (-19117581654140788860629507578649913504))) (.fork (.leaf (33637435886504297245595655259196904704)) (.leaf (7772451304857175355429964251575970784))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-25673749262725526571102183121479138688)) (.leaf (-10568118724698571104623848306399857776))) (.fork (.leaf (-34139996799558852917679512900831785648)) (.leaf (7772451304857175355429964251575970784))))
def taskUDataPart2 : Table Int := (.fork (.fork (.leaf (12287630582637746922163515272397208400)) (.leaf (-86116139449327966754406232002529031952))) (.fork (.leaf (37507679582196230262441785392840794752)) (.leaf (7772451304857175355429964251575970784))))
def taskUDataPart3 : Table Int := (.fork (.fork (.leaf (11403017554739313804388179271480585408)) (.leaf (17974513588769865398956645318806950464))) (.fork (.leaf (37552668730292266691588492097764149648)) (.leaf (7772451304857175355429964251575970784))))
def taskUDataPart4 : Table Int := (.fork (.fork (.leaf (-12977527417618801739264682108249007560)) (.leaf (1136670747040182093946284900860361104))) (.fork (.leaf (-4897212046924454381238042398850663824)) (.leaf (7772451304857175355429964251575970784))))
def taskUDataPart5 : Table Int := (.fork (.fork (.leaf (-13015961488771409660036689311610736144)) (.leaf (-39548035523369265505539576542754016640))) (.fork (.leaf (-38213212051436212013694794991259009184)) (.leaf (7772451304857175355429964251575970784))))
def taskUDataPart6 : Table Int := (.fork (.fork (.leaf (-33583268934552060301118456973366158384)) (.leaf (31152332683650862167791075413027914176))) (.fork (.leaf (-11278503046413446543764823249581929456)) (.leaf (7772451304857175355429964251575970784))))
def taskUDataPart7 : Table Int := (.fork (.fork (.leaf (56323526674127433584004057262975308688)) (.leaf (7772451304857175355429964251575970784))) (.fork (.leaf (-31287651990022282814404771862439235024)) (.leaf (7772451304857175355429964251575970784))))
def taskUDataPart8 : Table Int := (.fork (.fork (.fork taskUDataPart0 taskUDataPart1) (.fork taskUDataPart2 taskUDataPart3)) (.fork (.fork taskUDataPart4 taskUDataPart5) (.fork taskUDataPart6 taskUDataPart7)))
def taskUDataTree : Table Int := taskUDataPart8
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*3+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (4137672943501570742995018719788084937268129997994919738272)) (.leaf (2074803285970539637180739799786459458591957699654317191520))) (.fork (.leaf (3406610882634124311828299713263648711626863198169906832000)) (.leaf (2074803285970539637180739799786459458591957699654317191520))))
def taskSmallDataPart1 : Table Int := (.fork (.fork (.leaf (-3827152843291236339794316838360364000)) (.leaf (2074803285970539637180739799786459458591957699654317191520))) (.fork (.leaf (-3827152843291236339794316838360364000)) (.leaf (2074803285970539637180739799786459458591957699654317191520))))
def taskSmallDataPart2 : Table Int := (.fork (.fork (.leaf (-36054566745454917553919631289423267424)) (.leaf (2074803285970539637180739799786459458591957699654317191520))) (.fork (.leaf (208785507711592101393405465370188768)) (.leaf (2074803285970539637180739799786459458591957699654317191520))))
def taskSmallDataTree : Table Int := (.fork (.fork taskSmallDataPart0 taskSmallDataPart1) (.fork taskSmallDataPart2 taskSmallDataPart2))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*3+j)
noncomputable def taskValue : ℝ := ((556907096633261630909677596628376317932038377337272805484059171378721890009987357060990307392608269074147894682588988526902314655725947:ℝ)/90854840536950861320311735929324187406420812122221406653899459921337051799566215127359761255554100070335434282775878524919257224970240)
theorem task_value : (matrix 8 7 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 task base)
  have v := trace_value (w:=7) (r:=3) (n:=8) task base denom u inv taskU taskSmall
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 3 inv taskSmall=(17821027092264372189109683092108042173825228074792729775489893484119100480319595425951689836563464610372732629842847632860874068983230304) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (-29112797409431749009336597226095578272)) (.leaf (-4175844168698594255204466895802238368))) (.fork (.leaf (26819854198993717600779979275164016028)) (.leaf (10166392514306181057241015673611908960))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-3516818364192064122162677604208078976)) (.leaf (4848217891764265188695179455015781321))) (.fork (.leaf (-14820008173875639018968363241733098908)) (.leaf (10166392514306181057241015673611908960))))
def cost0UDataPart2 : Table Int := (.fork (.fork (.leaf (14037777533762455752241290840282949104)) (.leaf (-39775337830724678909558050285764139107))) (.fork (.leaf (-7524229974506040607397302526009955552)) (.leaf (10166392514306181057241015673611908960))))
def cost0UDataPart3 : Table Int := (.fork (.fork (.leaf (-8771510495111299230922954366008512592)) (.leaf (5020178845754533559583423987191356864))) (.fork (.leaf (8666600580535508203314366245372922172)) (.leaf (10166392514306181057241015673611908960))))
def cost0UDataPart4 : Table Int := (.fork (.fork (.leaf (-15264073337251731304302030554215957616)) (.leaf (21373350168096988953445209166588523936))) (.fork (.leaf (-7083004776180710237957380902385850240)) (.leaf (10166392514306181057241015673611908960))))
def cost0UDataPart5 : Table Int := (.fork (.fork (.leaf (2914607358896117505729096189569732683)) (.leaf (-35260460244397417917801737339707936128))) (.fork (.leaf (-5606642231950038397485726899391272368)) (.leaf (10166392514306181057241015673611908960))))
def cost0UDataPart6 : Table Int := (.fork (.fork (.leaf (-11711369289745320438810023278102125172)) (.leaf (15896547492024269446914061685789791332))) (.fork (.leaf (1071345683633051190112643093632958416)) (.leaf (10166392514306181057241015673611908960))))
def cost0UDataPart7 : Table Int := (.fork (.fork (.leaf (28000883818944601342080092170446731044)) (.leaf (10166392514306181057241015673611908960))) (.fork (.leaf (-47994399472245296254432438381532704192)) (.leaf (10166392514306181057241015673611908960))))
def cost0UDataPart8 : Table Int := (.fork (.fork (.fork cost0UDataPart0 cost0UDataPart1) (.fork cost0UDataPart2 cost0UDataPart3)) (.fork (.fork cost0UDataPart4 cost0UDataPart5) (.fork cost0UDataPart6 cost0UDataPart7)))
def cost0UDataTree : Table Int := cost0UDataPart8
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*3+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (2479311073144854854034921987626991180737563696549701368152)) (.leaf (919851417782555924554175599447209809793200394878422661470))) (.fork (.leaf (984025465877918320203062066757436102195965158654438758816)) (.leaf (919851417782555924554175599447209809793200394878422661470))))
def cost0SmallDataPart1 : Table Int := (.fork (.fork (.leaf (-580750542437254952441374650888234020626098232566684960321)) (.leaf (919851417782555924554175599447209809793200394878422661470))) (.fork (.leaf (-580750542437254952441374650888234020626098232566684960321)) (.leaf (919851417782555924554175599447209809793200394878422661470))))
def cost0SmallDataPart2 : Table Int := (.fork (.fork (.leaf (-187890807243026389708974584547604618723523583893568968428)) (.leaf (919851417782555924554175599447209809793200394878422661470))) (.fork (.leaf (354705932542043873773823719765956181600228776574193950008)) (.leaf (919851417782555924554175599447209809793200394878422661470))))
def cost0SmallDataTree : Table Int := (.fork (.fork cost0SmallDataPart0 cost0SmallDataPart1) (.fork cost0SmallDataPart2 cost0SmallDataPart2))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*3+j)
noncomputable def cost0Value : ℝ := ((126884622759583078105608441547617603405360550584799436207740476189105129115142194200981574704735669036057035797826398770887069896538063:ℝ)/45427420268475430660155867964662093703210406061110703326949729960668525899783107563679880627777050035167717141387939262459628612485120)
theorem cost0_value : (matrix 8 7 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 cost0 base)
  have v := trace_value (w:=7) (r:=3) (n:=8) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 3 inv cost0Small=(8120615856613316998758940259047526617943075237427163917295390476102728263369100428862820781103082818307650291060889521336772473378436032) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-556907096633261630909677596628376317932038377337272805484059171378721890009987357060990307392608269074147894682588988526902314655725947:ℝ)/90854840536950861320311735929324187406420812122221406653899459921337051799566215127359761255554100070335434282775878524919257224970240),((66410902501360556206917626866318578568305866456269876124069841640162918249417067116140657728616246895965733069220812499770592244886459:ℝ)/22713710134237715330077933982331046851605203030555351663474864980334262949891553781839940313888525017583858570693969631229814306242560)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 8 7 task base*P.val).trace) ((matrix 8 7 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite13Trial

namespace SpectralMenus.PrimitiveSite13Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite13Data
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-51184826275523347909498817976493344)) (.leaf (-74678060804292726906656714268373568))) (.fork (.leaf (-131396247071281385154631559308710784)) (.leaf (-30361140945712665480008675819727904))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-100288093086329679707026319394146048)) (.leaf (41281717896524112897699613552163712))) (.fork (.leaf (-133359375834212659135669830288250368)) (.leaf (-30361140945712665480008675819727904))))
def taskUDataPart2 : Table Int := (.fork (.fork (.leaf (-47998561763284333157130128383296808)) (.leaf (-336391203363054545411982162029478208))) (.fork (.leaf (146514388019391489027521639102408960)) (.leaf (-30361140945712665480008675819727904))))
def taskUDataPart3 : Table Int := (.fork (.fork (.leaf (44543041777504366226241804901911232)) (.leaf (70212950727426697564629674406084992))) (.fork (.leaf (-146690126896715229362631463179596160)) (.leaf (-30361140945712665480008675819727904))))
def taskUDataPart4 : Table Int := (.fork (.fork (.leaf (-50693471544420159246549417822859808)) (.leaf (-4440120549637766984782794617292480))) (.fork (.leaf (-19129736471272279334931324494534720)) (.leaf (-30361140945712665480008675819727904))))
def taskUDataPart5 : Table Int := (.fork (.fork (.leaf (50843604649873286701509396373440832)) (.leaf (-154484529211612569396598445751642656))) (.fork (.leaf (-149270374502958945877520753233145472)) (.leaf (-30361140945712665480008675819727904))))
def taskUDataPart6 : Table Int := (.fork (.fork (.leaf (-131184657394058494617903041547312048)) (.leaf (121688811714391490635165077650804480))) (.fork (.leaf (44056656930717300628139372390639712)) (.leaf (-30361140945712665480008675819727904))))
def taskUDataPart7 : Table Int := (.fork (.fork (.leaf (220013798072187512078309983788765312)) (.leaf (-30361140945712665480008675819727904))) (.fork (.leaf (-122217402807763553011855088408752208)) (.leaf (-30361140945712665480008675819727904))))
def taskUDataPart8 : Table Int := (.fork (.fork (.fork taskUDataPart0 taskUDataPart1) (.fork taskUDataPart2 taskUDataPart3)) (.fork (.fork taskUDataPart4 taskUDataPart5) (.fork taskUDataPart6 taskUDataPart7)))
def taskUDataTree : Table Int := taskUDataPart8
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*3+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (63135891281680331412859938137916521893306487027664128)) (.leaf (31658992018603786652727272539016464720296731386069632))) (.fork (.leaf (51980767272282942643903284503324659863039531310417408)) (.leaf (31658992018603786652727272539016464720296731386069632))))
def taskSmallDataPart1 : Table Int := (.fork (.fork (.leaf (64561733249400847869827901092105909872)) (.leaf (31658992018603786652727272539016464720296731386069632))) (.fork (.leaf (64561733249400847869827901092105909872)) (.leaf (31658992018603786652727272539016464720296731386069632))))
def taskSmallDataPart2 : Table Int := (.fork (.fork (.leaf (-70865517494224398922396479930459673536)) (.leaf (31658992018603786652727272539016464720296731386069632))) (.fork (.leaf (-73280660231350820118613651160260293952)) (.leaf (31658992018603786652727272539016464720296731386069632))))
def taskSmallDataTree : Table Int := (.fork (.fork taskSmallDataPart0 taskSmallDataPart1) (.fork taskSmallDataPart2 taskSmallDataPart2))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*3+j)
noncomputable def taskValue : ℝ := ((10304857537235597083984763225841200877608890608622798423774875234222654339484284860973106851640307860635010870192381961:ℝ)/1681153273071109300890483167540093576327950618383047675211395804757756587165152570007717957859145622084290100852686848)
theorem task_value : (matrix 8 7 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 task base)
  have v := trace_value (w:=7) (r:=3) (n:=8) task base denom u inv taskU taskSmall
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 3 inv taskSmall=(63313044708775508484002385259568338192029023899378473515672833439063988261791446185818768496478051495741506786461994768384) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (-113721876252779170546884554302893632)) (.leaf (-16311892915168137828021871950113792))) (.fork (.leaf (-104765065941325227377557705712483968)) (.leaf (-39712474730255929627900416121420864))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-13737573108882449351970189696927504)) (.leaf (-18938353033539783799487651777086092))) (.fork (.leaf (-57890662718267335086850982367173472)) (.leaf (-39712474730255929627900416121420864))))
def cost0UDataPart2 : Table Int := (.fork (.fork (.leaf (-54835073974766490727204126804882048)) (.leaf (-155372428938509597173179101589176768))) (.fork (.leaf (-29391526277066565401712016339179136)) (.leaf (-39712474730255929627900416121420864))))
def cost0UDataPart3 : Table Int := (.fork (.fork (.leaf (-34263716297899574270127460310049920)) (.leaf (19610075577236044475269603131826944))) (.fork (.leaf (-33853911903107747646668244936181216)) (.leaf (-39712474730255929627900416121420864))))
def cost0UDataPart4 : Table Int := (.fork (.fork (.leaf (-59625292436168245584598000600626048)) (.leaf (-83489657443094166202863868264014976))) (.fork (.leaf (-27667990173754637123088036989066112)) (.leaf (-39712474730255929627900416121420864))))
def cost0UDataPart5 : Table Int := (.fork (.fork (.leaf (-11385186134206556477405041806157316)) (.leaf (-137736186603294658747784595002448640))) (.fork (.leaf (-21900948408649525667942947240643456)) (.leaf (-39712474730255929627900416121420864))))
def cost0UDataPart6 : Table Int := (.fork (.fork (.leaf (-45747540862821271373556788687589504)) (.leaf (62095894850308721967043387660168512))) (.fork (.leaf (-4184944495185995643443682875569568)) (.leaf (-39712474730255929627900416121420864))))
def cost0UDataPart7 : Table Int := (.fork (.fork (.leaf (109378463355597281444410103460719648)) (.leaf (-39712474730255929627900416121420864))) (.fork (.leaf (-187478141686270247597793150131301984)) (.leaf (-39712474730255929627900416121420864))))
def cost0UDataPart8 : Table Int := (.fork (.fork (.fork cost0UDataPart0 cost0UDataPart1) (.fork cost0UDataPart2 cost0UDataPart3)) (.fork (.fork cost0UDataPart4 cost0UDataPart5) (.fork cost0UDataPart6 cost0UDataPart7)))
def cost0UDataTree : Table Int := cost0UDataPart8
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*3+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (37831292251695132904527489412563848336850909215531520)) (.leaf (14035821559949553065348429533157014366518025487365216))) (.fork (.leaf (15015040018966970531187966932862233807852583063824384)) (.leaf (14035821559949553065348429533157014366518025487365216))))
def cost0SmallDataPart1 : Table Int := (.fork (.fork (.leaf (8861551797292682169520441303662119637747982700150432)) (.leaf (14035821559949553065348429533157014366518025487365216))) (.fork (.leaf (8861551797292682169520441303662119637747982700150432)) (.leaf (14035821559949553065348429533157014366518025487365216))))
def cost0SmallDataPart2 : Table Int := (.fork (.fork (.leaf (-2866986767901449110283297647889483859243796469747328)) (.leaf (14035821559949553065348429533157014366518025487365216))) (.fork (.leaf (-5412384086353076865469615994204334052789945330142784)) (.leaf (14035821559949553065348429533157014366518025487365216))))
def cost0SmallDataTree : Table Int := (.fork (.fork cost0SmallDataPart0 cost0SmallDataPart1) (.fork cost0SmallDataPart2 cost0SmallDataPart2))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*3+j)
noncomputable def cost0Value : ℝ := ((56348125672290110263492659811383425040986577919175231318104660813300706164508302709684235947358344044525057126398905059:ℝ)/20173839276853311610685798010481122915935407420596572102536749657093079045981830840092615494309747465011481210232242176)
theorem cost0_value : (matrix 8 7 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 cost0 base)
  have v := trace_value (w:=7) (r:=3) (n:=8) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 3 inv cost0Small=(28850240344212536454908241823428313620985127894617718434869586336409961556228250987358328805047472150796829248716239390208) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-10304857537235597083984763225841200877608890608622798423774875234222654339484284860973106851640307860635010870192381961:ℝ)/1681153273071109300890483167540093576327950618383047675211395804757756587165152570007717957859145622084290100852686848),((58984765825364641548056579827472199370843673134888027096950677911231445515091761735738616041499855027290173376913268013:ℝ)/20173839276853311610685798010481122915935407420596572102536749657093079045981830840092615494309747465011481210232242176)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 8 7 task base*P.val).trace) ((matrix 8 7 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite13Saved

namespace SpectralMenus.PrimitiveSite13
open PrimitiveSite13Data ArchiveModel Matrix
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
    (fun P => (by norm_num [PrimitiveSite13Floor.value] : ((-6901356543181477:ℝ)/1125899906842624)≤PrimitiveSite13Floor.value).trans (PrimitiveSite13Floor.floor P)) PrimitiveSite13Trial.P
  rw [PrimitiveSite13Trial.branch0]; norm_num [PrimitiveSite13Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-862670094781715:ℝ)/140737488355328)≤(branch M 0 PrimitiveSite13Saved.P).eval price ∧
    (branch M 0 PrimitiveSite13Saved.P).eval price≤((-6901355088651771:ℝ)/1125899906842624) := by
  rw [PrimitiveSite13Saved.branch0]; norm_num [PrimitiveSite13Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 8) (Fin 3) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 8 3 PrimitiveSite13Saved.u PrimitiveSite13Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-862670094781715:ℝ)/140737488355328)≤x ∧ x≤((-6901355088651771:ℝ)/1125899906842624) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite13Saved.P _ PrimitiveSite13Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite13
