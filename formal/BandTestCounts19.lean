import IntegerLDL

namespace SpectralMenus.BandTestCounts19
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (4)) (.leaf (1))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (-3))) (.fork (.leaf (5)) (.leaf (0))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (5)) (.leaf (4))) (.fork (.leaf (-5)) (.leaf (0))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (-3)) (.leaf (-1))) (.fork (.leaf (5)) (.leaf (0))))
def taskDataPart4 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.leaf (0)))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.leaf (0)))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (-2))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.leaf (0)))
def taskDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart15 : Table Int := (.fork (.fork (.fork taskDataPart9 taskDataPart10) (.fork taskDataPart11 taskDataPart12)) (.fork (.fork taskDataPart13 taskDataPart13) (.fork taskDataPart13 taskDataPart14)))
def taskDataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart17 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (0))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart18 : Table Int := (.fork (.leaf (-2)) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart19 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (2))) (.leaf (0)))
def taskDataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart22 : Table Int := (.fork (.fork (.fork taskDataPart16 taskDataPart17) (.fork taskDataPart18 taskDataPart19)) (.fork (.fork taskDataPart13 taskDataPart11) (.fork taskDataPart20 taskDataPart21)))
def taskDataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (-1)) (.leaf (0))))
def taskDataPart24 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (-1))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart25 : Table Int := (.fork (.fork (.fork taskDataPart13 taskDataPart23) (.fork taskDataPart11 taskDataPart24)) (.fork (.fork taskDataPart13 taskDataPart7) (.fork taskDataPart13 taskDataPart6)))
def taskDataTree : Table Int := (.fork (.fork taskDataPart8 taskDataPart15) (.fork taskDataPart22 taskDataPart25))
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*8+j)
noncomputable def H := matrix 12 7 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (113)) (.leaf (-2237867987190768))) (.fork (.leaf (732417936)) (.leaf (1))))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-796163664)) (.leaf (1))))
def l0DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (27567064778827299)) (.leaf (1))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (721752976)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart1 l0DataPart2)) (.fork (.fork l0DataPart3 l0DataPart4) (.fork l0DataPart5 l0DataPart1)))
def l0DataPart7 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-44190272)) (.leaf (1))))
def l0DataPart8 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l0DataPart9 : Table Int := (.fork (.fork (.leaf (4053695673)) (.leaf (1))) (.fork (.leaf (-8769627200908592)) (.leaf (1))))
def l0DataPart10 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1461654286464616))) (.fork (.leaf (-697230800)) (.leaf (1))))
def l0DataPart11 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (469971336)) (.leaf (1))))
def l0DataPart12 : Table Int := (.fork (.fork (.fork l0DataPart3 l0DataPart7) (.fork l0DataPart8 l0DataPart9)) (.fork (.fork l0DataPart10 l0DataPart1) (.fork l0DataPart1 l0DataPart11)))
def l0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (363624571274250559633))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (114568)) (.leaf (1))))
def l0DataPart15 : Table Int := (.fork (.fork (.leaf (2048)) (.leaf (1))) (.fork (.leaf (-851457660672)) (.leaf (1))))
def l0DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2368577994384))) (.fork (.leaf (92872)) (.leaf (1))))
def l0DataPart17 : Table Int := (.fork (.fork (.leaf (864873)) (.leaf (1))) (.fork (.leaf (1090947597952)) (.leaf (1))))
def l0DataPart18 : Table Int := (.fork (.fork (.fork l0DataPart13 l0DataPart14) (.fork l0DataPart1 l0DataPart15)) (.fork (.fork l0DataPart16 l0DataPart1) (.fork l0DataPart17 l0DataPart1)))
def l0DataPart19 : Table Int := (.fork (.fork (.leaf (115592)) (.leaf (1))) (.fork (.leaf (-1666178060552)) (.leaf (1))))
def l0DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (201232)) (.leaf (1))))
def l0DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (72062091755363292688))) (.fork (.leaf (10897107804505)) (.leaf (1))))
def l0DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (107336)) (.leaf (1))))
def l0DataPart23 : Table Int := (.fork (.fork (.leaf (-205392)) (.leaf (1))) (.fork (.leaf (1318780185864)) (.leaf (1))))
def l0DataPart24 : Table Int := (.fork (.fork (.fork l0DataPart3 l0DataPart19) (.fork l0DataPart20 l0DataPart1)) (.fork (.fork l0DataPart21 l0DataPart22) (.fork l0DataPart1 l0DataPart23)))
def l0DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (154503308885031424))) (.fork (.leaf (36199457227)) (.leaf (1))))
def l0DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (904)) (.leaf (1))))
def l0DataPart27 : Table Int := (.fork (.fork (.leaf (256)) (.leaf (1))) (.fork (.leaf (9409020416)) (.leaf (1))))
def l0DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-10809855128))) (.fork (.leaf (-1808)) (.leaf (1))))
def l0DataPart29 : Table Int := (.fork (.fork (.leaf (-904)) (.leaf (1))) (.fork (.leaf (-20894501168)) (.leaf (1))))
def l0DataPart30 : Table Int := (.fork (.fork (.fork l0DataPart25 l0DataPart26) (.fork l0DataPart1 l0DataPart27)) (.fork (.fork l0DataPart28 l0DataPart1) (.fork l0DataPart29 l0DataPart1)))
def l0DataPart31 : Table Int := (.fork (.fork (.leaf (1032)) (.leaf (1))) (.fork (.leaf (15297906904)) (.leaf (1))))
def l0DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1680)) (.leaf (1))))
def l0DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2688458447823182835)) (.leaf (1))))
def l0DataPart34 : Table Int := (.fork (.fork (.leaf (13417)) (.leaf (-264694208680370096))) (.fork (.leaf (26291835312)) (.leaf (1))))
def l0DataPart35 : Table Int := (.fork (.fork (.leaf (1160)) (.leaf (1))) (.fork (.leaf (-8719489152)) (.leaf (1))))
def l0DataPart36 : Table Int := (.fork (.fork (.fork l0DataPart3 l0DataPart31) (.fork l0DataPart32 l0DataPart33)) (.fork (.fork l0DataPart34 l0DataPart1) (.fork l0DataPart1 l0DataPart35)))
def l0DataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (5399752)) (.leaf (1))))
def l0DataPart38 : Table Int := (.fork (.fork (.leaf (5770952)) (.leaf (1))) (.fork (.leaf (66767233066624)) (.leaf (1))))
def l0DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-248466674365968))) (.fork (.leaf (-6654728)) (.leaf (1))))
def l0DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1115770984471761)) (.leaf (1))))
def l0DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-13837968)) (.leaf (1))))
def l0DataPart42 : Table Int := (.fork (.fork (.fork l0DataPart3 l0DataPart37) (.fork l0DataPart1 l0DataPart38)) (.fork (.fork l0DataPart39 l0DataPart1) (.fork l0DataPart40 l0DataPart41)))
def l0DataPart43 : Table Int := (.fork (.fork (.leaf (47204513)) (.leaf (1))) (.fork (.leaf (255163113878544)) (.leaf (1))))
def l0DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1234496)) (.leaf (1))))
def l0DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (5994248)) (.leaf (1))))
def l0DataPart46 : Table Int := (.fork (.fork (.leaf (-13731024)) (.leaf (1))) (.fork (.leaf (-164889955192648)) (.leaf (1))))
def l0DataPart47 : Table Int := (.fork (.fork (.fork l0DataPart3 l0DataPart43) (.fork l0DataPart44 l0DataPart1)) (.fork (.fork l0DataPart1 l0DataPart45) (.fork l0DataPart1 l0DataPart46)))
def l0DataPart48 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart12) (.fork l0DataPart18 l0DataPart24)) (.fork (.fork l0DataPart30 l0DataPart36) (.fork l0DataPart42 l0DataPart47)))
def l0DataTree : Table Int := l0DataPart48
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*12+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (575498773387047569411744937887044699416791445288282739427224919551196501104555719831573281615057959938107505817245495)) (.leaf (6342763382688982622359485733476349788265185464454231078002358268035092438585894153589495))) (.fork (.leaf (339850711096370924811643253030744345850284822823383865489830364614052762981847348853101127986611142815)) (.leaf (3763265412692461474472710769116978098344445115499775265587849031269970310226722786024570435220351822053400504905391441855))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (5604218852011767528376178984973606314768464291934214206459792053140440994968607426632837788496846918975224535)) (.leaf (22174050912920130044434699520344876674608379821063028730122591628206486470264239))) (.fork (.leaf (54952605020757401239181893190607995241359682452961543183303370657914914955832718761704182134527)) (.leaf (3763265412692461474472710769116978098344445115499775265587849031269970310226722786024570435220351822053400504905391441855))))
def d0Part2 : Table Int := (.fork (.fork (.leaf (42893252842442242633356557940452016055511026704053271180384953383856040926030835494639135545580827304025304152735)) (.leaf (877463359408877977383794101183446629044610329136814759447794150337892713095465811839))) (.fork (.leaf (1329507832899962522945805975997325762889367366535939170133315945109167282780142879981951334330042455)) (.leaf (3763265412692461474472710769116978098344445115499775265587849031269970310226722786024570435220351822053400504905391441855))))
def d0Part3 : Table Int := (.fork (.fork (.leaf (1592894398411479955914876050969763758080683628806452298492540956348502034741758819609743343994719214916815)) (.leaf (3763265412692461474472710769116978098344445115499775265587849031269970310226722786024570435220351822053400504905391441855))) (.fork (.leaf (5348555848769194130731330637265385969944260845080352999467997411829389813066677241485017967)) (.leaf (3763265412692461474472710769116978098344445115499775265587849031269970310226722786024570435220351822053400504905391441855))))
def d0Tree : Table Int := (.fork (.fork d0Part0 d0Part1) (.fork d0Part2 d0Part3))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l0 d0 i k=
  65031361392736375343527177981236051034097433317575949555276415909285204624814796340967780822501549473006148157348740935*(8*coeff task 7 i k-(if i=k then (-81) else 0)))
