import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite14Data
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

end SpectralMenus.PrimitiveSite14Data

namespace SpectralMenus.PrimitiveSite14Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite14Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (661054026130767182075584369032914)) (.leaf (-1482939755567416701285358935806048))) (.fork (.leaf (2020787273445756338598558241361471)) (.leaf (485213887755332254154774557005968))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-1871023480944126372548340733111209)) (.leaf (-663965158787496927692555224020286))) (.fork (.leaf (1670086451160706364211748078664695)) (.leaf (485213887755332254154774557005968))))
def negFactorDataPart2 : Table Int := (.fork (.fork (.leaf (418224090326760679491427283072462)) (.leaf (5131137749992866238981386214907812))) (.fork (.leaf (2518910508716171886448059794482358)) (.leaf (485213887755332254154774557005968))))
def negFactorDataPart3 : Table Int := (.fork (.fork (.leaf (62418022613106043843095217879057)) (.leaf (742470838025652910835213936651603))) (.fork (.leaf (2132861250614752010939646828209863)) (.leaf (485213887755332254154774557005968))))
def negFactorDataPart4 : Table Int := (.fork (.fork (.leaf (-1104283022288468384883196046487618)) (.leaf (-227679635967392780082627684650114))) (.fork (.leaf (314396196806058006902768592022898)) (.leaf (485213887755332254154774557005968))))
def negFactorDataPart5 : Table Int := (.fork (.fork (.leaf (-911553415215257060761404664984043)) (.leaf (2834637181882333461018928040130249))) (.fork (.leaf (-2973513354896382247619349748198119)) (.leaf (485213887755332254154774557005968))))
def negFactorDataPart6 : Table Int := (.fork (.fork (.leaf (1433527783706870804722005143237399)) (.leaf (1596488526866448959344926142188329))) (.fork (.leaf (-565167453433620983992490105528251)) (.leaf (485213887755332254154774557005968))))
def negFactorDataPart7 : Table Int := (.fork (.fork (.leaf (3406651492748096938628705219322228)) (.leaf (485213887755332254154774557005968))) (.fork (.leaf (1970970881592602878488595764668705)) (.leaf (485213887755332254154774557005968))))
def negFactorDataPart8 : Table Int := (.fork (.fork (.fork negFactorDataPart0 negFactorDataPart1) (.fork negFactorDataPart2 negFactorDataPart3)) (.fork (.fork negFactorDataPart4 negFactorDataPart5) (.fork negFactorDataPart6 negFactorDataPart7)))
def negFactorDataTree : Table Int := negFactorDataPart8
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*3+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (2108254667786101221138410030986783)) (.leaf (-41092677178756702639520608457231))) (.fork (.leaf (1903272798640813199733433060837282)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-612203824568075432352275259339238)) (.leaf (-2882836058662156716448084926090009))) (.fork (.leaf (59980935577092828903351474232889)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart2 : Table Int := (.fork (.fork (.leaf (2887174584499840468515398353427585)) (.leaf (2034224629634551407751306125506520))) (.fork (.leaf (-245320804430346338118864637337859)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart3 : Table Int := (.fork (.fork (.leaf (305469391306589800758330241564793)) (.leaf (-2882836058662156716448084926090009))) (.fork (.leaf (-1044443147137750119580062379304402)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart4 : Table Int := (.fork (.fork (.leaf (-1584963450879797265647844887105458)) (.leaf (701980115412836865600238171765676))) (.fork (.leaf (3334575992375855120557054687950060)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart5 : Table Int := (.fork (.fork (.leaf (-1045489800888854148389895878491076)) (.leaf (-2882836058662156716448084926090009))) (.fork (.leaf (1163698080757919081471998004057308)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart6 : Table Int := (.fork (.fork (.leaf (1482244849898944914726786606587095)) (.leaf (-826945552516301262867161435414721))) (.fork (.leaf (343027938418904756568954321906742)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart7 : Table Int := (.fork (.fork (.leaf (1552301162722162967814310473361443)) (.leaf (-2882836058662156716448084926090009))) (.fork (.leaf (81706917087528560893369131822103)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart8 : Table Int := (.fork (.fork (.fork posFactorDataPart0 posFactorDataPart1) (.fork posFactorDataPart2 posFactorDataPart3)) (.fork (.fork posFactorDataPart4 posFactorDataPart5) (.fork posFactorDataPart6 posFactorDataPart7)))
def posFactorDataPart9 : Table Int := (.fork (.fork (.leaf (701432333923805431438880946658440)) (.leaf (211851428543430954783567158630389))) (.fork (.leaf (-785958514657974234799839326923557)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart10 : Table Int := (.fork (.fork (.leaf (2382930771911228859054222024111944)) (.leaf (-2882836058662156716448084926090009))) (.fork (.leaf (-1690971709661113130233774111829774)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart11 : Table Int := (.fork (.fork (.leaf (-920334287063281955018993812973897)) (.leaf (1033606779925695185587646283483140))) (.fork (.leaf (-342794219725019888566311353506440)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart12 : Table Int := (.fork (.fork (.leaf (-1461634893484828189120098894310883)) (.leaf (-2882836058662156716448084926090009))) (.fork (.leaf (-647351423899409817045067633007564)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart13 : Table Int := (.fork (.fork (.leaf (-1059864470290033246831945854662762)) (.leaf (1172276862170078826578109982243861))) (.fork (.leaf (1030889218280373508703115179631651)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart14 : Table Int := (.fork (.fork (.leaf (375214100343371491449175760526349)) (.leaf (-2882836058662156716448084926090009))) (.fork (.leaf (-2867606937444360649600188869356305)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart15 : Table Int := (.fork (.fork (.leaf (2536272769045399711768516029576893)) (.leaf (-2882836058662156716448084926090009))) (.fork (.leaf (2357190547133214768594810886449785)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart16 : Table Int := (.fork (.fork (.leaf (-27844274727641118726217052833698)) (.leaf (-2882836058662156716448084926090009))) (.fork (.leaf (-2084865781722612695109115841507499)) (.leaf (-2882836058662156716448084926090009))))
def posFactorDataPart17 : Table Int := (.fork (.fork (.fork posFactorDataPart9 posFactorDataPart10) (.fork posFactorDataPart11 posFactorDataPart12)) (.fork (.fork posFactorDataPart13 posFactorDataPart14) (.fork posFactorDataPart15 posFactorDataPart16)))
def posFactorDataTree : Table Int := (.fork posFactorDataPart8 posFactorDataPart17)
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*5+j)
noncomputable def price : ℝ := ((8286623314361713:ℝ)/36028797018963968)
noncomputable def value : ℝ := ((-73790410315528783313461500238403427076237714639791272164116050697579:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
def test (i : Nat) := decide (rowError 8 7 3 5 (priced task cost0 36028797018963968 8286623314361713 5192296858534827628530496329220096)
  negFactor posFactor (-19180544466092324701744505192102793928972710916825852500780291334154) i≤(17501402279230037901383061391628653))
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
    task cost overhead (0:Fin 1) base 36028797018963968 8286623314361713 5192296858534827628530496329220096 5192296858534827628530496329220096 (-19180544466092324701744505192102793928972710916825852500780291334154) 17501402279230037901383061391628653 negFactor posFactor 91129731652054809951493785526530733618094359128970474220876151672433
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 3 row0d3 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((8286623314361713:Int):ℝ)/((36028797018963968:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite14Floor

namespace SpectralMenus.PrimitiveSite14Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite14Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (3692173980442023228)) (.leaf (-9017429126346541716))) (.fork (.leaf (22806657312806309633)) (.leaf (5476136457738521058))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-11377280546833947291)) (.leaf (-7493527915132104950))) (.fork (.leaf (9327905884116851099)) (.leaf (5476136457738521058))))
def uDataPart2 : Table Int := (.fork (.fork (.leaf (4720087875344894823)) (.leaf (28658857735842380178))) (.fork (.leaf (15316938468121724950)) (.leaf (5476136457738521058))))
def uDataPart3 : Table Int := (.fork (.fork (.leaf (348622336288688751)) (.leaf (4514801181328957236))) (.fork (.leaf (24071527111109289546)) (.leaf (5476136457738521058))))
def uDataPart4 : Table Int := (.fork (.fork (.leaf (-6714901162727190529)) (.leaf (-2569598246607426213))) (.fork (.leaf (1755991812335820795)) (.leaf (5476136457738521058))))
def uDataPart5 : Table Int := (.fork (.fork (.leaf (-10287815365980261639)) (.leaf (15832251575863052954))) (.fork (.leaf (-18081277970569640108)) (.leaf (5476136457738521058))))
def uDataPart6 : Table Int := (.fork (.fork (.leaf (8006658720805099086)) (.leaf (9707894125837349995))) (.fork (.leaf (-6378494463117472903)) (.leaf (5476136457738521058))))
def uDataPart7 : Table Int := (.fork (.fork (.leaf (20715095322442497279)) (.leaf (5476136457738521058))) (.fork (.leaf (11008430654025761526)) (.leaf (5476136457738521058))))
def uDataPart8 : Table Int := (.fork (.fork (.fork uDataPart0 uDataPart1) (.fork uDataPart2 uDataPart3)) (.fork (.fork uDataPart4 uDataPart5) (.fork uDataPart6 uDataPart7)))
def uDataTree : Table Int := uDataPart8
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*3+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853840948616746932741683)) (.leaf (1361129467683753853863983919717063359097))) (.fork (.leaf (1361129467683753853863296878023822180904)) (.leaf (1361129467683753853863983919717063359097))))
def gDataPart1 : Table Int := (.fork (.fork (.leaf (-22463741570640738564)) (.leaf (1361129467683753853863983919717063359097))) (.fork (.leaf (-22463741570640738564)) (.leaf (1361129467683753853863983919717063359097))))
def gDataPart2 : Table Int := (.fork (.fork (.leaf (12470771586544637087)) (.leaf (1361129467683753853863983919717063359097))) (.fork (.leaf (10325960174073688317)) (.leaf (1361129467683753853863983919717063359097))))
def gDataTree : Table Int := (.fork (.fork gDataPart0 gDataPart1) (.fork gDataPart2 gDataPart2))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*3+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (1852673427797059126804744826261766849583580488175678240407750627397754585791199)) (.leaf (1852673427797059126773390796592098968201697396438692990716213581983972591575863))) (.fork (.leaf (1852673427797059126774325949286296877983141476437606193845292587842876372358155)) (.leaf (1852673427797059126773390796592098968201697396438692990716213581983972591575863))))
def invDataPart1 : Table Int := (.fork (.fork (.leaf (30576060606231641201347192717311418136395461228554093994435)) (.leaf (1852673427797059126773390796592098968201697396438692990716213581983972591575863))) (.fork (.leaf (30576060606231641201347192717311418136395461228554093994435)) (.leaf (1852673427797059126773390796592098968201697396438692990716213581983972591575863))))
def invDataPart2 : Table Int := (.fork (.fork (.leaf (-16974334691199184383126067011781082583621798872707443187227)) (.leaf (1852673427797059126773390796592098968201697396438692990716213581983972591575863))) (.fork (.leaf (-14054968675060561661553514246747648537596987440567841540579)) (.leaf (1852673427797059126773390796592098968201697396438692990716213581983972591575863))))
def invDataTree : Table Int := (.fork (.fork invDataPart0 invDataPart1) (.fork invDataPart2 invDataPart2))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*3+j)
def denom : Int := 2521728396569246669600187374851981412513685796424850482314602529794060263603758073122955413653619383254052308227068828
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (1444296548892512955885549104849431606)) (.leaf (-2863230357323823547248714381231599371))) (.fork (.leaf (4746733427978065602234632200582931084)) (.leaf (832864230273206525293479677806708752))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-3575382985996793988252466250191689330)) (.leaf (-1719209222047364484400879089064613974))) (.fork (.leaf (3808783253638365549248824014794777038)) (.leaf (832864230273206525293479677806708752))))
def taskUDataPart2 : Table Int := (.fork (.fork (.leaf (1242089996383375861638329155053154815)) (.leaf (11000185266731828313540324793542828378))) (.fork (.leaf (4674247093056169699059136757324946706)) (.leaf (832864230273206525293479677806708752))))
def taskUDataPart3 : Table Int := (.fork (.fork (.leaf (-263641259213001024763250484223786470)) (.leaf (1492386595671580825095226492399763400))) (.fork (.leaf (4056940945185357642400959332310284066)) (.leaf (832864230273206525293479677806708752))))
def taskUDataPart4 : Table Int := (.fork (.fork (.leaf (-1936780430415809095796251932618865358)) (.leaf (-298253587203710898335082594415994271))) (.fork (.leaf (1086483179385042876270935124339736196)) (.leaf (832864230273206525293479677806708752))))
def taskUDataPart5 : Table Int := (.fork (.fork (.leaf (-2098505166917359965504533748709385632)) (.leaf (5334989996846251051138423187208588176))) (.fork (.leaf (-5621770467539940797086024439139887210)) (.leaf (832864230273206525293479677806708752))))
def taskUDataPart6 : Table Int := (.fork (.fork (.leaf (3601369255820583149732998501894382314)) (.leaf (2629562472811839937411369664815813534))) (.fork (.leaf (-1102382339071992244735132966686567234)) (.leaf (832864230273206525293479677806708752))))
def taskUDataPart7 : Table Int := (.fork (.fork (.leaf (6798751299627689633785944737871425054)) (.leaf (832864230273206525293479677806708752))) (.fork (.leaf (3624771142301113147513799609610309408)) (.leaf (832864230273206525293479677806708752))))
def taskUDataPart8 : Table Int := (.fork (.fork (.fork taskUDataPart0 taskUDataPart1) (.fork taskUDataPart2 taskUDataPart3)) (.fork (.fork taskUDataPart4 taskUDataPart5) (.fork taskUDataPart6 taskUDataPart7)))
def taskUDataTree : Table Int := taskUDataPart8
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*3+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (511132134923964287431418150174061830498273481118083170580)) (.leaf (258607446244996675214048848617371434204591698459502256742))) (.fork (.leaf (425848474991084708754634023929237100954816234010915716224)) (.leaf (258607446244996675214048848617371434204591698459502256742))))
def taskSmallDataPart1 : Table Int := (.fork (.fork (.leaf (-14021956501930241598722081243275828809991643563420567454)) (.leaf (258607446244996675214048848617371434204591698459502256742))) (.fork (.leaf (-14021956501930241598722081243275828809991643563420567454)) (.leaf (258607446244996675214048848617371434204591698459502256742))))
def taskSmallDataPart2 : Table Int := (.fork (.fork (.leaf (-10170587301375018074618484155916738517867489299233900464)) (.leaf (258607446244996675214048848617371434204591698459502256742))) (.fork (.leaf (13383802374084120384007426437104317077716710398486897163)) (.leaf (258607446244996675214048848617371434204591698459502256742))))
def taskSmallDataTree : Table Int := (.fork (.fork taskSmallDataPart0 taskSmallDataPart1) (.fork taskSmallDataPart2 taskSmallDataPart2))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*3+j)
noncomputable def taskValue : ℝ := ((11536636574162784617440097089448145006351530631421399017000439618954828820799803260213292709797629820680873594239781496110859941413049:ℝ)/1892809177853142944149619285768947281873454698430804183085839242354902861476664447556486446187972241759988564764668261512170541416448)
theorem task_value : (matrix 8 7 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 task base)
  have v := trace_value (w:=7) (r:=3) (n:=8) task base denom u inv taskU taskSmall
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 3 inv taskSmall=(2215034222239254646548498641174043841219493881232908611264084406839327133593562225960952200281144925570727730094038047253285108751305408) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (889483403837508333503073164174225184)) (.leaf (-714173793722787300748245025866973420))) (.fork (.leaf (4806900806657906894220610294866791233)) (.leaf (-180070342835082187512737218040953312))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-739543388303819114615106335362706445)) (.leaf (-2273246340892975429429074646255087020))) (.fork (.leaf (2942465995501730358045883465846846874)) (.leaf (-180070342835082187512737218040953312))))
def cost0UDataPart2 : Table Int := (.fork (.fork (.leaf (2123977588046264044326988406292325972)) (.leaf (5988897105058860843423018000463085992))) (.fork (.leaf (390417152186771905352148585429502404)) (.leaf (-180070342835082187512737218040953312))))
def cost0UDataPart3 : Table Int := (.fork (.fork (.leaf (-1655207064307701984741032378141467698)) (.leaf (613389748381618957296316677117627804))) (.fork (.leaf (929803143931651154361657808868264067)) (.leaf (-180070342835082187512737218040953312))))
def cost0UDataPart4 : Table Int := (.fork (.fork (.leaf (317519936426084582500705141272435000)) (.leaf (486912679759323616134873334268411814))) (.fork (.leaf (2160333089124296603847000315082766820)) (.leaf (-180070342835082187512737218040953312))))
def cost0UDataPart5 : Table Int := (.fork (.fork (.leaf (-1982725407106512031632788682968204123)) (.leaf (82696295172644628938169099084470772))) (.fork (.leaf (-912765214133283264660237714042368364)) (.leaf (-180070342835082187512737218040953312))))
def cost0UDataPart6 : Table Int := (.fork (.fork (.leaf (3969505360564680167135497008065325631)) (.leaf (-1200296562565768250457296281053138200))) (.fork (.leaf (-365382460150847060547925140761705756)) (.leaf (-180070342835082187512737218040953312))))
def cost0UDataPart7 : Table Int := (.fork (.fork (.leaf (2602606826859779742332826838910955913)) (.leaf (-180070342835082187512737218040953312))) (.fork (.leaf (-310921968875303052265369848851738437)) (.leaf (-180070342835082187512737218040953312))))
def cost0UDataPart8 : Table Int := (.fork (.fork (.fork cost0UDataPart0 cost0UDataPart1) (.fork cost0UDataPart2 cost0UDataPart3)) (.fork (.fork cost0UDataPart4 cost0UDataPart5) (.fork cost0UDataPart6 cost0UDataPart7)))
def cost0UDataTree : Table Int := cost0UDataPart8
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*3+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (235251588872874279080914638016121796808370423835983770648)) (.leaf (179562359966764497614235960053460170883118093738930725814))) (.fork (.leaf (80236075556189264988305071143054225256282118187825328798)) (.leaf (179562359966764497614235960053460170883118093738930725814))))
def cost0SmallDataPart1 : Table Int := (.fork (.fork (.leaf (-60965028269261917328911216003198556040465098930655075410)) (.leaf (179562359966764497614235960053460170883118093738930725814))) (.fork (.leaf (-60965028269261917328911216003198556040465098930655075410)) (.leaf (179562359966764497614235960053460170883118093738930725814))))
def cost0SmallDataPart2 : Table Int := (.fork (.fork (.leaf (-44219944788587033202489721438542492938642350341586640967)) (.leaf (179562359966764497614235960053460170883118093738930725814))) (.fork (.leaf (58190445104713564346408133313380157165956790237532741820)) (.leaf (179562359966764497614235960053460170883118093738930725814))))
def cost0SmallDataTree : Table Int := (.fork (.fork cost0SmallDataPart0 cost0SmallDataPart1) (.fork cost0SmallDataPart2 cost0SmallDataPart2))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*3+j)
noncomputable def cost0Value : ℝ := ((458583012814218241323029814777147745705889810637758500239615161004827988436603497453101514638558889450328537044198213790854160982672441:ℝ)/181709681073901722638363451433818939059851651049357201576240567266070674701759786965422698834045335208958902217408153105168371975979008)
theorem cost0_value : (matrix 8 7 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 cost0 base)
  have v := trace_value (w:=7) (r:=3) (n:=8) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 3 inv cost0Small=(917166025628436482646059629554295491411779621275517000479230322009655976873206994906203029277117778900657074088396427581708321965344882) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-11536636574162784617440097089448145006351530631421399017000439618954828820799803260213292709797629820680873594239781496110859941413049:ℝ)/1892809177853142944149619285768947281873454698430804183085839242354902861476664447556486446187972241759988564764668261512170541416448),((490540642577035270525164683897052213814148577652659646879157139030815802018889937075041024017693216365584368650931589533532688263456169:ℝ)/181709681073901722638363451433818939059851651049357201576240567266070674701759786965422698834045335208958902217408153105168371975979008)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 8 7 task base*P.val).trace) ((matrix 8 7 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite14Trial

namespace SpectralMenus.PrimitiveSite14Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite14Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (186990429703061824)) (.leaf (428756011274974976))) (.fork (.leaf (1358260819012395264)) (.leaf (407806022947655360))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (550226444237552768)) (.leaf (-215245194712803744))) (.fork (.leaf (757390924376272512)) (.leaf (407806022947655360))))
def uDataPart2 : Table Int := (.fork (.fork (.leaf (460803047768530816)) (.leaf (1747040370103309568))) (.fork (.leaf (-1062750502653264384)) (.leaf (407806022947655360))))
def uDataPart3 : Table Int := (.fork (.fork (.leaf (-473557183252677696)) (.leaf (-519876750687298240))) (.fork (.leaf (1585950214861433600)) (.leaf (407806022947655360))))
def uDataPart4 : Table Int := (.fork (.fork (.leaf (248541898174762976)) (.leaf (-130405146238329248))) (.fork (.leaf (-6643880695336803)) (.leaf (407806022947655360))))
def uDataPart5 : Table Int := (.fork (.fork (.leaf (-597275522867507456)) (.leaf (694251507920629888))) (.fork (.leaf (961598653764964864)) (.leaf (407806022947655360))))
def uDataPart6 : Table Int := (.fork (.fork (.leaf (808465931942720128)) (.leaf (-962977140365448192))) (.fork (.leaf (-397596859425055808)) (.leaf (407806022947655360))))
def uDataPart7 : Table Int := (.fork (.fork (.leaf (-1231605335993278976)) (.leaf (407806022947655360))) (.fork (.leaf (544291918275793024)) (.leaf (407806022947655360))))
def uDataPart8 : Table Int := (.fork (.fork (.fork uDataPart0 uDataPart1) (.fork uDataPart2 uDataPart3)) (.fork (.fork uDataPart4 uDataPart5) (.fork uDataPart6 uDataPart7)))
def uDataTree : Table Int := uDataPart8
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*3+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (5316913046522115108651451844657766473)) (.leaf (5316913046522115513405926492299732992))) (.fork (.leaf (5316913046522117324297810579255251968)) (.leaf (5316913046522115513405926492299732992))))
def gDataPart1 : Table Int := (.fork (.fork (.leaf (1750778165823875978432)) (.leaf (5316913046522115513405926492299732992))) (.fork (.leaf (1750778165823875978432)) (.leaf (5316913046522115513405926492299732992))))
def gDataPart2 : Table Int := (.fork (.fork (.leaf (-15632037845047476126208)) (.leaf (5316913046522115513405926492299732992))) (.fork (.leaf (1320055418204425199616)) (.leaf (5316913046522115513405926492299732992))))
def gDataTree : Table Int := (.fork (.fork gDataPart0 gDataPart1) (.fork gDataPart2 gDataPart2))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*3+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (27606996429958098939571490110875656721910617908996357028920460955699200)) (.leaf (27606996429958096837965682598672759960737762855005278801670862624778525))) (.fork (.leaf (27606996429958087435275561170248624513193807273246937691192282218418358)) (.leaf (27606996429958096837965682598672759960737762855005278801670862624778525))))
def invDataPart1 : Table Int := (.fork (.fork (.leaf (-9090561788510790795455430660447302881548807771558108096)) (.leaf (27606996429958096837965682598672759960737762855005278801670862624778525))) (.fork (.leaf (-9090561788510790795455430660447302881548807771558108096)) (.leaf (27606996429958096837965682598672759960737762855005278801670862624778525))))
def invDataPart2 : Table Int := (.fork (.fork (.leaf (81166197228574593829082907594051012517105093427228324352)) (.leaf (27606996429958096837965682598672759960737762855005278801670862624778525))) (.fork (.leaf (-6854120971858732895607179881236568514323850918188335176)) (.leaf (27606996429958096837965682598672759960737762855005278801670862624778525))))
def invDataTree : Table Int := (.fork (.fork invDataPart0 invDataPart1) (.fork invDataPart2 invDataPart2))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*3+j)
def denom : Int := 146783999493733671425734237431955688186370292811375202967980898404814692580632151465609324879369969300518912
theorem gram_ok : (ints 8 3 u)ᵀ*ints 8 3 u=ints 3 3 g :=
  checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 3 3 inv)ᵀ=ints 3 3 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 3 3 inv*ints 3 3 g=ints 3 3 (diagonalScaled denom) :=
  checked_mul_padded (depth:=2) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 8 3 u)=realMat (ints 8 3 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 2305843009213693952
theorem archived_span : P.val*basis 8 3 u originalScale=basis 8 3 u originalScale := by
  have eq : basis 8 3 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 8 3 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (105239187021647783057143416105682124)) (.leaf (125916988816204628161080424504199328))) (.fork (.leaf (280101569278354087273005859815067968)) (.leaf (87848280552888648991419536733432704))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (165482602355956822799942973485206592)) (.leaf (-22334486073444308421644197596165632))) (.fork (.leaf (278628548563814210620097998758592912)) (.leaf (87848280552888648991419536733432704))))
