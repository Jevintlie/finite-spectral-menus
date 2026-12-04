import SingleSiteRay

namespace SpectralMenus.DenseRay5101K4
open PackedBand PackedTrace PivotBox ArchiveModel
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
-- NPZ SHA-256 67d62a467cc0821ac34fb27d2615b889164f64e9561f52892abcd716b91ad6eb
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
noncomputable def upper : ℝ := ((8220226029909505:ℝ)/576460752303423488)
noncomputable def lower : ℝ := ((8214461422386471:ℝ)/576460752303423488)
noncomputable def duration : ℝ := ((2:ℝ)/1)
noncomputable def cut0 : ℝ := ((0:ℝ)/1)
noncomputable def cut1 : ℝ := ((11837405:ℝ)/67108864)
noncomputable def cut2 : ℝ := ((184156030545595:ℝ)/562949953421312)
noncomputable def cut3 : ℝ := ((429329881738429:ℝ)/562949953421312)
noncomputable def cut4 : ℝ := ((2:ℝ)/1)
noncomputable def w0 : ℝ := ((0:ℝ)/1)
noncomputable def w1 : ℝ := ((6354284551327835:ℝ)/36028797018963968)
noncomputable def w2 : ℝ := ((5886660162926385:ℝ)/18014398509481984)
noncomputable def w3 : ℝ := ((3430021673731891:ℝ)/4503599627370496)
noncomputable def w4 : ℝ := ((8990787837672693:ℝ)/4503599627370496)
def u0DataPart0 : Table Int := (.fork (.fork (.leaf (-1388071812383331)) (.leaf (59097276656352))) (.fork (.leaf (5547881176157140)) (.leaf (14315699397978012))))
def u0DataPart1 : Table Int := (.fork (.fork (.leaf (-23577321221781600)) (.leaf (1433285562588320))) (.fork (.leaf (17547667305790836)) (.leaf (-13948502880865758))))
def u0DataTree : Table Int := (.fork u0DataPart0 u0DataPart1)
def u0Data := u0DataTree.get

def u0 (i _ : Nat) : Int := u0Data i
noncomputable def u0Line : Line := ⟨((-7786647554064464885231188689435748292184893465731:ℝ)/2923003274661804182533460331424018182134522970112),((62796436483148382252524910670557903800168104030465:ℝ)/23384026197294433460267682651392145457076183760896)⟩
theorem u0_ray : ∃ P : Preset, P.val*basis 8 1 u0 1=basis 8 1 u0 1 ∧ L P=u0Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u0
    (g:=(1298074214633706172665066494531069)) (ta:=(996690886920251505309592152247775781399666363613568)) (tc:=(866295302552520855970451304268090612887371337697856)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u0Line,base,overhead]
noncomputable def u0Preset := Classical.choose u0_ray
theorem u0_line : L u0Preset=u0Line := (Classical.choose_spec u0_ray).2
theorem u0_span : u0Preset.val*basis 8 1 u0 1=basis 8 1 u0 1 := (Classical.choose_spec u0_ray).1

def basisScale0 : Int := 36028797018963968
theorem archived_span0 : u0Preset.val*basis 8 1 u0 basisScale0=basis 8 1 u0 basisScale0 := RayTrace.fix_scaled u0_span _
def u1DataPart0 : Table Int := (.fork (.fork (.leaf (-2896206721307960)) (.leaf (-10566272228402100))) (.fork (.leaf (11435443591381756)) (.leaf (-7367919513345491))))
def u1DataPart1 : Table Int := (.fork (.fork (.leaf (13930485414631094)) (.leaf (-15919485780650366))) (.fork (.leaf (-19081657637102372)) (.leaf (-13467975897753856))))
def u1DataTree : Table Int := (.fork u1DataPart0 u1DataPart1)
def u1Data := u1DataTree.get

def u1 (i _ : Nat) : Int := u1Data i
noncomputable def u1Line : Line := ⟨((-111657575682557769669530007080064414915856341896395:ℝ)/46768052394588900773602289207414284537944313167872),((52296734204793510306176927401575794750964939195103:ℝ)/46768052394588900773602289207414284537944313167872)⟩
theorem u1_ray : ∃ P : Preset, P.val*basis 8 1 u1 1=basis 8 1 u1 1 ∧ L P=u1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u1
    (g:=(1298074214633707112276425321912129)) (ta:=(893260605460462157356240056640515319326850735171160)) (tc:=(279926192460494722164078022125834584437256143439080)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u1Line,base,overhead]
noncomputable def u1Preset := Classical.choose u1_ray
theorem u1_line : L u1Preset=u1Line := (Classical.choose_spec u1_ray).2
theorem u1_span : u1Preset.val*basis 8 1 u1 1=basis 8 1 u1 1 := (Classical.choose_spec u1_ray).1

def basisScale1 : Int := 36028797018963968
theorem archived_span1 : u1Preset.val*basis 8 1 u1 basisScale1=basis 8 1 u1 basisScale1 := RayTrace.fix_scaled u1_span _
def u2DataPart0 : Table Int := (.fork (.fork (.leaf (-3066335791069917)) (.leaf (-13138014965072270))) (.fork (.leaf (30033225492612568)) (.leaf (-20265470467362720))))
def u2DataPart1 : Table Int := (.fork (.fork (.leaf (24394900800337436)) (.leaf (-29633924312076524))) (.fork (.leaf (-28127023574183632)) (.leaf (-37857535168579552))))
def u2DataTree : Table Int := (.fork u2DataPart0 u2DataPart1)
def u2Data := u2DataTree.get

def u2 (i _ : Nat) : Int := u2Data i
noncomputable def u2Line : Line := ⟨((-211024141219100087492201459774788423735275310965323:ℝ)/93536104789177772729433359504023579261501484040192),((67020853792273822934935592656720899338183592668527:ℝ)/93536104789177772729433359504023579261501484040192)⟩
theorem u2_ray : ∃ P : Preset, P.val*basis 8 1 u2 1=basis 8 1 u2 1 ∧ L P=u2Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u2
    (g:=(5192296858534826849398045006901613)) (ta:=(3376386259505601399875223356396614779764404975445168)) (tc:=(518542935964967896436381963187690756767215285893664)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u2Line,base,overhead]
noncomputable def u2Preset := Classical.choose u2_ray
theorem u2_line : L u2Preset=u2Line := (Classical.choose_spec u2_ray).2
theorem u2_span : u2Preset.val*basis 8 1 u2 1=basis 8 1 u2 1 := (Classical.choose_spec u2_ray).1

