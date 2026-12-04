import SingleSiteRay

namespace SpectralMenus.DenseRay5400K4
open PackedBand PackedTrace PivotBox ArchiveModel
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
-- NPZ SHA-256 44865d16564e16c92414d6c098af433dc10d530be10a58203180829dd7745cd4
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
noncomputable def upper : ℝ := ((6145897589708545:ℝ)/288230376151711744)
noncomputable def lower : ℝ := ((1535753821486757:ℝ)/72057594037927936)
noncomputable def duration : ℝ := ((2:ℝ)/1)
noncomputable def cut0 : ℝ := ((0:ℝ)/1)
noncomputable def cut1 : ℝ := ((18856867:ℝ)/67108864)
noncomputable def cut2 : ℝ := ((5835051596481409:ℝ)/9007199254740992)
noncomputable def cut3 : ℝ := ((2651504640402087:ℝ)/2251799813685248)
noncomputable def cut4 : ℝ := ((2:ℝ)/1)
noncomputable def w0 : ℝ := ((0:ℝ)/1)
noncomputable def w1 : ℝ := ((5060567928530989:ℝ)/18014398509481984)
noncomputable def w2 : ℝ := ((729155278862999:ℝ)/1125899906842624)
noncomputable def w3 : ℝ := ((5301014706371593:ℝ)/4503599627370496)
noncomputable def w4 : ℝ := ((9003117908576111:ℝ)/4503599627370496)
def u0DataPart0 : Table Int := (.fork (.fork (.leaf (-5389162964354567)) (.leaf (427437578082928))) (.fork (.leaf (-32657023037795316)) (.leaf (400792551447960))))
def u0DataPart1 : Table Int := (.fork (.fork (.leaf (35038924622731152)) (.leaf (47005142753822984))) (.fork (.leaf (21770434729355708)) (.leaf (-13611310646115538))))
def u0DataTree : Table Int := (.fork u0DataPart0 u0DataPart1)
def u0Data := u0DataTree.get

def u0 (i _ : Nat) : Int := u0Data i
noncomputable def u0Line : Line := ⟨((-496154355676857222630927538396569593386555183688765:ℝ)/187072209578355535895365693873468950758314995613696),((182424299213118494713374238535880754510657223464555:ℝ)/93536104789177767947682846936734475379157497806848)⟩
theorem u0_ray : ∃ P : Preset, P.val*basis 8 1 u0 1=basis 8 1 u0 1 ∧ L P=u0Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u0
    (g:=(5192296858534826583957569153634197)) (ta:=(7938469690829715562094840614345113494184882939020240)) (tc:=(4626337683239801682427595240891828627217750703659904)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u0Line,base,overhead]
noncomputable def u0Preset := Classical.choose u0_ray
theorem u0_line : L u0Preset=u0Line := (Classical.choose_spec u0_ray).2
theorem u0_span : u0Preset.val*basis 8 1 u0 1=basis 8 1 u0 1 := (Classical.choose_spec u0_ray).1

def basisScale0 : Int := 72057594037927936
theorem archived_span0 : u0Preset.val*basis 8 1 u0 basisScale0=basis 8 1 u0 basisScale0 := RayTrace.fix_scaled u0_span _
def u1DataPart0 : Table Int := (.fork (.fork (.leaf (6812543432622788)) (.leaf (424039259201680))) (.fork (.leaf (13784934236327876)) (.leaf (4340519771621086))))
def u1DataPart1 : Table Int := (.fork (.fork (.leaf (-19545983202618788)) (.leaf (-23238108673612528))) (.fork (.leaf (-9694457904325888)) (.leaf (5155721616693843))))
def u1DataTree : Table Int := (.fork u1DataPart0 u1DataPart1)
def u1Data := u1DataTree.get

def u1 (i _ : Nat) : Int := u1Data i
noncomputable def u1Line : Line := ⟨((-233750562768588692734084444551797359561957813250467:ℝ)/93536104789177767192542138843150724052483814981632),((32859486733778086278383215643505567604319605875939:ℝ)/23384026197294441798135534710787681013120953745408)⟩
theorem u1_ray : ∃ P : Preset, P.val*basis 8 1 u1 1=basis 8 1 u1 1 ∧ L P=u1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u1
    (g:=(1298074214633706635509709776443037)) (ta:=(1870004502148709541872675556414378876495662506003736)) (tc:=(748693602585901226252829549616193809691607743231872)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u1Line,base,overhead]
noncomputable def u1Preset := Classical.choose u1_ray
theorem u1_line : L u1Preset=u1Line := (Classical.choose_spec u1_ray).2
theorem u1_span : u1Preset.val*basis 8 1 u1 1=basis 8 1 u1 1 := (Classical.choose_spec u1_ray).1

def basisScale1 : Int := 36028797018963968
theorem archived_span1 : u1Preset.val*basis 8 1 u1 basisScale1=basis 8 1 u1 basisScale1 := RayTrace.fix_scaled u1_span _
def u2DataPart0 : Table Int := (.fork (.fork (.leaf (-9624174129014612)) (.leaf (-3311078135832759))) (.fork (.leaf (-10090509118876724)) (.leaf (-8188762827397736))))
def u2DataPart1 : Table Int := (.fork (.fork (.leaf (19784979782101636)) (.leaf (23296136532675056))) (.fork (.leaf (8607163523128272)) (.leaf (-4168137639754728))))
def u2DataTree : Table Int := (.fork u2DataPart0 u2DataPart1)
def u2Data := u2DataTree.get

def u2 (i _ : Nat) : Int := u2Data i
noncomputable def u2Line : Line := ⟨((-26252301765159506119182011797512803028856898711657:ℝ)/11692013098647224823558643656252703660211357876224),((23701033404642436471769465286692242277047442192179:ℝ)/23384026197294449647117287312505407320422715752448)⟩
theorem u2_ray : ∃ P : Preset, P.val*basis 8 1 u2 1=basis 8 1 u2 1 ∧ L P=u2Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u2
    (g:=(1298074214633707071215722856500097)) (ta:=(1680147312970208391627648755040819393846841517546048)) (tc:=(455623096053560330801295205816302391872520044700672)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u2Line,base,overhead]
noncomputable def u2Preset := Classical.choose u2_ray
theorem u2_line : L u2Preset=u2Line := (Classical.choose_spec u2_ray).2
theorem u2_span : u2Preset.val*basis 8 1 u2 1=basis 8 1 u2 1 := (Classical.choose_spec u2_ray).1

def basisScale2 : Int := 36028797018963968
theorem archived_span2 : u2Preset.val*basis 8 1 u2 basisScale2=basis 8 1 u2 basisScale2 := RayTrace.fix_scaled u2_span _
def u3DataPart0 : Table Int := (.fork (.fork (.leaf (10555962913439728)) (.leaf (8216827608376761))) (.fork (.leaf (5065581843180106)) (.leaf (11317266987858102))))
def u3DataPart1 : Table Int := (.fork (.fork (.leaf (-17989218455635858)) (.leaf (-23611829929952448))) (.fork (.leaf (-8041628668682630)) (.leaf (4426134797204454))))
def u3DataTree : Table Int := (.fork u3DataPart0 u3DataPart1)
def u3Data := u3DataTree.get

