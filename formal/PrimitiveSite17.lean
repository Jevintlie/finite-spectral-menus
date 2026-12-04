import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite17Data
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

end SpectralMenus.PrimitiveSite17Data

namespace SpectralMenus.PrimitiveSite17Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite17Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (237225447737990678705249795384347)) (.leaf (-344808387351386787091589271151909))) (.fork (.leaf (367482711818036423597420884272627)) (.leaf (63229873295797083140873660655884))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-2347546984234528023087669512047925)) (.leaf (695260826398445103668514013186918))) (.fork (.leaf (3782131335525998298769879408122121)) (.leaf (63229873295797083140873660655884))))
def negFactorDataPart2 : Table Int := (.fork (.fork (.leaf (464331328844100920234050745480348)) (.leaf (-901444809305243456713263782277383))) (.fork (.leaf (-265359069712293528348651954028771)) (.leaf (63229873295797083140873660655884))))
def negFactorDataPart3 : Table Int := (.fork (.fork (.leaf (-2036602907996392605738295986333752)) (.leaf (102058862985063956583219304952177))) (.fork (.leaf (499451451766437667669800135229924)) (.leaf (63229873295797083140873660655884))))
def negFactorDataPart4 : Table Int := (.fork (.fork (.leaf (272340518362825474707288580466107)) (.leaf (-445702371380163133556459248030552))) (.fork (.leaf (-3742288577472941609858569551778166)) (.leaf (63229873295797083140873660655884))))
def negFactorDataPart5 : Table Int := (.fork (.fork (.leaf (-151620839165198637805812588706806)) (.leaf (-644165692111020076564070559545840))) (.fork (.leaf (1224752937050926597818250491217332)) (.leaf (63229873295797083140873660655884))))
def negFactorDataPart6 : Table Int := (.fork (.fork (.leaf (1723703779144711987958798212095930)) (.leaf (-2789686746284517846305325225450545))) (.fork (.leaf (-31743625978513331520684804858101)) (.leaf (63229873295797083140873660655884))))
def negFactorDataPart7 : Table Int := (.fork (.fork (.leaf (1842000823203566708659148559623202)) (.leaf (63229873295797083140873660655884))) (.fork (.leaf (988777443720824146245053687497155)) (.leaf (63229873295797083140873660655884))))
def negFactorDataPart8 : Table Int := (.fork (.fork (.fork negFactorDataPart0 negFactorDataPart1) (.fork negFactorDataPart2 negFactorDataPart3)) (.fork (.fork negFactorDataPart4 negFactorDataPart5) (.fork negFactorDataPart6 negFactorDataPart7)))
def negFactorDataTree : Table Int := negFactorDataPart8
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*3+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-541034380618671849051185241088266)) (.leaf (-2090621950731995859862483541498254))) (.fork (.leaf (660780201158017408214946945688032)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (1023645027077375467781423276000023)) (.leaf (7227672999960211692423535290918682))) (.fork (.leaf (-3084821751712625684669280139801855)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart2 : Table Int := (.fork (.fork (.leaf (7583655505833679455596529261901469)) (.leaf (-81025914144447597931872712209317))) (.fork (.leaf (425536955434370659350814215278845)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart3 : Table Int := (.fork (.fork (.leaf (-5112093223839407740837449381034283)) (.leaf (7227672999960211692423535290918682))) (.fork (.leaf (6158157872031415599643700599068248)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart4 : Table Int := (.fork (.fork (.leaf (3509975531489838741407151204650502)) (.leaf (-531579048803076866835760961468823))) (.fork (.leaf (5764392555539846967503735473124347)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart5 : Table Int := (.fork (.fork (.leaf (-21804113336742024005901421257664)) (.leaf (7227672999960211692423535290918682))) (.fork (.leaf (-1861830217480805755879756910355191)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart6 : Table Int := (.fork (.fork (.leaf (4246036382438947312623625561737302)) (.leaf (-3019536951143286864515260070358549))) (.fork (.leaf (808278492559475405497227065299186)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart7 : Table Int := (.fork (.fork (.leaf (1157850561985945036970366484272195)) (.leaf (7227672999960211692423535290918682))) (.fork (.leaf (29241949694179495437675817765532)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart8 : Table Int := (.fork (.fork (.fork posFactorDataPart0 posFactorDataPart1) (.fork posFactorDataPart2 posFactorDataPart3)) (.fork (.fork posFactorDataPart4 posFactorDataPart5) (.fork posFactorDataPart6 posFactorDataPart7)))
def posFactorDataPart9 : Table Int := (.fork (.fork (.leaf (821184672052275817612992655877008)) (.leaf (308552791028188854984501430869590))) (.fork (.leaf (3172861962175390054513573325529867)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart10 : Table Int := (.fork (.fork (.leaf (603171130396208065697655028715579)) (.leaf (7227672999960211692423535290918682))) (.fork (.leaf (3055624204853461765714965178765)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart11 : Table Int := (.fork (.fork (.leaf (109627294009606547540718349305562)) (.leaf (717510496949601612774929886877582))) (.fork (.leaf (-102090765605787396210361664852238)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart12 : Table Int := (.fork (.fork (.leaf (1201198365432789272813317463281065)) (.leaf (7227672999960211692423535290918682))) (.fork (.leaf (5576834572223361946433325998068757)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart13 : Table Int := (.fork (.fork (.leaf (1624329233617936453304730144186469)) (.leaf (854434595800578635720142742075956))) (.fork (.leaf (-2631795964756857882660705771862677)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart14 : Table Int := (.fork (.fork (.leaf (2244449009455659426224257119930610)) (.leaf (7227672999960211692423535290918682))) (.fork (.leaf (-2830498480223307423842994235534551)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart15 : Table Int := (.fork (.fork (.leaf (-609653119664023853507067756206977)) (.leaf (7227672999960211692423535290918682))) (.fork (.leaf (3731389478724875909546057173577120)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart16 : Table Int := (.fork (.fork (.leaf (304820081118836018148289679702777)) (.leaf (7227672999960211692423535290918682))) (.fork (.leaf (-1891440267120134222043245762851477)) (.leaf (7227672999960211692423535290918682))))
def posFactorDataPart17 : Table Int := (.fork (.fork (.fork posFactorDataPart9 posFactorDataPart10) (.fork posFactorDataPart11 posFactorDataPart12)) (.fork (.fork posFactorDataPart13 posFactorDataPart14) (.fork posFactorDataPart15 posFactorDataPart16)))
def posFactorDataTree : Table Int := (.fork posFactorDataPart8 posFactorDataPart17)
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*5+j)
noncomputable def price : ℝ := ((8601875288277647:ℝ)/4503599627370496)
noncomputable def value : ℝ := ((-3700150601744224916570784163116270673701711470706424504175779773087:ℝ)/1684996666696914987166688442938726917102321526408785780068975640576)
def test (i : Nat) := decide (rowError 8 7 3 5 (priced task cost0 4503599627370496 8601875288277647 5192296858534827628530496329220096)
  negFactor posFactor (-2824135551320473782593528761730499226246213800406609168981313061874) i≤(36607436752472862812165382985569262))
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
    task cost overhead (0:Fin 1) base 4503599627370496 8601875288277647 5192296858534827628530496329220096 5192296858534827628530496329220096 (-2824135551320473782593528761730499226246213800406609168981313061874) 36607436752472862812165382985569262 negFactor posFactor 57459997346352497029461916108342764287330896848067902096362307953232
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 3 row0d3 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((8601875288277647:Int):ℝ)/((4503599627370496:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite17Floor

namespace SpectralMenus.PrimitiveSite17Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite17Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (1425607280755601073)) (.leaf (-2960801062463407544))) (.fork (.leaf (11844838972864921035)) (.leaf (2038048711892108966))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-20157919180838058779)) (.leaf (22409904651265230335))) (.fork (.leaf (22728733447917899283)) (.leaf (2038048711892108966))))
def uDataPart2 : Table Int := (.fork (.fork (.leaf (14966499493282617332)) (.leaf (-5417236201253863202))) (.fork (.leaf (-2278585569143349306)) (.leaf (2038048711892108966))))
def uDataPart3 : Table Int := (.fork (.fork (.leaf (-12238973353543469574)) (.leaf (876359163653532792))) (.fork (.leaf (16098504312405331910)) (.leaf (2038048711892108966))))
def uDataPart4 : Table Int := (.fork (.fork (.leaf (2338533880554242177)) (.leaf (-14366044031579280984))) (.fork (.leaf (-22489298233410239335)) (.leaf (2038048711892108966))))
def uDataPart5 : Table Int := (.fork (.fork (.leaf (-4887099085444059889)) (.leaf (-3871116313375914188))) (.fork (.leaf (10516709947603825109)) (.leaf (2038048711892108966))))
def uDataPart6 : Table Int := (.fork (.fork (.leaf (10358604782268962213)) (.leaf (-23954485405025827332))) (.fork (.leaf (-1023172318148458009)) (.leaf (2038048711892108966))))
def uDataPart7 : Table Int := (.fork (.fork (.leaf (15816894815965551849)) (.leaf (2038048711892108966))) (.fork (.leaf (5942062018456780930)) (.leaf (2038048711892108966))))
def uDataPart8 : Table Int := (.fork (.fork (.fork uDataPart0 uDataPart1) (.fork uDataPart2 uDataPart3)) (.fork (.fork uDataPart4 uDataPart5) (.fork uDataPart6 uDataPart7)))
def uDataTree : Table Int := uDataPart8
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*3+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853857181535797198563536)) (.leaf (1361129467683753853833602692788097263588))) (.fork (.leaf (1361129467683753853864704288851855197912)) (.leaf (1361129467683753853833602692788097263588))))
def gDataPart1 : Table Int := (.fork (.fork (.leaf (-34159982948398739064)) (.leaf (1361129467683753853833602692788097263588))) (.fork (.leaf (-34159982948398739064)) (.leaf (1361129467683753853833602692788097263588))))
def gDataPart2 : Table Int := (.fork (.fork (.leaf (21027217539790092273)) (.leaf (1361129467683753853833602692788097263588))) (.fork (.leaf (3620706476085331102)) (.leaf (1361129467683753853833602692788097263588))))
def gDataTree : Table Int := (.fork (.fork gDataPart0 gDataPart1) (.fork gDataPart2 gDataPart2))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*3+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (1852673427797059126765307711375536831820757488924396359274267356381160402693852)) (.leaf (1852673427797059126797401569409113685144700676861204846143332205206027532230303))) (.fork (.leaf (1852673427797059126755068270514735713810824955862603527544116050996820797731072)) (.leaf (1852673427797059126797401569409113685144700676861204846143332205206027532230303))))
def invDataPart1 : Table Int := (.fork (.fork (.leaf (46496159406640084194650754048658618080030812258225302409214)) (.leaf (1852673427797059126797401569409113685144700676861204846143332205206027532230303))) (.fork (.leaf (46496159406640084194650754048658618080030812258225302409214)) (.leaf (1852673427797059126797401569409113685144700676861204846143332205206027532230303))))
def invDataPart2 : Table Int := (.fork (.fork (.leaf (-28620765416804980615781993328383640304027915196269064624052)) (.leaf (1852673427797059126797401569409113685144700676861204846143332205206027532230303))) (.fork (.leaf (-4928250278433146976811072262226423349301686906028753549144)) (.leaf (1852673427797059126797401569409113685144700676861204846143332205206027532230303))))
def invDataTree : Table Int := (.fork (.fork invDataPart0 invDataPart1) (.fork invDataPart2 invDataPart2))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*3+j)
def denom : Int := 2521728396569246669576582653439912265224080193630488104594646426233346762032935714821957363434156688579659051108094780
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (15558776325372885492946729297818208448)) (.leaf (-19304697085927224704794771005712468904))) (.fork (.leaf (25170277462790660300781399920317159088)) (.leaf (23277357373895165360453643730101172096))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-33366964693833466427716874199518538352)) (.leaf (48809060983765235571224484900777038096))) (.fork (.leaf (51333839639310003705641029265023517472)) (.leaf (23277357373895165360453643730101172096))))
def taskUDataPart2 : Table Int := (.fork (.fork (.leaf (15866674052043156707488024330394717360)) (.leaf (-15170537097798416988578700138350522816))) (.fork (.leaf (-8809215819347977900509778285670402224)) (.leaf (23277357373895165360453643730101172096))))
def taskUDataPart3 : Table Int := (.fork (.fork (.leaf (-41604805107401223337206748224464813968)) (.leaf (-15771649629397210597259412146003179104))) (.fork (.leaf (25256764412107840704429903927050705392)) (.leaf (23277357373895165360453643730101172096))))
def taskUDataPart4 : Table Int := (.fork (.fork (.leaf (-191572127978038285628110838144972144)) (.leaf (3771280286238424652020137052620341632))) (.fork (.leaf (-36974339842169982270255857394503188336)) (.leaf (23277357373895165360453643730101172096))))
def taskUDataPart5 : Table Int := (.fork (.fork (.leaf (716787243639747779326114059860311888)) (.leaf (-7352838940637403956102344574192164288))) (.fork (.leaf (2906703449764381650700326533931722576)) (.leaf (23277357373895165360453643730101172096))))
def taskUDataPart6 : Table Int := (.fork (.fork (.leaf (25598136677355922770138202094673357344)) (.leaf (-60590101494737922047043866900863713264))) (.fork (.leaf (7816795338446977042150951000953280272)) (.leaf (23277357373895165360453643730101172096))))
def taskUDataPart7 : Table Int := (.fork (.fork (.leaf (34212190535312894397072986327802579760)) (.leaf (23277357373895165360453643730101172096))) (.fork (.leaf (23395108173930247787701359503403349752)) (.leaf (23277357373895165360453643730101172096))))
def taskUDataPart8 : Table Int := (.fork (.fork (.fork taskUDataPart0 taskUDataPart1) (.fork taskUDataPart2 taskUDataPart3)) (.fork (.fork taskUDataPart4 taskUDataPart5) (.fork taskUDataPart6 taskUDataPart7)))
def taskUDataTree : Table Int := taskUDataPart8
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*3+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (3044483161844632204369789985770033168981580132994397650080)) (.leaf (2017770056853573745233065248426662275946890700346985128448))) (.fork (.leaf (2758673147852074299585622063865404400860370580214735033344)) (.leaf (2017770056853573745233065248426662275946890700346985128448))))
def taskSmallDataPart1 : Table Int := (.fork (.fork (.leaf (-211864157487807975894374254650139254614271186594184001952)) (.leaf (2017770056853573745233065248426662275946890700346985128448))) (.fork (.leaf (-211864157487807975894374254650139254614271186594184001952)) (.leaf (2017770056853573745233065248426662275946890700346985128448))))
def taskSmallDataPart2 : Table Int := (.fork (.fork (.leaf (-225876551218147492843240761726716105690489946489944993520)) (.leaf (2017770056853573745233065248426662275946890700346985128448))) (.fork (.leaf (-491384349091846007196351876106027500102706889420864961472)) (.leaf (2017770056853573745233065248426662275946890700346985128448))))
def taskSmallDataTree : Table Int := (.fork (.fork taskSmallDataPart0 taskSmallDataPart1) (.fork taskSmallDataPart2 taskSmallDataPart2))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*3+j)
noncomputable def taskValue : ℝ := ((113200175469258645447869916712559119290335078483479438765309890013126351864459449165695641611400219767084096377000304090907935010414119:ℝ)/22713710134237715329582819000116209422689532732137629638199415904362563229573874177866600207941294834139617957699197895375983487221760)
theorem task_value : (matrix 8 7 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 task base)
  have v := trace_value (w:=7) (r:=3) (n:=8) task base denom u inv taskU taskSmall
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 3 inv taskSmall=(14489622460065106617327349339207567269162890045885368161959665921680173038650809493209042126259228130186764336256038923636215681333007232) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (6852802508710464530391740830249698384)) (.leaf (-8696204235475269129630915558848752832))) (.fork (.leaf (12081740540865018977523394871864293624)) (.leaf (11998446521805435289206635457681446368))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-7863377241693421561294885108974874612)) (.leaf (23480113757082847932838370807841014263))) (.fork (.leaf (6259355796106116447965258833903155432)) (.leaf (11998446521805435289206635457681446368))))
def cost0UDataPart2 : Table Int := (.fork (.fork (.leaf (6921788096276209339826756883759150880)) (.leaf (-3028770411904623718708343849569782563))) (.fork (.leaf (-3526297029242207089323095494267823936)) (.leaf (11998446521805435289206635457681446368))))
def cost0UDataPart3 : Table Int := (.fork (.fork (.leaf (-10680773790628630895988534014275877124)) (.leaf (-8675036333550362311643202552483432192))) (.fork (.leaf (11733281967409384847782423731063405548)) (.leaf (11998446521805435289206635457681446368))))
def cost0UDataPart4 : Table Int := (.fork (.fork (.leaf (-1214725705916265819466136750624797712)) (.leaf (3304282347567122741775140679579335552))) (.fork (.leaf (1041517707682246290467808823565751936)) (.leaf (11998446521805435289206635457681446368))))
def cost0UDataPart5 : Table Int := (.fork (.fork (.leaf (827654648728804368870171658840344695)) (.leaf (-338204154918378131217925687425135232))) (.fork (.leaf (-3489894152438628829083426491205722764)) (.leaf (11998446521805435289206635457681446368))))
def cost0UDataPart6 : Table Int := (.fork (.fork (.leaf (4005982081011978962811287873654142078)) (.leaf (-20307078316188143167448893204053283795))) (.fork (.leaf (4187272749586254004897593131568103376)) (.leaf (11998446521805435289206635457681446368))))
def cost0UDataPart7 : Table Int := (.fork (.fork (.leaf (10374615014882248307856944479715660740)) (.leaf (11998446521805435289206635457681446368))) (.fork (.leaf (6858764473144914676464588865073407968)) (.leaf (11998446521805435289206635457681446368))))
def cost0UDataPart8 : Table Int := (.fork (.fork (.fork cost0UDataPart0 cost0UDataPart1) (.fork cost0UDataPart2 cost0UDataPart3)) (.fork (.fork cost0UDataPart4 cost0UDataPart5) (.fork cost0UDataPart6 cost0UDataPart7)))
def cost0UDataTree : Table Int := cost0UDataPart8
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*3+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (359303719424141149367626583654766883842963387487626311100)) (.leaf (930431431039875345854128406566150800227330343027717352866))) (.fork (.leaf (795686499426175037408885699869855834807459828025074144608)) (.leaf (930431431039875345854128406566150800227330343027717352866))))
def cost0SmallDataPart1 : Table Int := (.fork (.fork (.leaf (-110923642663773813993135513757821244550645924001033860727)) (.leaf (930431431039875345854128406566150800227330343027717352866))) (.fork (.leaf (-110923642663773813993135513757821244550645924001033860727)) (.leaf (930431431039875345854128406566150800227330343027717352866))))
def cost0SmallDataPart2 : Table Int := (.fork (.fork (.leaf (-118259974459763090225895318505146786297088757037522103818)) (.leaf (930431431039875345854128406566150800227330343027717352866))) (.fork (.leaf (-257269292718243993595102950083172856588932360399063744341)) (.leaf (930431431039875345854128406566150800227330343027717352866))))
def cost0SmallDataTree : Table Int := (.fork (.fork cost0SmallDataPart0 cost0SmallDataPart1) (.fork cost0SmallDataPart2 cost0SmallDataPart2))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*3+j)
noncomputable def cost0Value : ℝ := ((1931802638252129839832419300589878761050517743094791996216985025081144974308953806139138814638043451882622577899680166218991276672343749:ℝ)/1453677448591213781093300416007437403052130094856808296844762617879204046692727947383462413308242869384935549292748665304062943182192640)
theorem cost0_value : (matrix 8 7 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 cost0 base)
  have v := trace_value (w:=7) (r:=3) (n:=8) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 3 inv cost0Small=(3863605276504259679664838601179757522101035486189583992433970050162289948617907612278277629276086903765245155799360332437982553344687498) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-113200175469258645447869916712559119290335078483479438765309890013126351864459449165695641611400219767084096377000304090907935010414119:ℝ)/22713710134237715329582819000116209422689532732137629638199415904362563229573874177866600207941294834139617957699197895375983487221760),((2121792470032546937691535879370403299417110627790097504215157997097498297029660732690344384136885268243289318987889934412113243903434309:ℝ)/1453677448591213781093300416007437403052130094856808296844762617879204046692727947383462413308242869384935549292748665304062943182192640)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 8 7 task base*P.val).trace) ((matrix 8 7 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite17Trial

namespace SpectralMenus.PrimitiveSite17Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite17Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (13277888521715806)) (.leaf (35372852221146400))) (.fork (.leaf (-25370982734476716)) (.leaf (-5807874034257237))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (4573793245347679)) (.leaf (-5172800396150561))) (.fork (.leaf (35947401044493528)) (.leaf (-5807874034257237))))
def uDataPart2 : Table Int := (.fork (.fork (.leaf (15239227808712432)) (.leaf (-38314597500511632))) (.fork (.leaf (-17139905094876792)) (.leaf (-5807874034257237))))
def uDataPart3 : Table Int := (.fork (.fork (.leaf (-29754709305246984)) (.leaf (35471622760553372))) (.fork (.leaf (-37198439305794728)) (.leaf (-5807874034257237))))
def uDataPart4 : Table Int := (.fork (.fork (.leaf (15177106683303662)) (.leaf (44929510105364304))) (.fork (.leaf (-28220056639989392)) (.leaf (-5807874034257237))))
def uDataPart5 : Table Int := (.fork (.fork (.leaf (22840388950965324)) (.leaf (-12944511290911302))) (.fork (.leaf (29401669320098604)) (.leaf (-5807874034257237))))
def uDataPart6 : Table Int := (.fork (.fork (.leaf (19811521037770592)) (.leaf (35311286441440600))) (.fork (.leaf (18215918055722040)) (.leaf (-5807874034257237))))
def uDataPart7 : Table Int := (.fork (.fork (.leaf (5141750083515768)) (.leaf (-5807874034257237))) (.fork (.leaf (3741722721521775)) (.leaf (-5807874034257237))))
def uDataPart8 : Table Int := (.fork (.fork (.fork uDataPart0 uDataPart1) (.fork uDataPart2 uDataPart3)) (.fork (.fork uDataPart4 uDataPart5) (.fork uDataPart6 uDataPart7)))
def uDataTree : Table Int := uDataPart8
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*3+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (5192297896994249023600112195562057)) (.leaf (5192297896994251124491070707173146))) (.fork (.leaf (5192297896994250642878426762777573)) (.leaf (5192297896994251124491070707173146))))
def gDataPart1 : Table Int := (.fork (.fork (.leaf (-337393092007705794)) (.leaf (5192297896994251124491070707173146))) (.fork (.leaf (-337393092007705794)) (.leaf (5192297896994251124491070707173146))))
def gDataPart2 : Table Int := (.fork (.fork (.leaf (-1140198260590090340)) (.leaf (5192297896994251124491070707173146))) (.fork (.leaf (-1006434891549528464)) (.leaf (5192297896994251124491070707173146))))
def gDataTree : Table Int := (.fork (.fork gDataPart0 gDataPart1) (.fork gDataPart2 gDataPart2))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*3+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (26959957451130920359893457987509274346745243073377947680741250455362)) (.leaf (26959957451130909451441752293435252103250441390344522717399848032061))) (.fork (.leaf (26959957451130911952118070611761613996023553486368986610101825750886)) (.leaf (26959957451130909451441752293435252103250441390344522717399848032061))))
def invDataPart1 : Table Int := (.fork (.fork (.leaf (1751845442091999656139923842176030402000785006795722)) (.leaf (26959957451130909451441752293435252103250441390344522717399848032061))) (.fork (.leaf (1751845442091999656139923842176030402000785006795722)) (.leaf (26959957451130909451441752293435252103250441390344522717399848032061))))
def invDataPart2 : Table Int := (.fork (.fork (.leaf (5920249030618429533130564794287568388149497302730056)) (.leaf (26959957451130909451441752293435252103250441390344522717399848032061))) (.fork (.leaf (5225709770854252116354531870199196212782506401320408)) (.leaf (26959957451130909451441752293435252103250441390344522717399848032061))))
def invDataTree : Table Int := (.fork (.fork invDataPart0 invDataPart1) (.fork invDataPart2 invDataPart2))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*3+j)
def denom : Int := 139984130376561511977305851763874151795723488696430908070889505813535663245198084291902271644672327326
theorem gram_ok : (ints 8 3 u)ᵀ*ints 8 3 u=ints 3 3 g :=
  checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 3 3 inv)ᵀ=ints 3 3 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 3 3 inv*ints 3 3 g=ints 3 3 (diagonalScaled denom) :=
  checked_mul_padded (depth:=2) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 8 3 u)=realMat (ints 8 3 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 72057594037927936
theorem archived_span : P.val*basis 8 3 u originalScale=basis 8 3 u originalScale := by
  have eq : basis 8 3 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 8 3 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (25594186420678599264659501522665000)) (.leaf (60527671264178544453764804368847888))) (.fork (.leaf (-61556493328861460341912580473774576)) (.leaf (-5880513880225800883850006269951872))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (48490827983132439618812567843035680)) (.leaf (14975095090740812606525804156953152))) (.fork (.leaf (74926001401740866102044535369319488)) (.leaf (-5880513880225800883850006269951872))))
