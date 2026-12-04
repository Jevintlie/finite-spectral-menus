import SingleSiteRay

namespace SpectralMenus.DenseRay5401K2
open PackedBand PackedTrace PivotBox ArchiveModel
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
-- NPZ SHA-256 565e4285878104978d09b56f0729f12bbca7767c9fc3128081d9475c4285c738
def base : Int := 576460752303423488
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (308333813867812032)) (.leaf (456022605044890176))) (.fork (.leaf (809726745349638656)) (.leaf (340460400681733184))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (788316908204041984)) (.leaf (374243305316859136))) (.fork (.leaf (773336298188518400)) (.leaf (298267397766725312))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-171956337977446400))) (.fork (.leaf (0)) (.leaf (-108875463933898272))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (249055586667175904))) (.fork (.leaf (0)) (.leaf (236414166587255808))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (334909470984194304))) (.fork (.leaf (-271959546837790688)) (.leaf (45379846607444792))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-64085233003076792))) (.fork (.leaf (78748053086519472)) (.leaf (93014781043588928))))
def taskDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (74190255252598656))))
def taskDataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (84666796933860560))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-255908690411883008))) (.fork (.leaf (18263355160207140)) (.leaf (53567683549730784))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (-216622160106510048)) (.leaf (263832015282471520))) (.fork (.leaf (-556673055812067776)) (.leaf (92908443187399264))))
def taskDataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (76158737883992976))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-76433605559267872))) (.fork (.leaf (0)) (.leaf (-244973381619617920))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (215890211294429184))) (.fork (.leaf (0)) (.leaf (244777335139058176))))
def taskDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (178047613561472832))) (.fork (.leaf (263246051758895456)) (.leaf (-78230247710544880))))
def taskDataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (123489302605792784))))
def taskDataPart16 : Table Int := (.fork (.fork (.fork taskDataPart9 taskDataPart10) (.fork taskDataPart11 taskDataPart12)) (.fork (.fork taskDataPart13 taskDataPart14) (.fork (.leaf (0)) taskDataPart15)))
def taskDataTree : Table Int := (.fork taskDataPart8 taskDataPart16)
def taskData := taskDataTree.get

def task (i gap : Nat) : Int := taskData (i*8+gap)
def costDataPart0 : Table Int := (.fork (.fork (.leaf (308675630572654912)) (.leaf (749680370111391360))) (.fork (.leaf (525150161126630848)) (.leaf (493088501871157248))))
def costDataPart1 : Table Int := (.fork (.fork (.leaf (202340098611356416)) (.leaf (596654387942875776))) (.fork (.leaf (399874785039401792)) (.leaf (410463974618457216))))
def costDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5718610511256630))) (.fork (.leaf (0)) (.leaf (-20035021848673200))))
def costDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (78339913869417616))) (.fork (.leaf (0)) (.leaf (-108796026924294064))))
def costDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (218962739498007200))) (.fork (.leaf (5630379513473184)) (.leaf (11476247069218330))))
def costDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-37176186916284008))) (.fork (.leaf (-22495850304386628)) (.leaf (83264859685096464))))
def costDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (48066001122817352))))
def costDataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-7561538535714009))))
def costDataPart8 : Table Int := (.fork (.fork (.fork costDataPart0 costDataPart1) (.fork costDataPart2 costDataPart3)) (.fork (.fork costDataPart4 costDataPart5) (.fork costDataPart6 costDataPart7)))
def costDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-433598819301095360))) (.fork (.leaf (-100342724048234192)) (.leaf (17272384418939396))))
def costDataPart10 : Table Int := (.fork (.fork (.leaf (-51484899080803296)) (.leaf (196709148465514944))) (.fork (.leaf (-157815079960830240)) (.leaf (149010065554938208))))
def costDataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-135100279167632112))))
def costDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-98271506216322576))) (.fork (.leaf (0)) (.leaf (158795755194754464))))
def costDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4256075067552393))) (.fork (.leaf (0)) (.leaf (98550050365000000))))
def costDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (107664197595698432))) (.fork (.leaf (-18418343280701336)) (.leaf (226493608264166912))))
def costDataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (154439779399110944))))
def costDataPart16 : Table Int := (.fork (.fork (.fork costDataPart9 costDataPart10) (.fork costDataPart11 costDataPart12)) (.fork (.fork costDataPart13 costDataPart14) (.fork (.leaf (0)) costDataPart15)))
def costDataTree : Table Int := (.fork costDataPart8 costDataPart16)
def costData := costDataTree.get

