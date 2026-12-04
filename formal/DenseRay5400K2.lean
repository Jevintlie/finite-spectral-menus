import SingleSiteRay

namespace SpectralMenus.DenseRay5400K2
open PackedBand PackedTrace PivotBox ArchiveModel
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
-- NPZ SHA-256 c1025387540df18241c15364696e438fcfa92a8211cafa02ddb47e78c7e8825d
def base : Int := 576460752303423488
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (178576643513917824)) (.leaf (417750244122328192))) (.fork (.leaf (674575406780513408)) (.leaf (694595593274603392))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (893407805030515840)) (.leaf (896794993488084096))) (.fork (.leaf (252523876055717568)) (.leaf (257731323385060096))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-166934398158181504))) (.fork (.leaf (0)) (.leaf (-53800423050533528))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (165760446038506560))) (.fork (.leaf (0)) (.leaf (-86518970365609552))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-140377859355519248))) (.fork (.leaf (62064043239643168)) (.leaf (-167805294892907680))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (346880793600372736))) (.fork (.leaf (109998299349618448)) (.leaf (-289384748550232384))))
def taskDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (111725303262987232))))
def taskDataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-139300822826886992))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5554514040649208))) (.fork (.leaf (-217846051730257856)) (.leaf (-16156107599136896))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (-59939355966203856)) (.leaf (-134238478779735424))) (.fork (.leaf (-233999346829924160)) (.leaf (65940554832326376))))
def taskDataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (133141080527211824))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (57602200340722376))) (.fork (.leaf (0)) (.leaf (-6516644467619915))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (90702153640595472))) (.fork (.leaf (0)) (.leaf (16373331638480498))))
def taskDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-371082506877264320))) (.fork (.leaf (-30467853512866424)) (.leaf (63858734715197464))))
def taskDataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-16501734364356736))))
def taskDataPart16 : Table Int := (.fork (.fork (.fork taskDataPart9 taskDataPart10) (.fork taskDataPart11 taskDataPart12)) (.fork (.fork taskDataPart13 taskDataPart14) (.fork (.leaf (0)) taskDataPart15)))
def taskDataTree : Table Int := (.fork taskDataPart8 taskDataPart16)
def taskData := taskDataTree.get

def task (i gap : Nat) : Int := taskData (i*8+gap)
def costDataPart0 : Table Int := (.fork (.fork (.leaf (939348319538754432)) (.leaf (733503209720848512))) (.fork (.leaf (831576721824271616)) (.leaf (1233430084158669312))))
def costDataPart1 : Table Int := (.fork (.fork (.leaf (620401425691574400)) (.leaf (690024734879164928))) (.fork (.leaf (650817637181011840)) (.leaf (942150779085144960))))
def costDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (63273158863927680))) (.fork (.leaf (0)) (.leaf (-282380086053312480))))
def costDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-207312339150871072))) (.fork (.leaf (0)) (.leaf (-123484064795502496))))
def costDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (127023072356893456))) (.fork (.leaf (-354197163213809728)) (.leaf (-493078439140418880))))
def costDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-90199175198123936))) (.fork (.leaf (156597861691344544)) (.leaf (-249331986929601728))))
def costDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-53207510520175968))))
def costDataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-90220242907947584))))
def costDataPart8 : Table Int := (.fork (.fork (.fork costDataPart0 costDataPart1) (.fork costDataPart2 costDataPart3)) (.fork (.fork costDataPart4 costDataPart5) (.fork costDataPart6 costDataPart7)))
def costDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-140442338129817408))) (.fork (.leaf (107275422788141424)) (.leaf (454706098993376128))))
def costDataPart10 : Table Int := (.fork (.fork (.leaf (258408368184391520)) (.leaf (63131788266133536))) (.fork (.leaf (-422395348547297536)) (.leaf (162417926074439808))))
def costDataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-69205659231053440))))
def costDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (133544180923001792))) (.fork (.leaf (0)) (.leaf (125309053484788096))))
def costDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (155641206420893568))) (.fork (.leaf (0)) (.leaf (181656401897021664))))
def costDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-333506344801286720))) (.fork (.leaf (280201005646245664)) (.leaf (-526528836694170624))))
def costDataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-496024269700998976))))
def costDataPart16 : Table Int := (.fork (.fork (.fork costDataPart9 costDataPart10) (.fork costDataPart11 costDataPart12)) (.fork (.fork costDataPart13 costDataPart14) (.fork (.leaf (0)) costDataPart15)))
def costDataTree : Table Int := (.fork costDataPart8 costDataPart16)
def costData := costDataTree.get

