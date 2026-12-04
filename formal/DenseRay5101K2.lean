import SingleSiteRay

namespace SpectralMenus.DenseRay5101K2
open PackedBand PackedTrace PivotBox ArchiveModel
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
-- NPZ SHA-256 04b0363b0778c4466ee21cd104bc67e1b2d20a2bb1e70513482e06a6faf7acff
def base : Int := 288230376151711744
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (225193953288491744)) (.leaf (348509106606902208))) (.fork (.leaf (273310875137346560)) (.leaf (403069645975501888))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (393229247887496448)) (.leaf (441080570534336768))) (.fork (.leaf (502598337721997056)) (.leaf (440115125318888960))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-50024704936995640))) (.fork (.leaf (0)) (.leaf (6779757068663531))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-48505894789149840))) (.fork (.leaf (0)) (.leaf (10754948140597808))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (37931162477527096))) (.fork (.leaf (-48119508758081256)) (.leaf (-128868992666813792))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (21762673302358264))) (.fork (.leaf (-208083633605218240)) (.leaf (50032552776343184))))
def taskDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-50158425280781464))))
def taskDataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (137063063553096928))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128159420238042144))) (.fork (.leaf (-7770861627089720)) (.leaf (56409621822688656))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (19812260950679244)) (.leaf (112841294547053808))) (.fork (.leaf (39013192520573816)) (.leaf (-30382905645388412))))
def taskDataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-198427125196405056))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (173091816806573920))) (.fork (.leaf (0)) (.leaf (-220900211271356864))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2434836756986945))) (.fork (.leaf (0)) (.leaf (-11417813910956844))))
def taskDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-96615008153817104))) (.fork (.leaf (32765079983472112)) (.leaf (78338489855427072))))
def taskDataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-47275341813788784))))
def taskDataPart16 : Table Int := (.fork (.fork (.fork taskDataPart9 taskDataPart10) (.fork taskDataPart11 taskDataPart12)) (.fork (.fork taskDataPart13 taskDataPart14) (.fork (.leaf (0)) taskDataPart15)))
def taskDataTree : Table Int := (.fork taskDataPart8 taskDataPart16)
def taskData := taskDataTree.get

def task (i gap : Nat) : Int := taskData (i*8+gap)
def costDataPart0 : Table Int := (.fork (.fork (.leaf (331780544885867648)) (.leaf (241629099098083456))) (.fork (.leaf (440719358448826240)) (.leaf (415308648248561728))))
def costDataPart1 : Table Int := (.fork (.fork (.leaf (347882195555508864)) (.leaf (517282978157201984))) (.fork (.leaf (369933968355780288)) (.leaf (204792253757883008))))
def costDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (57577156513703560))) (.fork (.leaf (0)) (.leaf (125030386820695088))))
def costDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6058480608929392))) (.fork (.leaf (0)) (.leaf (-141273112544499152))))
def costDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-28252760771091460))) (.fork (.leaf (84437818001446576)) (.leaf (-58607264988824696))))
def costDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (218149844478588128))) (.fork (.leaf (-113799620566086048)) (.leaf (-163759216931239424))))
def costDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (109415432451147936))))
def costDataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (93626401559805968))))
def costDataPart8 : Table Int := (.fork (.fork (.fork costDataPart0 costDataPart1) (.fork costDataPart2 costDataPart3)) (.fork (.fork costDataPart4 costDataPart5) (.fork costDataPart6 costDataPart7)))
def costDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-31383133711994192))) (.fork (.leaf (-245077405945074880)) (.leaf (-156042628303750688))))
def costDataPart10 : Table Int := (.fork (.fork (.leaf (-95044219645695488)) (.leaf (-19129806143392852))) (.fork (.leaf (246990414930368544)) (.leaf (-73135083362732432))))
def costDataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-16402860310721754))))
def costDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (40395459146799776))) (.fork (.leaf (0)) (.leaf (-90736029971218832))))
def costDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-31485145797956672))) (.fork (.leaf (0)) (.leaf (30957200898828808))))
def costDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (65971218532027208))) (.fork (.leaf (93455379377338128)) (.leaf (81022174402555504))))
def costDataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-77506481958080912))))
def costDataPart16 : Table Int := (.fork (.fork (.fork costDataPart9 costDataPart10) (.fork costDataPart11 costDataPart12)) (.fork (.fork costDataPart13 costDataPart14) (.fork (.leaf (0)) costDataPart15)))
def costDataTree : Table Int := (.fork costDataPart8 costDataPart16)
def costData := costDataTree.get

