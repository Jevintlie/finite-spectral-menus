import SingleSiteRay

namespace SpectralMenus.DenseRay5100K2
open PackedBand PackedTrace PivotBox ArchiveModel
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
-- NPZ SHA-256 2e4f5095687537b26bf68fc4509a7f5f8cdf9ddf191efb67d7fa380c36f26504
def base : Int := 576460752303423488
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (373378196085025088)) (.leaf (1118378076728880256))) (.fork (.leaf (495659411481947904)) (.leaf (777563496090633216))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (452197158974838848)) (.leaf (348232599307583168))) (.fork (.leaf (595960467881331200)) (.leaf (1123293127656928256))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (218240158079715520))) (.fork (.leaf (0)) (.leaf (306595029995019136))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-235334686032382720))) (.fork (.leaf (0)) (.leaf (529236670105614272))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-65597090685356304))) (.fork (.leaf (96828984213468192)) (.leaf (-369494370168214912))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-48170459968730504))) (.fork (.leaf (184934594702597632)) (.leaf (-120962080977888496))))
def taskDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-41068763540702896))))
def taskDataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (440843100964092672))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16557773484577770))) (.fork (.leaf (111992034395022544)) (.leaf (-119563061511120272))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (-55864293379677336)) (.leaf (234986589270069184))) (.fork (.leaf (42572974971121936)) (.leaf (457883041710312384))))
def taskDataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (335045751982224960))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (176054256080848672))) (.fork (.leaf (0)) (.leaf (220269353157965248))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-117346004331977648))) (.fork (.leaf (0)) (.leaf (-5004951408826219))))
def taskDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (102818667642380064))) (.fork (.leaf (45298951689713424)) (.leaf (-130709440074872880))))
def taskDataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (229234524230121376))))
def taskDataPart16 : Table Int := (.fork (.fork (.fork taskDataPart9 taskDataPart10) (.fork taskDataPart11 taskDataPart12)) (.fork (.fork taskDataPart13 taskDataPart14) (.fork (.leaf (0)) taskDataPart15)))
def taskDataTree : Table Int := (.fork taskDataPart8 taskDataPart16)
def taskData := taskDataTree.get

def task (i gap : Nat) : Int := taskData (i*8+gap)
def costDataPart0 : Table Int := (.fork (.fork (.leaf (467339311714785088)) (.leaf (1298520182769911552))) (.fork (.leaf (680489477100648704)) (.leaf (1127879862586656000))))
def costDataPart1 : Table Int := (.fork (.fork (.leaf (343870120827966592)) (.leaf (481568193782874560))) (.fork (.leaf (1358578620987439616)) (.leaf (1080518601179660672))))
def costDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-171616168543046112))) (.fork (.leaf (0)) (.leaf (65725970814599992))))
def costDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7469635329574678))) (.fork (.leaf (0)) (.leaf (-292510460736822336))))
def costDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-302759263455176448))) (.fork (.leaf (-127681484259107552)) (.leaf (329177030134384128))))
def costDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-167335200319438176))) (.fork (.leaf (319209183929326400)) (.leaf (229928073519111648))))
def costDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-258074266719790688))))
def costDataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (172159054709125216))))
def costDataPart8 : Table Int := (.fork (.fork (.fork costDataPart0 costDataPart1) (.fork costDataPart2 costDataPart3)) (.fork (.fork costDataPart4 costDataPart5) (.fork costDataPart6 costDataPart7)))
def costDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (321409721960234112))) (.fork (.leaf (108648852863683168)) (.leaf (127002772559100624))))
def costDataPart10 : Table Int := (.fork (.fork (.leaf (138345173900773808)) (.leaf (131174144727562096))) (.fork (.leaf (-410908072729028800)) (.leaf (221212519641817248))))
def costDataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-65642988832779312))))
def costDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-289755362051902656))) (.fork (.leaf (0)) (.leaf (680932193426536064))))
def costDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-14349219015955564))) (.fork (.leaf (0)) (.leaf (-227595743835412000))))
def costDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (101509011663159008))) (.fork (.leaf (518381943131394560)) (.leaf (-498371536860055104))))
def costDataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-78061767024847760))))
def costDataPart16 : Table Int := (.fork (.fork (.fork costDataPart9 costDataPart10) (.fork costDataPart11 costDataPart12)) (.fork (.fork costDataPart13 costDataPart14) (.fork (.leaf (0)) costDataPart15)))
def costDataTree : Table Int := (.fork costDataPart8 costDataPart16)
def costData := costDataTree.get