theorem t0r0 : ok0 0=true := by decide
theorem t0r1 : ok0 1=true := by decide
theorem t0r2 : ok0 2=true := by decide
theorem t0r3 : ok0 3=true := by decide
theorem t0r4 : ok0 4=true := by decide
theorem t0r5 : ok0 5=true := by decide
theorem t0r6 : ok0 6=true := by decide
theorem t0r7 : ok0 7=true := by decide
theorem t0r8 : ok0 8=true := by decide
theorem t0r9 : ok0 9=true := by decide
theorem t0r10 : ok0 10=true := by decide
theorem t0r11 : ok0 11=true := by decide
theorem count0 : (Finset.univ.filter fun i => sym.eigenvalues i<((-81:ℝ)/8)).card=0 := by
  have rows (i : Fin 12) : ok0 i.val=true := by
    fin_cases i
    · exact t0r0
    · exact t0r1
    · exact t0r2
    · exact t0r3
    · exact t0r4
    · exact t0r5
    · exact t0r6
    · exact t0r7
    · exact t0r8
    · exact t0r9
    · exact t0r10
    · exact t0r11
  have raw := IntegerLDL.count (n:=12) (w:=7) task l0 d0 (-81) 8 65031361392736375343527177981236051034097433317575949555276415909285204624814796340967780822501549473006148157348740935
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (59)) (.leaf (-10126308485232))) (.fork (.leaf (2452080)) (.leaf (1))))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-5002800)) (.leaf (1))))
def l1DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (26414586432753)) (.leaf (1))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2279024)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart1 l1DataPart2)) (.fork (.fork l1DataPart3 l1DataPart4) (.fork l1DataPart5 l1DataPart1)))
def l1DataPart7 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-616768)) (.leaf (1))))
def l1DataPart8 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l1DataPart9 : Table Int := (.fork (.fork (.leaf (10182381)) (.leaf (1))) (.fork (.leaf (-11733577005104)) (.leaf (1))))
def l1DataPart10 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-7114827045656))) (.fork (.leaf (-6580144)) (.leaf (1))))
def l1DataPart11 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-242184)) (.leaf (1))))
def l1DataPart12 : Table Int := (.fork (.fork (.fork l1DataPart3 l1DataPart7) (.fork l1DataPart8 l1DataPart9)) (.fork (.fork l1DataPart10 l1DataPart1) (.fork l1DataPart1 l1DataPart11)))
def l1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (47839681102837795))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (33352)) (.leaf (1))))
def l1DataPart15 : Table Int := (.fork (.fork (.leaf (2048)) (.leaf (1))) (.fork (.leaf (349032192)) (.leaf (1))))
def l1DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2656481808))) (.fork (.leaf (22024)) (.leaf (1))))
def l1DataPart17 : Table Int := (.fork (.fork (.leaf (36891)) (.leaf (1))) (.fork (.leaf (8755712896)) (.leaf (1))))
def l1DataPart18 : Table Int := (.fork (.fork (.fork l1DataPart13 l1DataPart14) (.fork l1DataPart1 l1DataPart15)) (.fork (.fork l1DataPart16 l1DataPart1) (.fork l1DataPart17 l1DataPart1)))
def l1DataPart19 : Table Int := (.fork (.fork (.leaf (34376)) (.leaf (1))) (.fork (.leaf (5104184248)) (.leaf (1))))
def l1DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (52624)) (.leaf (1))))
def l1DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (33363829745171344))) (.fork (.leaf (40323162907)) (.leaf (1))))
def l1DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (29576)) (.leaf (1))))
def l1DataPart23 : Table Int := (.fork (.fork (.leaf (-53328)) (.leaf (1))) (.fork (.leaf (16241086536)) (.leaf (1))))
def l1DataPart24 : Table Int := (.fork (.fork (.fork l1DataPart3 l1DataPart19) (.fork l1DataPart20 l1DataPart1)) (.fork (.fork l1DataPart21 l1DataPart22) (.fork l1DataPart1 l1DataPart23)))
def l1DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-44332827513344))) (.fork (.leaf (126032707)) (.leaf (1))))
def l1DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (472)) (.leaf (1))))
def l1DataPart27 : Table Int := (.fork (.fork (.leaf (256)) (.leaf (1))) (.fork (.leaf (-50963968)) (.leaf (1))))
def l1DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (27153016))) (.fork (.leaf (-944)) (.leaf (1))))
def l1DataPart29 : Table Int := (.fork (.fork (.leaf (-472)) (.leaf (1))) (.fork (.leaf (-44321552)) (.leaf (1))))
def l1DataPart30 : Table Int := (.fork (.fork (.fork l1DataPart25 l1DataPart26) (.fork l1DataPart1 l1DataPart27)) (.fork (.fork l1DataPart28 l1DataPart1) (.fork l1DataPart29 l1DataPart1)))
def l1DataPart31 : Table Int := (.fork (.fork (.leaf (600)) (.leaf (1))) (.fork (.leaf (-72331832)) (.leaf (1))))
def l1DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-816)) (.leaf (1))))
def l1DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1158170457445899)) (.leaf (1))))
def l1DataPart34 : Table Int := (.fork (.fork (.leaf (3697)) (.leaf (-649433954585744))) (.fork (.leaf (-141378672)) (.leaf (1))))
def l1DataPart35 : Table Int := (.fork (.fork (.leaf (728)) (.leaf (1))) (.fork (.leaf (-44155008)) (.leaf (1))))
def l1DataPart36 : Table Int := (.fork (.fork (.fork l1DataPart3 l1DataPart31) (.fork l1DataPart32 l1DataPart33)) (.fork (.fork l1DataPart34 l1DataPart1) (.fork l1DataPart1 l1DataPart35)))
def l1DataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (62888)) (.leaf (1))))
def l1DataPart38 : Table Int := (.fork (.fork (.leaf (-170072)) (.leaf (1))) (.fork (.leaf (-141300844928)) (.leaf (1))))
def l1DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-820130047536))) (.fork (.leaf (404120)) (.leaf (1))))
def l1DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2335417773009)) (.leaf (1))))
def l1DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (590256)) (.leaf (1))))
def l1DataPart42 : Table Int := (.fork (.fork (.fork l1DataPart3 l1DataPart37) (.fork l1DataPart1 l1DataPart38)) (.fork (.fork l1DataPart39 l1DataPart1) (.fork l1DataPart40 l1DataPart41)))
def l1DataPart43 : Table Int := (.fork (.fork (.leaf (309871)) (.leaf (1))) (.fork (.leaf (498476912688)) (.leaf (1))))
def l1DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (446528)) (.leaf (1))))
def l1DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-20120)) (.leaf (1))))
def l1DataPart46 : Table Int := (.fork (.fork (.leaf (248304)) (.leaf (1))) (.fork (.leaf (422543730344)) (.leaf (1))))
def l1DataPart47 : Table Int := (.fork (.fork (.fork l1DataPart3 l1DataPart43) (.fork l1DataPart44 l1DataPart1)) (.fork (.fork l1DataPart1 l1DataPart45) (.fork l1DataPart1 l1DataPart46)))
def l1DataPart48 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart12) (.fork l1DataPart18 l1DataPart24)) (.fork (.fork l1DataPart30 l1DataPart36) (.fork l1DataPart42 l1DataPart47)))
def l1DataTree : Table Int := l1DataPart48
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*12+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (951372101987916880439246338655027780465249841541921940652344837280636577823581699924150568865)) (.leaf (2729702276948875862127201211306180234778331916654142305732679838686865))) (.fork (.leaf (17789844286319628596966074868336744384078575608702115092574049125412475087602275785)) (.leaf (-551588202964881804653585834143028165716231827166237434887329315811248385377955626668747500030079))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (411559418893308593452286237362472909687806512986652177341366101965544887465570943682705)) (.leaf (337691718483303407681815089012187654527414841721328608064016009))) (.fork (.leaf (3681656906780765832593672180399705450557978320703452715189310738029282966905)) (.leaf (-551588202964881804653585834143028165716231827166237434887329315811248385377955626668747500030079))))
def d1Part2 : Table Int := (.fork (.fork (.leaf (257336246142255039339801552246423527310048645264247211428819268942557905821904706498282545)) (.leaf (1834788990291995936981629492407325855558289989132830435781056963905))) (.fork (.leaf (-131217292004514739962789371465131872134718465638704398514212977506085521146595815)) (.leaf (-551588202964881804653585834143028165716231827166237434887329315811248385377955626668747500030079))))
def d1Part3 : Table Int := (.fork (.fork (.leaf (-4910221258680424660562305667613498349686871887048652825308049088061223699411096161935)) (.leaf (-551588202964881804653585834143028165716231827166237434887329315811248385377955626668747500030079))) (.fork (.leaf (596050768607007283971374034046695290565903279610614550336785082940688945)) (.leaf (-551588202964881804653585834143028165716231827166237434887329315811248385377955626668747500030079))))
def d1Tree : Table Int := (.fork (.fork d1Part0 d1Part1) (.fork d1Part2 d1Part3))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l1 d1 i k=
  56130954017287095945915533980646639047449740650973394498488345399557558091591320295524883563035*(8*coeff task 7 i k-(if i=k then (-27) else 0)))