def u3 (i _ : Nat) : Int := u3Data i
noncomputable def u3Line : Line := ⟨((-180690128958760877283795746698858411760806213660153:ℝ)/93536104789177774742639481957136284053991791263744),((17474240603011133097221783631532641844791941274849:ℝ)/23384026197294443685659870489284071013497947815936)⟩
theorem u3_ray : ∃ P : Preset, P.val*basis 8 1 u3 1=basis 8 1 u3 1 ∧ L P=u3Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u3
    (g:=(1298074214633706740288358632522629)) (ta:=(1445521031670087018270365973590867294086449709281224)) (tc:=(256365726401358700013286346188514307613787002458176)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u3Line,base,overhead]
noncomputable def u3Preset := Classical.choose u3_ray
theorem u3_line : L u3Preset=u3Line := (Classical.choose_spec u3_ray).2
theorem u3_span : u3Preset.val*basis 8 1 u3 1=basis 8 1 u3 1 := (Classical.choose_spec u3_ray).1

def basisScale3 : Int := 36028797018963968
theorem archived_span3 : u3Preset.val*basis 8 1 u3 basisScale3=basis 8 1 u3 basisScale3 := RayTrace.fix_scaled u3_span _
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
def v1DataPart0 : Table Int := (.fork (.fork (.leaf (-153967686201363951)) (.leaf (4433372243472857))) (.fork (.leaf (-486560878564914051)) (.leaf (-67621300586034309))))
def v1DataPart1 : Table Int := (.fork (.fork (.leaf (598554436729464338)) (.leaf (748388169208531925))) (.fork (.leaf (330396492330472137)) (.leaf (-191504715540774302))))
def v1DataTree : Table Int := (.fork v1DataPart0 v1DataPart1)
def v1Data := v1DataTree.get

def v1 (i _ : Nat) : Int := v1Data i
noncomputable def v1Line : Line := ⟨((-124205734410688899040962554089372759741617853915487777:ℝ)/47890485652059026788198715567867980981188376219615232),((39883734718493018042209003180050899951222108972764541:ℝ)/23945242826029513394099357783933990490594188109807616)⟩
theorem v1_ray : ∃ P : Preset, P.val*basis 8 1 v1 1=basis 8 1 v1 1 ∧ L P=v1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v1
    (g:=(1329227995784915871918494422395328774)) (ta:=(1987291750571022384655400865429964155865885662647804432)) (tc:=(966202098747299037209464563205568406945169363745579360)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v1Line,base,overhead]
noncomputable def v1Preset := Classical.choose v1_ray
theorem v1_line : L v1Preset=v1Line := (Classical.choose_spec v1_ray).2
theorem v1_span : v1Preset.val*basis 8 1 v1 1=basis 8 1 v1 1 := (Classical.choose_spec v1_ray).1

noncomputable def cap1 : ℝ := ((-916911449632070936609518300390863785662150650140830642747483157993735:ℝ)/431359146674410236394920009244499607310311761282002395109162057990144)
theorem cap1_value : (L v1Preset).eval w1=cap1 := by
  rw [v1_line]; norm_num [v1Line,w1,cap1,Line.eval]
def v2DataPart0 : Table Int := (.fork (.fork (.leaf (-268468779174884720)) (.leaf (-48264303943133691))) (.fork (.leaf (-389410200071887993)) (.leaf (-200907739967619186))))
def v2DataPart1 : Table Int := (.fork (.fork (.leaf (637199485252937784)) (.leaf (742004375360020799))) (.fork (.leaf (291864133323647409)) (.leaf (-145053418017073956))))
def v2DataTree : Table Int := (.fork v2DataPart0 v2DataPart1)
def v2Data := v2DataTree.get

def v2 (i _ : Nat) : Int := v2Data i
noncomputable def v2Line : Line := ⟨((-22851331115521033172607209897641302203228869736082869:ℝ)/9578097130411805356974465556235702998453336701665280),((28673904427713895579508114766693699590402300452244723:ℝ)/23945242826029513392436163890589257496133341754163200)⟩
theorem v2_ray : ∃ P : Preset, P.val*basis 8 1 v2 1=basis 8 1 v2 1 ∧ L P=v2Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v2
    (g:=(1329227995784915871826168614654964800)) (ta:=(1828106489241682653808576791811304176258309578886629520)) (tc:=(607487529442367118424573558436767569376608951520560736)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v2Line,base,overhead]
noncomputable def v2Preset := Classical.choose v2_ray
theorem v2_line : L v2Preset=v2Line := (Classical.choose_spec v2_ray).2
theorem v2_span : v2Preset.val*basis 8 1 v2 1=basis 8 1 v2 1 := (Classical.choose_spec v2_ray).1

noncomputable def cap2 : ℝ := ((-43413050156407008766913461439594600311577533329175053758433775816363:ℝ)/26959946667150639772809910728203169461650207352900082950919212236800)
theorem cap2_value : (L v2Preset).eval w2=cap2 := by
  rw [v2_line]; norm_num [v2Line,w2,cap2,Line.eval]
def v3DataPart0 : Table Int := (.fork (.fork (.leaf (-329754707004572688)) (.leaf (-176780867478770950))) (.fork (.leaf (-249580765908016048)) (.leaf (-314068272192610330))))
def v3DataPart1 : Table Int := (.fork (.fork (.leaf (612981440183980331)) (.leaf (751645563530177676))) (.fork (.leaf (264454338937435444)) (.leaf (-132874072000345625))))
def v3DataTree : Table Int := (.fork v3DataPart0 v3DataPart1)
def v3Data := v3DataTree.get

def v3 (i _ : Nat) : Int := v3Data i
noncomputable def v3Line : Line := ⟨((-16754526858960710829903890944857697629214637107310945:ℝ)/7981747608676504464359350700085973869089521546559488),((3477149339132257645366302878808921992672225969427143:ℝ)/3990873804338252232179675350042986934544760773279744)⟩
theorem v3_ray : ∃ P : Preset, P.val*basis 8 1 v3 1=basis 8 1 v3 1 ∧ L P=v3Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v3
    (g:=(1329227995784915871861800568135443346)) (ta:=(1608434578460228239670773530706338972404605162301850720)) (tc:=(357535260868915927782331947733390675536069748218411648)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v3Line,base,overhead]
noncomputable def v3Preset := Classical.choose v3_ray
theorem v3_line : L v3Preset=v3Line := (Classical.choose_spec v3_ray).2
theorem v3_span : v3Preset.val*basis 8 1 v3 1=basis 8 1 v3 1 := (Classical.choose_spec v3_ray).1

noncomputable def cap3 : ℝ := ((-19295420676401848630729888279742106462450372908418276629141597090561:ℝ)/17973297778100426515688408402448331390871184520647982332512540033024)
theorem cap3_value : (L v3Preset).eval w3=cap3 := by
  rw [v3_line]; norm_num [v3Line,w3,cap3,Line.eval]