def cost (i gap : Nat) : Int := costData (i*8+gap)
noncomputable def overhead : ℝ := ((6666013372785121:ℝ)/18014398509481984)
noncomputable def M := SingleSiteRay.data 8 7 task cost base overhead
abbrev Preset := ArchiveModel.Preset 8 1
noncomputable abbrev L := @effective 8 1 Unit M
noncomputable def upper : ℝ := ((5404751263652737:ℝ)/72057594037927936)
noncomputable def lower : ℝ := ((2702015343856179:ℝ)/36028797018963968)
noncomputable def duration : ℝ := ((2:ℝ)/1)
noncomputable def cut0 : ℝ := ((0:ℝ)/1)
noncomputable def cut1 : ℝ := ((8447241:ℝ)/33554432)
noncomputable def cut2 : ℝ := ((2:ℝ)/1)
noncomputable def w0 : ℝ := ((0:ℝ)/1)
noncomputable def w1 : ℝ := ((4534877269387309:ℝ)/18014398509481984)
noncomputable def w2 : ℝ := ((9005299905231041:ℝ)/4503599627370496)
def u0DataPart0 : Table Int := (.fork (.fork (.leaf (7394367974100859)) (.leaf (-29061460191263996))) (.fork (.leaf (1327862132638744)) (.leaf (-113749568156778160))))
def u0DataPart1 : Table Int := (.fork (.fork (.leaf (192731774793797760)) (.leaf (-48041518698681952))) (.fork (.leaf (-163825805397644384)) (.leaf (54261939409182016))))
def u0DataTree : Table Int := (.fork u0DataPart0 u0DataPart1)
def u0Data := u0DataTree.get

def u0 (i _ : Nat) : Int := u0Data i
noncomputable def u0Line : Line := ⟨((-1947926083969541012201878925146796000521898999608929:ℝ)/748288838313422092409170913983559940308142871543808),((3392454456412622531445364904497377495200117829607805:ℝ)/1496577676626844184818341827967119880616285743087616)⟩
theorem u0_ray : ∃ P : Preset, P.val*basis 8 1 u0 1=basis 8 1 u0 1 ∧ L P=u0Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u0
    (g:=(83076749736557219662055441709420649)) (ta:=(62333634687025312390460125604697472016700767987485728)) (tc:=(45418619707219349233680743491179524482285717635908416)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u0Line,base,overhead]
noncomputable def u0Preset := Classical.choose u0_ray
theorem u0_line : L u0Preset=u0Line := (Classical.choose_spec u0_ray).2
theorem u0_span : u0Preset.val*basis 8 1 u0 1=basis 8 1 u0 1 := (Classical.choose_spec u0_ray).1

def basisScale0 : Int := 288230376151711744
theorem archived_span0 : u0Preset.val*basis 8 1 u0 basisScale0=basis 8 1 u0 basisScale0 := RayTrace.fix_scaled u0_span _
def u1DataPart0 : Table Int := (.fork (.fork (.leaf (-5639161551787781)) (.leaf (-60315800310147016))) (.fork (.leaf (251266562172834176)) (.leaf (-193607320318155616))))
def u1DataPart1 : Table Int := (.fork (.fork (.leaf (208647866698401536)) (.leaf (-217502363775730944))) (.fork (.leaf (-194636132564285248)) (.leaf (-315109645463020288))))
def u1DataTree : Table Int := (.fork u1DataPart0 u1DataPart1)
def u1Data := u1DataTree.get

def u1 (i _ : Nat) : Int := u1Data i
noncomputable def u1Line : Line := ⟨((-503014314746184666980526403932399408108291333036623:ℝ)/230242719481053065411965822722105411351739300315136),((3619221197884965730377096690637139487836972039528873:ℝ)/5986310706507379700711111390774740695145221808193536)⟩
theorem u1_ray : ∃ P : Preset, P.val*basis 8 1 u1 1=basis 8 1 u1 1 ∧ L P=u1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u1
    (g:=(332306998946229043041040240356861529)) (ta:=(209253954934412821463898984035878153773049194543235168)) (tc:=(22464932784628989074737545778028510864342188336301824)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u1Line,base,overhead]
noncomputable def u1Preset := Classical.choose u1_ray
theorem u1_line : L u1Preset=u1Line := (Classical.choose_spec u1_ray).2
theorem u1_span : u1Preset.val*basis 8 1 u1 1=basis 8 1 u1 1 := (Classical.choose_spec u1_ray).1

