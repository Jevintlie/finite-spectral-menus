import SingleSiteRay

namespace SpectralMenus.DenseRay5401K4
open PackedBand PackedTrace PivotBox ArchiveModel
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
-- NPZ SHA-256 14e9d080cff807587f02e50f7e069838a8d20cbcba061142b3e45ddbf31c7db1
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
noncomputable def upper : ℝ := ((7526582408565249:ℝ)/576460752303423488)
noncomputable def lower : ℝ := ((7520817801042215:ℝ)/576460752303423488)
noncomputable def duration : ℝ := ((2:ℝ)/1)
noncomputable def cut0 : ℝ := ((0:ℝ)/1)
noncomputable def cut1 : ℝ := ((14762417:ℝ)/33554432)
noncomputable def cut2 : ℝ := ((2032647103810721:ℝ)/2251799813685248)
noncomputable def cut3 : ℝ := ((3193273076905773:ℝ)/2251799813685248)
noncomputable def cut4 : ℝ := ((2:ℝ)/1)
noncomputable def w0 : ℝ := ((0:ℝ)/1)
noncomputable def w1 : ℝ := ((7922467108415533:ℝ)/18014398509481984)
noncomputable def w2 : ℝ := ((8127270674453647:ℝ)/9007199254740992)
noncomputable def w3 : ℝ := ((6383730103249391:ℝ)/4503599627370496)
noncomputable def w4 : ℝ := ((9003475207947801:ℝ)/4503599627370496)
def u0DataPart0 : Table Int := (.fork (.fork (.leaf (11116753739551250)) (.leaf (-10759684073325378))) (.fork (.leaf (-21982959972319504)) (.leaf (4927600014198187))))
def u0DataPart1 : Table Int := (.fork (.fork (.leaf (-4110498493897716)) (.leaf (-5370631238821892))) (.fork (.leaf (20462771896609608)) (.leaf (9312599908788094))))
def u0DataTree : Table Int := (.fork u0DataPart0 u0DataPart1)
def u0Data := u0DataTree.get

def u0 (i _ : Nat) : Int := u0Data i
noncomputable def u0Line : Line := ⟨((-73764171257645374989078682652355853181040596983773:ℝ)/23384026197294447509219792964867415394504960638976),((148025733596917825540150509467385460219036558335251:ℝ)/93536104789177790036879171859469661578019842555904)⟩
theorem u0_ray : ∃ P : Preset, P.val*basis 8 1 u0 1=basis 8 1 u0 1 ∧ L P=u0Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u0
    (g:=(1298074214633706952538571730841189)) (ta:=(2360453480244651999650517844875387301793299103480736)) (tc:=(1018703927238902021497879956340925766608172560102072)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u0Line,base,overhead]
noncomputable def u0Preset := Classical.choose u0_ray
theorem u0_line : L u0Preset=u0Line := (Classical.choose_spec u0_ray).2
theorem u0_span : u0Preset.val*basis 8 1 u0 1=basis 8 1 u0 1 := (Classical.choose_spec u0_ray).1

def basisScale0 : Int := 36028797018963968
theorem archived_span0 : u0Preset.val*basis 8 1 u0 basisScale0=basis 8 1 u0 basisScale0 := RayTrace.fix_scaled u0_span _
def u1DataPart0 : Table Int := (.fork (.fork (.leaf (11615284669602078)) (.leaf (-6807546966764478))) (.fork (.leaf (-22182556810233168)) (.leaf (4034828950574627))))
def u1DataPart1 : Table Int := (.fork (.fork (.leaf (-3579903350117272)) (.leaf (-3180671277994908))) (.fork (.leaf (21011329239103032)) (.leaf (12002611195263468))))
def u1DataTree : Table Int := (.fork u1DataPart0 u1DataPart1)
def u1Data := u1DataTree.get

def u1 (i _ : Nat) : Int := u1Data i
noncomputable def u1Line : Line := ⟨((-71359819011965375516566623092324714391641095714527:ℝ)/23384026197294446711421853868310865836500559331328),((126165715946426008601835818191418950208919441160689:ℝ)/93536104789177786845687415473243463346002237325312)⟩
theorem u1_ray : ∃ P : Preset, P.val*basis 8 1 u1 1=basis 8 1 u1 1 ∧ L P=u1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u1
    (g:=(1298074214633706908251889681666417)) (ta:=(2283514208382892016530131938954390860532515062864864)) (tc:=(843823786034967491637828383716148191939150753707304)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u1Line,base,overhead]
noncomputable def u1Preset := Classical.choose u1_ray
theorem u1_line : L u1Preset=u1Line := (Classical.choose_spec u1_ray).2
theorem u1_span : u1Preset.val*basis 8 1 u1 1=basis 8 1 u1 1 := (Classical.choose_spec u1_ray).1

def basisScale1 : Int := 36028797018963968
theorem archived_span1 : u1Preset.val*basis 8 1 u1 basisScale1=basis 8 1 u1 basisScale1 := RayTrace.fix_scaled u1_span _
def u2DataPart0 : Table Int := (.fork (.fork (.leaf (45598877810226664)) (.leaf (-10556843390754468))) (.fork (.leaf (-87076011518184032)) (.leaf (9628343317356792))))
def u2DataPart1 : Table Int := (.fork (.fork (.leaf (-11067608727245120)) (.leaf (-5037447410479021))) (.fork (.leaf (87224241054364384)) (.leaf (56103564863527200))))
def u2DataTree : Table Int := (.fork u2DataPart0 u2DataPart1)
def u2Data := u2DataTree.get

def u2 (i _ : Nat) : Int := u2Data i
noncomputable def u2Line : Line := ⟨((-16705185216542508469436520927064548463867360383797:ℝ)/5846006549323611121223608694297502014428707553280),((84841483897796016409421515212654619930599775977333:ℝ)/74828883831342222351662191287008025784687456681984)⟩
theorem u2_ray : ∃ P : Preset, P.val*basis 8 1 u2 1=basis 8 1 u2 1 ∧ L P=u2Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u2
    (g:=(20769187434139308554476630399312505)) (ta:=(34212219323479057345405994858628195254000354066016256)) (tc:=(10926606359064313642811956057441887179138799991860160)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u2Line,base,overhead]
noncomputable def u2Preset := Classical.choose u2_ray
theorem u2_line : L u2Preset=u2Line := (Classical.choose_spec u2_ray).2
theorem u2_span : u2Preset.val*basis 8 1 u2 1=basis 8 1 u2 1 := (Classical.choose_spec u2_ray).1