def v4DataPart0 : Table Int := (.fork (.fork (.leaf (-334784497053843777)) (.leaf (-341274995950911719))) (.fork (.leaf (-80926427943191922)) (.leaf (-396618572582024648))))
def v4DataPart1 : Table Int := (.fork (.fork (.leaf (532380212627230500)) (.leaf (751731482397783886))) (.fork (.leaf (253761475014189361)) (.leaf (-154594747559600706))))
def v4DataTree : Table Int := (.fork v4DataPart0 v4DataPart1)
def v4Data := v4DataTree.get

def v4 (i _ : Nat) : Int := v4Data i
noncomputable def v4Line : Line := ⟨((-170480553212165065175111300761827900978456231461269013:ℝ)/95780971304118053635787847352656631249010393576636416),((15820166886685866178993455520507066517733622306533885:ℝ)/23945242826029513408946961838164157812252598394159104)⟩
theorem v4_ray : ∃ P : Preset, P.val*basis 8 1 v4 1=basis 8 1 v4 1 ∧ L P=v4Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v4
    (g:=(1329227995784915872742702016471536431)) (ta:=(1363844425697320521400890406094623207827649851690152104)) (tc:=(196167928129470177394298925531198249292469302464274432)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v4Line,base,overhead]
noncomputable def v4Preset := Classical.choose v4_ray
theorem v4_line : L v4Preset=v4Line := (Classical.choose_spec v4_ray).2
theorem v4_span : v4Preset.val*basis 8 1 v4 1=basis 8 1 v4 1 := (Classical.choose_spec v4_ray).1

noncomputable def cap4 : ℝ := ((-49513211165871349875146069083668016333226031101166207623280995788877:ℝ)/107839786668602559165597666397100549061222405970524078447696579395584)
theorem cap4_value : (L v4Preset).eval w4=cap4 := by
  rw [v4_line]; norm_num [v4Line,w4,cap4,Line.eval]
def endpoint0DataPart0 : Table Int := (.fork (.fork (.leaf (7982891693095377550338726261602208)) (.leaf (977991056332839294856943886118471))) (.fork (.leaf (-363604385183155282436710840204811)) (.leaf (-654546627674294724387959350012993))))
def endpoint0DataPart1 : Table Int := (.fork (.fork (.leaf (351156829892849686511940203395633)) (.leaf (-337464521272232140731126193828588))) (.fork (.leaf (178496993849089865392530312012272)) (.leaf (96675992487952092046753284175554))))
def endpoint0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6972554261143376344940586323623972))) (.fork (.leaf (0)) (.leaf (909023159439441545424264516283486))))
def endpoint0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-139215230283078263771408145391925))) (.fork (.leaf (0)) (.leaf (-175527607977493877447570405711682))))
def endpoint0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1397961676296366260014635362470125))) (.fork (.leaf (6072100445810717466635882026865791)) (.leaf (712851871156254027318657397533047))))
def endpoint0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3267753022206261152582936534234347))) (.fork (.leaf (2106177085118655238608819633667888)) (.leaf (-308940038968122174121305013620652))))
def endpoint0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5765498134231111487355564045432487))))
def endpoint0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2097356635419628882522229379570233))))
def endpoint0DataPart8 : Table Int := (.fork (.fork (.fork endpoint0DataPart0 endpoint0DataPart1) (.fork endpoint0DataPart2 endpoint0DataPart3)) (.fork (.fork endpoint0DataPart4 endpoint0DataPart5) (.fork endpoint0DataPart6 endpoint0DataPart7)))
def endpoint0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-834784630747882423061299884971244))) (.fork (.leaf (1878044638087341668244855421483917)) (.leaf (-1091754233692691438871819719266908))))
def endpoint0DataPart10 : Table Int := (.fork (.fork (.leaf (5492903371571148977849331632368745)) (.leaf (-1389755059828136454423054461021377))) (.fork (.leaf (-947966187199590724124203137052742)) (.leaf (1179864145994368514187394793249828))))
def endpoint0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1792414658958070871353983921468925))))
def endpoint0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2565754530650215192189018963339103))) (.fork (.leaf (0)) (.leaf (7313392431427592804050422901763969))))
def endpoint0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-562791826568818479785470817971907))) (.fork (.leaf (0)) (.leaf (-429883670332518177885990477434327))))
def endpoint0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3287992993586780555492503301984609))) (.fork (.leaf (7409568729350962547517874053356166)) (.leaf (782531524246787443317146071819944))))
def endpoint0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (854513352704441584088098072372))))
def endpoint0DataPart16 : Table Int := (.fork (.fork (.fork endpoint0DataPart9 endpoint0DataPart10) (.fork endpoint0DataPart11 endpoint0DataPart12)) (.fork (.fork endpoint0DataPart13 endpoint0DataPart14) (.fork (.leaf (0)) endpoint0DataPart15)))
def endpoint0DataTree : Table Int := (.fork endpoint0DataPart8 endpoint0DataPart16)
def endpoint0Data := endpoint0DataTree.get

def endpoint0Factor (i j : Nat) : Int := endpoint0Data (i*8+j)
noncomputable def endpoint0Value : ℝ := ((-72078241603999915222284588843718365380117900427051360571440122802463:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint0_floor (P : Preset) : endpoint0Value≤(L P).eval cut0 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 0
    46768052394588893382517914646921056628989841375232 5192296858534827628530496329220096 (-72078241603999915222284588843718342917372079554197192908046510288107) 22462745820872854167663393612514356 overhead endpoint0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((0:Int):ℝ)/((1:Int):ℝ)=cut0 := by norm_num [cut0]
  rw [price] at estimate
  exact (by norm_num [endpoint0Value,cut0,overhead] : endpoint0Value≤_).trans estimate

def endpoint1DataPart0 : Table Int := (.fork (.fork (.leaf (8022587952067881237566387697206419)) (.leaf (1076795848523787834628991402180356))) (.fork (.leaf (-941994296690844664751489704208664)) (.leaf (-738463910263204576888851946071965))))
def endpoint1DataPart1 : Table Int := (.fork (.fork (.leaf (772702474560554219431723763089925)) (.leaf (-117044043396319172031641434070639))) (.fork (.leaf (636594177398711522232358006667375)) (.leaf (-716309859000020899431166272233983))))
def endpoint1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6702059754077838064445776818815175))) (.fork (.leaf (0)) (.leaf (165432090114566331984026669297748))))
def endpoint1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-312884413284628423889440497620258))) (.fork (.leaf (0)) (.leaf (-1126238702804094564458075452256397))))
def endpoint1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1857187048198485466600495863770687))) (.fork (.leaf (5748900414177376675934271627952292)) (.leaf (209656257377073693107713158153372))))
def endpoint1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3089088158217323991121756934466555))) (.fork (.leaf (1335858975171830354435590613679887)) (.leaf (-260383229848567802921487560082645))))
def endpoint1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6184071478754084060699633239546877))))
def endpoint1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2184837582894006215620207588118910))))
def endpoint1DataPart8 : Table Int := (.fork (.fork (.fork endpoint1DataPart0 endpoint1DataPart1) (.fork endpoint1DataPart2 endpoint1DataPart3)) (.fork (.fork endpoint1DataPart4 endpoint1DataPart5) (.fork endpoint1DataPart6 endpoint1DataPart7)))
def endpoint1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-592354382015207399868704593875014))) (.fork (.leaf (2410715910702843190059923007669901)) (.leaf (-1284111212198415493613068297906815))))
def endpoint1DataPart10 : Table Int := (.fork (.fork (.leaf (5112944793410327447505427961339915)) (.leaf (-2031355874788377076710453000289895))) (.fork (.leaf (-699870997924512188270597632736448)) (.leaf (1150552154970477589130538378705532))))
def endpoint1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1889364396747843872234711510787085))))
def endpoint1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2023924377061858244664028481724177))) (.fork (.leaf (0)) (.leaf (7242339063193749879139944462998673))))
def endpoint1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-770737412452871831105813405658766))) (.fork (.leaf (0)) (.leaf (123718622544437533367249380578664))))
def endpoint1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3101461792179229177590852539660975))) (.fork (.leaf (7377823872867827534378534225499132)) (.leaf (546591034261555745861072833631558))))
def endpoint1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6179001364661837719660555980))))
def endpoint1DataPart16 : Table Int := (.fork (.fork (.fork endpoint1DataPart9 endpoint1DataPart10) (.fork endpoint1DataPart11 endpoint1DataPart12)) (.fork (.fork endpoint1DataPart13 endpoint1DataPart14) (.fork (.leaf (0)) endpoint1DataPart15)))
def endpoint1DataTree : Table Int := (.fork endpoint1DataPart8 endpoint1DataPart16)
def endpoint1Data := endpoint1DataTree.get