def basisScale2 : Int := 72057594037927936
theorem archived_span2 : u2Preset.val*basis 8 1 u2 basisScale2=basis 8 1 u2 basisScale2 := RayTrace.fix_scaled u2_span _
def u3DataPart0 : Table Int := (.fork (.fork (.leaf (4857391216339041)) (.leaf (-11086792212658496))) (.fork (.leaf (127484123169227984)) (.leaf (-104825238284068480))))
def u3DataPart1 : Table Int := (.fork (.fork (.leaf (110005959462491984)) (.leaf (-100423803060271104))) (.fork (.leaf (-85627485850565328)) (.leaf (-161775735549503968))))
def u3DataTree : Table Int := (.fork u3DataPart0 u3DataPart1)
def u3Data := u3DataTree.get

def u3 (i _ : Nat) : Int := u3Data i
noncomputable def u3Line : Line := ⟨((-1589837550558866120045126118902357314565344255780507:ℝ)/748288838313422033745038451559775741397958169460736),((814388537710342177534764847517458836514425147807913:ℝ)/1496577676626844067490076903119551482795916338921472)⟩
theorem u3_ray : ∃ P : Preset, P.val*basis 8 1 u3 1=basis 8 1 u3 1 ∧ L P=u3Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u3
    (g:=(83076749736557213149028383765124033)) (ta:=(50874801617883715841444035804875434066091016184976224)) (tc:=(4169565007982864265765950028589056185724766814318720)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u3Line,base,overhead]
noncomputable def u3Preset := Classical.choose u3_ray
theorem u3_line : L u3Preset=u3Line := (Classical.choose_spec u3_ray).2
theorem u3_span : u3Preset.val*basis 8 1 u3 1=basis 8 1 u3 1 := (Classical.choose_spec u3_ray).1

def basisScale3 : Int := 288230376151711744
theorem archived_span3 : u3Preset.val*basis 8 1 u3 basisScale3=basis 8 1 u3 basisScale3 := RayTrace.fix_scaled u3_span _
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
def v1DataPart0 : Table Int := (.fork (.fork (.leaf (2880442515737583)) (.leaf (-180413411426999824))) (.fork (.leaf (92290800380400912)) (.leaf (-426552711726722254))))
def v1DataPart1 : Table Int := (.fork (.fork (.leaf (740807797278610246)) (.leaf (-280411014008104363))) (.fork (.leaf (-687514871107846656)) (.leaf (78119554636131093))))
def v1DataTree : Table Int := (.fork v1DataPart0 v1DataPart1)
def v1Data := v1DataTree.get

def v1 (i _ : Nat) : Int := v1Data i
noncomputable def v1Line : Line := ⟨((-15322221344832187252763230828752072505132178950025907:ℝ)/5986310706507378349699414080590296310296608684113920),((4819850790648667870079238752575546841621730867792081:ℝ)/2394524282602951339879765632236118524118643473645568)⟩
theorem v1_ray : ∃ P : Preset, P.val*basis 8 1 v1 1=basis 8 1 v1 1 ∧ L P=v1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v1
    (g:=(1329227995784915872179302383091558395)) (ta:=(980622166069259984176846773040132640328459452801658048)) (tc:=(629405700977665040762743457983270198216211573108480240)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v1Line,base,overhead]
noncomputable def v1Preset := Classical.choose v1_ray
theorem v1_line : L v1Preset=v1Line := (Classical.choose_spec v1_ray).2
theorem v1_span : v1Preset.val*basis 8 1 v1 1=basis 8 1 v1 1 := (Classical.choose_spec v1_ray).1

noncomputable def cap1 : ℝ := ((-950948888331571571238582954136726329296790969768755531257471559664777:ℝ)/431359146674410236479557031432243848353178648814721012296596974469120)
theorem cap1_value : (L v1Preset).eval w1=cap1 := by
  rw [v1_line]; norm_num [v1Line,w1,cap1,Line.eval]
def v2DataPart0 : Table Int := (.fork (.fork (.leaf (85469440976484177)) (.leaf (298805133347461051))) (.fork (.leaf (-439204506973033589)) (.leaf (244427720653205842))))
def v2DataPart1 : Table Int := (.fork (.fork (.leaf (-372142420531326609)) (.leaf (509747895672963368))) (.fork (.leaf (519601995198513752)) (.leaf (558277548755040521))))
def v2DataTree : Table Int := (.fork v2DataPart0 v2DataPart1)
def v2Data := v2DataTree.get

def v2 (i _ : Nat) : Int := v2Data i
noncomputable def v2Line : Line := ⟨((-445835694280009997442613757536025673807770333478753593:ℝ)/191561942608236107386749953026715828332337605304647680),((10666282905183635356797356722425841825597313684691187:ℝ)/11972621413014756711671872064169739270771100331540480)⟩
theorem v2_ray : ∃ P : Preset, P.val*basis 8 1 v2 1=basis 8 1 v2 1 ∧ L P=v2Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v2
    (g:=(1329227995784915873541883975424953065)) (ta:=(891671388560019994885227515072051347615540666957507186)) (tc:=(199550627439754512822252878832725594380202041824584144)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v2Line,base,overhead]
noncomputable def v2Preset := Classical.choose v2_ray
theorem v2_line : L v2Preset=v2Line := (Classical.choose_spec v2_ray).2
theorem v2_span : v2Preset.val*basis 8 1 v2 1=basis 8 1 v2 1 := (Classical.choose_spec v2_ray).1

noncomputable def cap2 : ℝ := ((-439177583992532635818386016324389258202429856098420985609878586279037:ℝ)/215679573337205118460870019508936559027274444705475566607341526712320)
theorem cap2_value : (L v2Preset).eval w2=cap2 := by
  rw [v2_line]; norm_num [v2Line,w2,cap2,Line.eval]
def v3DataPart0 : Table Int := (.fork (.fork (.leaf (-15991445903827342)) (.leaf (-131844130531691450))) (.fork (.leaf (500575825928119965)) (.leaf (-380682552889905919))))
def v3DataPart1 : Table Int := (.fork (.fork (.leaf (413910896397499944)) (.leaf (-439985954324179242))) (.fork (.leaf (-396582636731618837)) (.leaf (-627619608674413423))))
def v3DataTree : Table Int := (.fork v3DataPart0 v3DataPart1)
def v3Data := v3DataTree.get

def v3 (i _ : Nat) : Int := v3Data i
noncomputable def v3Line : Line := ⟨((-420215008936140610929074900290484580087495909031072839:ℝ)/191561942608236107304847778005317660741776142977990656),((3687232683147101467533503999788928656458065758513525:ℝ)/5986310706507378353276493062666176898180504468062208)⟩
theorem v3_ray : ∃ P : Preset, P.val*basis 8 1 v3 1=basis 8 1 v3 1 ∧ L P=v3Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v3
    (g:=(1329227995784915872973573472452230448)) (ta:=(840430017872281221858149800580969160174991818062145678)) (tc:=(94212466195292675387495566304956605599576716103838272)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v3Line,base,overhead]