def basisScale1 : Int := 576460752303423488
theorem archived_span1 : u1Preset.val*basis 8 1 u1 basisScale1=basis 8 1 u1 basisScale1 := RayTrace.fix_scaled u1_span _
def v0DataPart0 : Table Int := (.fork (.fork (.leaf (9901406248597821)) (.leaf (-3990578253793988))) (.fork (.leaf (261086928069393541)) (.leaf (426584733164764601))))
def v0DataPart1 : Table Int := (.fork (.fork (.leaf (-722287317032455394)) (.leaf (69950259630377739))) (.fork (.leaf (563362416329881174)) (.leaf (-484772003466689490))))
def v0DataTree : Table Int := (.fork v0DataPart0 v0DataPart1)
def v0Data := v0DataTree.get

def v0 (i _ : Nat) : Int := v0Data i
noncomputable def v0Line : Line := ⟨((-513037370875996025923929599488852798215092456704667919:ℝ)/191561942608236107297268182828917941092555190540697600),((141169242971787655222944519349879306415440455575874039:ℝ)/47890485652059026824317045707229485273138797635174400)⟩
theorem v0_ray : ∃ P : Preset, P.val*basis 8 1 v0 1=basis 8 1 v0 1 ∧ L P=v0Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v0
    (g:=(1329227995784915872920979465688625800)) (ta:=(1026074741751992051847859198977705596430184913409335838)) (tc:=(987583518248179423254516942756132257880561769779443512)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v0Line,base,overhead]
noncomputable def v0Preset := Classical.choose v0_ray
theorem v0_line : L v0Preset=v0Line := (Classical.choose_spec v0_ray).2
theorem v0_span : v0Preset.val*basis 8 1 v0 1=basis 8 1 v0 1 := (Classical.choose_spec v0_ray).1

noncomputable def cap0 : ℝ := ((-513037370875996025923929599488852798215092456704667919:ℝ)/191561942608236107297268182828917941092555190540697600)
theorem cap0_value : (L v0Preset).eval w0=cap0 := by
  rw [v0_line]; norm_num [v0Line,w0,cap0,Line.eval]
def v1DataPart0 : Table Int := (.fork (.fork (.leaf (96763841099124318)) (.leaf (334452169933979002))) (.fork (.leaf (-400028821987747729)) (.leaf (220398808795292357))))
def v1DataPart1 : Table Int := (.fork (.fork (.leaf (-396864717177884680)) (.leaf (518571147421051037))) (.fork (.leaf (571324129276026919)) (.leaf (496567123515587732))))
def v1DataTree : Table Int := (.fork v1DataPart0 v1DataPart1)
def v1Data := v1DataTree.get

def v1 (i _ : Nat) : Int := v1Data i
noncomputable def v1Line : Line := ⟨((-452973042786386635229443548209799215512861276764335109:ℝ)/191561942608236107440893611102488318483352563937705984),((3056945387565075922574258773135278566685389494529155:ℝ)/2993155353253689178763962673476379976302383811526656)⟩
theorem v1_ray : ∃ P : Preset, P.val*basis 8 1 v1 1=basis 8 1 v1 1 ∧ L P=v1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v1
    (g:=(1329227995784915873917581074382168172)) (ta:=(905946085572773270458887096419598431025722553528670218)) (tc:=(249518584082207899454172156504168379038053083437830848)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v1Line,base,overhead]
noncomputable def v1Preset := Classical.choose v1_ray
theorem v1_line : L v1Preset=v1Line := (Classical.choose_spec v1_ray).2
theorem v1_span : v1Preset.val*basis 8 1 v1 1=basis 8 1 v1 1 := (Classical.choose_spec v1_ray).1

noncomputable def cap1 : ℝ := ((-113637704517025921451677105806012195122675801768542509574953427727609:ℝ)/53919893334301279630457589773141923077031957794009657019170767765504)
theorem cap1_value : (L v1Preset).eval w1=cap1 := by
  rw [v1_line]; norm_num [v1Line,w1,cap1,Line.eval]