def endpoint1Factor (i j : Nat) : Int := endpoint1Data (i*8+j)
noncomputable def endpoint1Value : ℝ := ((-57303765642219404708996991179421711794019913428587283501128689335963:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint1_floor (P : Preset) : endpoint1Value≤(L P).eval cut1 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 67108864 18856867
    696898287454081973172991196020261297061888 5192296858534827628530496329220096 (-60369323989450556473672991699489239398064016723070895239284447433822) 20383588699357645381263468922956349 overhead endpoint1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((18856867:Int):ℝ)/((67108864:Int):ℝ)=cut1 := by norm_num [cut1]
  rw [price] at estimate
  exact (by norm_num [endpoint1Value,cut1,overhead] : endpoint1Value≤_).trans estimate

def endpoint2DataPart0 : Table Int := (.fork (.fork (.leaf (8401325348026557177351211562825058)) (.leaf (1157460688983546049875185629348857))) (.fork (.leaf (-1622820053311545778133215711164200)) (.leaf (-813826334552150343565029989436850))))
def endpoint2DataPart1 : Table Int := (.fork (.fork (.leaf (1265553652609520142270391642517227)) (.leaf (160937472818691045379896783215107))) (.fork (.leaf (1180083059732224572278406299488127)) (.leaf (-1696928936277721804120799392111746))))
def endpoint2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6774991630018425070800197782796929))) (.fork (.leaf (0)) (.leaf (-683865648373733345431781531911579))))
def endpoint2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-192729957570972686670682385494881))) (.fork (.leaf (0)) (.leaf (-2294901803907132438917534978219014))))
def endpoint2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2270200590081090978269828703602374))) (.fork (.leaf (5675825616167449126176295748278588)) (.leaf (-527661925219414660648181604207417))))
def endpoint2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2824624611106739788957204900642388))) (.fork (.leaf (210443296034081336943021147583093)) (.leaf (-387754768965771389152027067173580))))
def endpoint2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4338810832075444526933320736826694))))
def endpoint2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-6011847344618305458092555233408607))))
def endpoint2DataPart8 : Table Int := (.fork (.fork (.fork endpoint2DataPart0 endpoint2DataPart1) (.fork endpoint2DataPart2 endpoint2DataPart3)) (.fork (.fork endpoint2DataPart4 endpoint2DataPart5) (.fork endpoint2DataPart6 endpoint2DataPart7)))
def endpoint2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-194833109162725737097182989190379))) (.fork (.leaf (3044936701131409218296327607886968)) (.leaf (-1433525848899091051679164602217868))))
def endpoint2DataPart10 : Table Int := (.fork (.fork (.leaf (5087842785624880110351868434548885)) (.leaf (-2798234364979518828671606715839711))) (.fork (.leaf (-372135931703645117971717668034439)) (.leaf (1165317299963718017516879675482949))))
def endpoint2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5707912829875734280337203585965806))))
def endpoint2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2442277974710506123889222672173682))) (.fork (.leaf (0)) (.leaf (4585653744043956070422125486150956))))
def endpoint2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-853247588900781597720603306377768))) (.fork (.leaf (0)) (.leaf (699998835943826156468427592683690))))
def endpoint2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2757239664444711224899828806616759))) (.fork (.leaf (7537030288022069735681497236434248)) (.leaf (374532318200310392756855660466649))))
def endpoint2DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (956208986673109495372109546657))))
def endpoint2DataPart16 : Table Int := (.fork (.fork (.fork endpoint2DataPart9 endpoint2DataPart10) (.fork endpoint2DataPart11 endpoint2DataPart12)) (.fork (.fork endpoint2DataPart13 endpoint2DataPart14) (.fork (.leaf (0)) endpoint2DataPart15)))
def endpoint2DataTree : Table Int := (.fork endpoint2DataPart8 endpoint2DataPart16)
def endpoint2Data := endpoint2DataTree.get