theorem t1r0 : ok1 0=true := by decide
theorem t1r1 : ok1 1=true := by decide
theorem t1r2 : ok1 2=true := by decide
theorem t1r3 : ok1 3=true := by decide
theorem t1r4 : ok1 4=true := by decide
theorem t1r5 : ok1 5=true := by decide
theorem t1r6 : ok1 6=true := by decide
theorem t1r7 : ok1 7=true := by decide
theorem t1r8 : ok1 8=true := by decide
theorem t1r9 : ok1 9=true := by decide
theorem t1r10 : ok1 10=true := by decide
theorem t1r11 : ok1 11=true := by decide
theorem count1 : (Finset.univ.filter fun i => sym.eigenvalues i<((-27:ℝ)/8)).card=3 := by
  have rows (i : Fin 12) : ok1 i.val=true := by
    fin_cases i
    · exact t1r0
    · exact t1r1
    · exact t1r2
    · exact t1r3
    · exact t1r4
    · exact t1r5
    · exact t1r6
    · exact t1r7
    · exact t1r8
    · exact t1r9
    · exact t1r10
    · exact t1r11
  have raw := IntegerLDL.count (n:=12) (w:=7) task l1 d1 (-27) 8 56130954017287095945915533980646639047449740650973394498488345399557558091591320295524883563035
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (33)) (.leaf (-3611426516944))) (.fork (.leaf (248944)) (.leaf (1))))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (5615184)) (.leaf (1))))
def l2DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1651379368857)) (.leaf (1))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-7272336)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart1 l2DataPart2)) (.fork (.fork l2DataPart3 l2DataPart4) (.fork l2DataPart5 l2DataPart1)))
def l2DataPart7 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-225728)) (.leaf (1))))
def l2DataPart8 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l2DataPart9 : Table Int := (.fork (.fork (.leaf (28887)) (.leaf (1))) (.fork (.leaf (5478804744304)) (.leaf (1))))
def l2DataPart10 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (961527036728))) (.fork (.leaf (4853200)) (.leaf (1))))
def l2DataPart11 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-2543496)) (.leaf (1))))
def l2DataPart12 : Table Int := (.fork (.fork (.fork l2DataPart3 l2DataPart7) (.fork l2DataPart8 l2DataPart9)) (.fork (.fork l2DataPart10 l2DataPart1) (.fork l2DataPart1 l2DataPart11)))
def l2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (17994841423423967))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-10888)) (.leaf (1))))
def l2DataPart15 : Table Int := (.fork (.fork (.leaf (-2048)) (.leaf (1))) (.fork (.leaf (326944512)) (.leaf (1))))
def l2DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (32593776))) (.fork (.leaf (-4552)) (.leaf (1))))
def l2DataPart17 : Table Int := (.fork (.fork (.leaf (18567)) (.leaf (1))) (.fork (.leaf (-168164992)) (.leaf (1))))
def l2DataPart18 : Table Int := (.fork (.fork (.fork l2DataPart13 l2DataPart14) (.fork l2DataPart1 l2DataPart15)) (.fork (.fork l2DataPart16 l2DataPart1) (.fork l2DataPart17 l2DataPart1)))
def l2DataPart19 : Table Int := (.fork (.fork (.leaf (-11912)) (.leaf (1))) (.fork (.leaf (60967432)) (.leaf (1))))
def l2DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-14352)) (.leaf (1))))
def l2DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1272792870515728))) (.fork (.leaf (144322775)) (.leaf (1))))
def l2DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8776)) (.leaf (1))))
def l2DataPart23 : Table Int := (.fork (.fork (.leaf (13392)) (.leaf (1))) (.fork (.leaf (-189359624)) (.leaf (1))))
def l2DataPart24 : Table Int := (.fork (.fork (.fork l2DataPart3 l2DataPart19) (.fork l2DataPart20 l2DataPart1)) (.fork (.fork l2DataPart21 l2DataPart22) (.fork l2DataPart1 l2DataPart23)))
def l2DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (12363912596992))) (.fork (.leaf (283519)) (.leaf (1))))
def l2DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (264)) (.leaf (1))))
def l2DataPart27 : Table Int := (.fork (.fork (.leaf (256)) (.leaf (1))) (.fork (.leaf (2652672)) (.leaf (1))))
def l2DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-231096))) (.fork (.leaf (-528)) (.leaf (1))))
def l2DataPart29 : Table Int := (.fork (.fork (.leaf (-264)) (.leaf (1))) (.fork (.leaf (-5537136)) (.leaf (1))))
def l2DataPart30 : Table Int := (.fork (.fork (.fork l2DataPart25 l2DataPart26) (.fork l2DataPart1 l2DataPart27)) (.fork (.fork l2DataPart28 l2DataPart1) (.fork l2DataPart29 l2DataPart1)))
def l2DataPart31 : Table Int := (.fork (.fork (.leaf (392)) (.leaf (1))) (.fork (.leaf (-720392)) (.leaf (1))))
def l2DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-400)) (.leaf (1))))
def l2DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (225579498019385)) (.leaf (1))))
def l2DataPart34 : Table Int := (.fork (.fork (.leaf (1097)) (.leaf (21712190524912))) (.fork (.leaf (3507184)) (.leaf (1))))
def l2DataPart35 : Table Int := (.fork (.fork (.leaf (520)) (.leaf (1))) (.fork (.leaf (-841344)) (.leaf (1))))
def l2DataPart36 : Table Int := (.fork (.fork (.fork l2DataPart3 l2DataPart31) (.fork l2DataPart32 l2DataPart33)) (.fork (.fork l2DataPart34 l2DataPart1) (.fork l2DataPart1 l2DataPart35)))
def l2DataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-213688)) (.leaf (1))))
def l2DataPart38 : Table Int := (.fork (.fork (.leaf (-47288)) (.leaf (1))) (.fork (.leaf (-40008275584)) (.leaf (1))))
def l2DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5525691632))) (.fork (.leaf (-7048)) (.leaf (1))))
def l2DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (7722655919)) (.leaf (1))))
def l2DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (297072)) (.leaf (1))))
def l2DataPart42 : Table Int := (.fork (.fork (.fork l2DataPart3 l2DataPart37) (.fork l2DataPart1 l2DataPart38)) (.fork (.fork l2DataPart39 l2DataPart1) (.fork l2DataPart40 l2DataPart41)))
def l2DataPart43 : Table Int := (.fork (.fork (.leaf (412513)) (.leaf (1))) (.fork (.leaf (-9604350224)) (.leaf (1))))
def l2DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-200256)) (.leaf (1))))
def l2DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-243832)) (.leaf (1))))
def l2DataPart46 : Table Int := (.fork (.fork (.leaf (619056)) (.leaf (1))) (.fork (.leaf (27341786568)) (.leaf (1))))
def l2DataPart47 : Table Int := (.fork (.fork (.fork l2DataPart3 l2DataPart43) (.fork l2DataPart44 l2DataPart1)) (.fork (.fork l2DataPart1 l2DataPart45) (.fork l2DataPart1 l2DataPart46)))
def l2DataPart48 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart12) (.fork l2DataPart18 l2DataPart24)) (.fork (.fork l2DataPart30 l2DataPart36) (.fork l2DataPart42 l2DataPart47)))
def l2DataTree : Table Int := l2DataPart48
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*12+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (346210488804010429827511461126401515095467549371173490490790661262778157924905525)) (.leaf (-895860980342184801451301498027685618131192656826679593884275))) (.fork (.leaf (-958769213201361750329416525714423867701081222402963688507396780177005075)) (.leaf (54270338554048594441300151616366825342869635234593530210190371302198612973762551725))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (-560926290821810438242258270788959190254792782013035506639414692708482517675)) (.leaf (-2814534077109247920045452416001775986815138572121635))) (.fork (.leaf (279213955947813998984433324846987412666238624352322805170056372448077)) (.leaf (54270338554048594441300151616366825342869635234593530210190371302198612973762551725))))
def d2Part2 : Table Int := (.fork (.fork (.leaf (315597528536016800207394221628442584407901138898061522781030684833890754717325)) (.leaf (30669569545039888761030645880613202243833088786620087685))) (.fork (.leaf (1394985043137614550395700461951523999932900857780655829193993234954824525)) (.leaf (54270338554048594441300151616366825342869635234593530210190371302198612973762551725))))
def d2Part3 : Table Int := (.fork (.fork (.leaf (-1491676967832592065587647717903407242219051719262907958739331652338727075)) (.leaf (54270338554048594441300151616366825342869635234593530210190371302198612973762551725))) (.fork (.leaf (10250678316718136976739174571956353433350383163399644582690258877)) (.leaf (54270338554048594441300151616366825342869635234593530210190371302198612973762551725))))
def d2Tree : Table Int := (.fork (.fork d2Part0 d2Part1) (.fork d2Part2 d2Part3))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l2 d2 i k=
  11424946130532344184307878217171249998150429129248725186196091821671679211521882325*(8*coeff task 7 i k-(if i=k then (-1) else 0)))