def basisScale2 : Int := 144115188075855872
theorem archived_span2 : u2Preset.val*basis 8 1 u2 basisScale2=basis 8 1 u2 basisScale2 := RayTrace.fix_scaled u2_span _
def u3DataPart0 : Table Int := (.fork (.fork (.leaf (83247089257488688)) (.leaf (13135999535098872))) (.fork (.leaf (-164164388319483104)) (.leaf (1784504217832857))))
def u3DataPart1 : Table Int := (.fork (.fork (.leaf (-14413487254171968)) (.leaf (-105846384427580))) (.fork (.leaf (184857778792431616)) (.leaf (120999290646509600))))
def u3DataTree : Table Int := (.fork u3DataPart0 u3DataPart1)
def u3Data := u3DataTree.get

def u3 (i _ : Nat) : Int := u3Data i
noncomputable def u3Line : Line := ⟨((-1936017806902222021474851809804127389988181391218719:ℝ)/748288838313422545999699361159257052347819167318016),((1411589128743339929204945613531243590555354538334863:ℝ)/1496577676626845091999398722318514104695638334636032)⟩
theorem u3_ray : ∃ P : Preset, P.val*basis 8 1 u3 1=basis 8 1 u3 1 ∧ L P=u3Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead u3
    (g:=(83076749736557270020720285104071873)) (ta:=(123905139641742209374390515827464152959243609037998016)) (tc:=(34578727861454677238987087495256698070854094752020864)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [u3Line,base,overhead]
noncomputable def u3Preset := Classical.choose u3_ray
theorem u3_line : L u3Preset=u3Line := (Classical.choose_spec u3_ray).2
theorem u3_span : u3Preset.val*basis 8 1 u3 1=basis 8 1 u3 1 := (Classical.choose_spec u3_ray).1

def basisScale3 : Int := 288230376151711744
theorem archived_span3 : u3Preset.val*basis 8 1 u3 basisScale3=basis 8 1 u3 basisScale3 := RayTrace.fix_scaled u3_span _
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
def v1DataPart0 : Table Int := (.fork (.fork (.leaf (366330524848554945)) (.leaf (-282571765922861756))) (.fork (.leaf (-708729583767734440)) (.leaf (146420608401990288))))
def v1DataPart1 : Table Int := (.fork (.fork (.leaf (-124585100459057419)) (.leaf (-136756271480845333))) (.fork (.leaf (663005363357053739)) (.leaf (342996625484834051))))
def v1DataTree : Table Int := (.fork v1DataPart0 v1DataPart1)
def v1Data := v1DataTree.get

def v1 (i _ : Nat) : Int := v1Data i
noncomputable def v1Line : Line := ⟨((-149212952857437323313576167344120194803316671189396699:ℝ)/47890485652059026861905832979703437200495283730907136),((561193201860725693413308527536324851343340805669569185:ℝ)/383123885216472214895246663837627497603962269847257088)⟩
theorem v1_ray : ∃ P : Preset, P.val*basis 8 1 v1 1=basis 8 1 v1 1 ∧ L P=v1Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v1
    (g:=(1329227995784915873964277893129566277)) (ta:=(2387407245718997173017218677505923116853066739030347184)) (tc:=(952912415588136235808435416494091791654529252592327522)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v1Line,base,overhead]
noncomputable def v1Preset := Classical.choose v1_ray
theorem v1_line : L v1Preset=v1Line := (Classical.choose_spec v1_ray).2
theorem v1_span : v1Preset.val*basis 8 1 v1 1=basis 8 1 v1 1 := (Classical.choose_spec v1_ray).1

noncomputable def cap1 : ℝ := ((-334467021199909758871027258156686939973321719988331553891729719302273:ℝ)/135328359740991446920412455612702972136418314475173174401508669652992)
theorem cap1_value : (L v1Preset).eval w1=cap1 := by
  rw [v1_line]; norm_num [v1Line,w1,cap1,Line.eval]
def v2DataPart0 : Table Int := (.fork (.fork (.leaf (371299729294285685)) (.leaf (-152445812174164610))) (.fork (.leaf (-706128259311026701)) (.leaf (106188819377525418))))
def v2DataPart1 : Table Int := (.fork (.fork (.leaf (-102391601009086259)) (.leaf (-69445672608933468))) (.fork (.leaf (683476738053736625)) (.leaf (419266507535678177))))
def v2DataTree : Table Int := (.fork v2DataPart0 v2DataPart1)
def v2Data := v2DataTree.get

def v2 (i _ : Nat) : Int := v2Data i
noncomputable def v2Line : Line := ⟨((-284088184378696324099152604063648700123287753170641803:ℝ)/95780971304118053648261819026148552331037432740839424),((158296522024687667618898320667692478416136845961103751:ℝ)/127707961738824071531015758701531403108049910321119232)⟩
theorem v2_ray : ∃ P : Preset, P.val*basis 8 1 v2 1=basis 8 1 v2 1 ∧ L P=v2Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v2
    (g:=(1329227995784915872915813148476945509)) (ta:=(2272705475029570592793220832509189600986302025365134424)) (tc:=(780305144014810854828885504277123357614894341698306890)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v2Line,base,overhead]
noncomputable def v2Preset := Classical.choose v2_ray
theorem v2_line : L v2Preset=v2Line := (Classical.choose_spec v2_ray).2
theorem v2_span : v2Preset.val*basis 8 1 v2 1=basis 8 1 v2 1 := (Classical.choose_spec v2_ray).1

noncomputable def cap2 : ℝ := ((-6375799486508310441223878367456446269962162405031047610120695669564613:ℝ)/3450873173395281893748547518151764275412496773272976498192359129874432)
theorem cap2_value : (L v2Preset).eval w2=cap2 := by
  rw [v2_line]; norm_num [v2Line,w2,cap2,Line.eval]
def v3DataPart0 : Table Int := (.fork (.fork (.leaf (-352299552212082244)) (.leaf (17303134596609588))) (.fork (.leaf (680824154337809022)) (.leaf (-43836807195404098))))
def v3DataPart1 : Table Int := (.fork (.fork (.leaf (74373211841610754)) (.leaf (17253054330101610))) (.fork (.leaf (-715696330112642231)) (.leaf (-470446754239281875))))
def v3DataTree : Table Int := (.fork v3DataPart0 v3DataPart1)
def v3Data := v3DataTree.get

def v3 (i _ : Nat) : Int := v3Data i
noncomputable def v3Line : Line := ⟨((-32720569185131679733725682333436389367993367610213859:ℝ)/11972621413014756699001583207160296632889104389898240),((39720123136722422100081808998032211789658226214081479:ℝ)/38312388521647221436805066262912949225245134047674368)⟩
theorem v3_ray : ∃ P : Preset, P.val*basis 8 1 v3 1=basis 8 1 v3 1 ∧ L P=v3Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v3
    (g:=(1329227995784915872135199333654608970)) (ta:=(2094116427848427502958443669339928919551575527053686976)) (tc:=(624928474601133291216658505687934842398118521998692300)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v3Line,base,overhead]
noncomputable def v3Preset := Classical.choose v3_ray
theorem v3_line : L v3Preset=v3Line := (Classical.choose_spec v3_ray).2
theorem v3_span : v3Preset.val*basis 8 1 v3 1=basis 8 1 v3 1 := (Classical.choose_spec v3_ray).1

noncomputable def cap3 : ℝ := ((-1089952762168815309005304503301996688037983843495621826735818534818579:ℝ)/862718293348820472930489547234077859472140603584138525631939493232640)
theorem cap3_value : (L v3Preset).eval w3=cap3 := by
  rw [v3_line]; norm_num [v3Line,w3,cap3,Line.eval]
def v4DataPart0 : Table Int := (.fork (.fork (.leaf (304781008054481202)) (.leaf (127748446053869295))) (.fork (.leaf (-618887416986012943)) (.leaf (-21460294728831882))))
def v4DataPart1 : Table Int := (.fork (.fork (.leaf (-13012850043384483)) (.leaf (9219556120391556))) (.fork (.leaf (774692042752392544)) (.leaf (485934761780201247))))
def v4DataTree : Table Int := (.fork v4DataPart0 v4DataPart1)
def v4Data := v4DataTree.get

def v4 (i _ : Nat) : Int := v4Data i
noncomputable def v4Line : Line := ⟨((-232436189311829265425847393268781860313330395635496465:ℝ)/95780971304118053638214527634961477621931642235912192),((164059127533375037137786987718773461482584384816201865:ℝ)/191561942608236107276429055269922955243863284471824384)⟩
theorem v4_ray : ∃ P : Preset, P.val*basis 8 1 v4 1=basis 8 1 v4 1 ∧ L P=v4Line := by
  obtain ⟨P,fix,eq⟩ := SingleSiteRay.ray (n:=8) (w:=7) task cost base overhead v4
    (g:=(1329227995784915872776378970506770372)) (ta:=(1859489514494634123406779146150254882506643165083971720)) (tc:=(486762522000184997684421118059391000828970895682951332)) (by decide) (by decide) (by decide) (by decide)
  refine ⟨P,fix,eq.trans ?_⟩; congr 1 <;> norm_num [v4Line,base,overhead]
noncomputable def v4Preset := Classical.choose v4_ray
theorem v4_line : L v4Preset=v4Line := (Classical.choose_spec v4_ray).2
theorem v4_span : v4Preset.val*basis 8 1 v4 1=basis 8 1 v4 1 := (Classical.choose_spec v4_ray).1

noncomputable def cap4 : ℝ := ((-616496783760056072671581843667424111681123777516188226042532907744415:ℝ)/862718293348820473346638924007075264816285757212333559235577814974464)
theorem cap4_value : (L v4Preset).eval w4=cap4 := by
  rw [v4_line]; norm_num [v4Line,w4,cap4,Line.eval]
def endpoint0DataPart0 : Table Int := (.fork (.fork (.leaf (8424733286631948712919550721154824)) (.leaf (954577759378055756366293924352828))) (.fork (.leaf (1509723560732837570326996699732919)) (.leaf (-411850871329909205481264318740136))))
def endpoint0DataPart1 : Table Int := (.fork (.fork (.leaf (1202530239119352515617026798638017)) (.leaf (424304336752749536835086843046026))) (.fork (.leaf (-1461352510810534229332851630667314)) (.leaf (-685523681040808189120613686107256))))
def endpoint0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5830215655478841740185003900751596))) (.fork (.leaf (0)) (.leaf (2132659073999703005212835229767581))))
def endpoint0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4611446827862836973223894078045931))) (.fork (.leaf (0)) (.leaf (4214613787012958562327821374714164))))
def endpoint0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2641965624696156301648296695289981))) (.fork (.leaf (6715379574899565319066569574279771)) (.leaf (824941809859997594707146771151963))))
def endpoint0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1438028001463308759136970144997366))) (.fork (.leaf (4189125842708618197178293212374668)) (.leaf (1833716277846862231768203949946106))))
def endpoint0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7165977888692809684698820237022564))))
def endpoint0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4693087904719790710356146140037469))))
def endpoint0DataPart8 : Table Int := (.fork (.fork (.fork endpoint0DataPart0 endpoint0DataPart1) (.fork endpoint0DataPart2 endpoint0DataPart3)) (.fork (.fork endpoint0DataPart4 endpoint0DataPart5) (.fork endpoint0DataPart6 endpoint0DataPart7)))
def endpoint0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1638772144863834689315138687912708))) (.fork (.leaf (-389065542364863524203847372399934)) (.leaf (-446909238555159584108472182100350))))
def endpoint0DataPart10 : Table Int := (.fork (.fork (.leaf (6861645390899634901879459687131124)) (.leaf (-1771890389158709561815153601724009))) (.fork (.leaf (-280628388493140897698534160330775)) (.leaf (-456936792909630504249289867058888))))
def endpoint0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2057315566270941712419790318417187))))
def endpoint0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6197018042451434732631490126219866))) (.fork (.leaf (0)) (.leaf (3771038199002375675388144674973284))))
def endpoint0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4415973735663935516139595068950145))) (.fork (.leaf (0)) (.leaf (-2879537096786058502704731626974362))))
def endpoint0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1684530700951166210375212774060731))) (.fork (.leaf (5428240195609426084586396944494404)) (.leaf (-3660176935780474464373909513445278))))
def endpoint0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (730918293880061954484079192602))))
def endpoint0DataPart16 : Table Int := (.fork (.fork (.fork endpoint0DataPart9 endpoint0DataPart10) (.fork endpoint0DataPart11 endpoint0DataPart12)) (.fork (.fork endpoint0DataPart13 endpoint0DataPart14) (.fork (.leaf (0)) endpoint0DataPart15)))
def endpoint0DataTree : Table Int := (.fork endpoint0DataPart8 endpoint0DataPart16)
def endpoint0Data := endpoint0DataTree.get