def endpoint2Factor (i j : Nat) : Int := endpoint2Data (i*8+j)
noncomputable def endpoint2Value : ℝ := ((-21703282731382791226959045205792657948364057620520289939532977284797:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
theorem endpoint2_floor (P : Preset) : endpoint2Value≤(L P).eval cut2 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 9007199254740992 5835051596481409
    5192296858534827628530496329220096 5192296858534827628530496329220096 (-50474212725851374137822736420113040471299773939653415830165265695593) 20130533301091301547158018994899473 overhead endpoint2Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((5835051596481409:Int):ℝ)/((9007199254740992:Int):ℝ)=cut2 := by norm_num [cut2]
  rw [price] at estimate
  exact (by norm_num [endpoint2Value,cut2,overhead] : endpoint2Value≤_).trans estimate

def endpoint3DataPart0 : Table Int := (.fork (.fork (.leaf (9228055765622594825937006242733082)) (.leaf (1223618963402656308047802512115329))) (.fork (.leaf (-2428258994306820350894904093976044)) (.leaf (-883749643278369660915901204246628))))
def endpoint3DataPart1 : Table Int := (.fork (.fork (.leaf (1845859196547982722730712727340203)) (.leaf (505012280059870803925263805587643))) (.fork (.leaf (1826547110026988023134784960865532)) (.leaf (-2876456673164648463786190738210108))))
def endpoint3DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7341691522256727463328561370505062))) (.fork (.leaf (0)) (.leaf (-1726553788348149898433314965930437))))
def endpoint3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (357681692527119546726599489969808))) (.fork (.leaf (0)) (.leaf (-3668337492223488355686957942874487))))
def endpoint3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2511844461830896423984503991974900))) (.fork (.leaf (6029899606919796977845493606537905)) (.leaf (-1584674536187969841910819572680397))))
def endpoint3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2266195747309115586847305835242217))) (.fork (.leaf (-1319137417930450449092181890274849)) (.leaf (-724175802530920399266822979900300))))
def endpoint3DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3033307628431380808511988055269744))))
def endpoint3DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-7170962946070141769228890394600936))))
def endpoint3DataPart8 : Table Int := (.fork (.fork (.fork endpoint3DataPart0 endpoint3DataPart1) (.fork endpoint3DataPart2 endpoint3DataPart3)) (.fork (.fork endpoint3DataPart4 endpoint3DataPart5) (.fork endpoint3DataPart6 endpoint3DataPart7)))
def endpoint3DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (373356700425442874676648330077733))) (.fork (.leaf (3710666734346601785854125749661716)) (.leaf (-1515889611150576689986561007808478))))
def endpoint3DataPart10 : Table Int := (.fork (.fork (.leaf (5545654060728250741465412202324457)) (.leaf (-3624654821165098026097093349499175))) (.fork (.leaf (19443352014588360814802618042088)) (.leaf (1236277940107903190023476405205131))))
def endpoint3DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7627196984533688676374762660859697))))
def endpoint3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3633640253466261294090106711206224))) (.fork (.leaf (0)) (.leaf (2522919869772362835467433410479060))))
def endpoint3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-888305642195803081268106472939740))) (.fork (.leaf (0)) (.leaf (1128082900838277737566442980027249))))
def endpoint3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2444812808977570853864527041617871))) (.fork (.leaf (7793112400840088614397489798748401)) (.leaf (195142175833711483338393521352368))))
def endpoint3DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1384115724054925558109665904596))))
def endpoint3DataPart16 : Table Int := (.fork (.fork (.fork endpoint3DataPart9 endpoint3DataPart10) (.fork endpoint3DataPart11 endpoint3DataPart12)) (.fork (.fork endpoint3DataPart13 endpoint3DataPart14) (.fork (.leaf (0)) endpoint3DataPart15)))
def endpoint3DataTree : Table Int := (.fork endpoint3DataPart8 endpoint3DataPart16)
def endpoint3Data := endpoint3DataTree.get

def endpoint3Factor (i j : Nat) : Int := endpoint3Data (i*8+j)
noncomputable def endpoint3Value : ℝ := ((-1808295562119495997531529672117095586032040601248739178448796280459:ℝ)/1684996666696914987166688442938726917102321526408785780068975640576)
theorem endpoint3_floor (P : Preset) : endpoint3Value≤(L P).eval cut3 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 2251799813685248 2651504640402087
    20769187434139310514121985316880384 5192296858534827628530496329220096 (-41779161766569797040611261092423421415254487395166167569011831903109) 30238818350552432661068829022213419 overhead endpoint3Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((2651504640402087:Int):ℝ)/((2251799813685248:Int):ℝ)=cut3 := by norm_num [cut3]
  rw [price] at estimate
  exact (by norm_num [endpoint3Value,cut3,overhead] : endpoint3Value≤_).trans estimate

def endpoint4DataPart0 : Table Int := (.fork (.fork (.leaf (10662713104505726235290151237186788)) (.leaf (1287244753078806611130012315987001))) (.fork (.leaf (-3379331043355347903097559989135501)) (.leaf (-956791954955642250044289997900972))))
def endpoint4DataPart1 : Table Int := (.fork (.fork (.leaf (2529727554408526380354311827326875)) (.leaf (918833666553429961501029136094963))) (.fork (.leaf (2591632403944493376276100095583866)) (.leaf (-4278875708668815074072490440526645))))
def endpoint4DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8519197194748758636341494475902417))) (.fork (.leaf (0)) (.leaf (-3113735415651751527225256317648857))))
def endpoint4DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1133612645081971321009905858781163))) (.fork (.leaf (0)) (.leaf (-5311274385201156086342124370536978))))
def endpoint4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2566489206992399265852913673891879))) (.fork (.leaf (7084888038755051965317008411233310)) (.leaf (-2881165651847778290982406213833035))))
def endpoint4DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1202665065598197641331275149163696))) (.fork (.leaf (-3067553114040455752430321952200999)) (.leaf (-1164448903234117155269957943586793))))
def endpoint4DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2983028398496394890242720034241889))))
def endpoint4DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-7651358701081168398674079672628245))))
def endpoint4DataPart8 : Table Int := (.fork (.fork (.fork endpoint4DataPart0 endpoint4DataPart1) (.fork endpoint4DataPart2 endpoint4DataPart3)) (.fork (.fork endpoint4DataPart4 endpoint4DataPart5) (.fork endpoint4DataPart6 endpoint4DataPart7)))
def endpoint4DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1063936406251550017293620697982057))) (.fork (.leaf (4335954603255917180707489621132747)) (.leaf (-1549179735715706708286165926749869))))
def endpoint4DataPart10 : Table Int := (.fork (.fork (.leaf (6635481742066563121216328976077752)) (.leaf (-4440955742756011781071984189263473))) (.fork (.leaf (444131109846129384459651424825730)) (.leaf (1341329569414383715952450369467666))))
def endpoint4DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (9229972523959668548180537723220548))))
def endpoint4DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5162872586704969407146367221999395))) (.fork (.leaf (0)) (.leaf (1420935179013359835158017698022432))))
def endpoint4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1140732255428107337629711969764661))) (.fork (.leaf (0)) (.leaf (1290266853052698639800500225028492))))
def endpoint4DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2613415951194720553590097500126028))) (.fork (.leaf (8180669501683468925921245856262567)) (.leaf (-71186935953638077046124434770759))))
def endpoint4DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (112863460557780416466022074142979))))
def endpoint4DataPart16 : Table Int := (.fork (.fork (.fork endpoint4DataPart9 endpoint4DataPart10) (.fork endpoint4DataPart11 endpoint4DataPart12)) (.fork (.fork endpoint4DataPart13 endpoint4DataPart14) (.fork (.leaf (0)) endpoint4DataPart15)))
def endpoint4DataTree : Table Int := (.fork endpoint4DataPart8 endpoint4DataPart16)
def endpoint4Data := endpoint4DataTree.get