def cost (i gap : Nat) : Int := costData (i*8+gap)
noncomputable def overhead : ℝ := ((7289884928219539:ℝ)/18014398509481984)
noncomputable def M := SingleSiteRay.data 8 7 task cost base overhead
abbrev Preset := ArchiveModel.Preset 8 1
noncomputable abbrev L := @effective 8 1 Unit M
noncomputable def upper : ℝ := ((6238296703942145:ℝ)/72057594037927936)
noncomputable def lower : ℝ := ((3118788064000883:ℝ)/36028797018963968)
noncomputable def duration : ℝ := ((2:ℝ)/1)
noncomputable def cut0 : ℝ := ((0:ℝ)/1)
noncomputable def cut1 : ℝ := ((43367883:ℝ)/67108864)
noncomputable def cut2 : ℝ := ((2:ℝ)/1)
noncomputable def w0 : ℝ := ((0:ℝ)/1)
noncomputable def w1 : ℝ := ((5820302002942999:ℝ)/9007199254740992)
noncomputable def w2 : ℝ := ((9006226306759393:ℝ)/4503599627370496)
def u0DataPart0 : Table Int := (.fork (.fork (.leaf (4985397773964317)) (.leaf (-112536881034082))) (.fork (.leaf (15098479985252898)) (.leaf (2303161764769006))))
def u0DataPart1 : Table Int := (.fork (.fork (.leaf (-18789868492980580)) (.leaf (-23374185941721288))) (.fork (.leaf (-10274081590576532)) (.leaf (5913563070450882))))
def u0DataTree : Table Int := (.fork u0DataPart0 u0DataPart1)
def u0Data := u0DataTree.get

def u0 (i _ : Nat) : Int := u0Data i
noncomputable def u0Line : Line := ⟨((-241973863428978569983535357236342277592191316500089:ℝ)/93536104789177788559664548677840222853126443499520),((38413767464504154703417833569940248549940760990367:ℝ)/23384026197294447139916137169460055713281610874880)⟩
theorem u0_ray : ∃ P : Preset, P.val*basis 8 1 u0 1=basis 8 1 u0 1 ∧ L P=u0Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u0
    (g:=(1298074214633706932038100643725945)) (ta:=(1935790907431828559868282857890738220737530532000712)) (tc:=(926430585969135346680886207338965496149147224032384)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u0Line,base,overhead]
noncomputable def u0Preset := Classical.choose u0_ray
theorem u0_line : L u0Preset=u0Line := (Classical.choose_spec u0_ray).2
theorem u0_span : u0Preset.val*basis 8 1 u0 1=basis 8 1 u0 1 := (Classical.choose_spec u0_ray).1

def basisScale0 : Int := 36028797018963968
theorem archived_span0 : u0Preset.val*basis 8 1 u0 basisScale0=basis 8 1 u0 basisScale0 := RayTrace.fix_scaled u0_span _
def u1DataPart0 : Table Int := (.fork (.fork (.leaf (-10368394656690696)) (.leaf (-5891715565125381))) (.fork (.leaf (-7426936542171000)) (.leaf (-10043890570863272))))
def u1DataPart1 : Table Int := (.fork (.fork (.leaf (19019170355015188)) (.leaf (23516329425725332))) (.fork (.leaf (8224376069942767)) (.leaf (-4175190772095550))))
def u1DataTree : Table Int := (.fork u1DataPart0 u1DataPart1)
def u1Data := u1DataTree.get

def u1 (i _ : Nat) : Int := u1Data i
noncomputable def u1Line : Line := ⟨((-97088557268581675880627596755745214520608652442465:ℝ)/46768052394588885243179599876533392789087268634624),((9961558151882849445669413998974299142326719745893:ℝ)/11692013098647221310794899969133348197271817158656)⟩
theorem u1_ray : ∃ P : Preset, P.val*basis 8 1 u1 1=basis 8 1 u1 1 ∧ L P=u1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u1
    (g:=(1298074214633706681220604025509918)) (ta:=(1553416916297306814090041548091923432329738439079440)) (tc:=(334729748825504819204140055623655339352995635327488)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u1Line,base,overhead]
noncomputable def u1Preset := Classical.choose u1_ray
theorem u1_line : L u1Preset=u1Line := (Classical.choose_spec u1_ray).2
theorem u1_span : u1Preset.val*basis 8 1 u1 1=basis 8 1 u1 1 := (Classical.choose_spec u1_ray).1