def cost (i gap : Nat) : Int := costData (i*8+gap)
noncomputable def overhead : ℝ := ((7424973091975997:ℝ)/18014398509481984)
noncomputable def M := SingleSiteRay.data 8 7 task cost base overhead
abbrev Preset := ArchiveModel.Preset 8 1
noncomputable abbrev L := @effective 8 1 Unit M
noncomputable def upper : ℝ := ((8454269755720705:ℝ)/72057594037927936)
noncomputable def lower : ℝ := ((4226774589890163:ℝ)/36028797018963968)
noncomputable def duration : ℝ := ((2:ℝ)/1)
noncomputable def cut0 : ℝ := ((0:ℝ)/1)
noncomputable def cut1 : ℝ := ((30696017:ℝ)/33554432)
noncomputable def cut2 : ℝ := ((2:ℝ)/1)
noncomputable def w0 : ℝ := ((0:ℝ)/1)
noncomputable def w1 : ℝ := ((8239628450460695:ℝ)/9007199254740992)
noncomputable def w2 : ℝ := ((9006572050765507:ℝ)/4503599627370496)
def u0DataPart0 : Table Int := (.fork (.fork (.leaf (2631791229930203)) (.leaf (12031101442668904))) (.fork (.leaf (-3034685305891850)) (.leaf (-17116326324989794))))
def u0DataPart1 : Table Int := (.fork (.fork (.leaf (-14403086914029334)) (.leaf (9618279199881752))) (.fork (.leaf (-11792011842775516)) (.leaf (-20129848363624756))))
def u0DataTree : Table Int := (.fork u0DataPart0 u0DataPart1)
def u0Data := u0DataTree.get

def u0 (i _ : Nat) : Int := u0Data i
noncomputable def u0Line : Line := ⟨((-166205447188886346720602160615042759882183805614209:ℝ)/46768052394588901729512110948392773634239112413184),((52599591363628911145741494246592311030269407394593:ℝ)/23384026197294450864756055474196386817119556206592)⟩
theorem u0_ray : ∃ P : Preset, P.val*basis 8 1 u0 1=basis 8 1 u0 1 ∧ L P=u0Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u0
    (g:=(1298074214633707138808252660966213)) (ta:=(2659287155022181547529634569840684158114940889827344)) (tc:=(1374765607954744341736184389242675048727999468967424)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u0Line,base,overhead]
noncomputable def u0Preset := Classical.choose u0_ray
theorem u0_line : L u0Preset=u0Line := (Classical.choose_spec u0_ray).2
theorem u0_span : u0Preset.val*basis 8 1 u0 1=basis 8 1 u0 1 := (Classical.choose_spec u0_ray).1

def basisScale0 : Int := 36028797018963968
theorem archived_span0 : u0Preset.val*basis 8 1 u0 basisScale0=basis 8 1 u0 basisScale0 := RayTrace.fix_scaled u0_span _
def u1DataPart0 : Table Int := (.fork (.fork (.leaf (16873615529343808)) (.leaf (13322856976963472))) (.fork (.leaf (5764709457262080)) (.leaf (-11866632646761544))))
def u1DataPart1 : Table Int := (.fork (.fork (.leaf (-15500545828528378)) (.leaf (16274561336151130))) (.fork (.leaf (-8725827957021933)) (.leaf (-8974386267101348))))
def u1DataTree : Table Int := (.fork u1DataPart0 u1DataPart1)
def u1Data := u1DataTree.get

def u1 (i _ : Nat) : Int := u1Data i
noncomputable def u1Line : Line := ⟨((-38662383180339936774808410210199909374392766129717:ℝ)/15589350798196300308677829397064149155190528802816),((50304421090751730379539345245594887245427142653391:ℝ)/46768052394588900926033488191192447465571586408448)⟩
theorem u1_ray : ∃ P : Preset, P.val*basis 8 1 u1 1=basis 8 1 u1 1 ∧ L P=u1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u1
    (g:=(1298074214633707116507240991487361)) (ta:=(1855794392656316965190803690089595649970852774226416)) (tc:=(496449421770646876443787267512381134244544974488912)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u1Line,base,overhead]
noncomputable def u1Preset := Classical.choose u1_ray
theorem u1_line : L u1Preset=u1Line := (Classical.choose_spec u1_ray).2
theorem u1_span : u1Preset.val*basis 8 1 u1 1=basis 8 1 u1 1 := (Classical.choose_spec u1_ray).1

def basisScale1 : Int := 36028797018963968
theorem archived_span1 : u1Preset.val*basis 8 1 u1 basisScale1=basis 8 1 u1 basisScale1 := RayTrace.fix_scaled u1_span _
def v0DataPart0 : Table Int := (.fork (.fork (.leaf (23354863164499361)) (.leaf (-398980941415667172))) (.fork (.leaf (241475829214984560)) (.leaf (530412018130406177))))
def v0DataPart1 : Table Int := (.fork (.fork (.leaf (404859469872118439)) (.leaf (-184915762805390949))) (.fork (.leaf (318642536154170203)) (.leaf (728156009341763637))))
def v0DataTree : Table Int := (.fork v0DataPart0 v0DataPart1)
def v0Data := v0DataTree.get