theorem t2r0 : ok2 0=true := by decide
theorem t2r1 : ok2 1=true := by decide
theorem t2r2 : ok2 2=true := by decide
theorem t2r3 : ok2 3=true := by decide
theorem t2r4 : ok2 4=true := by decide
theorem t2r5 : ok2 5=true := by decide
theorem t2r6 : ok2 6=true := by decide
theorem t2r7 : ok2 7=true := by decide
theorem t2r8 : ok2 8=true := by decide
theorem t2r9 : ok2 9=true := by decide
theorem t2r10 : ok2 10=true := by decide
theorem t2r11 : ok2 11=true := by decide
theorem count2 : (Finset.univ.filter fun i => sym.eigenvalues i<((-1:ℝ)/8)).card=5 := by
  have rows (i : Fin 12) : ok2 i.val=true := by
    fin_cases i
    · exact t2r0
    · exact t2r1
    · exact t2r2
    · exact t2r3
    · exact t2r4
    · exact t2r5
    · exact t2r6
    · exact t2r7
    · exact t2r8
    · exact t2r9
    · exact t2r10
    · exact t2r11
  have raw := IntegerLDL.count (n:=12) (w:=7) task l2 d2 (-1) 8 11424946130532344184307878217171249998150429129248725186196091821671679211521882325
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (29)) (.leaf (-2832149602032))) (.fork (.leaf (336240)) (.leaf (1))))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (7214160)) (.leaf (1))))
def l3DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (204668562663)) (.leaf (1))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8438416)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart1 l3DataPart2)) (.fork (.fork l3DataPart3 l3DataPart4) (.fork l3DataPart5 l3DataPart1)))
def l3DataPart7 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (456512)) (.leaf (1))))
def l3DataPart8 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l3DataPart9 : Table Int := (.fork (.fork (.leaf (3092811)) (.leaf (1))) (.fork (.leaf (679957744336)) (.leaf (1))))
def l3DataPart10 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-217857256856))) (.fork (.leaf (5210576)) (.leaf (1))))
def l3DataPart11 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-3659784)) (.leaf (1))))
def l3DataPart12 : Table Int := (.fork (.fork (.fork l3DataPart3 l3DataPart7) (.fork l3DataPart8 l3DataPart9)) (.fork (.fork l3DataPart10 l3DataPart1) (.fork l3DataPart1 l3DataPart11)))
def l3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (17987536038692315))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8392)) (.leaf (1))))
def l3DataPart15 : Table Int := (.fork (.fork (.leaf (-2048)) (.leaf (1))) (.fork (.leaf (-19231488)) (.leaf (1))))
def l3DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (175987728))) (.fork (.leaf (-2824)) (.leaf (1))))
def l3DataPart17 : Table Int := (.fork (.fork (.leaf (17379)) (.leaf (1))) (.fork (.leaf (-4055145344)) (.leaf (1))))
def l3DataPart18 : Table Int := (.fork (.fork (.fork l3DataPart13 l3DataPart14) (.fork l3DataPart1 l3DataPart15)) (.fork (.fork l3DataPart16 l3DataPart1) (.fork l3DataPart17 l3DataPart1)))
def l3DataPart19 : Table Int := (.fork (.fork (.leaf (-9416)) (.leaf (1))) (.fork (.leaf (-1030275272)) (.leaf (1))))
def l3DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-10384)) (.leaf (1))))
def l3DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1012159300467056))) (.fork (.leaf (3959225437)) (.leaf (1))))
def l3DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-6536)) (.leaf (1))))
def l3DataPart23 : Table Int := (.fork (.fork (.leaf (9168)) (.leaf (1))) (.fork (.leaf (1105386696)) (.leaf (1))))
def l3DataPart24 : Table Int := (.fork (.fork (.fork l3DataPart3 l3DataPart19) (.fork l3DataPart20 l3DataPart1)) (.fork (.fork l3DataPart21 l3DataPart22) (.fork l3DataPart1 l3DataPart23)))
def l3DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (10687033729536))) (.fork (.leaf (15923827)) (.leaf (1))))
def l3DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (232)) (.leaf (1))))
def l3DataPart27 : Table Int := (.fork (.fork (.leaf (256)) (.leaf (1))) (.fork (.leaf (17879552)) (.leaf (1))))
def l3DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8247496))) (.fork (.leaf (-464)) (.leaf (1))))
def l3DataPart29 : Table Int := (.fork (.fork (.leaf (-232)) (.leaf (1))) (.fork (.leaf (34767248)) (.leaf (1))))
def l3DataPart30 : Table Int := (.fork (.fork (.fork l3DataPart25 l3DataPart26) (.fork l3DataPart1 l3DataPart27)) (.fork (.fork l3DataPart28 l3DataPart1) (.fork l3DataPart29 l3DataPart1)))
def l3DataPart31 : Table Int := (.fork (.fork (.leaf (360)) (.leaf (1))) (.fork (.leaf (14505848)) (.leaf (1))))
def l3DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-336)) (.leaf (1))))
def l3DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (13762875471019)) (.leaf (1))))
def l3DataPart34 : Table Int := (.fork (.fork (.leaf (817)) (.leaf (-17263303664))) (.fork (.leaf (-24514832)) (.leaf (1))))
def l3DataPart35 : Table Int := (.fork (.fork (.leaf (488)) (.leaf (1))) (.fork (.leaf (-18841728)) (.leaf (1))))
def l3DataPart36 : Table Int := (.fork (.fork (.fork l3DataPart3 l3DataPart31) (.fork l3DataPart32 l3DataPart33)) (.fork (.fork l3DataPart34 l3DataPart1) (.fork l3DataPart1 l3DataPart35)))
def l3DataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-174488)) (.leaf (1))))
def l3DataPart38 : Table Int := (.fork (.fork (.leaf (-18328)) (.leaf (1))) (.fork (.leaf (26306415232)) (.leaf (1))))
def l3DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (20746263984))) (.fork (.leaf (-16040)) (.leaf (1))))
def l3DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (294058138929)) (.leaf (1))))
def l3DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (278064)) (.leaf (1))))
def l3DataPart42 : Table Int := (.fork (.fork (.fork l3DataPart3 l3DataPart37) (.fork l3DataPart1 l3DataPart38)) (.fork (.fork l3DataPart39 l3DataPart1) (.fork l3DataPart40 l3DataPart41)))
def l3DataPart43 : Table Int := (.fork (.fork (.leaf (494129)) (.leaf (1))) (.fork (.leaf (138547652688)) (.leaf (1))))
def l3DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-170048)) (.leaf (1))))
def l3DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-214360)) (.leaf (1))))
def l3DataPart46 : Table Int := (.fork (.fork (.leaf (589296)) (.leaf (1))) (.fork (.leaf (-37621060456)) (.leaf (1))))
def l3DataPart47 : Table Int := (.fork (.fork (.fork l3DataPart3 l3DataPart43) (.fork l3DataPart44 l3DataPart1)) (.fork (.fork l3DataPart1 l3DataPart45) (.fork l3DataPart1 l3DataPart46)))
def l3DataPart48 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart12) (.fork l3DataPart18 l3DataPart24)) (.fork (.fork l3DataPart30 l3DataPart36) (.fork l3DataPart42 l3DataPart47)))
def l3DataTree : Table Int := l3DataPart48
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*12+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (251639276703830575456772977572426492450435920939085952779622933928022076567958606274585)) (.leaf (363758656265441192317989944531054736739188873103230786312666331385))) (.fork (.leaf (-4775102537576164354539005647322259757801421949130416268486101206900724942735)) (.leaf (-61127623528635431513585010792376822413821968173417236150559047835839066652504789133177767))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (-513960314687191352599429139080429607326745359203234607040198495300757982327663255)) (.leaf (-9825944663368986839681135439711128031269070490122987556623))) (.fork (.leaf (38583132970468735483966123634317892930794953828177437736051306538665345)) (.leaf (-61127623528635431513585010792376822413821968173417236150559047835839066652504789133177767))))
def d3Part2 : Table Int := (.fork (.fork (.leaf (308004010653403397131913069244096073990741641296310835715572746545926654305946886505)) (.leaf (2590693921629293337242364922814781233162150522022757108583026345))) (.fork (.leaf (-444525673719635207606313040484369911553797744656833459757651606601474943535)) (.leaf (-61127623528635431513585010792376822413821968173417236150559047835839066652504789133177767))))
def d3Part3 : Table Int := (.fork (.fork (.leaf (-849789381111886440734572564307520888646387802515219049988651082330159273310615)) (.leaf (-61127623528635431513585010792376822413821968173417236150559047835839066652504789133177767))) (.fork (.leaf (6268057773650852290116424876234200531059382408061393200916696689705)) (.leaf (-61127623528635431513585010792376822413821968173417236150559047835839066652504789133177767))))
def d3Tree : Table Int := (.fork (.fork d3Part0 d3Part1) (.fork d3Part2 d3Part3))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l3 d3 i k=
  7297539024411086688246416349600368281062641707233492630609065083912640220470799581962965*(8*coeff task 7 i k-(if i=k then (3) else 0)))