def cost (i gap : Nat) : Int := costData (i*8+gap)
noncomputable def overhead : ℝ := ((3984314313240707:ℝ)/18014398509481984)
noncomputable def M := SingleSiteRay.data 8 7 task cost base overhead
abbrev Preset := ArchiveModel.Preset 8 1
noncomputable abbrev L := @effective 8 1 Unit M
noncomputable def upper : ℝ := ((7553187512515969:ℝ)/144115188075855872)
noncomputable def lower : ℝ := ((3775873180317605:ℝ)/72057594037927936)
noncomputable def duration : ℝ := ((2:ℝ)/1)
noncomputable def cut0 : ℝ := ((0:ℝ)/1)
noncomputable def cut1 : ℝ := ((30197113:ℝ)/33554432)
noncomputable def cut2 : ℝ := ((2:ℝ)/1)
noncomputable def w0 : ℝ := ((0:ℝ)/1)
noncomputable def w1 : ℝ := ((8105162637767703:ℝ)/9007199254740992)
noncomputable def w2 : ℝ := ((9006212400380921:ℝ)/4503599627370496)
def u0DataPart0 : Table Int := (.fork (.fork (.leaf (11450738351225344)) (.leaf (-8807482352367010))) (.fork (.leaf (-22148990433913656)) (.leaf (4570495278164856))))
def u0DataPart1 : Table Int := (.fork (.fork (.leaf (-3890186213634740)) (.leaf (-4260881646157487))) (.fork (.leaf (20722041863730852)) (.leaf (10734252463370344))))
def u0DataTree : Table Int := (.fork u0DataPart0 u0DataPart1)
def u0Data := u0DataTree.get

def u0 (i _ : Nat) : Int := u0Data i
noncomputable def u0Line : Line := ⟨((-36421955473525372250327655002597984298931316910967:ℝ)/11692013098647223726404813863957829171542033956864),((68441656528995645856726544933657942425374878196033:ℝ)/46768052394588894905619255455831316686168135827456)⟩
theorem u0_ray : ∃ P : Preset, P.val*basis 8 1 u0 1=basis 8 1 u0 1 ∧ L P=u0Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u0
    (g:=(1298074214633706949407178517392517)) (ta:=(2331005150305623824020969920166270995131604282301888)) (tc:=(929564562927489751283547153163676562275379760271920)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u0Line,base,overhead]
noncomputable def u0Preset := Classical.choose u0_ray
theorem u0_line : L u0Preset=u0Line := (Classical.choose_spec u0_ray).2
theorem u0_span : u0Preset.val*basis 8 1 u0 1=basis 8 1 u0 1 := (Classical.choose_spec u0_ray).1

def basisScale0 : Int := 36028797018963968
theorem archived_span0 : u0Preset.val*basis 8 1 u0 basisScale0=basis 8 1 u0 basisScale0 := RayTrace.fix_scaled u0_span _
def u1DataPart0 : Table Int := (.fork (.fork (.leaf (21982279410560800)) (.leaf (-924529656670048))) (.fork (.leaf (-42506224707528016)) (.leaf (2658322483708507))))
def u1DataPart1 : Table Int := (.fork (.fork (.leaf (-4614486270491424)) (.leaf (-1032301092520927))) (.fork (.leaf (44778198320881568)) (.leaf (29443666621196656))))
def u1DataTree : Table Int := (.fork u1DataPart0 u1DataPart1)
def u1Data := u1DataTree.get

def u1 (i _ : Nat) : Int := u1Data i
noncomputable def u1Line : Line := ⟨((-63791100644789254927958722155431031863716317802273:ℝ)/23384026197294447356435216953290183835928498274304),((55226307360865494426544606990368638911146283405365:ℝ)/53449202736673022528994781607520420196407996055552)⟩
theorem u1_ray : ∃ P : Preset, P.val*basis 8 1 u1 1=basis 8 1 u1 1 ∧ L P=u1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u1
    (g:=(5192296858534827776229296104235674)) (ta:=(8165260882533024630778716435895172078555688678690944)) (tc:=(2430665446062705360918571961778910626359736882491864)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u1Line,base,overhead]
noncomputable def u1Preset := Classical.choose u1_ray
theorem u1_line : L u1Preset=u1Line := (Classical.choose_spec u1_ray).2
theorem u1_span : u1Preset.val*basis 8 1 u1 1=basis 8 1 u1 1 := (Classical.choose_spec u1_ray).1