def v0 (i _ : Nat) : Int := v0Data i
noncomputable def v0Line : Line := ⟨((-1406505628978758828007890427550151720282568095273924863:ℝ)/383123885216472214780838875075624244156726608654237696),((27246569623344234348040137107028076200079663054845245:ℝ)/10082207505696637231074707238832216951492805490900992)⟩
theorem v0_ray : ∃ P : Preset, P.val*basis 8 1 v0 1=basis 8 1 v0 1 ∧ L P=v0Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v0
    (g:=(1329227995784915873567346139129481134)) (ta:=(2813011257957517656015780855100303440565136190547849726)) (tc:=(1754915864116427912174621818624589832342242507613339484)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v0Line,base,overhead]
noncomputable def v0Preset := Classical.choose v0_ray
theorem v0_line : L v0Preset=v0Line := (Classical.choose_spec v0_ray).2
theorem v0_span : v0Preset.val*basis 8 1 v0 1=basis 8 1 v0 1 := (Classical.choose_spec v0_ray).1

noncomputable def cap0 : ℝ := ((-1406505628978758828007890427550151720282568095273924863:ℝ)/383123885216472214780838875075624244156726608654237696)
theorem cap0_value : (L v0Preset).eval w0=cap0 := by
  rw [v0_line]; norm_num [v0Line,w0,cap0,Line.eval]
def v1DataPart0 : Table Int := (.fork (.fork (.leaf (303264496990984202)) (.leaf (426383880044910639))) (.fork (.leaf (60630724855495405)) (.leaf (-504427128531846265))))
def v1DataPart1 : Table Int := (.fork (.fork (.leaf (-499533415025927683)) (.leaf (440855333061310351))) (.fork (.leaf (-347815175275163181)) (.leaf (-482151595584236186))))
def v1DataTree : Table Int := (.fork v1DataPart0 v1DataPart1)
def v1Data := v1DataTree.get

def v1 (i _ : Nat) : Int := v1Data i
noncomputable def v1Line : Line := ⟨((-1197919303399690235188658940592619552807026823551966943:ℝ)/383123885216472214436994420073118641366431290483539968),((24376223280462067855241992758492454724560981099217239:ℝ)/14735534046787392862961323848966101591016588095520768)⟩
theorem v1_ray : ∃ P : Preset, P.val*basis 8 1 v1 1=basis 8 1 v1 1 ∧ L P=v1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v1
    (g:=(1329227995784915872374396042774886422)) (ta:=(2395838606799380470377317881185239105614053647103933886)) (tc:=(951740183326293630479598937628160923485445217952488940)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v1Line,base,overhead]
noncomputable def v1Preset := Classical.choose v1_ray
theorem v1_line : L v1Preset=v1Line := (Classical.choose_spec v1_ray).2
theorem v1_span : v1Preset.val*basis 8 1 v1 1=basis 8 1 v1 1 := (Classical.choose_spec v1_ray).1

noncomputable def cap1 : ℝ := ((-927961877092186815384194968374595137987764554552606672219748379513121:ℝ)/575145528899213648723824724934142370214672298098165525641127186661376)
theorem cap1_value : (L v1Preset).eval w1=cap1 := by
  rw [v1_line]; norm_num [v1Line,w1,cap1,Line.eval]
def v2DataPart0 : Table Int := (.fork (.fork (.leaf (692947127568663291)) (.leaf (350080696615050887))) (.fork (.leaf (258030789372746896)) (.leaf (-231749373499302242))))
def v2DataPart1 : Table Int := (.fork (.fork (.leaf (-464682888089642794)) (.leaf (548475390639368825))) (.fork (.leaf (-227126796729392637)) (.leaf (-194592130473559305))))
def v2DataTree : Table Int := (.fork v2DataPart0 v2DataPart1)
def v2Data := v2DataTree.get

def v2 (i _ : Nat) : Int := v2Data i
noncomputable def v2Line : Line := ⟨((-94768696340113548902254658146912576861368427058026171:ℝ)/47890485652059026842221826203503704828420416423854080),((14680509363054995597331692211998837539822398020522467:ℝ)/19156194260823610736888730481401481931368166569541632)⟩
theorem v2_ray : ∃ P : Preset, P.val*basis 8 1 v2 1=basis 8 1 v2 1 ∧ L P=v2Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v2
    (g:=(1329227995784915873417936954634202685)) (ta:=(1516299141441816782436074530350601229781894832928418736)) (tc:=(271396947264465925652338580556698176848029768726436440)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v2Line,base,overhead]
noncomputable def v2Preset := Classical.choose v2_ray
theorem v2_line : L v2Preset=v2Line := (Classical.choose_spec v2_ray).2
theorem v2_span : v2Preset.val*basis 8 1 v2 1=basis 8 1 v2 1 := (Classical.choose_spec v2_ray).1

noncomputable def cap2 : ℝ := ((-192495204445983840582210023754485485714603571248816845042540151772787:ℝ)/431359146674410236881516931100587857758971190059528718387600802447360)
theorem cap2_value : (L v2Preset).eval w2=cap2 := by
  rw [v2_line]; norm_num [v2Line,w2,cap2,Line.eval]
