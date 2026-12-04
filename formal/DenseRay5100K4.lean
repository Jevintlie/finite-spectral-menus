import SingleSiteRay

namespace SpectralMenus.DenseRay5100K4
open PackedBand PackedTrace PivotBox ArchiveModel
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
-- NPZ SHA-256 7f07c7ca74618a3cd61c8adeee7d73721c69fb22f0ad08487c35efc3a00ef4fe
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
noncomputable def upper : ℝ := ((8318700730080769:ℝ)/288230376151711744)
noncomputable def lower : ℝ := ((2078954606579813:ℝ)/72057594037927936)
noncomputable def duration : ℝ := ((2:ℝ)/1)
noncomputable def cut0 : ℝ := ((0:ℝ)/1)
noncomputable def cut1 : ℝ := ((33943531:ℝ)/67108864)
noncomputable def cut2 : ℝ := ((31905467418207:ℝ)/35184372088832)
noncomputable def cut3 : ℝ := ((1487609008879565:ℝ)/1125899906842624)
noncomputable def cut4 : ℝ := ((2:ℝ)/1)
noncomputable def w0 : ℝ := ((0:ℝ)/1)
noncomputable def w1 : ℝ := ((4555114251482135:ℝ)/9007199254740992)
noncomputable def w2 : ℝ := ((8166637659191045:ℝ)/9007199254740992)
noncomputable def w3 : ℝ := ((5949306097622247:ℝ)/4503599627370496)
noncomputable def w4 : ℝ := ((9004365049297869:ℝ)/4503599627370496)
def u0DataPart0 : Table Int := (.fork (.fork (.leaf (-7754287095044655)) (.leaf (-190545289089391744))) (.fork (.leaf (85826148823507136)) (.leaf (271851797252225536))))
def u0DataPart1 : Table Int := (.fork (.fork (.leaf (217083768523153696)) (.leaf (-121316697204396208))) (.fork (.leaf (180833635047528064)) (.leaf (346591875483654144))))
def u0DataTree : Table Int := (.fork u0DataPart0 u0DataPart1)
def u0Data := u0DataTree.get

def u0 (i _ : Nat) : Int := u0Data i
noncomputable def u0Line : Line := ⟨((-10901938907693682865407676358796661541363843377396669:ℝ)/2993155353253688580505676512740146385110802974638080),((380852781148302271157005656200141557376257755793777:ℝ)/153495146320701978487470590396930583851836049981440)⟩
theorem u0_ray : ∃ P : Preset, P.val*basis 8 1 u0 1=basis 8 1 u0 1 ∧ L P=u0Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u0
    (g:=(332306998946228902059382871752040865)) (ta:=(697724090092395703386091286962986338647285976153386816)) (tc:=(396348414058647775595369782888225977153129988250876736)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u0Line,base,overhead]
noncomputable def u0Preset := Classical.choose u0_ray
theorem u0_line : L u0Preset=u0Line := (Classical.choose_spec u0_ray).2
theorem u0_span : u0Preset.val*basis 8 1 u0 1=basis 8 1 u0 1 := (Classical.choose_spec u0_ray).1

def basisScale0 : Int := 576460752303423488
theorem archived_span0 : u0Preset.val*basis 8 1 u0 basisScale0=basis 8 1 u0 basisScale0 := RayTrace.fix_scaled u0_span _
def u1DataPart0 : Table Int := (.fork (.fork (.leaf (5764098362224159)) (.leaf (12642095800514564))) (.fork (.leaf (-523517092706891)) (.leaf (-16761867736400808))))
def u1DataPart1 : Table Int := (.fork (.fork (.leaf (-15139922916753294)) (.leaf (11808425107687876))) (.fork (.leaf (-11593142287117950)) (.leaf (-17909087100617536))))
def u1DataTree : Table Int := (.fork u1DataPart0 u1DataPart1)
def u1Data := u1DataTree.get

def u1 (i _ : Nat) : Int := u1Data i
noncomputable def u1Line : Line := ⟨((-15822021797409660314295563498460323290768323504867:ℝ)/4676805239458888445113688858542181632668508094464),((9207385211812182806404469776556911970806481071821:ℝ)/4676805239458888445113688858542181632668508094464)⟩
theorem u1_ray : ∃ P : Preset, P.val*basis 8 1 u1 1=basis 8 1 u1 1 ∧ L P=u1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u1
    (g:=(1298074214633706659237002661461730)) (ta:=(2531523487585545650287290159753651726522931760778720)) (tc:=(1164760318208568548042887799412495839716681960457440)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u1Line,base,overhead]
noncomputable def u1Preset := Classical.choose u1_ray
theorem u1_line : L u1Preset=u1Line := (Classical.choose_spec u1_ray).2
theorem u1_span : u1Preset.val*basis 8 1 u1 1=basis 8 1 u1 1 := (Classical.choose_spec u1_ray).1

def basisScale1 : Int := 36028797018963968
theorem archived_span1 : u1Preset.val*basis 8 1 u1 basisScale1=basis 8 1 u1 basisScale1 := RayTrace.fix_scaled u1_span _
def u2DataPart0 : Table Int := (.fork (.fork (.leaf (12998398215816734)) (.leaf (13646176388935850))) (.fork (.leaf (3860852711822149)) (.leaf (-14259228582045374))))
def u2DataPart1 : Table Int := (.fork (.fork (.leaf (-15729076859361066)) (.leaf (15179891719288492))) (.fork (.leaf (-9929687872222122)) (.leaf (-12175149785716748))))
def u2DataTree : Table Int := (.fork u2DataPart0 u2DataPart1)
def u2Data := u2DataTree.get

def u2 (i _ : Nat) : Int := u2Data i
noncomputable def u2Line : Line := ⟨((-265465085945962579908732064057179567895533510832993:ℝ)/93536104789177784115604188899036968591950637694976),((15991706218004170285252099298349563434515271593653:ℝ)/11692013098647223014450523612379621073993829711872)⟩
theorem u2_ray : ∃ P : Preset, P.val*basis 8 1 u2 1=basis 8 1 u2 1 ∧ L P=u2Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u2
    (g:=(1298074214633706870364373965596141)) (ta:=(2123720687567700639269856512457436543164268086663944)) (tc:=(715047882270886147110625361047417672745240811511328)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u2Line,base,overhead]
noncomputable def u2Preset := Classical.choose u2_ray
theorem u2_line : L u2Preset=u2Line := (Classical.choose_spec u2_ray).2
theorem u2_span : u2Preset.val*basis 8 1 u2 1=basis 8 1 u2 1 := (Classical.choose_spec u2_ray).1