def endpoint4Factor (i j : Nat) : Int := endpoint4Data (i*8+j)
noncomputable def endpoint4Value : ℝ := ((-12362391621888180774878185884722661845555512930663725920253195498867:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint4_floor (P : Preset) : endpoint4Value≤(L P).eval cut4 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 2
    46768052394588893382517914646921056628989841375232 5192296858534827628530496329220096 (-34182149719391879596002789772011266959789765115806907175993126082116) 25464273135613748745149954345131823 overhead endpoint4Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((2:Int):ℝ)/((1:Int):ℝ)=cut4 := by norm_num [cut4]
  rw [price] at estimate
  exact (by norm_num [endpoint4Value,cut4,overhead] : endpoint4Value≤_).trans estimate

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
theorem segment2 (p : ℝ) (a : cut2≤p) (b : p≤cut3) : Covers L u2Preset p upper := by
  apply covers_between a b
  · intro Q; rw [u2_line]
    exact (by norm_num [u2Line,cut2,endpoint2Value,upper,Line.eval] :
      u2Line.eval cut2≤endpoint2Value+upper).trans (add_le_add_right (endpoint2_floor Q) _)
  · intro Q; rw [u2_line]
    exact (by norm_num [u2Line,cut3,endpoint3Value,upper,Line.eval] :
      u2Line.eval cut3≤endpoint3Value+upper).trans (add_le_add_right (endpoint3_floor Q) _)
theorem segment3 (p : ℝ) (a : cut3≤p) (b : p≤cut4) : Covers L u3Preset p upper := by
  apply covers_between a b
  · intro Q; rw [u3_line]
    exact (by norm_num [u3Line,cut3,endpoint3Value,upper,Line.eval] :
      u3Line.eval cut3≤endpoint3Value+upper).trans (add_le_add_right (endpoint3_floor Q) _)
  · intro Q; rw [u3_line]
    exact (by norm_num [u3Line,cut4,endpoint4Value,upper,Line.eval] :
      u3Line.eval cut4≤endpoint4Value+upper).trans (add_le_add_right (endpoint4_floor Q) _)
noncomputable def saved : Fin 4 → Preset := ![u0Preset,u1Preset,u2Preset,u3Preset]
theorem saved_upper (p : ℝ) (hp : p∈Set.Icc 0 duration) : ∃ i, Covers L (saved i) p upper := by
  have left0 : cut0≤p := by simpa [cut0] using hp.1
  by_cases right0 : p≤cut1
  · exact ⟨0,segment0 p left0 right0⟩
  have left1 := le_of_not_ge right0
  by_cases right1 : p≤cut2
  · exact ⟨1,segment1 p left1 right1⟩
  have left2 := le_of_not_ge right1
  by_cases right2 : p≤cut3
  · exact ⟨2,segment2 p left2 right2⟩
  have left3 := le_of_not_ge right2
  exact ⟨3,segment3 p left3 (by simpa [cut4,duration] using hp.2)⟩
noncomputable def dual0Price : ℝ := ((4917878491579569:ℝ)/36028797018963968)
def dual0DataPart0 : Table Int := (.fork (.fork (.leaf (7966200059027101247062400491036344)) (.leaf (1030744645100974805939592701204293))) (.fork (.leaf (-648204672103120206270879611236071)) (.leaf (-698556321970181808152694849733409))))
def dual0DataPart1 : Table Int := (.fork (.fork (.leaf (558970000960368098096190408041053)) (.leaf (-231155030721630017131694946851856))) (.fork (.leaf (403412075101026579612191411302878)) (.leaf (-300614029573652683761751000643906))))
def dual0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6800117462382140665223101526592738))) (.fork (.leaf (0)) (.leaf (539259051698498558355079833803307))))
def dual0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-250111566938796743000518592939489))) (.fork (.leaf (0)) (.leaf (-634274818147648086219480917822411))))
def dual0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1631587434479921638371466212639866))) (.fork (.leaf (5881743585915112966561588590028163)) (.leaf (477565532442154325037137783968913))))
def dual0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3180567983467034961714725494664523))) (.fork (.leaf (1748216134684640146646388638993304)) (.leaf (-266742087657243495207363263980093))))
def dual0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6221980780729317206922427746209318))))
def dual0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (183733061721457577219730880844326))))
def dual0DataPart8 : Table Int := (.fork (.fork (.fork dual0DataPart0 dual0DataPart1) (.fork dual0DataPart2 dual0DataPart3)) (.fork (.fork dual0DataPart4 dual0DataPart5) (.fork dual0DataPart6 dual0DataPart7)))
def dual0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-726928852563802845220246561632332))) (.fork (.leaf (2135504880993984398580874709144497)) (.leaf (-1193270207642134376804617061222956))))
def dual0DataPart10 : Table Int := (.fork (.fork (.leaf (5261230910040981428067413874189744)) (.leaf (-1700461204450086422091765330117930))) (.fork (.leaf (-830645265545150171444728317794664)) (.leaf (1160739210195033356792073590579041))))
def dual0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-190555403226174089660418960042049))))
def dual0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2195655290110182634618278044358412))) (.fork (.leaf (0)) (.leaf (7576601844576602014876591981316545))))
def dual0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-682683426597179767385878690595253))) (.fork (.leaf (0)) (.leaf (-156181737723250011125670732112633))))
def dual0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3214743165685672837131006782586713))) (.fork (.leaf (7365533853263407030493413086430466)) (.leaf (653012597785457810376068997559297))))
def dual0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (10219024508409658210149946866671))))
def dual0DataPart16 : Table Int := (.fork (.fork (.fork dual0DataPart9 dual0DataPart10) (.fork dual0DataPart11 dual0DataPart12)) (.fork (.fork dual0DataPart13 dual0DataPart14) (.fork (.leaf (0)) dual0DataPart15)))
def dual0DataTree : Table Int := (.fork dual0DataPart8 dual0DataPart16)
def dual0Data := dual0DataTree.get

def dual0Factor (i j : Nat) : Int := dual0Data (i*8+j)
noncomputable def dual0Value : ℝ := ((-32163128871015875281437060532360674172435272415739459719704897480881:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
theorem dual0_floor (P : Preset) : dual0Value≤(L P).eval dual0Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 36028797018963968 4917878491579569
    1298074214633706907132624082305024 5192296858534827628530496329220096 (-65815440394767851524847369920837621347285360619033686827135525371478) 20498231158670415684815324468744972 overhead dual0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((4917878491579569:Int):ℝ)/((36028797018963968:Int):ℝ)=dual0Price := by norm_num [dual0Price]
  rw [price] at estimate
  exact (by norm_num [dual0Value,dual0Price,overhead] : dual0Value≤_).trans estimate

theorem exclude0 (P : Preset) : ¬ (Covers L P w0 lower ∧ Covers L P w1 lower) := by
  have price : (1-((4917878491579569:ℝ)/10121135857061978))*w0+((4917878491579569:ℝ)/10121135857061978)*w1=dual0Price := by norm_num [w0,w1,dual0Price]
  have gap : (1-((4917878491579569:ℝ)/10121135857061978))*cap0+((4917878491579569:ℝ)/10121135857061978)*cap1+lower<dual0Value := by norm_num [cap0,cap1,lower,dual0Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((4917878491579569:ℝ)/10121135857061978))
    (by rw [price]; exact dual0_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap0_value] using l v0Preset,by simpa only [cap1_value] using r v1Preset⟩
noncomputable def dual1Price : ℝ := ((2044150748399019:ℝ)/4503599627370496)
def dual1DataPart0 : Table Int := (.fork (.fork (.leaf (8168168331242841266990793172878377)) (.leaf (1120243653437339651780073590104339))) (.fork (.leaf (-1275854791017426002659585351978838)) (.leaf (-777976936930624596452606469096882))))
def dual1DataPart1 : Table Int := (.fork (.fork (.leaf (1014750855527583241535048394251277)) (.leaf (17248634450502433512061201905347))) (.fork (.leaf (902642766184632096786324462957400)) (.leaf (-1194599281684570198297857118593656))))
def dual1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6687147060614261658559843901126777))) (.fork (.leaf (0)) (.leaf (-252076356858384585020714393443718))))
def dual1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-301948032030217915687441906200097))) (.fork (.leaf (0)) (.leaf (-1697878325111003073111422670572696))))
def dual1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2082139045120314058291930723728038))) (.fork (.leaf (5672544108664932641730688375517408)) (.leaf (-130827402849728641751190082545337))))
def dual1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2973596070366075607074652883749958))) (.fork (.leaf (811990455097153511518987030657672)) (.leaf (-299168778081698915840674780172321))))
def dual1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5398461200351905469465892190195641))))
def dual1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4542872459910514893488630553927136))))
def dual1DataPart8 : Table Int := (.fork (.fork (.fork dual1DataPart0 dual1DataPart1) (.fork dual1DataPart2 dual1DataPart3)) (.fork (.fork dual1DataPart4 dual1DataPart5) (.fork dual1DataPart6 dual1DataPart7)))
def dual1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-410978434600457297989800756415065))) (.fork (.leaf (2725577952359612635321269417046705)) (.leaf (-1368000896890650233423221677226806))))
def dual1DataPart10 : Table Int := (.fork (.fork (.leaf (5048513876663296347743300581719176)) (.leaf (-2410720372768840779632537981275109))) (.fork (.leaf (-541972409461256689521582632237720)) (.leaf (1151206665787029084907854841733076))))
def dual1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4116754866929072379369093628590989))))
def dual1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2109385671355202750135704161272195))) (.fork (.leaf (0)) (.leaf (6042264311731668437678089988633833))))
def dual1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-828606889433216716598942286296809))) (.fork (.leaf (0)) (.leaf (424332302972957106412561854988316))))
def dual1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2939713606836231285489060335791254))) (.fork (.leaf (7440963897806615170960082014895170)) (.leaf (452923173775815938126385617248604))))
def dual1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (11347930836294995527445116527848))))
def dual1DataPart16 : Table Int := (.fork (.fork (.fork dual1DataPart9 dual1DataPart10) (.fork dual1DataPart11 dual1DataPart12)) (.fork (.fork dual1DataPart13 dual1DataPart14) (.fork (.leaf (0)) dual1DataPart15)))
def dual1DataTree : Table Int := (.fork dual1DataPart8 dual1DataPart16)
def dual1Data := dual1DataTree.get