def basisScale1 : Int := 36028797018963968
theorem archived_span1 : u1Preset.val*basis 8 1 u1 basisScale1=basis 8 1 u1 basisScale1 := RayTrace.fix_scaled u1_span _
def v0DataPart0 : Table Int := (.fork (.fork (.leaf (-13552442529145252)) (.leaf (-2568364007570211))) (.fork (.leaf (-552481850644755706)) (.leaf (88018604339551392))))
def v0DataPart1 : Table Int := (.fork (.fork (.leaf (510805715507573783)) (.leaf (751161389438465429))) (.fork (.leaf (363792433285435884)) (.leaf (-241957463404064921))))
def v0DataTree : Table Int := (.fork v0DataPart0 v0DataPart1)
def v0Data := v0DataTree.get

def v0 (i _ : Nat) : Int := v0Data i
noncomputable def v0Line : Line := ⟨((-512146709552325046564239288886258414241146128080892029:ℝ)/191561942608236107337939325540088335130076892201222144),((13580672564336209709579648188966779032408026564498265:ℝ)/5986310706507378354310603923127760472814902881288192)⟩
theorem v0_ray : ∃ P : Preset, P.val*basis 8 1 v0 1=basis 8 1 v0 1 ∧ L P=v0Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v0
    (g:=(1329227995784915873203192209912106952)) (ta:=(2048586838209300186256957155545033656964584512323568116)) (tc:=(1428248675990557302385281860398549754910444568123453824)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v0Line,base,overhead]
noncomputable def v0Preset := Classical.choose v0_ray
theorem v0_line : L v0Preset=v0Line := (Classical.choose_spec v0_ray).2
theorem v0_span : v0Preset.val*basis 8 1 v0 1=basis 8 1 v0 1 := (Classical.choose_spec v0_ray).1

noncomputable def cap0 : ℝ := ((-512146709552325046564239288886258414241146128080892029:ℝ)/191561942608236107337939325540088335130076892201222144)
theorem cap0_value : (L v0Preset).eval w0=cap0 := by
  rw [v0_line]; norm_num [v0Line,w0,cap0,Line.eval]
def v1DataPart0 : Table Int := (.fork (.fork (.leaf (-268165840913973711)) (.leaf (-47964684839441688))) (.fork (.leaf (-389795278832664924)) (.leaf (-200501260945105920))))
def v1DataPart1 : Table Int := (.fork (.fork (.leaf (637168700573968676)) (.leaf (741999772351547081))) (.fork (.leaf (291981841222676114)) (.leaf (-145163152192993900))))
def v1DataTree : Table Int := (.fork v1DataPart0 v1DataPart1)
def v1Data := v1DataTree.get

def v1 (i _ : Nat) : Int := v1Data i
noncomputable def v1Line : Line := ⟨((-114296708113130145647831390932530504180860146410091789:ℝ)/47890485652059026829888114110035083286784968472133632),((14352430823830269343633514094727247190427491491029077:ℝ)/11972621413014756707472028527508770821696242118033408)⟩
theorem v1_ray : ∃ P : Preset, P.val*basis 8 1 v1 1=basis 8 1 v1 1 ∧ L P=v1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v1
    (g:=(1329227995784915873075607676002537574)) (ta:=(1828747329810082330365302254920488066893762342561468624)) (tc:=(608478160480659697581394244539626963098136870835192576)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v1Line,base,overhead]
noncomputable def v1Preset := Classical.choose v1_ray
theorem v1_line : L v1Preset=v1Line := (Classical.choose_spec v1_ray).2
theorem v1_span : v1Preset.val*basis 8 1 v1 1=basis 8 1 v1 1 := (Classical.choose_spec v1_ray).1

noncomputable def cap1 : ℝ := ((-173837824162943481572165207801673975280783555459922929438396952646749:ℝ)/107839786668602559192606182181026832386295138128864234324203443060736)
theorem cap1_value : (L v1Preset).eval w1=cap1 := by
  rw [v1_line]; norm_num [v1Line,w1,cap1,Line.eval]
def v2DataPart0 : Table Int := (.fork (.fork (.leaf (-334776073606198228)) (.leaf (-341375609139398045))) (.fork (.leaf (-80820810108951136)) (.leaf (-396657910700336280))))
def v2DataPart1 : Table Int := (.fork (.fork (.leaf (532319631944908623)) (.leaf (751720384707455269))) (.fork (.leaf (253757822885260293)) (.leaf (-154613739132265995))))
def v2DataTree : Table Int := (.fork v2DataPart0 v2DataPart1)
def v2Data := v2DataTree.get