def basisScale2 : Int := 36028797018963968
theorem archived_span2 : u2Preset.val*basis 8 1 u2 basisScale2=basis 8 1 u2 basisScale2 := RayTrace.fix_scaled u2_span _
def u3DataPart0 : Table Int := (.fork (.fork (.leaf (19408493154775556)) (.leaf (12462822042774570))) (.fork (.leaf (6934297589745181)) (.leaf (-9735679839785112))))
def u3DataPart1 : Table Int := (.fork (.fork (.leaf (-15117163924878450)) (.leaf (16776402447589972))) (.fork (.leaf (-7884973777140582)) (.leaf (-7144619943536645))))
def u3DataTree : Table Int := (.fork u3DataPart0 u3DataPart1)
def u3Data := u3DataTree.get

def u3 (i _ : Nat) : Int := u3Data i
noncomputable def u3Line : Line := ⟨((-104084176058842398634968429577243405219913165267477:ℝ)/46768052394588890460687547174642229373897940140032),((10571061462626117061433926175564985180613881065809:ℝ)/11692013098647222615171886793660557343474485035008)⟩
theorem u3_ray : ∃ P : Preset, P.val*basis 8 1 u3 1=basis 8 1 u3 1 ∧ L P=u3Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u3
    (g:=(1298074214633706826035540381887374)) (ta:=(1665346816941478378159494873235894483518610644279632)) (tc:=(368126617926690751318754971036228649999161496631680)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u3Line,base,overhead]
noncomputable def u3Preset := Classical.choose u3_ray
theorem u3_line : L u3Preset=u3Line := (Classical.choose_spec u3_ray).2
theorem u3_span : u3Preset.val*basis 8 1 u3 1=basis 8 1 u3 1 := (Classical.choose_spec u3_ray).1

def basisScale3 : Int := 36028797018963968
theorem archived_span3 : u3Preset.val*basis 8 1 u3 basisScale3=basis 8 1 u3 basisScale3 := RayTrace.fix_scaled u3_span _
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
def v1DataPart0 : Table Int := (.fork (.fork (.leaf (88460005462414830)) (.leaf (385672010212526424))) (.fork (.leaf (-93241836992354051)) (.leaf (-547585749892021114))))
def v1DataPart1 : Table Int := (.fork (.fork (.leaf (-462171219945016896)) (.leaf (311199402833418562))) (.fork (.leaf (-377520060036210232)) (.leaf (-641207477738316162))))
def v1DataTree : Table Int := (.fork v1DataPart0 v1DataPart1)
def v1Data := v1DataTree.get

def v1 (i _ : Nat) : Int := v1Data i
noncomputable def v1Line : Line := ⟨((-84946475911633525417536737349179064444975253153426347:ℝ)/23945242826029513403682254719941429878961051201961984),((26780323380581451265115648425860137901772382564235531:ℝ)/11972621413014756701841127359970714939480525600980992)⟩
theorem v1_ray : ∃ P : Preset, P.val*basis 8 1 v1 1=basis 8 1 v1 1 ∧ L P=v1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v1
    (g:=(1329227995784915872450452063443595001)) (ta:=(2718287229172272813361175595173730062239208100909643104)) (tc:=(1398117269099478982956345968419268296392092436712962080)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v1Line,base,overhead]
noncomputable def v1Preset := Classical.choose v1_ray
theorem v1_line : L v1Preset=v1Line := (Classical.choose_spec v1_ray).2
theorem v1_span : v1Preset.val*basis 8 1 v1 1=basis 8 1 v1 1 := (Classical.choose_spec v1_ray).1

noncomputable def cap1 : ℝ := ((-37225354938840394719054733843458247169790037603251829095320634017061:ℝ)/15405683809800365591698219054465410529922152192159920919528867889152)
theorem cap1_value : (L v1Preset).eval w1=cap1 := by
  rw [v1_line]; norm_num [v1Line,w1,cap1,Line.eval]
def v2DataPart0 : Table Int := (.fork (.fork (.leaf (298296592849691115)) (.leaf (425641528684409686))) (.fork (.leaf (57651912392543684)) (.leaf (-506140620204148032))))
def v2DataPart1 : Table Int := (.fork (.fork (.leaf (-499138389593672135)) (.leaf (438564065439125683))) (.fork (.leaf (-348989629199134215)) (.leaf (-486110094902395375))))
def v2DataTree : Table Int := (.fork v2DataPart0 v2DataPart1)
def v2Data := v2DataTree.get

def v2 (i _ : Nat) : Int := v2Data i
noncomputable def v2Line : Line := ⟨((-60121523225198460606558991221614289476119710672485381:ℝ)/19156194260823610736983357913752886960203187731038208),((319367576089988819614801224194016754852322017206196317:ℝ)/191561942608236107369833579137528869602031877310382080)⟩
theorem v2_ray : ∃ P : Preset, P.val*basis 8 1 v2 1=basis 8 1 v2 1 ∧ L P=v2Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v2
    (g:=(1329227995784915873424503051769058265)) (ta:=(2404860929007938424262359648864571579044788426899415240)) (tc:=(961646877102221380216715689827352386799573103241898708)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v2Line,base,overhead]
noncomputable def v2Preset := Classical.choose v2_ray
theorem v2_line : L v2Preset=v2Line := (Classical.choose_spec v2_ray).2
theorem v2_span : v2Preset.val*basis 8 1 v2 1=basis 8 1 v2 1 := (Classical.choose_spec v2_ray).1

noncomputable def cap2 : ℝ := ((-11945132416416782618812861464916819217673316355200935816429195472333:ℝ)/7342283347649535946955706407591011579383662103567837456438055141376)
theorem cap2_value : (L v2Preset).eval w2=cap2 := by
  rw [v2_line]; norm_num [v2Line,w2,cap2,Line.eval]
def v3DataPart0 : Table Int := (.fork (.fork (.leaf (-521438505179571182)) (.leaf (-429882890339628444))) (.fork (.leaf (-175792496691049750)) (.leaf (393027636944302449))))
def v3DataPart1 : Table Int := (.fork (.fork (.leaf (497912803276369658)) (.leaf (-516431130211585300))) (.fork (.leaf (285221423362343725)) (.leaf (301972389692124912))))
def v3DataTree : Table Int := (.fork v3DataPart0 v3DataPart1)
def v3Data := v3DataTree.get

def v3 (i _ : Nat) : Int := v3Data i
noncomputable def v3Line : Line := ⟨((-971546602644119255919031007126815664630593751825713017:ℝ)/383123885216472214977256151300298606806180845202702336),((6687580277264617463378804696368773856918870395471169:ℝ)/5986310706507378359019627364067165731346575706292224)⟩
theorem v3_ray : ∃ P : Preset, P.val*basis 8 1 v3 1=basis 8 1 v3 1 ∧ L P=v3Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v3
    (g:=(1329227995784915874248805459438208694)) (ta:=(1943093205288238511838062014253631329261187503651426034)) (tc:=(540186848232137136874144251895465360495613281829336256)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v3Line,base,overhead]