theorem t3r0 : ok3 0=true := by decide
theorem t3r1 : ok3 1=true := by decide
theorem t3r2 : ok3 2=true := by decide
theorem t3r3 : ok3 3=true := by decide
theorem t3r4 : ok3 4=true := by decide
theorem t3r5 : ok3 5=true := by decide
theorem t3r6 : ok3 6=true := by decide
theorem t3r7 : ok3 7=true := by decide
theorem t3r8 : ok3 8=true := by decide
theorem t3r9 : ok3 9=true := by decide
theorem t3r10 : ok3 10=true := by decide
theorem t3r11 : ok3 11=true := by decide
theorem count3 : (Finset.univ.filter fun i => sym.eigenvalues i<((3:ℝ)/8)).card=6 := by
  have rows (i : Fin 12) : ok3 i.val=true := by
    fin_cases i
    · exact t3r0
    · exact t3r1
    · exact t3r2
    · exact t3r3
    · exact t3r4
    · exact t3r5
    · exact t3r6
    · exact t3r7
    · exact t3r8
    · exact t3r9
    · exact t3r10
    · exact t3r11
  have raw := IntegerLDL.count (n:=12) (w:=7) task l3 d3 (3) 8 7297539024411086688246416349600368281062641707233492630609065083912640220470799581962965
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (1532813351568))) (.fork (.leaf (-20281200)) (.leaf (1))))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (8504880)) (.leaf (1))))
def l4DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (10437366552573)) (.leaf (1))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1061744)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart1 l4DataPart2)) (.fork (.fork l4DataPart3 l4DataPart4) (.fork l4DataPart5 l4DataPart1)))
def l4DataPart7 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (-6944192)) (.leaf (1))))
def l4DataPart8 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8)) (.leaf (1))))
def l4DataPart9 : Table Int := (.fork (.fork (.leaf (5965959)) (.leaf (1))) (.fork (.leaf (5794937396176)) (.leaf (1))))
def l4DataPart10 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (-2576912613656))) (.fork (.leaf (23606704)) (.leaf (1))))
def l4DataPart11 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (-1073016)) (.leaf (1))))
def l4DataPart12 : Table Int := (.fork (.fork (.fork l4DataPart3 l4DataPart7) (.fork l4DataPart8 l4DataPart9)) (.fork (.fork l4DataPart10 l4DataPart1) (.fork l4DataPart1 l4DataPart11)))
def l4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (20756541516601025))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-2168)) (.leaf (1))))
def l4DataPart15 : Table Int := (.fork (.fork (.leaf (2048)) (.leaf (1))) (.fork (.leaf (17493312768)) (.leaf (1))))
def l4DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-645391248))) (.fork (.leaf (-1976)) (.leaf (1))))
def l4DataPart17 : Table Int := (.fork (.fork (.leaf (12951)) (.leaf (1))) (.fork (.leaf (24442016384)) (.leaf (1))))
def l4DataPart18 : Table Int := (.fork (.fork (.fork l4DataPart13 l4DataPart14) (.fork l4DataPart1 l4DataPart15)) (.fork (.fork l4DataPart16 l4DataPart1) (.fork l4DataPart17 l4DataPart1)))
def l4DataPart19 : Table Int := (.fork (.fork (.leaf (-1144)) (.leaf (1))) (.fork (.leaf (-15020322808)) (.leaf (1))))
def l4DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-3056)) (.leaf (1))))
def l4DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1274550183779344))) (.fork (.leaf (33315618233)) (.leaf (1))))
def l4DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-2104)) (.leaf (1))))
def l4DataPart23 : Table Int := (.fork (.fork (.leaf (6192)) (.leaf (1))) (.fork (.leaf (-8187317256)) (.leaf (1))))
def l4DataPart24 : Table Int := (.fork (.fork (.fork l4DataPart3 l4DataPart19) (.fork l4DataPart20 l4DataPart1)) (.fork (.fork l4DataPart21 l4DataPart22) (.fork l4DataPart1 l4DataPart23)))
def l4DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3796877436416))) (.fork (.leaf (145187947)) (.leaf (1))))
def l4DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l4DataPart27 : Table Int := (.fork (.fork (.leaf (-256)) (.leaf (1))) (.fork (.leaf (-102512128)) (.leaf (1))))
def l4DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-15909224))) (.fork (.leaf (-16)) (.leaf (1))))
def l4DataPart29 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (-46559952)) (.leaf (1))))
def l4DataPart30 : Table Int := (.fork (.fork (.fork l4DataPart25 l4DataPart26) (.fork l4DataPart1 l4DataPart27)) (.fork (.fork l4DataPart28 l4DataPart1) (.fork l4DataPart29 l4DataPart1)))
def l4DataPart31 : Table Int := (.fork (.fork (.leaf (-120)) (.leaf (1))) (.fork (.leaf (97916328)) (.leaf (1))))
def l4DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-144)) (.leaf (1))))
def l4DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (116985796766339)) (.leaf (1))))
def l4DataPart34 : Table Int := (.fork (.fork (.leaf (263)) (.leaf (-193764753640784))) (.fork (.leaf (-263484592)) (.leaf (1))))
def l4DataPart35 : Table Int := (.fork (.fork (.leaf (-248)) (.leaf (1))) (.fork (.leaf (13997952)) (.leaf (1))))
def l4DataPart36 : Table Int := (.fork (.fork (.fork l4DataPart3 l4DataPart31) (.fork l4DataPart32 l4DataPart33)) (.fork (.fork l4DataPart34 l4DataPart1) (.fork l4DataPart1 l4DataPart35)))
def l4DataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-160312)) (.leaf (1))))
def l4DataPart38 : Table Int := (.fork (.fork (.leaf (-239672)) (.leaf (1))) (.fork (.leaf (407459124608)) (.leaf (1))))
def l4DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-654737746704))) (.fork (.leaf (189560)) (.leaf (1))))
def l4DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (962043279951)) (.leaf (1))))
def l4DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (207216)) (.leaf (1))))
def l4DataPart42 : Table Int := (.fork (.fork (.fork l4DataPart3 l4DataPart37) (.fork l4DataPart1 l4DataPart38)) (.fork (.fork l4DataPart39 l4DataPart1) (.fork l4DataPart40 l4DataPart41)))
def l4DataPart43 : Table Int := (.fork (.fork (.leaf (613471)) (.leaf (1))) (.fork (.leaf (488175216912)) (.leaf (1))))
def l4DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8768)) (.leaf (1))))
def l4DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-112760)) (.leaf (1))))
def l4DataPart46 : Table Int := (.fork (.fork (.leaf (41904)) (.leaf (1))) (.fork (.leaf (-632770748744)) (.leaf (1))))
def l4DataPart47 : Table Int := (.fork (.fork (.fork l4DataPart3 l4DataPart43) (.fork l4DataPart44 l4DataPart1)) (.fork (.fork l4DataPart1 l4DataPart45) (.fork l4DataPart1 l4DataPart46)))
def l4DataPart48 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart12) (.fork l4DataPart18 l4DataPart24)) (.fork (.fork l4DataPart30 l4DataPart36) (.fork l4DataPart42 l4DataPart47)))
def l4DataTree : Table Int := l4DataPart48
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*12+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (-54452986856459941221830489058104001282325079416142782804744971818105396899191731310490966425)) (.leaf (-16268870989103959815314514463720736891248505681914799118509116984425))) (.fork (.leaf (-14878097645469134010406073390418504582234476053900492386080810832188131676157825)) (.leaf (-4561227391886784499039003237230848183621006901757997345985903259892810931308161484300270206209))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-15986840969885597225291847057952569771562211651857346718897749962524847795475878607225)) (.leaf (-7475019366756911271254325339804897877323674188699671408681681))) (.fork (.leaf (-3752511318879193776391758942664713222356947571401287134372201607742584225)) (.leaf (-4561227391886784499039003237230848183621006901757997345985903259892810931308161484300270206209))))
def d4Part2 : Table Int := (.fork (.fork (.leaf (207045577400988369664754711247543731111502203103204497356444759764659303799208103842170975)) (.leaf (44596177314067180438419745491553748096039443703474506999883825775))) (.fork (.leaf (188595850329027555789417373238842555392727598646926021302196271885433134353175)) (.leaf (-4561227391886784499039003237230848183621006901757997345985903259892810931308161484300270206209))))
def d4Part3 : Table Int := (.fork (.fork (.leaf (-6853688560795721509658575183246682972660258862176830179535965416692940612042225425)) (.leaf (-4561227391886784499039003237230848183621006901757997345985903259892810931308161484300270206209))) (.fork (.leaf (1698944608323905907888427883722314688997851091476945902135930521856975)) (.leaf (-4561227391886784499039003237230848183621006901757997345985903259892810931308161484300270206209))))
def d4Tree : Table Int := (.fork (.fork d4Part0 d4Part1) (.fork d4Part2 d4Part3))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l4 d4 i k=
  54452986856459941221830489058104001282325079416142782804744971818105396899191731310490966425*(8*coeff task 7 i k-(if i=k then (33) else 0)))