def basisScale1 : Int := 72057594037927936
theorem archived_span1 : u1Preset.val*basis 8 1 u1 basisScale1=basis 8 1 u1 basisScale1 := RayTrace.fix_scaled u1_span _
def v0DataPart0 : Table Int := (.fork (.fork (.leaf (-340359184860387602)) (.leaf (403227208974845881))) (.fork (.leaf (694590835189709790)) (.leaf (-163441036117365355))))
def v0DataPart1 : Table Int := (.fork (.fork (.leaf (135190863485150210)) (.leaf (206124359949998307))) (.fork (.leaf (-646975417761962034)) (.leaf (-249561667466911957))))
def v0DataTree : Table Int := (.fork v0DataPart0 v0DataPart1)
def v0Data := v0DataTree.get

def v0 (i _ : Nat) : Int := v0Data i
noncomputable def v0Line : Line := ⟨((-151694306694320072148641253270879923295125727609539125:ℝ)/47890485652059026836727506432259674403928046506606592),((325898211840810660641659743268058106632861295963045037:ℝ)/191561942608236107346910025729038697615712186026426368)⟩
theorem v0_ray : ∃ P : Preset, P.val*basis 8 1 v0 1=basis 8 1 v0 1 ∧ L P=v0Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v0
    (g:=(1329227995784915873265438946766994044)) (ta:=(2427108907109121154378260052334078772722011641752626000)) (tc:=(1134118859229927491637557943026232955873704556417008692)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v0Line,base,overhead]
noncomputable def v0Preset := Classical.choose v0_ray
theorem v0_line : L v0Preset=v0Line := (Classical.choose_spec v0_ray).2
theorem v0_span : v0Preset.val*basis 8 1 v0 1=basis 8 1 v0 1 := (Classical.choose_spec v0_ray).1

noncomputable def cap0 : ℝ := ((-151694306694320072148641253270879923295125727609539125:ℝ)/47890485652059026836727506432259674403928046506606592)
theorem cap0_value : (L v0Preset).eval w0=cap0 := by
  rw [v0_line]; norm_num [v0Line,w0,cap0,Line.eval]
def v1DataPart0 : Table Int := (.fork (.fork (.leaf (371333221415081301)) (.leaf (-153120620982684202))) (.fork (.leaf (-706192812047837270)) (.leaf (106452073276327150))))
def v1DataPart1 : Table Int := (.fork (.fork (.leaf (-102524525436369637)) (.leaf (-69759960090496103))) (.fork (.leaf (683350421087964781)) (.leaf (418936570194762913))))
def v1DataTree : Table Int := (.fork v1DataPart0 v1DataPart1)
def v1Data := v1DataTree.get

def v1 (i _ : Nat) : Int := v1Data i
noncomputable def v1Line : Line := ⟨((-71045542101169137712875301413935636452481660776007817:ℝ)/23945242826029513424163961018529560752025829053038592),((475306771823516437422972565518821296668917794454048147:ℝ)/383123885216472214786623376296472972032413264848617472)⟩
theorem v1_ray : ∃ P : Preset, P.val*basis 8 1 v1 1=basis 8 1 v1 1 ∧ L P=v1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v1
    (g:=(1329227995784915873587415159258726713)) (ta:=(2273457347237412406812009645245940366479413144832250144)) (tc:=(781139555513717723875812759169120185225802516911101382)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v1Line,base,overhead]
noncomputable def v1Preset := Classical.choose v1_ray
theorem v1_line : L v1Preset=v1Line := (Classical.choose_spec v1_ray).2
theorem v1_span : v1Preset.val*basis 8 1 v1 1=basis 8 1 v1 1 := (Classical.choose_spec v1_ray).1

noncomputable def cap1 : ℝ := ((-6386302973399182627880556401446128481758667531514560326577625873755083:ℝ)/3450873173395281895492126023535722265370191723456413686676472645812224)
theorem cap1_value : (L v1Preset).eval w1=cap1 := by
  rw [v1_line]; norm_num [v1Line,w1,cap1,Line.eval]
def v2DataPart0 : Table Int := (.fork (.fork (.leaf (304699308758507786)) (.leaf (127934783621707773))) (.fork (.leaf (-618769297818218073)) (.leaf (-21474327828715885))))
def v2DataPart1 : Table Int := (.fork (.fork (.leaf (-12776918514501760)) (.leaf (9234060709935464))) (.fork (.leaf (774802565929662725)) (.leaf (485916550236163560))))
def v2DataTree : Table Int := (.fork v2DataPart0 v2DataPart1)
def v2Data := v2DataTree.get