def v2DataPart0 : Table Int := (.fork (.fork (.leaf (-40641156770779709)) (.leaf (-21512419791123736))) (.fork (.leaf (-507409556813047071)) (.leaf (427813008362197641))))
def v2DataPart1 : Table Int := (.fork (.fork (.leaf (-458781725606362713)) (.leaf (376445825972027488))) (.fork (.leaf (306947087853452359)) (.leaf (663488080603580791))))
def v2DataTree : Table Int := (.fork v2DataPart0 v2DataPart1)
def v2Data := v2DataTree.get

def v2 (i _ : Nat) : Int := v2Data i
noncomputable def v2Line : Line := ⟨((-397176553156062708699559889473733330057983756629743887:ℝ)/191561942608236107223879031910448031512314346238640128),((48982714713157129978940738471191992652353826610842993:ℝ)/95780971304118053611939515955224015756157173119320064)⟩
theorem v2_ray : ∃ P : Preset, P.val*basis 8 1 v2 1=basis 8 1 v2 1 ∧ L P=v2Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v2
    (g:=(1329227995784915872411739933767527374)) (ta:=(794353106312125417399119778947466660115967513259487774)) (tc:=(54160433326506701441037302317655818881422666644935908)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v2Line,base,overhead]
noncomputable def v2Preset := Classical.choose v2_ray
theorem v2_line : L v2Preset=v2Line := (Classical.choose_spec v2_ray).2
theorem v2_span : v2Preset.val*basis 8 1 v2 1=basis 8 1 v2 1 := (Classical.choose_spec v2_ray).1

noncomputable def cap2 : ℝ := ((-453258052232617985723557870687489852352406637312064690960700429133263:ℝ)/431359146674410236554987329193516568964218244755137474736031734431744)
theorem cap2_value : (L v2Preset).eval w2=cap2 := by
  rw [v2_line]; norm_num [v2Line,w2,cap2,Line.eval]
def endpoint0DataPart0 : Table Int := (.fork (.fork (.leaf (7151211491546607629710691597355350)) (.leaf (654310958159421074015259834273263))) (.fork (.leaf (629391456107841245721406901010772)) (.leaf (656059987691491401573865293339147))))
def endpoint0DataPart1 : Table Int := (.fork (.fork (.leaf (-259139548394545059467536468022913)) (.leaf (-2263998811125546103016457346352415))) (.fork (.leaf (-428559266969326622668457025918972)) (.leaf (618349958054785650377276920971915))))
def endpoint0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5307725508215178655319232651767332))) (.fork (.leaf (0)) (.leaf (646234668013719228250447045424453))))
def endpoint0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2254956041204844415061245327039311))) (.fork (.leaf (0)) (.leaf (199595249306379847560257940725037))))
def endpoint0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-583909391151267172574941756090968))) (.fork (.leaf (6798574920741587298583216962331905)) (.leaf (-223361671861445047402951943941801))))
def endpoint0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1524215810054232522445833244926815))) (.fork (.leaf (-568728300076268883575277651130281)) (.leaf (3028816907771394738208298557234398))))
def endpoint0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3883935247519313643472367391308753))))
def endpoint0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3417745804921605965377639589570758))))
def endpoint0DataPart8 : Table Int := (.fork (.fork (.fork endpoint0DataPart0 endpoint0DataPart1) (.fork endpoint0DataPart2 endpoint0DataPart3)) (.fork (.fork endpoint0DataPart4 endpoint0DataPart5) (.fork endpoint0DataPart6 endpoint0DataPart7)))
def endpoint0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (66818164039304567506101514084593))) (.fork (.leaf (149672290966182827203373119483862)) (.leaf (3150018209527746654953038043551795))))
def endpoint0DataPart10 : Table Int := (.fork (.fork (.leaf (5946032758688204844678186819982088)) (.leaf (664369166590566769884766740854273))) (.fork (.leaf (3254653428309950935605642444491712)) (.leaf (-2129168583514689367541735981596385))))
def endpoint0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1676400664165466474121907899260097))))
def endpoint0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4081504512981769480772256541713602))) (.fork (.leaf (0)) (.leaf (-886240596739372397175649241358234))))
def endpoint0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3264953131255958382511691953407922))) (.fork (.leaf (0)) (.leaf (-2405455271266848805426469532291175))))
def endpoint0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1145781769958657594044949057387258))) (.fork (.leaf (3754013367378424568284262072166476)) (.leaf (2107425465824361382462556247438155))))
def endpoint0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2653586056990636751620198372))))
def endpoint0DataPart16 : Table Int := (.fork (.fork (.fork endpoint0DataPart9 endpoint0DataPart10) (.fork endpoint0DataPart11 endpoint0DataPart12)) (.fork (.fork endpoint0DataPart13 endpoint0DataPart14) (.fork (.leaf (0)) endpoint0DataPart15)))
def endpoint0DataTree : Table Int := (.fork endpoint0DataPart8 endpoint0DataPart16)
def endpoint0Data := endpoint0DataTree.get