def endpoint0Factor (i j : Nat) : Int := endpoint0Data (i*8+j)
noncomputable def endpoint0Value : ℝ := ((-85396302912877609155268623111925342595942128354016417472580807096243:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint0_floor (P : Preset) : endpoint0Value≤(L P).eval cut0 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 0
    46768052394588893382517914646921056628989841375232 5192296858534827628530496329220096 (-85396302912877609155268623111925318168173721808361784535193527914633) 24427768406545654632937387279181610 overhead endpoint0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((0:Int):ℝ)/((1:Int):ℝ)=cut0 := by norm_num [cut0]
  rw [price] at estimate
  exact (by norm_num [endpoint0Value,cut0,overhead] : endpoint0Value≤_).trans estimate

def endpoint1DataPart0 : Table Int := (.fork (.fork (.leaf (7821756832966644752323688424806720)) (.leaf (1043209117883826014247541849557720))) (.fork (.leaf (1640918812461303150927986107663412)) (.leaf (-317158545245990276595654533643822))))
def endpoint1DataPart1 : Table Int := (.fork (.fork (.leaf (1159797398337292120780551609839270)) (.leaf (198502130744246693855330940264259))) (.fork (.leaf (-1622458697599441391614571908194253)) (.leaf (-332103292316394118152685591944286))))
def endpoint1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6723189645406817675977193495308374))) (.fork (.leaf (0)) (.leaf (896844616482244164418488506489170))))
def endpoint1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2813886795452294775175993051283968))) (.fork (.leaf (0)) (.leaf (4032929513287792727409030113442935))))
def endpoint1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2315723964272352592049229835659062))) (.fork (.leaf (6231506938462727596377110088181058)) (.leaf (703159412559672445630847178026156))))
def endpoint1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1258724602007389758093475892993175))) (.fork (.leaf (4034259163598870346272784302291614)) (.leaf (2368326722177506526733256681362824))))
def endpoint1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7280423006651800265489741159250569))))
def endpoint1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3107389348423469863418064613162147))))
def endpoint1DataPart8 : Table Int := (.fork (.fork (.fork endpoint1DataPart0 endpoint1DataPart1) (.fork endpoint1DataPart2 endpoint1DataPart3)) (.fork (.fork endpoint1DataPart4 endpoint1DataPart5) (.fork endpoint1DataPart6 endpoint1DataPart7)))
def endpoint1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1920529149728607071156570748305243))) (.fork (.leaf (-812744603308563807555994191759781)) (.leaf (-1006891138763872565439045050010772))))
def endpoint1DataPart10 : Table Int := (.fork (.fork (.leaf (5932869132308694167340981375783399)) (.leaf (-1730387079623542006291664762309835))) (.fork (.leaf (-381609623132195684330630855246970)) (.leaf (-628719988486095292202742058764304))))
def endpoint1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (527038109593311661428310662458111))))
def endpoint1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7021592633588221178447223801780437))) (.fork (.leaf (0)) (.leaf (2573820146615285884031860007073932))))
def endpoint1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2829525921729849513269893746692030))) (.fork (.leaf (0)) (.leaf (-2788604401921796405296774399216107))))
def endpoint1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1477858026464093115216648963548799))) (.fork (.leaf (4717612786931742248154242981557651)) (.leaf (-5008547844479623216097756735904685))))
def endpoint1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (558945155488117253206519168926))))
def endpoint1DataPart16 : Table Int := (.fork (.fork (.fork endpoint1DataPart9 endpoint1DataPart10) (.fork endpoint1DataPart11 endpoint1DataPart12)) (.fork (.fork endpoint1DataPart13 endpoint1DataPart14) (.fork (.leaf (0)) endpoint1DataPart15)))
def endpoint1DataTree : Table Int := (.fork endpoint1DataPart8 endpoint1DataPart16)
def endpoint1Data := endpoint1DataTree.get