def v2 (i _ : Nat) : Int := v2Data i
noncomputable def v2Line : Line := ⟨((-116201200641303519667401344710454221766639040353438293:ℝ)/47890485652059026788310066041306944325232990617600000),((164025330666372533898314798414720184460982571229040809:ℝ)/191561942608236107153240264165227777300931962470400000)⟩
theorem v2_ray : ∃ P : Preset, P.val*basis 8 1 v2 1=basis 8 1 v2 1 ∧ L P=v2Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v2
    (g:=(1329227995784915871921585018880700000)) (ta:=(1859219210260856314678421515367267548266224645655012688)) (tc:=(486627334532174984835516929685908666976768151959363236)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v2Line,base,overhead]
noncomputable def v2Preset := Classical.choose v2_ray
theorem v2_line : L v2Preset=v2Line := (Classical.choose_spec v2_ray).2
theorem v2_span : v2Preset.val*basis 8 1 v2 1=basis 8 1 v2 1 := (Classical.choose_spec v2_ray).1

noncomputable def cap2 : ℝ := ((-616047768608649817205596627108741099884899065536208853531447685208223:ℝ)/862718293348820472791845930291748189134676483512957526908233318400000)
theorem cap2_value : (L v2Preset).eval w2=cap2 := by
  rw [v2_line]; norm_num [v2Line,w2,cap2,Line.eval]
def endpoint0DataPart0 : Table Int := (.fork (.fork (.leaf (8424733285146400762359715758188193)) (.leaf (954577759546378121727612005037295))) (.fork (.leaf (1509723560999049765496756274581307)) (.leaf (-411850871402531589731592184017944))))
def endpoint0DataPart1 : Table Int := (.fork (.fork (.leaf (1202530239331396775268498835182005)) (.leaf (424304336827567862417929751295740))) (.fork (.leaf (-1461352511068217072694501533254810)) (.leaf (-685523681161687778415850316527541))))
def endpoint0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5830215649588361979359984410578628))) (.fork (.leaf (0)) (.leaf (2132659080109653826268891718503210))))
def endpoint0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4611446835897690352099407744818559))) (.fork (.leaf (0)) (.leaf (4214613796860397844374912446762102))))
def endpoint0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2641965625610821431498274893830081))) (.fork (.leaf (6715379572964512679385421482838206)) (.leaf (824941810111579042640441870810321))))
def endpoint0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1438028001993148623615124286312908))) (.fork (.leaf (4189125844024100857292014296719948)) (.leaf (1833716278411347897287780750085706))))
def endpoint0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7165977880816053733594169758629495))))
def endpoint0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4693087931020501309071228120942638))))
def endpoint0DataPart8 : Table Int := (.fork (.fork (.fork endpoint0DataPart0 endpoint0DataPart1) (.fork endpoint0DataPart2 endpoint0DataPart3)) (.fork (.fork endpoint0DataPart4 endpoint0DataPart5) (.fork endpoint0DataPart6 endpoint0DataPart7)))
def endpoint0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1638772145367325377511615341283367))) (.fork (.leaf (-389065542563701181233423475964735)) (.leaf (-446909238650922301408287208858567))))
def endpoint0DataPart10 : Table Int := (.fork (.fork (.leaf (6861645389038516441893218155584848)) (.leaf (-1771890389665532679753333431319028))) (.fork (.leaf (-280628388478937285766207146185029)) (.leaf (-456936792991198516837028405543510))))
def endpoint0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2057315578025573522745454375146938))))
def endpoint0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6197018033682932776675760280634347))) (.fork (.leaf (0)) (.leaf (3771038219332877950089264328709314))))
def endpoint0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4415973739836316512202813884703767))) (.fork (.leaf (0)) (.leaf (-2879537099021014131365365149947605))))
def endpoint0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1684530702779102647269883439018625))) (.fork (.leaf (5428240192219994786222045374286294)) (.leaf (-3660176939014033892279009770912194))))
def endpoint0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5096274693352965722115509262))))
def endpoint0DataPart16 : Table Int := (.fork (.fork (.fork endpoint0DataPart9 endpoint0DataPart10) (.fork endpoint0DataPart11 endpoint0DataPart12)) (.fork (.fork endpoint0DataPart13 endpoint0DataPart14) (.fork (.leaf (0)) endpoint0DataPart15)))
def endpoint0DataTree : Table Int := (.fork endpoint0DataPart8 endpoint0DataPart16)
def endpoint0Data := endpoint0DataTree.get

