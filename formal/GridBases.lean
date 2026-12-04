import GridData
import PackedTrace

namespace SpectralMenus.GridBases
open PackedTrace PivotBox GridData
set_option maxHeartbeats 0
set_option maxRecDepth 12000

def taskBound : Int := 488639248226404032
theorem task_rows (i : Nat) (hi : i<128) : rowNorm 128 11 task i≤taskBound := by
  let test (j : Nat) := decide (rowNorm 128 11 task j≤taskBound)
  have checked : testBlock test 0 7=true := by decide
  exact of_decide_eq_true (block_sound test 0 7 checked i (Nat.zero_le _) hi)

def cost0Bound : Int := 464549122788537920
theorem cost0_rows (i : Nat) (hi : i<128) : rowNorm 128 11 cost0 i≤cost0Bound := by
  let test (j : Nat) := decide (rowNorm 128 11 cost0 j≤cost0Bound)
  have checked : testBlock test 0 7=true := by decide
  exact of_decide_eq_true (block_sound test 0 7 checked i (Nat.zero_le _) hi)

def cost1Bound : Int := 423123422286230880
theorem cost1_rows (i : Nat) (hi : i<128) : rowNorm 128 11 cost1 i≤cost1Bound := by
  let test (j : Nat) := decide (rowNorm 128 11 cost1 j≤cost1Bound)
  have checked : testBlock test 0 7=true := by decide
  exact of_decide_eq_true (block_sound test 0 7 checked i (Nat.zero_le _) hi)