noncomputable def v3Preset := Classical.choose v3_ray
theorem v3_line : L v3Preset=v3Line := (Classical.choose_spec v3_ray).2
theorem v3_span : v3Preset.val*basis 8 1 v3 1=basis 8 1 v3 1 := (Classical.choose_spec v3_ray).1

noncomputable def cap3 : ℝ := ((-46492716907596988395733078817856819781654843569975126450389934410417:ℝ)/26959946667150639796082046035267009477907304777105077544995591815168)
theorem cap3_value : (L v3Preset).eval w3=cap3 := by
  rw [v3_line]; norm_num [v3Line,w3,cap3,Line.eval]
def v4DataPart0 : Table Int := (.fork (.fork (.leaf (-40586434706765174)) (.leaf (-21299714593074104))) (.fork (.leaf (-507432373193993416)) (.leaf (427814494673562713))))
def v4DataPart1 : Table Int := (.fork (.fork (.leaf (-458723766829443845)) (.leaf (376518118586632649))) (.fork (.leaf (307055368573962720)) (.leaf (663428833255365300))))
def v4DataTree : Table Int := (.fork v4DataPart0 v4DataPart1)
def v4Data := v4DataTree.get

def v4 (i _ : Nat) : Int := v4Data i
noncomputable def v4Line : Line := ⟨((-49651052390007656895316579675304223036611293046302315:ℝ)/23945242826029513407589422105784214917627732360691712),((48990689313888347899942528695575080428840967669053181:ℝ)/95780971304118053630357688423136859670510929442766848)⟩
theorem v4_ray : ∃ P : Preset, P.val*basis 8 1 v4 1=basis 8 1 v4 1 ∧ L P=v4Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v4
    (g:=(1329227995784915872667343423084952143)) (ta:=(794416838240122510325065274804867568585780688740837040)) (tc:=(54192331729431573097782762768460292709060880156783876)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v4Line,base,overhead]
noncomputable def v4Preset := Classical.choose v4_ray
theorem v4_line : L v4Preset=v4Line := (Classical.choose_spec v4_ray).2
theorem v4_span : v4Preset.val*basis 8 1 v4 1=basis 8 1 v4 1 := (Classical.choose_spec v4_ray).1

noncomputable def cap4 : ℝ := ((-453968950526256906467264738077756417634623156796796650661719421506527:ℝ)/431359146674410236637935403856854381512082878698353711815593042116608)
theorem cap4_value : (L v4Preset).eval w4=cap4 := by
  rw [v4_line]; norm_num [v4Line,w4,cap4,Line.eval]
def endpoint0DataPart0 : Table Int := (.fork (.fork (.leaf (7151211509945882023927575676770977)) (.leaf (654310956475951519021038004593281))) (.fork (.leaf (629391454488486806798998422793725)) (.leaf (656059986003521787500228226169460))))
def endpoint0DataPart1 : Table Int := (.fork (.fork (.leaf (-259139547727807731019987524092781)) (.leaf (-2263998805300528160791592819577287))) (.fork (.leaf (-428559265866691141087971456616226)) (.leaf (618349956463839761826904468195202))))
def endpoint0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5307725558489020605493396634329074))) (.fork (.leaf (0)) (.leaf (646234712030836613182391176595678))))
def endpoint0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2254956002786635533350221566950894))) (.fork (.leaf (0)) (.leaf (199595203010919364254275101162144))))
def endpoint0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-583909389147562111257043468784555))) (.fork (.leaf (6798574940260518428619513506793536)) (.leaf (-223361670322146451576422928437534))))
def endpoint0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1524215804711257646283415299261101))) (.fork (.leaf (-568728298048117217352541669937259)) (.leaf (3028816898979631437480026683763719))))
def endpoint0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3883935344932579432529178292020126))))
def endpoint0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3417745659478829228960736179458537))))
def endpoint0DataPart8 : Table Int := (.fork (.fork (.fork endpoint0DataPart0 endpoint0DataPart1) (.fork endpoint0DataPart2 endpoint0DataPart3)) (.fork (.fork endpoint0DataPart4 endpoint0DataPart5) (.fork endpoint0DataPart6 endpoint0DataPart7)))
def endpoint0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (66818163643572144294998893984135))) (.fork (.leaf (149672290267286925071296859570728)) (.leaf (3150018197642222328759114349542310))))
def endpoint0DataPart10 : Table Int := (.fork (.fork (.leaf (5946032780845815770263715870958259)) (.leaf (664369164622557358976014384691235))) (.fork (.leaf (3254653416277748275735346325936561)) (.leaf (-2129168575719115952487763355947773))))
def endpoint0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1676400594637399845455005028863224))))
def endpoint0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4081504576917035821996735914917934))) (.fork (.leaf (0)) (.leaf (-886240628169269145452151362926626))))
def endpoint0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3264953090531111648489161577092995))) (.fork (.leaf (0)) (.leaf (-2405455221476953615520225693983587))))
def endpoint0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1145781752412174052449172800948994))) (.fork (.leaf (3754013413292955550567267764141133)) (.leaf (2107425423134427814335816398512870))))
def endpoint0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1220024015880579773724595899278))))
def endpoint0DataPart16 : Table Int := (.fork (.fork (.fork endpoint0DataPart9 endpoint0DataPart10) (.fork endpoint0DataPart11 endpoint0DataPart12)) (.fork (.fork endpoint0DataPart13 endpoint0DataPart14) (.fork (.leaf (0)) endpoint0DataPart15)))
def endpoint0DataTree : Table Int := (.fork endpoint0DataPart8 endpoint0DataPart16)
def endpoint0Data := endpoint0DataTree.get