def endpoint0Factor (i j : Nat) : Int := endpoint0Data (i*8+j)
noncomputable def endpoint0Value : ℝ := ((-85396302887846918621536847700321628496476579987468027137472033562401:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint0_floor (P : Preset) : endpoint0Value≤(L P).eval cut0 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 0
    46768052394588893382517914646921056628989841375232 5192296858534827628530496329220096 (-85396302887846918621536847700321607346266615512920420446446624830631) 21150209964474547606691025408731770 overhead endpoint0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((0:Int):ℝ)/((1:Int):ℝ)=cut0 := by norm_num [cut0]
  rw [price] at estimate
  exact (by norm_num [endpoint0Value,cut0,overhead] : endpoint0Value≤_).trans estimate

def endpoint1DataPart0 : Table Int := (.fork (.fork (.leaf (7336740063301708905203525688732401)) (.leaf (1128941662079705211415317457787863))) (.fork (.leaf (1765906001722478161319431563450905)) (.leaf (-197185870985257505219791221794298))))
def endpoint1DataPart1 : Table Int := (.fork (.fork (.leaf (1085504932631390670752905792743297)) (.leaf (-76527511247199749270054656624707))) (.fork (.leaf (-1783722458908902825415744693705184)) (.leaf (98791147608658577369121505561905))))
def endpoint1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7416228195017248237151923036065984))) (.fork (.leaf (0)) (.leaf (-505849031214848079325408861739674))))
def endpoint1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1357164406854691356443488689972561))) (.fork (.leaf (0)) (.leaf (2612675614678570445997700349437596))))
def endpoint1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1970297155144831266329242458344934))) (.fork (.leaf (5871088216516359959506081207421147)) (.leaf (364623301430540211556039056093186))))
def endpoint1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1006307799060511687050110989305416))) (.fork (.leaf (3714794370200832085276668578422639)) (.leaf (2857005799417018853023332005956683))))
def endpoint1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7144206442344033056703174820059934))))
def endpoint1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1815130167401532925507511446440483))))
def endpoint1DataPart8 : Table Int := (.fork (.fork (.fork endpoint1DataPart0 endpoint1DataPart1) (.fork endpoint1DataPart2 endpoint1DataPart3)) (.fork (.fork endpoint1DataPart4 endpoint1DataPart5) (.fork endpoint1DataPart6 endpoint1DataPart7)))
def endpoint1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2267582217660938549999391329721356))) (.fork (.leaf (-1378985138725560767252452231750260)) (.leaf (-1781109021517567998379412250913789))))
def endpoint1DataPart10 : Table Int := (.fork (.fork (.leaf (5072084595963119825405658434518004)) (.leaf (-1630011038003359089421982859473160))) (.fork (.leaf (-531038683260459760468005939306133)) (.leaf (-864574359517914485305725230980828))))
def endpoint1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-371773227942555180190215848796776))))
def endpoint1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7511133222262630818744788005374740))) (.fork (.leaf (0)) (.leaf (1344942355790672645982628825054967))))
def endpoint1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (427754849258561145718622520069569))) (.fork (.leaf (0)) (.leaf (-2304121617590136099965916810203879))))
def endpoint1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (965123309722639337699266490805280))) (.fork (.leaf (4319210206973537946445808547696457)) (.leaf (-6142743782256697037841825423458798))))
def endpoint1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (704271891941765333282710929274))))
def endpoint1DataPart16 : Table Int := (.fork (.fork (.fork endpoint1DataPart9 endpoint1DataPart10) (.fork endpoint1DataPart11 endpoint1DataPart12)) (.fork (.fork endpoint1DataPart13 endpoint1DataPart14) (.fork (.leaf (0)) endpoint1DataPart15)))
def endpoint1DataTree : Table Int := (.fork endpoint1DataPart8 endpoint1DataPart16)
def endpoint1Data := endpoint1DataTree.get