def endpoint0DataPart0 : Table Int := (.fork (.fork (.leaf (9028392101203794269664862633834007)) (.leaf (-1130507739724175173337456719980968))) (.fork (.leaf (-501584662722667582105828635757560)) (.leaf (212740658970325306163834156225782))))
def endpoint0DataPart1 : Table Int := (.fork (.fork (.leaf (289383111685975331750080910463368)) (.leaf (-911980182116997827461557309600117))) (.fork (.leaf (-234653493368104157404599471009088)) (.leaf (-1187459751378489252360234482430063))))
def endpoint0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6695056509471225062265469570903559))) (.fork (.leaf (0)) (.leaf (2885451001636843664640447884885629))))
def endpoint0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1903835007823236923388051574067780))) (.fork (.leaf (0)) (.leaf (1083109848970347506866565708322883))))
def endpoint0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (332293215219893360864464302322047))) (.fork (.leaf (8672245228940990747407145375145259)) (.leaf (-1759937233043983958361401381644587))))
def endpoint0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-522104336193471123591576367984622))) (.fork (.leaf (-307978152538566831993675250010897)) (.leaf (-1409694422116147256461538507854395))))
def endpoint0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6765610611591665714929479818046116))))
def endpoint0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4928286119376402287622141986014154))))
def endpoint0DataPart8 : Table Int := (.fork (.fork (.fork endpoint0DataPart0 endpoint0DataPart1) (.fork endpoint0DataPart2 endpoint0DataPart3)) (.fork (.fork endpoint0DataPart4 endpoint0DataPart5) (.fork endpoint0DataPart6 endpoint0DataPart7)))
def endpoint0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (659533095768122428423758085671157))) (.fork (.leaf (-577568316092025402538784216660931)) (.leaf (-1784139241610567651054877164372533))))
def endpoint0DataPart10 : Table Int := (.fork (.fork (.leaf (8817137401766632225330044824954329)) (.leaf (1278199043066455304904591905603575))) (.fork (.leaf (-973232656533735895883621023206826)) (.leaf (-2299356528317665593595613872820845))))
def endpoint0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1458416877146538997664894994875340))))
def endpoint0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8728456882182128565515274192401592))) (.fork (.leaf (0)) (.leaf (1154240856373439379072581553462116))))
def endpoint0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (149794463451850785017074380958628))) (.fork (.leaf (0)) (.leaf (-238369338487770752459014043161624))))
def endpoint0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (373140262356695844119523616698135))) (.fork (.leaf (8366900858470127527857667537683702)) (.leaf (-3310900213862150080286344754173410))))
def endpoint0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (672744106153551087603845320156))))
def endpoint0DataPart16 : Table Int := (.fork (.fork (.fork endpoint0DataPart9 endpoint0DataPart10) (.fork endpoint0DataPart11 endpoint0DataPart12)) (.fork (.fork endpoint0DataPart13 endpoint0DataPart14) (.fork (.leaf (0)) endpoint0DataPart15)))
def endpoint0DataTree : Table Int := (.fork endpoint0DataPart8 endpoint0DataPart16)
def endpoint0Data := endpoint0DataTree.get

def endpoint0Factor (i j : Nat) : Int := endpoint0Data (i*8+j)
noncomputable def endpoint0Value : ℝ := ((-6185877185661287643326472489855177436244924943501342721294032288751:ℝ)/1684996666696914987166688442938726917102321526408785780068975640576)
theorem endpoint0_floor (P : Preset) : endpoint0Value≤(L P).eval cut0 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 0
    46768052394588893382517914646921056628989841375232 5192296858534827628530496329220096 (-98974034970580602293223559837682814978636191519074872596858419129738) 24001282607576946610943846097490278 overhead endpoint0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((0:Int):ℝ)/((1:Int):ℝ)=cut0 := by norm_num [cut0]
  rw [price] at estimate
  exact (by norm_num [endpoint0Value,cut0,overhead] : endpoint0Value≤_).trans estimate