def v2 (i _ : Nat) : Int := v2Data i
noncomputable def v2Line : Line := ⟨((-10653858394113877565945336280030016572408004713126255:ℝ)/5986310706507378351993392175810909353702821854183424),((15817813863145200609050453498447097568383972473631589:ℝ)/23945242826029513407973568703243637414811287416733696)⟩
theorem v2_ray : ∃ P : Preset, P.val*basis 8 1 v2 1=basis 8 1 v2 1 ∧ L P=v2Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v2
    (g:=(1329227995784915872688667842951495269)) (ta:=(1363693874446576328441003043843842121268224603280160640)) (tc:=(196092631376168879168727753854160759112442832696659136)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v2Line,base,overhead]
noncomputable def v2Preset := Classical.choose v2_ray
theorem v2_line : L v2Preset=v2Line := (Classical.choose_spec v2_ray).2
theorem v2_span : v2Preset.val*basis 8 1 v2 1=basis 8 1 v2 1 := (Classical.choose_spec v2_ray).1

noncomputable def cap2 : ℝ := ((-49464039445475432938549958918168302675551434586893562331356492624443:ℝ)/107839786668602559161213893437387494461744312973029589606681559433216)
theorem cap2_value : (L v2Preset).eval w2=cap2 := by
  rw [v2_line]; norm_num [v2Line,w2,cap2,Line.eval]
def endpoint0DataPart0 : Table Int := (.fork (.fork (.leaf (7982891691081142673272579768514311)) (.leaf (977991056579604974682618484495245))) (.fork (.leaf (-363604385274899560379045781721475)) (.leaf (-654546627839449244472527626909559))))
def endpoint0DataPart1 : Table Int := (.fork (.fork (.leaf (351156829981453210330308426015196)) (.leaf (-337464521357380835567909404219764))) (.fork (.leaf (178496993894128040076020918055317)) (.leaf (96675992512345277295875130956453))))
def endpoint0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6972554258474931531730689979182920))) (.fork (.leaf (0)) (.leaf (909023159348859627796556548332728))))
def endpoint0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-139215231987324322228750973261476))) (.fork (.leaf (0)) (.leaf (-175527607593587081424772455180588))))
def endpoint0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1397961677296182580445465581064036))) (.fork (.leaf (6072100442843358768308504205960374)) (.leaf (712851871841016161599532602939010))))
def endpoint0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3267753024251320799009755914274491))) (.fork (.leaf (2106177086470032754546131038092840)) (.leaf (-308940039507194611540095151764797))))
def endpoint0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5765498127619101069856586070022136))))
def endpoint0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2097356664991887055687996067615294))))
def endpoint0DataPart8 : Table Int := (.fork (.fork (.fork endpoint0DataPart0 endpoint0DataPart1) (.fork endpoint0DataPart2 endpoint0DataPart3)) (.fork (.fork endpoint0DataPart4 endpoint0DataPart5) (.fork endpoint0DataPart6 endpoint0DataPart7)))
def endpoint0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-834784631225172264828408939527340))) (.fork (.leaf (1878044639101866319901654555254612)) (.leaf (-1091754234254524458279593199669855))))
def endpoint0DataPart10 : Table Int := (.fork (.fork (.leaf (5492903368638176829408987875520380)) (.leaf (-1389755060559318403673577504043627))) (.fork (.leaf (-947966187711522058301808580117953)) (.leaf (1179864146621245919604091206046546))))
def endpoint0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1792414670478843940426002777054159))))
def endpoint0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2565754518042260515933346092249734))) (.fork (.leaf (0)) (.leaf (7313392470483719425772621262715731))))
def endpoint0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-562791827437671948801712105385448))) (.fork (.leaf (0)) (.leaf (-429883670948578842616018434222493))))
def endpoint0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3287992996112513600437312402022915))) (.fork (.leaf (7409568726730163320057877931239222)) (.leaf (782531524893693440031533164266943))))
def endpoint0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5175829324234746982124119773))))
def endpoint0DataPart16 : Table Int := (.fork (.fork (.fork endpoint0DataPart9 endpoint0DataPart10) (.fork endpoint0DataPart11 endpoint0DataPart12)) (.fork (.fork endpoint0DataPart13 endpoint0DataPart14) (.fork (.leaf (0)) endpoint0DataPart15)))
def endpoint0DataTree : Table Int := (.fork endpoint0DataPart8 endpoint0DataPart16)
def endpoint0Data := endpoint0DataTree.get