noncomputable def v3Preset := Classical.choose v3_ray
theorem v3_line : L v3Preset=v3Line := (Classical.choose_spec v3_ray).2
theorem v3_span : v3Preset.val*basis 8 1 v3 1=basis 8 1 v3 1 := (Classical.choose_spec v3_ray).1

noncomputable def cap3 : ℝ := ((-28580052216273940715362307728753740736475662826877316968715983955545:ℝ)/26959946667150639821946823534995216650517049193385902472278891823104)
theorem cap3_value : (L v3Preset).eval w3=cap3 := by
  rw [v3_line]; norm_num [v3Line,w3,cap3,Line.eval]
def v4DataPart0 : Table Int := (.fork (.fork (.leaf (692878241406533029)) (.leaf (350144046923434689))) (.fork (.leaf (257991638846379890)) (.leaf (-231839127911064470))))
def v4DataPart1 : Table Int := (.fork (.fork (.leaf (-464707532326295079)) (.leaf (548464418475834244))) (.fork (.leaf (-227152505843996976)) (.leaf (-194610503270365805))))
def v4DataTree : Table Int := (.fork v4DataPart0 v4DataPart1)
def v4Data := v4DataTree.get

def v4 (i _ : Nat) : Int := v4Data i
noncomputable def v4Line : Line := ⟨((-94780854872204445010334196203218422125077140033522121:ℝ)/47890485652059026852024485341112702681972639447121920),((73414707684234935475606347854871391364853327284650539:ℝ)/95780971304118053704048970682225405363945278894243840)⟩
theorem v4_ray : ∃ P : Preset, P.val*basis 8 1 v4 1=basis 8 1 v4 1 ∧ L P=v4Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v4
    (g:=(1329227995784915873690015401562344940)) (ta:=(1516493677955271120165347139251494754001234240536353936)) (tc:=(271494234216145585499276070200577386911189705816238552)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v4Line,base,overhead]
noncomputable def v4Preset := Classical.choose v4_ray
theorem v4_line : L v4Preset=v4Line := (Classical.choose_spec v4_ray).2
theorem v4_span : v4Preset.val*basis 8 1 v4 1=basis 8 1 v4 1 := (Classical.choose_spec v4_ray).1

noncomputable def cap4 : ℝ := ((-192657217392289250781515343747292692852198741761976260115854375082641:ℝ)/431359146674410236969811435179339598568869541062247800320249445744640)
theorem cap4_value : (L v4Preset).eval w4=cap4 := by
  rw [v4_line]; norm_num [v4Line,w4,cap4,Line.eval]
def endpoint0DataPart0 : Table Int := (.fork (.fork (.leaf (9028392095512217498733645983561893)) (.leaf (-1130507740436857068707334440896646))) (.fork (.leaf (-501584663038870908767588874153600)) (.leaf (212740659104438864815100061859849))))
def endpoint0DataPart1 : Table Int := (.fork (.fork (.leaf (289383111868404958083035101682083)) (.leaf (-911980182691918053031605636938889))) (.fork (.leaf (-234653493516031757130317056402477)) (.leaf (-1187459752127074190393780188099882))))
def endpoint0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6695056501613460433908234703617686))) (.fork (.leaf (0)) (.leaf (2885451005455233511648926933566113))))
def endpoint0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1903835010419804512641443734043389))) (.fork (.leaf (0)) (.leaf (1083109850568969124553879366475346))))
def endpoint0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (332293215425779092305747178314622))) (.fork (.leaf (8672245222973318068249880341578797)) (.leaf (-1759937234393100746398380415194636))))
def endpoint0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-522104336507148716724998312671861))) (.fork (.leaf (-307978152850406250557186022450613)) (.leaf (-1409694423366672075306813966144893))))
def endpoint0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6765610601015330337999358921229482))))
def endpoint0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4928286131060520305428243103538942))))
def endpoint0DataPart8 : Table Int := (.fork (.fork (.fork endpoint0DataPart0 endpoint0DataPart1) (.fork endpoint0DataPart2 endpoint0DataPart3)) (.fork (.fork endpoint0DataPart4 endpoint0DataPart5) (.fork endpoint0DataPart6 endpoint0DataPart7)))
def endpoint0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (659533096251289147850519033518997))) (.fork (.leaf (-577568316453422333666813939857068)) (.leaf (-1784139242799861488052423523642718))))
def endpoint0DataPart10 : Table Int := (.fork (.fork (.leaf (8817137395932700363779047644143202)) (.leaf (1278199043949924642032187610304249))) (.fork (.leaf (-973232657167973206054266174641122)) (.leaf (-2299356529789915945508065105675986))))
def endpoint0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1458416880227850914269422745977787))))
def endpoint0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8728456875502695005077555973330304))) (.fork (.leaf (0)) (.leaf (1154240858377390624410823760202038))))
def endpoint0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (149794463649589570250701781060873))) (.fork (.leaf (0)) (.leaf (-238369339046600395926331653683284))))
def endpoint0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (373140262770981976115769447506393))) (.fork (.leaf (8366900852239170622102204725904424)) (.leaf (-3310900216813936597669976495062130))))
def endpoint0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (441518416552651409191498812628))))
def endpoint0DataPart16 : Table Int := (.fork (.fork (.fork endpoint0DataPart9 endpoint0DataPart10) (.fork endpoint0DataPart11 endpoint0DataPart12)) (.fork (.fork endpoint0DataPart13 endpoint0DataPart14) (.fork (.leaf (0)) endpoint0DataPart15)))
def endpoint0DataTree : Table Int := (.fork endpoint0DataPart8 endpoint0DataPart16)
def endpoint0Data := endpoint0DataTree.get

def endpoint0Factor (i j : Nat) : Int := endpoint0Data (i*8+j)
noncomputable def endpoint0Value : ℝ := ((-3092938589619032150046150589852091807498642231055707738602579164577:ℝ)/842498333348457493583344221469363458551160763204392890034487820288)
theorem endpoint0_floor (P : Preset) : endpoint0Value≤(L P).eval cut0 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 0
    46768052394588893382517914646921056628989841375232 5192296858534827628530496329220096 (-98974034867809028801476818875266914773185140780603022712764903543195) 23066771410613179624922517629723269 overhead endpoint0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((0:Int):ℝ)/((1:Int):ℝ)=cut0 := by norm_num [cut0]
  rw [price] at estimate
  exact (by norm_num [endpoint0Value,cut0,overhead] : endpoint0Value≤_).trans estimate