def endpoint1Factor (i j : Nat) : Int := endpoint1Data (i*8+j)
noncomputable def endpoint1Value : ℝ := ((-49889972558137843892771974698250248532785291343197652456164638428995:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint1_floor (P : Preset) : endpoint1Value≤(L P).eval cut1 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 33554432 30197113
    1393796574908163946345982392040522594123776 5192296858534827628530496329220096 (-55256191488628942738002065477474099845509859223745840059144315813293) 21642160386002521067775866057413014 overhead endpoint1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((30197113:Int):ℝ)/((33554432:Int):ℝ)=cut1 := by norm_num [cut1]
  rw [price] at estimate
  exact (by norm_num [endpoint1Value,cut1,overhead] : endpoint1Value≤_).trans estimate

def endpoint2DataPart0 : Table Int := (.fork (.fork (.leaf (6754575589166058425028252267293894)) (.leaf (1269799924942313337167540806816228))) (.fork (.leaf (1960991024386310349861957213981251)) (.leaf (151922612968465984512363119929191))))
def endpoint2DataPart1 : Table Int := (.fork (.fork (.leaf (786918370820137589262289318096295)) (.leaf (-831626348626092106049898975274948))) (.fork (.leaf (-2077744936482105314262721560732219)) (.leaf (1283624870370908162880966144834985))))
def endpoint2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5827338139858766562577145863662773))) (.fork (.leaf (0)) (.leaf (-3853554530837656586895204660211817))))
def endpoint2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-50825808059688718860253666616659))) (.fork (.leaf (0)) (.leaf (-1704441052072673777761509275195667))))
def endpoint2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1602037396258305726803328476929267))) (.fork (.leaf (5250573286572957520192000744630643)) (.leaf (-2347687108811779610617913957003178))))
def endpoint2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-9667422929526812873058592274085))) (.fork (.leaf (2184163676072166756426715632129845)) (.leaf (3521244042744548533189447252615441))))
def endpoint2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4371815801984508513212536664255135))))
def endpoint2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (193262209035477009145515240933033))))
def endpoint2DataPart8 : Table Int := (.fork (.fork (.fork endpoint2DataPart0 endpoint2DataPart1) (.fork endpoint2DataPart2 endpoint2DataPart3)) (.fork (.fork endpoint2DataPart4 endpoint2DataPart5) (.fork endpoint2DataPart6 endpoint2DataPart7)))
def endpoint2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3236685078305060539088291716810488))) (.fork (.leaf (-3318026407162390389131559073347308)) (.leaf (-4595105031132115738879678591755834))))
def endpoint2DataPart10 : Table Int := (.fork (.fork (.leaf (3551192039674157066757357198923099)) (.leaf (-1032276554239788497829135287784367))) (.fork (.leaf (-1169199406095667450591658984326951)) (.leaf (-1598642366912421924987073088013185))))
def endpoint2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-739166209711539790642826770903437))))
def endpoint2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8197174697873689892472864226276057))) (.fork (.leaf (0)) (.leaf (-188536391538057887076653222725106))))
def endpoint2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5599475335702923135830809971208769))) (.fork (.leaf (0)) (.leaf (-460789589820598088925922168037860))))
def endpoint2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-724359751333872759258022254079145))) (.fork (.leaf (4685383898055172889920094525482780)) (.leaf (-6002933223984776321392578007027733))))
def endpoint2DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (15185608714371145513860778281464))))
def endpoint2DataPart16 : Table Int := (.fork (.fork (.fork endpoint2DataPart9 endpoint2DataPart10) (.fork endpoint2DataPart11 endpoint2DataPart12)) (.fork (.fork endpoint2DataPart13 endpoint2DataPart14) (.fork (.leaf (0)) endpoint2DataPart15)))
def endpoint2DataTree : Table Int := (.fork endpoint2DataPart8 endpoint2DataPart16)
def endpoint2Data := endpoint2DataTree.get