def endpoint0Factor (i j : Nat) : Int := endpoint0Data (i*8+j)
noncomputable def endpoint0Value : ℝ := ((-36101795504754914012807837014603110470904319036332430468817167969481:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
theorem endpoint0_floor (P : Preset) : endpoint0Value≤(L P).eval cut0 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 0
    93536104789177786765035829293842113257979682750464 5192296858534827628530496329220096 (-72203591009509828025615674029206195428657796289670861033148454268193) 25513150841782993999904485881670769 overhead endpoint0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((0:Int):ℝ)/((1:Int):ℝ)=cut0 := by norm_num [cut0]
  rw [price] at estimate
  exact (by norm_num [endpoint0Value,cut0,overhead] : endpoint0Value≤_).trans estimate

def endpoint1DataPart0 : Table Int := (.fork (.fork (.leaf (6788140925429048988901536218867624)) (.leaf (889037593802461684125521288806826))) (.fork (.leaf (955962548206459219638780204679869)) (.leaf (1070702647688981325655379888107355))))
def endpoint1DataPart1 : Table Int := (.fork (.fork (.leaf (-602700029519249601460382135174881)) (.leaf (-2244962733342029481915397790643072))) (.fork (.leaf (-127292599679939332500023141722956)) (.leaf (382559776939815842821793769893532))))
def endpoint1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4260425734073779067399319660578374))) (.fork (.leaf (0)) (.leaf (169092883032348274314249984867373))))
def endpoint1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1868682842868601511949837301460292))) (.fork (.leaf (0)) (.leaf (-993012753606374199514156669950578))))
def endpoint1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-775483663761891374043962487164450))) (.fork (.leaf (6524753484235471008874472067295135)) (.leaf (621385618352359622803149578278146))))
def endpoint1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2027024929417220926204215343434649))) (.fork (.leaf (727355506597448062486674597926839)) (.leaf (2549119401370672780558471828268120))))
def endpoint1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2344260449928741015639513117196984))))
def endpoint1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1040450251001917967936800175162694))))
def endpoint1DataPart8 : Table Int := (.fork (.fork (.fork endpoint1DataPart0 endpoint1DataPart1) (.fork endpoint1DataPart2 endpoint1DataPart3)) (.fork (.fork endpoint1DataPart4 endpoint1DataPart5) (.fork endpoint1DataPart6 endpoint1DataPart7)))
def endpoint1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4022913739433061721998564005723))) (.fork (.leaf (-810647225853072658756184661867810)) (.leaf (3414484331913807210454853509801835))))
def endpoint1DataPart10 : Table Int := (.fork (.fork (.leaf (5511569298172974324611429068043047)) (.leaf (603580408699339038420765903642164))) (.fork (.leaf (3031245570659422256213141975168990)) (.leaf (-1884238541741824128515778187988046))))
def endpoint1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2393627850395707926957423136131977))))
def endpoint1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4150624486832310344719817755038577))) (.fork (.leaf (0)) (.leaf (-3272046679269635889408423292266749))))
def endpoint1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3588675685646907633337021472140720))) (.fork (.leaf (0)) (.leaf (-2638769059805163017821250403262672))))
def endpoint1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-145330378745518700199682350795105))) (.fork (.leaf (3360989309991587142502600047381349)) (.leaf (-126876264594149504037762682927110))))
def endpoint1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (367055905124640612330139023985))))
def endpoint1DataPart16 : Table Int := (.fork (.fork (.fork endpoint1DataPart9 endpoint1DataPart10) (.fork endpoint1DataPart11 endpoint1DataPart12)) (.fork (.fork endpoint1DataPart13 endpoint1DataPart14) (.fork (.leaf (0)) endpoint1DataPart15)))
def endpoint1DataTree : Table Int := (.fork endpoint1DataPart8 endpoint1DataPart16)
def endpoint1Data := endpoint1DataTree.get