def endpoint1DataPart0 : Table Int := (.fork (.fork (.leaf (7496318417590638256460751697482419)) (.leaf (-2341028342354673851166184394575737))) (.fork (.leaf (-1332817991675941004190443233344898)) (.leaf (-1216696476963670549478539024691847))))
def endpoint1DataPart1 : Table Int := (.fork (.fork (.leaf (1138108616687158703376336378808626)) (.leaf (-2752098817904140593210959857397861))) (.fork (.leaf (2675968379692044169682318612584449)) (.leaf (-1875673678610709542800889389923173))))
def endpoint1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6579165708895631994217106973646861))) (.fork (.leaf (0)) (.leaf (4638702582557301832961601530980463))))
def endpoint1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2332109530694892396861124358140724))) (.fork (.leaf (0)) (.leaf (-1167162705570402075864569573062877))))
def endpoint1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1730690571585157409060863647121234))) (.fork (.leaf (7602645108151469008230736319158028)) (.leaf (-1684049701494318976630420698976208))))
def endpoint1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-582129467512568029867588387499562))) (.fork (.leaf (-2110371457357146389393525502568758)) (.leaf (2177668098194145578575308148106494))))
def endpoint1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4364475960279219121264971903511971))))
def endpoint1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4566197154063575210543080076992083))))
def endpoint1DataPart8 : Table Int := (.fork (.fork (.fork endpoint1DataPart0 endpoint1DataPart1) (.fork endpoint1DataPart2 endpoint1DataPart3)) (.fork (.fork endpoint1DataPart4 endpoint1DataPart5) (.fork endpoint1DataPart6 endpoint1DataPart7)))
def endpoint1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1112324177745674248359489058410120))) (.fork (.leaf (136881267992911771542867076213799)) (.leaf (-2522149346739628215775222057138850))))
def endpoint1DataPart10 : Table Int := (.fork (.fork (.leaf (6777225312095757289551979953127570)) (.leaf (2133308624471558656873249109692325))) (.fork (.leaf (289568845833780539508469903494424)) (.leaf (-1640346717313399496465372684493052))))
def endpoint1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3628932870469166772115067230051245))))
def endpoint1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6330222902694009620271891174638170))) (.fork (.leaf (0)) (.leaf (1991669150598784764433222444422180))))
def endpoint1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1978749981293908196461395217274431))) (.fork (.leaf (0)) (.leaf (-1067437492128395082188884178999926))))
def endpoint1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (71998437618850467143801336643254))) (.fork (.leaf (8498088696609930523199300365715902)) (.leaf (-3197920433986681052030660089948183))))
def endpoint1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2773151694710494885254840259))))
def endpoint1DataPart16 : Table Int := (.fork (.fork (.fork endpoint1DataPart9 endpoint1DataPart10) (.fork endpoint1DataPart11 endpoint1DataPart12)) (.fork (.fork endpoint1DataPart13 endpoint1DataPart14) (.fork (.leaf (0)) endpoint1DataPart15)))
def endpoint1DataTree : Table Int := (.fork endpoint1DataPart8 endpoint1DataPart16)
def endpoint1Data := endpoint1DataTree.get

def endpoint1Factor (i j : Nat) : Int := endpoint1Data (i*8+j)
noncomputable def endpoint1Value : ℝ := ((-5437108976916084129831662735413262433696039333210230026348473386215:ℝ)/3369993333393829974333376885877453834204643052817571560137951281152)
theorem endpoint1_floor (P : Preset) : endpoint1Value≤(L P).eval cut1 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 33554432 30696017
    1393796574908163946345982392040522594123776 5192296858534827628530496329220096 (-53662314173715466544409691888950781534813774579798026680560881856681) 29913482393572274325345723698558607 overhead endpoint1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((30696017:Int):ℝ)/((33554432:Int):ℝ)=cut1 := by norm_num [cut1]
  rw [price] at estimate
  exact (by norm_num [endpoint1Value,cut1,overhead] : endpoint1Value≤_).trans estimate

def endpoint2DataPart0 : Table Int := (.fork (.fork (.leaf (7778376066373733386603362308052115)) (.leaf (-3375894254528753885661259408309823))) (.fork (.leaf (-2117579756719945798979667345759017)) (.leaf (-2856451704140635567733070697922994))))
def endpoint2DataPart1 : Table Int := (.fork (.fork (.leaf (1999508991351454485573303455079364)) (.leaf (-4542889451379553172112865118996039))) (.fork (.leaf (5961255101558538254109738320847176)) (.leaf (-2316993380947387473908277424545231))))
def endpoint2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7614928494729754287474831293797105))) (.fork (.leaf (0)) (.leaf (5157171548782918595085313383202466))))
def endpoint2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3461317766083420171717827256579240))) (.fork (.leaf (0)) (.leaf (-2198512013744335281452681939174969))))
def endpoint2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4215955533117971912679214422439851))) (.fork (.leaf (8258613841282664738540483587106546)) (.leaf (-1291651896909144066391397340221852))))
def endpoint2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1156049197091409100791830474455535))) (.fork (.leaf (-3616086585752724784821197834223780)) (.leaf (5867503466389578853304112592138146))))
def endpoint2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3688376583348459684126784886730352))))
def endpoint2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4392099145419245769239751902997989))))
def endpoint2DataPart8 : Table Int := (.fork (.fork (.fork endpoint2DataPart0 endpoint2DataPart1) (.fork endpoint2DataPart2 endpoint2DataPart3)) (.fork (.fork endpoint2DataPart4 endpoint2DataPart5) (.fork endpoint2DataPart6 endpoint2DataPart7)))
def endpoint2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1696093280914729693466787243592367))) (.fork (.leaf (1425717202409165285006456252463919)) (.leaf (-2505834395495339620855973367552502))))
def endpoint2DataPart10 : Table Int := (.fork (.fork (.leaf (6424177882056036725979830133932141)) (.leaf (3235958624739464207293948482256417))) (.fork (.leaf (1445939053726719571077524184987720)) (.leaf (18455783491624213588122726392677))))
def endpoint2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6838571221971572968864185348294452))))
def endpoint2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4278146039029946174700447189791952))) (.fork (.leaf (0)) (.leaf (3914932827712491101300790686937136))))
def endpoint2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3656713054013707420155246346170506))) (.fork (.leaf (0)) (.leaf (-557746882852677658016045409628522))))
def endpoint2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (530171932509278760907115668422329))) (.fork (.leaf (9096871109134737555014289017511694)) (.leaf (-1880729535220737495315905955594317))))
def endpoint2DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (35315907483604966798749869614491))))
def endpoint2DataPart16 : Table Int := (.fork (.fork (.fork endpoint2DataPart9 endpoint2DataPart10) (.fork endpoint2DataPart11 endpoint2DataPart12)) (.fork (.fork endpoint2DataPart13 endpoint2DataPart14) (.fork (.leaf (0)) endpoint2DataPart15)))
def endpoint2DataTree : Table Int := (.fork endpoint2DataPart8 endpoint2DataPart16)
def endpoint2Data := endpoint2DataTree.get