def endpoint2Factor (i j : Nat) : Int := endpoint2Data (i*8+j)
noncomputable def endpoint2Value : ℝ := ((-19246475508920159214332552238961580747879727569122399296498566782931:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint2_floor (P : Preset) : endpoint2Value≤(L P).eval cut2 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 2
    46768052394588893382517914646921056628989841375232 5192296858534827628530496329220096 (-31172147224641877565855203123189760048988151986843724919329310381771) 22106180163262338240395954790418696 overhead endpoint2Factor (by decide) (by decide) (by decide) (by decide)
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
noncomputable def dual0Price : ℝ := ((7968249861491007:ℝ)/18014398509481984)
def dual0DataPart0 : Table Int := (.fork (.fork (.leaf (7818864080031415597852188403393664)) (.leaf (1043676224591561721733182283397486))) (.fork (.leaf (1641605802383813782971066342348593)) (.leaf (-316593807075618683926064717234996))))
def dual0DataPart1 : Table Int := (.fork (.fork (.leaf (1159495896441844419150812702049636)) (.leaf (197181055009013458019800291100837))) (.fork (.leaf (-1623320324628381640635122967282070)) (.leaf (-330034592709168569532035015586169))))
def dual0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6727987438983739857189157379015781))) (.fork (.leaf (0)) (.leaf (889574833584245555200524873801828))))
def dual0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2804953034422601997214785093789981))) (.fork (.leaf (0)) (.leaf (4028426660142737755697611143087514))))
def dual0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2313900262275820221532148185809488))) (.fork (.leaf (6229285426737857709882008259010837)) (.leaf (702069278694359777916077093841226))))
def dual0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1257600755759579772311565782565132))) (.fork (.leaf (4033051003024123266892543402653730)) (.leaf (2371091122773333001487673866435949))))
def dual0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7280228760305906324466814734554348))))
def dual0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3099950504119741729887911859392934))))
def dual0DataPart8 : Table Int := (.fork (.fork (.fork dual0DataPart0 dual0DataPart1) (.fork dual0DataPart2 dual0DataPart3)) (.fork (.fork dual0DataPart4 dual0DataPart5) (.fork dual0DataPart6 dual0DataPart7)))
def dual0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1922186070559170402554787799144095))) (.fork (.leaf (-815324840510090120617964793214137)) (.leaf (-1010353161568122563311658165711440))))
def dual0DataPart10 : Table Int := (.fork (.fork (.leaf (5928118816488176633158507955356965)) (.leaf (-1730038941759939166761404970976947))) (.fork (.leaf (-382250445671056868991944388318719)) (.leaf (-629786831678345898170961639092215))))
def dual0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (520819970172088266907337520648354))))
def dual0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7024929495911795769418510516540403))) (.fork (.leaf (0)) (.leaf (2566928803705691633463833937137135))))
def dual0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2818948127925388872222796505968285))) (.fork (.leaf (0)) (.leaf (-2787251019967181477458395028696439))))
def dual0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1476026249930135905644725636608541))) (.fork (.leaf (4714573707302039389999212383763173)) (.leaf (-5015615072873317354772337064934990))))
def dual0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5764708761354068651177690806132))))
def dual0DataPart16 : Table Int := (.fork (.fork (.fork dual0DataPart9 dual0DataPart10) (.fork dual0DataPart11 dual0DataPart12)) (.fork (.fork dual0DataPart13 dual0DataPart14) (.fork (.leaf (0)) dual0DataPart15)))
def dual0DataTree : Table Int := (.fork dual0DataPart8 dual0DataPart16)
def dual0Data := dual0DataTree.get