def u0DataPart0 : Table Int := (.fork (.fork (.leaf (-116357756999536832675840)) (.leaf (-29242731130535772160))) (.fork (.leaf (-99402773906384320)) (.leaf (-25280292897712561455104))))
def u0DataPart1 : Table Int := (.fork (.fork (.leaf (-492477818299849375744)) (.leaf (-13704342232088238618574848))) (.fork (.leaf (-30578124860504110268416)) (.leaf (-3232728470467683769015861248))))
def u0DataPart2 : Table Int := (.fork (.fork (.leaf (-35304049428761172)) (.leaf (10213977816079196487680))) (.fork (.leaf (43622172719732858880)) (.leaf (-2486119005163194578632704))))
def u0DataPart3 : Table Int := (.fork (.fork (.leaf (-50136133230325732999168)) (.leaf (-3414835395203661879515807744))) (.fork (.leaf (-9726526057803866976550912)) (.leaf (-569641353724151332864))))
def u0DataPart4 : Table Int := (.fork (.fork (.leaf (-27398065255138152448)) (.leaf (-47004307202099309122158592))) (.fork (.leaf (-22922044382163937263616)) (.leaf (-10703625638859795287200759808))))
def u0DataPart5 : Table Int := (.fork (.fork (.leaf (-49076245160915312)) (.leaf (-44017628364246284763136))) (.fork (.leaf (-9394375657725716480)) (.leaf (-4128870078698891467816960))))
def u0DataPart6 : Table Int := (.fork (.fork (.leaf (-62213928840528874438656)) (.leaf (-37858781532109733888))) (.fork (.leaf (-5328036309742830437269504)) (.leaf (-1021248404190385799168))))
def u0DataPart7 : Table Int := (.fork (.fork (.leaf (-101771893473881587712)) (.leaf (12472832646783529459384320))) (.fork (.leaf (-11817624384356059447296)) (.leaf (-54050035981591190427402240))))
def u0DataPart8 : Table Int := (.fork (.fork (.fork u0DataPart0 u0DataPart1) (.fork u0DataPart2 u0DataPart3)) (.fork (.fork u0DataPart4 u0DataPart5) (.fork u0DataPart6 u0DataPart7)))
def u0DataPart9 : Table Int := (.fork (.fork (.leaf (-2585885539303130398720)) (.leaf (-101844377330717086017650688))) (.fork (.leaf (-737723309633997610418176)) (.leaf (-35218004580867121152))))
def u0DataPart10 : Table Int := (.fork (.fork (.leaf (-601023191298942976)) (.leaf (322188367671478353657856))) (.fork (.leaf (1889978636944411721728)) (.leaf (-222455611129857989106728960))))
def u0DataPart11 : Table Int := (.fork (.fork (.leaf (-2516811210515690)) (.leaf (-1095774054044500885504))) (.fork (.leaf (-532242934602862144)) (.leaf (-282296993707316725415936))))
def u0DataPart12 : Table Int := (.fork (.fork (.leaf (-8825869727217330683904)) (.leaf (-9879217694889966901642919936))) (.fork (.leaf (-1204522955653808327229440)) (.leaf (-404639599741475021723271168))))
def u0DataPart13 : Table Int := (.fork (.fork (.leaf (-3602033995043975168)) (.leaf (-330211784403899100692480))) (.fork (.leaf (-1139279470611380830208)) (.leaf (-131193631783590241044004864))))
def u0DataPart14 : Table Int := (.fork (.fork (.leaf (-68528377434364629221376)) (.leaf (-1261027043881893232640))) (.fork (.leaf (-1814851588836230144)) (.leaf (-18751194415310623997952))))
def u0DataPart15 : Table Int := (.fork (.fork (.leaf (-3724195315944547942400)) (.leaf (-4280597266403248123657846784))) (.fork (.leaf (-423008222650446529953792)) (.leaf (-992810353476330444176752640))))
def u0DataPart16 : Table Int := (.fork (.fork (.leaf (-857896618589481088)) (.leaf (106123961422400412712960))) (.fork (.leaf (325926197292946292736)) (.leaf (-1449696505988975358377984))))
def u0DataPart17 : Table Int := (.fork (.fork (.fork u0DataPart9 u0DataPart10) (.fork u0DataPart11 u0DataPart12)) (.fork (.fork u0DataPart13 u0DataPart14) (.fork u0DataPart15 u0DataPart16)))
def u0DataPart18 : Table Int := (.fork (.fork (.leaf (36322834694533009113088)) (.leaf (4869352156482890752))) (.fork (.leaf (1041252061636634641170432)) (.leaf (964344259350613983232))))
def u0DataPart19 : Table Int := (.fork (.fork (.leaf (2489562499572813824)) (.leaf (-3374365926355337402646528))) (.fork (.leaf (2866323893506718826496)) (.leaf (467986812018826872767905792))))
def u0DataPart20 : Table Int := (.fork (.fork (.leaf (5825661693716129)) (.leaf (1573252692255789023232))) (.fork (.leaf (-85949344495363008)) (.leaf (1108711260098131063209984))))
def u0DataPart21 : Table Int := (.fork (.fork (.leaf (34147704059935680626688)) (.leaf (32298309463102497591186685952))) (.fork (.leaf (5156746273666023538294784)) (.leaf (86899613137817285525766144))))
def u0DataPart22 : Table Int := (.fork (.fork (.leaf (19876251197551960064)) (.leaf (3421004741295310941192192))) (.fork (.leaf (2246375905176344592384)) (.leaf (2643533824151838636638208000))))
def u0DataPart23 : Table Int := (.fork (.fork (.leaf (69950493926519136)) (.leaf (9538122597771924996096))) (.fork (.leaf (7075046731603403776)) (.leaf (228891923573267350159360))))
def u0DataPart24 : Table Int := (.fork (.fork (.leaf (2731800970287649390592)) (.leaf (251665978818095742757896192))) (.fork (.leaf (915996487726837104902144)) (.leaf (78523404848020291584))))
def u0DataPart25 : Table Int := (.fork (.fork (.leaf (6945906578508476416)) (.leaf (-1689794003262986080223232))) (.fork (.leaf (-7347632540878900297728)) (.leaf (5893883505048443429060608))))
def u0DataPart26 : Table Int := (.fork (.fork (.fork u0DataPart18 u0DataPart19) (.fork u0DataPart20 u0DataPart21)) (.fork (.fork u0DataPart22 u0DataPart23) (.fork u0DataPart24 u0DataPart25)))
def u0DataPart27 : Table Int := (.fork (.fork (.leaf (927874579922937184256)) (.leaf (202908539839270539459821568))) (.fork (.leaf (411399482267399673085952)) (.leaf (1334728830994798887305216000))))
def u0DataPart28 : Table Int := (.fork (.fork (.leaf (55261220513331016)) (.leaf (-49305483152790520856576))) (.fork (.leaf (-556288174211941335040)) (.leaf (13025757393557433704513536))))
def u0DataPart29 : Table Int := (.fork (.fork (.leaf (159487628740651749736448)) (.leaf (93446512985857933312))) (.fork (.leaf (198300284479194624)) (.leaf (10243926454289874026496))))
def u0DataPart30 : Table Int := (.fork (.fork (.leaf (3547553922001362485248)) (.leaf (-13998326938922531168452608))) (.fork (.leaf (137075726143277611614208)) (.leaf (531814935857688514152890368))))
def u0DataPart31 : Table Int := (.fork (.fork (.leaf (210517259514842208)) (.leaf (7147581362096712974336))) (.fork (.leaf (125014842166939779072)) (.leaf (28868724678373463528833024))))
def u0DataPart32 : Table Int := (.fork (.fork (.leaf (134801603111199300386816)) (.leaf (184100158922107977728))) (.fork (.leaf (25826849076941383433977856)) (.leaf (2181087302720023429120))))
def u0DataPart33 : Table Int := (.fork (.fork (.leaf (516299392145564106752)) (.leaf (113890692257819291069448192))) (.fork (.leaf (93891540899813132337152)) (.leaf (16213027140640586866834276352))))
def u0DataPart34 : Table Int := (.fork (.fork (.leaf (68545421888686928)) (.leaf (436737712879633134780416))) (.fork (.leaf (71826605387055022080)) (.leaf (323827565371077355896832))))
def u0DataPart35 : Table Int := (.fork (.fork (.fork u0DataPart27 u0DataPart28) (.fork u0DataPart29 u0DataPart30)) (.fork (.fork u0DataPart31 u0DataPart32) (.fork u0DataPart33 u0DataPart34)))
def u0DataPart36 : Table Int := (.fork (.fork (.leaf (-19571246605429643781360058368)) (.leaf (-1705119074667951023980544))) (.fork (.leaf (-7894679523040171130880)) (.leaf (-1223144230239749808509157376))))
def u0DataPart37 : Table Int := (.fork (.fork (.leaf (-1278003633393435785822208)) (.leaf (-20098416556802507410505728))) (.fork (.leaf (-1471164652854383365586944)) (.leaf (-1263494755642591804391424))))
def u0DataPart38 : Table Int := (.fork (.fork (.leaf (-216700448652871401472)) (.leaf (-187488417323847300203675648))) (.fork (.leaf (-2432633480743184322527232)) (.leaf (-148349987382046343454261248))))
def u0DataPart39 : Table Int := (.fork (.fork (.leaf (-150854026640662713719586816)) (.leaf (224122227616665302990848))) (.fork (.leaf (-2859448202403083880235008)) (.leaf (-2500900407132215641636864))))
def u0DataPart40 : Table Int := (.fork (.fork (.leaf (-386384320515073560805376)) (.leaf (-572025614046487679860736))) (.fork (.leaf (-17568726807796141858488320)) (.leaf (-995016954848051327926272))))
def u0DataPart41 : Table Int := (.fork (.fork (.leaf (-2322629503974631800832)) (.leaf (-2281954685155434771687407616))) (.fork (.leaf (-1008429058109737260810240)) (.leaf (-274113673870162948389863424))))
def u0DataPart42 : Table Int := (.fork (.fork (.leaf (-7089531063204356423923269632)) (.leaf (-2048402454470768092774400))) (.fork (.leaf (-54565119694101490903810048)) (.leaf (-25439243014726831340257280))))
def u0DataPart43 : Table Int := (.fork (.fork (.leaf (-813123461002869027635200)) (.leaf (-491767827794119698119917568))) (.fork (.leaf (-16646939713304310237364224)) (.leaf (-239679102779146582884352))))
def u0DataPart44 : Table Int := (.fork (.fork (.fork u0DataPart36 u0DataPart37) (.fork u0DataPart38 u0DataPart39)) (.fork (.fork u0DataPart40 u0DataPart41) (.fork u0DataPart42 u0DataPart43)))
def u0DataPart45 : Table Int := (.fork (.fork (.leaf (-362259476032430228004405248)) (.leaf (-2388612895355533743095808))) (.fork (.leaf (-268798844094728199334789120)) (.leaf (-1601134256784165541249024))))
def u0DataPart46 : Table Int := (.fork (.fork (.leaf (-3876056192718274560000)) (.leaf (-104596961505617967973400576))) (.fork (.leaf (-83163765818887590777978880)) (.leaf (-17882803349077973427814400))))
def u0DataPart47 : Table Int := (.fork (.fork (.leaf (-167787221301111554048)) (.leaf (-57078785698792386089451520))) (.fork (.leaf (-45880839651820226740224)) (.leaf (-4900421569538081664113049600))))
def u0DataPart48 : Table Int := (.fork (.fork (.leaf (-20780348020256519892238336)) (.leaf (1053657195340166997213184))) (.fork (.leaf (-1686499770369064816345088)) (.leaf (-80817044253135352102912))))
def u0DataPart49 : Table Int := (.fork (.fork (.leaf (-14242007374226031378432)) (.leaf (-19288110571598549415362560))) (.fork (.leaf (-3284081754187571895730176)) (.leaf (-17431302905832317516775424))))
def u0DataPart50 : Table Int := (.fork (.fork (.leaf (-951783832587965676780519424)) (.leaf (-65418006908841247750750208))) (.fork (.leaf (-130031949698918095257600)) (.leaf (-57801899729859360795394048))))
def u0DataPart51 : Table Int := (.fork (.fork (.leaf (-29631681433942139896594432)) (.leaf (135498155647746699165696))) (.fork (.leaf (-9022849302601207113580544)) (.leaf (-169299491857644233162752))))
def u0DataPart52 : Table Int := (.fork (.fork (.leaf (-6641180558980445896704)) (.leaf (-1880926960925961116121563136))) (.fork (.leaf (-21494846493572668181184512)) (.leaf (-7544322294537027632234496))))
def u0DataPart53 : Table Int := (.fork (.fork (.fork u0DataPart45 u0DataPart46) (.fork u0DataPart47 u0DataPart48)) (.fork (.fork u0DataPart49 u0DataPart50) (.fork u0DataPart51 u0DataPart52)))
def u0DataPart54 : Table Int := (.fork (.fork (.leaf (5224816165750461087707299840)) (.leaf (283423540732976370286592))) (.fork (.leaf (140585036687244428696354816)) (.leaf (47674755125017498483687424))))
def u0DataPart55 : Table Int := (.fork (.fork (.leaf (3377126178357393752064)) (.leaf (201308990193648304645996544))) (.fork (.leaf (4406185060565291053875200)) (.leaf (6739936819949533071933440))))
def u0DataPart56 : Table Int := (.fork (.fork (.leaf (149429903698464309248)) (.leaf (84524999549236849856741376))) (.fork (.leaf (93476766928936112226304)) (.leaf (784689409188529755540946944))))
def u0DataPart57 : Table Int := (.fork (.fork (.leaf (76905301537673935052603392)) (.leaf (-2284103348782705401659392))) (.fork (.leaf (1701617713317063444922368)) (.leaf (16788391055270644547584))))
def u0DataPart58 : Table Int := (.fork (.fork (.leaf (86074038492215195467776)) (.leaf (3378376574716130311012352))) (.fork (.leaf (843129564408586956701696)) (.leaf (378990481090523382677504))))
def u0DataPart59 : Table Int := (.fork (.fork (.leaf (5026403717716427931648)) (.leaf (487314209030933402439647232))) (.fork (.leaf (500202604283920327376896)) (.leaf (631955094963702061204504576))))
def u0DataPart60 : Table Int := (.fork (.fork (.leaf (192094487113156909489717248)) (.leaf (167789683351280423010304))) (.fork (.leaf (16380500296620062376198144)) (.leaf (1144218952273165954318336))))
def u0DataPart61 : Table Int := (.fork (.fork (.leaf (54579499538697424994304)) (.leaf (468708601240412572505604096))) (.fork (.leaf (226381144181020662572253184)) (.leaf (663425352727813777522688))))
def u0DataPart62 : Table Int := (.fork (.fork (.fork u0DataPart54 u0DataPart55) (.fork u0DataPart56 u0DataPart57)) (.fork (.fork u0DataPart58 u0DataPart59) (.fork u0DataPart60 u0DataPart61)))
def u0DataPart63 : Table Int := (.fork (.fork (.leaf (26962549604072573454254080)) (.leaf (323885228713717778087936))) (.fork (.leaf (116918346018779634931335168)) (.leaf (81839807879942965821440))))
def u0DataPart64 : Table Int := (.fork (.fork (.leaf (655032611823900557312)) (.leaf (463526562071881555856326656))) (.fork (.leaf (29217090658271208629338112)) (.leaf (75519004422312988256501760))))
def u0DataPart65 : Table Int := (.fork (.fork (.leaf (24960610285162854923555045376)) (.leaf (4944612305976406363340800))) (.fork (.leaf (15582685957580373622784)) (.leaf (291903668372523219312181248))))
def u0DataPart66 : Table Int := (.fork (.fork (.leaf (9086126059221580320342016)) (.leaf (87730059330968023231102976))) (.fork (.leaf (2228186760567471137095680)) (.leaf (239726556703420615491584))))
def u0DataPart67 : Table Int := (.fork (.fork (.leaf (1049407300149414330368)) (.leaf (32760355460501874455609344))) (.fork (.leaf (6713852996622929193074688)) (.leaf (1346456771797065916219392))))
def u0DataPart68 : Table Int := (.fork (.fork (.leaf (695521097770038000988717056)) (.leaf (9736532002165019717402624))) (.fork (.leaf (9011907746692614150160384)) (.leaf (8753403379239851091034112))))
def u0DataPart69 : Table Int := (.fork (.fork (.leaf (1234050840406649179471872)) (.leaf (1656827752317549444857856))) (.fork (.leaf (675905367528723879821312)) (.leaf (2824752635721446005407744))))
def u0DataPart70 : Table Int := (.fork (.fork (.leaf (3565456582377342500864)) (.leaf (21151852544348701910972235776))) (.fork (.leaf (5249109192047243414208512)) (.leaf (16484591693817813519040512))))
def u0DataPart71 : Table Int := (.fork (.fork (.fork u0DataPart63 u0DataPart64) (.fork u0DataPart65 u0DataPart66)) (.fork (.fork u0DataPart67 u0DataPart68) (.fork u0DataPart69 u0DataPart70)))
def u0DataPart72 : Table Int := (.fork (.fork (.fork u0DataPart8 u0DataPart17) (.fork u0DataPart26 u0DataPart35)) (.fork (.fork u0DataPart44 u0DataPart53) (.fork u0DataPart62 u0DataPart71)))
def u0DataTree : Table Int := u0DataPart72
def u0Data := u0DataTree.get