def endpoint1Factor (i j : Nat) : Int := endpoint1Data (i*8+j)
noncomputable def endpoint1Value : ℝ := ((-66625426607289621608206530894364228294099873535301647189453614465063:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint1_floor (P : Preset) : endpoint1Value≤(L P).eval cut1 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 33554432 14762417
    1393796574908163946345982392040522594123776 5192296858534827628530496329220096 (-69248801946687252631460477754474898489729511468206034764354210875586) 21475956115190171900803462385366885 overhead endpoint1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((14762417:Int):ℝ)/((33554432:Int):ℝ)=cut1 := by norm_num [cut1]
  rw [price] at estimate
  exact (by norm_num [endpoint1Value,cut1,overhead] : endpoint1Value≤_).trans estimate

def endpoint2DataPart0 : Table Int := (.fork (.fork (.leaf (7334313102844292526373576278749025)) (.leaf (1129414877820368474829994991983893))) (.fork (.leaf (1766588454739170294301776876683306)) (.leaf (-196413599470671379629562924954833))))
def endpoint2DataPart1 : Table Int := (.fork (.fork (.leaf (1084967038034914026589122507856219)) (.leaf (-78265156742633948471819135989870))) (.fork (.leaf (-1784633630092225558911249553942691)) (.leaf (101514858785409395416646508898447))))
def endpoint2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7418287233207903985898302057541305))) (.fork (.leaf (0)) (.leaf (-513784840417632287623919133831750))))
def endpoint2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1350368575009126844274187222275327))) (.fork (.leaf (0)) (.leaf (2601761294982869190318959436801099))))
def endpoint2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1968377629641084472683763382001194))) (.fork (.leaf (5869317672555597545874747765826551)) (.leaf (361702159419118415778613674868074))))
def endpoint2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1004592283516889959105584964821013))) (.fork (.leaf (3712369334565245438881512262413216)) (.leaf (2859567108208872931681856296375417))))
def endpoint2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7142807457183248419148557036755083))))
def endpoint2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1808192210076852910013452553535552))))
def endpoint2DataPart8 : Table Int := (.fork (.fork (.fork endpoint2DataPart0 endpoint2DataPart1) (.fork endpoint2DataPart2 endpoint2DataPart3)) (.fork (.fork endpoint2DataPart4 endpoint2DataPart5) (.fork endpoint2DataPart6 endpoint2DataPart7)))
def endpoint2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2269790675642526704753328547501136))) (.fork (.leaf (-1382763418853831484820483142039564)) (.leaf (-1786367369614547776941645069316466))))
def endpoint2DataPart10 : Table Int := (.fork (.fork (.leaf (5067347857667929187072207186136137)) (.leaf (-1629195085049347048410333768751753))) (.fork (.leaf (-532096659821943896720098358988486)) (.leaf (-866145910320609571728583096934626))))
def endpoint2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-375531727362380248237811438742774))))
def endpoint2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7513327096421763759193444936125265))) (.fork (.leaf (0)) (.leaf (1338552650799303983144916910317567))))
def endpoint2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (411889620063073212060125442643733))) (.fork (.leaf (0)) (.leaf (-2299932864439124778052080444737122))))
def endpoint2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (961216808375623441250279034841837))) (.fork (.leaf (4318015819305604485821626628361477)) (.leaf (-6147519302875734113251883506362118))))
def endpoint2DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2714487223244726203777175202))))
def endpoint2DataPart16 : Table Int := (.fork (.fork (.fork endpoint2DataPart9 endpoint2DataPart10) (.fork endpoint2DataPart11 endpoint2DataPart12)) (.fork (.fork endpoint2DataPart13 endpoint2DataPart14) (.fork (.leaf (0)) endpoint2DataPart15)))
def endpoint2DataTree : Table Int := (.fork endpoint2DataPart8 endpoint2DataPart16)
def endpoint2Data := endpoint2DataTree.get