def endpoint0Factor (i j : Nat) : Int := endpoint0Data (i*8+j)
noncomputable def endpoint0Value : ℝ := ((-36039120785920538745096535652280167018593005170970640023364064326097:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
theorem endpoint0_floor (P : Preset) : endpoint0Value≤(L P).eval cut0 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 0
    46768052394588893382517914646921056628989841375232 5192296858534827628530496329220096 (-72078241571841077490193071304560316017805370822139535018803212620196) 18019380639519801745027924916031998 overhead endpoint0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((0:Int):ℝ)/((1:Int):ℝ)=cut0 := by norm_num [cut0]
  rw [price] at estimate
  exact (by norm_num [endpoint0Value,cut0,overhead] : endpoint0Value≤_).trans estimate

def endpoint1DataPart0 : Table Int := (.fork (.fork (.leaf (8399193154783991006218167429897153)) (.leaf (1157194672803604403191166321466283))) (.fork (.leaf (-1620098054772927724516483967741729)) (.leaf (-813562146014957151295819331197764))))
def endpoint1DataPart1 : Table Int := (.fork (.fork (.leaf (1263588505849613002293479111691601)) (.leaf (159796719145126782529518579376306))) (.fork (.leaf (1177903392807721345045058223841904)) (.leaf (-1692970854091422396333841274883630))))
def endpoint1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6773911084817198880399421046860409))) (.fork (.leaf (0)) (.leaf (-680464997013983174969183174012963))))
def endpoint1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-193955079694132383550942552188441))) (.fork (.leaf (0)) (.leaf (-2290227715440923823799240473235123))))
def endpoint1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2268923892881917018703966799436412))) (.fork (.leaf (5675466751658044858357434918594763)) (.leaf (-524382836286103937697328146049472))))
def endpoint1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2825958083375883309516953273665861))) (.fork (.leaf (215358129070338179543822962002295)) (.leaf (-386887818667145106740231221868076))))
def endpoint1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4346385274140538458290776043515442))))
def endpoint1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-6003849205199092406385288937079535))))
def endpoint1DataPart8 : Table Int := (.fork (.fork (.fork endpoint1DataPart0 endpoint1DataPart1) (.fork endpoint1DataPart2 endpoint1DataPart3)) (.fork (.fork endpoint1DataPart4 endpoint1DataPart5) (.fork endpoint1DataPart6 endpoint1DataPart7)))
def endpoint1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-196620539475476720168967586665970))) (.fork (.leaf (3042487072050677357145764964553529)) (.leaf (-1433092824831789346507695203875807))))
def endpoint1DataPart10 : Table Int := (.fork (.fork (.leaf (5087140205377193157175613626299976)) (.leaf (-2795246735571362770016450074825079))) (.fork (.leaf (-373477756358412594050764054930685)) (.leaf (1165157582788302553048250059819333))))
def endpoint1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5698186421570401457426117560578006))))
def endpoint1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2438993622716313907163335369285479))) (.fork (.leaf (0)) (.leaf (4596058476576316361701837811943542))))
def endpoint1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-853146265421801518863620314253284))) (.fork (.leaf (0)) (.leaf (698023434384413488077854522618025))))
def endpoint1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2758655075592098804147861047151509))) (.fork (.leaf (7536212089135922127501771436861511)) (.leaf (375108925544851905130067382348072))))
def endpoint1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (998508166564026539113656878423))))
def endpoint1DataPart16 : Table Int := (.fork (.fork (.fork endpoint1DataPart9 endpoint1DataPart10) (.fork endpoint1DataPart11 endpoint1DataPart12)) (.fork (.fork endpoint1DataPart13 endpoint1DataPart14) (.fork (.leaf (0)) endpoint1DataPart15)))
def endpoint1DataTree : Table Int := (.fork endpoint1DataPart8 endpoint1DataPart16)
def endpoint1Data := endpoint1DataTree.get