def u0 (i k : Nat) := u0Data (i*2+k)
def u0Scale : Int := 39614081257132168796771975168
def u0Err : Int := 1565822037288524377301110206533691211712757
theorem u0_defects (j : Nat) (hj : j<2) : defect 128 2 u0 u0Scale j≤u0Err := by
  interval_cases j <;> decide

theorem u0task_sum : center 128 11 2 task u0=(1230250653697976653490723940336617127139077085286516113960148020483150774304) := by decide
noncomputable def u0taskValue : ℝ := ((1230250653697976653490723940336617127139077085286516113960148020483150774304:Int):ℝ)/((u0Scale:ℝ)^2*base)
noncomputable def u0taskError : ℝ := (2:ℝ)*((taskBound:ℝ)/base)*((u0Err:ℝ)/(u0Scale:ℝ)^2)
theorem u0cost0_sum : center 128 11 2 cost0 u0=(538153033403120979667740823204063677432177033068520951297788967612894999904) := by decide
noncomputable def u0cost0Value : ℝ := ((538153033403120979667740823204063677432177033068520951297788967612894999904:Int):ℝ)/((u0Scale:ℝ)^2*base)
noncomputable def u0cost0Error : ℝ := (2:ℝ)*((cost0Bound:ℝ)/base)*((u0Err:ℝ)/(u0Scale:ℝ)^2)
theorem u0cost1_sum : center 128 11 2 cost1 u0=(752071076858413354796629788999842511404976695771287684776957964792979804736) := by decide
noncomputable def u0cost1Value : ℝ := ((752071076858413354796629788999842511404976695771287684776957964792979804736:Int):ℝ)/((u0Scale:ℝ)^2*base)
noncomputable def u0cost1Error : ℝ := (2:ℝ)*((cost1Bound:ℝ)/base)*((u0Err:ℝ)/(u0Scale:ℝ)^2)
theorem u0_projector : ∃ P : SpectralFamily.grass (Fin 128) 2,
    P.val*basis 128 2 u0 u0Scale=basis 128 2 u0 u0Scale ∧
    |(PackedBand.matrix 128 11 task base*P.val).trace-u0taskValue|≤u0taskError ∧
    |(PackedBand.matrix 128 11 cost0 base*P.val).trace-u0cost0Value|≤u0cost0Error ∧
    |(PackedBand.matrix 128 11 cost1 base*P.val).trace-u0cost1Value|≤u0cost1Error := by
  obtain ⟨P,fix,estimate⟩ := actual_preset u0 (by decide : u0Scale≠0)
    (by decide : u0Err<u0Scale^2) u0_defects
  refine ⟨P,fix,?_,?_,?_⟩
  · have h := estimate 11 task base taskBound (by decide) task_rows
    simpa only [u0task_sum,u0taskValue,u0taskError] using h
  · have h := estimate 11 cost0 base cost0Bound (by decide) cost0_rows
    simpa only [u0cost0_sum,u0cost0Value,u0cost0Error] using h
  · have h := estimate 11 cost1 base cost1Bound (by decide) cost1_rows
    simpa only [u0cost1_sum,u0cost1Value,u0cost1Error] using h