def endpoint2Factor (i j : Nat) : Int := endpoint2Data (i*8+j)
noncomputable def endpoint2Value : ℝ := ((-49798625232988633305109526218993500084044844422558978334290628606125:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem endpoint2_floor (P : Preset) : endpoint2Value≤(L P).eval cut2 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 2251799813685248 2032647103810721
    20769187434139310514121985316880384 5192296858534827628530496329220096 (-55181137907214188623261302910935561731743578294604462470846862546017) 25230815937229247509918428525831244 overhead endpoint2Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((2032647103810721:Int):ℝ)/((2251799813685248:Int):ℝ)=cut2 := by norm_num [cut2]
  rw [price] at estimate
  exact (by norm_num [endpoint2Value,cut2,overhead] : endpoint2Value≤_).trans estimate

def endpoint3DataPart0 : Table Int := (.fork (.fork (.leaf (6967865627519591746535048530551909)) (.leaf (1208595482612569260363539536393533))) (.fork (.leaf (1878973462425332987147272143934972)) (.leaf (-40459370928123608621329492454339))))
def endpoint3DataPart1 : Table Int := (.fork (.fork (.leaf (963915139504807489066702725047251)) (.leaf (-422350454252131111022151933503289))) (.fork (.leaf (-1942207479885232288290560165498317)) (.leaf (641136437426299106509780938917226))))
def endpoint3DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7240963345020908304197789643669310))) (.fork (.leaf (0)) (.leaf (-1872966740902481674190781524975507))))
def endpoint3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-460345177386835160093180195408019))) (.fork (.leaf (0)) (.leaf (421252641819489549367669442989058))))
def endpoint3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1675524232427838860625570746579603))) (.fork (.leaf (5579867518590423701028110904713740)) (.leaf (-462538382721497552114419667399687))))
def endpoint3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-627602011530570888389016860393677))) (.fork (.leaf (3139623221203751317005122112107966)) (.leaf (3256631574310356917951430993569469))))
def endpoint3DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6667492112506482054142862093804424))))
def endpoint3DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-620084827567530716544445944596900))))
def endpoint3DataPart8 : Table Int := (.fork (.fork (.fork endpoint3DataPart0 endpoint3DataPart1) (.fork endpoint3DataPart2 endpoint3DataPart3)) (.fork (.fork endpoint3DataPart4 endpoint3DataPart5) (.fork endpoint3DataPart6 endpoint3DataPart7)))
def endpoint3DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2711792326165935593357116866664806))) (.fork (.leaf (-2189400326177345273597587873776100)) (.leaf (-2932338073477611519839250176197230))))
def endpoint3DataPart10 : Table Int := (.fork (.fork (.leaf (4256969888100150154959182406277971)) (.leaf (-1420047507059265987945689745369454))) (.fork (.leaf (-775841199189457843402928012920740)) (.leaf (-1193148281430002446780840405714390))))
def endpoint3DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-828743236801145543255534038418731))))
def endpoint3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7858062720373578161588194747361923))) (.fork (.leaf (0)) (.leaf (364465317502048305510620850058328))))
def endpoint3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2615102355531189937035607553053170))) (.fork (.leaf (0)) (.leaf (-1347134039218103008544056294905138))))
def endpoint3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (134400028717120941220696248335818))) (.fork (.leaf (4315210215431232855210704400328598)) (.leaf (-6529748145996548661714846307264922))))
def endpoint3DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (127060137687876858924699497277))))
def endpoint3DataPart16 : Table Int := (.fork (.fork (.fork endpoint3DataPart9 endpoint3DataPart10) (.fork endpoint3DataPart11 endpoint3DataPart12)) (.fork (.fork endpoint3DataPart13 endpoint3DataPart14) (.fork (.leaf (0)) endpoint3DataPart15)))
def endpoint3DataTree : Table Int := (.fork endpoint3DataPart8 endpoint3DataPart16)
def endpoint3Data := endpoint3DataTree.get

def endpoint3Factor (i j : Nat) : Int := endpoint3Data (i*8+j)
noncomputable def endpoint3Value : ℝ := ((-8510887121278571916573291875811560013146853963199157157648442185667:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
theorem endpoint3_floor (P : Preset) : endpoint3Value≤(L P).eval cut3 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 2251799813685248 3193273076905773
    20769187434139310514121985316880384 5192296858534827628530496329220096 (-42499434790457470988026834709005170268416639781367665211354227150009) 32755169155881264688953359729119827 overhead endpoint3Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((3193273076905773:Int):ℝ)/((2251799813685248:Int):ℝ)=cut3 := by norm_num [cut3]
  rw [price] at estimate
  exact (by norm_num [endpoint3Value,cut3,overhead] : endpoint3Value≤_).trans estimate

def endpoint4DataPart0 : Table Int := (.fork (.fork (.leaf (6754580214756780551023045056707126)) (.leaf (1269799055373137307929242407641789))) (.fork (.leaf (1960989681483924091016183135153466)) (.leaf (151922508930641769646833248910918))))
def endpoint4DataPart1 : Table Int := (.fork (.fork (.leaf (786917831932123914647925962729193)) (.leaf (-831625779121696544010633502762301))) (.fork (.leaf (-2077743513625703351767550647952508)) (.leaf (1283623991334298588520563599933326))))
def endpoint4DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5827358206806291929843847445377084))) (.fork (.leaf (0)) (.leaf (-3853520594292417904466747486997948))))
def endpoint4DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-50819930901035798593222963858899))) (.fork (.leaf (0)) (.leaf (-1704418682140119193104078520430662))))
def endpoint4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1602022173984211342141361036568089))) (.fork (.leaf (5250585380072485003014525662563583)) (.leaf (-2347666490072511191191352154175062))))
def endpoint4DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-9664592367597289544238077465627))) (.fork (.leaf (2184161027321336566024842052719744)) (.leaf (3521242090057759697485009194846831))))
def endpoint4DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4371876705624692562639056484883188))))
def endpoint4DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (193279454404668616616907146219282))))
def endpoint4DataPart8 : Table Int := (.fork (.fork (.fork endpoint4DataPart0 endpoint4DataPart1) (.fork endpoint4DataPart2 endpoint4DataPart3)) (.fork (.fork endpoint4DataPart4 endpoint4DataPart5) (.fork endpoint4DataPart6 endpoint4DataPart7)))
def endpoint4DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3236676565167675609682757358721463))) (.fork (.leaf (-3318017479992018803844908920181575)) (.leaf (-4595093446088208799412106191473977))))
def endpoint4DataPart10 : Table Int := (.fork (.fork (.leaf (3551200957224515542643651104238498)) (.leaf (-1032274214447807973231307486748493))) (.fork (.leaf (-1169197100663853017171379127996677)) (.leaf (-1598637962928068403486780084044989))))
def endpoint4DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-739159605469001745238270757391722))))
def endpoint4DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8197179050101901653417484147494812))) (.fork (.leaf (0)) (.leaf (-188532700518797663662724037332189))))
def endpoint4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5599469505126186545548205191610100))) (.fork (.leaf (0)) (.leaf (-460794573180048982976317962536036))))
def endpoint4DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-724358071099270114577063017133292))) (.fork (.leaf (4685393007449979935925651719111715)) (.leaf (-6002917546147438695012100299546374))))
def endpoint4DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (24132700617498146608807428732569))))
def endpoint4DataPart16 : Table Int := (.fork (.fork (.fork endpoint4DataPart9 endpoint4DataPart10) (.fork endpoint4DataPart11 endpoint4DataPart12)) (.fork (.fork endpoint4DataPart13 endpoint4DataPart14) (.fork (.leaf (0)) endpoint4DataPart15)))
def endpoint4DataTree : Table Int := (.fork endpoint4DataPart8 endpoint4DataPart16)
def endpoint4Data := endpoint4DataTree.get