def endpoint1Factor (i j : Nat) : Int := endpoint1Data (i*8+j)
noncomputable def endpoint1Value : ℝ := ((-2716118067585013074035436334943047552617410709529085283502131390563:ℝ)/1684996666696914987166688442938726917102321526408785780068975640576)
theorem endpoint1_floor (P : Preset) : endpoint1Value≤(L P).eval cut1 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 67108864 43367883
    696898287454081973172991196020261297061888 5192296858534827628530496329220096 (-50508200022854040778421481338445256721133264502605398580502800442506) 20408660199200727152397599222096294 overhead endpoint1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((43367883:Int):ℝ)/((67108864:Int):ℝ)=cut1 := by norm_num [cut1]
  rw [price] at estimate
  exact (by norm_num [endpoint1Value,cut1,overhead] : endpoint1Value≤_).trans estimate

def endpoint2DataPart0 : Table Int := (.fork (.fork (.leaf (10662703565993229078707268273669388)) (.leaf (1287245904606661450983250818565405))) (.fork (.leaf (-3379334066396473408832074025141949)) (.leaf (-956792810871026471189696743583814))))
def endpoint2DataPart1 : Table Int := (.fork (.fork (.leaf (2529729817421630213124883248817545)) (.leaf (918834488512547270198575549138612))) (.fork (.leaf (2591634722335689386029737623327939)) (.leaf (-4278879536413736267086539211505007))))
def endpoint2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8519183139579787926551522603528918))) (.fork (.leaf (0)) (.leaf (-3113736194089706305772764109325319))))
def endpoint2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1133610746618980518116756788538205))) (.fork (.leaf (0)) (.leaf (-5311278529631198507864436151707431))))
def endpoint2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2566495898290125902566809034571419))) (.fork (.leaf (7084864355947659030405340062870737)) (.leaf (-2881171367997658813709189095285344))))
def endpoint2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1202684961479324260194181530995933))) (.fork (.leaf (-3067561545454436030976074409500508)) (.leaf (-1164462675737761519758078274117248))))
def endpoint2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2982796416349879135506229533666305))))
def endpoint2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-7652071759529600345888877784609142))))
def endpoint2DataPart8 : Table Int := (.fork (.fork (.fork endpoint2DataPart0 endpoint2DataPart1) (.fork endpoint2DataPart2 endpoint2DataPart3)) (.fork (.fork endpoint2DataPart4 endpoint2DataPart5) (.fork endpoint2DataPart6 endpoint2DataPart7)))
def endpoint2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1063938124214519841936889453070600))) (.fork (.leaf (4335967487947407172169476917790553)) (.leaf (-1549182863065527195945823614842007))))
def endpoint2DataPart10 : Table Int := (.fork (.fork (.leaf (6635465551634411277427980848346028)) (.leaf (-4440967205351841113370691013938347))) (.fork (.leaf (444130425775540572075510961150317)) (.leaf (1341335760843956545475622001416282))))
def endpoint2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (9230034089403499760435615812671701))))
def endpoint2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5162840295921786829525571461604646))) (.fork (.leaf (0)) (.leaf (1420958250385274592410100863389230))))
def endpoint2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1140730106815957734568461224233870))) (.fork (.leaf (0)) (.leaf (1290264892208733136714635114536921))))
def endpoint2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2613412725510829858988006838334730))) (.fork (.leaf (8180653210234610968823044488388730)) (.leaf (-71191240952820136092276533942843))))
def endpoint2DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (37826742779026717908329153994279))))
def endpoint2DataPart16 : Table Int := (.fork (.fork (.fork endpoint2DataPart9 endpoint2DataPart10) (.fork endpoint2DataPart11 endpoint2DataPart12)) (.fork (.fork endpoint2DataPart13 endpoint2DataPart14) (.fork (.leaf (0)) endpoint2DataPart15)))
def endpoint2DataTree : Table Int := (.fork endpoint2DataPart8 endpoint2DataPart16)
def endpoint2Data := endpoint2DataTree.get