def endpoint2Factor (i j : Nat) : Int := endpoint2Data (i*8+j)
noncomputable def endpoint2Value : ℝ := ((-3007027119192085216218522165857213759574079496167093270707882807641:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
theorem endpoint2_floor (P : Preset) : endpoint2Value≤(L P).eval cut2 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 2
    46768052394588893382517914646921056628989841375232 5192296858534827628530496329220096 (-34252206434780892942034092647651599845351420494242113086588361107148) 35904188913697157794850311285726872 overhead endpoint2Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((2:Int):ℝ)/((1:Int):ℝ)=cut2 := by norm_num [cut2]
  rw [price] at estimate
  exact (by norm_num [endpoint2Value,cut2,overhead] : endpoint2Value≤_).trans estimate

theorem segment0 (p : ℝ) (a : cut0≤p) (b : p≤cut1) : Covers L u0Preset p upper := by
  apply covers_between a b
  · intro Q; rw [u0_line]
    exact (by norm_num [u0Line,cut0,endpoint0Value,upper,Line.eval] :
      u0Line.eval cut0≤endpoint0Value+upper).trans (add_le_add_right (endpoint0_floor Q) _)
  · intro Q; rw [u0_line]
    exact (by norm_num [u0Line,cut1,endpoint1Value,upper,Line.eval] :
      u0Line.eval cut1≤endpoint1Value+upper).trans (add_le_add_right (endpoint1_floor Q) _)
theorem segment1 (p : ℝ) (a : cut1≤p) (b : p≤cut2) : Covers L u1Preset p upper := by
  apply covers_between a b
  · intro Q; rw [u1_line]
    exact (by norm_num [u1Line,cut1,endpoint1Value,upper,Line.eval] :
      u1Line.eval cut1≤endpoint1Value+upper).trans (add_le_add_right (endpoint1_floor Q) _)
  · intro Q; rw [u1_line]
    exact (by norm_num [u1Line,cut2,endpoint2Value,upper,Line.eval] :
      u1Line.eval cut2≤endpoint2Value+upper).trans (add_le_add_right (endpoint2_floor Q) _)
noncomputable def saved : Fin 2 → Preset := ![u0Preset,u1Preset]
theorem saved_upper (p : ℝ) (hp : p∈Set.Icc 0 duration) : ∃ i, Covers L (saved i) p upper := by
  have left0 : cut0≤p := by simpa [cut0] using hp.1
  by_cases right0 : p≤cut1
  · exact ⟨0,segment0 p left0 right0⟩
  have left1 := le_of_not_ge right0
  exact ⟨1,segment1 p left1 (by simpa [cut2,duration] using hp.2)⟩
noncomputable def dual0Price : ℝ := ((4454419594284651:ℝ)/9007199254740992)
def dual0DataPart0 : Table Int := (.fork (.fork (.leaf (8041303344949721179817564355333254)) (.leaf (-1762888436594344544743700990059970))) (.fork (.leaf (-930397157751470540826110356233745)) (.leaf (-503426869885180850691656850556791))))
def dual0DataPart1 : Table Int := (.fork (.fork (.leaf (722818636083176476252680647285403)) (.leaf (-1857332058379068018100351043843227))) (.fork (.leaf (1227529933807889296382934765949530)) (.leaf (-1557747104307734691977750038908221))))
def dual0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6591089982845151003526056971925855))) (.fork (.leaf (0)) (.leaf (3899707823076177566204185847791846))))
def dual0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1974707048577702375850503792470946))) (.fork (.leaf (0)) (.leaf (-320109882392146446189106502549368))))
def dual0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-673835953142678217086280183324981))) (.fork (.leaf (7933147182066032149011877697450366)) (.leaf (-1750442827653405147747877688748136))))
def dual0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-471789530268877178403869425982840))) (.fork (.leaf (-1314667236885284082817449235363638)) (.leaf (434323542352733353435745874287238))))
def dual0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5561422856571366689837477451180652))))
def dual0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4728819809821847375731472599444139))))
def dual0DataPart8 : Table Int := (.fork (.fork (.fork dual0DataPart0 dual0DataPart1) (.fork dual0DataPart2 dual0DataPart3)) (.fork (.fork dual0DataPart4 dual0DataPart5) (.fork dual0DataPart6 dual0DataPart7)))
def dual0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (847294686583692589094370005513867))) (.fork (.leaf (-270410257591772446604527883909226)) (.leaf (-2216762966640218913738792569955582))))
def dual0DataPart10 : Table Int := (.fork (.fork (.leaf (7589348146417996024310345444943707)) (.leaf (1649867898050646273302599393723868))) (.fork (.leaf (-283743580014612174521321744389816)) (.leaf (-2043600390773048501108876217276636))))
def dual0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2432062562266194277545425937503053))))
def dual0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7474638734190443217897451483107618))) (.fork (.leaf (0)) (.leaf (1503423717680077885136896488979246))))
def dual0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1149898773141570326667600740844102))) (.fork (.leaf (0)) (.leaf (-867999719579193453196104431989674))))
def dual0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (60342550756579152331351352223311))) (.fork (.leaf (8458741567113854844566089753081745)) (.leaf (-3500926470884276092271732844373585))))
def dual0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5264808074241453965170668569153))))
def dual0DataPart16 : Table Int := (.fork (.fork (.fork dual0DataPart9 dual0DataPart10) (.fork dual0DataPart11 dual0DataPart12)) (.fork (.fork dual0DataPart13 dual0DataPart14) (.fork (.leaf (0)) dual0DataPart15)))
def dual0DataTree : Table Int := (.fork dual0DataPart8 dual0DataPart16)
def dual0Data := dual0DataTree.get

