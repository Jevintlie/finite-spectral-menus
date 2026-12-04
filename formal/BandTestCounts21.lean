import IntegerLDL

namespace SpectralMenus.BandTestCounts21
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (5)) (.leaf (1))) (.leaf (-2)))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (2))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (-2))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (2)) (.leaf (-2))) (.fork (.leaf (-1)) (.leaf (0))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.leaf (0)))
def taskDataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (-1)) (.leaf (0))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.leaf (0)))
def taskDataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (-1)) (.leaf (-2))))
def taskDataPart12 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1)) (.leaf (0))))
def taskDataPart14 : Table Int := (.fork (.fork (.leaf (2)) (.leaf (-2))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.fork taskDataPart9 taskDataPart10)) (.fork (.fork taskDataPart11 taskDataPart12) (.fork taskDataPart13 taskDataPart14)))
def taskDataPart16 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-5))))
def taskDataPart17 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.leaf (1)))
def taskDataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.fork taskDataPart16 (.leaf (0)))) (.fork (.fork taskDataPart17 taskDataPart18) (.fork taskDataPart19 taskDataPart13)))
def taskDataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (2)) (.leaf (1))))
def taskDataPart23 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (0))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart24 : Table Int := (.fork (.leaf (-1)) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart25 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (-1))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart26 : Table Int := (.fork (.fork (.fork taskDataPart17 (.leaf (0))) (.fork taskDataPart21 taskDataPart10)) (.fork (.fork taskDataPart22 taskDataPart23) (.fork taskDataPart24 taskDataPart25)))
def taskDataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart29 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart30 : Table Int := (.fork (.leaf (0)) (.fork (.fork taskDataPart27 taskDataPart28) (.fork taskDataPart5 taskDataPart29)))
def taskDataPart31 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.leaf (0)))
def taskDataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart34 : Table Int := (.fork (.fork (.leaf (-5)) (.leaf (2))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart35 : Table Int := (.fork (.leaf (0)) (.leaf (-2)))
def taskDataPart36 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (1))) (.leaf (0)))
def taskDataPart37 : Table Int := (.fork (.fork (.fork taskDataPart31 taskDataPart10) (.fork taskDataPart31 taskDataPart32)) (.fork (.fork taskDataPart33 taskDataPart34) (.fork taskDataPart35 taskDataPart36)))
def taskDataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5))))
def taskDataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (-3)) (.leaf (1))))
def taskDataPart40 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart42 : Table Int := (.fork (.fork (.fork taskDataPart38 (.leaf (0))) (.leaf (0))) (.fork (.fork taskDataPart39 taskDataPart29) (.fork taskDataPart40 taskDataPart41)))
def taskDataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (0)) (.leaf (2))))
def taskDataPart44 : Table Int := (.fork (.leaf (1)) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart45 : Table Int := (.fork (.leaf (-2)) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart46 : Table Int := (.fork (.leaf (0)) (.leaf (-1)))
def taskDataPart47 : Table Int := (.fork (.fork (.leaf (2)) (.leaf (0))) (.leaf (0)))
def taskDataPart48 : Table Int := (.fork (.fork (.fork taskDataPart43 taskDataPart32) (.fork taskDataPart4 taskDataPart5)) (.fork (.fork taskDataPart44 taskDataPart45) (.fork taskDataPart46 taskDataPart47)))
def taskDataPart49 : Table Int := (.fork (.fork (.fork taskDataPart8 taskDataPart15) (.fork taskDataPart20 taskDataPart26)) (.fork (.fork taskDataPart30 taskDataPart37) (.fork taskDataPart42 taskDataPart48)))
def taskDataTree : Table Int := taskDataPart49
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*15+j)
noncomputable def H := matrix 15 14 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (121)) (.leaf (14717709941815993))) (.fork (.leaf (2350148897)) (.leaf (15245604385146569312825))))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (775769)) (.leaf (15732076714915765545))) (.fork (.leaf (9075582920177)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.fork (.leaf (10705)) (.leaf (794379011688934337))) (.fork (.leaf (118691406361)) (.leaf (235667030851449262413327))))
def l0DataPart3 : Table Int := (.fork (.fork (.leaf (27112961)) (.leaf (569926801792129471537))) (.fork (.leaf (319110050102129)) (.leaf (1))))
def l0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1096))) (.fork (.leaf (0)) (.leaf (13593105928))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (11747728))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-97032))) (.fork (.leaf (0)) (.leaf (14602783624))))
def l0DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-375365712))) (.fork (.leaf (8)) (.leaf (1))))
def l0DataPart8 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart2 l0DataPart3)) (.fork (.fork l0DataPart4 l0DataPart5) (.fork l0DataPart6 l0DataPart7)))
def l0DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (968))))
def l0DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-171792))))
def l0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (45754559760))) (.fork (.leaf (-128)) (.leaf (80566468282482576))))
def l0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-82277311462024))) (.fork (.leaf (15073488)) (.leaf (1))))
def l0DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2277654609104))) (.fork (.leaf (10880)) (.leaf (-4883486794470024696))))
def l0DataPart16 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (5728950826903096))) (.fork (.leaf (388953616)) (.leaf (1))))
def l0DataPart17 : Table Int := (.fork (.fork (.fork l0DataPart9 l0DataPart10) (.fork l0DataPart11 l0DataPart12)) (.fork (.fork l0DataPart13 l0DataPart14) (.fork l0DataPart15 l0DataPart16)))
def l0DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (9706632))) (.fork (.leaf (0)) (.leaf (-149316931461768))))
def l0DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-28384762128))) (.fork (.leaf (2000)) (.leaf (1))))
def l0DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (297843528))) (.fork (.leaf (-16)) (.leaf (-6520265684955088))))
def l0DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (846341112712))) (.fork (.leaf (165584)) (.leaf (1))))
def l0DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l0DataPart10) (.fork (.leaf (0)) l0DataPart10)) (.fork (.fork l0DataPart18 l0DataPart19) (.fork l0DataPart20 l0DataPart21)))
def l0DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6813448))))
def l0DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1808))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (-45674496))))
def l0DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-74248))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-47282324491192))) (.fork (.leaf (-2893184)) (.leaf (-564160463647129110480))))
def l0DataPart28 : Table Int := (.fork (.fork (.leaf (-2064)) (.leaf (89310645528052488))) (.fork (.leaf (45307251856)) (.leaf (1))))
def l0DataPart29 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-4964895319215240))) (.fork (.leaf (-377647496)) (.leaf (9488848633772650846968))))
def l0DataPart30 : Table Int := (.fork (.fork (.leaf (98056)) (.leaf (6711365628643582584))) (.fork (.leaf (-413542908232)) (.leaf (1))))
def l0DataPart31 : Table Int := (.fork (.fork (.fork l0DataPart23 l0DataPart24) (.fork l0DataPart25 l0DataPart26)) (.fork (.fork l0DataPart27 l0DataPart28) (.fork l0DataPart29 l0DataPart30)))
def l0DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-73736))) (.fork (.leaf (0)) (.leaf (1076392645832))))
def l0DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (152058112))) (.fork (.leaf (-8)) (.leaf (1))))
def l0DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1135808))) (.fork (.leaf (0)) (.leaf (109923237167040))))
def l0DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (26614932488))) (.fork (.leaf (-64)) (.leaf (1))))
def l0DataPart36 : Table Int := (.fork (.fork (.fork (.leaf (0)) l0DataPart10) (.fork (.leaf (0)) l0DataPart10)) (.fork (.fork l0DataPart32 l0DataPart33) (.fork l0DataPart34 l0DataPart35)))
def l0DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (86152))))
def l0DataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-12433808))))
def l0DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-98357984064))) (.fork (.leaf (159888)) (.leaf (14376681395942952840))))
def l0DataPart41 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (5578088292258448))) (.fork (.leaf (461894480)) (.leaf (1))))
def l0DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (113541455443664))) (.fork (.leaf (-11883792)) (.leaf (93823173624511964592))))
def l0DataPart43 : Table Int := (.fork (.fork (.leaf (2064)) (.leaf (-21688936531717488))) (.fork (.leaf (-44833254160)) (.leaf (1))))
def l0DataPart44 : Table Int := (.fork (.fork (.fork l0DataPart37 l0DataPart12) (.fork l0DataPart38 l0DataPart39)) (.fork (.fork l0DataPart40 l0DataPart41) (.fork l0DataPart42 l0DataPart43)))
def l0DataPart45 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-968))))
def l0DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-403677392))) (.fork (.leaf (16)) (.leaf (1987316175689784))))
def l0DataPart47 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1203849875856))) (.fork (.leaf (92360)) (.leaf (1))))
def l0DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1639685568))) (.fork (.leaf (-840)) (.leaf (-25921356940971656))))
def l0DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-233226321455504))) (.fork (.leaf (-2032384)) (.leaf (1))))
def l0DataPart50 : Table Int := (.fork (.fork (.fork (.leaf (0)) l0DataPart10) (.fork l0DataPart45 l0DataPart10)) (.fork (.fork l0DataPart46 l0DataPart47) (.fork l0DataPart48 l0DataPart49)))
def l0DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (-425125968))))
def l0DataPart52 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (10368))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-128))) (.fork (.leaf (0)) (.leaf (3127334144))))
def l0DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8513544))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart55 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (153693415797104))) (.fork (.leaf (-238352264)) (.leaf (-24114986841067329288832))))
def l0DataPart56 : Table Int := (.fork (.fork (.leaf (73224)) (.leaf (11892914446450419584))) (.fork (.leaf (1992305394120)) (.leaf (1))))
def l0DataPart57 : Table Int := (.fork (.fork (.leaf (-64)) (.leaf (-151169734877763920))) (.fork (.leaf (15924463048)) (.leaf (-800748058177039541862848))))
def l0DataPart58 : Table Int := (.fork (.fork (.leaf (-8890320)) (.leaf (-215541071059094737848))) (.fork (.leaf (194853899725072)) (.leaf (1))))
def l0DataPart59 : Table Int := (.fork (.fork (.fork l0DataPart51 l0DataPart52) (.fork l0DataPart53 l0DataPart54)) (.fork (.fork l0DataPart55 l0DataPart56) (.fork l0DataPart57 l0DataPart58)))
def l0DataPart60 : Table Int := (.fork (.fork (.fork l0DataPart8 l0DataPart17) (.fork l0DataPart22 l0DataPart31)) (.fork (.fork l0DataPart36 l0DataPart44) (.fork l0DataPart50 l0DataPart59)))
def l0DataTree : Table Int := l0DataPart60
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*15+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (8912761325617150737596021168135278066686872445118704209649889122105165084815602145999711030779733622227610859489928356535514388189236321908202451407370191913682157441268324902675)) (.leaf (229623813547030002430119200996683550663790296536485913867912448513555416760238614631310290281882976967168072852667107891777983129812657938048483126275))) (.fork (.leaf (16924869128725037009218534185477162953820284331960041995034655926185782874304738848998295934550382999193896793641961068395052535937207116698803273095369044710757275)) (.leaf (124117757471891690181674435594709887068848128318145550417027989033254076485851741390349488617103651184923510832594288042823764837689445187))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (129860943638854723843666967505224311976663836018141133799248077950438072800936552871215322819987262418485048518003235557122460483457052796070884653543932718030521725587715)) (.leaf (86294641806049286964842621080727887989268393675357892008716727881160832190132333405973190922411440729652398846705290750519721812232366817769795))) (.fork (.leaf (1001160812635275605971525216130883283797106715260179231916489871267117472131160961425969143980585857166733956549357329134194025429148777526645208166461266275)) (.leaf (195450076716515072446979270115867617391578178342159206965632566144141796456764284915444699242592937432984873447636965603960374006290867651958637486061918464147803663390523601964834675))))
def d0Part2 : Table Int := (.fork (.fork (.leaf (832579292444385869929567600946779828742351466148407679556271753582920605774460732928511072468914864290295269452585554090192843361909044550042265428058868931684461227582281635)) (.leaf (92242198707948810433055508447417428012420791330591613973677261907771937959681651583536308219853876390331262255927517415751757968409083094162726675))) (.fork (.leaf (3866188216032523552436119557119155917974034983735191771519941302712305889664411426377602788003105130653572365956301118386690004011086561363801295249420354872275)) (.leaf (-300160935986652882616471466690790414248827183684248501616065497581947689770455116103246362057578420297193763386553424040889246579571197))))
def d0Part3 : Table Int := (.fork (.fork (.leaf (51272946604907513375114392232682600019606355962899103396377499103083561007373034560347725605770747215321943050971992201036100021513981825221480612766263328690537897075)) (.leaf (120279748305191379785796917007648826391925695619237919506225907584573220297539673972033363123080096213608446935473012394699146670695569367795))) (.fork (.leaf (372376817361822381498957051407945426023976436350485243536059903754870007858610530538656224750880179080049914939095996327427833637660699643150635066816475)) (.leaf (195450076716515072446979270115867617391578178342159206965632566144141796456764284915444699242592937432984873447636965603960374006290867651958637486061918464147803663390523601964834675))))
def d0Tree : Table Int := (.fork (.fork d0Part0 d0Part1) (.fork d0Part2 d0Part3))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l0 d0 i k=
  1078444120399675239249118561344368646069111565859363209367636583774724975262687859665965034724347768289540913998281331140797240970897594950892496620291793221555541050393467313223675*(8*coeff task 14 i k-(if i=k then (-81) else 0)))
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
theorem t0r12 : ok0 12=true := by decide
theorem t0r13 : ok0 13=true := by decide
theorem t0r14 : ok0 14=true := by decide
theorem count0 : (Finset.univ.filter fun i => sym.eigenvalues i<((-81:ℝ)/8)).card=1 := by
  have rows (i : Fin 15) : ok0 i.val=true := by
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
    · exact t0r12
    · exact t0r13
    · exact t0r14
  have raw := IntegerLDL.count (n:=15) (w:=14) task l0 d0 (-81) 8 1078444120399675239249118561344368646069111565859363209367636583774724975262687859665965034724347768289540913998281331140797240970897594950892496620291793221555541050393467313223675
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (67)) (.leaf (9432263778979))) (.fork (.leaf (1150669)) (.leaf (6976778589462754381))))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (41099)) (.leaf (4452037198308333))) (.fork (.leaf (18158621939)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.fork (.leaf (2281)) (.leaf (285039136636135))) (.fork (.leaf (354526129)) (.leaf (430813297626608662311))))
def l1DataPart3 : Table Int := (.fork (.fork (.leaf (1149775)) (.leaf (333083486845315679))) (.fork (.leaf (284535172529)) (.leaf (1))))
def l1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (664))) (.fork (.leaf (0)) (.leaf (322103512))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-490672))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-22728))) (.fork (.leaf (0)) (.leaf (16216934344))))
def l1DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-942000))) (.fork (.leaf (8)) (.leaf (1))))
def l1DataPart8 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart2 l1DataPart3)) (.fork (.fork l1DataPart4 l1DataPart5) (.fork l1DataPart6 l1DataPart7)))
def l1DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (536))))
def l1DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-37008))))
def l1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-263110992))) (.fork (.leaf (-128)) (.leaf (-64082515708464))))
def l1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-10346349208))) (.fork (.leaf (-982512)) (.leaf (1))))
def l1DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (13565404880))) (.fork (.leaf (3968)) (.leaf (2114329936410360))))
def l1DataPart16 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-1461174219848))) (.fork (.leaf (517232)) (.leaf (1))))
def l1DataPart17 : Table Int := (.fork (.fork (.fork l1DataPart9 l1DataPart10) (.fork l1DataPart11 l1DataPart12)) (.fork (.fork l1DataPart13 l1DataPart14) (.fork l1DataPart15 l1DataPart16)))
def l1DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-774168))) (.fork (.leaf (0)) (.leaf (-306376783512))))
def l1DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (517994832))) (.fork (.leaf (1136)) (.leaf (1))))
def l1DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (871800))) (.fork (.leaf (-16)) (.leaf (-7984001892688))))
def l1DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1394614328))) (.fork (.leaf (34256)) (.leaf (1))))
def l1DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l1DataPart10) (.fork (.leaf (0)) l1DataPart10)) (.fork (.fork l1DataPart18 l1DataPart19) (.fork l1DataPart20 l1DataPart21)))
def l1DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-396952))))
def l1DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-944))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (774144))))
def l1DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-13768))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (274463766104))) (.fork (.leaf (377216)) (.leaf (-100452922134206736))))
def l1DataPart28 : Table Int := (.fork (.fork (.leaf (-1200)) (.leaf (-118392634700376))) (.fork (.leaf (-47806928)) (.leaf (1))))
def l1DataPart29 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-3719678124168))) (.fork (.leaf (-285880)) (.leaf (-6706924232708708472))))
def l1DataPart30 : Table Int := (.fork (.fork (.leaf (23752)) (.leaf (-974774941725816))) (.fork (.leaf (-8996136712)) (.leaf (1))))
def l1DataPart31 : Table Int := (.fork (.fork (.fork l1DataPart23 l1DataPart24) (.fork l1DataPart25 l1DataPart26)) (.fork (.fork l1DataPart27 l1DataPart28) (.fork l1DataPart29 l1DataPart30)))
def l1DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-13256))) (.fork (.leaf (0)) (.leaf (-5465063032))))
def l1DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7424))) (.fork (.leaf (-8)) (.leaf (1))))
def l1DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (71360))) (.fork (.leaf (0)) (.leaf (195070767552))))
def l1DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-120148264))) (.fork (.leaf (-64)) (.leaf (1))))
def l1DataPart36 : Table Int := (.fork (.fork (.fork (.leaf (0)) l1DataPart10) (.fork (.leaf (0)) l1DataPart10)) (.fork (.fork l1DataPart32 l1DataPart33) (.fork l1DataPart34 l1DataPart35)))
def l1DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (18760))))
def l1DataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (623792))))
def l1DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3163442112))) (.fork (.leaf (32016)) (.leaf (-2728032790082952))))
def l1DataPart41 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (6568454993296))) (.fork (.leaf (-248144)) (.leaf (1))))
def l1DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (580093979888))) (.fork (.leaf (654384)) (.leaf (335687528853978480))))
def l1DataPart43 : Table Int := (.fork (.fork (.leaf (1200)) (.leaf (-40768166847792))) (.fork (.leaf (666044240)) (.leaf (1))))
def l1DataPart44 : Table Int := (.fork (.fork (.fork l1DataPart37 l1DataPart12) (.fork l1DataPart38 l1DataPart39)) (.fork (.fork l1DataPart40 l1DataPart41) (.fork l1DataPart42 l1DataPart43)))
def l1DataPart45 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-536))))
def l1DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1182256))) (.fork (.leaf (16)) (.leaf (2524168714680))))
def l1DataPart47 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-17117457168))) (.fork (.leaf (21512)) (.leaf (1))))
def l1DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-329847360))) (.fork (.leaf (-408)) (.leaf (87255825139160))))
def l1DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-133996261808))) (.fork (.leaf (290560)) (.leaf (1))))
def l1DataPart50 : Table Int := (.fork (.fork (.fork (.leaf (0)) l1DataPart10) (.fork l1DataPart45 l1DataPart10)) (.fork (.fork l1DataPart46 l1DataPart47) (.fork l1DataPart48 l1DataPart49)))
def l1DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (-1243056))))
def l1DataPart52 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3456))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-128))) (.fork (.leaf (0)) (.leaf (-674321152))))
def l1DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-604056))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart55 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-6865789836688))) (.fork (.leaf (-428728)) (.leaf (-2310051332960262272))))
def l1DataPart56 : Table Int := (.fork (.fork (.leaf (12744)) (.leaf (-960153556160128))) (.fork (.leaf (-1764579192)) (.leaf (1))))
def l1DataPart57 : Table Int := (.fork (.fork (.leaf (-64)) (.leaf (204537871506416))) (.fork (.leaf (-374880104)) (.leaf (-70024205292779585984))))
def l1DataPart58 : Table Int := (.fork (.fork (.leaf (246000)) (.leaf (-384469569704259288))) (.fork (.leaf (6650846512)) (.leaf (1))))
def l1DataPart59 : Table Int := (.fork (.fork (.fork l1DataPart51 l1DataPart52) (.fork l1DataPart53 l1DataPart54)) (.fork (.fork l1DataPart55 l1DataPart56) (.fork l1DataPart57 l1DataPart58)))
def l1DataPart60 : Table Int := (.fork (.fork (.fork l1DataPart8 l1DataPart17) (.fork l1DataPart22 l1DataPart31)) (.fork (.fork l1DataPart36 l1DataPart44) (.fork l1DataPart50 l1DataPart59)))
def l1DataTree : Table Int := l1DataPart60
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*15+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (4900452762713957377403584309685581909491617204422233407317469521833379196694954844176179632194635155729008904107628123598113684014862825462339725)) (.leaf (122337362564821556445875261159169222531212519903320394720500288475029201986571144571433964799444201899865327148083836067325))) (.fork (.leaf (6204227926395515824163482250959679026081986205097838580891879352909984055486327408166294357851306785761235655322999017937775854410089925)) (.leaf (141287248274841411865423245500494235478782249360980491864201906027259038622853710964255587065072270586181960925))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (3502309076768088998156195025123294988131153044203981345652597107991860568394987082812954275888983021747581606744556146284532777896131166925)) (.leaf (-1811113933198944014004633962264293132268451081616920495526771925515720922986956084981868374283287407376430360472210755))) (.fork (.leaf (51001138908406746626888319893587360991205141501634417269371260141310670642886397413617330378392007323932485055768496077742549325)) (.leaf (-13987839771801344814311246746289003081691996645957701110171685004309791069598302142102494541649476665546545554941347535959506914066331441328323399675))))
def d1Part2 : Table Int := (.fork (.fork (.leaf (2148379115613308802018230736381228368913466551697603422760837142408320559708441404724322504250168853892594872471559896360418099085867087006725)) (.leaf (-122121063706981081531853293240657495423995716106551066890411383291959104819668710395284140391992670868279058911939596555))) (.fork (.leaf (-32193807251127170744484417079891631692798205861848303336062253771956320510962585082576640641563482660421341076833301371022641811563)) (.leaf (109236296932858086490029314038468344583129400383517051256002435301719002425003962377777731339653525064272325))))
def d1Part3 : Table Int := (.fork (.fork (.leaf (-6948113330093288691086761194413025042227531555155818703166770892852457182065156692306189213805109932470469130903292009023521355379161307)) (.leaf (-31630137742738655346550477230982828119425532766441952053851424965799732238364013661447984721639139887051057419675))) (.fork (.leaf (63546577356603878895755887188991716962713290110216555791480095501367031451539833620079812281847542222288368443186373908629325)) (.leaf (-13987839771801344814311246746289003081691996645957701110171685004309791069598302142102494541649476665546545554941347535959506914066331441328323399675))))
def d1Tree : Table Int := (.fork (.fork d1Part0 d1Part1) (.fork d1Part2 d1Part3))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l1 d1 i k=
  328330335101835144286040148748933987935938352696289638290270457962836406178561974559804035357040555433843596575211084281073616828995809305976761575*(8*coeff task 14 i k-(if i=k then (-27) else 0)))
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
theorem t1r12 : ok1 12=true := by decide
theorem t1r13 : ok1 13=true := by decide
theorem t1r14 : ok1 14=true := by decide
theorem count1 : (Finset.univ.filter fun i => sym.eigenvalues i<((-27:ℝ)/8)).card=6 := by
  have rows (i : Fin 15) : ok1 i.val=true := by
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
    · exact t1r12
    · exact t1r13
    · exact t1r14
  have raw := IntegerLDL.count (n:=15) (w:=14) task l1 d1 (-27) 8 328330335101835144286040148748933987935938352696289638290270457962836406178561974559804035357040555433843596575211084281073616828995809305976761575
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (41)) (.leaf (6449453461527))) (.fork (.leaf (1299857)) (.leaf (36629047124919765545))))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (2711)) (.leaf (32007017225941945))) (.fork (.leaf (2471691583)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.fork (.leaf (305)) (.leaf (376359538549343))) (.fork (.leaf (132745799)) (.leaf (1345202293012900550033))))
def l2DataPart3 : Table Int := (.fork (.fork (.leaf (255681)) (.leaf (1676322667490752143))) (.fork (.leaf (123379871729)) (.leaf (1))))
def l2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (456))) (.fork (.leaf (0)) (.leaf (-66697608))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (29328))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3592))) (.fork (.leaf (0)) (.leaf (1512973176))))
def l2DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-7155792))) (.fork (.leaf (8)) (.leaf (1))))
def l2DataPart8 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart2 l2DataPart3)) (.fork (.fork l2DataPart4 l2DataPart5) (.fork l2DataPart6 l2DataPart7)))
def l2DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (328))))
def l2DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (5392))))
def l2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-223745040))) (.fork (.leaf (-128)) (.leaf (127935407574384))))
def l2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-7219773704))) (.fork (.leaf (-177712)) (.leaf (1))))
def l2DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1708424496))) (.fork (.leaf (-640)) (.leaf (11848314367887624))))
def l2DataPart16 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-1838906723896))) (.fork (.leaf (11420176)) (.leaf (1))))
def l2DataPart17 : Table Int := (.fork (.fork (.fork l2DataPart9 l2DataPart10) (.fork l2DataPart11 l2DataPart12)) (.fork (.fork l2DataPart13 l2DataPart14) (.fork l2DataPart15 l2DataPart16)))
def l2DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-115448))) (.fork (.leaf (0)) (.leaf (1305655032))))
def l2DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (142303248))) (.fork (.leaf (720)) (.leaf (1))))
def l2DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1141432))) (.fork (.leaf (-16)) (.leaf (-3698290576432))))
def l2DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2257152888))) (.fork (.leaf (-4304)) (.leaf (1))))
def l2DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l2DataPart10) (.fork (.leaf (0)) l2DataPart10)) (.fork (.fork l2DataPart18 l2DataPart19) (.fork l2DataPart20 l2DataPart21)))
def l2DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-79992))))
def l2DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-528))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (-6680576))))
def l2DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1288))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-135222717752))) (.fork (.leaf (35456)) (.leaf (211984685619587280))))
def l2DataPart28 : Table Int := (.fork (.fork (.leaf (-784)) (.leaf (434763021185912))) (.fork (.leaf (56077424)) (.leaf (1))))
def l2DataPart29 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-3473706336120))) (.fork (.leaf (-1970056)) (.leaf (23906445542775224568))))
def l2DataPart30 : Table Int := (.fork (.fork (.leaf (-4616)) (.leaf (87366647843704))) (.fork (.leaf (-3521415608)) (.leaf (1))))
def l2DataPart31 : Table Int := (.fork (.fork (.fork l2DataPart23 l2DataPart24) (.fork l2DataPart25 l2DataPart26)) (.fork (.fork l2DataPart27 l2DataPart28) (.fork l2DataPart29 l2DataPart30)))
def l2DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (776))) (.fork (.leaf (0)) (.leaf (3050901048))))
def l2DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5851392))) (.fork (.leaf (-8)) (.leaf (1))))
def l2DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (41792))) (.fork (.leaf (0)) (.leaf (-44915419200))))
def l2DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-161957768))) (.fork (.leaf (-64)) (.leaf (1))))
def l2DataPart36 : Table Int := (.fork (.fork (.fork (.leaf (0)) l2DataPart10) (.fork (.leaf (0)) l2DataPart10)) (.fork (.fork l2DataPart32 l2DataPart33) (.fork l2DataPart34 l2DataPart35)))
def l2DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2952))))
def l2DataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (103792))))
def l2DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2671036224))) (.fork (.leaf (-3728)) (.leaf (1677325989308040))))
def l2DataPart41 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (6383834369392))) (.fork (.leaf (4780880)) (.leaf (1))))
def l2DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-20117521456))) (.fork (.leaf (59888)) (.leaf (-634347090456319152))))
def l2DataPart43 : Table Int := (.fork (.fork (.leaf (784)) (.leaf (166406757382768))) (.fork (.leaf (243986960)) (.leaf (1))))
def l2DataPart44 : Table Int := (.fork (.fork (.fork l2DataPart37 l2DataPart12) (.fork l2DataPart38 l2DataPart39)) (.fork (.fork l2DataPart40 l2DataPart41) (.fork l2DataPart42 l2DataPart43)))
def l2DataPart45 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-328))))
def l2DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-9386192))) (.fork (.leaf (16)) (.leaf (-1248022356024))))
def l2DataPart47 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-6320387184))) (.fork (.leaf (-4040)) (.leaf (1))))
def l2DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3650112))) (.fork (.leaf (-200)) (.leaf (-327708574001144))))
def l2DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-55724418704))) (.fork (.leaf (15616)) (.leaf (1))))
def l2DataPart50 : Table Int := (.fork (.fork (.fork (.leaf (0)) l2DataPart10) (.fork l2DataPart45 l2DataPart10)) (.fork (.fork l2DataPart46 l2DataPart47) (.fork l2DataPart48 l2DataPart49)))
def l2DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (-1865808))))
def l2DataPart52 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-128))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-128))) (.fork (.leaf (0)) (.leaf (-113988864))))
def l2DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-59256))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart55 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1996906204816))) (.fork (.leaf (5474936)) (.leaf (9033541918282620288))))
def l2DataPart56 : Table Int := (.fork (.fork (.leaf (-264)) (.leaf (-37349380849922176))) (.fork (.leaf (1477521720)) (.leaf (1))))
def l2DataPart57 : Table Int := (.fork (.fork (.leaf (-64)) (.leaf (-382789838689200))) (.fork (.leaf (-65771848)) (.leaf (-168339964264871259712))))
def l2DataPart58 : Table Int := (.fork (.fork (.leaf (-110800)) (.leaf (101048367642738488))) (.fork (.leaf (76271556112)) (.leaf (1))))
def l2DataPart59 : Table Int := (.fork (.fork (.fork l2DataPart51 l2DataPart52) (.fork l2DataPart53 l2DataPart54)) (.fork (.fork l2DataPart55 l2DataPart56) (.fork l2DataPart57 l2DataPart58)))
def l2DataPart60 : Table Int := (.fork (.fork (.fork l2DataPart8 l2DataPart17) (.fork l2DataPart22 l2DataPart31)) (.fork (.fork l2DataPart36 l2DataPart44) (.fork l2DataPart50 l2DataPart59)))
def l2DataTree : Table Int := l2DataPart60
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*15+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (8135374054079965717878228950345368419493297770412685706313626062342043676156797774676745299523844634148103005497423928577082785870552055146551295)) (.leaf (-419173824467363647224982625247339926873547311300097017639702112194168508207251429637441100981409088501626394895158502896465))) (.fork (.leaf (1003615475144856188421835701779385661397426208677628112077832639406121926104540846668675184060967385094817876867369443454492344315034535)) (.leaf (-5432229930885844142191790128134442506031120065596526843665174266670974878460111285372135790696158915736462737))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (-403396407129761075923840802757629941403541381000199689133957790127681142065330328487759712743440663719844740886121969476704372859440451180689)) (.leaf (-27689381296881858886705007429969962821336248890691207181426030062780800585507293923846382080221411401113029124591697))) (.fork (.leaf (1016591135080838580019028193765260234348512841739037607921226559548425312456472520480080696162939612970436960814432008821407203535)) (.leaf (-18483568938383078366714080560575271835347822328588468294870560448579701470238217471959148366656274702040548483543618874246227758564628174766702616705))))
def d2Part2 : Table Int := (.fork (.fork (.leaf (26673357554360543337305668689656945637682943509549789201028282171613257954612451720251623932865064374256075427860406323203550117608367393923119)) (.leaf (137415442941290561552657082261189239570992423839597526480983917433344625717539616096481090614978854584791058213788332895))) (.fork (.leaf (-1933058599470345386311497315758030921127344530585895477748206005946724236360467484301281276222475424540012219711193170579266746413665)) (.leaf (6769368603862715707153710920116478492287175969246975037081762715083026367819108746574350535977081304016527))))
def d2Part3 : Table Int := (.fork (.fork (.leaf (-481208631750412146998687602289873444362624212221717316444542715293442799151777997538990822105472844812687082615709421859249743712396844545)) (.leaf (-6216680696211343222827167842334194435056866304446411654977159438438945314305207677060108431447853381070161530497))) (.fork (.leaf (-1093761896422070536959484350096558271090505533219681863967939064182108113122458062761309321223323032496191595570073132687822585)) (.leaf (-18483568938383078366714080560575271835347822328588468294870560448579701470238217471959148366656274702040548483543618874246227758564628174766702616705))))
def d2Tree : Table Int := (.fork (.fork d2Part0 d2Part1) (.fork d2Part2 d2Part3))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l2 d2 i k=
  333550336217278594433007386964160105199225208586920113958858668556023790722428708761746557280477630000072223225394381071660394220692634261008603095*(8*coeff task 14 i k-(if i=k then (-1) else 0)))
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
theorem t2r12 : ok2 12=true := by decide
theorem t2r13 : ok2 13=true := by decide
theorem t2r14 : ok2 14=true := by decide
theorem count2 : (Finset.univ.filter fun i => sym.eigenvalues i<((-1:ℝ)/8)).card=9 := by
  have rows (i : Fin 15) : ok2 i.val=true := by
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
    · exact t2r12
    · exact t2r13
    · exact t2r14
  have raw := IntegerLDL.count (n:=15) (w:=14) task l2 d2 (-1) 8 333550336217278594433007386964160105199225208586920113958858668556023790722428708761746557280477630000072223225394381071660394220692634261008603095
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (37)) (.leaf (8007706326011))) (.fork (.leaf (904007)) (.leaf (74061753801178516949))))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (1651)) (.leaf (31116401435631741))) (.fork (.leaf (511961909)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.fork (.leaf (121)) (.leaf (146414768828215))) (.fork (.leaf (21365809)) (.leaf (2144520965838070852809))))
def l3DataPart3 : Table Int := (.fork (.fork (.leaf (269585)) (.leaf (2511921134281006559))) (.fork (.leaf (20507652689)) (.leaf (1))))
def l3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (424))) (.fork (.leaf (0)) (.leaf (-7376408))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (83152))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1608))) (.fork (.leaf (0)) (.leaf (-1056865976))))
def l3DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1398288))) (.fork (.leaf (8)) (.leaf (1))))
def l3DataPart8 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart2 l3DataPart3)) (.fork (.fork l3DataPart4 l3DataPart5) (.fork l3DataPart6 l3DataPart7)))
def l3DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (296))))
def l3DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2448))))
def l3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (94776528))) (.fork (.leaf (-128)) (.leaf (67542371603376))))
def l3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (103267189592))) (.fork (.leaf (-193008)) (.leaf (1))))
def l3DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-222078640))) (.fork (.leaf (-128)) (.leaf (20037817926117960))))
def l3DataPart16 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-3678877523512))) (.fork (.leaf (-2127824)) (.leaf (1))))
def l3DataPart17 : Table Int := (.fork (.fork (.fork l3DataPart9 l3DataPart10) (.fork l3DataPart11 l3DataPart12)) (.fork (.fork l3DataPart13 l3DataPart14) (.fork l3DataPart15 l3DataPart16)))
def l3DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-136152))) (.fork (.leaf (0)) (.leaf (-27285372072))))
def l3DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-85545168))) (.fork (.leaf (656)) (.leaf (1))))
def l3DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-66600))) (.fork (.leaf (-16)) (.leaf (-5935321098032))))
def l3DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-568559288))) (.fork (.leaf (-1616)) (.leaf (1))))
def l3DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l3DataPart10) (.fork (.leaf (0)) l3DataPart10)) (.fork (.fork l3DataPart18 l3DataPart19) (.fork l3DataPart20 l3DataPart21)))
def l3DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-83288))))
def l3DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-464))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (946176))))
def l3DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (328))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-36295249816))) (.fork (.leaf (52864)) (.leaf (119630273918582544))))
def l3DataPart28 : Table Int := (.fork (.fork (.leaf (-720)) (.leaf (613036193208984))) (.fork (.leaf (-171424688)) (.leaf (1))))
def l3DataPart29 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-4636957980792))) (.fork (.leaf (433768)) (.leaf (28677143418243224952))))
def l3DataPart30 : Table Int := (.fork (.fork (.leaf (-2632)) (.leaf (-3244221992880072))) (.fork (.leaf (1061718008)) (.leaf (1))))
def l3DataPart31 : Table Int := (.fork (.fork (.fork l3DataPart23 l3DataPart24) (.fork l3DataPart25 l3DataPart26)) (.fork (.fork l3DataPart27 l3DataPart28) (.fork l3DataPart29 l3DataPart30)))
def l3DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-184))) (.fork (.leaf (0)) (.leaf (402318728))))
def l3DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1755392))) (.fork (.leaf (-8)) (.leaf (1))))
def l3DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (36160))) (.fork (.leaf (0)) (.leaf (-63495693888))))
def l3DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (80138216))) (.fork (.leaf (-64)) (.leaf (1))))
def l3DataPart36 : Table Int := (.fork (.fork (.fork (.leaf (0)) l3DataPart10) (.fork (.leaf (0)) l3DataPart10)) (.fork (.fork l3DataPart32 l3DataPart33) (.fork l3DataPart34 l3DataPart35)))
def l3DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1480))))
def l3DataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (90928))))
def l3DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-718550592))) (.fork (.leaf (-1296)) (.leaf (-129598294824504))))
def l3DataPart41 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (11430555058544))) (.fork (.leaf (-395536)) (.leaf (1))))
def l3DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-43529892592))) (.fork (.leaf (60336)) (.leaf (-1100567992815815280))))
def l3DataPart43 : Table Int := (.fork (.fork (.leaf (720)) (.leaf (122022838915248))) (.fork (.leaf (-154010320)) (.leaf (1))))
def l3DataPart44 : Table Int := (.fork (.fork (.fork l3DataPart37 l3DataPart12) (.fork l3DataPart38 l3DataPart39)) (.fork (.fork l3DataPart40 l3DataPart41) (.fork l3DataPart42 l3DataPart43)))
def l3DataPart45 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-296))))
def l3DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2125456))) (.fork (.leaf (16)) (.leaf (-3137954965560))))
def l3DataPart47 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-126808848))) (.fork (.leaf (-2312)) (.leaf (1))))
def l3DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (69743040))) (.fork (.leaf (-168)) (.leaf (-389651817869080))))
def l3DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-41744585168))) (.fork (.leaf (32000)) (.leaf (1))))
def l3DataPart50 : Table Int := (.fork (.fork (.fork (.leaf (0)) l3DataPart10) (.fork l3DataPart45 l3DataPart10)) (.fork (.fork l3DataPart46 l3DataPart47) (.fork l3DataPart48 l3DataPart49)))
def l3DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (753168))))
def l3DataPart52 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (384))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-128))) (.fork (.leaf (0)) (.leaf (143783168))))
def l3DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-60504))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart55 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-1879753719152))) (.fork (.leaf (-940952)) (.leaf (20343622112056284032))))
def l3DataPart56 : Table Int := (.fork (.fork (.leaf (696)) (.leaf (-41173749094911616))) (.fork (.leaf (1689800328)) (.leaf (1))))
def l3DataPart57 : Table Int := (.fork (.fork (.leaf (-64)) (.leaf (-448056752775664))) (.fork (.leaf (-44018264)) (.leaf (-99406932424820040256))))
def l3DataPart58 : Table Int := (.fork (.fork (.leaf (-161040)) (.leaf (131430961927442712))) (.fork (.leaf (81177220432)) (.leaf (1))))
def l3DataPart59 : Table Int := (.fork (.fork (.fork l3DataPart51 l3DataPart52) (.fork l3DataPart53 l3DataPart54)) (.fork (.fork l3DataPart55 l3DataPart56) (.fork l3DataPart57 l3DataPart58)))
def l3DataPart60 : Table Int := (.fork (.fork (.fork l3DataPart8 l3DataPart17) (.fork l3DataPart22 l3DataPart31)) (.fork (.fork l3DataPart36 l3DataPart44) (.fork l3DataPart50 l3DataPart59)))
def l3DataTree : Table Int := l3DataPart60
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*15+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (116453603701567016641043739495339264585367838874322913026028503472046226359349398957204006365841173572561555860930485123717049257847306814579695)) (.leaf (-26237990187720924242099509300254721761093700625423956212613928623359431321139447904454385282382561574871981382952708895585))) (.fork (.leaf (-88400993036157773930294928967060255568662763718979231773574498515336322733195165956289751541544812238511293418722770311994674373769985)) (.leaf (-23160859103446193660861626977975357314957394292291421528967201501798842800393318667030583930939708468644865))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (-21568612746384508340643128188413497402819278265363580209154755337189634007418132568874102024498668085882222979583763156702077992002594731665)) (.leaf (-945758829914711024937771702619999425185268250142419868511056075459698733164977151496474841320970905364175337132561))) (.fork (.leaf (393910597631525936333346421529078309663132581436945185881673685746527252039625998215703844745795980381470571368591503591317068015)) (.leaf (-321734827806226863997591916191313950251397347652540065370416413297897282286898593483937202549804763830210276316359022402317046861427083821998460185))))
def d3Part2 : Table Int := (.fork (.fork (.leaf (962426476872454682983832557812721194920395362597710025008500028694596912060738834357057903849927054318690544305210620857165696345845510864295)) (.leaf (3675036298137974983184171273003491302450129184736356886159246385455535911626206629062586542670508823056537568335304791))) (.fork (.leaf (-44616296453183857414429864884751031889273092644759702190877174240876051197552910473600831439291361646674023972200403054354898129161)) (.leaf (27128786520077361031611016224068839060662151183379898596941288969917864971307974857892191471471365088615))))
def d3Part3 : Table Int := (.fork (.fork (.leaf (-9680813629513977072974455221165989152738960513785979209925349688595232356761667158164461468421235745281632807944193267284720726421403129)) (.leaf (-55126356699427592783176012196111915990387056913399722945668498438530571398978512979364104585471326469843772985))) (.fork (.leaf (410394047515022041352869332924939662766947548662901796669750328537286829237344390512418685686096878963886151416292627694739215)) (.leaf (-321734827806226863997591916191313950251397347652540065370416413297897282286898593483937202549804763830210276316359022402317046861427083821998460185))))
def d3Tree : Table Int := (.fork (.fork d3Part0 d3Part1) (.fork d3Part2 d3Part3))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l3 d3 i k=
  4308783336957979615718618361327552789658610038349947781963054628465710375295927761416548235536123422184777566854427949577530822540350352139448715*(8*coeff task 14 i k-(if i=k then (3) else 0)))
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
theorem t3r12 : ok3 12=true := by decide
theorem t3r13 : ok3 13=true := by decide
theorem t3r14 : ok3 14=true := by decide
theorem count3 : (Finset.univ.filter fun i => sym.eigenvalues i<((3:ℝ)/8)).card=9 := by
  have rows (i : Fin 15) : ok3 i.val=true := by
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
    · exact t3r12
    · exact t3r13
    · exact t3r14
  have raw := IntegerLDL.count (n:=15) (w:=14) task l3 d3 (3) 8 4308783336957979615718618361327552789658610038349947781963054628465710375295927761416548235536123422184777566854427949577530822540350352139448715
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (7)) (.leaf (10430643334877))) (.fork (.leaf (1764451)) (.leaf (942674892492415871879))))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (11399)) (.leaf (149134234429940649))) (.fork (.leaf (20134972321)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.fork (.leaf (239)) (.leaf (3375263387286305))) (.fork (.leaf (515822711)) (.leaf (22575261163175588245071))))
def l4DataPart3 : Table Int := (.fork (.fork (.leaf (856255)) (.leaf (12509875078527216239))) (.fork (.leaf (1598274469649)) (.leaf (1))))
def l4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-184))) (.fork (.leaf (0)) (.leaf (37019528))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-568432))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5112))) (.fork (.leaf (0)) (.leaf (18268760696))))
def l4DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6375024))) (.fork (.leaf (8)) (.leaf (1))))
def l4DataPart8 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart2 l4DataPart3)) (.fork (.fork l4DataPart4 l4DataPart5) (.fork l4DataPart6 l4DataPart7)))
def l4DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-56))))
def l4DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3312))))
def l4DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (53582352))) (.fork (.leaf (128)) (.leaf (-2930507162364816))))
def l4DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-66635183608))) (.fork (.leaf (-100272)) (.leaf (1))))
def l4DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-14391932240))) (.fork (.leaf (-3712)) (.leaf (-85829288992782600))))
def l4DataPart16 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-5516883195544))) (.fork (.leaf (-5173552)) (.leaf (1))))
def l4DataPart17 : Table Int := (.fork (.fork (.fork l4DataPart9 l4DataPart10) (.fork l4DataPart11 l4DataPart12)) (.fork (.fork l4DataPart13 l4DataPart14) (.fork l4DataPart15 l4DataPart16)))
def l4DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-206328))) (.fork (.leaf (0)) (.leaf (-822882275832))))
def l4DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (395728368))) (.fork (.leaf (-176)) (.leaf (1))))
def l4DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3750360))) (.fork (.leaf (-16)) (.leaf (-752527278704))))
def l4DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (48945648248))) (.fork (.leaf (-2224)) (.leaf (1))))
def l4DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l4DataPart10) (.fork (.leaf (0)) l4DataPart10)) (.fork (.fork l4DataPart18 l4DataPart19) (.fork l4DataPart20 l4DataPart21)))
def l4DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1928))))
def l4DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (1978368))))
def l4DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1288))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1131126590536))) (.fork (.leaf (208256)) (.leaf (-10631358662995261776))))
def l4DataPart27 : Table Int := (.fork (.fork (.leaf (240)) (.leaf (3169939211963256))) (.fork (.leaf (-482960752)) (.leaf (1))))
def l4DataPart28 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (3508423773096))) (.fork (.leaf (5231384)) (.leaf (471076768654134429432))))
def l4DataPart29 : Table Int := (.fork (.fork (.leaf (-4088)) (.leaf (17644554316273032))) (.fork (.leaf (-42219497528)) (.leaf (1))))
def l4DataPart30 : Table Int := (.fork (.fork (.fork l4DataPart23 l4DataPart12) (.fork l4DataPart24 l4DataPart25)) (.fork (.fork l4DataPart26 l4DataPart27) (.fork l4DataPart28 l4DataPart29)))
def l4DataPart31 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-776))) (.fork (.leaf (0)) (.leaf (15479209912))))
def l4DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6404864))) (.fork (.leaf (-8)) (.leaf (1))))
def l4DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (201920))) (.fork (.leaf (0)) (.leaf (-451573105728))))
def l4DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (212314504))) (.fork (.leaf (64)) (.leaf (1))))
def l4DataPart35 : Table Int := (.fork (.fork (.fork (.leaf (0)) l4DataPart10) (.fork (.leaf (0)) l4DataPart10)) (.fork (.fork l4DataPart31 l4DataPart32) (.fork l4DataPart33 l4DataPart34)))
def l4DataPart36 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1400))))
def l4DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (87152))))
def l4DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-128))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (30809595072))) (.fork (.leaf (-624)) (.leaf (-48383164449816456))))
def l4DataPart40 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (-8042869626832))) (.fork (.leaf (-4285808)) (.leaf (1))))
def l4DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-374532373072))) (.fork (.leaf (-112656)) (.leaf (-5632961852047826640))))
def l4DataPart42 : Table Int := (.fork (.fork (.leaf (-240)) (.leaf (51823271264112))) (.fork (.leaf (-143202320)) (.leaf (1))))
def l4DataPart43 : Table Int := (.fork (.fork (.fork l4DataPart36 l4DataPart12) (.fork l4DataPart37 l4DataPart38)) (.fork (.fork l4DataPart39 l4DataPart40) (.fork l4DataPart41 l4DataPart42)))
def l4DataPart44 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (56))))
def l4DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4871408))) (.fork (.leaf (16)) (.leaf (-890463536280))))
def l4DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (39090038928))) (.fork (.leaf (-2488)) (.leaf (1))))
def l4DataPart47 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-65442240))) (.fork (.leaf (-72)) (.leaf (3065969813856520))))
def l4DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1200038358128))) (.fork (.leaf (106240)) (.leaf (1))))
def l4DataPart49 : Table Int := (.fork (.fork (.fork (.leaf (0)) l4DataPart10) (.fork l4DataPart44 l4DataPart10)) (.fork (.fork l4DataPart45 l4DataPart46) (.fork l4DataPart47 l4DataPart48)))
def l4DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (999024))))
def l4DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4224))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart52 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (97030912))))
def l4DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-297336))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart54 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (651524798416))) (.fork (.leaf (-2502376)) (.leaf (129941341918661988992))))
def l4DataPart55 : Table Int := (.fork (.fork (.leaf (264)) (.leaf (114534109505316736))) (.fork (.leaf (-40135416648)) (.leaf (1))))
def l4DataPart56 : Table Int := (.fork (.fork (.leaf (64)) (.leaf (382951817953744))) (.fork (.leaf (51297224)) (.leaf (46829298727972696453696))))
def l4DataPart57 : Table Int := (.fork (.fork (.leaf (162480)) (.leaf (417677538584855112))) (.fork (.leaf (1111916960752)) (.leaf (1))))
def l4DataPart58 : Table Int := (.fork (.fork (.fork l4DataPart50 l4DataPart51) (.fork l4DataPart52 l4DataPart53)) (.fork (.fork l4DataPart54 l4DataPart55) (.fork l4DataPart56 l4DataPart57)))
def l4DataPart59 : Table Int := (.fork (.fork (.fork l4DataPart8 l4DataPart17) (.fork l4DataPart22 l4DataPart30)) (.fork (.fork l4DataPart35 l4DataPart43) (.fork l4DataPart49 l4DataPart58)))
def l4DataTree : Table Int := l4DataPart59
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*15+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (489766903612841764737537736647873029525679569242182991759002569374254428749764012548325050739426814845550326010813676365221613157464073994957619204834379715)) (.leaf (-2673427239028213208180981309831622952857734051555372678942635817657195888449872636862377183263832892527009560626525617144495961428405))) (.fork (.leaf (-11346051633223809723634840183986804178102016458283609400078206855748782564237989703943616157353467557345482644326322830316007412665790277301267005)) (.leaf (-290718427576453764846606224129293403179611955944673225233283288399785505600683397624177950644549488195718374937674605))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-1258411908440141505902765513283706236684403052567292272321112358318072018079963737492305665503208900699596082191638969489194454076478307377290797524205)) (.leaf (-6810867890057272624575338159118965982175003396549397538142805241291523750386223760768909699024720639489254758656938981540909))) (.fork (.leaf (330092743638194182507953748493965288969932359109554321004680289543268938926453726819586961068786521470932650688767145547064878992911186355)) (.leaf (217279465877591643243524525212431579699404113995518860318428698006621525152736138902988083423048864691389694386518705682180372489676119011119827224723475953155))))
def d4Part2 : Table Int := (.fork (.fork (.leaf (-2049233906329881860826517726560138198852215770887794944598337110352528990584786663382113183010154037010670820128927516172475368859682317970533971568344685)) (.leaf (-7490750946159413847614178482894613219750750837632906675516123512090208198397972817952054860030676735128447159629311517573320541))) (.fork (.leaf (-753368413916622077147041327673501449339693156898446991168945642741905081766870856056606709029893285432704124702073116363597486279129439408541)) (.leaf (-161098965177850212225708756324846191109981134566596682127687926228311193455145297795362623151564508225909517674445))))
def d4Part3 : Table Int := (.fork (.fork (.leaf (-351251024656432744814057678699459612577529275231774241417271553028033952877485484184805991270435708132744875818303792337466612778060642522580890749)) (.leaf (1837626105828441657110710259380611856419289057111738203330611624213724560794521203382960060298769483369628429006535437955))) (.fork (.leaf (-106533225136402565692336174379848124398618216448411923789154322092417019545820039811256941451679514992775738537048752640291311261295845)) (.leaf (217279465877591643243524525212431579699404113995518860318428698006621525152736138902988083423048864691389694386518705682180372489676119011119827224723475953155))))
def d4Tree : Table Int := (.fork (.fork d4Part0 d4Part1) (.fork d4Part2 d4Part3))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l4 d4 i k=
  3428368325289892353162764156535111206679756984695280942313017985619781001248348087838275355175987703918852282075695734556551292102248517964703334433840658005*(8*coeff task 14 i k-(if i=k then (33) else 0)))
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
theorem t4r12 : ok4 12=true := by decide
theorem t4r13 : ok4 13=true := by decide
theorem t4r14 : ok4 14=true := by decide
theorem count4 : (Finset.univ.filter fun i => sym.eigenvalues i<((33:ℝ)/8)).card=11 := by
  have rows (i : Fin 15) : ok4 i.val=true := by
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
    · exact t4r12
    · exact t4r13
    · exact t4r14
  have raw := IntegerLDL.count (n:=15) (w:=14) task l4 d4 (33) 8 3428368325289892353162764156535111206679756984695280942313017985619781001248348087838275355175987703918852282075695734556551292102248517964703334433840658005
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (59)) (.leaf (485135959803886427))) (.fork (.leaf (5363429443)) (.leaf (38420208647211727935628555))))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (561811)) (.leaf (805933231290353407365))) (.fork (.leaf (50179628274283)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.fork (.leaf (5305)) (.leaf (44512336941392258057))) (.fork (.leaf (607528854001)) (.leaf (1444102975517324167459780233))))
def l5DataPart3 : Table Int := (.fork (.fork (.leaf (73928081)) (.leaf (491934744154925568548257))) (.fork (.leaf (5168955289787729)) (.leaf (1))))
def l5DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-344))) (.fork (.leaf (0)) (.leaf (-66886208792))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-7994672))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (30792))) (.fork (.leaf (0)) (.leaf (-6987858986824))))
def l5DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (966733392))) (.fork (.leaf (-8)) (.leaf (1))))
def l5DataPart8 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart2 l5DataPart3)) (.fork (.fork l5DataPart4 l5DataPart5) (.fork l5DataPart6 l5DataPart7)))
def l5DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-472))))
def l5DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (85392))))
def l5DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-64674861360))) (.fork (.leaf (-128)) (.leaf (-10902194842477873584))))
def l5DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (560229574340696))) (.fork (.leaf (-6857712)) (.leaf (1))))
def l5DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-6693382151504))) (.fork (.leaf (12160)) (.leaf (-68593945905399789432))))
def l5DataPart16 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (101083853121180104))) (.fork (.leaf (-1061871376)) (.leaf (1))))
def l5DataPart17 : Table Int := (.fork (.fork (.fork l5DataPart9 l5DataPart10) (.fork l5DataPart11 l5DataPart12)) (.fork (.fork l5DataPart13 l5DataPart14) (.fork l5DataPart15 l5DataPart16)))
def l5DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1017048))) (.fork (.leaf (0)) (.leaf (379206052819032))))
def l5DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (109473410352))) (.fork (.leaf (-880)) (.leaf (1))))
def l5DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-228487368))) (.fork (.leaf (16)) (.leaf (107684696307241168))))
def l5DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-7810650423112))) (.fork (.leaf (-90704)) (.leaf (1))))
def l5DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l5DataPart10) (.fork (.leaf (0)) l5DataPart10)) (.fork (.fork l5DataPart18 l5DataPart19) (.fork l5DataPart20 l5DataPart21)))
def l5DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-4232792))))
def l5DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1072))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (-42061824))))
def l5DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (54088))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-466597535820952))) (.fork (.leaf (-3215744)) (.leaf (116377158906372259668720))))
def l5DataPart28 : Table Int := (.fork (.fork (.leaf (816)) (.leaf (-2048873607020565912))) (.fork (.leaf (-68887919024)) (.leaf (1))))
def l5DataPart29 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (26736376745164680))) (.fork (.leaf (162229256)) (.leaf (2586180479828508863223432))))
def l5DataPart30 : Table Int := (.fork (.fork (.leaf (-31816)) (.leaf (107828528236390555128))) (.fork (.leaf (7237978371592)) (.leaf (1))))
def l5DataPart31 : Table Int := (.fork (.fork (.fork l5DataPart23 l5DataPart24) (.fork l5DataPart25 l5DataPart26)) (.fork (.fork l5DataPart27 l5DataPart28) (.fork l5DataPart29 l5DataPart30)))
def l5DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (53576))) (.fork (.leaf (0)) (.leaf (-4000486249352))))
def l5DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (70923008))) (.fork (.leaf (8)) (.leaf (1))))
def l5DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1942208))) (.fork (.leaf (0)) (.leaf (166581450648000))))
def l5DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-22197284632))) (.fork (.leaf (-64)) (.leaf (1))))
def l5DataPart36 : Table Int := (.fork (.fork (.fork (.leaf (0)) l5DataPart10) (.fork (.leaf (0)) l5DataPart10)) (.fork (.fork l5DataPart32 l5DataPart33) (.fork l5DataPart34 l5DataPart35)))
def l5DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-42952))))
def l5DataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (9151792))))
def l5DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2588694192576))) (.fork (.leaf (-96528)) (.leaf (-25412160751249353720))))
def l5DataPart41 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-80516926266801808))) (.fork (.leaf (-1392364880)) (.leaf (1))))
def l5DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-808269028719856))) (.fork (.leaf (10669488)) (.leaf (117542654377712342666352))))
def l5DataPart43 : Table Int := (.fork (.fork (.leaf (-816)) (.leaf (-13381197307001800368))) (.fork (.leaf (70103989040)) (.leaf (1))))
def l5DataPart44 : Table Int := (.fork (.fork (.fork l5DataPart37 l5DataPart12) (.fork l5DataPart38 l5DataPart39)) (.fork (.fork l5DataPart40 l5DataPart41) (.fork l5DataPart42 l5DataPart43)))
def l5DataPart45 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (472))))
def l5DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (860330192))) (.fork (.leaf (-16)) (.leaf (68095669042399176))))
def l5DataPart47 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7314474848016))) (.fork (.leaf (-37640)) (.leaf (1))))
def l5DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16285019712))) (.fork (.leaf (600)) (.leaf (1183602132478405144))))
def l5DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (829922529077296))) (.fork (.leaf (-2032384)) (.leaf (1))))
def l5DataPart50 : Table Int := (.fork (.fork (.fork (.leaf (0)) l5DataPart10) (.fork l5DataPart45 l5DataPart10)) (.fork (.fork l5DataPart46 l5DataPart47) (.fork l5DataPart48 l5DataPart49)))
def l5DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (1150678608))))
def l5DataPart52 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (12672))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-128))) (.fork (.leaf (0)) (.leaf (20170667264))))
def l5DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1703256))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart55 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (115643468590531216))) (.fork (.leaf (881773064)) (.leaf (-5324103394840437621154688))))
def l5DataPart56 : Table Int := (.fork (.fork (.leaf (-53064)) (.leaf (62514185340581776768))) (.fork (.leaf (-3819857337480)) (.leaf (1))))
def l5DataPart57 : Table Int := (.fork (.fork (.leaf (-64)) (.leaf (8011724305032943600))) (.fork (.leaf (-13711608152)) (.leaf (-177370531411702432789774912))))
def l5DataPart58 : Table Int := (.fork (.fork (.leaf (12303600)) (.leaf (-67812079708108369611288))) (.fork (.leaf (-899022941095088)) (.leaf (1))))
def l5DataPart59 : Table Int := (.fork (.fork (.fork l5DataPart51 l5DataPart52) (.fork l5DataPart53 l5DataPart54)) (.fork (.fork l5DataPart55 l5DataPart56) (.fork l5DataPart57 l5DataPart58)))
def l5DataPart60 : Table Int := (.fork (.fork (.fork l5DataPart8 l5DataPart17) (.fork l5DataPart22 l5DataPart31)) (.fork (.fork l5DataPart36 l5DataPart44) (.fork l5DataPart50 l5DataPart59)))
def l5DataTree : Table Int := l5DataPart60
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*15+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-175327633087823615469114211364924683949700411120711267759113776636193269126339682076501148460518106860984672677018854781345337232416218874769150671244794936245942230134683279458363520014283445115835)) (.leaf (-4125115745476703280109186081494704580739352064859568355802837534143384188974709743472695907092534776464214877807144443086414289167915208971855141594874023437889318955))) (.fork (.leaf (-26088576130326291935810362739444835808641805985823480246845723516884887071493628200074917159771332563165031536724538951452398602452334268775943843009943169949018831381938436626197955)) (.leaf (-547312246243021088114013056715884220171037360915164001689233488924485971532173427572857685283548669464283521270196013185213402539017610374075124630539))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-3470777353581451389445298986832810427362646290383337480989310208414581931688341724184735733605974913720509083881291264663173835414373050898399722142493136223826890796928097598270571869811643)) (.leaf (-2018463787248820124509279416710302946067440126745980057697016417737044758953162704383242103710647585930421770879682510969120992260582048849884704101313888366411))) (.fork (.leaf (-339318886059739494723102211523912861909060080853139166503097948092518342799735424005183769312482540196541401808901703448220479719929395049954501646497662477528776764044048955)) (.leaf (-1246290360463659242479503222164534349699675883577131692853281742096142693187192795539920874253772259293269637546814759995378277954149889880351108284713753154967594860273268665007628688388430547183738835))))
def d5Part2 : Table Int := (.fork (.fork (.leaf (-33049506708355064178909370662568272186559926695704291754781107754230587959724728006880518088693328343258185236007324181214955180474310815225099089772817141610922192296830024403084546656792355347)) (.leaf (-479025374058500951186685934376658232306022525226390156079591052602215475133903180511254999739087915136790692417026316972303432048516558317377446880945077246741635))) (.fork (.leaf (-3174628425688327946041138927197388023591344592964224469242651671965901635060888539993463081369747669838628471372468445456346215090101087192236710110723606492733111290935580104355)) (.leaf (-186442320522168499408563171617155119505017003289034442218934069844986399303504553926011402683984455633662672548708762324594861717163258610600370131))))
def d5Part3 : Table Int := (.fork (.fork (.leaf (-249059269653565059006567627869957280740979041110016170129565390120695235516889080981285353082270550446011180649883907564679478111615652988693302156266251354034222201408197755854441612915)) (.leaf (-3727329453859877189805430548368395311091005399805323389182880726155639927084636687312941634636460533677093385504826152350019014432518674837914778305465139))) (.fork (.leaf (-39881562604352712214950040312941290078418108465782440635336880129409253916209587436752784562894723672851974123667082772456922028091167743715771393451941235451814708954395)) (.leaf (-1246290360463659242479503222164534349699675883577131692853281742096142693187192795539920874253772259293269637546814759995378277954149889880351108284713753154967594860273268665007628688388430547183738835))))
def d5Tree : Table Int := (.fork (.fork d5Part0 d5Part1) (.fork d5Part2 d5Part3))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l5 d5 i k=
  10344330352181593312677738470530556353032324256121964797787712821535402878454041242513567759170568304798095687944112432099374896712556913611379889603442901238510591577946313488043447680842723261834265*(8*coeff task 14 i k-(if i=k then (99) else 0)))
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
theorem t5r12 : ok5 12=true := by decide
theorem t5r13 : ok5 13=true := by decide
theorem t5r14 : ok5 14=true := by decide
theorem count5 : (Finset.univ.filter fun i => sym.eigenvalues i<((99:ℝ)/8)).card=15 := by
  have rows (i : Fin 15) : ok5 i.val=true := by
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
    · exact t5r12
    · exact t5r13
    · exact t5r14
  have raw := IntegerLDL.count (n:=15) (w:=14) task l5 d5 (99) 8 10344330352181593312677738470530556353032324256121964797787712821535402878454041242513567759170568304798095687944112432099374896712556913611379889603442901238510591577946313488043447680842723261834265
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts21