def endpoint4Factor (i j : Nat) : Int := endpoint4Data (i*8+j)
noncomputable def endpoint4Value : ℝ := ((-9623268998372954797175505018489947883131610129402628265386447332779:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
theorem endpoint4_floor (P : Preset) : endpoint4Value≤(L P).eval cut4 := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 1 2
    46768052394588893382517914646921056628989841375232 5192296858534827628530496329220096 (-31172209712467627945873660921208076080961098461727520354765113053046) 21092590709477137302194793315630048 overhead endpoint4Factor (by decide) (by decide) (by decide) (by decide)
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
noncomputable def dual0Price : ℝ := ((3953884987139211:ℝ)/18014398509481984)
def dual0DataPart0 : Table Int := (.fork (.fork (.leaf (8107833777581115025881968497204532)) (.leaf (999128010386101427742793084102757))) (.fork (.leaf (1575860311511001704080868351317490)) (.leaf (-367094647353090290942206490596765))))
def dual0DataPart1 : Table Int := (.fork (.fork (.leaf (1184349714452418079877313712897866)) (.leaf (316472497829250731065364569560312))) (.fork (.leaf (-1541788771943861708387146301502170)) (.leaf (-516790264327815027750060921014357))))
def dual0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6264140383700340549667733700805242))) (.fork (.leaf (0)) (.leaf (1550944433496574471693599279344612))))
def dual0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3688839540919282334042277577046153))) (.fork (.leaf (0)) (.leaf (4290053487177538658488448987791937))))
def dual0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2483060746149060918160205135220656))) (.fork (.leaf (6456139566525026478194153330910148)) (.leaf (782161616968382752828542614166855))))
def dual0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1355590515766367163511072049867201))) (.fork (.leaf (4128204361693306477148038137500845)) (.leaf (2104420267307620871530250438856358))))
def dual0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7267450725126159921699453785542219))))
def dual0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3845753333897852847277562504878977))))
def dual0DataPart8 : Table Int := (.fork (.fork (.fork dual0DataPart0 dual0DataPart1) (.fork dual0DataPart2 dual0DataPart3)) (.fork (.fork dual0DataPart4 dual0DataPart5) (.fork dual0DataPart6 dual0DataPart7)))
def dual0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1772915967968583437073237073877681))) (.fork (.leaf (-587202914940460560497697159815146)) (.leaf (-706709338476782940957132948892341))))
def dual0DataPart10 : Table Int := (.fork (.fork (.leaf (6387087689856259265582471376445100)) (.leaf (-1756435823621900807316481521264837))) (.fork (.leaf (-326877148542869242303212251812669)) (.leaf (-536278690206226235766164264527134))))
def dual0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1194084692356716595566941765753414))))
def dual0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6661893397720730029327692769838427))) (.fork (.leaf (0)) (.leaf (3210600409406631583928838443544553))))
def dual0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3716204454708308112549768908819599))) (.fork (.leaf (0)) (.leaf (-2869558319488062122616276397958320))))
def dual0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1612255281468105791515492430133933))) (.fork (.leaf (5039823722065167933622428673715326)) (.leaf (-4332088632305520425568183674872494))))
def dual0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4835936104127346403030579078189))))
def dual0DataPart16 : Table Int := (.fork (.fork (.fork dual0DataPart9 dual0DataPart10) (.fork dual0DataPart11 dual0DataPart12)) (.fork (.fork dual0DataPart13 dual0DataPart14) (.fork (.leaf (0)) dual0DataPart15)))
def dual0DataTree : Table Int := (.fork dual0DataPart8 dual0DataPart16)
def dual0Data := dual0DataTree.get

def dual0Factor (i j : Nat) : Int := dual0Data (i*8+j)
noncomputable def dual0Value : ℝ := ((-18919968328327945414354644954213338001451421685993813585031562243147:ℝ)/6739986666787659948666753771754907668409286105635143120275902562304)
theorem dual0_floor (P : Preset) : dual0Value≤(L P).eval dual0Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 18014398509481984 3953884987139211
    2596148429267413814265248164610048 5192296858534827628530496329220096 (-76988624597278429260890955423385489072877279593339784106895557744482) 25538642896833018274451031873771978 overhead dual0Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((3953884987139211:Int):ℝ)/((18014398509481984:Int):ℝ)=dual0Price := by norm_num [dual0Price]
  rw [price] at estimate
  exact (by norm_num [dual0Value,dual0Price,overhead] : dual0Value≤_).trans estimate

theorem exclude0 (P : Preset) : ¬ (Covers L P w0 lower ∧ Covers L P w1 lower) := by
  have price : (1-((3953884987139211:ℝ)/7922467108415533))*w0+((3953884987139211:ℝ)/7922467108415533)*w1=dual0Price := by norm_num [w0,w1,dual0Price]
  have gap : (1-((3953884987139211:ℝ)/7922467108415533))*cap0+((3953884987139211:ℝ)/7922467108415533)*cap1+lower<dual0Value := by norm_num [cap0,cap1,lower,dual0Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((3953884987139211:ℝ)/7922467108415533))
    (by rw [price]; exact dual0_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap0_value] using l v0Preset,by simpa only [cap1_value] using r v1Preset⟩