def dual1Factor (i j : Nat) : Int := dual1Data (i*8+j)
noncomputable def dual1Value : ℝ := ((-50178560989692871965172031462448334642684234682504629552973475854495:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual1_floor (P : Preset) : dual1Value≤(L P).eval dual1Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 4503599627370496 2044150748399019
    10384593717069655257060992658440192 5192296858534827628530496329220096 (-55130474851420839949352574959146797172259779155963129220371899666678) 25286595949060324482077317628356521 overhead dual1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((2044150748399019:Int):ℝ)/((4503599627370496:Int):ℝ)=dual1Price := by norm_num [dual1Price]
  rw [price] at estimate
  exact (by norm_num [dual1Value,dual1Price,overhead] : dual1Value≤_).trans estimate

theorem exclude1 (P : Preset) : ¬ (Covers L P w1 lower ∧ Covers L P w2 lower) := by
  have price : (1-((283275915005917:ℝ)/600537866661545))*w1+((283275915005917:ℝ)/600537866661545)*w2=dual1Price := by norm_num [w1,w2,dual1Price]
  have gap : (1-((283275915005917:ℝ)/600537866661545))*cap1+((283275915005917:ℝ)/600537866661545)*cap2+lower<dual1Value := by norm_num [cap1,cap2,lower,dual1Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((283275915005917:ℝ)/600537866661545))
    (by rw [price]; exact dual1_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap1_value] using l v1Preset,by simpa only [cap2_value] using r v2Preset⟩
noncomputable def dual2Price : ℝ := ((8066913062569271:ℝ)/9007199254740992)
def dual2DataPart0 : Table Int := (.fork (.fork (.leaf (8765014682915871941915953045459108)) (.leaf (1193089161925165787750849345979016))) (.fork (.leaf (-2023778534441757667239424147573903)) (.leaf (-850405235111138888619755573634759))))
def dual2DataPart1 : Table Int := (.fork (.fork (.leaf (1554691071427655284190368944040490)) (.leaf (330822390669643357493703500748477))) (.fork (.leaf (1501579630855338306208901979201203)) (.leaf (-2282326242381872101461716837986473))))
def dual2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6997888603370130680560321754882671))) (.fork (.leaf (0)) (.leaf (-1191581180533054724064254154495882))))
def dual2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (41861746890753898886156562163486))) (.fork (.leaf (0)) (.leaf (-2980417086411328683636824548332022))))
def dual2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2423220556280631437858340865342892))) (.fork (.leaf (5788825606962051885118390374052380)) (.leaf (-1035678776539761365259985137983618))))
def dual2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2590642005246344627022057536997217))) (.fork (.leaf (-538303330127786008950448879411755)) (.leaf (-539326314812423194897771418884736))))
def dual2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3463690933442022059509010934880644))))
def dual2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-6802721128135446834499824689063906))))
def dual2DataPart8 : Table Int := (.fork (.fork (.fork dual2DataPart0 dual2DataPart1) (.fork dual2DataPart2 dual2DataPart3)) (.fork (.fork dual2DataPart4 dual2DataPart5) (.fork dual2DataPart6 dual2DataPart7)))
def dual2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (80359307993967359076282706171328))) (.fork (.leaf (3392389187484640564227688920030009)) (.leaf (-1484866458539123666240268669392124))))
def dual2DataPart10 : Table Int := (.fork (.fork (.leaf (5255264855132169612619110212570179)) (.leaf (-3225349246721829411032409446762617))) (.fork (.leaf (-174999896505065845373259580642537)) (.leaf (1195789911860773733891694092406859))))
def dual2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6832574006747956138798278822657005))))
def dual2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2996367765703575186679006103131683))) (.fork (.leaf (0)) (.leaf (3326734389255107520236395291640264))))
def dual2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-863393396124619923292381284026023))) (.fork (.leaf (0)) (.leaf (953098688441120771519988600441787))))
def dual2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2566898892392403829394607383290450))) (.fork (.leaf (7662025642240741350394401653359363)) (.leaf (289757650226228585059565188062418))))
def dual2DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (11577755495973613720595922286083))))
def dual2DataPart16 : Table Int := (.fork (.fork (.fork dual2DataPart9 dual2DataPart10) (.fork dual2DataPart11 dual2DataPart12)) (.fork (.fork dual2DataPart13 dual2DataPart14) (.fork (.leaf (0)) dual2DataPart15)))
def dual2DataTree : Table Int := (.fork dual2DataPart8 dual2DataPart16)
def dual2Data := dual2DataTree.get