def endpoint1DataPart0 : Table Int := (.fork (.fork (.leaf (8022026118195929919257795712162843)) (.leaf (-1778388623434874956760785185173659))) (.fork (.leaf (-941013216578147754864261590019451)) (.leaf (-521575137199504998003234455468427))))
def endpoint1DataPart1 : Table Int := (.fork (.fork (.leaf (733635779403322858988687439728017)) (.leaf (-1880813175442352610945830520977058))) (.fork (.leaf (1264503349723405505517884356141274)) (.leaf (-1566613954875560690730857829397403))))
def endpoint1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6589166062809908694599139709101139))) (.fork (.leaf (0)) (.leaf (3922138654860292754048674272028646))))
def endpoint1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1980073580083277636776525658919496))) (.fork (.leaf (0)) (.leaf (-347261171339136799912692884479317))))
def endpoint1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-700077288917731895662813878392816))) (.fork (.leaf (7919742181922412271560960529245183)) (.leaf (-1749665603135963042362104860127042))))
def endpoint1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-472629140727066382343296573616538))) (.fork (.leaf (-1337324068976668516150489576310646)) (.leaf (479777436945934198556800774389536))))
def endpoint1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5530542210806199552079907870491210))))
def endpoint1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4723181602697204071166573316905121))))
def endpoint1DataPart8 : Table Int := (.fork (.fork (.fork endpoint1DataPart0 endpoint1DataPart1) (.fork endpoint1DataPart2 endpoint1DataPart3)) (.fork (.fork endpoint1DataPart4 endpoint1DataPart5) (.fork endpoint1DataPart6 endpoint1DataPart7)))
def endpoint1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (853206776063222238825662178106940))) (.fork (.leaf (-261407761960760687592191559666459)) (.leaf (-2226403645768078146441581458428578))))
def endpoint1DataPart10 : Table Int := (.fork (.fork (.leaf (7563582828157110771541760479475493)) (.leaf (1660942001244552946452996158418517))) (.fork (.leaf (-267831040500898418245201098758000)) (.leaf (-2035489612684269974473256994029276))))
def endpoint1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2458498267179210656965501012096243))))
def endpoint1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7444591970998587101562726401889988))) (.fork (.leaf (0)) (.leaf (1513907113860365759585151298118235))))
def endpoint1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1172435227286782197229084648840928))) (.fork (.leaf (0)) (.leaf (-877854791138218505709725492699469))))
def endpoint1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (57399334034142389760514162075724))) (.fork (.leaf (8459696200713556514302368815489935)) (.leaf (-3498153897113632670866514182418643))))
def endpoint1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (368786248166139439471171821562))))
def endpoint1DataPart16 : Table Int := (.fork (.fork (.fork endpoint1DataPart9 endpoint1DataPart10) (.fork endpoint1DataPart11 endpoint1DataPart12)) (.fork (.fork endpoint1DataPart13 endpoint1DataPart14) (.fork (.leaf (0)) endpoint1DataPart15)))
def endpoint1DataTree : Table Int := (.fork endpoint1DataPart8 endpoint1DataPart16)
def endpoint1Data := endpoint1DataTree.get

def endpoint1Factor (i j : Nat) : Int := endpoint1Data (i*8+j)
noncomputable def endpoint1Value : ℝ := ((-65139622059862090118729917708109121177259385622009191418066689960697:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint1_floor (P : Preset) : endpoint1Value≤(L P).eval cut1 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 67108864 33943531
    696898287454081973172991196020261297061888 5192296858534827628530496329220096 (-70760074508474808103497138527095018269852201608012757038084666319726) 23068254440441088496778748314470283 overhead endpoint1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((33943531:Int):ℝ)/((67108864:Int):ℝ)=cut1 := by norm_num [cut1]
  rw [price] at estimate
  exact (by norm_num [endpoint1Value,cut1,overhead] : endpoint1Value≤_).trans estimate

def endpoint2DataPart0 : Table Int := (.fork (.fork (.leaf (7502616223376863883088887571555129)) (.leaf (-2330500007045758247736796900941820))) (.fork (.leaf (-1325328199962188979384032110907702)) (.leaf (-1202797867166143796932894632766627))))
def endpoint2DataPart1 : Table Int := (.fork (.fork (.leaf (1130250173918440674815896416414856)) (.leaf (-2735330557020675985567668918351367))) (.fork (.leaf (2647856096862989360682343365400883)) (.leaf (-1870204112705599500359208867591469))))
def endpoint2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6577451965011091746176645262773068))) (.fork (.leaf (0)) (.leaf (4627383076786295272458806512522636))))
def endpoint2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2322732423145441458484009885115832))) (.fork (.leaf (0)) (.leaf (-1154246557208137093775693511743492))))
def endpoint2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1709681052426969921001574229326651))) (.fork (.leaf (7605075514136429161991990056451655)) (.leaf (-1686188071062418845310039255455092))))
def endpoint2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-578609286899751025680565034161893))) (.fork (.leaf (-2096487549637773965345778543181042)) (.leaf (2144472595200949963348129798927310))))
def endpoint2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4386545425520833582663278320460683))))
def endpoint2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4567643578837669344394517742241455))))
def endpoint2DataPart8 : Table Int := (.fork (.fork (.fork endpoint2DataPart0 endpoint2DataPart1) (.fork endpoint2DataPart2 endpoint2DataPart3)) (.fork (.fork endpoint2DataPart4 endpoint2DataPart5) (.fork endpoint2DataPart6 endpoint2DataPart7)))
def endpoint2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1106738418887558121882521631499602))) (.fork (.leaf (127864702861756489178426555139858)) (.leaf (-2517911087186944751546596474836311))))
def endpoint2DataPart10 : Table Int := (.fork (.fork (.leaf (6788909437740156503496675827217466)) (.leaf (2123247842041698591127339000009570))) (.fork (.leaf (279246044889495839140874497647496)) (.leaf (-1650098767977461095418690777198951))))
def endpoint2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3602353302332188320730857946494641))))
def endpoint2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6351672375728593236241248782367251))) (.fork (.leaf (0)) (.leaf (1980565403560890776590966098147297))))
def endpoint2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1963454817559314031243824030156265))) (.fork (.leaf (0)) (.leaf (-1066932437077972440003443323414461))))
def endpoint2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (69794815857275681102228338343678))) (.fork (.leaf (8496603395013583982993108810812061)) (.leaf (-3206923463666815135357139665259596))))
def endpoint2DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (377373447392810110628745614790))))
def endpoint2DataPart16 : Table Int := (.fork (.fork (.fork endpoint2DataPart9 endpoint2DataPart10) (.fork endpoint2DataPart11 endpoint2DataPart12)) (.fork (.fork endpoint2DataPart13 endpoint2DataPart14) (.fork (.leaf (0)) endpoint2DataPart15)))
def endpoint2DataTree : Table Int := (.fork endpoint2DataPart8 endpoint2DataPart16)
def endpoint2Data := endpoint2DataTree.get

