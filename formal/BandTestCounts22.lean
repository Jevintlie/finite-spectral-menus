import IntegerLDL

namespace SpectralMenus.BandTestCounts22
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (4)) (.leaf (-1))) (.fork (.leaf (-1)) (.leaf (-2))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (2)) (.leaf (-1))) (.leaf (0)))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (0))) (.leaf (1)))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart4 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.leaf (0)))
def taskDataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (-5)) (.leaf (0))))
def taskDataPart7 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork (.leaf (0)) taskDataPart6)))
def taskDataPart8 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.leaf (0)))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1)) (.leaf (-2))))
def taskDataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1)) (.leaf (-1))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (-3)) (.leaf (1))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart14 : Table Int := (.fork (.fork (.fork taskDataPart4 (.leaf (0))) (.fork taskDataPart8 taskDataPart9)) (.fork (.fork taskDataPart10 taskDataPart11) (.fork taskDataPart12 taskDataPart13)))
def taskDataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3))))
def taskDataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.leaf (0)))
def taskDataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (2)) (.leaf (-2))))
def taskDataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.fork taskDataPart15 (.leaf (0)))) (.fork (.fork taskDataPart16 taskDataPart11) (.fork taskDataPart17 taskDataPart16)))
def taskDataPart19 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2))))
def taskDataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.leaf (0)))
def taskDataPart21 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (0))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart22 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (-1))) (.fork (.leaf (0)) (.leaf (2))))
def taskDataPart23 : Table Int := (.fork (.fork (.fork taskDataPart19 taskDataPart16) (.fork taskDataPart5 taskDataPart20)) (.fork (.fork taskDataPart8 taskDataPart21) (.fork taskDataPart22 taskDataPart20)))
def taskDataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart25 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart27 : Table Int := (.fork (.leaf (0)) (.fork (.fork taskDataPart19 taskDataPart24) (.fork taskDataPart25 taskDataPart26)))
def taskDataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart29 : Table Int := (.fork (.fork (.leaf (-3)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart30 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2)) (.leaf (-1))))
def taskDataPart31 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (1))) (.leaf (0)))
def taskDataPart32 : Table Int := (.fork (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart8 taskDataPart16)) (.fork (.fork taskDataPart28 taskDataPart29) (.fork taskDataPart30 taskDataPart31)))
def taskDataPart33 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3))))
def taskDataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-4)) (.leaf (0))))
def taskDataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2)) (.leaf (-2))))
def taskDataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart37 : Table Int := (.fork (.fork (.fork taskDataPart33 (.leaf (0))) (.leaf (0))) (.fork (.fork taskDataPart34 taskDataPart16) (.fork taskDataPart35 taskDataPart36)))
def taskDataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3))) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart40 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (0))) (.fork (.leaf (1)) (.leaf (2))))
def taskDataPart41 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (-2))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart42 : Table Int := (.fork (.fork (.leaf (2)) (.leaf (-1))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart43 : Table Int := (.fork (.fork (.fork taskDataPart38 taskDataPart20) (.fork taskDataPart39 taskDataPart20)) (.fork (.fork taskDataPart40 taskDataPart21) (.fork taskDataPart41 taskDataPart42)))
def taskDataPart44 : Table Int := (.fork (.fork (.fork taskDataPart7 taskDataPart14) (.fork taskDataPart18 taskDataPart23)) (.fork (.fork taskDataPart27 taskDataPart32) (.fork taskDataPart37 taskDataPart43)))
def taskDataTree : Table Int := taskDataPart44
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*15+j)
noncomputable def H := matrix 15 14 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (113)) (.leaf (14114847454362953))) (.fork (.leaf (1686310073)) (.leaf (169962265730340897443617))))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (7545)) (.leaf (35058466680260989891))) (.fork (.leaf (6643940750729)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.fork (.leaf (9801)) (.leaf (1420659502805316081))) (.fork (.leaf (78271905961)) (.leaf (4249487378212453456868041))))
def l0DataPart3 : Table Int := (.fork (.fork (.leaf (11223787)) (.leaf (2126644640005293282955))) (.fork (.leaf (492537348977377)) (.leaf (1))))
def l0DataPart4 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (940390336))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3275824))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-968))) (.fork (.leaf (0)) (.leaf (-629011536592))))
def l0DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (353276552))) (.fork (.leaf (-8)) (.leaf (1))))
def l0DataPart8 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart2 l0DataPart3)) (.fork (.fork l0DataPart4 l0DataPart5) (.fork l0DataPart6 l0DataPart7)))
def l0DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1936))))
def l0DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (12240485768))) (.fork (.leaf (1032)) (.leaf (-70775462797298696))))
def l0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-84477959618064))) (.fork (.leaf (2034072)) (.leaf (1))))
def l0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (856522018768))) (.fork (.leaf (64)) (.leaf (6043915855638646464))))
def l0DataPart15 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-11578973513348624))) (.fork (.leaf (335336136)) (.leaf (1))))
def l0DataPart16 : Table Int := (.fork (.fork (.fork l0DataPart9 l0DataPart10) (.fork l0DataPart9 l0DataPart11)) (.fork (.fork l0DataPart12 l0DataPart13) (.fork l0DataPart14 l0DataPart15)))
def l0DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1629720))) (.fork (.leaf (0)) (.leaf (88629197039120))))
def l0DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16235036104))) (.fork (.leaf (648)) (.leaf (1))))
def l0DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (404993864))) (.fork (.leaf (0)) (.leaf (4777895829546944))))
def l0DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1165943386184))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart21 : Table Int := (.fork (.fork (.fork (.leaf (0)) l0DataPart10) (.fork (.leaf (0)) l0DataPart10)) (.fork (.fork l0DataPart17 l0DataPart18) (.fork l0DataPart19 l0DataPart20)))
def l0DataPart22 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1530712))))
def l0DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-256))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (-338579080))))
def l0DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2128))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7335713532992))) (.fork (.leaf (156864)) (.leaf (825284404038136352600))))
def l0DataPart27 : Table Int := (.fork (.fork (.leaf (-904)) (.leaf (278831427634455888))) (.fork (.leaf (4668580032)) (.leaf (1))))
def l0DataPart28 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (-4404355703874496))) (.fork (.leaf (369908360)) (.leaf (-20502567611362592584136))))
def l0DataPart29 : Table Int := (.fork (.fork (.leaf (256)) (.leaf (1849137827735100400))) (.fork (.leaf (-211108328000)) (.leaf (1))))
def l0DataPart30 : Table Int := (.fork (.fork (.fork l0DataPart22 l0DataPart23) (.fork l0DataPart24 l0DataPart25)) (.fork (.fork l0DataPart26 l0DataPart27) (.fork l0DataPart28 l0DataPart29)))
def l0DataPart31 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (392850786944))))
def l0DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (652178576))) (.fork (.leaf (-16)) (.leaf (1))))
def l0DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1084888))) (.fork (.leaf (0)) (.leaf (-143633145726544))))
def l0DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (14701624904))) (.fork (.leaf (-1936)) (.leaf (1))))
def l0DataPart35 : Table Int := (.fork (.fork (.fork (.leaf (0)) l0DataPart10) (.fork (.leaf (0)) l0DataPart10)) (.fork (.fork l0DataPart31 l0DataPart32) (.fork l0DataPart33 l0DataPart34)))
def l0DataPart36 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-968))))
def l0DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1183896))))
def l0DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1160))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-700062784392))) (.fork (.leaf (-64)) (.leaf (12714259814794305456))))
def l0DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4112390923071304))) (.fork (.leaf (-534639760)) (.leaf (1))))
def l0DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (39173489640832))) (.fork (.leaf (3424496)) (.leaf (-405466664567475121688))))
def l0DataPart42 : Table Int := (.fork (.fork (.leaf (1680)) (.leaf (147044484147687440))) (.fork (.leaf (15104020552)) (.leaf (1))))
def l0DataPart43 : Table Int := (.fork (.fork (.fork l0DataPart36 l0DataPart11) (.fork l0DataPart37 l0DataPart38)) (.fork (.fork l0DataPart39 l0DataPart40) (.fork l0DataPart41 l0DataPart42)))
def l0DataPart44 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8))))
def l0DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (199263624))) (.fork (.leaf (8)) (.leaf (6141631008799688))))
def l0DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (767349752208))) (.fork (.leaf (1288)) (.leaf (1))))
def l0DataPart47 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (14323955784))) (.fork (.leaf (904)) (.leaf (158087604847181384))))
def l0DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (10123222232776))) (.fork (.leaf (-321920)) (.leaf (1))))
def l0DataPart49 : Table Int := (.fork (.fork (.fork l0DataPart44 l0DataPart10) (.fork (.leaf (0)) l0DataPart10)) (.fork (.fork l0DataPart45 l0DataPart46) (.fork l0DataPart47 l0DataPart48)))
def l0DataPart50 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-675263824))))
def l0DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (256))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart52 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1936))) (.fork (.leaf (0)) (.leaf (-24170836816))))
def l0DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1926872))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart54 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-1657278025626752))) (.fork (.leaf (243082696)) (.leaf (204887836598400605106440))))
def l0DataPart55 : Table Int := (.fork (.fork (.leaf (-1032)) (.leaf (-5959924221599097368))) (.fork (.leaf (-1328944952016)) (.leaf (1))))
def l0DataPart56 : Table Int := (.fork (.fork (.leaf (-648)) (.leaf (85238473099839624))) (.fork (.leaf (22501390608)) (.leaf (313032942738883093622656))))
def l0DataPart57 : Table Int := (.fork (.fork (.leaf (-2921136)) (.leaf (-304662688363804904024))) (.fork (.leaf (122050276997904)) (.leaf (1))))
def l0DataPart58 : Table Int := (.fork (.fork (.fork l0DataPart50 l0DataPart51) (.fork l0DataPart52 l0DataPart53)) (.fork (.fork l0DataPart54 l0DataPart55) (.fork l0DataPart56 l0DataPart57)))
def l0DataPart59 : Table Int := (.fork (.fork (.fork l0DataPart8 l0DataPart16) (.fork l0DataPart21 l0DataPart30)) (.fork (.fork l0DataPart35 l0DataPart43) (.fork l0DataPart49 l0DataPart58)))
def l0DataTree : Table Int := l0DataPart59
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*15+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (923276521851023800847128264767852800526091193098767376879581638652105661885284800814806360695404106641223909167747299917478056012588050545492728643905864513818358016969220836736195)) (.leaf (15007034399220441881487282347571542334456528903966985775821130690846670297103476886167272614186341713244010194161225058256739791248675570446935499414235))) (.fork (.leaf (1837435615787421970114039211142978793658407828977693321125195476968443498421241394346508426919832086849088101093585139642287779479753924253696461921649664823920975595)) (.leaf (96214725010241127524571401572521296176560550387354216353777024311100525146574532810618768991288840324767649552574537233167843977952092627))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (114278786749657087224011845093370757777794176889254789267034405323089495854665048269143397202000847860997433291113314482991878294335857813603972130589863233887555609502787084163)) (.leaf (6284179355332304924556147976891021177211845947967149219071975723389605820862926942639191661628701998201914030379552847602732707082008380319386755))) (.fork (.leaf (200622009133149182908443154621531410202053438455785076465398756472129404697405369545776723046868337301690224861212315457655431119362724626727568559957521688515)) (.leaf (3058168681605014590747606004533307077677912079644920256014459887406711167546881776599217493960822302960112575273340366695107753058161201269494298347714179860458787880200817510326293115))))
def d0Part2 : Table Int := (.fork (.fork (.leaf (94202277507501663182035329534522273291102050107006160277480016187338604416415141395246032108499551743824498435644046517444960311456795280633887220069979034161652690232549825195)) (.leaf (5202882833225420371381489584366283647804866252944518411843043169670062574558313696828502804789128368669649367762058310347589006369023472398378781995))) (.fork (.leaf (790436328000784869185013015331017608981266502504788453223333194112861404114090997319449372138942288809189688523555282703215873064041721741265586425044733807708595)) (.leaf (144451208596376829513609663665900793571303161278586072806159680350370013036285452294013125505332890461981222126404331302842555306592155))))
def d0Part3 : Table Int := (.fork (.fork (.leaf (45629720747975664456296432964691539400214441398234968554866958646725952058303496950903209081721481651163067458045135655134400991112756675212242857270285937260168065707027)) (.leaf (1399337239289713957648375770768535826628539487699863097948631748009610441269076814828423498265627641416694750904974787884628554528636483557747))) (.fork (.leaf (31881982280490980710429735406852853689379959798587281128299421203727579018155136425829125503310312816678832153988549306494024949723125412504596356403962395)) (.leaf (3058168681605014590747606004533307077677912079644920256014459887406711167546881776599217493960822302960112575273340366695107753058161201269494298347714179860458787880200817510326293115))))
def d0Tree : Table Int := (.fork (.fork d0Part0 d0Part1) (.fork d0Part2 d0Part3))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l0 d0 i k=
  104330246969165689495725493918767366459448304820160713587392725167687939793037182492073118758580664050458301735955444890675020329422449711640678336761362690061474455917521954551190035*(8*coeff task 14 i k-(if i=k then (-81) else 0)))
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
theorem count0 : (Finset.univ.filter fun i => sym.eigenvalues i<((-81:ℝ)/8)).card=0 := by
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l0 d0 (-81) 8 104330246969165689495725493918767366459448304820160713587392725167687939793037182492073118758580664050458301735955444890675020329422449711640678336761362690061474455917521954551190035
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (59)) (.leaf (707359778059))) (.fork (.leaf (7427)) (.leaf (4161462738008537957))))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (417)) (.leaf (326940339924599))) (.fork (.leaf (17613425)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.fork (.leaf (1809)) (.leaf (163322740963671))) (.fork (.leaf (897695)) (.leaf (237043025340432468115))))
def l1DataPart3 : Table Int := (.fork (.fork (.leaf (44933)) (.leaf (4465127471135611))) (.fork (.leaf (42322390579)) (.leaf (1))))
def l1DataPart4 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (9290816))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-76432))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-536))) (.fork (.leaf (0)) (.leaf (-414064))))
def l1DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (51080))) (.fork (.leaf (-8)) (.leaf (1))))
def l1DataPart8 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart2 l1DataPart3)) (.fork (.fork l1DataPart4 l1DataPart5) (.fork l1DataPart6 l1DataPart7)))
def l1DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1072))))
def l1DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-9988184))) (.fork (.leaf (600)) (.leaf (-109491465014440))))
def l1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1087879056))) (.fork (.leaf (-102600)) (.leaf (1))))
def l1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3411568))) (.fork (.leaf (64)) (.leaf (2609031192879552))))
def l1DataPart15 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-541454405776))) (.fork (.leaf (-49080)) (.leaf (1))))
def l1DataPart16 : Table Int := (.fork (.fork (.fork l1DataPart9 l1DataPart10) (.fork l1DataPart9 l1DataPart11)) (.fork (.fork l1DataPart12 l1DataPart13) (.fork l1DataPart14 l1DataPart15)))
def l1DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (30024))) (.fork (.leaf (0)) (.leaf (14745673616))))
def l1DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-412520))) (.fork (.leaf (216)) (.leaf (1))))
def l1DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-68152))) (.fork (.leaf (0)) (.leaf (-1911887764160))))
def l1DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (14595688))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart21 : Table Int := (.fork (.fork (.fork (.leaf (0)) l1DataPart10) (.fork (.leaf (0)) l1DataPart10)) (.fork (.fork l1DataPart17 l1DataPart18) (.fork l1DataPart19 l1DataPart20)))
def l1DataPart22 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (55432))))
def l1DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-256))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (72824))))
def l1DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1264))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16313207104))) (.fork (.leaf (-4800)) (.leaf (-14884345545512056))))
def l1DataPart27 : Table Int := (.fork (.fork (.leaf (-472)) (.leaf (116915130579984))) (.fork (.leaf (23313216)) (.leaf (1))))
def l1DataPart28 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (987711528640))) (.fork (.leaf (20360)) (.leaf (5236631210770494920))))
def l1DataPart29 : Table Int := (.fork (.fork (.leaf (256)) (.leaf (2818055580268304))) (.fork (.leaf (2212288)) (.leaf (1))))
def l1DataPart30 : Table Int := (.fork (.fork (.fork l1DataPart22 l1DataPart23) (.fork l1DataPart24 l1DataPart25)) (.fork (.fork l1DataPart26 l1DataPart27) (.fork l1DataPart28 l1DataPart29)))
def l1DataPart31 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-6959488))))
def l1DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4720))) (.fork (.leaf (-16)) (.leaf (1))))
def l1DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (30968))) (.fork (.leaf (0)) (.leaf (32221454768))))
def l1DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3396328))) (.fork (.leaf (-1072)) (.leaf (1))))
def l1DataPart35 : Table Int := (.fork (.fork (.fork (.leaf (0)) l1DataPart10) (.fork (.leaf (0)) l1DataPart10)) (.fork (.fork l1DataPart31 l1DataPart32) (.fork l1DataPart33 l1DataPart34)))
def l1DataPart36 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-536))))
def l1DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-56376))))
def l1DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-728))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2675928))) (.fork (.leaf (-64)) (.leaf (210837197354448))))
def l1DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-475750291192))) (.fork (.leaf (119408)) (.leaf (1))))
def l1DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-31422905216))) (.fork (.leaf (-73040)) (.leaf (-13758288597687368))))
def l1DataPart42 : Table Int := (.fork (.fork (.leaf (816)) (.leaf (217774330605904))) (.fork (.leaf (-15770392)) (.leaf (1))))
def l1DataPart43 : Table Int := (.fork (.fork (.fork l1DataPart36 l1DataPart11) (.fork l1DataPart37 l1DataPart38)) (.fork (.fork l1DataPart39 l1DataPart40) (.fork l1DataPart41 l1DataPart42)))
def l1DataPart44 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8))))
def l1DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-34680))) (.fork (.leaf (8)) (.leaf (314773652104))))
def l1DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8371248))) (.fork (.leaf (856)) (.leaf (1))))
def l1DataPart47 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-19249944))) (.fork (.leaf (472)) (.leaf (205905317477992))))
def l1DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (9495140104))) (.fork (.leaf (17792)) (.leaf (1))))
def l1DataPart49 : Table Int := (.fork (.fork (.fork l1DataPart44 l1DataPart10) (.fork (.leaf (0)) l1DataPart10)) (.fork (.fork l1DataPart45 l1DataPart46) (.fork l1DataPart47 l1DataPart48)))
def l1DataPart50 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (26672))))
def l1DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (256))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart52 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1072))) (.fork (.leaf (0)) (.leaf (19858672))))
def l1DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-119816))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart54 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (778471620224))) (.fork (.leaf (-11960)) (.leaf (-2541562528620919688))))
def l1DataPart55 : Table Int := (.fork (.fork (.leaf (-600)) (.leaf (-685185401327656))) (.fork (.leaf (8907408)) (.leaf (1))))
def l1DataPart56 : Table Int := (.fork (.fork (.leaf (-216)) (.leaf (-14818374105048))) (.fork (.leaf (-1329840)) (.leaf (-41434735607691742592))))
def l1DataPart57 : Table Int := (.fork (.fork (.leaf (25872)) (.leaf (-17236993752016520))) (.fork (.leaf (-24892899696)) (.leaf (1))))
def l1DataPart58 : Table Int := (.fork (.fork (.fork l1DataPart50 l1DataPart51) (.fork l1DataPart52 l1DataPart53)) (.fork (.fork l1DataPart54 l1DataPart55) (.fork l1DataPart56 l1DataPart57)))
def l1DataPart59 : Table Int := (.fork (.fork (.fork l1DataPart8 l1DataPart16) (.fork l1DataPart21 l1DataPart30)) (.fork (.fork l1DataPart35 l1DataPart43) (.fork l1DataPart49 l1DataPart58)))
def l1DataTree : Table Int := l1DataPart59
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*15+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (388894324512812574274581548720928388296739391983051552739794857205977612438722176205570749662414359467263995976313530724275)) (.leaf (1073003405499340429674105396349073298006766292177220654482057764187862514878003824428359373500560720715))) (.fork (.leaf (-1122999602345707691160168172907920133501896301855204622295462901804520457810908443596121563104313327220696360979203925)) (.leaf (-411606751764562368470138612495787673001118106916945700474033958499172998667825227761321725))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (821245039058518267733287210513431937775425896667741923893049020192300337660066874123221097035772476057431395633433491275)) (.leaf (1289109182086144934156341886073450474848711576683959380976126342449792612549822536543657111113075))) (.fork (.leaf (7255728112387035991124389995673763220073782597528846469091885631718252674584570140146735734176160305441168875723)) (.leaf (1415787763226537009254010549633300359620803607031900876330364641179495748567151694680641379711164359575875216163053784546710275))))
def d1Part2 : Table Int := (.fork (.fork (.leaf (214977514932455817730559175633459584464753671632422085538858406415686905715158748593460889807857578478310666653572985475)) (.leaf (28372562124283521798132422272638125431619455371888934408654236841228571003838972994280013912651075))) (.fork (.leaf (-70233660927130535526454831851545603297691030381635413326371098107482662329583308733283699490678927315869082143685)) (.leaf (116300191408459675963918018085116776104080032679308071631633991293476607581349840812475))))
def d1Part3 : Table Int := (.fork (.fork (.leaf (-136062872911818643407666830130787171593640741837201336559950455500125180511290836891113963509612474612442484754931525)) (.leaf (-15717419519805901367973848062655007531363309951864228610035865628677395277212216842274494967525))) (.fork (.leaf (30780070590252468800894808155096577791752977852922705673569981974932034874603984935541152314411507833899243)) (.leaf (1415787763226537009254010549633300359620803607031900876330364641179495748567151694680641379711164359575875216163053784546710275))))
def d1Tree : Table Int := (.fork (.fork d1Part0 d1Part1) (.fork d1Part2 d1Part3))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l1 d1 i k=
  22944765146255941882200311374534774909507624127000041611647896575152679133884608396128674230082447208568575762602498312732225*(8*coeff task 14 i k-(if i=k then (-27) else 0)))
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
theorem count1 : (Finset.univ.filter fun i => sym.eigenvalues i<((-27:ℝ)/8)).card=5 := by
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l1 d1 (-27) 8 22944765146255941882200311374534774909507624127000041611647896575152679133884608396128674230082447208568575762602498312732225
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (33)) (.leaf (1438250398509))) (.fork (.leaf (6024407)) (.leaf (4633895339398859503))))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (935)) (.leaf (7726625017810393))) (.fork (.leaf (3379601523)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.fork (.leaf (41)) (.leaf (39705718078053))) (.fork (.leaf (260788041)) (.leaf (220752577261865812759))))
def l2DataPart3 : Table Int := (.fork (.fork (.leaf (65921)) (.leaf (366154719963175905))) (.fork (.leaf (55080073419)) (.leaf (1))))
def l2DataPart4 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (50759616))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (34192))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (328))) (.fork (.leaf (0)) (.leaf (-3272846064))))
def l2DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5103752))) (.fork (.leaf (-8)) (.leaf (1))))
def l2DataPart8 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart2 l2DataPart3)) (.fork (.fork l2DataPart4 l2DataPart5) (.fork l2DataPart6 l2DataPart7)))
def l2DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (656))))
def l2DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-656))))
def l2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7962888))) (.fork (.leaf (392)) (.leaf (-28100509142568))))
def l2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-82024793008))) (.fork (.leaf (-2744)) (.leaf (1))))
def l2DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2639503856))) (.fork (.leaf (-64)) (.leaf (-1199380256745408))))
def l2DataPart16 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (124828828848))) (.fork (.leaf (-6071496)) (.leaf (1))))
def l2DataPart17 : Table Int := (.fork (.fork (.fork l2DataPart9 l2DataPart10) (.fork l2DataPart11 l2DataPart12)) (.fork (.fork l2DataPart13 l2DataPart14) (.fork l2DataPart15 l2DataPart16)))
def l2DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7480))) (.fork (.leaf (0)) (.leaf (106456693680))))
def l2DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-18395464))) (.fork (.leaf (8)) (.leaf (1))))
def l2DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-6558024))) (.fork (.leaf (0)) (.leaf (-26162065728))))
def l2DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-614041368))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l2DataPart10) (.fork (.leaf (0)) l2DataPart10)) (.fork (.fork l2DataPart18 l2DataPart19) (.fork l2DataPart20 l2DataPart21)))
def l2DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-115336))))
def l2DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-256))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (1055880))))
def l2DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-848))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-12709943616))) (.fork (.leaf (-72128)) (.leaf (-155620707505337720))))
def l2DataPart28 : Table Int := (.fork (.fork (.leaf (-264)) (.leaf (41799414653584))) (.fork (.leaf (-64327488)) (.leaf (1))))
def l2DataPart29 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (-153467665088))) (.fork (.leaf (874360)) (.leaf (-1694693577489686584))))
def l2DataPart30 : Table Int := (.fork (.fork (.leaf (-256)) (.leaf (729495379281360))) (.fork (.leaf (94436160)) (.leaf (1))))
def l2DataPart31 : Table Int := (.fork (.fork (.fork l2DataPart23 l2DataPart24) (.fork l2DataPart25 l2DataPart26)) (.fork (.fork l2DataPart27 l2DataPart28) (.fork l2DataPart29 l2DataPart30)))
def l2DataPart32 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (19966848))))
def l2DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3868816))) (.fork (.leaf (-16)) (.leaf (1))))
def l2DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (109064))) (.fork (.leaf (0)) (.leaf (-53651242608))))
def l2DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-86371896))) (.fork (.leaf (-656)) (.leaf (1))))
def l2DataPart36 : Table Int := (.fork (.fork (.fork (.leaf (0)) l2DataPart10) (.fork (.leaf (0)) l2DataPart10)) (.fork (.fork l2DataPart32 l2DataPart33) (.fork l2DataPart34 l2DataPart35)))
def l2DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (328))))
def l2DataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (13752))))
def l2DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-520))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1420021464))) (.fork (.leaf (64)) (.leaf (-7731176442942192))))
def l2DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-322612999448))) (.fork (.leaf (1018000)) (.leaf (1))))
def l2DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-50547508096))) (.fork (.leaf (-62512)) (.leaf (-92776997541748424))))
def l2DataPart43 : Table Int := (.fork (.fork (.leaf (400)) (.leaf (35224064988240))) (.fork (.leaf (-110083128)) (.leaf (1))))
def l2DataPart44 : Table Int := (.fork (.fork (.fork l2DataPart37 l2DataPart12) (.fork l2DataPart38 l2DataPart39)) (.fork (.fork l2DataPart40 l2DataPart41) (.fork l2DataPart42 l2DataPart43)))
def l2DataPart45 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8))))
def l2DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-82824))) (.fork (.leaf (8)) (.leaf (340466940264))))
def l2DataPart47 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2129078576))) (.fork (.leaf (-648)) (.leaf (1))))
def l2DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-168105016))) (.fork (.leaf (264)) (.leaf (-12882739626648))))
def l2DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8801050392))) (.fork (.leaf (119680)) (.leaf (1))))
def l2DataPart50 : Table Int := (.fork (.fork (.fork l2DataPart45 l2DataPart10) (.fork (.leaf (0)) l2DataPart10)) (.fork (.fork l2DataPart46 l2DataPart47) (.fork l2DataPart48 l2DataPart49)))
def l2DataPart51 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7001424))))
def l2DataPart52 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-656))) (.fork (.leaf (0)) (.leaf (156276144))))
def l2DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (95496))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart54 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-861699225216))) (.fork (.leaf (2725944)) (.leaf (5177993201304087800))))
def l2DataPart55 : Table Int := (.fork (.fork (.leaf (392)) (.leaf (10370700102753976))) (.fork (.leaf (-597791472)) (.leaf (1))))
def l2DataPart56 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (47070358119592))) (.fork (.leaf (-111812592)) (.leaf (76788548396679581824))))
def l2DataPart57 : Table Int := (.fork (.fork (.leaf (-55568)) (.leaf (-112187500614556552))) (.fork (.leaf (-649092432)) (.leaf (1))))
def l2DataPart58 : Table Int := (.fork (.fork (.fork l2DataPart51 l2DataPart24) (.fork l2DataPart52 l2DataPart53)) (.fork (.fork l2DataPart54 l2DataPart55) (.fork l2DataPart56 l2DataPart57)))
def l2DataPart59 : Table Int := (.fork (.fork (.fork l2DataPart8 l2DataPart17) (.fork l2DataPart22 l2DataPart31)) (.fork (.fork l2DataPart36 l2DataPart44) (.fork l2DataPart50 l2DataPart58)))
def l2DataTree : Table Int := l2DataPart59
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*15+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (179199227462532442155471242346038434087118048209216634304412129786930040197591699238599858086106698850539996461930454862919973317023992735)) (.leaf (-74648495543387993031634721697589463329653843372334554220882702878283445608823568408794099797725874067947457611705905))) (.fork (.leaf (-14890592597783984570321130793994570460920632259022082574271793769802874539615207659961040065076622526550492608655602127413616665)) (.leaf (-3485292369434463743855124621709746330960143145141955387249788808694766111534893839603081713681028762257))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (-154260454056699376317478831287837963346156139061018623504515463231216677358041634925623981135816383515529408719021912364063104720537153)) (.leaf (-6425189302853864378457751050032085014720928699745006214378372890291039333855237091949916138184355984546867865))) (.fork (.leaf (20128812689072854003083668188379107365855339967248866169789077274824942167233283034330034821509741735341662110586074704855)) (.leaf (-299972315130480285477296654901354536212740744907452977176830584133992580776322508593505673931118483500431052248906281970994219202766467742505))))
def d2Part2 : Table Int := (.fork (.fork (.leaf (4370712864939815662328566886488742294807757273395527665961271458217805858477846322892679465514797532939999913705620850315121300415219335)) (.leaf (103552959477148500629446593587922650994499462639865805788662728081142441245084255513812560359521578709564108042815))) (.fork (.leaf (-3763986841093369181220005648460375832012745550502427775737503688289047320716574208831499762406344520885200496042630834598865)) (.leaf (5780934779330982435916555834354852342719075030370442669124416424094741224362228347804302514336741815))))
def d2Part3 : Table Int := (.fork (.fork (.leaf (-95943305112554033297684077650541655878891426123720264614995737207868263097946132976602042240992577845249704304848203257332068590313)) (.leaf (2090237332591761763275180160735972075261312571716550133064626677943910455931558476332725701210742737478647))) (.fork (.leaf (31768013990025383083529387297319949343197784523925260721885233753469404791941243124661574800162366559025183589287133615)) (.leaf (-299972315130480285477296654901354536212740744907452977176830584133992580776322508593505673931118483500431052248906281970994219202766467742505))))
def d2Tree : Table Int := (.fork (.fork d2Part0 d2Part1) (.fork d2Part2 d2Part3))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l2 d2 i k=
  5913574506263570591130550997419268324874895590904148932045600282968691326520526074873795316841521062067819883243705010476359119461791760255*(8*coeff task 14 i k-(if i=k then (-1) else 0)))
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
theorem count2 : (Finset.univ.filter fun i => sym.eigenvalues i<((-1:ℝ)/8)).card=8 := by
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l2 d2 (-1) 8 5913574506263570591130550997419268324874895590904148932045600282968691326520526074873795316841521062067819883243705010476359119461791760255
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (29)) (.leaf (2292873000043))) (.fork (.leaf (5742667)) (.leaf (3873348237793889987))))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (1023)) (.leaf (2097825024999391))) (.fork (.leaf (98244115)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.fork (.leaf (111)) (.leaf (41040109444551))) (.fork (.leaf (328128385)) (.leaf (1988987630799703027))))
def l3DataPart3 : Table Int := (.fork (.fork (.leaf (7013)) (.leaf (51752960407723291))) (.fork (.leaf (12457058381)) (.leaf (1))))
def l3DataPart4 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (96293824))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-32752))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (296))) (.fork (.leaf (0)) (.leaf (-110965424))))
def l3DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5559560))) (.fork (.leaf (-8)) (.leaf (1))))
def l3DataPart8 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart2 l3DataPart3)) (.fork (.fork l3DataPart4 l3DataPart5) (.fork l3DataPart6 l3DataPart7)))
def l3DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-592))))
def l3DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (33419624))) (.fork (.leaf (-360)) (.leaf (-48405003108760))))
def l3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-48323967504))) (.fork (.leaf (-3960)) (.leaf (1))))
def l3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (111681968))) (.fork (.leaf (-64)) (.leaf (-30478110292032))))
def l3DataPart15 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (492770179088))) (.fork (.leaf (-6763080)) (.leaf (1))))
def l3DataPart16 : Table Int := (.fork (.fork (.fork l3DataPart9 l3DataPart10) (.fork l3DataPart9 l3DataPart11)) (.fork (.fork l3DataPart12 l3DataPart13) (.fork l3DataPart14 l3DataPart15)))
def l3DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8184))) (.fork (.leaf (0)) (.leaf (59137171984))))
def l3DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-49837480))) (.fork (.leaf (24)) (.leaf (1))))
def l3DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8220872))) (.fork (.leaf (0)) (.leaf (-119921888960))))
def l3DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-9386488))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart21 : Table Int := (.fork (.fork (.fork (.leaf (0)) l3DataPart10) (.fork (.leaf (0)) l3DataPart10)) (.fork (.fork l3DataPart17 l3DataPart18) (.fork l3DataPart19 l3DataPart20)))
def l3DataPart22 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (48952))))
def l3DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (256))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (1700104))))
def l3DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-784))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1424505536))) (.fork (.leaf (25920)) (.leaf (5588747145312824))))
def l3DataPart27 : Table Int := (.fork (.fork (.leaf (232)) (.leaf (78158142676464))) (.fork (.leaf (-106533696)) (.leaf (1))))
def l3DataPart28 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (474315156160))) (.fork (.leaf (860920)) (.leaf (-30426503697613240))))
def l3DataPart29 : Table Int := (.fork (.fork (.leaf (-256)) (.leaf (382172184766576))) (.fork (.leaf (17344832)) (.leaf (1))))
def l3DataPart30 : Table Int := (.fork (.fork (.fork l3DataPart22 l3DataPart23) (.fork l3DataPart24 l3DataPart25)) (.fork (.fork l3DataPart26 l3DataPart27) (.fork l3DataPart28 l3DataPart29)))
def l3DataPart31 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-16521344))))
def l3DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4472720))) (.fork (.leaf (-16)) (.leaf (1))))
def l3DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-54712))) (.fork (.leaf (0)) (.leaf (-31389389648))))
def l3DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-131875288))) (.fork (.leaf (592)) (.leaf (1))))
def l3DataPart35 : Table Int := (.fork (.fork (.fork (.leaf (0)) l3DataPart10) (.fork (.leaf (0)) l3DataPart10)) (.fork (.fork l3DataPart31 l3DataPart32) (.fork l3DataPart33 l3DataPart34)))
def l3DataPart36 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (296))))
def l3DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (13944))))
def l3DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (488))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-57824184))) (.fork (.leaf (64)) (.leaf (-1982347730900688))))
def l3DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (131553536696))) (.fork (.leaf (-901232)) (.leaf (1))))
def l3DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-30333142144))) (.fork (.leaf (1360)) (.leaf (-58252749040258808))))
def l3DataPart42 : Table Int := (.fork (.fork (.leaf (-336)) (.leaf (51602385554224))) (.fork (.leaf (-159172568)) (.leaf (1))))
def l3DataPart43 : Table Int := (.fork (.fork (.fork l3DataPart36 l3DataPart11) (.fork l3DataPart37 l3DataPart38)) (.fork (.fork l3DataPart39 l3DataPart40) (.fork l3DataPart41 l3DataPart42)))
def l3DataPart44 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8))))
def l3DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1215480))) (.fork (.leaf (8)) (.leaf (-160132522952))))
def l3DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (90072816))) (.fork (.leaf (-616)) (.leaf (1))))
def l3DataPart47 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-231325656))) (.fork (.leaf (-232)) (.leaf (-23589778718888))))
def l3DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2177247176))) (.fork (.leaf (-43648)) (.leaf (1))))
def l3DataPart49 : Table Int := (.fork (.fork (.fork l3DataPart44 l3DataPart10) (.fork (.leaf (0)) l3DataPart10)) (.fork (.fork l3DataPart45 l3DataPart46) (.fork l3DataPart47 l3DataPart48)))
def l3DataPart50 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (7231312))))
def l3DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-256))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart52 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (592))) (.fork (.leaf (0)) (.leaf (156827888))))
def l3DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-36536))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart54 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-1142456486272))) (.fork (.leaf (4312760)) (.leaf (1858213814845372792))))
def l3DataPart55 : Table Int := (.fork (.fork (.leaf (360)) (.leaf (2456561500832296))) (.fork (.leaf (-20087472)) (.leaf (1))))
def l3DataPart56 : Table Int := (.fork (.fork (.leaf (-24)) (.leaf (86138326910232))) (.fork (.leaf (-91998000)) (.leaf (49742293096372393600))))
def l3DataPart57 : Table Int := (.fork (.fork (.leaf (43632)) (.leaf (-22916050121735480))) (.fork (.leaf (-615220464)) (.leaf (1))))
def l3DataPart58 : Table Int := (.fork (.fork (.fork l3DataPart50 l3DataPart51) (.fork l3DataPart52 l3DataPart53)) (.fork (.fork l3DataPart54 l3DataPart55) (.fork l3DataPart56 l3DataPart57)))
def l3DataPart59 : Table Int := (.fork (.fork (.fork l3DataPart8 l3DataPart16) (.fork l3DataPart21 l3DataPart30)) (.fork (.fork l3DataPart35 l3DataPart43) (.fork l3DataPart49 l3DataPart58)))
def l3DataTree : Table Int := l3DataPart59
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*15+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (187859708205905698837599153937458818457517369737607092574297617262024015383101320265631330465875384943232020754609374203195497245)) (.leaf (-38147504851697542796748822165807004825540926701818258398978056618356261789169156535706065330886686646392987))) (.fork (.leaf (45091316380013682947748742514311413653475842540099763238921270544690992592846718892163127881501192388915679352611068085)) (.leaf (-9059174901737155820177698024647323717386353282184727222868082774700788578924241834041197934355))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (-143930980369640571353210627570904486942696460394457363997110536065062916332724057163702638860542288535408010406162897991933355)) (.leaf (-189834491789729204312712640658785572555213166451376832715561831212878635925124170162342384166108325715))) (.fork (.leaf (16054800038436684508521531818425044688943289852646839429387116623910687146111891810503073254599116697832588136050669)) (.leaf (-9387042227621138899639839941699017281858597851803485818199425325168605119159365896935447307668286732948429645613693383798470474613235))))
def d3Part2 : Table Int := (.fork (.fork (.leaf (-1692429803656808097636028413850980346464120448086550383552230786144360498946858741131813787980859323812901087879363731560319795)) (.leaf (57895276286863229804418765086078527902332436827523338072195148088702972714862995585222039347099075113485))) (.fork (.leaf (-2891173847453361511341622559592331007436245575649174388810235393045175878828349820367476125233431379825299106322619)) (.leaf (3535761958165669368515852780683860794949261292057830003941551251482233149402805873220951620725))))
def d3Part3 : Table Int := (.fork (.fork (.leaf (-759367784639483978335775448470478542261481396634097029501367436818384130088519908036075522292893865080578409386571684828395)) (.leaf (50179598474644617374998802065455004733013700136813110272608376363854266847364845675478178393385205))) (.fork (.leaf (234291210252582084496554045544826899403866535702194465282028393531059243470654091195579626655021821168313758693)) (.leaf (-9387042227621138899639839941699017281858597851803485818199425325168605119159365896935447307668286732948429645613693383798470474613235))))
def d3Tree : Table Int := (.fork (.fork d3Part0 d3Part1) (.fork d3Part2 d3Part3))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l3 d3 i k=
  5447931537971265266290375464186305735268003722390605684654630900598696446109938287703308583510386163353728601883671851892669420105*(8*coeff task 14 i k-(if i=k then (3) else 0)))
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
theorem count3 : (Finset.univ.filter fun i => sym.eigenvalues i<((3:ℝ)/8)).card=8 := by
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l3 d3 (3) 8 5447931537971265266290375464186305735268003722390605684654630900598696446109938287703308583510386163353728601883671851892669420105
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (95094356114473))) (.fork (.leaf (74561543)) (.leaf (5431438188212908817))))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (663)) (.leaf (280466623961219))) (.fork (.leaf (5349752395)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.fork (.leaf (231)) (.leaf (82321273056369))) (.fork (.leaf (4341324935)) (.leaf (203119127686849058501))))
def l4DataPart3 : Table Int := (.fork (.fork (.leaf (395093)) (.leaf (36596750367879029))) (.fork (.leaf (20081862497)) (.leaf (1))))
def l4DataPart4 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-338966464))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-133072))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (56))) (.fork (.leaf (0)) (.leaf (19779226864))))
def l4DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5534600))) (.fork (.leaf (8)) (.leaf (1))))
def l4DataPart8 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart2 l4DataPart3)) (.fork (.fork l4DataPart4 l4DataPart5) (.fork l4DataPart6 l4DataPart7)))
def l4DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-112))))
def l4DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-826243064))) (.fork (.leaf (-120)) (.leaf (1048469928985480))))
def l4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-27064870128))) (.fork (.leaf (-54120)) (.leaf (1))))
def l4DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-13131359728))) (.fork (.leaf (-64)) (.leaf (-792982700013888))))
def l4DataPart15 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (29824580296208))) (.fork (.leaf (-1089720)) (.leaf (1))))
def l4DataPart16 : Table Int := (.fork (.fork (.fork l4DataPart9 l4DataPart10) (.fork l4DataPart9 l4DataPart11)) (.fork (.fork l4DataPart12 l4DataPart13) (.fork l4DataPart14 l4DataPart15)))
def l4DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (58344))) (.fork (.leaf (0)) (.leaf (4113415408))))
def l4DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (691841080))) (.fork (.leaf (264)) (.leaf (1))))
def l4DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6216392))) (.fork (.leaf (0)) (.leaf (33412605630400))))
def l4DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7968635864))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart21 : Table Int := (.fork (.fork (.fork (.leaf (0)) l4DataPart10) (.fork (.leaf (0)) l4DataPart10)) (.fork (.fork l4DataPart17 l4DataPart18) (.fork l4DataPart19 l4DataPart20)))
def l4DataPart22 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (76072))))
def l4DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (256))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (-2043784))))
def l4DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-304))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5349018688))) (.fork (.leaf (18240)) (.leaf (-45303211348190504))))
def l4DataPart27 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-1254496385659344))) (.fork (.leaf (383520576)) (.leaf (1))))
def l4DataPart28 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-37985138432960))) (.fork (.leaf (-2114680)) (.leaf (-12223353637954665400))))
def l4DataPart29 : Table Int := (.fork (.fork (.leaf (-256)) (.leaf (-1756753731404656))) (.fork (.leaf (1800275264)) (.leaf (1))))
def l4DataPart30 : Table Int := (.fork (.fork (.fork l4DataPart22 l4DataPart23) (.fork l4DataPart24 l4DataPart25)) (.fork (.fork l4DataPart26 l4DataPart27) (.fork l4DataPart28 l4DataPart29)))
def l4DataPart31 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1301363840))))
def l4DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8773520))) (.fork (.leaf (16)) (.leaf (1))))
def l4DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-97192))) (.fork (.leaf (0)) (.leaf (28109539024))))
def l4DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-226797752))) (.fork (.leaf (112)) (.leaf (1))))
def l4DataPart35 : Table Int := (.fork (.fork (.fork (.leaf (0)) l4DataPart10) (.fork (.leaf (0)) l4DataPart10)) (.fork (.fork l4DataPart31 l4DataPart32) (.fork l4DataPart33 l4DataPart34)))
def l4DataPart36 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (56))))
def l4DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (79464))))
def l4DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (248))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5411099160))) (.fork (.leaf (64)) (.leaf (222901470696528))))
def l4DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-51237142974664))) (.fork (.leaf (40591472)) (.leaf (1))))
def l4DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-20794749568))) (.fork (.leaf (-106640)) (.leaf (67614086769462248))))
def l4DataPart42 : Table Int := (.fork (.fork (.leaf (144)) (.leaf (-1382811197046544))) (.fork (.leaf (-166860472)) (.leaf (1))))
def l4DataPart43 : Table Int := (.fork (.fork (.fork l4DataPart36 l4DataPart11) (.fork l4DataPart37 l4DataPart38)) (.fork (.fork l4DataPart39 l4DataPart40) (.fork l4DataPart41 l4DataPart42)))
def l4DataPart44 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-8))))
def l4DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-12568440))) (.fork (.leaf (-8)) (.leaf (9896291568568))))
def l4DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-10716925104))) (.fork (.leaf (-376)) (.leaf (1))))
def l4DataPart47 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-74370744))) (.fork (.leaf (8)) (.leaf (-1234192102217032))))
def l4DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16200677432))) (.fork (.leaf (-28288)) (.leaf (1))))
def l4DataPart49 : Table Int := (.fork (.fork (.fork l4DataPart44 l4DataPart10) (.fork (.leaf (0)) l4DataPart10)) (.fork (.fork l4DataPart45 l4DataPart46) (.fork l4DataPart47 l4DataPart48)))
def l4DataPart50 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (11705648))))
def l4DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-256))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart52 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (112))) (.fork (.leaf (0)) (.leaf (1237755952))))
def l4DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-63656))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart54 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (5168201583488))) (.fork (.leaf (-19069880)) (.leaf (9081429635705537272))))
def l4DataPart55 : Table Int := (.fork (.fork (.leaf (120)) (.leaf (-133085336095336))) (.fork (.leaf (17894418672)) (.leaf (1))))
def l4DataPart56 : Table Int := (.fork (.fork (.leaf (-264)) (.leaf (-182465167400712))) (.fork (.leaf (-1420734960)) (.leaf (-302667132986608853632))))
def l4DataPart57 : Table Int := (.fork (.fork (.leaf (128592)) (.leaf (74960664935680040))) (.fork (.leaf (9369676272)) (.leaf (1))))
def l4DataPart58 : Table Int := (.fork (.fork (.fork l4DataPart50 l4DataPart51) (.fork l4DataPart52 l4DataPart53)) (.fork (.fork l4DataPart54 l4DataPart55) (.fork l4DataPart56 l4DataPart57)))
def l4DataPart59 : Table Int := (.fork (.fork (.fork l4DataPart8 l4DataPart16) (.fork l4DataPart21 l4DataPart30)) (.fork (.fork l4DataPart35 l4DataPart43) (.fork l4DataPart49 l4DataPart58)))
def l4DataTree : Table Int := l4DataPart59
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*15+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (-243590516427668445560330765745352579300005826894696273388513666635873078823406021010579639348882113302092910466989576964936968446515079739505)) (.leaf (-1962403402775640313442569456193172483248449623155405885684428738564499204321088096019501013086919217451346989927017))) (.fork (.leaf (-2756289935941738989405990257627857199957787653012649931839536562040157142445375613552837934159486967472959720470943719301572665)) (.leaf (408490307588090690308736907185260797167666752465330812955039613497232242180540944314374287434608955628095))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-52486644349853144917115010934141904611076454836176744966281763981011221465935363286054651874355120297800670214822145435237442026829364305)) (.leaf (-31651067789653741222897110179016228537003633897428530295833938362606882914990716154329026085751498471532416052865))) (.fork (.leaf (-52441415536348302260413264542889798839326745448163729839590756953153235865108740701309703558348889362797308296658414072137)) (.leaf (-13205094952773726330517216294199185109610729479487312647450295387374335313976077602960772433002331374851572079406862716802020289617675462417385))))
def d4Part2 : Table Int := (.fork (.fork (.leaf (1054504400119776820607492492404123719913445138072278239777115439982134540361065026019825278566589235073995283406881285562497698902662682855)) (.leaf (-31116701665048695777120793575511108216997268983651070136702341088485220063687627741612511461426081708602644515865))) (.fork (.leaf (-752528923288965571894964071969629924535645611971493835800805833189354534606037813628040305571511558214976650790613925946561)) (.leaf (-1103988923993447363473478630824319247851108911252878881762193670071666829626640063029615801528702033825))))
def d4Part3 : Table Int := (.fork (.fork (.leaf (-84538556387983223839313569334307096919996784152600484342575349432591256480130809938737683422403848779586461347248971771815771381745)) (.leaf (23732127104602417982282595420163264080348725869709050818529212238451520535169456357791713754598123844324270255))) (.fork (.leaf (29475830980045064540455971771036922149262760806011730895857111929424780052389055479245746991722740811907540133269663154551)) (.leaf (-13205094952773726330517216294199185109610729479487312647450295387374335313976077602960772433002331374851572079406862716802020289617675462417385))))
def d4Tree : Table Int := (.fork (.fork d4Part0 d4Part1) (.fork d4Part2 d4Part3))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l4 d4 i k=
  243590516427668445560330765745352579300005826894696273388513666635873078823406021010579639348882113302092910466989576964936968446515079739505*(8*coeff task 14 i k-(if i=k then (33) else 0)))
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l4 d4 (33) 8 243590516427668445560330765745352579300005826894696273388513666635873078823406021010579639348882113302092910466989576964936968446515079739505
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (67)) (.leaf (137758275550053661))) (.fork (.leaf (1289005501)) (.leaf (39063046521933576356650403))))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (6465)) (.leaf (1892498353781698173569))) (.fork (.leaf (90322493162131)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.fork (.leaf (5841)) (.leaf (69893425056901426041))) (.fork (.leaf (1164008312641)) (.leaf (2445628282245283905201834241))))
def l5DataPart3 : Table Int := (.fork (.fork (.leaf (25991707)) (.leaf (134630475366384395598235))) (.fork (.leaf (7292690453513857)) (.leaf (1))))
def l5DataPart4 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-9067678784))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3397136))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (472))) (.fork (.leaf (0)) (.leaf (23188545082192))))
def l5DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-83172536))) (.fork (.leaf (8)) (.leaf (1))))
def l5DataPart8 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart2 l5DataPart3)) (.fork (.fork l5DataPart4 l5DataPart5) (.fork l5DataPart6 l5DataPart7)))
def l5DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-944))))
def l5DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-78501858712))) (.fork (.leaf (-408)) (.leaf (7998391413679127704))))
def l5DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1459674464761776))) (.fork (.leaf (-1440648)) (.leaf (1))))
def l5DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-19987966911568))) (.fork (.leaf (64)) (.leaf (144315624068739203136))))
def l5DataPart15 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (10745902057050992))) (.fork (.leaf (-65457528)) (.leaf (1))))
def l5DataPart16 : Table Int := (.fork (.fork (.fork l5DataPart9 l5DataPart10) (.fork l5DataPart9 l5DataPart11)) (.fork (.fork l5DataPart12 l5DataPart13) (.fork l5DataPart14 l5DataPart15)))
def l5DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1706760))) (.fork (.leaf (0)) (.leaf (-1514097167216560))))
def l5DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (77345237336))) (.fork (.leaf (-792)) (.leaf (1))))
def l5DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-55479032))) (.fork (.leaf (0)) (.leaf (3574800828292288))))
def l5DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7245771530504))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart21 : Table Int := (.fork (.fork (.fork (.leaf (0)) l5DataPart10) (.fork (.leaf (0)) l5DataPart10)) (.fork (.fork l5DataPart17 l5DataPart18) (.fork l5DataPart19 l5DataPart20)))
def l5DataPart22 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1874888))))
def l5DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-256))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (81862840))))
def l5DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-752))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (14678977612352))) (.fork (.leaf (133824)) (.leaf (906490324484096603960))))
def l5DataPart27 : Table Int := (.fork (.fork (.leaf (536)) (.leaf (-13540784684075373552))) (.fork (.leaf (18149330112)) (.leaf (1))))
def l5DataPart28 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-3371674580572352))) (.fork (.leaf (-83547320)) (.leaf (2636229375447457750291016))))
def l5DataPart29 : Table Int := (.fork (.fork (.leaf (256)) (.leaf (-425486809879757073520))) (.fork (.leaf (-121967462080)) (.leaf (1))))
def l5DataPart30 : Table Int := (.fork (.fork (.fork l5DataPart22 l5DataPart23) (.fork l5DataPart24 l5DataPart25)) (.fork (.fork l5DataPart26 l5DataPart27) (.fork l5DataPart28 l5DataPart29)))
def l5DataPart31 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (478519363456))))
def l5DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-184879088))) (.fork (.leaf (16)) (.leaf (1))))
def l5DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2090312))) (.fork (.leaf (0)) (.leaf (1008276905822576))))
def l5DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-57955655896))) (.fork (.leaf (944)) (.leaf (1))))
def l5DataPart35 : Table Int := (.fork (.fork (.fork (.leaf (0)) l5DataPart10) (.fork (.leaf (0)) l5DataPart10)) (.fork (.fork l5DataPart31 l5DataPart32) (.fork l5DataPart33 l5DataPart34)))
def l5DataPart36 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (472))))
def l5DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1922184))))
def l5DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (280))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8459229976392))) (.fork (.leaf (-64)) (.leaf (-250008894085669471536))))
def l5DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-7121746189737592))) (.fork (.leaf (141756400)) (.leaf (1))))
def l5DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (329702147197312))) (.fork (.leaf (-3271504)) (.leaf (20515576814435541238792))))
def l5DataPart42 : Table Int := (.fork (.fork (.leaf (-1200)) (.leaf (-16415495559294959920))) (.fork (.leaf (-58447488728)) (.leaf (1))))
def l5DataPart43 : Table Int := (.fork (.fork (.fork l5DataPart36 l5DataPart11) (.fork l5DataPart37 l5DataPart38)) (.fork (.fork l5DataPart39 l5DataPart40) (.fork l5DataPart41 l5DataPart42)))
def l5DataPart44 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-8))))
def l5DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-101819832))) (.fork (.leaf (-8)) (.leaf (-7571263304829944))))
def l5DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-21351719866128))) (.fork (.leaf (-152)) (.leaf (1))))
def l5DataPart47 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-56755085016))) (.fork (.leaf (-536)) (.leaf (-8464925304004704856))))
def l5DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1108306301580824))) (.fork (.leaf (-275840)) (.leaf (1))))
def l5DataPart49 : Table Int := (.fork (.fork (.fork l5DataPart44 l5DataPart10) (.fork (.leaf (0)) l5DataPart10)) (.fork (.fork l5DataPart45 l5DataPart46) (.fork l5DataPart47 l5DataPart48)))
def l5DataPart50 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (139139632))))
def l5DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (256))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart52 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (944))) (.fork (.leaf (0)) (.leaf (147301359344))))
def l5DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1616968))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart54 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (-807934439553664))) (.fork (.leaf (-92927608)) (.leaf (-2296778538983868069835400))))
def l5DataPart55 : Table Int := (.fork (.fork (.leaf (408)) (.leaf (-33107597471126449192))) (.fork (.leaf (17670651118416)) (.leaf (1))))
def l5DataPart56 : Table Int := (.fork (.fork (.leaf (792)) (.leaf (-6357046201709002776))) (.fork (.leaf (-153480332592)) (.leaf (171349069546882777290952576))))
def l5DataPart57 : Table Int := (.fork (.fork (.leaf (3705744)) (.leaf (7713021202501353948616))) (.fork (.leaf (-1382289227461296)) (.leaf (1))))
def l5DataPart58 : Table Int := (.fork (.fork (.fork l5DataPart50 l5DataPart51) (.fork l5DataPart52 l5DataPart53)) (.fork (.fork l5DataPart54 l5DataPart55) (.fork l5DataPart56 l5DataPart57)))
def l5DataPart59 : Table Int := (.fork (.fork (.fork l5DataPart8 l5DataPart16) (.fork l5DataPart21 l5DataPart30)) (.fork (.fork l5DataPart35 l5DataPart43) (.fork l5DataPart49 l5DataPart58)))
def l5DataTree : Table Int := l5DataPart59
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*15+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-4448450293800346758267382172543607879869141075026433248454804413354551502034415637890197798182584767016797339061400529942275736834901799893100153428949920924466662372131664934392532781609793645)) (.leaf (-2076711210951670197218961894964248129394696681987028906287454336841594932583048078710252395088082758384628254467604584913164433769296132673709437954298696505750565))) (.fork (.leaf (-20757294965987588393782223580691882586618495086097083642686572207145193039074453056350169810912134047514999857668913223852190465498429884931999118232273876110627530512811575308405)) (.leaf (-18890906569438209882695296758650306050719618172848085157011184899151691501628501513349148085432333308444164492092880281575567644965833165282874941))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-781381283009223675865913210797178360536480532795288915926624184185391877086019499360685968718741540210325276173171931013495023707678688617556622438265090256372032925486181264446890548501989)) (.leaf (-6759786291373923001128427999485562974356375051650616590984166550235126201871970841287979284948889521177682886622074295420879750723806683697160033844699005))) (.fork (.leaf (-2834859544280814636583916642769113904148266431874011056384048715717724684600757353747319644201045562630470806404116988050487435237576210913070257996579247040456113879165)) (.leaf (-31826184351232855014578322477639652677641506326964177284014005188607023491398387781419943129327203918114814780755683401213256653824168068213245021688356011394072658217866461201029152444493288567965))))
def d5Part2 : Table Int := (.fork (.fork (.leaf (-761590531381672103795134766742613915403037335221097970973258759348493665816540941258380037353635467731004509341106065732284837670758739923489154841456928766387033448404667853859361886938845)) (.leaf (-4422129780194660610852410449505495665028706791762988892459886709833847805454170856703104593360085467889909983164806145201092909459132047488310901164627273245))) (.fork (.leaf (-28377533976527191476047760672942873481237341254819708084432774550241136428390677898449779147386953477547813274890313414183584887304028991845438506666368265782716110996895445)) (.leaf (-3119801668155153866342812308318212787705535473583484100570922190838281701715739602769648136423550720869839661936404656152741543135385440448205))))
def d5Part3 : Table Int := (.fork (.fork (.leaf (-53748490668108213732905536086467098643439397262624138840469882773061470521738186515205013747451051345197879082270057918737493438047482103514717357858097893844359480907301998873072421)) (.leaf (-1169781248193234424678469678575277757906743962753604692993652300693614389776081233547662295763921229818370874552010382661745023335268478137768354672901))) (.fork (.leaf (-452480479700409272964588729126318941914878029873156321865570888555806242897623856616123615309267548495175449085632734352315318220512047523858830339800961728229891645)) (.leaf (-31826184351232855014578322477639652677641506326964177284014005188607023491398387781419943129327203918114814780755683401213256653824168068213245021688356011394072658217866461201029152444493288567965))))
def d5Tree : Table Int := (.fork (.fork d5Part0 d5Part1) (.fork d5Part2 d5Part3))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l5 d5 i k=
  298046169684623232803914605560421727951232452026771027646471895694754950636305847738643252478233179390125421717113835506132474367938420592837710279739644701939266378932821550604299696367856174215*(8*coeff task 14 i k-(if i=k then (99) else 0)))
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l5 d5 (99) 8 298046169684623232803914605560421727951232452026771027646471895694754950636305847738643252478233179390125421717113835506132474367938420592837710279739644701939266378932821550604299696367856174215
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts22
