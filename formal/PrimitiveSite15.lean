import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite15Data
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

end SpectralMenus.PrimitiveSite15Data

namespace SpectralMenus.PrimitiveSite15Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite15Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-520030323500984849267942626851409)) (.leaf (-1083955326046641695438635085140867))) (.fork (.leaf (1977055095110578244630165716063052)) (.leaf (593593634005932988565419623349090))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-1391049615816339919627209799094857)) (.leaf (-313306253812469229211814899925988))) (.fork (.leaf (-2106344415837526921218429185411297)) (.leaf (593593634005932988565419623349090))))
def negFactorDataPart2 : Table Int := (.fork (.fork (.leaf (670734958029398834093937901216248)) (.leaf (-4858612124036565684004405843719247))) (.fork (.leaf (2686782312822074030939209595119908)) (.leaf (593593634005932988565419623349090))))
def negFactorDataPart3 : Table Int := (.fork (.fork (.leaf (1316987696077097389862084169067144)) (.leaf (1314321334223597153159837991431207))) (.fork (.leaf (2308474859168337252270085835202261)) (.leaf (593593634005932988565419623349090))))
def negFactorDataPart4 : Table Int := (.fork (.fork (.leaf (-628348774565623752086267055228938)) (.leaf (-189814912710652317391068788377222))) (.fork (.leaf (18476985334409579278919792445613)) (.leaf (593593634005932988565419623349090))))
def negFactorDataPart5 : Table Int := (.fork (.fork (.leaf (-869381343510040513838481548022430)) (.leaf (-1930750342829448803095874987733119))) (.fork (.leaf (-2431056253108322709950133541932087)) (.leaf (593593634005932988565419623349090))))
def negFactorDataPart6 : Table Int := (.fork (.fork (.leaf (-2248386726504280813712622876830899)) (.leaf (2434541260555852392246547855679283))) (.fork (.leaf (-578733396210179773481746407803563)) (.leaf (593593634005932988565419623349090))))
def negFactorDataPart7 : Table Int := (.fork (.fork (.leaf (3113671012022706916708488824843301)) (.leaf (593593634005932988565419623349090))) (.fork (.leaf (-1513704753710705891804138194482145)) (.leaf (593593634005932988565419623349090))))
def negFactorDataPart8 : Table Int := (.fork (.fork (.fork negFactorDataPart0 negFactorDataPart1) (.fork negFactorDataPart2 negFactorDataPart3)) (.fork (.fork negFactorDataPart4 negFactorDataPart5) (.fork negFactorDataPart6 negFactorDataPart7)))
def negFactorDataTree : Table Int := negFactorDataPart8
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*3+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-2179453387117877568677201076946975)) (.leaf (-802407684227520245566479924270380))) (.fork (.leaf (-1487428220782853543313564127668026)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-151824990184044500199006965131655)) (.leaf (2102033823620842125206344216980307))) (.fork (.leaf (-2367138785698609880387649559301922)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart2 : Table Int := (.fork (.fork (.leaf (3537066998411264260236757734892042)) (.leaf (-2330016518743202141535821090010558))) (.fork (.leaf (197178543459044314966057775396239)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart3 : Table Int := (.fork (.fork (.leaf (1568823175852384236758551484550529)) (.leaf (2102033823620842125206344216980307))) (.fork (.leaf (2485893518057397159870800845136079)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart4 : Table Int := (.fork (.fork (.leaf (377947808675856516381746571910874)) (.leaf (-998769607846095144859620825941244))) (.fork (.leaf (3991179259145471928729582315574306)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart5 : Table Int := (.fork (.fork (.leaf (140576541407287458163126533557620)) (.leaf (2102033823620842125206344216980307))) (.fork (.leaf (2259157117227195909078326089739073)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart6 : Table Int := (.fork (.fork (.leaf (363354853827189922589675383163590)) (.leaf (-1475618118565950483894541918322036))) (.fork (.leaf (12461554819718904414718592143299)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart7 : Table Int := (.fork (.fork (.leaf (889321470343107874054930508088142)) (.leaf (2102033823620842125206344216980307))) (.fork (.leaf (-1130182740696232107514413911910338)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart8 : Table Int := (.fork (.fork (.fork posFactorDataPart0 posFactorDataPart1) (.fork posFactorDataPart2 posFactorDataPart3)) (.fork (.fork posFactorDataPart4 posFactorDataPart5) (.fork posFactorDataPart6 posFactorDataPart7)))
def posFactorDataPart9 : Table Int := (.fork (.fork (.leaf (-1415012504358674552640416656875737)) (.leaf (-815606662257420358833805422626925))) (.fork (.leaf (628981265215553012197439843061540)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart10 : Table Int := (.fork (.fork (.leaf (429181719123270734645850123195174)) (.leaf (2102033823620842125206344216980307))) (.fork (.leaf (1103102353799234842309593302273629)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart11 : Table Int := (.fork (.fork (.leaf (456330026774053746979688430772384)) (.leaf (-393555493213999525400354038586231))) (.fork (.leaf (-489547116556461795870877285412561)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart12 : Table Int := (.fork (.fork (.leaf (-182032013706867143946212234948172)) (.leaf (2102033823620842125206344216980307))) (.fork (.leaf (2725650898410572255295524410270234)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart13 : Table Int := (.fork (.fork (.leaf (955633133875815565623876690126729)) (.leaf (1918205723309975826687229709996736))) (.fork (.leaf (-1146685947197756545230115347085294)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart14 : Table Int := (.fork (.fork (.leaf (1836686477033405829978221967850003)) (.leaf (2102033823620842125206344216980307))) (.fork (.leaf (-1312726164513100526630378445814341)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart15 : Table Int := (.fork (.fork (.leaf (3780699597495522272453014172244058)) (.leaf (2102033823620842125206344216980307))) (.fork (.leaf (1294789149013324021100715829663252)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart16 : Table Int := (.fork (.fork (.leaf (272822755014349544816768599190751)) (.leaf (2102033823620842125206344216980307))) (.fork (.leaf (909814475710296693414828597652325)) (.leaf (2102033823620842125206344216980307))))
def posFactorDataPart17 : Table Int := (.fork (.fork (.fork posFactorDataPart9 posFactorDataPart10) (.fork posFactorDataPart11 posFactorDataPart12)) (.fork (.fork posFactorDataPart13 posFactorDataPart14) (.fork posFactorDataPart15 posFactorDataPart16)))
def posFactorDataTree : Table Int := (.fork posFactorDataPart8 posFactorDataPart17)
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*5+j)
noncomputable def price : ℝ := ((8286623314361713:ℝ)/36028797018963968)
noncomputable def value : ℝ := ((-148209557757545798985411240787857334022004980906487087367879765785899:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
def test (i : Nat) := decide (rowError 8 7 3 5 (priced task cost0 36028797018963968 8286623314361713 649037107316853453566312041152512)
  negFactor posFactor (-20883201482744023363048618983079263368631130790649142461802144265928) i≤(24843743961165670325791183258856356))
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
    task cost overhead (0:Fin 1) base 36028797018963968 8286623314361713 649037107316853453566312041152512 5192296858534827628530496329220096 (-20883201482744023363048618983079263368631130790649142461802144265928) 24843743961165670325791183258856356 negFactor posFactor 86370371479812919297214638235559495332786660078338337872841664861671
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 3 row0d3 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((8286623314361713:Int):ℝ)/((36028797018963968:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite15Floor

namespace SpectralMenus.PrimitiveSite15Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite15Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (-2991846576064334998)) (.leaf (-6860095494390094428))) (.fork (.leaf (21732170930981234935)) (.leaf (6524895714672908313))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-8803622227438669786)) (.leaf (-3443922771012686200))) (.fork (.leaf (-12118253578195045585)) (.leaf (6524895714672908313))))
def uDataPart2 : Table Int := (.fork (.fork (.leaf (7372848027011681942)) (.leaf (-27952643126388640296))) (.fork (.leaf (17004006342051601866)) (.leaf (6524895714672908313))))
def uDataPart3 : Table Int := (.fork (.fork (.leaf (7576914174351332302)) (.leaf (8318027179194015380))) (.fork (.leaf (25375200900262819341)) (.leaf (6524895714672908313))))
def uDataPart4 : Table Int := (.fork (.fork (.leaf (-3976669973129219197)) (.leaf (-2086482131165120254))) (.fork (.leaf (106302080495195469)) (.leaf (6524895714672908313))))
def uDataPart5 : Table Int := (.fork (.fork (.leaf (-9556407410239411263)) (.leaf (-11108023015927815686))) (.fork (.leaf (-15385576921681789147)) (.leaf (6524895714672908313))))
def uDataPart6 : Table Int := (.fork (.fork (.leaf (-12935453617538115515)) (.leaf (15407632705083775566))) (.fork (.leaf (-6361549114645925199)) (.leaf (6524895714672908313))))
def uDataPart7 : Table Int := (.fork (.fork (.leaf (19705683405324133049)) (.leaf (6524895714672908313))) (.fork (.leaf (-8708669821545716423)) (.leaf (6524895714672908313))))
def uDataPart8 : Table Int := (.fork (.fork (.fork uDataPart0 uDataPart1) (.fork uDataPart2 uDataPart3)) (.fork (.fork uDataPart4 uDataPart5) (.fork uDataPart6 uDataPart7)))
def uDataTree : Table Int := uDataPart8
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*3+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853828737093999820649760)) (.leaf (1361129467683753853837580739534647435125))) (.fork (.leaf (1361129467683753853846571872162910128511)) (.leaf (1361129467683753853837580739534647435125))))
def gDataPart1 : Table Int := (.fork (.fork (.leaf (-35548890470225524193)) (.leaf (1361129467683753853837580739534647435125))) (.fork (.leaf (-35548890470225524193)) (.leaf (1361129467683753853837580739534647435125))))
def gDataPart2 : Table Int := (.fork (.fork (.leaf (1709201098330079171)) (.leaf (1361129467683753853837580739534647435125))) (.fork (.leaf (-10123458749770078050)) (.leaf (1361129467683753853837580739534647435125))))
def gDataTree : Table Int := (.fork (.fork gDataPart0 gDataPart1) (.fork gDataPart2 gDataPart2))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*3+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (1852673427797059126746041781350445938790874927175790667085950672254187193546375)) (.leaf (1852673427797059126734004434811243349773297798031368197030955910571577993260119))) (.fork (.leaf (1852673427797059126721766339243062119202706472099150128207820475101613318518751)) (.leaf (1852673427797059126734004434811243349773297798031368197030955910571577993260119))))
def invDataPart1 : Table Int := (.fork (.fork (.leaf (48386642362486137973582766808787515954654820158730620270073)) (.leaf (1852673427797059126734004434811243349773297798031368197030955910571577993260119))) (.fork (.leaf (48386642362486137973582766808787515954654820158730620270073)) (.leaf (1852673427797059126734004434811243349773297798031368197030955910571577993260119))))
def invDataPart2 : Table Int := (.fork (.fork (.leaf (-2326443981134508089697771549643612497161985249125563017725)) (.leaf (1852673427797059126734004434811243349773297798031368197030955910571577993260119))) (.fork (.leaf (13779338019192986642915678663673613505999102331434247883997)) (.leaf (1852673427797059126734004434811243349773297798031368197030955910571577993260119))))
def invDataTree : Table Int := (.fork (.fork invDataPart0 invDataPart1) (.fork invDataPart2 invDataPart2))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*3+j)
def denom : Int := 2521728396569246669497660966873905766396140416850012775979531836554793911451836030061310954519897067811359574610937936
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-13470614591709469462667530395212479768)) (.leaf (-16117372956737027257824684089748460472))) (.fork (.leaf (35852997282329659055939918868392881680)) (.leaf (11244578786311766020517383815396771552))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-21181770983385514862825302256056824656)) (.leaf (-2858813931519735463841253082518136560))) (.fork (.leaf (-35664450649723211713677219074482278304)) (.leaf (11244578786311766020517383815396771552))))
def taskUDataPart2 : Table Int := (.fork (.fork (.leaf (12649662086436816087790720210919659968)) (.leaf (-82761902443740060490920856872128121760))) (.fork (.leaf (38696951061281300417397626069474122560)) (.leaf (11244578786311766020517383815396771552))))
def taskUDataPart3 : Table Int := (.fork (.fork (.leaf (19294022253960635925223082739199372976)) (.leaf (21404207343652981827097867031975217472))) (.fork (.leaf (37067088022176326935946555005435969040)) (.leaf (11244578786311766020517383815396771552))))
def taskUDataPart4 : Table Int := (.fork (.fork (.leaf (-11806396662451710204539896430234360416)) (.leaf (1118718351518312181017745240854584848))) (.fork (.leaf (-1566181378188524083771413198680013040)) (.leaf (11244578786311766020517383815396771552))))
def taskUDataPart5 : Table Int := (.fork (.fork (.leaf (-12699331817049930227381411984532262160)) (.leaf (-36297722383515216633891485723486990848))) (.fork (.leaf (-36957567021402624614823933510891273456)) (.leaf (11244578786311766020517383815396771552))))
def taskUDataPart6 : Table Int := (.fork (.fork (.leaf (-36862467711110076133260683705545545840)) (.leaf (40483493397482092969329256991996797008))) (.fork (.leaf (-8467352461978225176278024320124759856)) (.leaf (11244578786311766020517383815396771552))))
def taskUDataPart7 : Table Int := (.fork (.fork (.leaf (52009261754695398232678132443292945872)) (.leaf (11244578786311766020517383815396771552))) (.fork (.leaf (-32514900454759339853399010654358676080)) (.leaf (11244578786311766020517383815396771552))))
def taskUDataPart8 : Table Int := (.fork (.fork (.fork taskUDataPart0 taskUDataPart1) (.fork taskUDataPart2 taskUDataPart3)) (.fork (.fork taskUDataPart4 taskUDataPart5) (.fork taskUDataPart6 taskUDataPart7)))
def taskUDataTree : Table Int := taskUDataPart8
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*3+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (4095119663980096943640243183675990228638632740831215815424)) (.leaf (2069118826556538736586817644753426387767787643255283183104))) (.fork (.leaf (3397283483659635289827565444564237699801867411189903628192)) (.leaf (2069118826556538736586817644753426387767787643255283183104))))
def taskSmallDataPart1 : Table Int := (.fork (.fork (.leaf (-106743799564963850706723352936099859644433357315721402784)) (.leaf (2069118826556538736586817644753426387767787643255283183104))) (.fork (.leaf (-106743799564963850706723352936099859644433357315721402784)) (.leaf (2069118826556538736586817644753426387767787643255283183104))))
def taskSmallDataPart2 : Table Int := (.fork (.fork (.leaf (-73655000474441094310289477706625872777616680520910061752)) (.leaf (2069118826556538736586817644753426387767787643255283183104))) (.fork (.leaf (95537595265917559228241772742089699134008700212205384064)) (.leaf (2069118826556538736586817644753426387767787643255283183104))))
def taskSmallDataTree : Table Int := (.fork (.fork taskSmallDataPart0 taskSmallDataPart1) (.fork taskSmallDataPart2 taskSmallDataPart2))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*3+j)
noncomputable def taskValue : ℝ := ((1107148605680694328982059775213230310957603549950634702836255910939564408607429856624575371613522920985567392063167021684371460969258445:ℝ)/181709681073901722630975645149567788210523547302272743883646663555073719231881035175464643899206685793270983529864579770316862936580096)
theorem task_value : (matrix 8 7 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 task base)
  have v := trace_value (w:=7) (r:=3) (n:=8) task base denom u inv taskU taskSmall
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 3 inv taskSmall=(17714377690891109263712956403411684975321656799210155245380094575033030537718877705993205945816366735769078273010672346949943375508135120) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (-24075529699084363155565339441037888816)) (.leaf (-93263401065631023741020251743771168))) (.fork (.leaf (25981590809325953549668497382034957892)) (.leaf (9887823285363414958547929711549717120))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-2285778612589231063026876814169702866)) (.leaf (8155939923661160309865378307678660537))) (.fork (.leaf (-15354073029981750609849349324670073496)) (.leaf (9887823285363414958547929711549717120))))
def cost0UDataPart2 : Table Int := (.fork (.fork (.leaf (10928365001830728401869179515142089264)) (.leaf (-37574309212249083309888645183735596259))) (.fork (.leaf (-5216296074083195913913342629701443776)) (.leaf (9887823285363414958547929711549717120))))
def cost0UDataPart3 : Table Int := (.fork (.fork (.leaf (-3465571082483340809752852455012127636)) (.leaf (8206620817674478255279743945924932480))) (.fork (.leaf (9484545113444837508233318576009990620)) (.leaf (9887823285363414958547929711549717120))))
def cost0UDataPart4 : Table Int := (.fork (.fork (.leaf (-10764736290444467641833164667966113776)) (.leaf (17335647360299626756539792264358286944))) (.fork (.leaf (-8035018222703510694390213123815880704)) (.leaf (9887823285363414958547929711549717120))))
def cost0UDataPart5 : Table Int := (.fork (.fork (.leaf (1907599844536870996820365538332718648)) (.leaf (-29754160664540532320385199163482295168))) (.fork (.leaf (-3731338087813942159949222114310638940)) (.leaf (9887823285363414958547929711549717120))))
def cost0UDataPart6 : Table Int := (.fork (.fork (.leaf (-11141518240813394099555036552677021880)) (.leaf (18836453884599528996617563342356458038))) (.fork (.leaf (1210692367613110733989680376094544320)) (.leaf (9887823285363414958547929711549717120))))
def cost0UDataPart7 : Table Int := (.fork (.fork (.leaf (25102548140733448620610877366737276740)) (.leaf (9887823285363414958547929711549717120))) (.fork (.leaf (-40968739046466060179480896225929862176)) (.leaf (9887823285363414958547929711549717120))))
def cost0UDataPart8 : Table Int := (.fork (.fork (.fork cost0UDataPart0 cost0UDataPart1) (.fork cost0UDataPart2 cost0UDataPart3)) (.fork (.fork cost0UDataPart4 cost0UDataPart5) (.fork cost0UDataPart6 cost0UDataPart7)))
def cost0UDataTree : Table Int := cost0UDataPart8
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*3+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (2112697339127247986868125732056813109146699966935961711840)) (.leaf (860208174431718852837982097356111956766460241528481922408))) (.fork (.leaf (885432512717349198315562788183882772079621870423956136784)) (.leaf (860208174431718852837982097356111956766460241528481922408))))
def cost0SmallDataPart1 : Table Int := (.fork (.fork (.leaf (-464103476369408026061310229467484844778708481818172409012)) (.leaf (860208174431718852837982097356111956766460241528481922408))) (.fork (.leaf (-464103476369408026061310229467484844778708481818172409012)) (.leaf (860208174431718852837982097356111956766460241528481922408))))
def cost0SmallDataPart2 : Table Int := (.fork (.fork (.leaf (-320239132497569961361177558888688824562478329892104105590)) (.leaf (860208174431718852837982097356111956766460241528481922408))) (.fork (.leaf (415380848982250239578264585322776705007345960632510498862)) (.leaf (860208174431718852837982097356111956766460241528481922408))))
def cost0SmallDataTree : Table Int := (.fork (.fork cost0SmallDataPart0 cost0SmallDataPart1) (.fork cost0SmallDataPart2 cost0SmallDataPart2))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*3+j)
noncomputable def cost0Value : ℝ := ((297843347364211750872820556204531771941330233551627170653894411975512056773908576581676426968399275949022577756322353835440563237010663:ℝ)/121139787382601148420650430099711858807015698201515162589097775703382479487920690116976429266137790528847322353243053180211241957720064)
theorem cost0_value : (matrix 8 7 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 cost0 base)
  have v := trace_value (w:=7) (r:=3) (n:=8) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 3 inv cost0Small=(7148240336741082020947693348908762526591925605239052095693465887412289362573805837960234247241582622776541866151736492050573517688255912) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-1107148605680694328982059775213230310957603549950634702836255910939564408607429856624575371613522920985567392063167021684371460969258445:ℝ)/181709681073901722630975645149567788210523547302272743883646663555073719231881035175464643899206685793270983529864579770316862936580096),((313675833345913175693918100440685577298758542865416044788260402959924963786584159164213812719551174936721576194886862171723314463522919:ℝ)/121139787382601148420650430099711858807015698201515162589097775703382479487920690116976429266137790528847322353243053180211241957720064)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 8 7 task base*P.val).trace) ((matrix 8 7 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite15Trial

namespace SpectralMenus.PrimitiveSite15Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite15Data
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (841913496173182264457147328845456992)) (.leaf (1007335910529637025288643396033594624))) (.fork (.leaf (2240812554226832698184046878520543744)) (.leaf (702786244423109191931356293867461632))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (1323860818847654582399543787881652736)) (.leaf (-178675888587554467373153580769325056))) (.fork (.leaf (2229028388510513684960783990068743296)) (.leaf (702786244423109191931356293867461632))))
def taskUDataPart2 : Table Int := (.fork (.fork (.leaf (790603959462691785104653562497182976)) (.leaf (5172619419995642484007624453522369664))) (.fork (.leaf (-2418559683186026564379291274942536704)) (.leaf (702786244423109191931356293867461632))))
def taskUDataPart3 : Table Int := (.fork (.fork (.leaf (-1205876511460189520675701099048941824)) (.leaf (-1337763092754616959090917874553140224))) (.fork (.leaf (2316693233055329159456532069402507264)) (.leaf (702786244423109191931356293867461632))))
def taskUDataPart4 : Table Int := (.fork (.fork (.leaf (737899865193207922127819126214961152)) (.leaf (69919903961891797303096834418222080))) (.fork (.leaf (97886345925415331930587085004090496)) (.leaf (702786244423109191931356293867461632))))
def taskUDataPart5 : Table Int := (.fork (.fork (.leaf (-793708317936436978274053316989666304)) (.leaf (2268607875830462173579076775312008096))) (.fork (.leaf (2309848169822449218453199404229615616)) (.leaf (702786244423109191931356293867461632))))
def taskUDataPart6 : Table Int := (.fork (.fork (.leaf (2303904462334807152092142819239504752)) (.leaf (-2530218590364486797303704957100252160))) (.fork (.leaf (-529209581794593164126424683940908032)) (.leaf (702786244423109191931356293867461632))))
def taskUDataPart7 : Table Int := (.fork (.fork (.leaf (-3250579184726345396397143403813248000)) (.leaf (702786244423109191931356293867461632))) (.fork (.leaf (2032181481640587247218653607967508640)) (.leaf (702786244423109191931356293867461632))))
def taskUDataPart8 : Table Int := (.fork (.fork (.fork taskUDataPart0 taskUDataPart1) (.fork taskUDataPart2 taskUDataPart3)) (.fork (.fork taskUDataPart4 taskUDataPart5) (.fork taskUDataPart6 taskUDataPart7)))
def taskUDataTree : Table Int := taskUDataPart8
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*3+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (15996564386734652319851128399982059551694472902326680192)) (.leaf (8082497032735650688730845499531397200452448089903661056))) (.fork (.leaf (13270641262173317871233867964624248222926817122947825664)) (.leaf (8082497032735650688730845499531397200452448089903661056))))
def taskSmallDataPart1 : Table Int := (.fork (.fork (.leaf (416968050444265297301559622935098002790039688566727680)) (.leaf (8082497032735650688730845499531397200452448089903661056))) (.fork (.leaf (416968050444265297301559622935098002790039688566727680)) (.leaf (8082497032735650688730845499531397200452448089903661056))))
def taskSmallDataPart2 : Table Int := (.fork (.fork (.leaf (-287714903146306538927419883394244477733177447106374656)) (.leaf (8082497032735650688730845499531397200452448089903661056))) (.fork (.leaf (-373193806146240394594502274183052023535150909777813504)) (.leaf (8082497032735650688730845499531397200452448089903661056))))
def taskSmallDataTree : Table Int := (.fork (.fork taskSmallDataPart0 taskSmallDataPart1) (.fork taskSmallDataPart2 taskSmallDataPart2))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*3+j)
noncomputable def taskValue : ℝ := ((15733537423585993304231662187882262986870763795467051315051295611968259299493716047336402601944528830311866041108547282251:ℝ)/2582251427437226703698076641516538700110372702497998411910513024210442950959550191824529486108807836591115152873479995392)
theorem task_value : (matrix 8 7 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 task base)
  have v := trace_value (w:=7) (r:=3) (n:=8) task base denom u inv taskU taskSmall
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 3 inv taskSmall=(1031113108592131657186126213145051987107562376099728674983201709225951841451620174878238480921036641423318452870089754689601536) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (1504720756664831383868248137606702400)) (.leaf (5828963149486468420427075617247232))) (.fork (.leaf (1623849587967818690494013983419572224)) (.leaf (617989017134116131662664195708929024))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (142861177572940454834757011277692928)) (.leaf (509746296203455947370235248497046272))) (.fork (.leaf (959629660336815932306958136588742016)) (.leaf (617989017134116131662664195708929024))))
def cost0UDataPart2 : Table Int := (.fork (.fork (.leaf (683022880916706119414043938909539328)) (.leaf (2348394560604997156783105060577951536))) (.fork (.leaf (326018537232048635318120665884698624)) (.leaf (617989017134116131662664195708929024))))
def cost0UDataPart3 : Table Int := (.fork (.fork (.leaf (216598214315020013503492843581772832)) (.leaf (-512913852396042667953947711822995456))) (.fork (.leaf (592784128868710942155945069480235008)) (.leaf (617989017134116131662664195708929024))))
def cost0UDataPart4 : Table Int := (.fork (.fork (.leaf (672796085432375667806585123601412096)) (.leaf (1083478068366534340522105868079360000))) (.fork (.leaf (502188689137835450673352960739672320)) (.leaf (617989017134116131662664195708929024))))
def cost0UDataPart5 : Table Int := (.fork (.fork (.leaf (119225002206055212367015857195529568)) (.leaf (1859635227497282959872276258047251712))) (.fork (.leaf (233208653809230569192595049380288000)) (.leaf (617989017134116131662664195708929024))))
def cost0UDataPart6 : Table Int := (.fork (.fork (.leaf (696344959685326149597822855735330080)) (.leaf (-1177278485515318037245901740149861248))) (.fork (.leaf (75668280542645622694941683866813952)) (.leaf (617989017134116131662664195708929024))))
def cost0UDataPart7 : Table Int := (.fork (.fork (.leaf (-1568909415686769499016347720082958336)) (.leaf (617989017134116131662664195708929024))) (.fork (.leaf (2560546446458742532932172168948326688)) (.leaf (617989017134116131662664195708929024))))
def cost0UDataPart8 : Table Int := (.fork (.fork (.fork cost0UDataPart0 cost0UDataPart1) (.fork cost0UDataPart2 cost0UDataPart3)) (.fork (.fork cost0UDataPart4 cost0UDataPart5) (.fork cost0UDataPart6 cost0UDataPart7)))
def cost0UDataTree : Table Int := cost0UDataPart8
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*3+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (8252725631510675332282578255256394113591862406206633216)) (.leaf (3360188853411589550121903639017507255878905924050501632))) (.fork (.leaf (3458721444546346696857910777163528264594786248374878208)) (.leaf (3360188853411589550121903639017507255878905924050501632))))
def cost0SmallDataPart1 : Table Int := (.fork (.fork (.leaf (1812904567148874567438986252704812189309604047067307520)) (.leaf (3360188853411589550121903639017507255878905924050501632))) (.fork (.leaf (1812904567148874567438986252704812189309604047067307520)) (.leaf (3360188853411589550121903639017507255878905924050501632))))
def cost0SmallDataPart2 : Table Int := (.fork (.fork (.leaf (-1250934361505492244778381956113307638293932478368151552)) (.leaf (3360188853411589550121903639017507255878905924050501632))) (.fork (.leaf (-1622581765853236758994797322404281611988613683798822912)) (.leaf (3360188853411589550121903639017507255878905924050501632))))
def cost0SmallDataTree : Table Int := (.fork (.fork cost0SmallDataPart0 cost0SmallDataPart1) (.fork cost0SmallDataPart2 cost0SmallDataPart2))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*3+j)
noncomputable def cost0Value : ℝ := ((25395666461088129486138926275468836010889237864694439667395882987558057603514732946865792706911390701932634580619873028685:ℝ)/10329005709748906814792306566066154800441490809991993647642052096841771803838200767298117944435231346364460611493919981568)
theorem cost0_value : (matrix 8 7 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 cost0 base)
  have v := trace_value (w:=7) (r:=3) (n:=8) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 3 inv cost0Small=(416082599298467913500900168097281409202409273175153699510614146868151215775985384601449147710036225260464284968875999701975040) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-15733537423585993304231662187882262986870763795467051315051295611968259299493716047336402601944528830311866041108547282251:ℝ)/2582251427437226703698076641516538700110372702497998411910513024210442950959550191824529486108807836591115152873479995392),((26745626219462290976795441497702350791641803596460808925204842184555638808174604282332642017294029473927166004950712813957:ℝ)/10329005709748906814792306566066154800441490809991993647642052096841771803838200767298117944435231346364460611493919981568)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 8 7 task base*P.val).trace) ((matrix 8 7 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite15Saved

namespace SpectralMenus.PrimitiveSite15
open PrimitiveSite15Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((8286623314361713:ℝ)/36028797018963968)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 8 7 task base) (PackedBand.symmetric 8 7 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 8), J.card=3 ∧
    (∀ T : Finset (Fin 8), T.card=3 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-193422497887083:ℝ)/35184372088832)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-1547379983096613:ℝ)/281474976710656) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite15Floor.value] : ((-193422497887083:ℝ)/35184372088832)≤PrimitiveSite15Floor.value).trans (PrimitiveSite15Floor.floor P)) PrimitiveSite15Trial.P
  rw [PrimitiveSite15Trial.branch0]; norm_num [PrimitiveSite15Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-6189523720554685:ℝ)/1125899906842624)≤(branch M 0 PrimitiveSite15Saved.P).eval price ∧
    (branch M 0 PrimitiveSite15Saved.P).eval price≤((-3094759316782191:ℝ)/562949953421312) := by
  rw [PrimitiveSite15Saved.branch0]; norm_num [PrimitiveSite15Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 8) (Fin 3) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 8 3 PrimitiveSite15Saved.u PrimitiveSite15Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-6189523720554685:ℝ)/1125899906842624)≤x ∧ x≤((-3094759316782191:ℝ)/562949953421312) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite15Saved.P _ PrimitiveSite15Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite15