def endpoint2Factor (i j : Nat) : Int := endpoint2Data (i*8+j)
noncomputable def endpoint2Value : ℝ := ((-43855234958073057117581132108609477462300574051388729702141297090885:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint2_floor (P : Preset) : endpoint2Value≤(L P).eval cut2 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 35184372088832 31905467418207
    1329227995784915872903807060280344576 5192296858534827628530496329220096 (-53931729026351154541966103745525548005246008808428709820159582526377) 38631315588298915858012346199246236 overhead endpoint2Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((31905467418207:Int):ℝ)/((35184372088832:Int):ℝ)=cut2 := by norm_num [cut2]
  rw [price] at estimate
  exact (by norm_num [endpoint2Value,cut2,overhead] : endpoint2Value≤_).trans estimate

def endpoint3DataPart0 : Table Int := (.fork (.fork (.leaf (7393949478482976362070507199012273)) (.leaf (-2814642052862361018894519873855623))) (.fork (.leaf (-1679522859858495707039044262730175)) (.leaf (-1897016088796247553749751326588113))))
def endpoint3DataPart1 : Table Int := (.fork (.fork (.leaf (1509532664136518467167412556854585)) (.leaf (-3535123882561214996845695088096384))) (.fork (.leaf (4045707848812235529676540210970022)) (.leaf (-2102328691636861818211518912566328))))
def endpoint3DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6813008951146435330825974701023519))) (.fork (.leaf (0)) (.leaf (5028621781257845990448608095437070))))
def endpoint3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2830081787077735314974616537208690))) (.fork (.leaf (0)) (.leaf (-1685920169380723770860445830540132))))
def endpoint3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2766281969359692130412937764693794))) (.fork (.leaf (7675301790344857564947936154126186)) (.leaf (-1539592325078882045135005806511857))))
def endpoint3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-796640590518178343338961783080477))) (.fork (.leaf (-2745508877577642916653287505550962)) (.leaf (3766482395921341332717392289465326))))
def endpoint3DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3507461360789330306863779526340555))))
def endpoint3DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4565511693353883738967653794175312))))
def endpoint3DataPart8 : Table Int := (.fork (.fork (.fork endpoint3DataPart0 endpoint3DataPart1) (.fork endpoint3DataPart2 endpoint3DataPart3)) (.fork (.fork endpoint3DataPart4 endpoint3DataPart5) (.fork endpoint3DataPart6 endpoint3DataPart7)))
def endpoint3DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1380882079142420780620084267937802))) (.fork (.leaf (625890136725329943288697305799770)) (.leaf (-2630977436525018859863762191574411))))
def endpoint3DataPart10 : Table Int := (.fork (.fork (.leaf (6409062032064651574172846276347899)) (.leaf (2621928130858124394528776008596098))) (.fork (.leaf (775260036454505307496841343240980)) (.leaf (-1061877525671322125755751864325075))))
def endpoint3DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5017348492956088575643425552766583))))
def endpoint3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5353218557267666438337185626256781))) (.fork (.leaf (0)) (.leaf (2627180581978516308116400404659720))))
def endpoint3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2700164270750827069102177464208757))) (.fork (.leaf (0)) (.leaf (-964393525539788385337761912667527))))
def endpoint3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (230622511288298522885148502824402))) (.fork (.leaf (8650224094318525777484799522505431)) (.leaf (-2677026219832307926393278286673696))))
def endpoint3DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5355691596326793200166353216))))
def endpoint3DataPart16 : Table Int := (.fork (.fork (.fork endpoint3DataPart9 endpoint3DataPart10) (.fork endpoint3DataPart11 endpoint3DataPart12)) (.fork (.fork endpoint3DataPart13 endpoint3DataPart14) (.fork (.leaf (0)) endpoint3DataPart15)))
def endpoint3DataTree : Table Int := (.fork endpoint3DataPart8 endpoint3DataPart16)
def endpoint3Data := endpoint3DataTree.get

def endpoint3Factor (i j : Nat) : Int := endpoint3Data (i*8+j)
noncomputable def endpoint3Value : ℝ := ((-28572496466644804141973766306423427437211391507228821519563858109161:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint3_floor (P : Preset) : endpoint3Value≤(L P).eval cut3 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1125899906842624 1487609008879565
    41538374868278621028243970633760768 5192296858534827628530496329220096 (-43254426954264332807735910844285457236198214873224908405034514215404) 30743318255086829814562372422365437 overhead endpoint3Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((1487609008879565:Int):ℝ)/((1125899906842624:Int):ℝ)=cut3 := by norm_num [cut3]
  rw [price] at estimate
  exact (by norm_num [endpoint3Value,cut3,overhead] : endpoint3Value≤_).trans estimate

def endpoint4DataPart0 : Table Int := (.fork (.fork (.leaf (7778377125274837824409919056492694)) (.leaf (-3375893794954976860876687554610493))) (.fork (.leaf (-2117579468445475814771541267517536)) (.leaf (-2856451315280618166493963528806083))))
def endpoint4DataPart1 : Table Int := (.fork (.fork (.leaf (1999508719150422679652911791532130)) (.leaf (-4542888832938125104339811654556421))) (.fork (.leaf (5961254290029409592479572420551642)) (.leaf (-2316993065525955657745684759544560))))
def endpoint4DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7614930808509962561634538410448847))) (.fork (.leaf (0)) (.leaf (5157170431896576769928306036096601))))
def endpoint4DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3461314766760187772231974754870200))) (.fork (.leaf (0)) (.leaf (-2198512122258993064341815441887783))))
def endpoint4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4215954497195165864112392716933488))) (.fork (.leaf (8258614995870916157306818147499514)) (.leaf (-1291651713657430169248897496939072))))
def endpoint4DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1156048343834615281693533159698994))) (.fork (.leaf (-3616086445946828892795372785421249)) (.leaf (5867502843495182351359397885954667))))
def endpoint4DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3688406872854626572540491208833590))))
def endpoint4DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4392040227086477998589400605353565))))
def endpoint4DataPart8 : Table Int := (.fork (.fork (.fork endpoint4DataPart0 endpoint4DataPart1) (.fork endpoint4DataPart2 endpoint4DataPart3)) (.fork (.fork endpoint4DataPart4 endpoint4DataPart5) (.fork endpoint4DataPart6 endpoint4DataPart7)))
def endpoint4DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1696092633964319378155739487755284))) (.fork (.leaf (1425716719618056677546332622707894)) (.leaf (-2505834104406463983487136484402946))))
def endpoint4DataPart10 : Table Int := (.fork (.fork (.leaf (6424179248892255872671927532587096)) (.leaf (3235957551266354487597170108495034))) (.fork (.leaf (1445939251255063602332779441365828)) (.leaf (18455583216713507192528549336185))))
def endpoint4DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6838557209641717760787571955371419))))
def endpoint4DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4278152144520529578647431412419450))) (.fork (.leaf (0)) (.leaf (3914928040575787485405411720592898))))
def endpoint4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3656712406826528736665387439026547))) (.fork (.leaf (0)) (.leaf (-557747202059405690618944797694714))))
def endpoint4DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (530171494104474958259005535421947))) (.fork (.leaf (9096872570538160592382334586904402)) (.leaf (-1880729952828230865590289503760751))))
def endpoint4DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (42725245593180419732176597170516))))
def endpoint4DataPart16 : Table Int := (.fork (.fork (.fork endpoint4DataPart9 endpoint4DataPart10) (.fork endpoint4DataPart11 endpoint4DataPart12)) (.fork (.fork endpoint4DataPart13 endpoint4DataPart14) (.fork (.leaf (0)) endpoint4DataPart15)))
def endpoint4DataTree : Table Int := (.fork endpoint4DataPart8 endpoint4DataPart16)
def endpoint4Data := endpoint4DataTree.get