def dual0Factor (i j : Nat) : Int := dual0Data (i*8+j)
noncomputable def dual0Value : ℝ := ((-66531787328004817431910839875881101479474766350673630859051980836001:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual0_floor (P : Preset) : dual0Value≤(L P).eval dual0Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 18014398509481984 7968249861491007
    2596148429267413814265248164610048 5192296858534827628530496329220096 (-69169308973453288164301120383754908804336449680217470224015126683047) 22937533046767145878919265729146618 overhead dual0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((7968249861491007:Int):ℝ)/((18014398509481984:Int):ℝ)=dual0Price := by norm_num [dual0Price]
  rw [price] at estimate
  exact (by norm_num [dual0Value,dual0Price,overhead] : dual0Value≤_).trans estimate

theorem exclude0 (P : Preset) : ¬ (Covers L P w0 lower ∧ Covers L P w1 lower) := by
  have price : (1-((2656083287163669:ℝ)/5403441758511802))*w0+((2656083287163669:ℝ)/5403441758511802)*w1=dual0Price := by norm_num [w0,w1,dual0Price]
  have gap : (1-((2656083287163669:ℝ)/5403441758511802))*cap0+((2656083287163669:ℝ)/5403441758511802)*cap1+lower<dual0Value := by norm_num [cap0,cap1,lower,dual0Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((2656083287163669:ℝ)/5403441758511802))
    (by rw [price]; exact dual0_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap0_value] using l v0Preset,by simpa only [cap1_value] using r v1Preset⟩
noncomputable def dual1Price : ℝ := ((3214203654132291:ℝ)/2251799813685248)
def dual1DataPart0 : Table Int := (.fork (.fork (.leaf (6962860074611000325563834087626312)) (.leaf (1209821362768423421165255445716302))) (.fork (.leaf (1880675764255426022630700818400674)) (.leaf (-37487560265695778029737138505760))))
def dual1DataPart1 : Table Int := (.fork (.fork (.leaf (961393743448707845058566790823772)) (.leaf (-428789447685063552191014865997432))) (.fork (.leaf (-1944753629030477072945584730770380)) (.leaf (651239459049312705898816052664312))))
def dual1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7227703604605695152345498312472651))) (.fork (.leaf (0)) (.leaf (-1896113603783954466515467761481182))))
def dual1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-450582640623055103262173025028801))) (.fork (.leaf (0)) (.leaf (383006155128227693460023094112300))))
def dual1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1671904095728637261408877881265081))) (.fork (.leaf (5575060372104296084881690636089508)) (.leaf (-483381348875334448223629732224721))))
def dual1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-619673939908256059345610731446928))) (.fork (.leaf (3127124593563434076316383918438966)) (.leaf (3262216457876964314149746030074443))))
def dual1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6653028152218110969252091934869870))))
def dual1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-600961569618615219085683411295641))))
def dual1DataPart8 : Table Int := (.fork (.fork (.fork dual1DataPart0 dual1DataPart1) (.fork dual1DataPart2 dual1DataPart3)) (.fork (.fork dual1DataPart4 dual1DataPart5) (.fork dual1DataPart6 dual1DataPart7)))
def dual1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2720139133604947182732871759710816))) (.fork (.leaf (-2205690367132521415276834697292782)) (.leaf (-2955904306571608155586667894744299))))
def dual1DataPart10 : Table Int := (.fork (.fork (.leaf (4243900431885204518650534762540686)) (.leaf (-1415188421524686657970347745605572))) (.fork (.leaf (-781111879022535051610728989352738)) (.leaf (-1199505006132537420451885727692523))))
def dual1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-832602381679992760986102027648780))))
def dual1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7863560819413962008791159738657363))) (.fork (.leaf (0)) (.leaf (351097704416274474185500652986128))))
def dual1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2667658886278004050401436896545377))) (.fork (.leaf (0)) (.leaf (-1328898547176217278084063362858141))))
def dual1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (118989604476331523262873431797094))) (.fork (.leaf (4318700761274649480140165666698419)) (.leaf (-6527719145365092806351079773727891))))
def dual1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3693666251460503562084865657426))))
def dual1DataPart16 : Table Int := (.fork (.fork (.fork dual1DataPart9 dual1DataPart10) (.fork dual1DataPart11 dual1DataPart12)) (.fork (.fork dual1DataPart13 dual1DataPart14) (.fork (.leaf (0)) dual1DataPart15)))
def dual1DataTree : Table Int := (.fork dual1DataPart8 dual1DataPart16)
def dual1Data := dual1DataTree.get

def dual1Factor (i j : Nat) : Int := dual1Data (i*8+j)
noncomputable def dual1Value : ℝ := ((-33784207964655913835738685749556417313678733877057656330198049784075:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual1_floor (P : Preset) : dual1Value≤(L P).eval dual1Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 2251799813685248 3214203654132291
    20769187434139310514121985316880384 5192296858534827628530496329220096 (-42295519088694571343016180762653305017513740642771458561986071564192) 24995795608062595870313752411468139 overhead dual1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((3214203654132291:Int):ℝ)/((2251799813685248:Int):ℝ)=dual1Price := by norm_num [dual1Price]
  rw [price] at estimate
  exact (by norm_num [dual1Value,dual1Price,overhead] : dual1Value≤_).trans estimate

theorem exclude1 (P : Preset) : ¬ (Covers L P w1 lower ∧ Covers L P w2 lower) := by
  have price : (1-((4751651978761461:ℝ)/9907262162994139))*w1+((4751651978761461:ℝ)/9907262162994139)*w2=dual1Price := by norm_num [w1,w2,dual1Price]
  have gap : (1-((4751651978761461:ℝ)/9907262162994139))*cap1+((4751651978761461:ℝ)/9907262162994139)*cap2+lower<dual1Value := by norm_num [cap1,cap2,lower,dual1Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((4751651978761461:ℝ)/9907262162994139))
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

end SpectralMenus.DenseRay5401K2