def u1DataPart0 : Table Int := (.fork (.fork (.leaf (-414080402607706865664)) (.leaf (9016106691310880030720))) (.fork (.leaf (-1215191996469762304)) (.leaf (-29250070509735405619773440))))
def u1DataPart1 : Table Int := (.fork (.fork (.leaf (6781761179732299218944)) (.leaf (603295749517404873130623631360))) (.fork (.leaf (-660469178743734617400934400)) (.leaf (107929345457090606178834055168))))
def u1DataPart2 : Table Int := (.fork (.fork (.leaf (165022166944811136)) (.leaf (-1928023275182009133282885632))) (.fork (.leaf (3436869808384759037952)) (.leaf (4788638722053150001312359776256))))
def u1DataPart3 : Table Int := (.fork (.fork (.leaf (-187672841147953075716096)) (.leaf (456609899778641758408146944))) (.fork (.leaf (-28865659620695978817880064)) (.leaf (3029203281455566823620608))))
def u1DataPart4 : Table Int := (.fork (.fork (.leaf (-1405992089319443267584)) (.leaf (4645284014651750359060447232))) (.fork (.leaf (-35283442200759492562386944)) (.leaf (-23533895440894321016602361856))))
def u1DataPart5 : Table Int := (.fork (.fork (.leaf (8055056212594063)) (.leaf (-1109829358326963523102441472))) (.fork (.leaf (-49860685760579690823680)) (.leaf (-1381928778457918197747079446528))))
def u1DataPart6 : Table Int := (.fork (.fork (.leaf (-766068532549982355456)) (.leaf (636865734429138485248))) (.fork (.leaf (25260845648831085281280)) (.leaf (198633510363416847542386688))))
def u1DataPart7 : Table Int := (.fork (.fork (.leaf (14182456706833047355392)) (.leaf (50307663167668638925022793039872))) (.fork (.leaf (-481714073865015187382206464)) (.leaf (6568534283456203194089498214400))))
def u1DataPart8 : Table Int := (.fork (.fork (.fork u1DataPart0 u1DataPart1) (.fork u1DataPart2 u1DataPart3)) (.fork (.fork u1DataPart4 u1DataPart5) (.fork u1DataPart6 u1DataPart7)))
def u1DataPart9 : Table Int := (.fork (.fork (.leaf (-322815297235629375488)) (.leaf (2116626495876700252930048))) (.fork (.leaf (-702914958525356161630208)) (.leaf (2321084555649618102190080))))
def u1DataPart10 : Table Int := (.fork (.fork (.leaf (48932576506619453440)) (.leaf (356893141697240288664408293376))) (.fork (.leaf (176414094156322673000448)) (.leaf (-2582849855327267613943779838394368))))
def u1DataPart11 : Table Int := (.fork (.fork (.leaf (-104422331969360464)) (.leaf (1099588499021612518998016))) (.fork (.leaf (58801956225922531328)) (.leaf (35441902265057789417413935104))))
def u1DataPart12 : Table Int := (.fork (.fork (.leaf (-3741242447964907432312832)) (.leaf (310726462906718668778628972544))) (.fork (.leaf (-50434740324489940080793747456)) (.leaf (5502632240178910243814637568))))
def u1DataPart13 : Table Int := (.fork (.fork (.leaf (21507184027754074112)) (.leaf (1922066559530770588828818210816))) (.fork (.leaf (-5124621971147989457043456)) (.leaf (45716440710142098516924191211520))))
def u1DataPart14 : Table Int := (.fork (.fork (.leaf (9040412761139471974400)) (.leaf (909614784953054721474560))) (.fork (.leaf (603271000402299060224)) (.leaf (406901787397264333772685312))))
def u1DataPart15 : Table Int := (.fork (.fork (.leaf (97546647759994319011840)) (.leaf (1346936227574883864042012672))) (.fork (.leaf (-20692575876458946559475712)) (.leaf (147308281602301483030675456))))
def u1DataPart16 : Table Int := (.fork (.fork (.leaf (31120529249899589632)) (.leaf (22190003508541985104775348224))) (.fork (.leaf (1463727603244920494620672)) (.leaf (-1101075637927411365275880128512))))
def u1DataPart17 : Table Int := (.fork (.fork (.fork u1DataPart9 u1DataPart10) (.fork u1DataPart11 u1DataPart12)) (.fork (.fork u1DataPart13 u1DataPart14) (.fork u1DataPart15 u1DataPart16)))
def u1DataPart18 : Table Int := (.fork (.fork (.leaf (-112384877275945598976)) (.leaf (843675394378876846080))) (.fork (.leaf (100395321888039673790464)) (.leaf (2508606523415270057312256))))
def u1DataPart19 : Table Int := (.fork (.fork (.leaf (705090194587350597632)) (.leaf (8898807039726080817746925322240))) (.fork (.leaf (-18169936509823616116850688)) (.leaf (88179974944296914463179803721728))))
def u1DataPart20 : Table Int := (.fork (.fork (.leaf (-43772218079074040)) (.leaf (-8445370980730179965419520))) (.fork (.leaf (1402824402975813271552)) (.leaf (586417924380917886212580048896))))
def u1DataPart21 : Table Int := (.fork (.fork (.leaf (1506210943017245896343552)) (.leaf (-36451117130380644478741381120))) (.fork (.leaf (604351866473361194730127360)) (.leaf (187967376196280390292340736))))
def u1DataPart22 : Table Int := (.fork (.fork (.leaf (86134727100860514304)) (.leaf (105040233545924825982206738432))) (.fork (.leaf (-28378987175663059895058432)) (.leaf (-253386078147337464372292222976))))
def u1DataPart23 : Table Int := (.fork (.fork (.leaf (-17070047233314976)) (.leaf (-12722403010843306671210496))) (.fork (.leaf (-995340913865249521664)) (.leaf (6921772441762298539592908800))))
def u1DataPart24 : Table Int := (.fork (.fork (.leaf (-6204693921497789497344)) (.leaf (37048698725697699992043520))) (.fork (.leaf (-2752554381603699230244864)) (.leaf (26728980262646174088953856))))
def u1DataPart25 : Table Int := (.fork (.fork (.leaf (-8760156646694312960)) (.leaf (228155209290605030267104002048))) (.fork (.leaf (24645868136700130778677248)) (.leaf (-27053352010520374553356751863808))))
def u1DataPart26 : Table Int := (.fork (.fork (.fork u1DataPart18 u1DataPart19) (.fork u1DataPart20 u1DataPart21)) (.fork (.fork u1DataPart22 u1DataPart23) (.fork u1DataPart24 u1DataPart25)))
def u1DataPart27 : Table Int := (.fork (.fork (.leaf (-18114857638001268228096)) (.leaf (-11416721150152627367968768))) (.fork (.leaf (-392683675581482599972864)) (.leaf (2391755804837745173672755200))))
def u1DataPart28 : Table Int := (.fork (.fork (.leaf (1463702396355546368)) (.leaf (71664384549931117771906613248))) (.fork (.leaf (-355475149328750185807872)) (.leaf (-35658451694520335133844676018176))))
def u1DataPart29 : Table Int := (.fork (.fork (.leaf (-1070376888222007558144)) (.leaf (56318890892401865392128))) (.fork (.leaf (51804509497839230976)) (.leaf (4657125536465135672462671872))))
def u1DataPart30 : Table Int := (.fork (.fork (.leaf (170465980932736222756864)) (.leaf (2985237057490968164964415569920))) (.fork (.leaf (-4170672341696983758469595136)) (.leaf (249230011724376608767435866112))))
def u1DataPart31 : Table Int := (.fork (.fork (.leaf (-7984360633252121600)) (.leaf (-28486960851791060127650414592))) (.fork (.leaf (-218367350728567314972672)) (.leaf (233047552982747651991688901033984))))
def u1DataPart32 : Table Int := (.fork (.fork (.leaf (-2575556537696969031680)) (.leaf (211691265426344453865472))) (.fork (.leaf (1238143524791168930938880)) (.leaf (-3350401182610495333466112))))
def u1DataPart33 : Table Int := (.fork (.fork (.leaf (36937334797857384824832)) (.leaf (64506501218044800548510629888))) (.fork (.leaf (-3706116244159677189689704448)) (.leaf (-2871506438075523860206190592))))
def u1DataPart34 : Table Int := (.fork (.fork (.leaf (3444716365322272256)) (.leaf (2777826473058402655767887872))) (.fork (.leaf (124763452996269958496256)) (.leaf (126060059130396640568087150592))))
def u1DataPart35 : Table Int := (.fork (.fork (.fork u1DataPart27 u1DataPart28) (.fork u1DataPart29 u1DataPart30)) (.fork (.fork u1DataPart31 u1DataPart32) (.fork u1DataPart33 u1DataPart34)))
def u1DataPart36 : Table Int := (.fork (.fork (.leaf (2277160561403977604272377701597184)) (.leaf (1454097945223057543004160))) (.fork (.leaf (-444333271281242931200)) (.leaf (1000597332254069880631853056))))
def u1DataPart37 : Table Int := (.fork (.fork (.leaf (52806744351398349517094912)) (.leaf (-7166738343985786094409494822912))) (.fork (.leaf (1691233539667816985204996702208)) (.leaf (128522181652765545884286976))))
def u1DataPart38 : Table Int := (.fork (.fork (.leaf (128836929933073996316672)) (.leaf (-1492678030018324445942478012416))) (.fork (.leaf (34212107730351390277500928)) (.leaf (-11220804548874528640106233856))))
def u1DataPart39 : Table Int := (.fork (.fork (.leaf (482023739259314735227995160576)) (.leaf (-225343054738050147556524032))) (.fork (.leaf (87874473553323075379543408640)) (.leaf (72155780529595399274496))))
def u1DataPart40 : Table Int := (.fork (.fork (.leaf (138967370853496307416662278144)) (.leaf (-1489452399014215175478647455744))) (.fork (.leaf (109119688982647931967230705664)) (.leaf (2023810279319009069115637760))))
def u1DataPart41 : Table Int := (.fork (.fork (.leaf (2900850730711696539648)) (.leaf (14997997497416696023243292672))) (.fork (.leaf (12311702222934258856493056)) (.leaf (-1448993969076031917125533696))))
def u1DataPart42 : Table Int := (.fork (.fork (.leaf (37631238107340904301906125389824)) (.leaf (62792363695213704642560))) (.fork (.leaf (17721957156978150312775778304)) (.leaf (1689831373519724858048512))))
def u1DataPart43 : Table Int := (.fork (.fork (.leaf (-45722455186005001905373184)) (.leaf (-9820386444535475319696732979200))) (.fork (.leaf (573798562559883897687938957312)) (.leaf (4385680183385350965114699776))))
def u1DataPart44 : Table Int := (.fork (.fork (.fork u1DataPart36 u1DataPart37) (.fork u1DataPart38 u1DataPart39)) (.fork (.fork u1DataPart40 u1DataPart41) (.fork u1DataPart42 u1DataPart43)))
def u1DataPart45 : Table Int := (.fork (.fork (.leaf (7129942662578481584114201788416)) (.leaf (-1578184467097758176758464512))) (.fork (.leaf (280353415344012126008735956992)) (.leaf (2287944664509269925691392))))
def u1DataPart46 : Table Int := (.fork (.fork (.leaf (3980577157037626771898368)) (.leaf (-3097119910589622987694987542528))) (.fork (.leaf (3240675124757802394459308032)) (.leaf (-1575116020559878386489801834496))))
def u1DataPart47 : Table Int := (.fork (.fork (.leaf (103259381040845176832)) (.leaf (-53811408346188729091620864))) (.fork (.leaf (-13987068115346173984768)) (.leaf (626096447752711399110868992))))
def u1DataPart48 : Table Int := (.fork (.fork (.leaf (10038382925239420800185925632)) (.leaf (-198811213388427593662177738752))) (.fork (.leaf (134602210077785369378537414328320)) (.leaf (6269328307378588376629248))))
def u1DataPart49 : Table Int := (.fork (.fork (.leaf (849728854713008738707439616)) (.leaf (-1197899921766628602303815520092160))) (.fork (.leaf (11090448445990654787721363456)) (.leaf (-126872400834172964338350948352))))
def u1DataPart50 : Table Int := (.fork (.fork (.leaf (-5180106596903631437258045784064)) (.leaf (-5074117959259929213665280))) (.fork (.leaf (-71013329236191004852224)) (.leaf (1898921555675562396090368))))
def u1DataPart51 : Table Int := (.fork (.fork (.leaf (21087722903090492546886926336)) (.leaf (-35219085264251221278663376896))) (.fork (.leaf (62521388135066156517124210688)) (.leaf (-11375058332153318966558720))))
def u1DataPart52 : Table Int := (.fork (.fork (.leaf (-194843374204931654287360)) (.leaf (49873498137546999260512256000))) (.fork (.leaf (1174627178815594588572483584)) (.leaf (-755162300761967945244999680))))
def u1DataPart53 : Table Int := (.fork (.fork (.fork u1DataPart45 u1DataPart46) (.fork u1DataPart47 u1DataPart48)) (.fork (.fork u1DataPart49 u1DataPart50) (.fork u1DataPart51 u1DataPart52)))
def u1DataPart54 : Table Int := (.fork (.fork (.leaf (142449380492694104050302770479104)) (.leaf (94145548997133510639616))) (.fork (.leaf (-1334077748608380684261360926720)) (.leaf (28515965802139690964353024))))
def u1DataPart55 : Table Int := (.fork (.fork (.leaf (6507490260169544171520000)) (.leaf (-118495530408330411416746941480960))) (.fork (.leaf (16345754601908255316108115968)) (.leaf (54948407493016841909214117888))))
def u1DataPart56 : Table Int := (.fork (.fork (.leaf (1468054170244957863936)) (.leaf (1096454569114338552853823488))) (.fork (.leaf (1854746491906942794989568)) (.leaf (16366612300935867897485459456))))
def u1DataPart57 : Table Int := (.fork (.fork (.leaf (-19529125816348921415814086656)) (.leaf (21403584227291916193509670912))) (.fork (.leaf (-1749767958773250773305161416704)) (.leaf (-854536933560765919526912))))
def u1DataPart58 : Table Int := (.fork (.fork (.leaf (-13155844865593845840068214784)) (.leaf (-70599271006309651151015089537024))) (.fork (.leaf (76833232992271325624763678720)) (.leaf (-3197313909989480294388858880))))
def u1DataPart59 : Table Int := (.fork (.fork (.leaf (-62368788026828922880)) (.leaf (197800173524297392161030144))) (.fork (.leaf (367170637341700657250304)) (.leaf (21677695764284549585960960))))
def u1DataPart60 : Table Int := (.fork (.fork (.leaf (1300584391715604779374580072448)) (.leaf (-1016740259663973559182557184))) (.fork (.leaf (36886686371086802517468643328)) (.leaf (488863047717966806253568))))
def u1DataPart61 : Table Int := (.fork (.fork (.leaf (2833749411886162031673344)) (.leaf (153218317298826601952803028992))) (.fork (.leaf (19347406656086733005699153920)) (.leaf (-17435559715430906674506891264))))
def u1DataPart62 : Table Int := (.fork (.fork (.fork u1DataPart54 u1DataPart55) (.fork u1DataPart56 u1DataPart57)) (.fork (.fork u1DataPart58 u1DataPart59) (.fork u1DataPart60 u1DataPart61)))
def u1DataPart63 : Table Int := (.fork (.fork (.leaf (1048818661683632639364284022784)) (.leaf (19427876051049630026849845248))) (.fork (.leaf (60513943602922528958970855424)) (.leaf (-260712002246356979050086400))))
def u1DataPart64 : Table Int := (.fork (.fork (.leaf (15005781547257398558720)) (.leaf (-768124654586808641814307799040))) (.fork (.leaf (97796810290920873103720448)) (.leaf (-23564697919485443555203219456))))
def u1DataPart65 : Table Int := (.fork (.fork (.leaf (243953111698595539723671075553280)) (.leaf (-1479432487577398814965760))) (.fork (.leaf (-6261546183978179887104)) (.leaf (25758554220940199483932672))))
def u1DataPart66 : Table Int := (.fork (.fork (.leaf (-534289925184952140904267776)) (.leaf (-1372144734859320645916316139520))) (.fork (.leaf (5161554017762683101270096478208)) (.leaf (187578910844646334526390272))))
def u1DataPart67 : Table Int := (.fork (.fork (.leaf (-62144656485334718271717376)) (.leaf (28225761620579497650966029664256))) (.fork (.leaf (671540760777842270335401984)) (.leaf (-827973721998505578995933773824))))
def u1DataPart68 : Table Int := (.fork (.fork (.leaf (2547257724942309247324432367616)) (.leaf (366910232946225820205056))) (.fork (.leaf (-3551263885740981752485117952)) (.leaf (-38260308194391358439424))))
def u1DataPart69 : Table Int := (.fork (.fork (.leaf (4887185449967447761735385088)) (.leaf (-638784093965501162214127566848))) (.fork (.leaf (10550012445582283490901123661824)) (.leaf (54428585843164925558521856))))
def u1DataPart70 : Table Int := (.fork (.fork (.leaf (-2683595635834667663360)) (.leaf (16290728190921059764413661184))) (.fork (.leaf (24398764806976548657692672)) (.leaf (115928994820338228320534528))))
def u1DataPart71 : Table Int := (.fork (.fork (.fork u1DataPart63 u1DataPart64) (.fork u1DataPart65 u1DataPart66)) (.fork (.fork u1DataPart67 u1DataPart68) (.fork u1DataPart69 u1DataPart70)))
def u1DataPart72 : Table Int := (.fork (.fork (.fork u1DataPart8 u1DataPart17) (.fork u1DataPart26 u1DataPart35)) (.fork (.fork u1DataPart44 u1DataPart53) (.fork u1DataPart62 u1DataPart71)))
def u1DataTree : Table Int := u1DataPart72
def u1Data := u1DataTree.get