def endpoint4Factor (i j : Nat) : Int := endpoint4Data (i*8+j)
noncomputable def endpoint4Value : ℝ := ((-12028124949831476967918273048983732973633921162368665756908311888999:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint4_floor (P : Preset) : endpoint4Value≤(L P).eval cut4 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 2
    46768052394588893382517914646921056628989841375232 5192296858534827628530496329220096 (-34252222907844029045078277033206489665687498456577356771011521632345) 24019190438912522843839964905860110 overhead endpoint4Factor (by decide) (by decide) (by decide) (by decide)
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
noncomputable def dual0Price : ℝ := ((2335762669593157:ℝ)/9007199254740992)
def dual0DataPart0 : Table Int := (.fork (.fork (.leaf (8481532860123003190504992727599023)) (.leaf (-1448797480152910374409252144327451))) (.fork (.leaf (-716500274518556569226881477771437)) (.leaf (-142569947903357301895194580494823))))
def dual0DataPart1 : Table Int := (.fork (.fork (.leaf (505865016149418113127328523780517)) (.leaf (-1385110465728381565159496237871408))) (.fork (.leaf (491465236490336078036236299824338)) (.leaf (-1375645587710392199561384281443076))))
def dual0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6636378925492829035366683852694277))) (.fork (.leaf (0)) (.leaf (3419173329569624123534645916808756))))
def dual0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1908737996818834401094320805134424))) (.fork (.leaf (0)) (.leaf (298553000867138202516286315177213))))
def dual0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-159783772342875338560165149141099))) (.fork (.leaf (8252207562236561669211245039467538)) (.leaf (-1759639581319887599901098798228234))))
def dual0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-477304276382012152781973536071738))) (.fork (.leaf (-835085974948192884830749741815836)) (.leaf (-482654603478444561168328754439675))))
def dual0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6171113931610629875944412539283152))))
def dual0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4840292078093846945041623110968491))))
def dual0DataPart8 : Table Int := (.fork (.fork (.fork dual0DataPart0 dual0DataPart1) (.fork dual0DataPart2 dual0DataPart3)) (.fork (.fork dual0DataPart4 dual0DataPart5) (.fork dual0DataPart6 dual0DataPart7)))
def dual0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (741537568537188894954699306767665))) (.fork (.leaf (-436259742004500983579718318212792)) (.leaf (-2010339145501150413256256265611760))))
def dual0DataPart10 : Table Int := (.fork (.fork (.leaf (8154560676214786856784058411583347)) (.leaf (1446726054296279666216612366973003))) (.fork (.leaf (-616377223147166031840760658782804)) (.leaf (-2186940851576876034380131065768099))))
def dual0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1933219803486649296094785639715921))))
def dual0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8085470833351896904342588620222444))) (.fork (.leaf (0)) (.leaf (1313668861633249311696904621550325))))
def dual0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (677345782939765090534608313978571))) (.fork (.leaf (0)) (.leaf (-612866298647435056707651015562367))))
def dual0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (165806383242581067549321819383432))) (.fork (.leaf (8427144189745778102309176243531821)) (.leaf (-3485627314637801287278998504674644))))
def dual0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3054574311782982790224909843914))))
def dual0DataPart16 : Table Int := (.fork (.fork (.fork dual0DataPart9 dual0DataPart10) (.fork dual0DataPart11 dual0DataPart12)) (.fork (.fork dual0DataPart13 dual0DataPart14) (.fork (.leaf (0)) dual0DataPart15)))
def dual0DataTree : Table Int := (.fork dual0DataPart8 dual0DataPart16)
def dual0Data := dual0DataTree.get