def endpoint2Factor (i j : Nat) : Int := endpoint2Data (i*8+j)
noncomputable def endpoint2Value : ℝ := ((-6181094104567381074633237605398400376164387989363290858642621143405:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
theorem endpoint2_floor (P : Preset) : endpoint2Value≤(L P).eval cut2 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 2
    46768052394588893382517914646921056628989841375232 5192296858534827628530496329220096 (-34181946306638460970391079098085408367689648301152350050108984506307) 22963146515476466158072870533495575 overhead endpoint2Factor (by decide) (by decide) (by decide) (by decide)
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
noncomputable def dual0Price : ℝ := ((5298117502078881:ℝ)/18014398509481984)
def dual0DataPart0 : Table Int := (.fork (.fork (.leaf (8030960022941839187410135853447840)) (.leaf (1080505934155011795013589462322355))) (.fork (.leaf (-968064829509221796491193999163865)) (.leaf (-741757913682715804587801663750516))))
def dual0DataPart1 : Table Int := (.fork (.fork (.leaf (791633423279430849538153291701295)) (.leaf (-106722316106950166511778058671000))) (.fork (.leaf (657331473113429064585872289611889)) (.leaf (-753447999445517363713219899351441))))
def dual0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6697247436365006812838652291807166))) (.fork (.leaf (0)) (.leaf (132602130044177809544035650150822))))
def dual0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-315337065484314374336227626593610))) (.fork (.leaf (0)) (.leaf (-1170538153590616246991636684683107))))
def dual0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1876099441434489276773010541732950))) (.fork (.leaf (5740122156682323312603381884313625)) (.leaf (184501236770682029635993794186917))))
def dual0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3080665861939690578008777613723456))) (.fork (.leaf (1297056119738384998196636251001039)) (.leaf (-261665786270946690908069472126126))))
def dual0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6147677182179841781950472210073530))))
def dual0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2394004562611689439013344567702848))))
def dual0DataPart8 : Table Int := (.fork (.fork (.fork dual0DataPart0 dual0DataPart1) (.fork dual0DataPart2 dual0DataPart3)) (.fork (.fork dual0DataPart4 dual0DataPart5) (.fork dual0DataPart6 dual0DataPart7)))
def dual0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-579251382444106915464898420682891))) (.fork (.leaf (2435344928433500482084660746390180)) (.leaf (-1291415254390299027805514919830029))))
def dual0DataPart10 : Table Int := (.fork (.fork (.leaf (5104052854232022030234154158271547)) (.leaf (-2060975363430039270111636974477818))) (.fork (.leaf (-687848533849116186814574592552756)) (.leaf (1150131208177946957027942041144049))))
def dual0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2079106845542163860424461462802701))))
def dual0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2020151921543545534135966364274548))) (.fork (.leaf (0)) (.leaf (7175135337666084258587292877703181))))
def dual0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-776788397616112516682634495105710))) (.fork (.leaf (0)) (.leaf (148059741573515348907293663874754))))
def dual0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3089872488362761737542860233798865))) (.fork (.leaf (7381173564064574819425704660491452)) (.leaf (538344460671712567447516541792937))))
def dual0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (14202420651672777002592824377421))))
def dual0DataPart16 : Table Int := (.fork (.fork (.fork dual0DataPart9 dual0DataPart10) (.fork dual0DataPart11 dual0DataPart12)) (.fork (.fork dual0DataPart13 dual0DataPart14) (.fork (.leaf (0)) dual0DataPart15)))
def dual0DataTree : Table Int := (.fork dual0DataPart8 dual0DataPart16)
def dual0Data := dual0DataTree.get

def dual0Factor (i j : Nat) : Int := dual0Data (i*8+j)
noncomputable def dual0Value : ℝ := ((-7089862659954966010231831579490155478361709816485515861683616619893:ℝ)/3369993333393829974333376885877453834204643052817571560137951281152)
theorem dual0_floor (P : Preset) : dual0Value≤(L P).eval dual0Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 18014398509481984 5298117502078881
    2596148429267413814265248164610048 5192296858534827628530496329220096 (-59927546914037764753419405512415817664853060586002664347072539331383) 19511773726446421248390722661507185 overhead dual0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((5298117502078881:Int):ℝ)/((18014398509481984:Int):ℝ)=dual0Price := by norm_num [dual0Price]
  rw [price] at estimate
  exact (by norm_num [dual0Value,dual0Price,overhead] : dual0Value≤_).trans estimate

theorem exclude0 (P : Preset) : ¬ (Covers L P w0 lower ∧ Covers L P w1 lower) := by
  have price : (1-((278848289583099:ℝ)/612663368730842))*w0+((278848289583099:ℝ)/612663368730842)*w1=dual0Price := by norm_num [w0,w1,dual0Price]
  have gap : (1-((278848289583099:ℝ)/612663368730842))*cap0+((278848289583099:ℝ)/612663368730842)*cap1+lower<dual0Value := by norm_num [cap0,cap1,lower,dual0Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((278848289583099:ℝ)/612663368730842))
    (by rw [price]; exact dual0_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap0_value] using l v0Preset,by simpa only [cap1_value] using r v1Preset⟩