theorem t4r0 : ok4 0=true := by decide
theorem t4r1 : ok4 1=true := by decide
theorem t4r2 : ok4 2=true := by decide
theorem t4r3 : ok4 3=true := by decide
theorem t4r4 : ok4 4=true := by decide
theorem t4r5 : ok4 5=true := by decide
theorem t4r6 : ok4 6=true := by decide
theorem t4r7 : ok4 7=true := by decide
theorem t4r8 : ok4 8=true := by decide
theorem t4r9 : ok4 9=true := by decide
theorem t4r10 : ok4 10=true := by decide
theorem t4r11 : ok4 11=true := by decide
theorem count4 : (Finset.univ.filter fun i => sym.eigenvalues i<((33:ℝ)/8)).card=8 := by
  have rows (i : Fin 12) : ok4 i.val=true := by
    fin_cases i
    · exact t4r0
    · exact t4r1
    · exact t4r2
    · exact t4r3
    · exact t4r4
    · exact t4r5
    · exact t4r6
    · exact t4r7
    · exact t4r8
    · exact t4r9
    · exact t4r10
    · exact t4r11
  have raw := IntegerLDL.count (n:=12) (w:=7) task l4 d4 (33) 8 54452986856459941221830489058104001282325079416142782804744971818105396899191731310490966425
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (67)) (.leaf (8132937844459248))) (.fork (.leaf (-931149456)) (.leaf (1))))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (778261584)) (.leaf (1))))
def l5DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (32247918276839481)) (.leaf (1))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-979835536)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart1 l5DataPart2)) (.fork (.fork l5DataPart3 l5DataPart4) (.fork l5DataPart5 l5DataPart1)))
def l5DataPart7 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (-10817728)) (.leaf (1))))
def l5DataPart8 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8)) (.leaf (1))))
def l5DataPart9 : Table Int := (.fork (.fork (.leaf (4385164587)) (.leaf (1))) (.fork (.leaf (6311461511370032)) (.leaf (1))))
def l5DataPart10 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (6266373745827224))) (.fork (.leaf (791925200)) (.leaf (1))))
def l5DataPart11 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (-343026696)) (.leaf (1))))
def l5DataPart12 : Table Int := (.fork (.fork (.fork l5DataPart3 l5DataPart7) (.fork l5DataPart8 l5DataPart9)) (.fork (.fork l5DataPart10 l5DataPart1) (.fork l5DataPart1 l5DataPart11)))
def l5DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (648888109135280841467))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-25288)) (.leaf (1))))
def l5DataPart15 : Table Int := (.fork (.fork (.leaf (-2048)) (.leaf (1))) (.fork (.leaf (-1317330578688)) (.leaf (1))))
def l5DataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8506101291024))) (.fork (.leaf (-38152)) (.leaf (1))))
def l5DataPart17 : Table Int := (.fork (.fork (.leaf (420867)) (.leaf (1))) (.fork (.leaf (-1200792433792)) (.leaf (1))))
def l5DataPart18 : Table Int := (.fork (.fork (.fork l5DataPart13 l5DataPart14) (.fork l5DataPart1 l5DataPart15)) (.fork (.fork l5DataPart16 l5DataPart1) (.fork l5DataPart17 l5DataPart1)))
def l5DataPart19 : Table Int := (.fork (.fork (.leaf (-26312)) (.leaf (1))) (.fork (.leaf (5486982969032)) (.leaf (1))))
def l5DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-68752)) (.leaf (1))))
def l5DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-139294191104356432528))) (.fork (.leaf (27217466583875)) (.leaf (1))))
def l5DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-29576)) (.leaf (1))))
def l5DataPart23 : Table Int := (.fork (.fork (.leaf (61392)) (.leaf (1))) (.fork (.leaf (-4605584986824)) (.leaf (1))))
def l5DataPart24 : Table Int := (.fork (.fork (.fork l5DataPart3 l5DataPart19) (.fork l5DataPart20 l5DataPart1)) (.fork (.fork l5DataPart21 l5DataPart22) (.fork l5DataPart1 l5DataPart23)))
def l5DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-71058519422721536))) (.fork (.leaf (185312027827)) (.leaf (1))))
def l5DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-536)) (.leaf (1))))
def l5DataPart27 : Table Int := (.fork (.fork (.leaf (256)) (.leaf (1))) (.fork (.leaf (7958974976)) (.leaf (1))))
def l5DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (11693772232))) (.fork (.leaf (1072)) (.leaf (1))))
def l5DataPart29 : Table Int := (.fork (.fork (.leaf (536)) (.leaf (1))) (.fork (.leaf (20592487312)) (.leaf (1))))
def l5DataPart30 : Table Int := (.fork (.fork (.fork l5DataPart25 l5DataPart26) (.fork l5DataPart1 l5DataPart27)) (.fork (.fork l5DataPart28 l5DataPart1) (.fork l5DataPart29 l5DataPart1)))
def l5DataPart31 : Table Int := (.fork (.fork (.leaf (-408)) (.leaf (1))) (.fork (.leaf (-9536339336)) (.leaf (1))))
def l5DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1200)) (.leaf (1))))
def l5DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1921449212131525995)) (.leaf (1))))
def l5DataPart34 : Table Int := (.fork (.fork (.leaf (3697)) (.leaf (365193649672140304))) (.fork (.leaf (-16203168528)) (.leaf (1))))
def l5DataPart35 : Table Int := (.fork (.fork (.leaf (-280)) (.leaf (1))) (.fork (.leaf (-4928487552)) (.leaf (1))))
def l5DataPart36 : Table Int := (.fork (.fork (.fork l5DataPart3 l5DataPart31) (.fork l5DataPart32 l5DataPart33)) (.fork (.fork l5DataPart34 l5DataPart1) (.fork l5DataPart1 l5DataPart35)))
def l5DataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-3918488)) (.leaf (1))))
def l5DataPart38 : Table Int := (.fork (.fork (.leaf (-4008088)) (.leaf (1))) (.fork (.leaf (37843806726784)) (.leaf (1))))
def l5DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (392910776563632))) (.fork (.leaf (3838552)) (.leaf (1))))
def l5DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1176627691154481)) (.leaf (1))))
def l5DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (6733872)) (.leaf (1))))
def l5DataPart42 : Table Int := (.fork (.fork (.fork l5DataPart3 l5DataPart37) (.fork l5DataPart1 l5DataPart38)) (.fork (.fork l5DataPart39 l5DataPart1) (.fork l5DataPart40 l5DataPart41)))
def l5DataPart43 : Table Int := (.fork (.fork (.leaf (50894513)) (.leaf (1))) (.fork (.leaf (-365221589152176)) (.leaf (1))))
def l5DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-59456)) (.leaf (1))))
def l5DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-3577432)) (.leaf (1))))
def l5DataPart46 : Table Int := (.fork (.fork (.leaf (6172656)) (.leaf (1))) (.fork (.leaf (177508906011032)) (.leaf (1))))
def l5DataPart47 : Table Int := (.fork (.fork (.fork l5DataPart3 l5DataPart43) (.fork l5DataPart44 l5DataPart1)) (.fork (.fork l5DataPart1 l5DataPart45) (.fork l5DataPart1 l5DataPart46)))
def l5DataPart48 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart12) (.fork l5DataPart18 l5DataPart24)) (.fork (.fork l5DataPart30 l5DataPart36) (.fork l5DataPart42 l5DataPart47)))
def l5DataTree : Table Int := l5DataPart48
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*12+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-204591197691177470864178603647870694452640652353268538224887146173870915479516427041569992224495352673475961157556841125)) (.leaf (-1083782795694963891013937422518988328253698289447604108711697273911926924752492475681061125))) (.fork (.leaf (-61419303352589134546208936632549752657606452309199025280241932943840271388182454536738205878292586244125)) (.leaf (-1185001421271589994456094560680931470017110681204469941607652063278459219439725185655651662148138973063373037662219933785125))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-8809827860991461852091733749572732587642802285730606562324553026365325544216063479867353279648418173036871907125)) (.leaf (-3664728176373469885531364131669743996355790075103457055203716062174112394153968925))) (.fork (.leaf (-905918619470988255808604589571215121377491599072968213441310180175006502051901828788926111946093)) (.leaf (-1185001421271589994456094560680931470017110681204469941607652063278459219439725185655651662148138973063373037662219933785125))))
def d5Part2 : Table Int := (.fork (.fork (.leaf (-55339788393610351870213309074349660387514377158038555105460412814138738295784805799721393623071504645246405506507125)) (.leaf (-221223446094780958814300034242316854361295591079254814230339444869546059657669175199925))) (.fork (.leaf (-50605007719965917220529490711936090422058043910777723676427259724814715311739428405082890270283240125)) (.leaf (-1185001421271589994456094560680931470017110681204469941607652063278459219439725185655651662148138973063373037662219933785125))))
def d5Part3 : Table Int := (.fork (.fork (.leaf (-639949803667154344657608565233159660581002907923415093114534223728059025478184390625166313603594202497179125)) (.leaf (-1185001421271589994456094560680931470017110681204469941607652063278459219439725185655651662148138973063373037662219933785125))) (.fork (.leaf (-428030763721923130082323191905684482742591405455923080100221089631677988247390861024680583093)) (.leaf (-1185001421271589994456094560680931470017110681204469941607652063278459219439725185655651662148138973063373037662219933785125))))
def d5Tree : Table Int := (.fork (.fork d5Part0 d5Part1) (.fork d5Part2 d5Part3))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l5 d5 i k=
  13707610245308890547899966444407336528326923707668992061067438793649351337127600611785189479041188629122889397556308355375*(8*coeff task 7 i k-(if i=k then (99) else 0)))