def endpoint0Factor (i j : Nat) : Int := endpoint0Data (i*8+j)
noncomputable def endpoint0Value : ℝ := ((-72203591272664033332235030542794297770691094073989810245386377137539:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint0_floor (P : Preset) : endpoint0Value≤(L P).eval cut0 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 0
    93536104789177786765035829293842113257979682750464 5192296858534827628530496329220096 (-72203591272664033332235030542794279538480423536132914538618965327405) 18232210670537856895706767411810134 overhead endpoint0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((0:Int):ℝ)/((1:Int):ℝ)=cut0 := by norm_num [cut0]
  rw [price] at estimate
  exact (by norm_num [endpoint0Value,cut0,overhead] : endpoint0Value≤_).trans estimate

def endpoint1DataPart0 : Table Int := (.fork (.fork (.leaf (6752996647691384533811525526924644)) (.leaf (833567388420702787116055583382086))) (.fork (.leaf (872804438297223803584034276858934)) (.leaf (962070932398127497676685172264815))))
def endpoint1DataPart1 : Table Int := (.fork (.fork (.leaf (-506632870365615696708882637836337)) (.leaf (-2298809415802939379224309843828317))) (.fork (.leaf (-225500447727040845648142457601143)) (.leaf (465449209765138869310314322374154))))
def endpoint1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4058991859940344817520701900350431))) (.fork (.leaf (0)) (.leaf (-231781773565795033776840802884935))))
def endpoint1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2367170226231083188977474052668483))) (.fork (.leaf (0)) (.leaf (-388438289239101062142743338525572))))
def endpoint1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-730915802184523722356383648882034))) (.fork (.leaf (6470045659261613488973409818503790)) (.leaf (370086999782288212923450698866418))))
def endpoint1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1926684522744621231621250133029313))) (.fork (.leaf (355901919707767278039128557100478)) (.leaf (2735272225308668197508992400086964))))
def endpoint1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (261369633333995580071126780417822))))
def endpoint1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1434233743834073185269339784920010))))
def endpoint1DataPart8 : Table Int := (.fork (.fork (.fork endpoint1DataPart0 endpoint1DataPart1) (.fork endpoint1DataPart2 endpoint1DataPart3)) (.fork (.fork endpoint1DataPart4 endpoint1DataPart5) (.fork endpoint1DataPart6 endpoint1DataPart7)))
def endpoint1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (23883710835090940959194927514849))) (.fork (.leaf (-525728269608972828498777795890516)) (.leaf (3434214155805553002143633393336993))))
def endpoint1DataPart10 : Table Int := (.fork (.fork (.leaf (5467593621966154182137238740146854)) (.leaf (635079846862871045329802447039621))) (.fork (.leaf (3195466842593193535544416973471891)) (.leaf (-2019132748037900256330502121828292))))
def endpoint1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2933737546854842010837390126437712))))
def endpoint1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3631137402630007174820418003320015))) (.fork (.leaf (0)) (.leaf (-2985245997567995941028168753199013))))
def endpoint1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3856952678741095719513228116216507))) (.fork (.leaf (0)) (.leaf (-2959402709876256575419812396697654))))
def endpoint1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-530796444877713088505334015643343))) (.fork (.leaf (3145886841318714098911749680515979)) (.leaf (714173915549946057787054415726399))))
def endpoint1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (15624439260919813869681324572))))
def endpoint1DataPart16 : Table Int := (.fork (.fork (.fork endpoint1DataPart9 endpoint1DataPart10) (.fork endpoint1DataPart11 endpoint1DataPart12)) (.fork (.fork endpoint1DataPart13 endpoint1DataPart14) (.fork (.leaf (0)) endpoint1DataPart15)))
def endpoint1DataTree : Table Int := (.fork endpoint1DataPart8 endpoint1DataPart16)
def endpoint1Data := endpoint1DataTree.get

def endpoint1Factor (i j : Nat) : Int := endpoint1Data (i*8+j)
noncomputable def endpoint1Value : ℝ := ((-29716494775052404781642867325554641335363941764995738387209570898959:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
theorem endpoint1_floor (P : Preset) : endpoint1Value≤(L P).eval cut1 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 67108864 11837405
    1393796574908163946345982392040522594123776 5192296858534827628530496329220096 (-61192703443102383250918522255867455895530611402453283912232522902036) 21877153319421484948697452513213962 overhead endpoint1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((11837405:Int):ℝ)/((67108864:Int):ℝ)=cut1 := by norm_num [cut1]
  rw [price] at estimate
  exact (by norm_num [endpoint1Value,cut1,overhead] : endpoint1Value≤_).trans estimate

def endpoint2DataPart0 : Table Int := (.fork (.fork (.leaf (6873161836279684864668364599434707)) (.leaf (937104604495081343288608909086745))) (.fork (.leaf (1030756179056580780435594630956880)) (.leaf (1169699739317166208396178983179994))))
def endpoint2DataPart1 : Table Int := (.fork (.fork (.leaf (-692743880880440609446949615070195)) (.leaf (-2175753690723192199153400357209772))) (.fork (.leaf (-29848630743902960382923424037120)) (.leaf (298319019252508718107893550760445))))
def endpoint2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4530123777034264415865297695571471))) (.fork (.leaf (0)) (.leaf (507951161236099489849027203628257))))
def endpoint2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1484355266105246155803404041386064))) (.fork (.leaf (0)) (.leaf (-1290168992430003379909916737873162))))
def endpoint2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-814739286149113400544774501254256))) (.fork (.leaf (6621692479007797352309260609660807)) (.leaf (847292203860167103136301684964195))))
def endpoint2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2101562239321682593693241472263692))) (.fork (.leaf (1057902509921167524094461424100080)) (.leaf (2371831016924616264581794771499471))))
def endpoint2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3074144098688023692987245483328209))))
def endpoint2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1346446567901479510753775467372078))))
def endpoint2DataPart8 : Table Int := (.fork (.fork (.fork endpoint2DataPart0 endpoint2DataPart1) (.fork endpoint2DataPart2 endpoint2DataPart3)) (.fork (.fork endpoint2DataPart4 endpoint2DataPart5) (.fork endpoint2DataPart6 endpoint2DataPart7)))
def endpoint2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-15397833230566146880488222511630))) (.fork (.leaf (-1078769120848870329351596005505984)) (.leaf (3359972721439324475788182921042738))))
def endpoint2DataPart10 : Table Int := (.fork (.fork (.leaf (5615672145562805925431132955936488)) (.leaf (572538911121418636531549073668495))) (.fork (.leaf (2842152225807387611789616760394228)) (.leaf (-1736014798709221625163690783116199))))
def endpoint2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2181645185824859739306699038094347))))
def endpoint2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4582804565017639955164785028060847))) (.fork (.leaf (0)) (.leaf (-3227101192385547689654196401621420))))
def endpoint2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3298975853980912435171359043621984))) (.fork (.leaf (0)) (.leaf (-2305404720966440017795557117712828))))
def endpoint2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (198791733096196605494750885591980))) (.fork (.leaf (3641781846403645368256078012764645)) (.leaf (-794917951690583797921653932100784))))
def endpoint2DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (373392108085013198842510866254))))
def endpoint2DataPart16 : Table Int := (.fork (.fork (.fork endpoint2DataPart9 endpoint2DataPart10) (.fork endpoint2DataPart11 endpoint2DataPart12)) (.fork (.fork endpoint2DataPart13 endpoint2DataPart14) (.fork (.leaf (0)) endpoint2DataPart15)))
def endpoint2DataTree : Table Int := (.fork endpoint2DataPart8 endpoint2DataPart16)
def endpoint2Data := endpoint2DataTree.get