def dual0Factor (i j : Nat) : Int := dual0Data (i*8+j)
noncomputable def dual0Value : ℝ := ((-65820442526820635429823441449739359047821627583909691955325120127645:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual0_floor (P : Preset) : dual0Value≤(L P).eval dual0Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 9007199254740992 4454419594284651
    5192296858534827628530496329220096 5192296858534827628530496329220096 (-71315794334285412844708598596132720783803472731658640280180665603785) 23069836448936516071825255029132244 overhead dual0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((4454419594284651:Int):ℝ)/((9007199254740992:Int):ℝ)=dual0Price := by norm_num [dual0Price]
  rw [price] at estimate
  exact (by norm_num [dual0Value,dual0Price,overhead] : dual0Value≤_).trans estimate

theorem exclude0 (P : Preset) : ¬ (Covers L P w0 lower ∧ Covers L P w1 lower) := by
  have price : (1-((4454419594284651:ℝ)/8239628450460695))*w0+((4454419594284651:ℝ)/8239628450460695)*w1=dual0Price := by norm_num [w0,w1,dual0Price]
  have gap : (1-((4454419594284651:ℝ)/8239628450460695))*cap0+((4454419594284651:ℝ)/8239628450460695)*cap1+lower<dual0Value := by norm_num [cap0,cap1,lower,dual0Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((4454419594284651:ℝ)/8239628450460695))
    (by rw [price]; exact dual0_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap0_value] using l v0Preset,by simpa only [cap1_value] using r v1Preset⟩
noncomputable def dual1Price : ℝ := ((6156500297230797:ℝ)/4503599627370496)
def dual1DataPart0 : Table Int := (.fork (.fork (.leaf (7404527888307358675676943394339636)) (.leaf (-2860217667554136856709896944581334))) (.fork (.leaf (-1714023116799127165555856082947782)) (.leaf (-1968888877413047798986258314206795))))
def dual1DataPart1 : Table Int := (.fork (.fork (.leaf (1547357560803572634605707086683503)) (.leaf (-3613812176435374577575897253205765))) (.fork (.leaf (4189739322841468235178664059920817)) (.leaf (-2121884912679782561816204356971202))))
def dual1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6855555182698596015975833472535941))) (.fork (.leaf (0)) (.leaf (5052254961166292796771692531852310))))
def dual1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2882666842379236360928934082303566))) (.fork (.leaf (0)) (.leaf (-1730703948603634806123683016363491))))
def dual1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2875755649345770631168343711780955))) (.fork (.leaf (7702732973937179306211832452010665)) (.leaf (-1521037365385696168301229306633538))))
def dual1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-822531990688290245991746179334047))) (.fork (.leaf (-2809833288638953803789717611644355)) (.leaf (3929872478886865811917547939092767))))
def dual1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3454497166325343293136908722745859))))
def dual1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4567705487281152538390206681496605))))
def dual1DataPart8 : Table Int := (.fork (.fork (.fork dual1DataPart0 dual1DataPart1) (.fork dual1DataPart2 dual1DataPart3)) (.fork (.fork dual1DataPart4 dual1DataPart5) (.fork dual1DataPart6 dual1DataPart7)))
def dual1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1407536896138598391010041649877616))) (.fork (.leaf (682265052094750343078021941160646)) (.leaf (-2631508764761679823290580709994402))))
def dual1DataPart10 : Table Int := (.fork (.fork (.leaf (6391618182927503758206761575429539)) (.leaf (2671554900924359006146159993639474))) (.fork (.leaf (825435209626603040105694637941748)) (.leaf (-989961517345057696300840141540820))))
def dual1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5166605210757486446900536293579904))))
def dual1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5259892565997240347441228933911206))) (.fork (.leaf (0)) (.leaf (2706226264011158569114146363790028))))
def dual1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2773789749074802583432944837477697))) (.fork (.leaf (0)) (.leaf (-941644297331005275985586235647056))))
def dual1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (251186418243409663623521553694712))) (.fork (.leaf (8675612698709549552097131641320703)) (.leaf (-2616851196814395771672446211695662))))
def dual1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7473478630302659116492756076740))))
def dual1DataPart16 : Table Int := (.fork (.fork (.fork dual1DataPart9 dual1DataPart10) (.fork dual1DataPart11 dual1DataPart12)) (.fork (.fork dual1DataPart13 dual1DataPart14) (.fork (.leaf (0)) dual1DataPart15)))
def dual1DataTree : Table Int := (.fork dual1DataPart8 dual1DataPart16)
def dual1Data := dual1DataTree.get