def dual2Factor (i j : Nat) : Int := dual2Data (i*8+j)
noncomputable def dual2Value : ℝ := ((-36060834559322420626963399290275242283475027844554798453311056899395:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual2_floor (P : Preset) : dual2Value≤(L P).eval dual2Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 9007199254740992 8066913062569271
    5192296858534827628530496329220096 5192296858534827628530496329220096 (-45831801462614032682943369085577342372736328014367766834189288388029) 23167190284446389252709247273875334 overhead dual2Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((8066913062569271:Int):ℝ)/((9007199254740992:Int):ℝ)=dual2Price := by norm_num [dual2Price]
  rw [price] at estimate
  exact (by norm_num [dual2Value,dual2Price,overhead] : dual2Value≤_).trans estimate

theorem exclude2 (P : Preset) : ¬ (Covers L P w2 lower ∧ Covers L P w3 lower) := by
  have price : (1-((2233670831665279:ℝ)/4768787181839194))*w2+((2233670831665279:ℝ)/4768787181839194)*w3=dual2Price := by norm_num [w2,w3,dual2Price]
  have gap : (1-((2233670831665279:ℝ)/4768787181839194))*cap2+((2233670831665279:ℝ)/4768787181839194)*cap3+lower<dual2Value := by norm_num [cap2,cap3,lower,dual2Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((2233670831665279:ℝ)/4768787181839194))
    (by rw [price]; exact dual2_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap2_value] using l v2Preset,by simpa only [cap3_value] using r v3Preset⟩
noncomputable def dual3Price : ℝ := ((3493710297439277:ℝ)/2251799813685248)
def dual3DataPart0 : Table Int := (.fork (.fork (.leaf (9877174141796800420003950139133105)) (.leaf (1255257155285782636456356009029728))) (.fork (.leaf (-2895939666300915462646893245723455)) (.leaf (-919898015200203087337460255246165))))
def dual3DataPart1 : Table Int := (.fork (.fork (.leaf (2182177983581627408996737213438673)) (.leaf (708322690900241517808537693670852))) (.fork (.leaf (2202728620088503898846728787745885)) (.leaf (-3565850158307306939221343780011149))))
def dual3DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7866190431861930565552745587958415))) (.fork (.leaf (0)) (.leaf (-2385902554112871184215278594606473))))
def dual3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (754999046289559176166570349091274))) (.fork (.leaf (0)) (.leaf (-4468920673141961998359523547958133))))
def dual3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2554038228295963122671268346683507))) (.fork (.leaf (6470261108564091206980431697945027)) (.leaf (-2231813124918584392149219440141465))))
def dual3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1782019943596224288203761307893164))) (.fork (.leaf (-2206063271497956637086456532680419)) (.leaf (-946833159315459254018667695707147))))
def dual3DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2904669706668311564056572757977872))))
def dual3DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-7426617292200539374165301686520745))))
def dual3DataPart8 : Table Int := (.fork (.fork (.fork dual3DataPart0 dual3DataPart1) (.fork dual3DataPart2 dual3DataPart3)) (.fork (.fork dual3DataPart4 dual3DataPart5) (.fork dual3DataPart6 dual3DataPart7)))
def dual3DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (716527026566362383946752385244837))) (.fork (.leaf (4036193273428964445585856595553474)) (.leaf (-1535442794009029923047612025060649))))
def dual3DataPart10 : Table Int := (.fork (.fork (.leaf (6018482729480674697776079543443339)) (.leaf (-4044354661329155124969000100354453))) (.fork (.leaf (234581943378672529935498255032413)) (.leaf (1287638415749613248233928773193637))))
def dual3DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8420839946168712754512206187445415))))
def dual3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4393941902266733897826870927800615))) (.fork (.leaf (0)) (.leaf (1912976574913191948119647575698800))))
def dual3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-973296448730522489656672554624912))) (.fork (.leaf (0)) (.leaf (1240733458092820250464904174275875))))
def dual3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2442688393991958599771716368288938))) (.fork (.leaf (7961797392968909597402240032430262)) (.leaf (69067498138883947543923740250940))))
def dual3DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8389972517642155359797067571555))))
def dual3DataPart16 : Table Int := (.fork (.fork (.fork dual3DataPart9 dual3DataPart10) (.fork dual3DataPart11 dual3DataPart12)) (.fork (.fork dual3DataPart13 dual3DataPart14) (.fork (.leaf (0)) dual3DataPart15)))
def dual3DataTree : Table Int := (.fork dual3DataPart8 dual3DataPart16)
def dual3Data := dual3DataTree.get

def dual3Factor (i j : Nat) : Int := dual3Data (i*8+j)
noncomputable def dual3Value : ℝ := ((-5205705019995095066198861175340172955050820864999189232838328829961:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
theorem dual3_floor (P : Preset) : dual3Value≤(L P).eval dual3Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 2251799813685248 3493710297439277
    20769187434139310514121985316880384 5192296858534827628530496329220096 (-37749705207509363696016859486947207722745388906199984775932134746832) 31396582657979410971388886429480276 overhead dual3Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((3493710297439277:Int):ℝ)/((2251799813685248:Int):ℝ)=dual3Price := by norm_num [dual3Price]
  rw [price] at estimate
  exact (by norm_num [dual3Value,dual3Price,overhead] : dual3Value≤_).trans estimate

theorem exclude3 (P : Preset) : ¬ (Covers L P w3 lower ∧ Covers L P w4 lower) := by
  have price : (1-((1686405888506961:ℝ)/3702103202204518))*w3+((1686405888506961:ℝ)/3702103202204518)*w4=dual3Price := by norm_num [w3,w4,dual3Price]
  have gap : (1-((1686405888506961:ℝ)/3702103202204518))*cap3+((1686405888506961:ℝ)/3702103202204518)*cap4+lower<dual3Value := by norm_num [cap3,cap4,lower,dual3Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((1686405888506961:ℝ)/3702103202204518))
    (by rw [price]; exact dual3_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap3_value] using l v3Preset,by simpa only [cap4_value] using r v4Preset⟩
noncomputable def pts : Fin 5 → ℝ := ![w0,w1,w2,w3,w4]
theorem every_menu_lower (Q : Fin 4 → Preset) :
    ∃ p ∈ Set.Icc 0 duration, ∀ i, ¬ Covers L (Q i) p lower := by
  have ord : Monotone pts := by
    apply Fin.monotone_iff_le_succ.mpr; intro i; fin_cases i
    · change w0≤w1; norm_num [w0,w1]
    · change w1≤w2; norm_num [w1,w2]
    · change w2≤w3; norm_num [w2,w3]
    · change w3≤w4; norm_num [w3,w4]
  have adj (i : Fin 4) (P : Preset) : ¬ (Covers L P (pts i.castSucc) lower ∧ Covers L P (pts i.succ) lower) := by
    fin_cases i
    · exact exclude0 P
    · exact exclude1 P
    · exact exclude2 P
    · exact exclude3 P
  obtain ⟨i,fail⟩ := lower_certificate _ Q pts ord lower adj
  exact ⟨pts i,⟨(by change 0≤w0; norm_num [w0] : 0≤pts 0).trans (ord (Fin.zero_le i)),
    (ord (Fin.le_last i)).trans (by change w4≤duration; norm_num [w4,duration])⟩,fail⟩
noncomputable def model : Family Preset := by
  letI : Nonempty Preset := ⟨u0Preset⟩
  exact family M
theorem minimax : lower < Greedy.optimum model duration 4 ∧ Greedy.optimum model duration 4 ≤ upper := by
  apply MinimaxCertificate.optimum_bounds model (by norm_num [duration]) (by norm_num [lower]) (by norm_num [upper]) (by decide)
  · exact every_menu_lower
  · exact ⟨saved,saved_upper⟩

end SpectralMenus.DenseRay5400K4