def endpoint2Factor (i j : Nat) : Int := endpoint2Data (i*8+j)
noncomputable def endpoint2Value : ℝ := ((-54888756830476477115999929243993215222878044177784657417667434335671:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint2_floor (P : Preset) : endpoint2Value≤(L P).eval cut2 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 562949953421312 184156030545595
    166153499473114484112975882535043072 5192296858534827628530496329220096 (-58152241682182788454909359838812709073940000656200364629103832740745) 22913930542959352054289794056133166 overhead endpoint2Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((184156030545595:Int):ℝ)/((562949953421312:Int):ℝ)=cut2 := by norm_num [cut2]
  rw [price] at estimate
  exact (by norm_num [endpoint2Value,cut2,overhead] : endpoint2Value≤_).trans estimate

def endpoint3DataPart0 : Table Int := (.fork (.fork (.leaf (7529121342755061897116714265743376)) (.leaf (1166983856143053236707851138977591))) (.fork (.leaf (1397806485673652308174289612337349)) (.leaf (1659786856428557917549715489834235))))
def endpoint3DataPart1 : Table Int := (.fork (.fork (.leaf (-1146629019961016343560872434698877)) (.leaf (-1767634930193327816716623175550839))) (.fork (.leaf (478394464284301040198208563928860)) (.leaf (-147022121001735950560213220130002))))
def endpoint3DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5492265319384965469781331140877513))) (.fork (.leaf (0)) (.leaf (778452532634566849662064314327113))))
def endpoint3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-629754335576014024552023922588871))) (.fork (.leaf (0)) (.leaf (-1182395974411946097412698427774452))))
def endpoint3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1029005992119950147615037210418448))) (.fork (.leaf (7237204003444918879803932155096057)) (.leaf (1814158308168312777250191621767205))))
def endpoint3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2391327017299634562489552961812466))) (.fork (.leaf (2448190615754009452730444439586171)) (.leaf (1665246095363839313996984926648751))))
def endpoint3DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4562223336152865703737052711115391))))
def endpoint3DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2768070049310658543067861924821369))))
def endpoint3DataPart8 : Table Int := (.fork (.fork (.fork endpoint3DataPart0 endpoint3DataPart1) (.fork endpoint3DataPart2 endpoint3DataPart3)) (.fork (.fork endpoint3DataPart4 endpoint3DataPart5) (.fork endpoint3DataPart6 endpoint3DataPart7)))
def endpoint3DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-106474561883602104166029676793041))) (.fork (.leaf (-2372156711830928070004009280800719)) (.leaf (3020308994301514252688478956523726))))
def endpoint3DataPart10 : Table Int := (.fork (.fork (.leaf (6387812534293485953525610095675123)) (.leaf (460628830699229238970863460858257))) (.fork (.leaf (1861985768854162410623938055021180)) (.leaf (-987836937321094632807855932554182))))
def endpoint3DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2646003774188754839233704919166815))))
def endpoint3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6148784229634751040376541140875229))) (.fork (.leaf (0)) (.leaf (-2703580547794389266557612397617620))))
def endpoint3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2474935621107376734345675498539741))) (.fork (.leaf (0)) (.leaf (-1555243557472469539284743750671783))))
def endpoint3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1570965713968736737282826730521000))) (.fork (.leaf (4875706578811219892368754677795593)) (.leaf (-2717721522024729485228374646669046))))
def endpoint3DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (315662174421180664046330371346))))
def endpoint3DataPart16 : Table Int := (.fork (.fork (.fork endpoint3DataPart9 endpoint3DataPart10) (.fork endpoint3DataPart11 endpoint3DataPart12)) (.fork (.fork endpoint3DataPart13 endpoint3DataPart14) (.fork (.leaf (0)) endpoint3DataPart15)))
def endpoint3DataTree : Table Int := (.fork endpoint3DataPart8 endpoint3DataPart16)
def endpoint3Data := endpoint3DataTree.get

def endpoint3Factor (i j : Nat) : Int := endpoint3Data (i*8+j)
noncomputable def endpoint3Value : ℝ := ((-46475695283220859067331815831344199265929468404491977014759269984405:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint3_floor (P : Preset) : endpoint3Value≤(L P).eval cut3 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 562949953421312 429329881738429
    166153499473114484112975882535043072 5192296858534827628530496329220096 (-54083980286362938603659099809548365614036692353066656730158162392418) 21545199347664190036048861977359155 overhead endpoint3Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((429329881738429:Int):ℝ)/((562949953421312:Int):ℝ)=cut3 := by norm_num [cut3]
  rw [price] at estimate
  exact (by norm_num [endpoint3Value,cut3,overhead] : endpoint3Value≤_).trans estimate

def endpoint4DataPart0 : Table Int := (.fork (.fork (.leaf (9448730447524607346221469279905056)) (.leaf (1635161677973311629374697113461044))) (.fork (.leaf (2148106638434448391060230002693042)) (.leaf (2662813864091379949130554382512813))))
def endpoint4DataPart1 : Table Int := (.fork (.fork (.leaf (-2077876387965711867346291789720642)) (.leaf (-913717092829824901894454489290590))) (.fork (.leaf (1525939007617641038753395718011885)) (.leaf (-1066530320308214824589237849951736))))
def endpoint4DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7212874053537841262267139810224946))) (.fork (.leaf (0)) (.leaf (-143523948944244590572753276324612))))
def endpoint4DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-70041981165882906876811149638049))) (.fork (.leaf (0)) (.leaf (366445878312239507137943446964852))))
def endpoint4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1545469744357601556309086800903549))) (.fork (.leaf (8812839964613764412843727955408406)) (.leaf (3275408128147847760228001620063844))))
def endpoint4DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2889360135518276572065907811860466))) (.fork (.leaf (4542802649479090294621417355365263)) (.leaf (836681547779859243987955360851634))))
def endpoint4DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6714026382907130545037840318644025))))
def endpoint4DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4329077481982469644794072310519336))))
def endpoint4DataPart8 : Table Int := (.fork (.fork (.fork endpoint4DataPart0 endpoint4DataPart1) (.fork endpoint4DataPart2 endpoint4DataPart3)) (.fork (.fork endpoint4DataPart4 endpoint4DataPart5) (.fork endpoint4DataPart6 endpoint4DataPart7)))
def endpoint4DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-266411392421100552176916636629772))) (.fork (.leaf (-4782964751686856868050020442181422)) (.leaf (2473381625276580861643661919850954))))
def endpoint4DataPart10 : Table Int := (.fork (.fork (.leaf (8500337712764644024508788835594985)) (.leaf (443727622016123190321700292140845))) (.fork (.leaf (158264149990031416939241457307268)) (.leaf (291568953324686060900009860017509))))
def endpoint4DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3994167613616096531570284594462805))))
def endpoint4DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8892662650182916997331255277143642))) (.fork (.leaf (0)) (.leaf (-2469890905111823671732475322720587))))
def endpoint4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1928859824051937172109083765118049))) (.fork (.leaf (0)) (.leaf (-1810490936835619680132512111496014))))
def endpoint4DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3914477472261719414750997438230003))) (.fork (.leaf (6890430568684999194522393735733173)) (.leaf (-4303622658180610459940551267444067))))
def endpoint4DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (19460335675410709089000147142391))))
def endpoint4DataPart16 : Table Int := (.fork (.fork (.fork endpoint4DataPart9 endpoint4DataPart10) (.fork endpoint4DataPart11 endpoint4DataPart12)) (.fork (.fork endpoint4DataPart13 endpoint4DataPart14) (.fork (.leaf (0)) endpoint4DataPart15)))
def endpoint4DataTree : Table Int := (.fork endpoint4DataPart8 endpoint4DataPart16)
def endpoint4Data := endpoint4DataTree.get