def dual0Factor (i j : Nat) : Int := dual0Data (i*8+j)
noncomputable def dual0Value : ℝ := ((-80849096077630042502852857662060539759019626687978043944927282983791:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual0_floor (P : Preset) : dual0Value≤(L P).eval dual0Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 9007199254740992 2335762669593157
    5192296858534827628530496329220096 5192296858534827628530496329220096 (-83730692060331545461460644004146773068052455158400114734534072299126) 22875256992018689277740721045013753 overhead dual0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((2335762669593157:Int):ℝ)/((9007199254740992:Int):ℝ)=dual0Price := by norm_num [dual0Price]
  rw [price] at estimate
  exact (by norm_num [dual0Value,dual0Price,overhead] : dual0Value≤_).trans estimate

theorem exclude0 (P : Preset) : ¬ (Covers L P w0 lower ∧ Covers L P w1 lower) := by
  have price : (1-((2335762669593157:ℝ)/4555114251482135))*w0+((2335762669593157:ℝ)/4555114251482135)*w1=dual0Price := by norm_num [w0,w1,dual0Price]
  have gap : (1-((2335762669593157:ℝ)/4555114251482135))*cap0+((2335762669593157:ℝ)/4555114251482135)*cap1+lower<dual0Value := by norm_num [cap0,cap1,lower,dual0Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((2335762669593157:ℝ)/4555114251482135))
    (by rw [price]; exact dual0_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap0_value] using l v0Preset,by simpa only [cap1_value] using r v1Preset⟩
noncomputable def dual1Price : ℝ := ((6416933644041201:ℝ)/9007199254740992)
def dual1DataPart0 : Table Int := (.fork (.fork (.leaf (7708431976205505337887179240564929)) (.leaf (-2065878230192855728182381038825979))) (.fork (.leaf (-1139359399052998107848067291039279)) (.leaf (-866320607882350141869634131790645))))
def dual1DataPart1 : Table Int := (.fork (.fork (.leaf (936913643268114831546486286573065)) (.leaf (-2320571136177888605969081974672239))) (.fork (.leaf (1965799213171239941273459363008351)) (.leaf (-1728206589430098378532414788414820))))
def dual1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6564313259214903568287464426140969))) (.fork (.leaf (0)) (.leaf (4314079838888094973815746092105653))))
def dual1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2121108895763197545782568601740123))) (.fork (.leaf (0)) (.leaf (-802544299167464664068978706040038))))
def dual1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1205430864082785571331186608992381))) (.fork (.leaf (7713548807080014611862966301397035)) (.leaf (-1726935617359841166071558285010352))))
def dual1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-508826170379620565343388171778970))) (.fork (.leaf (-1742469715765107739541039369406005)) (.leaf (1331854078882883457204666854011119))))
def dual1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4943340375481028841674894609711646))))
def dual1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4626440606210224034104111518640169))))
def dual1DataPart8 : Table Int := (.fork (.fork (.fork dual1DataPart0 dual1DataPart1) (.fork dual1DataPart2 dual1DataPart3)) (.fork (.fork dual1DataPart4 dual1DataPart5) (.fork dual1DataPart6 dual1DataPart7)))
def dual1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (975032747078696189563915141993857))) (.fork (.leaf (-77230210398805270869499453151785)) (.leaf (-2392822074572565460444445466665715))))
def dual1DataPart10 : Table Int := (.fork (.fork (.leaf (7123347764529485795025842475651350)) (.leaf (1885236843990344724980807901696136))) (.fork (.leaf (20326957524768469212098349126692)) (.leaf (-1861777701847827646638519904302481))))
def dual1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2997890706455979024491119697458392))))
def dual1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6882693495836978620681235600830729))) (.fork (.leaf (0)) (.leaf (1731694111734869777008495115456984))))
def dual1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1584209417698175717311693711059679))) (.fork (.leaf (0)) (.leaf (-1015678908739345849545902493156810))))
def dual1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (37091288197157476519665838243070))) (.fork (.leaf (8473728313891598435325411584042636)) (.leaf (-3391842008440081187006027124840957))))
def dual1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4111070051362899934713723611127))))
def dual1DataPart16 : Table Int := (.fork (.fork (.fork dual1DataPart9 dual1DataPart10) (.fork dual1DataPart11 dual1DataPart12)) (.fork (.fork dual1DataPart13 dual1DataPart14) (.fork (.leaf (0)) dual1DataPart15)))
def dual1DataTree : Table Int := (.fork dual1DataPart8 dual1DataPart16)
def dual1Data := dual1DataTree.get

def dual1Factor (i j : Nat) : Int := dual1Data (i*8+j)
noncomputable def dual1Value : ℝ := ((-53394515105722727280886883823912972522242354377224714285119388015569:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual1_floor (P : Preset) : dual1Value≤(L P).eval dual1Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 9007199254740992 6416933644041201
    5192296858534827628530496329220096 5192296858534827628530496329220096 (-61310991574263944277230884196492822478854734315921691145292939815301) 28635091555774186334721169212043852 overhead dual1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((6416933644041201:Int):ℝ)/((9007199254740992:Int):ℝ)=dual1Price := by norm_num [dual1Price]
  rw [price] at estimate
  exact (by norm_num [dual1Value,dual1Price,overhead] : dual1Value≤_).trans estimate

theorem exclude1 (P : Preset) : ¬ (Covers L P w1 lower ∧ Covers L P w2 lower) := by
  have price : (1-((930909696279533:ℝ)/1805761703854455))*w1+((930909696279533:ℝ)/1805761703854455)*w2=dual1Price := by norm_num [w1,w2,dual1Price]
  have gap : (1-((930909696279533:ℝ)/1805761703854455))*cap1+((930909696279533:ℝ)/1805761703854455)*cap2+lower<dual1Value := by norm_num [cap1,cap2,lower,dual1Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((930909696279533:ℝ)/1805761703854455))
    (by rw [price]; exact dual1_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap1_value] using l v1Preset,by simpa only [cap2_value] using r v2Preset⟩
noncomputable def dual2Price : ℝ := ((4974282734736831:ℝ)/4503599627370496)
def dual2DataPart0 : Table Int := (.fork (.fork (.leaf (7398578705802784310200918931715641)) (.leaf (-2577745867812722799766641901905991))) (.fork (.leaf (-1503532786549972242093287521224227)) (.leaf (-1542235912288040500150998470797696))))
def dual2DataPart1 : Table Int := (.fork (.fork (.leaf (1319038396486003155497692309711167)) (.leaf (-3135911790422799957459348303677963))) (.fork (.leaf (3332929980736277243373108527519829)) (.leaf (-1994059138427755815291090132432447))))
def dual2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6652846244375962700811395723013028))) (.fork (.leaf (0)) (.leaf (4864930565097023759924539810354315))))
def dual2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2565714851524849319859035079841669))) (.fork (.leaf (0)) (.leaf (-1440086477446308253083100355451555))))
def dual2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2225277339754076391006142747645410))) (.fork (.leaf (7592132308393463995082126197697083)) (.leaf (-1623717433287249349344187177791499))))
def dual2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-676072256309959335631909611707843))) (.fork (.leaf (-2422881814141786659737112810475380)) (.leaf (2946985114590957985564885328369975))))
def dual2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3888090023100383474653759552148519))))
def dual2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4553162867077053296998186081752046))))
def dual2DataPart8 : Table Int := (.fork (.fork (.fork dual2DataPart0 dual2DataPart1) (.fork dual2DataPart2 dual2DataPart3)) (.fork (.fork dual2DataPart4 dual2DataPart5) (.fork dual2DataPart6 dual2DataPart7)))
def dual2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1243341311294380032842183016553581))) (.fork (.leaf (359852042954246447896806840859508)) (.leaf (-2598408426398467128290754873107601))))
def dual2DataPart10 : Table Int := (.fork (.fork (.leaf (6552479100665526963327938006673837)) (.leaf (2369848651532190607180243884499340))) (.fork (.leaf (525563816378543117547211962636274)) (.leaf (-1387887045540570813615216914558070))))
def dual2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4278963715692989879816722569383463))))
def dual2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5843024610025975177677399041555792))) (.fork (.leaf (0)) (.leaf (2272079687042277337023623854796133))))
def dual2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2330081534220953596140061375884093))) (.fork (.leaf (0)) (.leaf (-1046817798578030987562111476655204))))
def dual2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (137676651241218979553093238822896))) (.fork (.leaf (8550555826978604776821693441413096)) (.leaf (-2964202810955479246776927698167963))))
def dual2DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5309714498033394741249501995632))))
def dual2DataPart16 : Table Int := (.fork (.fork (.fork dual2DataPart9 dual2DataPart10) (.fork dual2DataPart11 dual2DataPart12)) (.fork (.fork dual2DataPart13 dual2DataPart14) (.fork (.leaf (0)) dual2DataPart15)))
def dual2DataTree : Table Int := (.fork dual2DataPart8 dual2DataPart16)
def dual2Data := dual2DataTree.get