def endpoint1Factor (i j : Nat) : Int := endpoint1Data (i*8+j)
noncomputable def endpoint1Value : ℝ := ((-28409272753796904980025589611354624834579695225578874398109381080459:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
theorem endpoint1_floor (P : Preset) : endpoint1Value≤(L P).eval cut1 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 33554432 8447241
    2787593149816327892691964784081045188247552 5192296858534827628530496329220096 (-59330029628513676663047803296854742973861695092987902593269430545174) 17599290978159487548471081123741696 overhead endpoint1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((8447241:Int):ℝ)/((33554432:Int):ℝ)=cut1 := by norm_num [cut1]
  rw [price] at estimate
  exact (by norm_num [endpoint1Value,cut1,overhead] : endpoint1Value≤_).trans estimate

def endpoint2DataPart0 : Table Int := (.fork (.fork (.leaf (9448726430768912253629874438877828)) (.leaf (1635162373098208145398362130573199))) (.fork (.leaf (2148107551617789745945368479240692)) (.leaf (2662814996082324118117240300394645))))
def endpoint2DataPart1 : Table Int := (.fork (.fork (.leaf (-2077877271293414940711175068780593)) (.leaf (-913717481260833378978281043484453))) (.fork (.leaf (1525939656310800283211384775795466)) (.leaf (-1066530773701777383086121888509416))))
def endpoint2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7212868119340225394760557483963843))) (.fork (.leaf (0)) (.leaf (-143525173161614811919802209517715))))
def endpoint2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-70039910288751854590650713366936))) (.fork (.leaf (0)) (.leaf (366444707242345892205697894115850))))
def endpoint2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1545471046975731951237342390912336))) (.fork (.leaf (8812834248301347390764312709961970)) (.leaf (3275411354305074057639377012125259))))
def endpoint2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2889362338698884108323532899719070))) (.fork (.leaf (4542805538566823614904274301522117)) (.leaf (836682350713039659985288421354752))))
def endpoint2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6714015575175782830696514557173600))))
def endpoint2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4329090194831575306633993250090123))))
def endpoint2DataPart8 : Table Int := (.fork (.fork (.fork endpoint2DataPart0 endpoint2DataPart1) (.fork endpoint2DataPart2 endpoint2DataPart3)) (.fork (.fork endpoint2DataPart4 endpoint2DataPart5) (.fork endpoint2DataPart6 endpoint2DataPart7)))
def endpoint2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-266411199282824581930083047711518))) (.fork (.leaf (-4782966939049496519254899736766222)) (.leaf (2473383540703940895288684986317449))))
def endpoint2DataPart10 : Table Int := (.fork (.fork (.leaf (8500333031928160095404164815826883)) (.leaf (443727676460208554215013404095945))) (.fork (.leaf (158264554282141470696386319156873)) (.leaf (291568892220566912526595048138000))))
def endpoint2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3994168847641348801338861208359601))))
def endpoint2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8892656857032429691907050740965381))) (.fork (.leaf (0)) (.leaf (-2469889921797271761324081039485222))))
def endpoint2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1928860731853960264609524051788730))) (.fork (.leaf (0)) (.leaf (-1810497115612271821742206256670763))))
def endpoint2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3914479251162723833037948425125661))) (.fork (.leaf (6890423002877189617166272064525327)) (.leaf (-4303628078704701342218072808315280))))
def endpoint2DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (12227548769390543585690294455335))))
def endpoint2DataPart16 : Table Int := (.fork (.fork (.fork endpoint2DataPart9 endpoint2DataPart10) (.fork endpoint2DataPart11 endpoint2DataPart12)) (.fork (.fork endpoint2DataPart13 endpoint2DataPart14) (.fork (.leaf (0)) endpoint2DataPart15)))
def endpoint2DataTree : Table Int := (.fork endpoint2DataPart8 endpoint2DataPart16)
def endpoint2Data := endpoint2DataTree.get