def u1 (i k : Nat) := u1Data (i*2+k)
def u1Scale : Int := 2596148429267413814265248164610048
def u1Err : Int := 10341442049009327082694882160619158408141233220222976
theorem u1_defects (j : Nat) (hj : j<2) : defect 128 2 u1 u1Scale j≤u1Err := by
  interval_cases j <;> decide

theorem u1task_sum : center 128 11 2 task u1=(4584697495886158186477004824407077572600527297097855029625946543442195578513016510976) := by decide
noncomputable def u1taskValue : ℝ := ((4584697495886158186477004824407077572600527297097855029625946543442195578513016510976:Int):ℝ)/((u1Scale:ℝ)^2*base)
noncomputable def u1taskError : ℝ := (2:ℝ)*((taskBound:ℝ)/base)*((u1Err:ℝ)/(u1Scale:ℝ)^2)
theorem u1cost0_sum : center 128 11 2 cost0 u1=(2061338104522957159926697599423663784276341011415430469521198953679681106790079573376) := by decide
noncomputable def u1cost0Value : ℝ := ((2061338104522957159926697599423663784276341011415430469521198953679681106790079573376:Int):ℝ)/((u1Scale:ℝ)^2*base)
noncomputable def u1cost0Error : ℝ := (2:ℝ)*((cost0Bound:ℝ)/base)*((u1Err:ℝ)/(u1Scale:ℝ)^2)
theorem u1cost1_sum : center 128 11 2 cost1 u1=(1122270288983092153800266080383347202677011935477964610745186093745817181317986557760) := by decide
noncomputable def u1cost1Value : ℝ := ((1122270288983092153800266080383347202677011935477964610745186093745817181317986557760:Int):ℝ)/((u1Scale:ℝ)^2*base)
noncomputable def u1cost1Error : ℝ := (2:ℝ)*((cost1Bound:ℝ)/base)*((u1Err:ℝ)/(u1Scale:ℝ)^2)
theorem u1_projector : ∃ P : SpectralFamily.grass (Fin 128) 2,
    P.val*basis 128 2 u1 u1Scale=basis 128 2 u1 u1Scale ∧
    |(PackedBand.matrix 128 11 task base*P.val).trace-u1taskValue|≤u1taskError ∧
    |(PackedBand.matrix 128 11 cost0 base*P.val).trace-u1cost0Value|≤u1cost0Error ∧
    |(PackedBand.matrix 128 11 cost1 base*P.val).trace-u1cost1Value|≤u1cost1Error := by
  obtain ⟨P,fix,estimate⟩ := actual_preset u1 (by decide : u1Scale≠0)
    (by decide : u1Err<u1Scale^2) u1_defects
  refine ⟨P,fix,?_,?_,?_⟩
  · have h := estimate 11 task base taskBound (by decide) task_rows
    simpa only [u1task_sum,u1taskValue,u1taskError] using h
  · have h := estimate 11 cost0 base cost0Bound (by decide) cost0_rows
    simpa only [u1cost0_sum,u1cost0Value,u1cost0Error] using h
  · have h := estimate 11 cost1 base cost1Bound (by decide) cost1_rows
    simpa only [u1cost1_sum,u1cost1Value,u1cost1Error] using h

end SpectralMenus.GridBases