def endpoint4Factor (i j : Nat) : Int := endpoint4Data (i*8+j)
noncomputable def endpoint4Value : ℝ := ((-14161469522068816019384860281514561578070958536306486310748159691355:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
theorem endpoint4_floor (P : Preset) : endpoint4Value≤(L P).eval cut4 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 2
    93536104789177786765035829293842113257979682750464 5192296858534827628530496329220096 (-48275352655750096921626600987176693632150831236988621394726904733839) 30790085219106732480177340136125479 overhead endpoint4Factor (by decide) (by decide) (by decide) (by decide)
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
noncomputable def dual0Price : ℝ := ((3736798343478451:ℝ)/36028797018963968)
def dual0DataPart0 : Table Int := (.fork (.fork (.leaf (6892006099559937319406361491404475)) (.leaf (759965714724935738861247436457388))) (.fork (.leaf (771918439673463916702257140638508)) (.leaf (834748798999056305429086837918519))))
def dual0DataPart1 : Table Int := (.fork (.fork (.leaf (-402671234303704736771493639066545)) (.leaf (-2292285627667082219826938806626431))) (.fork (.leaf (-313128111955060080194260498889410)) (.leaf (532506638182502153449535706635035))))
def dual0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4576469231522691522480678555826161))) (.fork (.leaf (0)) (.leaf (216571259859621327600960362153387))))
def dual0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2344310504398446994837144781473120))) (.fork (.leaf (0)) (.leaf (685920535757080631142469050211))))
def dual0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-667719057820408353508103313203203))) (.fork (.leaf (6588138560948913827129003978737866)) (.leaf (109971938091373816894344822458176))))
def dual0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1760940611775498448073826848620568))) (.fork (.leaf (-36806923588147782765513853672799)) (.leaf (2865391736482270829117349104481744))))
def dual0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2645491583825536285954558344961258))))
def dual0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2714886172319869750943531176151727))))
def dual0DataPart8 : Table Int := (.fork (.fork (.fork dual0DataPart0 dual0DataPart1) (.fork dual0DataPart2 dual0DataPart3)) (.fork (.fork dual0DataPart4 dual0DataPart5) (.fork dual0DataPart6 dual0DataPart7)))
def dual0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (40502526188805196238512227825903))) (.fork (.leaf (-237691255211180527552805648635045)) (.leaf (3323913782322494820292919429114651))))
def dual0DataPart10 : Table Int := (.fork (.fork (.leaf (5637059845510777023091774473863173)) (.leaf (651543554853652495388273803871528))) (.fork (.leaf (3234530594442946973167771857536928)) (.leaf (-2075128534857252743130455189858037))))
def dual0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2356328890753809724646475426392202))))
def dual0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3768068372102312745575844969653356))) (.fork (.leaf (0)) (.leaf (-2031065053355409919390233740317465))))
def dual0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3622379958271961035569073689127087))) (.fork (.leaf (0)) (.leaf (-2705025238042472244196977043790747))))
def dual0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-795010197729677529862544821719029))) (.fork (.leaf (3370603438367339207927043449295570)) (.leaf (1367045826665743625372427639604537))))
def dual0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8422426776001737560591962279481))))
def dual0DataPart16 : Table Int := (.fork (.fork (.fork dual0DataPart9 dual0DataPart10) (.fork dual0DataPart11 dual0DataPart12)) (.fork (.fork dual0DataPart13 dual0DataPart14) (.fork (.leaf (0)) dual0DataPart15)))
def dual0DataTree : Table Int := (.fork dual0DataPart8 dual0DataPart16)
def dual0Data := dual0DataTree.get