def endpoint2Factor (i j : Nat) : Int := endpoint2Data (i*8+j)
noncomputable def endpoint2Value : ℝ := ((-14161431568835046693303657732643164274955741293395711520108488927451:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
theorem endpoint2_floor (P : Preset) : endpoint2Value≤(L P).eval cut2 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 2
    93536104789177786765035829293842113257979682750464 5192296858534827628530496329220096 (-48275276749282558269464195889433906734350211479456618767074222384964) 23081655404378442933223713476946546 overhead endpoint2Factor (by decide) (by decide) (by decide) (by decide)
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
noncomputable def dual0Price : ℝ := ((2998827659914223:ℝ)/18014398509481984)
def dual0DataPart0 : Table Int := (.fork (.fork (.leaf (6765435447143855503690530729932896)) (.leaf (824135958901825278841373469543868))) (.fork (.leaf (859615929507856380680964392108572)) (.leaf (945291691104447441503294769226006))))
def dual0DataPart1 : Table Int := (.fork (.fork (.leaf (-492662535093479834615918195503382)) (.leaf (-2300124608739180171854513198819280))) (.fork (.leaf (-237906728227548297521815693967133)) (.leaf (475226340599664307446745012988871))))
def dual0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4107730170836995234705067497660713))) (.fork (.leaf (0)) (.leaf (-191098567317068496515683757522819))))
def dual0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2383852788536448635573172422910904))) (.fork (.leaf (0)) (.leaf (-311224431732499331769151558304455))))
def dual0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-722763898761200435693138199901388))) (.fork (.leaf (6480076757734531318555563053752360)) (.leaf (334028525635695886060826228244267))))
def dual0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1906094669306043511033670747683586))) (.fork (.leaf (302400388040240004061211185676622)) (.leaf (2755214634375407675000472659172548))))
def dual0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (798553427187403345858964921549218))))
def dual0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1673387161346218082471145863625268))))
def dual0DataPart8 : Table Int := (.fork (.fork (.fork dual0DataPart0 dual0DataPart1) (.fork dual0DataPart2 dual0DataPart3)) (.fork (.fork dual0DataPart4 dual0DataPart5) (.fork dual0DataPart6 dual0DataPart7)))
def dual0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (26175581993246673817210055831645))) (.fork (.leaf (-486187068555908855264928715928974)) (.leaf (3423469852285153514958764242229228))))
def dual0DataPart10 : Table Int := (.fork (.fork (.leaf (5482859575959888774076526758930780)) (.leaf (638025212819662952674789567880202))) (.fork (.leaf (3205293343620220745151406098268091)) (.leaf (-2029667258858264904895535075439454))))
def dual0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2895360937204472602136226684215050))))
def dual0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3622969026007263097540878827227155))) (.fork (.leaf (0)) (.leaf (-2861953273855864531210100421793605))))
def dual0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3841516262490762938579675125832449))) (.fork (.leaf (0)) (.leaf (-2941308990218612655367276866172696))))
def dual0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-571699663106170326230263847189294))) (.fork (.leaf (3161632434482761335833583679951877)) (.leaf (815986283847858501746754968241467))))
def dual0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (25009341729880083292778048897727))))
def dual0DataPart16 : Table Int := (.fork (.fork (.fork dual0DataPart9 dual0DataPart10) (.fork dual0DataPart11 dual0DataPart12)) (.fork (.fork dual0DataPart13 dual0DataPart14) (.fork (.leaf (0)) dual0DataPart15)))
def dual0DataTree : Table Int := (.fork dual0DataPart8 dual0DataPart16)
def dual0Data := dual0DataTree.get