def taskUDataPart2 : Table Int := (.fork (.fork (.leaf (-7865745249388166258619428439782464)) (.leaf (-92321765498060063777193656315271872))) (.fork (.leaf (-11381704935766882367163998232196208)) (.leaf (-5880513880225800883850006269951872))))
def taskUDataPart3 : Table Int := (.fork (.fork (.leaf (-85744551977745574753809293828963328)) (.leaf (73025539242339565829615166250015456))) (.fork (.leaf (-26970827297553478446194252226425696)) (.leaf (-5880513880225800883850006269951872))))
def taskUDataPart4 : Table Int := (.fork (.fork (.leaf (31447065917269779825764866178416848)) (.leaf (19160144355046487159081960436909856))) (.fork (.leaf (-74810549161046131251071569022328736)) (.leaf (-5880513880225800883850006269951872))))
def taskUDataPart5 : Table Int := (.fork (.fork (.leaf (32830150458106010348686652192954656)) (.leaf (-42642822545514424102548343928566944))) (.fork (.leaf (89215150842972564727565639591318208)) (.leaf (-5880513880225800883850006269951872))))
def taskUDataPart6 : Table Int := (.fork (.fork (.leaf (31886538524534734349064149429891744)) (.leaf (123992261869424418907143429688482624))) (.fork (.leaf (2585629057490715575666277709457696)) (.leaf (-5880513880225800883850006269951872))))
def taskUDataPart7 : Table Int := (.fork (.fork (.leaf (-6312706898034894669292031556495360)) (.leaf (-5880513880225800883850006269951872))) (.fork (.leaf (23147524772983101489438183251151248)) (.leaf (-5880513880225800883850006269951872))))
def taskUDataPart8 : Table Int := (.fork (.fork (.fork taskUDataPart0 taskUDataPart1) (.fork taskUDataPart2 taskUDataPart3)) (.fork (.fork taskUDataPart4 taskUDataPart5) (.fork taskUDataPart6 taskUDataPart7)))
def taskUDataTree : Table Int := taskUDataPart8
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*3+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (12503288160048431743609905209139236704723807387468768)) (.leaf (4059652546247040776423905425412505697828456818438656))) (.fork (.leaf (12594456866619934075313319379495605656295216174289216)) (.leaf (4059652546247040776423905425412505697828456818438656))))
def taskSmallDataPart1 : Table Int := (.fork (.fork (.leaf (909120133809914616186854042331841440211794899980512)) (.leaf (4059652546247040776423905425412505697828456818438656))) (.fork (.leaf (909120133809914616186854042331841440211794899980512)) (.leaf (4059652546247040776423905425412505697828456818438656))))
def taskSmallDataPart2 : Table Int := (.fork (.fork (.leaf (-375210143566542398907310928677339205612976866005232)) (.leaf (4059652546247040776423905425412505697828456818438656))) (.fork (.leaf (-125086364201049766607547292622909416861101319396512)) (.leaf (4059652546247040776423905425412505697828456818438656))))
def taskSmallDataTree : Table Int := (.fork (.fork taskSmallDataPart0 taskSmallDataPart1) (.fork taskSmallDataPart2 taskSmallDataPart2))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*3+j)
noncomputable def taskValue : ℝ := ((12282534342992299626189199950651003906519193139907242250728166421593189710215653074518620785566465143935184514504477015:ℝ)/2521729909606661421006180801640979323829080006528373293949608534626743291552653644191274156548846375671440103947894784)
theorem task_value : (matrix 8 7 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 task base)
  have v := trace_value (w:=7) (r:=3) (n:=8) task base denom u inv taskU taskSmall
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 3 inv taskSmall=(786082197951507176076108796841664250017228360954063504046602650981964141453801796769191730276253769211851808928286528960) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (25629882930117611686068240737379584)) (.leaf (127329726202923622375926746559706464))) (.fork (.leaf (-18662823457410995654071076073704704)) (.leaf (40154338530536253033209323386756320))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (18677604602765951231956906287239960)) (.leaf (-7541109022394454447665747109765876))) (.fork (.leaf (9059090277742014766784324809442656)) (.leaf (40154338530536253033209323386756320))))
def cost0UDataPart2 : Table Int := (.fork (.fork (.leaf (77078627370484811299242631323339872)) (.leaf (-45691748791339269627876009270293920))) (.fork (.leaf (-13018574447417247026114326618342304)) (.leaf (40154338530536253033209323386756320))))
def cost0UDataPart3 : Table Int := (.fork (.fork (.leaf (-44869590087510224047736028249951776)) (.leaf (108313301956629249671895891221028288))) (.fork (.leaf (-3776538769124268232984881135143472)) (.leaf (40154338530536253033209323386756320))))
def cost0UDataPart4 : Table Int := (.fork (.fork (.leaf (93429170010541659066241398947930080)) (.leaf (87612923669252947271194427774205760))) (.fork (.leaf (13770923200773118006140396149093344)) (.leaf (40154338530536253033209323386756320))))
def cost0UDataPart5 : Table Int := (.fork (.fork (.leaf (20027826996529281015775704608080343)) (.leaf (-16997322237363033984853609232601408))) (.fork (.leaf (9279385325025620116015290133255152)) (.leaf (40154338530536253033209323386756320))))
def cost0UDataPart6 : Table Int := (.fork (.fork (.leaf (8350871892533878252501457583036944)) (.leaf (68165685398636053731924651277787351))) (.fork (.leaf (12765879164065790535191788374351504)) (.leaf (40154338530536253033209323386756320))))
def cost0UDataPart7 : Table Int := (.fork (.fork (.leaf (36043106778151037590513942807366000)) (.leaf (40154338530536253033209323386756320))) (.fork (.leaf (-8727938487906637515861447617581184)) (.leaf (40154338530536253033209323386756320))))
def cost0UDataPart8 : Table Int := (.fork (.fork (.fork cost0UDataPart0 cost0UDataPart1) (.fork cost0UDataPart2 cost0UDataPart3)) (.fork (.fork cost0UDataPart4 cost0UDataPart5) (.fork cost0UDataPart6 cost0UDataPart7)))
def cost0UDataTree : Table Int := cost0UDataPart8
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*3+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (3715895798753563757720926813409146067234247578931712)) (.leaf (6220782899773122727837108066185583365205007831310312))) (.fork (.leaf (12937785396839008791584447973100783210837488539477712)) (.leaf (6220782899773122727837108066185583365205007831310312))))
def cost0SmallDataPart1 : Table Int := (.fork (.fork (.leaf (1576498973147278963043145845321262790743249076172832)) (.leaf (6220782899773122727837108066185583365205007831310312))) (.fork (.leaf (1576498973147278963043145845321262790743249076172832)) (.leaf (6220782899773122727837108066185583365205007831310312))))
def cost0SmallDataPart2 : Table Int := (.fork (.fork (.leaf (-2298294639909569819914154141107047896452997463171984)) (.leaf (6220782899773122727837108066185583365205007831310312))) (.fork (.leaf (5092803904374211861121948086307533801375406782813673)) (.leaf (6220782899773122727837108066185583365205007831310312))))
def cost0SmallDataTree : Table Int := (.fork (.fork cost0SmallDataPart0 cost0SmallDataPart1) (.fork cost0SmallDataPart2 cost0SmallDataPart2))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*3+j)
noncomputable def cost0Value : ℝ := ((77086822341060117366133361402916815759954290456825425481882809443827380104009740725509973917893559789156011312390578747:ℝ)/20173839276853291368049446413127834590632640052226986351596868277013946332421229153530193252390771005371520831583158272)
theorem cost0_value : (matrix 8 7 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 cost0 base)
  have v := trace_value (w:=7) (r:=3) (n:=8) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 3 inv cost0Small=(616694578728480938929066891223334526079634323654603403855062475550619040832077925804079791343148478313248090499124629976) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-12282534342992299626189199950651003906519193139907242250728166421593189710215653074518620785566465143935184514504477015:ℝ)/2521729909606661421006180801640979323829080006528373293949608534626743291552653644191274156548846375671440103947894784),((79723462494134646005065625676346403390002058376316515076527237105094281086988936809366345653453516162756935062684897835:ℝ)/20173839276853291368049446413127834590632640052226986351596868277013946332421229153530193252390771005371520831583158272)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 8 7 task base*P.val).trace) ((matrix 8 7 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite17Saved

namespace SpectralMenus.PrimitiveSite17
open PrimitiveSite17Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((8601875288277647:ℝ)/4503599627370496)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 8 7 task base) (PackedBand.symmetric 8 7 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 8), J.card=3 ∧
    (∀ T : Finset (Fin 8), T.card=3 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-2472407987592315:ℝ)/1125899906842624)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-4944815975183739:ℝ)/2251799813685248) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite17Floor.value] : ((-2472407987592315:ℝ)/1125899906842624)≤PrimitiveSite17Floor.value).trans (PrimitiveSite17Floor.floor P)) PrimitiveSite17Trial.P
  rw [PrimitiveSite17Trial.branch0]; norm_num [PrimitiveSite17Trial.line0,price,Line.eval]
theorem saved_enclosure : ((6028747584399777:ℝ)/2251799813685248)≤(branch M 0 PrimitiveSite17Saved.P).eval price ∧
    (branch M 0 PrimitiveSite17Saved.P).eval price≤((6028768388499647:ℝ)/2251799813685248) := by
  rw [PrimitiveSite17Saved.branch0]; norm_num [PrimitiveSite17Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 8) (Fin 3) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 8 3 PrimitiveSite17Saved.u PrimitiveSite17Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((6028747584399777:ℝ)/2251799813685248)≤x ∧ x≤((6028768388499647:ℝ)/2251799813685248) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite17Saved.P _ PrimitiveSite17Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite17