theorem t5r0 : ok5 0=true := by decide
theorem t5r1 : ok5 1=true := by decide
theorem t5r2 : ok5 2=true := by decide
theorem t5r3 : ok5 3=true := by decide
theorem t5r4 : ok5 4=true := by decide
theorem t5r5 : ok5 5=true := by decide
theorem t5r6 : ok5 6=true := by decide
theorem t5r7 : ok5 7=true := by decide
theorem t5r8 : ok5 8=true := by decide
theorem t5r9 : ok5 9=true := by decide
theorem t5r10 : ok5 10=true := by decide
theorem t5r11 : ok5 11=true := by decide
theorem count5 : (Finset.univ.filter fun i => sym.eigenvalues i<((99:ℝ)/8)).card=12 := by
  have rows (i : Fin 12) : ok5 i.val=true := by
    fin_cases i
    · exact t5r0
    · exact t5r1
    · exact t5r2
    · exact t5r3
    · exact t5r4
    · exact t5r5
    · exact t5r6
    · exact t5r7
    · exact t5r8
    · exact t5r9
    · exact t5r10
    · exact t5r11
  have raw := IntegerLDL.count (n:=12) (w:=7) task l5 d5 (99) 8 13707610245308890547899966444407336528326923707668992061067438793649351337127600611785189479041188629122889397556308355375
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts19