def taskUDataPart2 : Table Int := (.fork (.fork (.leaf (98825494932836473138081695312147872)) (.leaf (646577427499455310500953056690296208))) (.fork (.leaf (-302319960398253320547411409367817088)) (.leaf (87848280552888648991419536733432704))))
def taskUDataPart3 : Table Int := (.fork (.fork (.leaf (-150734563932523690084462637381117728)) (.leaf (-167220386594327119886364734319142528))) (.fork (.leaf (289586654131916144932066508675313408)) (.leaf (87848280552888648991419536733432704))))
def taskUDataPart4 : Table Int := (.fork (.fork (.leaf (92237483149150990265977390776870144)) (.leaf (8739987995236474662887104302277760))) (.fork (.leaf (12235793240676916491323385625511312)) (.leaf (87848280552888648991419536733432704))))
def taskUDataPart5 : Table Int := (.fork (.fork (.leaf (-99213539742054622284256664623708288)) (.leaf (283575984478807771697384596914001012))) (.fork (.leaf (288731021227806152306649925528701952)) (.leaf (87848280552888648991419536733432704))))
def taskUDataPart6 : Table Int := (.fork (.fork (.leaf (287988057791850894011517852404938094)) (.leaf (-316277323795560849662963119637531520))) (.fork (.leaf (-66151197724324145515803085492613504)) (.leaf (87848280552888648991419536733432704))))
def taskUDataPart7 : Table Int := (.fork (.fork (.leaf (-406322398090793174549642925476656000)) (.leaf (87848280552888648991419536733432704))) (.fork (.leaf (254022685205073405902331700995938580)) (.leaf (87848280552888648991419536733432704))))
def taskUDataPart8 : Table Int := (.fork (.fork (.fork taskUDataPart0 taskUDataPart1) (.fork taskUDataPart2 taskUDataPart3)) (.fork (.fork taskUDataPart4 taskUDataPart5) (.fork taskUDataPart6 taskUDataPart7)))
def taskUDataTree : Table Int := taskUDataPart8
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*3+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (1999570548341831539981391049997757443961809112790835024)) (.leaf (1010312129091956336091355687441424650056556011237957632))) (.fork (.leaf (1658830157771664733904233495578031027865852140368478208)) (.leaf (1010312129091956336091355687441424650056556011237957632))))
def taskSmallDataPart1 : Table Int := (.fork (.fork (.leaf (52121006305533162162694952866887250348754961070840960)) (.leaf (1010312129091956336091355687441424650056556011237957632))) (.fork (.leaf (52121006305533162162694952866887250348754961070840960)) (.leaf (1010312129091956336091355687441424650056556011237957632))))
def taskSmallDataPart2 : Table Int := (.fork (.fork (.leaf (-35964362893288317365927485424280559716647180888296832)) (.leaf (1010312129091956336091355687441424650056556011237957632))) (.fork (.leaf (-46649225768280049324312784272881502941893863722226688)) (.leaf (1010312129091956336091355687441424650056556011237957632))))
def taskSmallDataTree : Table Int := (.fork (.fork taskSmallDataPart0 taskSmallDataPart1) (.fork taskSmallDataPart2 taskSmallDataPart2))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*3+j)
noncomputable def taskValue : ℝ := ((15733537423585993304231662187882262986870763795467051315051295611968259299493716047336402601944528830311866041108547282251:ℝ)/2582251427437226703698076641516538700110372702497998411910513024210442950959550191824529486108807836591115152873479995392)
theorem task_value : (matrix 8 7 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 task base)
  have v := trace_value (w:=7) (r:=3) (n:=8) task base denom u inv taskU taskSmall
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 3 inv taskSmall=(128889138574016457148265776643131498388445297012466084372900213653243980181452521859779810115129580177914806608761219336200192) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (52116227397865426722077506611354672)) (.leaf (55699009916837079412819813672444032))) (.fork (.leaf (286934463859584148477361420434319616)) (.leaf (-35851567059395715409770307941196672))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-20860300940774318036439661265798912)) (.leaf (-74955116274233592524119623991859584))) (.fork (.leaf (210943742615762222265518127586716512)) (.leaf (-35851567059395715409770307941196672))))
def cost0UDataPart2 : Table Int := (.fork (.fork (.leaf (166555791889306586321468815109798272)) (.leaf (450503802584225952626986627114542456))) (.fork (.leaf (-68809481434838821987748716816684032)) (.leaf (-35851567059395715409770307941196672))))
def cost0UDataPart3 : Table Int := (.fork (.fork (.leaf (-185050655603018085281138304011523828)) (.leaf (-29746695590243091118376418090499584))) (.fork (.leaf (89657191461990585725582832356865888)) (.leaf (-35851567059395715409770307941196672))))
def cost0UDataPart4 : Table Int := (.fork (.fork (.leaf (-48338076062433607609770392728181760)) (.leaf (20446801269962402110097652184055424))) (.fork (.leaf (162219413061887053436658141429634832)) (.leaf (-35851567059395715409770307941196672))))
def cost0UDataPart5 : Table Int := (.fork (.fork (.leaf (-84917576670352295280771459571782144)) (.leaf (-42035231210617015181697999818495944))) (.fork (.leaf (5626872124762560379895127182642176)) (.leaf (-35851567059395715409770307941196672))))
def cost0UDataPart6 : Table Int := (.fork (.fork (.leaf (306407158380161926339893889894913320)) (.leaf (-22562131936736267901839196001160192))) (.fork (.leaf (1649314355422878856279912162273024)) (.leaf (-35851567059395715409770307941196672))))
def cost0UDataPart7 : Table Int := (.fork (.fork (.leaf (-137382086421183992769611617711540352)) (.leaf (-35851567059395715409770307941196672))) (.fork (.leaf (-32202555814608250577462465777598304)) (.leaf (-35851567059395715409770307941196672))))
def cost0UDataPart8 : Table Int := (.fork (.fork (.fork cost0UDataPart0 cost0UDataPart1) (.fork cost0UDataPart2 cost0UDataPart3)) (.fork (.fork cost0UDataPart4 cost0UDataPart5) (.fork cost0UDataPart6 cost0UDataPart7)))
def cost0UDataTree : Table Int := cost0UDataPart8
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*3+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (1244123878088300916157827524679113190648176129632896464)) (.leaf (657583401780936514878724829564447797985404977458307072))) (.fork (.leaf (285319406021478202546413666251125455678725308338601984)) (.leaf (657583401780936514878724829564447797985404977458307072))))
def cost0SmallDataPart1 : Table Int := (.fork (.fork (.leaf (-250204509762434493073397606587895747382947153990812928)) (.leaf (657583401780936514878724829564447797985404977458307072))) (.fork (.leaf (-250204509762434493073397606587895747382947153990812928)) (.leaf (657583401780936514878724829564447797985404977458307072))))
def cost0SmallDataPart2 : Table Int := (.fork (.fork (.leaf (14121454841091457853200447122320728320325306494802944)) (.leaf (657583401780936514878724829564447797985404977458307072))) (.fork (.leaf (-174671246745075491841917545700897930186640383598809088)) (.leaf (657583401780936514878724829564447797985404977458307072))))
def cost0SmallDataTree : Table Int := (.fork (.fork cost0SmallDataPart0 cost0SmallDataPart1) (.fork cost0SmallDataPart2 cost0SmallDataPart2))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*3+j)
noncomputable def cost0Value : ℝ := ((7370268299512705529854770908409662847372391698680905692790988225689057800466318634737006644957188016222488952143487997675:ℝ)/2582251427437226703698076641516538700110372702497998411910513024210442950959550191824529486108807836591115152873479995392)
theorem cost0_value : (matrix 8 7 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 cost0 base)
  have v := trace_value (w:=7) (r:=3) (n:=8) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 3 inv cost0Small=(60377237909608083700570283281691958045674632795593979435343775544844761501420082255765558435489284228894629495959453676953600) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-15733537423585993304231662187882262986870763795467051315051295611968259299493716047336402601944528830311866041108547282251:ℝ)/2582251427437226703698076641516538700110372702497998411910513024210442950959550191824529486108807836591115152873479995392),((7824413805601522773928181073919539404436142357024825652898056866477395221040356972752289285108907813910306602779379303097:ℝ)/2582251427437226703698076641516538700110372702497998411910513024210442950959550191824529486108807836591115152873479995392)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 8 7 task base*P.val).trace) ((matrix 8 7 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite14Saved

namespace SpectralMenus.PrimitiveSite14
open PrimitiveSite14Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((8286623314361713:ℝ)/36028797018963968)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 8 7 task base) (PackedBand.symmetric 8 7 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 8), J.card=3 ∧
    (∀ T : Finset (Fin 8), T.card=3 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-3081631322415187:ℝ)/562949953421312)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-3081631322415079:ℝ)/562949953421312) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite14Floor.value] : ((-3081631322415187:ℝ)/562949953421312)≤PrimitiveSite14Floor.value).trans (PrimitiveSite14Floor.floor P)) PrimitiveSite14Trial.P
  rw [PrimitiveSite14Trial.branch0]; norm_num [PrimitiveSite14Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-6075400367342677:ℝ)/1125899906842624)≤(branch M 0 PrimitiveSite14Saved.P).eval price ∧
    (branch M 0 PrimitiveSite14Saved.P).eval price≤((-6075395450430883:ℝ)/1125899906842624) := by
  rw [PrimitiveSite14Saved.branch0]; norm_num [PrimitiveSite14Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 8) (Fin 3) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 8 3 PrimitiveSite14Saved.u PrimitiveSite14Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-6075400367342677:ℝ)/1125899906842624)≤x ∧ x≤((-6075395450430883:ℝ)/1125899906842624) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite14Saved.P _ PrimitiveSite14Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite14