def dual0Factor (i j : Nat) : Int := dual0Data (i*8+j)
noncomputable def dual0Value : ℝ := ((-64310114148115838537826434531992811295560866632896708199668716050971:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual0_floor (P : Preset) : dual0Value≤(L P).eval dual0Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 36028797018963968 3736798343478451
    2596148429267413814265248164610048 5192296858534827628530496329220096 (-65344816279483508687342088488060651922229866326896255244066413177393) 16657748387327309346199561900208106 overhead dual0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((3736798343478451:Int):ℝ)/((36028797018963968:Int):ℝ)=dual0Price := by norm_num [dual0Price]
  rw [price] at estimate
  exact (by norm_num [dual0Value,dual0Price,overhead] : dual0Value≤_).trans estimate

theorem exclude0 (P : Preset) : ¬ (Covers L P w0 lower ∧ Covers L P w1 lower) := by
  have price : (1-((3736798343478451:ℝ)/6354284551327835))*w0+((3736798343478451:ℝ)/6354284551327835)*w1=dual0Price := by norm_num [w0,w1,dual0Price]
  have gap : (1-((3736798343478451:ℝ)/6354284551327835))*cap0+((3736798343478451:ℝ)/6354284551327835)*cap1+lower<dual0Value := by norm_num [cap0,cap1,lower,dual0Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((3736798343478451:ℝ)/6354284551327835))
    (by rw [price]; exact dual0_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap0_value] using l v0Preset,by simpa only [cap1_value] using r v1Preset⟩
noncomputable def dual1Price : ℝ := ((8036874016562479:ℝ)/36028797018963968)
def dual1DataPart0 : Table Int := (.fork (.fork (.leaf (6762067636451811490895355417529130)) (.leaf (869624351622693087826441115409226))) (.fork (.leaf (926151568824577531804682990347150)) (.leaf (1031425313703454278243778451227442))))
def dual1DataPart1 : Table Int := (.fork (.fork (.leaf (-567319310908503634152505956942050)) (.leaf (-2269644020632204241028933835017607))) (.fork (.leaf (-164857733010258500693079591214903)) (.leaf (414782149099868083204645594596734))))
def dual1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4143134959235459244270410918548263))) (.fork (.leaf (0)) (.leaf (-17496144412860888811247171680042))))
def dual1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2065246280046092429031284220201459))) (.fork (.leaf (0)) (.leaf (-800820756275936382034558726487187))))
def dual1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-760123955112574607695638213670531))) (.fork (.leaf (6491804723912729160949501016256494)) (.leaf (529535330723412655783979462471020))))
def dual1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1994774425266452910763561560896145))) (.fork (.leaf (591945300839057733544847490003438)) (.leaf (2621374062744146231727360954923641))))
def dual1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1792661312070796524636766358881060))))
def dual1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-982510401238128851454031619315491))))
def dual1DataPart8 : Table Int := (.fork (.fork (.fork dual1DataPart0 dual1DataPart1) (.fork dual1DataPart2 dual1DataPart3)) (.fork (.fork dual1DataPart4 dual1DataPart5) (.fork dual1DataPart6 dual1DataPart7)))
def dual1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (11710494208172156987085067759735))) (.fork (.leaf (-704700908221390564757532825270947)) (.leaf (3431667850828446080195935749743864))))
def dual1DataPart10 : Table Int := (.fork (.fork (.leaf (5479260918597272406078512764116717)) (.leaf (616113984436722079570770055813615))) (.fork (.leaf (3101766114052505146526717712056509)) (.leaf (-1940320808340817381457917565951838))))
def dual1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2590555946561047429743795472222938))))
def dual1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3942370847832696254167662346967166))) (.fork (.leaf (0)) (.leaf (-3244372764639054058639091798771152))))
def dual1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3716234349455056927862879408199376))) (.fork (.leaf (0)) (.leaf (-2790171216027651405146910628613478))))
def dual1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-292100957976378919071486505097379))) (.fork (.leaf (3252041029500848501918258195586837)) (.leaf (178799550956670000994597026035059))))
def dual1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3695099142766038893192317629815))))
def dual1DataPart16 : Table Int := (.fork (.fork (.fork dual1DataPart9 dual1DataPart10) (.fork dual1DataPart11 dual1DataPart12)) (.fork (.fork dual1DataPart13 dual1DataPart14) (.fork (.leaf (0)) dual1DataPart15)))
def dual1DataTree : Table Int := (.fork dual1DataPart8 dual1DataPart16)
def dual1Data := dual1DataTree.get

def dual1Factor (i j : Nat) : Int := dual1Data (i*8+j)
noncomputable def dual1Value : ℝ := ((-28820688487451288990544569311847622529141848268136861517667984184069:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
theorem dual1_floor (P : Preset) : dual1Value≤(L P).eval dual1Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 36028797018963968 8036874016562479
    2596148429267413814265248164610048 5192296858534827628530496329220096 (-59866750117925809347791267867325320499771570233560585388445202547881) 19698687970974388699026641623228769 overhead dual1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((8036874016562479:Int):ℝ)/((36028797018963968:Int):ℝ)=dual1Price := by norm_num [dual1Price]
  rw [price] at estimate
  exact (by norm_num [dual1Value,dual1Price,overhead] : dual1Value≤_).trans estimate

theorem exclude1 (P : Preset) : ¬ (Covers L P w1 lower ∧ Covers L P w2 lower) := by
  have price : (1-((1682589465234644:ℝ)/5419035774524935))*w1+((1682589465234644:ℝ)/5419035774524935)*w2=dual1Price := by norm_num [w1,w2,dual1Price]
  have gap : (1-((1682589465234644:ℝ)/5419035774524935))*cap1+((1682589465234644:ℝ)/5419035774524935)*cap2+lower<dual1Value := by norm_num [cap1,cap2,lower,dual1Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((1682589465234644:ℝ)/5419035774524935))
    (by rw [price]; exact dual1_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap1_value] using l v1Preset,by simpa only [cap2_value] using r v2Preset⟩
noncomputable def dual2Price : ℝ := ((4635388624200585:ℝ)/9007199254740992)
def dual2DataPart0 : Table Int := (.fork (.fork (.leaf (7136056834702524448036151086881467)) (.leaf (1044090084483781803562496930495399))) (.fork (.leaf (1200307594385584756119818462458467)) (.leaf (1395520506287794285629057113917710))))
def dual2DataPart1 : Table Int := (.fork (.fork (.leaf (-900815404123339586827881945451583)) (.leaf (-1996317219994076077920761514156834))) (.fork (.leaf (200938539472754872499314268193019)) (.leaf (96839288777758659993681998347998))))
def dual2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5016222823514030470634863988968623))) (.fork (.leaf (0)) (.leaf (806976188868808603518830772997255))))
def dual2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-965536114382319995937873101258446))) (.fork (.leaf (0)) (.leaf (-1418792853372646505083262962843966))))
def dual2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-909333519823269316054487327562745))) (.fork (.leaf (6883943615981760622285219291529817)) (.leaf (1323905076273561143834559110041509))))
def dual2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2247189389782523164358153086377417))) (.fork (.leaf (1746468857500738231690047129927557)) (.leaf (2010723559390312598707606371977553))))
def dual2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3890693314738398944589114248944693))))
def dual2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2081711797987602819139243492380236))))
def dual2DataPart8 : Table Int := (.fork (.fork (.fork dual2DataPart0 dual2DataPart1) (.fork dual2DataPart2 dual2DataPart3)) (.fork (.fork dual2DataPart4 dual2DataPart5) (.fork dual2DataPart6 dual2DataPart7)))
def dual2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-58564619630535700909579542162844))) (.fork (.leaf (-1684389139296827595347138083395316)) (.leaf (3208494126672333126255114895866995))))
def dual2DataPart10 : Table Int := (.fork (.fork (.leaf (5930392145015600241700016839636627)) (.leaf (510990488536504116666084498330497))) (.fork (.leaf (2388781515413661922644512923580814)) (.leaf (-1387134497549451111722236480916619))))
def dual2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2287560790679400153074023391563645))))
def dual2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5353729370864047790359331538012732))) (.fork (.leaf (0)) (.leaf (-2968307534753816155380519521724929))))
def dual2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2822475631188536863267832443339197))) (.fork (.leaf (0)) (.leaf (-1813833734559140166109707145979123))))
def dual2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (876723103692491192857205536611605))) (.fork (.leaf (4244496650734583643635831696556342)) (.leaf (-1890436345750278924995497828948831))))
def dual2DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2058863468673734009126408887162))))
def dual2DataPart16 : Table Int := (.fork (.fork (.fork dual2DataPart9 dual2DataPart10) (.fork dual2DataPart11 dual2DataPart12)) (.fork (.fork dual2DataPart13 dual2DataPart14) (.fork (.leaf (0)) dual2DataPart15)))
def dual2DataTree : Table Int := (.fork dual2DataPart8 dual2DataPart16)
def dual2Data := dual2DataTree.get