def dual1Factor (i j : Nat) : Int := dual1Data (i*8+j)
noncomputable def dual1Value : ℝ := ((-6805136879905142597351575766643728705493177013610691105210067996183:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
theorem dual1_floor (P : Preset) : dual1Value≤(L P).eval dual1Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 4503599627370496 6156500297230797
    10384593717069655257060992658440192 5192296858534827628530496329220096 (-42410914892938443349218744793969101139170959873982626940206030894841) 33642179702927311916573409935327587 overhead dual1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((6156500297230797:Int):ℝ)/((4503599627370496:Int):ℝ)=dual1Price := by norm_num [dual1Price]
  rw [price] at estimate
  exact (by norm_num [dual1Value,dual1Price,overhead] : dual1Value≤_).trans estimate

theorem exclude1 (P : Preset) : ¬ (Covers L P w1 lower ∧ Covers L P w2 lower) := by
  have price : (1-((4073372144000899:ℝ)/9773515651070319))*w1+((4073372144000899:ℝ)/9773515651070319)*w2=dual1Price := by norm_num [w1,w2,dual1Price]
  have gap : (1-((4073372144000899:ℝ)/9773515651070319))*cap1+((4073372144000899:ℝ)/9773515651070319)*cap2+lower<dual1Value := by norm_num [cap1,cap2,lower,dual1Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((4073372144000899:ℝ)/9773515651070319))
    (by rw [price]; exact dual1_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap1_value] using l v1Preset,by simpa only [cap2_value] using r v2Preset⟩
noncomputable def pts : Fin 3 → ℝ := ![w0,w1,w2]
theorem every_menu_lower (Q : Fin 2 → Preset) :
    ∃ p ∈ Set.Icc 0 duration, ∀ i, ¬ Covers L (Q i) p lower := by
  have ord : Monotone pts := by
    apply Fin.monotone_iff_le_succ.mpr; intro i; fin_cases i
    · change w0≤w1; norm_num [w0,w1]
    · change w1≤w2; norm_num [w1,w2]
  have adj (i : Fin 2) (P : Preset) : ¬ (Covers L P (pts i.castSucc) lower ∧ Covers L P (pts i.succ) lower) := by
    fin_cases i
    · exact exclude0 P
    · exact exclude1 P
  obtain ⟨i,fail⟩ := lower_certificate _ Q pts ord lower adj
  exact ⟨pts i,⟨(by change 0≤w0; norm_num [w0] : 0≤pts 0).trans (ord (Fin.zero_le i)),
    (ord (Fin.le_last i)).trans (by change w2≤duration; norm_num [w2,duration])⟩,fail⟩
noncomputable def model : Family Preset := by
  letI : Nonempty Preset := ⟨u0Preset⟩
  exact family M
theorem minimax : lower < Greedy.optimum model duration 2 ∧ Greedy.optimum model duration 2 ≤ upper := by
  apply MinimaxCertificate.optimum_bounds model (by norm_num [duration]) (by norm_num [lower]) (by norm_num [upper]) (by decide)
  · exact every_menu_lower
  · exact ⟨saved,saved_upper⟩

end SpectralMenus.DenseRay5100K2