noncomputable def dual1Price : ℝ := ((6014643800968943:ℝ)/9007199254740992)
def dual1DataPart0 : Table Int := (.fork (.fork (.leaf (7562458926434980026066403538286363)) (.leaf (1087034555660645567749023189604804))) (.fork (.leaf (1705113928949198650550395455066452)) (.leaf (-260317627853585258928371878051444))))
def dual1DataPart1 : Table Int := (.fork (.fork (.leaf (1127031919870474031476676162251633)) (.leaf (66863146780820568182841884613146))) (.fork (.leaf (-1704036575993093743625036179573706)) (.leaf (-125915164966704647507388188872629))))
def dual1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7140207486284451483618722896353566))) (.fork (.leaf (0)) (.leaf (192569323234740182070058167606491))))
def dual1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2018100855581156994346290366522559))) (.fork (.leaf (0)) (.leaf (3451767588286572988508463031483116))))
def dual1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2140973494668714812019901039567404))) (.fork (.leaf (6036259878810552412838674890148516)) (.leaf (570314539859886083351104712352531))))
def dual1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1142557391888892683113276148158722))) (.fork (.leaf (3897851889606939342183482049317138)) (.leaf (2623519961126057598571136154183946))))
def dual1DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7236771770609805782505542089371531))))
def dual1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2433445954584563914152781471102833))))
def dual1DataPart8 : Table Int := (.fork (.fork (.fork dual1DataPart0 dual1DataPart1) (.fork dual1DataPart2 dual1DataPart3)) (.fork (.fork dual1DataPart4 dual1DataPart5) (.fork dual1DataPart6 dual1DataPart7)))
def dual1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2086077916316395749086926665472536))) (.fork (.leaf (-1076209585214078883780630206260383)) (.leaf (-1363589222489503656779007653062313))))
def dual1DataPart10 : Table Int := (.fork (.fork (.leaf (5491071885501822101279831179151748)) (.leaf (-1689407954600903016440809025502152))) (.fork (.leaf (-448897916228425135187278538827464)) (.leaf (-738277758423960289336491957830538))))
def dual1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (10585896372609323581039336751478))))
def dual1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7298708130418757314893333919454906))) (.fork (.leaf (0)) (.leaf (1931546044547347243270084786199835))))
def dual1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1719438617889367736290117881861981))) (.fork (.leaf (0)) (.leaf (-2605188477515041806392331028375415))))
def dual1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1262525783569401418646409828837963))) (.fork (.leaf (4471370924282387235764230834401801)) (.leaf (-5641754643810756297793427485359319))))
def dual1DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3607253376412985939553788935764))))
def dual1DataPart16 : Table Int := (.fork (.fork (.fork dual1DataPart9 dual1DataPart10) (.fork dual1DataPart11 dual1DataPart12)) (.fork (.fork dual1DataPart13 dual1DataPart14) (.fork (.leaf (0)) dual1DataPart15)))
def dual1DataTree : Table Int := (.fork dual1DataPart8 dual1DataPart16)
def dual1Data := dual1DataTree.get

def dual1Factor (i j : Nat) : Int := dual1Data (i*8+j)
noncomputable def dual1Value : ℝ := ((-57989332887826216593981963215485272450033752843296269572860086030409:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual1_floor (P : Preset) : dual1Value≤(L P).eval dual1Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 9007199254740992 6014643800968943
    5192296858534827628530496329220096 5192296858534827628530496329220096 (-61971073794668123547842122874941899855716469485646414251561463016265) 18297297759869673248597442560271616 overhead dual1Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((6014643800968943:Int):ℝ)/((9007199254740992:Int):ℝ)=dual1Price := by norm_num [dual1Price]
  rw [price] at estimate
  exact (by norm_num [dual1Value,dual1Price,overhead] : dual1Value≤_).trans estimate

theorem exclude1 (P : Preset) : ¬ (Covers L P w1 lower ∧ Covers L P w2 lower) := by
  have price : (1-((4106820493522353:ℝ)/8332074240491761))*w1+((4106820493522353:ℝ)/8332074240491761)*w2=dual1Price := by norm_num [w1,w2,dual1Price]
  have gap : (1-((4106820493522353:ℝ)/8332074240491761))*cap1+((4106820493522353:ℝ)/8332074240491761)*cap2+lower<dual1Value := by norm_num [cap1,cap2,lower,dual1Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((4106820493522353:ℝ)/8332074240491761))
    (by rw [price]; exact dual1_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap1_value] using l v1Preset,by simpa only [cap2_value] using r v2Preset⟩
noncomputable def dual2Price : ℝ := ((5199910606927053:ℝ)/4503599627370496)
def dual2DataPart0 : Table Int := (.fork (.fork (.leaf (7132907840906820850238960349579448)) (.leaf (1170751427749632068760394529662496))) (.fork (.leaf (1825770535494081175404262101388720)) (.leaf (-122561476964108587692174593144347))))
def dual2DataPart1 : Table Int := (.fork (.fork (.leaf (1030556645639296309742506109363469)) (.leaf (-242805347544038157925122317529570))) (.fork (.leaf (-1865449099035526401824619638233799)) (.leaf (359493379317159226184490198591295))))
def dual2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7472717516486986543230147311926609))) (.fork (.leaf (0)) (.leaf (-1208624422334336200409568829242978))))
def dual2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-822242425223465022006903225140379))) (.fork (.leaf (0)) (.leaf (1542100568993894134259603375376857))))
def dual2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1805336068473567019503502626862814))) (.fork (.leaf (5719328196874638126314058373222042)) (.leaf (32841374726959580698426025795617))))
def dual2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-834412322317015847600586295029308))) (.fork (.leaf (3461380252843673569888697700403281)) (.leaf (3075319888207548993692212395889532))))
def dual2DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6973484084037205134872816366026386))))
def dual2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1197834277103195606542661679457396))))
def dual2DataPart8 : Table Int := (.fork (.fork (.fork dual2DataPart0 dual2DataPart1) (.fork dual2DataPart2 dual2DataPart3)) (.fork (.fork dual2DataPart4 dual2DataPart5) (.fork dual2DataPart6 dual2DataPart7)))
def dual2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2480013358065840148376586285389880))) (.fork (.leaf (-1753410850039636878849231164638889)) (.leaf (-2307480651696854965090614906669170))))
def dual2DataPart10 : Table Int := (.fork (.fork (.leaf (4650424145175106858103382491612098)) (.leaf (-1541224206577748143440036316135797))) (.fork (.leaf (-639768440983641966334833138731489)) (.leaf (-1018938175913027671814151035887618))))
def dual2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-657513131813463578577143814936269))))
def dual2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7694980389108711148512754336903470))) (.fork (.leaf (0)) (.leaf (804796785484496499607314548073869))))
def dual2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1078509822396274628796113651250843))) (.fork (.leaf (0)) (.leaf (-1863017938336850154653555647959432))))
def dual2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (571920120994214395724548006780792))) (.fork (.leaf (4264436172241974700985474864279958)) (.leaf (-6462195853296392290795346280922566))))
def dual2DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2901320386772027588313124978789))))
def dual2DataPart16 : Table Int := (.fork (.fork (.fork dual2DataPart9 dual2DataPart10) (.fork dual2DataPart11 dual2DataPart12)) (.fork (.fork dual2DataPart13 dual2DataPart14) (.fork (.leaf (0)) dual2DataPart15)))
def dual2DataTree : Table Int := (.fork dual2DataPart8 dual2DataPart16)
def dual2Data := dual2DataTree.get