def dual2Factor (i j : Nat) : Int := dual2Data (i*8+j)
noncomputable def dual2Value : ℝ := ((-50882205381283751860862269160377760591514071075321857852648854278779:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual2_floor (P : Preset) : dual2Value≤(L P).eval dual2Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 9007199254740992 4635388624200585
    10384593717069655257060992658440192 5192296858534827628530496329220096 (-56016275832313918370576081700069679811484253613600161055411182079908) 23205154920910168037741514705650391 overhead dual2Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((4635388624200585:Int):ℝ)/((9007199254740992:Int):ℝ)=dual2Price := by norm_num [dual2Price]
  rw [price] at estimate
  exact (by norm_num [dual2Value,dual2Price,overhead] : dual2Value≤_).trans estimate

theorem exclude2 (P : Preset) : ¬ (Covers L P w2 lower ∧ Covers L P w3 lower) := by
  have price : (1-((3384117085474785:ℝ)/7833426532001179))*w2+((3384117085474785:ℝ)/7833426532001179)*w3=dual2Price := by norm_num [w2,w3,dual2Price]
  have gap : (1-((3384117085474785:ℝ)/7833426532001179))*cap2+((3384117085474785:ℝ)/7833426532001179)*cap3+lower<dual2Value := by norm_num [cap2,cap3,lower,dual2Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((3384117085474785:ℝ)/7833426532001179))
    (by rw [price]; exact dual2_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap2_value] using l v2Preset,by simpa only [cap3_value] using r v3Preset⟩
noncomputable def dual3Price : ℝ := ((1419146718096675:ℝ)/1125899906842624)
def dual3DataPart0 : Table Int := (.fork (.fork (.leaf (8331581125833489277575637439233331)) (.leaf (1376371788072037455964065620328535))) (.fork (.leaf (1735081160516098057729215340693120)) (.leaf (2111423353775926179316334175444259))))
def dual3DataPart1 : Table Int := (.fork (.fork (.leaf (-1567372881739343707092296971545150)) (.leaf (-1371622791889821064885009802403735))) (.fork (.leaf (954619931523829766683821227437933)) (.leaf (-566028861834474618633325772878529))))
def dual3DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6259147488901340484196856300313327))) (.fork (.leaf (0)) (.leaf (420961878234172220822142576307072))))
def dual3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-300984536504140493266174629543842))) (.fork (.leaf (0)) (.leaf (-517257548598516839602086727242201))))
def dual3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1251963292337930668969083522781725))) (.fork (.leaf (7909561645978502373147895572933943)) (.leaf (2527331843134341548562105249126892))))
def dual3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2614558235721986545701888881637966))) (.fork (.leaf (3467494736509797590457047166020528)) (.leaf (1222372261032045644057121827720777))))
def dual3DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5568479886494578429661578757950160))))
def dual3DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3607924408744403812084262286054948))))
def dual3DataPart8 : Table Int := (.fork (.fork (.fork dual3DataPart0 dual3DataPart1) (.fork dual3DataPart2 dual3DataPart3)) (.fork (.fork dual3DataPart4 dual3DataPart5) (.fork dual3DataPart6 dual3DataPart7)))
def dual3DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-182038727296445412015474225562277))) (.fork (.leaf (-3490928433396849859565171317024718)) (.leaf (2734769705313982514175981190806733))))
def dual3DataPart10 : Table Int := (.fork (.fork (.leaf (7289689523590382607922563441939301)) (.leaf (425462759805030645155869080786981))) (.fork (.leaf (1034724353088448551470231821292556)) (.leaf (-366153977684554470360299551674514))))
def dual3DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3284488075242471109924941964689714))))
def dual3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7418964386894390315509781654416577))) (.fork (.leaf (0)) (.leaf (-2478915123637911239551824349624636))))
def dual3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2140155206150719837862700160482253))) (.fork (.leaf (0)) (.leaf (-1525689944078037996912282237256253))))
def dual3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2657541711759577892715313101185908))) (.fork (.leaf (5827577631220906503018045392083036)) (.leaf (-3600323647925971878917774854053340))))
def dual3DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1064256535052278634436117291408))))
def dual3DataPart16 : Table Int := (.fork (.fork (.fork dual3DataPart9 dual3DataPart10) (.fork dual3DataPart11 dual3DataPart12)) (.fork (.fork dual3DataPart13 dual3DataPart14) (.fork (.leaf (0)) dual3DataPart15)))
def dual3DataTree : Table Int := (.fork dual3DataPart8 dual3DataPart16)
def dual3Data := dual3DataTree.get

def dual3Factor (i j : Nat) : Int := dual3Data (i*8+j)
noncomputable def dual3Value : ℝ := ((-606064841566311261844387686167183703894330556058593417646945977653:ℝ)/421249166674228746791672110734681729275580381602196445017243910144)
theorem dual3_floor (P : Preset) : dual3Value≤(L P).eval dual3Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1125899906842624 1419146718096675
    83076749736557242056487941267521536 5192296858534827628530496329220096 (-51362714492029224377966823350624231292018011910441013690376304670177) 23595744460655960636748852871960415 overhead dual3Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((1419146718096675:Int):ℝ)/((1125899906842624:Int):ℝ)=dual3Price := by norm_num [dual3Price]
  rw [price] at estimate
  exact (by norm_num [dual3Value,dual3Price,overhead] : dual3Value≤_).trans estimate

theorem exclude3 (P : Preset) : ¬ (Covers L P w3 lower ∧ Covers L P w4 lower) := by
  have price : (1-((2246565198654809:ℝ)/5560766163940802))*w3+((2246565198654809:ℝ)/5560766163940802)*w4=dual3Price := by norm_num [w3,w4,dual3Price]
  have gap : (1-((2246565198654809:ℝ)/5560766163940802))*cap3+((2246565198654809:ℝ)/5560766163940802)*cap4+lower<dual3Value := by norm_num [cap3,cap4,lower,dual3Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((2246565198654809:ℝ)/5560766163940802))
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

end SpectralMenus.DenseRay5101K4