def dual0Factor (i j : Nat) : Int := dual0Data (i*8+j)
noncomputable def dual0Value : ℝ := ((-15002017352539925132644149840749043913919174753116428823176633119675:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
theorem dual0_floor (P : Preset) : dual0Value≤(L P).eval dual0Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 18014398509481984 2998827659914223
    5192296858534827628530496329220096 5192296858534827628530496329220096 (-61668792353228229906117758218568466082817424907790671844855433272766) 18155554447539829343956400029675822 overhead dual0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((2998827659914223:Int):ℝ)/((18014398509481984:Int):ℝ)=dual0Price := by norm_num [dual0Price]
  rw [price] at estimate
  exact (by norm_num [dual0Value,dual0Price,overhead] : dual0Value≤_).trans estimate

theorem exclude0 (P : Preset) : ¬ (Covers L P w0 lower ∧ Covers L P w1 lower) := by
  have price : (1-((2998827659914223:ℝ)/4534877269387309))*w0+((2998827659914223:ℝ)/4534877269387309)*w1=dual0Price := by norm_num [w0,w1,dual0Price]
  have gap : (1-((2998827659914223:ℝ)/4534877269387309))*cap0+((2998827659914223:ℝ)/4534877269387309)*cap1+lower<dual0Value := by norm_num [cap0,cap1,lower,dual0Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((2998827659914223:ℝ)/4534877269387309))
    (by rw [price]; exact dual0_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap0_value] using l v0Preset,by simpa only [cap1_value] using r v1Preset⟩
noncomputable def dual1Price : ℝ := ((7278966178190429:ℝ)/9007199254740992)
def dual1DataPart0 : Table Int := (.fork (.fork (.leaf (7602955754149593054349448469830379)) (.leaf (1187869842643529829372251624450619))) (.fork (.leaf (1431481515619728195885402720755956)) (.leaf (1704894637307938855405656707562592))))
def dual1DataPart1 : Table Int := (.fork (.fork (.leaf (-1188678409293895810093036804837031)) (.leaf (-1727864540922329912062927358229612))) (.fork (.leaf (526044185154719745778627719302002)) (.leaf (-188965243939287544146463506170368))))
def dual1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5569849881889349591648662037240817))) (.fork (.leaf (0)) (.leaf (754009771741529475326617474463166))))
def dual1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-586919101619834859208615614192495))) (.fork (.leaf (0)) (.leaf (-1124509726802739294446096242240572))))
def dual1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1050317155452581524273414042519062))) (.fork (.leaf (7300999284221358604658895534496359)) (.leaf (1891549189317576925578936344684340))))
def dual1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2414357645320627272254475321182889))) (.fork (.leaf (2558733987226394294162328691072209)) (.leaf (1613597215485927991671078037459526))))
def dual1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4667877976990127166077729787429034))))
def dual1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2867919112698409479501620670472993))))
def dual1DataPart8 : Table Int := (.fork (.fork (.fork dual1DataPart0 dual1DataPart1) (.fork dual1DataPart2 dual1DataPart3)) (.fork (.fork dual1DataPart4 dual1DataPart5) (.fork dual1DataPart6 dual1DataPart7)))
def dual1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-114361870635043571156117809462417))) (.fork (.leaf (-2486991043721773958115560970704645)) (.leaf (2989130702872846998465077255133608))))
def dual1DataPart10 : Table Int := (.fork (.fork (.leaf (6472381501524933020622980677421465)) (.leaf (454412694745635784539684922718267))) (.fork (.leaf (1774712799058564032637254498900104)) (.leaf (-922045146168622534618826168847174))))
def dual1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2711286865725928565631795851369892))))
def dual1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6279613855689105912973505557303001))) (.fork (.leaf (0)) (.leaf (-2668821625396790544634387481217740))))
def dual1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2430132224980649106199507738058585))) (.fork (.leaf (0)) (.leaf (-1533862129991420230915725220854747))))
def dual1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1683612872067770388094211348736362))) (.fork (.leaf (4976760612556116992761869923072264)) (.leaf (-2828683563578441130697963107906781))))
def dual1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1629044687319498647216744699950))))
def dual1DataPart16 : Table Int := (.fork (.fork (.fork dual1DataPart9 dual1DataPart10) (.fork dual1DataPart11 dual1DataPart12)) (.fork (.fork dual1DataPart13 dual1DataPart14) (.fork (.leaf (0)) dual1DataPart15)))
def dual1DataTree : Table Int := (.fork dual1DataPart8 dual1DataPart16)
def dual1Data := dual1DataTree.get

def dual1Factor (i j : Nat) : Int := dual1Data (i*8+j)
noncomputable def dual1Value : ℝ := ((-45727658579933999751059404022443577081005136444813669542334965162727:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual1_floor (P : Preset) : dual1Value≤(L P).eval dual1Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 9007199254740992 7278966178190429
    10384593717069655257060992658440192 5192296858534827628530496329220096 (-53789706489873888602074343413844064621104858211765859514812260160059) 18999587952911994637955958495187116 overhead dual1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((7278966178190429:Int):ℝ)/((9007199254740992:Int):ℝ)=dual1Price := by norm_num [dual1Price]
  rw [price] at estimate
  exact (by norm_num [dual1Value,dual1Price,overhead] : dual1Value≤_).trans estimate

theorem exclude1 (P : Preset) : ¬ (Covers L P w1 lower ∧ Covers L P w2 lower) := by
  have price : (1-((10023055086993549:ℝ)/31486322351536855))*w1+((10023055086993549:ℝ)/31486322351536855)*w2=dual1Price := by norm_num [w1,w2,dual1Price]
  have gap : (1-((10023055086993549:ℝ)/31486322351536855))*cap1+((10023055086993549:ℝ)/31486322351536855)*cap2+lower<dual1Value := by norm_num [cap1,cap2,lower,dual1Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((10023055086993549:ℝ)/31486322351536855))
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

end SpectralMenus.DenseRay5101K2