def dual2Factor (i j : Nat) : Int := dual2Data (i*8+j)
noncomputable def dual2Value : ℝ := ((-35786904100412944535014038566149300606676696831025619332675271079881:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual2_floor (P : Preset) : dual2Value≤(L P).eval dual2Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 4503599627370496 4974282734736831
    10384593717069655257060992658440192 5192296858534827628530496329220096 (-48060302705362625699923940112766881186057025119366716974355175157936) 25936186262032480150753068493276953 overhead dual2Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((4974282734736831:Int):ℝ)/((4503599627370496:Int):ℝ)=dual2Price := by norm_num [dual2Price]
  rw [price] at estimate
  exact (by norm_num [dual2Value,dual2Price,overhead] : dual2Value≤_).trans estimate

theorem exclude2 (P : Preset) : ¬ (Covers L P w2 lower ∧ Covers L P w3 lower) := by
  have price : (1-((104819282957801:ℝ)/219527913885497))*w2+((104819282957801:ℝ)/219527913885497)*w3=dual2Price := by norm_num [w2,w3,dual2Price]
  have gap : (1-((104819282957801:ℝ)/219527913885497))*cap2+((104819282957801:ℝ)/219527913885497)*cap3+lower<dual2Value := by norm_num [cap2,cap3,lower,dual2Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((104819282957801:ℝ)/219527913885497))
    (by rw [price]; exact dual2_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap2_value] using l v2Preset,by simpa only [cap3_value] using r v3Preset⟩
noncomputable def dual3Price : ℝ := ((7309855161900919:ℝ)/4503599627370496)
def dual3DataPart0 : Table Int := (.fork (.fork (.leaf (7515738508710049441129945546819236)) (.leaf (-3091383393955256820008353499626042))) (.fork (.leaf (-1892134568874403191334624244639627)) (.leaf (-2351023718640058250230609878014030))))
def dual3DataPart1 : Table Int := (.fork (.fork (.leaf (1744928882074852678872443532893995)) (.leaf (-4022094201064216531800957607819397))) (.fork (.leaf (4953839895812459335281125151529988)) (.leaf (-2214886970153469645462112025849522))))
def dual3DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7133361830612565171467969451333634))) (.fork (.leaf (0)) (.leaf (5133742416901078328596424486804193))))
def dual3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3149596055615868581533288431231081))) (.fork (.leaf (0)) (.leaf (-1947834052985826019371069142801717))))
def dual3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3455795951787303389255141859946357))) (.fork (.leaf (7898168224855878696081397482480176)) (.leaf (-1419496094647390783889969814919656))))
def dual3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-964670374621883012432903025941057))) (.fork (.leaf (-3151877480207770617546003411441460)) (.leaf (4782478835177361792043048841039180))))
def dual3DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3340741818093482555048336286820035))))
def dual3DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4552442231060244031067074252336385))))
def dual3DataPart8 : Table Int := (.fork (.fork (.fork dual3DataPart0 dual3DataPart1) (.fork dual3DataPart2 dual3DataPart3)) (.fork (.fork dual3DataPart4 dual3DataPart5) (.fork dual3DataPart6 dual3DataPart7)))
def dual3DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1541059142941598090289284858130090))) (.fork (.leaf (993196420120090418611509285276593)) (.leaf (-2604355373116549112956769815741915))))
def dual3DataPart10 : Table Int := (.fork (.fork (.leaf (6354746900802646123095244491863234)) (.leaf (2925597611712432376916505130794992))) (.fork (.leaf (1091782339765304670749272788974192)) (.leaf (-579721043722680177640879171587640))))
def dual3DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5937305387502682848164539894092373))))
def dual3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4798021995074893978841656273077102))) (.fork (.leaf (0)) (.leaf (3171908927604552327657722902629466))))
def dual3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3159126063744446222829580900108895))) (.fork (.leaf (0)) (.leaf (-795302699632792176756662004073105))))
def dual3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (366778044287116178670660632338295))) (.fork (.leaf (8835360851850894958156324169717105)) (.leaf (-2294970118470906161349037097894298))))
def dual3DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6472890267932808251945309919354))))
def dual3DataPart16 : Table Int := (.fork (.fork (.fork dual3DataPart9 dual3DataPart10) (.fork dual3DataPart11 dual3DataPart12)) (.fork (.fork dual3DataPart13 dual3DataPart14) (.fork (.leaf (0)) dual3DataPart15)))
def dual3DataTree : Table Int := (.fork dual3DataPart8 dual3DataPart16)
def dual3Data := dual3DataTree.get

def dual3Factor (i j : Nat) : Int := dual3Data (i*8+j)
noncomputable def dual3Value : ℝ := ((-5109176500228762306670923737022209321185287861344013252408620870247:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
theorem dual3_floor (P : Preset) : dual3Value≤(L P).eval dual3Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 4503599627370496 7309855161900919
    10384593717069655257060992658440192 5192296858534827628530496329220096 (-38472827172705561246916243105367328253530048503052258597613717916959) 34965013232694342877824006917201021 overhead dual3Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((7309855161900919:Int):ℝ)/((4503599627370496:Int):ℝ)=dual3Price := by norm_num [dual3Price]
  rw [price] at estimate
  exact (by norm_num [dual3Value,dual3Price,overhead] : dual3Value≤_).trans estimate

theorem exclude3 (P : Preset) : ¬ (Covers L P w3 lower ∧ Covers L P w4 lower) := by
  have price : (1-((680274532139336:ℝ)/1527529475837811))*w3+((680274532139336:ℝ)/1527529475837811)*w4=dual3Price := by norm_num [w3,w4,dual3Price]
  have gap : (1-((680274532139336:ℝ)/1527529475837811))*cap3+((680274532139336:ℝ)/1527529475837811)*cap4+lower<dual3Value := by norm_num [cap3,cap4,lower,dual3Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((680274532139336:ℝ)/1527529475837811))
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

end SpectralMenus.DenseRay5100K4