noncomputable def dual1Price : ℝ := ((1378749532493229:ℝ)/1125899906842624)
def dual1DataPart0 : Table Int := (.fork (.fork (.leaf (9308341598431504342591890240878136)) (.leaf (1228029137587948621998356103633759))) (.fork (.leaf (-2491082348395984520192795355973264)) (.leaf (-888710720242229715760361342327657))))
def dual1DataPart1 : Table Int := (.fork (.fork (.leaf (1891051834159157481753902607391585)) (.leaf (532239605037115266272401469533387))) (.fork (.leaf (1877060264977671220917947396179959)) (.leaf (-2968956294327915985951982641852107))))
def dual1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7404798175608883979522828779719738))) (.fork (.leaf (0)) (.leaf (-1812423896688283879398195005475555))))
def dual1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (410591758221083197833304553923712))) (.fork (.leaf (0)) (.leaf (-3775318149592003799524630332250570))))
def dual1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2520603619965931854033074958953441))) (.fork (.leaf (6079141898519121472147896698171476)) (.leaf (-1671613162230495940655871472097699))))
def dual1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2207451361664018285833777131888101))) (.fork (.leaf (-1440256706244113560292031287340152)) (.leaf (-754151124426045150577599658829092))))
def dual1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2997771729043331773697134707806891))))
def dual1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-7211197298332013993429066170521987))))
def dual1DataPart8 : Table Int := (.fork (.fork (.fork dual1DataPart0 dual1DataPart1) (.fork dual1DataPart2 dual1DataPart3)) (.fork (.fork dual1DataPart4 dual1DataPart5) (.fork dual1DataPart6 dual1DataPart7)))
def dual1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (419476853096800420691748657890657))) (.fork (.leaf (3756951010382228817589138005079519)) (.leaf (-1519298782412500428995095899506089))))
def dual1DataPart10 : Table Int := (.fork (.fork (.leaf (5601024258032465106351518188306603)) (.leaf (-3683571615981886975488171186658519))) (.fork (.leaf (49007820373521652863988517797780)) (.leaf (1243035778310604069717359716497554))))
def dual1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7737696330826776909370666079871177))))
def dual1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3735468010513217340851720595139701))) (.fork (.leaf (0)) (.leaf (2426637717945947083505946430181783))))
def dual1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-895592790957731801911847427859211))) (.fork (.leaf (0)) (.leaf (1148284302267920150549140587338193))))
def dual1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2435037564479172146353831553160290))) (.fork (.leaf (7814237894082950761779027970941026)) (.leaf (179171179524069737241977003412446))))
def dual1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (12764247727366302346504809550099))))
def dual1DataPart16 : Table Int := (.fork (.fork (.fork dual1DataPart9 dual1DataPart10) (.fork dual1DataPart11 dual1DataPart12)) (.fork (.fork dual1DataPart13 dual1DataPart14) (.fork (.leaf (0)) dual1DataPart15)))
def dual1DataTree : Table Int := (.fork dual1DataPart8 dual1DataPart16)
def dual1Data := dual1DataTree.get

def dual1Factor (i j : Nat) : Int := dual1Data (i*8+j)
noncomputable def dual1Value : ℝ := ((-869984438326335196956304329246873248662823722348420979097501115339:ℝ)/842498333348457493583344221469363458551160763204392890034487820288)
theorem dual1_floor (P : Preset) : dual1Value≤(L P).eval dual1Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1125899906842624 1378749532493229
    41538374868278621028243970633760768 5192296858534827628530496329220096 (-41199473500467215375572373026690717000796649782274549176823778740576) 23583154535139573964021878198038528 overhead dual1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((1378749532493229:Int):ℝ)/((1125899906842624:Int):ℝ)=dual1Price := by norm_num [dual1Price]
  rw [price] at estimate
  exact (by norm_num [dual1Value,dual1Price,overhead] : dual1Value≤_).trans estimate

theorem exclude1 (P : Preset) : ¬ (Covers L P w1 lower ∧ Covers L P w2 lower) := by
  have price : (1-((5209694257002833:ℝ)/12192150610575787))*w1+((5209694257002833:ℝ)/12192150610575787)*w2=dual1Price := by norm_num [w1,w2,dual1Price]
  have gap : (1-((5209694257002833:ℝ)/12192150610575787))*cap1+((5209694257002833:ℝ)/12192150610575787)*cap2+lower<dual1Value := by norm_num [cap1,cap2,lower,dual1Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((5209694257002833:ℝ)/12192150610575787))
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

end SpectralMenus.DenseRay5400K2