def dual2Factor (i j : Nat) : Int := dual2Data (i*8+j)
noncomputable def dual2Value : ℝ := ((-5218202636701321185900571892525920131286588924245401853559192175109:ℝ)/3369993333393829974333376885877453834204643052817571560137951281152)
theorem dual2_floor (P : Preset) : dual2Value≤(L P).eval dual2Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 4503599627370496 5199910606927053
    10384593717069655257060992658440192 5192296858534827628530496329220096 (-48630383503709436394531287994746105815151788052623349148140302610917) 22506507214062190119520357598387779 overhead dual2Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((5199910606927053:Int):ℝ)/((4503599627370496:Int):ℝ)=dual2Price := by norm_num [dual2Price]
  rw [price] at estimate
  exact (by norm_num [dual2Value,dual2Price,overhead] : dual2Value≤_).trans estimate

theorem exclude2 (P : Preset) : ¬ (Covers L P w2 lower ∧ Covers L P w3 lower) := by
  have price : (1-((2272550539400459:ℝ)/4640189532045135))*w2+((2272550539400459:ℝ)/4640189532045135)*w3=dual2Price := by norm_num [w2,w3,dual2Price]
  have gap : (1-((2272550539400459:ℝ)/4640189532045135))*cap2+((2272550539400459:ℝ)/4640189532045135)*cap3+lower<dual2Value := by norm_num [cap2,cap3,lower,dual2Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((2272550539400459:ℝ)/4640189532045135))
    (by rw [price]; exact dual2_floor P) gap
  rintro ⟨l,r⟩; apply exc
  exact ⟨by simpa only [cap2_value] using l v2Preset,by simpa only [cap3_value] using r v3Preset⟩
noncomputable def dual3Price : ℝ := ((3834674232846561:ℝ)/2251799813685248)
def dual3DataPart0 : Table Int := (.fork (.fork (.leaf (6838607968629452348708493761861066)) (.leaf (1242579008517610551985769735550202))) (.fork (.leaf (1925456042218515708794529035847622)) (.leaf (52406871031211324563474288519014))))
def dual3DataPart1 : Table Int := (.fork (.fork (.leaf (881843388085408855375191035536728)) (.leaf (-621762994943559158707665177436097))) (.fork (.leaf (-2014795784299362036312736735045232)) (.leaf (954098215780700352088520401035085))))
def dual3DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6693505728545069487816475818069721))) (.fork (.leaf (0)) (.leaf (-2637881799479202413305370974284239))))
def dual3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-227824298138587153955612478526647))) (.fork (.leaf (0)) (.leaf (-685114882815201680203291698643492))))
def dual3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1599455028156606810559249255976631))) (.fork (.leaf (5429077282915681811403917397171854)) (.leaf (-1225924879828642211059904809141684))))
def dual3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-360112980009337176928269881122705))) (.fork (.leaf (2718371835411562149466472664388007)) (.leaf (3405177659892366645280441919372030))))
def dual3DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6028255222604448505548407721841906))))
def dual3DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-90022479880943856219796244804463))))
def dual3DataPart8 : Table Int := (.fork (.fork (.fork dual3DataPart0 dual3DataPart1) (.fork dual3DataPart2 dual3DataPart3)) (.fork (.fork dual3DataPart4 dual3DataPart5) (.fork dual3DataPart6 dual3DataPart7)))
def dual3DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2970283513615685146530699757548489))) (.fork (.leaf (-2715846585863775975959560256347850)) (.leaf (-3700863162864695663659250189300882))))
def dual3DataPart10 : Table Int := (.fork (.fork (.leaf (3882286528819678835453349387451524)) (.leaf (-1251921007226722836016211965975651))) (.fork (.leaf (-952479225219489370276468016498580)) (.leaf (-1391780458527113719721942461866318))))
def dual3DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-877036231381937509924142369099972))))
def dual3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8023809646087550262614708515409924))) (.fork (.leaf (0)) (.leaf (20651446123224452025687009136761))))
def dual3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4153859671099221121919023784179949))) (.fork (.leaf (0)) (.leaf (-825692117318808324724931764342604))))
def dual3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-320328249636250800253789795861401))) (.fork (.leaf (4463912486440239399673475974077978)) (.leaf (-6357953371543475018075678602045852))))
def dual3DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2543141829019637242566554377609))))
def dual3DataPart16 : Table Int := (.fork (.fork (.fork dual3DataPart9 dual3DataPart10) (.fork dual3DataPart11 dual3DataPart12)) (.fork (.fork dual3DataPart13 dual3DataPart14) (.fork (.leaf (0)) dual3DataPart15)))
def dual3DataTree : Table Int := (.fork dual3DataPart8 dual3DataPart16)
def dual3Data := dual3DataTree.get

def dual3Factor (i j : Nat) : Int := dual3Data (i*8+j)
noncomputable def dual3Value : ℝ := ((-26448520217511323372974251244355914277549721882114069293558408929033:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
theorem dual3_floor (P : Preset) : dual3Value≤(L P).eval dual3Price := by
  have estimate := SingleSiteRay.floor_at (n:=8) (w:=7) task cost base 2251799813685248 3834674232846561
    20769187434139310514121985316880384 5192296858534827628530496329220096 (-36602856708645189915072041479625444310060703611759273281746868681108) 23405622022651061079990132969776501 overhead dual3Factor (by decide) (by decide) (by decide) (by decide)
    (by intro i hi; interval_cases i <;> decide) P
  change _≤(L P).eval _ at estimate
  have price : ((3834674232846561:Int):ℝ)/((2251799813685248:Int):ℝ)=dual3Price := by norm_num [dual3Price]
  rw [price] at estimate
  exact (by norm_num [dual3Value,dual3Price,overhead] : dual3Value≤_).trans estimate

theorem exclude3 (P : Preset) : ¬ (Covers L P w3 lower ∧ Covers L P w4 lower) := by
  have price : (1-((1285618362443731:ℝ)/2619745104698410))*w3+((1285618362443731:ℝ)/2619745104698410)*w4=dual3Price := by norm_num [w3,w4,dual3Price]
  have gap : (1-((1285618362443731:ℝ)/2619745104698410))*cap3+((1285618362443731:ℝ)/2619745104698410)*cap4+lower<dual3Value := by norm_num [cap3,cap4,lower,dual3Value]
  have exc := dual_exclusion (L P) (by constructor <;> norm_num : UnitPrice ((1285618362443731:ℝ)/2619745104698410))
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

end SpectralMenus.DenseRay5401K4
