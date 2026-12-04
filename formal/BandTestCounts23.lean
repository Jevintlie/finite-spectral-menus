import IntegerLDL

namespace SpectralMenus.BandTestCounts23
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (2)) (.leaf (-1))))
def taskDataPart1 : Table Int := (.fork (.leaf (1)) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (-1))) (.fork (.leaf (0)) (.leaf (2))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (-1)) (.leaf (0))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.leaf (0)))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.leaf (0)))
def taskDataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-3)) (.leaf (0))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.leaf (0)))
def taskDataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.leaf (-2)))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (2))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart14 : Table Int := (.fork (.fork (.fork taskDataPart9 (.leaf (0))) (.fork taskDataPart9 taskDataPart10)) (.fork (.fork (.leaf (0)) taskDataPart11) (.fork taskDataPart12 taskDataPart13)))
def taskDataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart16 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart17 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-4)) (.leaf (-2))))
def taskDataPart18 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.fork taskDataPart9 (.leaf (0)))) (.fork (.fork taskDataPart15 taskDataPart16) (.fork taskDataPart17 taskDataPart18)))
def taskDataPart20 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5))) (.leaf (0)))
def taskDataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.leaf (2)))
def taskDataPart23 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (-1))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart24 : Table Int := (.fork (.fork (.leaf (-3)) (.leaf (-2))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart25 : Table Int := (.fork (.fork (.fork taskDataPart20 taskDataPart5) (.fork taskDataPart21 taskDataPart5)) (.fork (.fork taskDataPart22 taskDataPart23) (.fork taskDataPart24 taskDataPart4)))
def taskDataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (-4)) (.leaf (0))))
def taskDataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart29 : Table Int := (.fork (.leaf (0)) (.fork (.fork taskDataPart26 taskDataPart27) (.fork taskDataPart15 taskDataPart28)))
def taskDataPart30 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2))))
def taskDataPart31 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5))) (.leaf (0)))
def taskDataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (2)) (.leaf (-2))))
def taskDataPart33 : Table Int := (.fork (.fork (.leaf (-4)) (.leaf (1))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart34 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (2))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart35 : Table Int := (.fork (.fork (.fork taskDataPart30 taskDataPart31) (.fork taskDataPart9 (.leaf (0)))) (.fork (.fork taskDataPart32 taskDataPart33) (.fork taskDataPart12 taskDataPart34)))
def taskDataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (3)) (.leaf (-2))))
def taskDataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart38 : Table Int := (.fork (.fork (.fork taskDataPart30 (.leaf (0))) (.fork taskDataPart9 (.leaf (0)))) (.fork (.fork taskDataPart36 taskDataPart37) (.fork taskDataPart15 taskDataPart10)))
def taskDataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4))) (.leaf (0)))
def taskDataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (0)) (.leaf (2))))
def taskDataPart41 : Table Int := (.fork (.fork (.leaf (-4)) (.leaf (2))) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart42 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (2))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart43 : Table Int := (.fork (.leaf (-2)) (.fork (.leaf (1)) (.leaf (-1))))
def taskDataPart44 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (1))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart45 : Table Int := (.fork (.fork (.fork taskDataPart39 taskDataPart4) (.fork taskDataPart40 taskDataPart4)) (.fork (.fork taskDataPart41 taskDataPart42) (.fork taskDataPart43 taskDataPart44)))
def taskDataPart46 : Table Int := (.fork (.fork (.fork taskDataPart8 taskDataPart14) (.fork taskDataPart19 taskDataPart25)) (.fork (.fork taskDataPart29 taskDataPart35) (.fork taskDataPart38 taskDataPart45)))
def taskDataTree : Table Int := taskDataPart46
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*15+j)
noncomputable def H := matrix 15 14 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (81)) (.leaf (24388808202473))) (.fork (.leaf (438296489)) (.leaf (2520519815599454594669))))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (39333)) (.leaf (413070480962966309))) (.fork (.leaf (918499659073)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.fork (.leaf (3905)) (.leaf (78558382988583))) (.fork (.leaf (41292456529)) (.leaf (82389975750027255676603))))
def l0DataPart3 : Table Int := (.fork (.fork (.leaf (9269353)) (.leaf (17485809847788264557))) (.fork (.leaf (4275002093233)) (.leaf (1))))
def l0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1360))) (.fork (.leaf (0)) (.leaf (-4356477584))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2153096))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-17680))) (.fork (.leaf (0)) (.leaf (-1368593990352))))
def l0DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (275704976))) (.fork (.leaf (-8)) (.leaf (1))))
def l0DataPart8 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart2 l0DataPart3)) (.fork (.fork l0DataPart4 l0DataPart5) (.fork l0DataPart6 l0DataPart7)))
def l0DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1424))))
def l0DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2176))))
def l0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1151719752))) (.fork (.leaf (0)) (.leaf (5560366251313408))))
def l0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-15974417756816))) (.fork (.leaf (1660360)) (.leaf (1))))
def l0DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1216665565440))) (.fork (.leaf (-11984)) (.leaf (201861438211286208))))
def l0DataPart16 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (685426061785160))) (.fork (.leaf (-141778448)) (.leaf (1))))
def l0DataPart17 : Table Int := (.fork (.fork (.fork l0DataPart9 l0DataPart10) (.fork l0DataPart11 l0DataPart12)) (.fork (.fork l0DataPart13 l0DataPart14) (.fork l0DataPart15 l0DataPart16)))
def l0DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3885200))) (.fork (.leaf (0)) (.leaf (40090407497864))))
def l0DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5348514120))) (.fork (.leaf (1360)) (.leaf (1))))
def l0DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-310399248))) (.fork (.leaf (16)) (.leaf (-321291498026120))))
def l0DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1260613704000))) (.fork (.leaf (-3520)) (.leaf (1))))
def l0DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l0DataPart10) (.fork (.leaf (0)) l0DataPart10)) (.fork (.fork l0DataPart18 l0DataPart19) (.fork l0DataPart20 l0DataPart21)))
def l0DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3889296))))
def l0DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1424))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (-240020496))))
def l0DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (15504))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8839995380112))) (.fork (.leaf (2820880)) (.leaf (-12883633530383763696))))
def l0DataPart28 : Table Int := (.fork (.fork (.leaf (-648)) (.leaf (-3016128576706128))) (.fork (.leaf (-654667832)) (.leaf (1))))
def l0DataPart29 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-478485500829880))) (.fork (.leaf (-225219600)) (.leaf (3754301809977394328))))
def l0DataPart30 : Table Int := (.fork (.fork (.leaf (-6016)) (.leaf (-580769233585307864))) (.fork (.leaf (262350854536)) (.leaf (1))))
def l0DataPart31 : Table Int := (.fork (.fork (.fork l0DataPart23 l0DataPart24) (.fork l0DataPart25 l0DataPart26)) (.fork (.fork l0DataPart27 l0DataPart28) (.fork l0DataPart29 l0DataPart30)))
def l0DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-7312))) (.fork (.leaf (0)) (.leaf (-1102088129936))))
def l0DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (53157688))) (.fork (.leaf (-8)) (.leaf (1))))
def l0DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3233680))) (.fork (.leaf (0)) (.leaf (23813296206192))))
def l0DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-14026577040))) (.fork (.leaf (-1232)) (.leaf (1))))
def l0DataPart36 : Table Int := (.fork (.fork (.fork (.leaf (0)) l0DataPart10) (.fork (.leaf (0)) l0DataPart10)) (.fork (.fork l0DataPart32 l0DataPart33) (.fork l0DataPart34 l0DataPart35)))
def l0DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (6480))))
def l0DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart39 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3350992))))
def l0DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (712))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (34994543480))) (.fork (.leaf (12496)) (.leaf (380213264546912680))))
def l0DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (256375810305160))) (.fork (.leaf (-14728336)) (.leaf (1))))
def l0DataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (39136921638392))) (.fork (.leaf (-2624720)) (.leaf (-23216898015566243048))))
def l0DataPart44 : Table Int := (.fork (.fork (.leaf (-1424)) (.leaf (-8383553800410192))) (.fork (.leaf (-103369984)) (.leaf (1))))
def l0DataPart45 : Table Int := (.fork (.fork (.fork l0DataPart37 l0DataPart38) (.fork l0DataPart39 l0DataPart40)) (.fork (.fork l0DataPart41 l0DataPart42) (.fork l0DataPart43 l0DataPart44)))
def l0DataPart46 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (16))))
def l0DataPart47 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-648))))
def l0DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128526976))) (.fork (.leaf (0)) (.leaf (-485677200222592))))
def l0DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-311210568464))) (.fork (.leaf (17680)) (.leaf (1))))
def l0DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4310239416))) (.fork (.leaf (520)) (.leaf (3069220523097712))))
def l0DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-51446645101256))) (.fork (.leaf (2742032)) (.leaf (1))))
def l0DataPart52 : Table Int := (.fork (.fork (.fork l0DataPart46 l0DataPart10) (.fork l0DataPart47 l0DataPart10)) (.fork (.fork l0DataPart48 l0DataPart49) (.fork l0DataPart50 l0DataPart51)))
def l0DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (-147430144))))
def l0DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-232))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart55 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1360))) (.fork (.leaf (0)) (.leaf (-2441121168))))
def l0DataPart56 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3029328))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart57 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-34610761063920))) (.fork (.leaf (73797888)) (.leaf (-1659682481024395925352))))
def l0DataPart58 : Table Int := (.fork (.fork (.leaf (4072)) (.leaf (-208898960566606488))) (.fork (.leaf (991942203792)) (.leaf (1))))
def l0DataPart59 : Table Int := (.fork (.fork (.leaf (-1360)) (.leaf (5925456191996688))) (.fork (.leaf (5709891072)) (.leaf (-54316714293681440785688))))
def l0DataPart60 : Table Int := (.fork (.fork (.leaf (-3563536)) (.leaf (33478356511507546368))) (.fork (.leaf (11624768373456)) (.leaf (1))))
def l0DataPart61 : Table Int := (.fork (.fork (.fork l0DataPart53 l0DataPart54) (.fork l0DataPart55 l0DataPart56)) (.fork (.fork l0DataPart57 l0DataPart58) (.fork l0DataPart59 l0DataPart60)))
def l0DataPart62 : Table Int := (.fork (.fork (.fork l0DataPart8 l0DataPart17) (.fork l0DataPart22 l0DataPart31)) (.fork (.fork l0DataPart36 l0DataPart45) (.fork l0DataPart52 l0DataPart61)))
def l0DataTree : Table Int := l0DataPart62
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*15+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (14467978644279982689153438458093340773577683106124186399468632838587506875102969115435065595095315945917552805498273064196053075250784867906109131001691777774092885)) (.leaf (11239991113090967934044526037326971233128414614546460890790345830036320590673605847462838554362662702125050410554819001609927453317952833965))) (.fork (.leaf (288453268726084119870578637966375744163312450042555375378877796347906736415929367078854898339721589830953573854398090764164314530334781209552697566805)) (.leaf (26589918767629319498799896412788936385773969163429995574465654114423352605791150845458735433957848263287960276710971112284445))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (38149141746128817032383383284565930835861887225440009155125197297639419551603673012862084516766524550376952365892034508980147255593082978135272493774048259845)) (.leaf (108342146771341320472914358993182013451982922916914455649968549870675833330103686138306738257780475034552954733760086737629379851954565))) (.fork (.leaf (30898909917964313039707436605889517364439829462009700154167247658318182512375263459438750423809286636939671668756496653794582446967136691126805)) (.leaf (-95846982910083222612998091090528797584863934923038186152076527628590915767297308457350230741510414405146023749143937537834953479649775284977309676294253892453203641075))))
def d0Part2 : Table Int := (.fork (.fork (.leaf (3704988129136999408233915098103288290288779284538844148391455272365558738822783384234331778513525210222164610883040477386953412356154895750604130858307753591317)) (.leaf (-611659554440772064769163145286069703641978037133952876919819470201503794456126888414864959823738123048074253428655233651803141906448834715))) (.fork (.leaf (64752145950631970326259968817984946174511785455981990759277043887951400473512965080888537138598808255569720422335847555384340049581609022733831885)) (.leaf (9405397100928040589513751855444792513453719603081923667779760959555316837353476933229922779134730394149415984349251534925))))
def d0Part3 : Table Int := (.fork (.fork (.leaf (642859964524527355950116957359289089169613756711361562131742724426535199809576107912715979369750093104543538211602879974761884818027704974093614034065413)) (.leaf (162249350262814402492744851256609804253874053892789533363680705506072829022672240319508138468348429389054260916342578878974142245))) (.fork (.leaf (298454098209838829073662100252111603302829144352105422456511323325406722393322534594640397536917435707143228165408094316132226654195963430965)) (.leaf (-95846982910083222612998091090528797584863934923038186152076527628590915767297308457350230741510414405146023749143937537834953479649775284977309676294253892453203641075))))
def d0Tree : Table Int := (.fork (.fork d0Part0 d0Part1) (.fork d0Part2 d0Part3))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l0 d0 i k=
  1171906270186678597821428515105560602659792331596059098356959259925588056883340498350240313202720591619321777245360118199880299095313574300394839611137033999701523685*(8*coeff task 14 i k-(if i=k then (-81) else 0)))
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
theorem count0 : (Finset.univ.filter fun i => sym.eigenvalues i<((-81:ℝ)/8)).card=2 := by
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l0 d0 (-81) 8 1171906270186678597821428515105560602659792331596059098356959259925588056883340498350240313202720591619321777245360118199880299095313574300394839611137033999701523685
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (27)) (.leaf (1233754411091))) (.fork (.leaf (5872643)) (.leaf (5393453652021692399))))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (9237)) (.leaf (734262108531359))) (.fork (.leaf (6460053437)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.fork (.leaf (199)) (.leaf (72629278993569))) (.fork (.leaf (198552217)) (.leaf (453700343042305503023))))
def l1DataPart3 : Table Int := (.fork (.fork (.leaf (121321)) (.leaf (251596380742917485))) (.fork (.leaf (72214667761)) (.leaf (1))))
def l1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-496))) (.fork (.leaf (0)) (.leaf (-190220336))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-171496))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5456))) (.fork (.leaf (0)) (.leaf (-377002800))))
def l1DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1963888))) (.fork (.leaf (-8)) (.leaf (1))))
def l1DataPart8 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart2 l1DataPart3)) (.fork (.fork l1DataPart4 l1DataPart5) (.fork l1DataPart6 l1DataPart7)))
def l1DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (560))))
def l1DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3968))))
def l1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (129610776))) (.fork (.leaf (0)) (.leaf (-28259085607168))))
def l1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (223800810832))) (.fork (.leaf (-42152)) (.leaf (1))))
def l1DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1900943616))) (.fork (.leaf (-5744)) (.leaf (-1960831562558400))))
def l1DataPart16 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (-1046539664440))) (.fork (.leaf (-2964752)) (.leaf (1))))
def l1DataPart17 : Table Int := (.fork (.fork (.fork l1DataPart9 l1DataPart10) (.fork l1DataPart11 l1DataPart12)) (.fork (.fork l1DataPart13 l1DataPart14) (.fork l1DataPart15 l1DataPart16)))
def l1DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-293968))) (.fork (.leaf (0)) (.leaf (-144047139688))))
def l1DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (13224936))) (.fork (.leaf (-496)) (.leaf (1))))
def l1DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2914800))) (.fork (.leaf (16)) (.leaf (-754474667144))))
def l1DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1327963584))) (.fork (.leaf (7232)) (.leaf (1))))
def l1DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l1DataPart10) (.fork (.leaf (0)) l1DataPart10)) (.fork (.fork l1DataPart18 l1DataPart19) (.fork l1DataPart20 l1DataPart21)))
def l1DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (289872))))
def l1DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-560))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (2224368))))
def l1DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1488))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (70786505136))) (.fork (.leaf (-58832)) (.leaf (112503771808878768))))
def l1DataPart28 : Table Int := (.fork (.fork (.leaf (216)) (.leaf (114544819439856))) (.fork (.leaf (-23260520)) (.leaf (1))))
def l1DataPart29 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (3157194197192))) (.fork (.leaf (-227088)) (.leaf (-4318662998272238440))))
def l1DataPart30 : Table Int := (.fork (.fork (.leaf (9344)) (.leaf (-1461901502908952))) (.fork (.leaf (-6343153096)) (.leaf (1))))
def l1DataPart31 : Table Int := (.fork (.fork (.fork l1DataPart23 l1DataPart24) (.fork l1DataPart25 l1DataPart26)) (.fork (.fork l1DataPart27 l1DataPart28) (.fork l1DataPart29 l1DataPart30)))
def l1DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-11824))) (.fork (.leaf (0)) (.leaf (-3700621552))))
def l1DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3887048))) (.fork (.leaf (-8)) (.leaf (1))))
def l1DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (116048))) (.fork (.leaf (0)) (.leaf (107621164368))))
def l1DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-104999472))) (.fork (.leaf (368)) (.leaf (1))))
def l1DataPart36 : Table Int := (.fork (.fork (.fork (.leaf (0)) l1DataPart10) (.fork (.leaf (0)) l1DataPart10)) (.fork (.fork l1DataPart32 l1DataPart33) (.fork l1DataPart34 l1DataPart35)))
def l1DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (12528))))
def l1DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart39 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (178448))))
def l1DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-280))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8734492360))) (.fork (.leaf (3184)) (.leaf (-1271071175656088))))
def l1DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (29284546696))) (.fork (.leaf (-5189776)) (.leaf (1))))
def l1DataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (106717428200))) (.fork (.leaf (19984)) (.leaf (201113775470825800))))
def l1DataPart44 : Table Int := (.fork (.fork (.leaf (560)) (.leaf (60218077404912))) (.fork (.leaf (-127423744)) (.leaf (1))))
def l1DataPart45 : Table Int := (.fork (.fork (.fork l1DataPart37 l1DataPart38) (.fork l1DataPart39 l1DataPart40)) (.fork (.fork l1DataPart41 l1DataPart42) (.fork l1DataPart43 l1DataPart44)))
def l1DataPart46 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (16))))
def l1DataPart47 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (216))))
def l1DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4798592))) (.fork (.leaf (0)) (.leaf (-2218132355200))))
def l1DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7215648656))) (.fork (.leaf (-5456)) (.leaf (1))))
def l1DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-60338712))) (.fork (.leaf (-88)) (.leaf (28465101387824))))
def l1DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (22595368))) (.fork (.leaf (-82384)) (.leaf (1))))
def l1DataPart52 : Table Int := (.fork (.fork (.fork l1DataPart46 l1DataPart10) (.fork l1DataPart47 l1DataPart10)) (.fork (.fork l1DataPart48 l1DataPart49) (.fork l1DataPart50 l1DataPart51)))
def l1DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (4509440))))
def l1DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-10936))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart55 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (496))) (.fork (.leaf (0)) (.leaf (-129878832))))
def l1DataPart56 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-85392))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart57 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (604285236240))) (.fork (.leaf (-3243264)) (.leaf (-3138467460314586984))))
def l1DataPart58 : Table Int := (.fork (.fork (.leaf (5560)) (.leaf (-2548684765220184))) (.fork (.leaf (-2051214096)) (.leaf (1))))
def l1DataPart59 : Table Int := (.fork (.fork (.leaf (496)) (.leaf (-57480827852208))) (.fork (.leaf (46198272)) (.leaf (-580025332794426504616))))
def l1DataPart60 : Table Int := (.fork (.fork (.leaf (200912)) (.leaf (106204880869431552))) (.fork (.leaf (63119474928)) (.leaf (1))))
def l1DataPart61 : Table Int := (.fork (.fork (.fork l1DataPart53 l1DataPart54) (.fork l1DataPart55 l1DataPart56)) (.fork (.fork l1DataPart57 l1DataPart58) (.fork l1DataPart59 l1DataPart60)))
def l1DataPart62 : Table Int := (.fork (.fork (.fork l1DataPart8 l1DataPart17) (.fork l1DataPart22 l1DataPart31)) (.fork (.fork l1DataPart36 l1DataPart45) (.fork l1DataPart52 l1DataPart61)))
def l1DataTree : Table Int := l1DataPart62
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*15+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (1210606038764225654458344706030277895152235239620442933921109173928881951383251230579639429799563810725055834331553764395966915519831483706455)) (.leaf (366870223372206459098032924830985808974854478109553172927636963081322220740960909169789839834611446087747314728453895535))) (.fork (.leaf (45877212045959967502987294845587446784444235077322718113903818793049943316880140499636713505084380853634989971720072207408852247095)) (.leaf (24087695897154032349408650927667963322310859122525580410408365453957950054881202043574531720794731315952719))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (17782080831043869705991964294144481838177763054610477534293720250097413933012351584516859823959149917377570719763128535767016700388077695)) (.leaf (-1838759818968304232132275904126163397481711349481247245152368218202363197431718425942053874606644201273409409616505))) (.fork (.leaf (-25483304811725721445573043170004085523810510904630957960350129316205917074815759481682164001644135021795699876873595066872665)) (.leaf (-869269419239439973997994307464605044912579400049072445475116555620412489222284130563881261131134810202465198115839018016255563611238894688916585))))
def d1Part2 : Table Int := (.fork (.fork (.leaf (-6083447430976008313861028673518984397749925827238406703121151627783326388860558947636379044218913621733948916238963640180738268943876802545)) (.leaf (364775909376349727476462880661528528443180856943692444394740158354639331525979775189954006786938680547844048412464415))) (.fork (.leaf (28032269428791667521042696783191872550763606149086058728303825485824780154165770536606124721087058773782670068897044248440949735)) (.leaf (4452554937856030794112329203902847756263312830798044523197334263688141945479518706710711330776880554735))))
def d1Part3 : Table Int := (.fork (.fork (.leaf (-29167531469224042593552648713205066606748830358037644178043787388575641254765934713024580286742368044758422476181885894590683586330705)) (.leaf (176933917596736344961371381427838720270690170558596197569560753232556940439856482768000572554286031405609075359))) (.fork (.leaf (-70065636576776849971707128807668587008431244508833298346985055403132326317299553346438673673371698690918519749331334589505)) (.leaf (-869269419239439973997994307464605044912579400049072445475116555620412489222284130563881261131134810202465198115839018016255563611238894688916585))))
def d1Tree : Table Int := (.fork (.fork d1Part0 d1Part1) (.fork d1Part2 d1Part3))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l1 d1 i k=
  32686363046634092670375307062817503169110351469751959215869947696079812687347783225650264604588222889576507526951951638691106719035450060074285*(8*coeff task 14 i k-(if i=k then (-27) else 0)))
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l1 d1 (-27) 8 32686363046634092670375307062817503169110351469751959215869947696079812687347783225650264604588222889576507526951951638691106719035450060074285
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (11544179511833))) (.fork (.leaf (1662489)) (.leaf (3049240230451756771))))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (373)) (.leaf (19950198036198367))) (.fork (.leaf (7616260113)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.fork (.leaf (95)) (.leaf (182139945562823))) (.fork (.leaf (143218289)) (.leaf (186779998207421946853))))
def l2DataPart3 : Table Int := (.fork (.fork (.leaf (35927)) (.leaf (276377971274017671))) (.fork (.leaf (182954992709)) (.leaf (1))))
def l2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-80))) (.fork (.leaf (0)) (.leaf (21497456))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (9464))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (240))) (.fork (.leaf (0)) (.leaf (-2576943312))))
def l2DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-606064))) (.fork (.leaf (-8)) (.leaf (1))))
def l2DataPart8 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart2 l2DataPart3)) (.fork (.fork l2DataPart4 l2DataPart5) (.fork l2DataPart6 l2DataPart7)))
def l2DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (144))))
def l2DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-128))))
def l2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-36205368))) (.fork (.leaf (0)) (.leaf (315262367516928))))
def l2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (81773708592))) (.fork (.leaf (-20040)) (.leaf (1))))
def l2DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2475882240))) (.fork (.leaf (816)) (.leaf (-4311838848755136))))
def l2DataPart16 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (-9843168561080))) (.fork (.leaf (-625168)) (.leaf (1))))
def l2DataPart17 : Table Int := (.fork (.fork (.fork l2DataPart9 l2DataPart10) (.fork l2DataPart11 l2DataPart12)) (.fork (.fork l2DataPart13 l2DataPart14) (.fork l2DataPart15 l2DataPart16)))
def l2DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (9840))) (.fork (.leaf (0)) (.leaf (-211043545688))))
def l2DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-48860360))) (.fork (.leaf (-80)) (.leaf (1))))
def l2DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (348912))) (.fork (.leaf (16)) (.leaf (4710798309240))))
def l2DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-7502985920))) (.fork (.leaf (-448)) (.leaf (1))))
def l2DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l2DataPart10) (.fork (.leaf (0)) l2DataPart10)) (.fork (.fork l2DataPart18 l2DataPart19) (.fork l2DataPart20 l2DataPart21)))
def l2DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-5744))))
def l2DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-144))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (51184))))
def l2DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-368))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (62312850896))) (.fork (.leaf (-52240)) (.leaf (-1237243305659841488))))
def l2DataPart28 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-404816154437968))) (.fork (.leaf (68723528)) (.leaf (1))))
def l2DataPart29 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-7741196005560))) (.fork (.leaf (2072560)) (.leaf (3149164362331840872))))
def l2DataPart30 : Table Int := (.fork (.fork (.leaf (128)) (.leaf (-2902155494082952))) (.fork (.leaf (-1900090744)) (.leaf (1))))
def l2DataPart31 : Table Int := (.fork (.fork (.fork l2DataPart23 l2DataPart24) (.fork l2DataPart25 l2DataPart26)) (.fork (.fork l2DataPart27 l2DataPart28) (.fork l2DataPart29 l2DataPart30)))
def l2DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (368))) (.fork (.leaf (0)) (.leaf (-7672547216))))
def l2DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1168072))) (.fork (.leaf (-8)) (.leaf (1))))
def l2DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (34960))) (.fork (.leaf (0)) (.leaf (-13058909904))))
def l2DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (47613040))) (.fork (.leaf (-48)) (.leaf (1))))
def l2DataPart36 : Table Int := (.fork (.fork (.fork (.leaf (0)) l2DataPart10) (.fork (.leaf (0)) l2DataPart10)) (.fork (.fork l2DataPart32 l2DataPart33) (.fork l2DataPart34 l2DataPart35)))
def l2DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-176))))
def l2DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart39 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (19152))))
def l2DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-72))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5010700920))) (.fork (.leaf (-304)) (.leaf (12894575227063800))))
def l2DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (13675655389320))) (.fork (.leaf (667504)) (.leaf (1))))
def l2DataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (56271014616))) (.fork (.leaf (71120)) (.leaf (-48022527051381304))))
def l2DataPart44 : Table Int := (.fork (.fork (.leaf (144)) (.leaf (-115636136552272))) (.fork (.leaf (92091136)) (.leaf (1))))
def l2DataPart45 : Table Int := (.fork (.fork (.fork l2DataPart37 l2DataPart38) (.fork l2DataPart39 l2DataPart40)) (.fork (.fork l2DataPart41 l2DataPart42) (.fork l2DataPart43 l2DataPart44)))
def l2DataPart46 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (16))))
def l2DataPart47 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8))))
def l2DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-568704))) (.fork (.leaf (0)) (.leaf (-20248677613952))))
def l2DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1057215216))) (.fork (.leaf (-240)) (.leaf (1))))
def l2DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-69282504))) (.fork (.leaf (120)) (.leaf (-154026005157008))))
def l2DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-109290853608))) (.fork (.leaf (-55312)) (.leaf (1))))
def l2DataPart52 : Table Int := (.fork (.fork (.fork l2DataPart46 l2DataPart10) (.fork l2DataPart47 l2DataPart10)) (.fork (.fork l2DataPart48 l2DataPart49) (.fork l2DataPart50 l2DataPart51)))
def l2DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (1520896))))
def l2DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (24))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart55 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (80))) (.fork (.leaf (0)) (.leaf (-41350288))))
def l2DataPart56 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-45648))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart57 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (6190556977680))) (.fork (.leaf (663808)) (.leaf (8391130469535563112))))
def l2DataPart58 : Table Int := (.fork (.fork (.leaf (-280)) (.leaf (-12713503839589064))) (.fork (.leaf (7097242512)) (.leaf (1))))
def l2DataPart59 : Table Int := (.fork (.fork (.leaf (80)) (.leaf (311886713452048))) (.fork (.leaf (-112081408)) (.leaf (107855828865486330776))))
def l2DataPart60 : Table Int := (.fork (.fork (.leaf (16656)) (.leaf (-519479534361206016))) (.fork (.leaf (-7441717232)) (.leaf (1))))
def l2DataPart61 : Table Int := (.fork (.fork (.fork l2DataPart53 l2DataPart54) (.fork l2DataPart55 l2DataPart56)) (.fork (.fork l2DataPart57 l2DataPart58) (.fork l2DataPart59 l2DataPart60)))
def l2DataPart62 : Table Int := (.fork (.fork (.fork l2DataPart8 l2DataPart17) (.fork l2DataPart22 l2DataPart31)) (.fork (.fork l2DataPart36 l2DataPart45) (.fork l2DataPart52 l2DataPart61)))
def l2DataTree : Table Int := l2DataPart62
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*15+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (44268729078453838551632967997551388618416575399810879812061973440487433476123954751288348607053310007720846961953240816089534291946058460783295)) (.leaf (-6986641547934825759263923758448901171190197162115599219526721269018579606114375885509425324062753002331978622756514745))) (.fork (.leaf (-741169124881987882924641235403933273157860457921717519524207074848322001459249182474445611797787211500236720132856323074669909091265)) (.leaf (-157588035986510789831614381908165633221862132275485052179101212015895123321861810850183394852749980028154985))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (-6246469462177767539386618879293267760465158092254956936935511985394021938214188620190256611690886130622385630302418627922891814864690060785)) (.leaf (12182730592371726040968194245467964049681451808680655851720615725040060468392245739569428311354289626479834593495))) (.fork (.leaf (40584182765745913545124936333290373878544930141022653461124123414871635185525954305887757272720177197834583894226674718287935)) (.leaf (-39237196354961421039308964067187508893952043948526702794824102409061050546693326761938003454588229965260859082483064814064489450737231435564025))))
def d2Part2 : Table Int := (.fork (.fork (.leaf (-465986621878461458438241768395277774930700793682219787495389194110394036590778471066193143232140105344429968020560429643047729388905878534561)) (.leaf (-21053716956700088076007358024065300489653643139362227467707674944967572284679734914162209410739229257041116371459505))) (.fork (.leaf (185925857204139470412424670597461967338141099226185737520898518610815581984968731044953396245776271964602262803273184747400981895)) (.leaf (129545936696193107323221349328099546287279383537508715823129166111672735749486410193271213909421097200775))))
def d2Part3 : Table Int := (.fork (.fork (.leaf (-660689285391920189541825138233485052739377091061564738507388469521454153289000382907645367674043680139312088266462292596292172919693329)) (.leaf (8028721958817451802574129741615979315654395631362810746210963084562856355961054069195673766080025856711334935))) (.fork (.leaf (-95308640613350558071455122394264385437665712001782326920944059997875978695435680308085741270760624564880787809134092592905)) (.leaf (-39237196354961421039308964067187508893952043948526702794824102409061050546693326761938003454588229965260859082483064814064489450737231435564025))))
def d2Tree : Table Int := (.fork (.fork d2Part0 d2Part1) (.fork d2Part2 d2Part3))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l2 d2 i k=
  44268729078453838551632967997551388618416575399810879812061973440487433476123954751288348607053310007720846961953240816089534291946058460783295*(8*coeff task 14 i k-(if i=k then (-1) else 0)))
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l2 d2 (-1) 8 44268729078453838551632967997551388618416575399810879812061973440487433476123954751288348607053310007720846961953240816089534291946058460783295
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (3)) (.leaf (18250711819061))) (.fork (.leaf (3389093)) (.leaf (5177969903409290951))))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (147)) (.leaf (12559733250713929))) (.fork (.leaf (4225357573)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.fork (.leaf (41)) (.leaf (491832580905471))) (.fork (.leaf (200679817)) (.leaf (675181547867004444817))))
def l3DataPart3 : Table Int := (.fork (.fork (.leaf (3481)) (.leaf (382908279002412995))) (.fork (.leaf (513608688239)) (.leaf (1))))
def l3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (-2351696))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8744))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-304))) (.fork (.leaf (0)) (.leaf (-3481849680))))
def l3DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-669808))) (.fork (.leaf (8)) (.leaf (1))))
def l3DataPart8 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart2 l3DataPart3)) (.fork (.fork l3DataPart4 l3DataPart5) (.fork l3DataPart6 l3DataPart7)))
def l3DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-80))))
def l3DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (128))))
def l3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-25149144))) (.fork (.leaf (0)) (.leaf (239169870108928))))
def l3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (161373852368))) (.fork (.leaf (-152)) (.leaf (1))))
def l3DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2501112576))) (.fork (.leaf (-1904)) (.leaf (-2320502045303360))))
def l3DataPart16 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-6743290465720))) (.fork (.leaf (-2373392)) (.leaf (1))))
def l3DataPart17 : Table Int := (.fork (.fork (.fork l3DataPart9 l3DataPart10) (.fork l3DataPart11 l3DataPart12)) (.fork (.fork l3DataPart13 l3DataPart14) (.fork l3DataPart15 l3DataPart16)))
def l3DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5072))) (.fork (.leaf (0)) (.leaf (-545166908072))))
def l3DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-63521064))) (.fork (.leaf (16)) (.leaf (1))))
def l3DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (457200))) (.fork (.leaf (-16)) (.leaf (6540023289976))))
def l3DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-7784903616))) (.fork (.leaf (1472)) (.leaf (1))))
def l3DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l3DataPart10) (.fork (.leaf (0)) l3DataPart10)) (.fork (.fork l3DataPart18 l3DataPart19) (.fork l3DataPart20 l3DataPart21)))
def l3DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-9168))))
def l3DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (80))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (-363792))))
def l3DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (432))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (186051135024))) (.fork (.leaf (-5552)) (.leaf (357305261088915632))))
def l3DataPart28 : Table Int := (.fork (.fork (.leaf (24)) (.leaf (-502250050722576))) (.fork (.leaf (106446760)) (.leaf (1))))
def l3DataPart29 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-7957074307768))) (.fork (.leaf (3082992)) (.leaf (-7385882651623138840))))
def l3DataPart30 : Table Int := (.fork (.fork (.leaf (-2176)) (.leaf (-2858688078183832))) (.fork (.leaf (-775966904)) (.leaf (1))))
def l3DataPart31 : Table Int := (.fork (.fork (.fork l3DataPart23 l3DataPart24) (.fork l3DataPart25 l3DataPart26)) (.fork (.fork l3DataPart27 l3DataPart28) (.fork l3DataPart29 l3DataPart30)))
def l3DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1616))) (.fork (.leaf (0)) (.leaf (-8789393168))))
def l3DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4008008))) (.fork (.leaf (8)) (.leaf (1))))
def l3DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1328))) (.fork (.leaf (0)) (.leaf (-79582705968))))
def l3DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (39615408))) (.fork (.leaf (112)) (.leaf (1))))
def l3DataPart36 : Table Int := (.fork (.fork (.fork (.leaf (0)) l3DataPart10) (.fork (.leaf (0)) l3DataPart10)) (.fork (.fork l3DataPart32 l3DataPart33) (.fork l3DataPart34 l3DataPart35)))
def l3DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2832))))
def l3DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart39 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2288))))
def l3DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (40))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4303503800))) (.fork (.leaf (-656)) (.leaf (4717611649487592))))
def l3DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (15592714909576))) (.fork (.leaf (-616336)) (.leaf (1))))
def l3DataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (131388457000))) (.fork (.leaf (-2576)) (.leaf (217542272093043720))))
def l3DataPart44 : Table Int := (.fork (.fork (.leaf (-80)) (.leaf (-301564912814352))) (.fork (.leaf (113390336)) (.leaf (1))))
def l3DataPart45 : Table Int := (.fork (.fork (.fork l3DataPart37 l3DataPart38) (.fork l3DataPart39 l3DataPart40)) (.fork (.fork l3DataPart41 l3DataPart42) (.fork l3DataPart43 l3DataPart44)))
def l3DataPart46 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-16))))
def l3DataPart47 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (24))))
def l3DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2421632))) (.fork (.leaf (0)) (.leaf (-17510892730240))))
def l3DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-50642576))) (.fork (.leaf (304)) (.leaf (1))))
def l3DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-101695272))) (.fork (.leaf (-152)) (.leaf (-260137902442064))))
def l3DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-310498403608))) (.fork (.leaf (1616)) (.leaf (1))))
def l3DataPart52 : Table Int := (.fork (.fork (.fork l3DataPart46 l3DataPart10) (.fork l3DataPart47 l3DataPart10)) (.fork (.fork l3DataPart48 l3DataPart49) (.fork l3DataPart50 l3DataPart51)))
def l3DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (4409600))))
def l3DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2504))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart55 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (-75857232))))
def l3DataPart56 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1392))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart57 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (6828455742480))) (.fork (.leaf (1049856)) (.leaf (10378699661120214504))))
def l3DataPart58 : Table Int := (.fork (.fork (.leaf (-200)) (.leaf (-5180113470504024))) (.fork (.leaf (8053410576)) (.leaf (1))))
def l3DataPart59 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (454448373927888))) (.fork (.leaf (-132745728)) (.leaf (557046877253488492696))))
def l3DataPart60 : Table Int := (.fork (.fork (.leaf (-5968)) (.leaf (308588001460516608))) (.fork (.leaf (36765169392)) (.leaf (1))))
def l3DataPart61 : Table Int := (.fork (.fork (.fork l3DataPart53 l3DataPart54) (.fork l3DataPart55 l3DataPart56)) (.fork (.fork l3DataPart57 l3DataPart58) (.fork l3DataPart59 l3DataPart60)))
def l3DataPart62 : Table Int := (.fork (.fork (.fork l3DataPart8 l3DataPart17) (.fork l3DataPart22 l3DataPart31)) (.fork (.fork l3DataPart36 l3DataPart45) (.fork l3DataPart52 l3DataPart61)))
def l3DataTree : Table Int := l3DataPart62
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*15+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (-438948261819766661693560903549449421795422071730506244418036088077746371519860348867365402931640581969919617595633097106116796378003588358245)) (.leaf (-140482562045713725469163154723248225130485713612930158563164947053589694063382310247029977035296758272499248007599965))) (.fork (.leaf (111621300605155990007091546317049745655563231868059911171023776689097322319911976276414867081482154352179331284931285000305022644795)) (.leaf (664171613500877219572988043588073367307454122722390534707647677072605604885091777027154443236939383470003))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (-218490921761954535437312545320781195517880573285468513896483866638997696127357067629350623659353201577859441311912940321611148022898749805)) (.leaf (639525892676883900278565924696478275333192006768611305706377072501942345219149160722464640109227335829864427995))) (.fork (.leaf (1552985585741844586172127250319721273881365928253737171217428435607249433327211135130804690991245266733081000572043570437835)) (.leaf (-81905500782523729262223817761432009607857815275616581350503233839741858493868712471672891165472259017196661309260938496412260689030827086706885))))
def d3Part2 : Table Int := (.fork (.fork (.leaf (-10706055166335772236428314720718278580376148090987957180927709465310887110240496313838180559308306877315112624283734075758946253122038740445)) (.leaf (-146702490265931761428149299890565897983503101329005791900311317486558742912377383755100429712676864607180307584685))) (.fork (.leaf (1936187471242053211632566282087302105856592494962841982192627605668724418836865838970742893943536829615188717273176520218083435)) (.leaf (125554778706704914482965252462230688669830330154315247122003044815186983437072525238591879821629943235))))
def d3Part3 : Table Int := (.fork (.fork (.leaf (-2573435160080475711844244285593803222129590205315773935580533907554985791790186662684106742325044890747554465322732132486658164015756605)) (.leaf (-273816374659935129420016961825161121666877609947833450604036333271442491601480069039220153481063510276764157))) (.fork (.leaf (-606790481327076491662251526375264006300904506284517772962616742048167414963873079074640751700106578169459257391833365005)) (.leaf (-81905500782523729262223817761432009607857815275616581350503233839741858493868712471672891165472259017196661309260938496412260689030827086706885))))
def d3Tree : Table Int := (.fork (.fork d3Part0 d3Part1) (.fork d3Part2 d3Part3))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l3 d3 i k=
  1316844785459299985080682710648348265386266215191518733254108264233239114559581046602096208794921745909758852786899291318350389134010765074735*(8*coeff task 14 i k-(if i=k then (3) else 0)))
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l3 d3 (3) 8 1316844785459299985080682710648348265386266215191518733254108264233239114559581046602096208794921745909758852786899291318350389134010765074735
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (33)) (.leaf (136828250579831))) (.fork (.leaf (236798857)) (.leaf (3348652274951085967))))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (108057)) (.leaf (69879386774565099))) (.fork (.leaf (43790337583)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.fork (.leaf (2081)) (.leaf (6890545032088311))) (.fork (.leaf (441371183)) (.leaf (700115624946794303543))))
def l4DataPart3 : Table Int := (.fork (.fork (.leaf (6714841)) (.leaf (2751402195360358275))) (.fork (.leaf (2995987953839)) (.leaf (1))))
def l4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-464))) (.fork (.leaf (0)) (.leaf (-3085619344))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-401416))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (22736))) (.fork (.leaf (0)) (.leaf (51767409840))))
def l4DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-59203472))) (.fork (.leaf (8)) (.leaf (1))))
def l4DataPart8 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart2 l4DataPart3)) (.fork (.fork l4DataPart4 l4DataPart5) (.fork l4DataPart6 l4DataPart7)))
def l4DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (400))))
def l4DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3712))))
def l4DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1253947464))) (.fork (.leaf (0)) (.leaf (650689529106688))))
def l4DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-665663154832))) (.fork (.leaf (-894152)) (.leaf (1))))
def l4DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (33832033536))) (.fork (.leaf (30736)) (.leaf (19429686485430080))))
def l4DataPart16 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-48350969606200))) (.fork (.leaf (135241232)) (.leaf (1))))
def l4DataPart17 : Table Int := (.fork (.fork (.fork l4DataPart9 l4DataPart10) (.fork l4DataPart11 l4DataPart12)) (.fork (.fork l4DataPart13 l4DataPart14) (.fork l4DataPart15 l4DataPart16)))
def l4DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1107088))) (.fork (.leaf (0)) (.leaf (-573752688632))))
def l4DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2408331336))) (.fork (.leaf (-464)) (.leaf (1))))
def l4DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (49290000))) (.fork (.leaf (-16)) (.leaf (-90307873639304))))
def l4DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (23779579584))) (.fork (.leaf (-4288)) (.leaf (1))))
def l4DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l4DataPart10) (.fork (.leaf (0)) l4DataPart10)) (.fork (.fork l4DataPart18 l4DataPart19) (.fork l4DataPart20 l4DataPart21)))
def l4DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1102992))))
def l4DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-400))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (74663952))))
def l4DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-26448))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-318755247216))) (.fork (.leaf (-2054672)) (.leaf (-1329289003410086768))))
def l4DataPart28 : Table Int := (.fork (.fork (.leaf (264)) (.leaf (-7962877181307696))) (.fork (.leaf (3602223560)) (.leaf (1))))
def l4DataPart29 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-141245050902328))) (.fork (.leaf (54259728)) (.leaf (39778397891576583160))))
def l4DataPart30 : Table Int := (.fork (.fork (.leaf (-13696)) (.leaf (12549555132194088))) (.fork (.leaf (-17699830904)) (.leaf (1))))
def l4DataPart31 : Table Int := (.fork (.fork (.fork l4DataPart23 l4DataPart24) (.fork l4DataPart25 l4DataPart26)) (.fork (.fork l4DataPart27 l4DataPart28) (.fork l4DataPart29 l4DataPart30)))
def l4DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (43856))) (.fork (.leaf (0)) (.leaf (39312249712))))
def l4DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (139172168))) (.fork (.leaf (8)) (.leaf (1))))
def l4DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1758608))) (.fork (.leaf (0)) (.leaf (-1278974298768))))
def l4DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1703775888))) (.fork (.leaf (592)) (.leaf (1))))
def l4DataPart36 : Table Int := (.fork (.fork (.fork (.leaf (0)) l4DataPart10) (.fork (.leaf (0)) l4DataPart10)) (.fork (.fork l4DataPart32 l4DataPart33) (.fork l4DataPart34 l4DataPart35)))
def l4DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-46992))))
def l4DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart39 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1582928))))
def l4DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-200))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-11163746440))) (.fork (.leaf (-33296)) (.leaf (-47537247275178328))))
def l4DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-105822360756344))) (.fork (.leaf (154154896)) (.leaf (1))))
def l4DataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1808772043400))) (.fork (.leaf (2192464)) (.leaf (-3329873986384611560))))
def l4DataPart44 : Table Int := (.fork (.fork (.leaf (400)) (.leaf (-3462897087500592))) (.fork (.leaf (1775613184)) (.leaf (1))))
def l4DataPart45 : Table Int := (.fork (.fork (.fork l4DataPart37 l4DataPart38) (.fork l4DataPart39 l4DataPart40)) (.fork (.fork l4DataPart41 l4DataPart42) (.fork l4DataPart43 l4DataPart44)))
def l4DataPart46 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-16))))
def l4DataPart47 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (264))))
def l4DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (76767872))) (.fork (.leaf (0)) (.leaf (-20400608932480))))
def l4DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (30885797104))) (.fork (.leaf (-22736)) (.leaf (1))))
def l4DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3771357768))) (.fork (.leaf (-392)) (.leaf (-6975830618901104))))
def l4DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2833629752))) (.fork (.leaf (-2016784)) (.leaf (1))))
def l4DataPart52 : Table Int := (.fork (.fork (.fork l4DataPart46 l4DataPart10) (.fork l4DataPart47 l4DataPart10)) (.fork (.fork l4DataPart48 l4DataPart49) (.fork l4DataPart50 l4DataPart51)))
def l4DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (-101538560))))
def l4DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (30344))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart55 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (464))) (.fork (.leaf (0)) (.leaf (-4569402768))))
def l4DataPart56 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1904592))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart57 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-37549119709680))) (.fork (.leaf (13549824)) (.leaf (8265861177515657208))))
def l4DataPart58 : Table Int := (.fork (.fork (.leaf (-20360)) (.leaf (116642319354428136))) (.fork (.leaf (-43369432944)) (.leaf (1))))
def l4DataPart59 : Table Int := (.fork (.fork (.leaf (464)) (.leaf (-3570466066620432))) (.fork (.leaf (-2438364672)) (.leaf (3335297188940196812024))))
def l4DataPart60 : Table Int := (.fork (.fork (.leaf (1428752)) (.leaf (-2004190136642380032))) (.fork (.leaf (-371714451888)) (.leaf (1))))
def l4DataPart61 : Table Int := (.fork (.fork (.fork l4DataPart53 l4DataPart54) (.fork l4DataPart55 l4DataPart56)) (.fork (.fork l4DataPart57 l4DataPart58) (.fork l4DataPart59 l4DataPart60)))
def l4DataPart62 : Table Int := (.fork (.fork (.fork l4DataPart8 l4DataPart17) (.fork l4DataPart22 l4DataPart31)) (.fork (.fork l4DataPart36 l4DataPart45) (.fork l4DataPart52 l4DataPart61)))
def l4DataTree : Table Int := l4DataPart62
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*15+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (-897768989919778547709101157826690436677917469731074880569532638749064932289710673559808785658910743249445539577365493956113349833570908395021003221630974775)) (.leaf (-72270773509469481303538876134824169378583918934012727201139065566868926383436901955804328212355820232671323840180312636767594184175))) (.fork (.leaf (-18632159994731045102762286643062674665480024658125586745280527413935304107968055050784420127767996553412633112449051511681714041525596467377975)) (.leaf (9646630920392135028246681874714497123075928685682391476566397256367807208891206876793525259429346387608268769332776311417))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-131750888871835929627563784660311692288105515017933813887521494925674729057539262163906214352591316510230163715466317085882697050171035289936758848975)) (.leaf (184585309603630292754059133053754239475710703132951415940778129348329077153196794861245066948612794787760396290586604273322025))) (.fork (.leaf (-1532838048788290889264536733092218521233317847812516321172930987930532373620282648691511984096134518550013371063980382717777531624395573175)) (.leaf (1694807176835450488412534956317845427804415487830145470547587314332154868916516431528373680465601067115314662215020561895970018985756975588165823718106152497425))))
def d4Part2 : Table Int := (.fork (.fork (.leaf (-431412296934059849932292723607251531320479322311905276583148793247988915083955153080157994069635148125634569715216479556037169550010047282566556089202775)) (.leaf (-31423111791691759160042307236397876299988001091483818092335587391633180074293044467167277841027523098736566651405730160227529575))) (.fork (.leaf (283462076071196079035539154364297529169290044600380430877079353820697332140173552620140826989970892016105724649065957488557544537998933447825)) (.leaf (-1404094078730849347916990279125154438451733240146760147142669344972716861789033748178229402964561712184559885727585175))))
def d4Part3 : Table Int := (.fork (.fork (.leaf (-40830989109390761382877157609258153938648372575362583670995669285442367312753824634580153434421236431032241968482262775205234578362454812907467975)) (.leaf (-154090326528845212248977138557651712005484374948806213192743025706845816686569678859756318071925921444754485103319347155287))) (.fork (.leaf (-225818846192015263549929825673593625785555708965143175614481308757020885630190523801353949239278571547647382921185876990762143251057975)) (.leaf (1694807176835450488412534956317845427804415487830145470547587314332154868916516431528373680465601067115314662215020561895970018985756975588165823718106152497425))))
def d4Tree : Table Int := (.fork (.fork d4Part0 d4Part1) (.fork d4Part2 d4Part3))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l4 d4 i k=
  29626376667352692074400338208280784410371276501125471058794577078719142765560452227473689926744054527231702806053061300551740544507839977035693106313822167575*(8*coeff task 14 i k-(if i=k then (33) else 0)))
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l4 d4 (33) 8 29626376667352692074400338208280784410371276501125471058794577078719142765560452227473689926744054527231702806053061300551740544507839977035693106313822167575
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (99)) (.leaf (2515553877456743467))) (.fork (.leaf (22012190011)) (.leaf (54712768018798548028275929))))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (311127)) (.leaf (4346610896411321662889))) (.fork (.leaf (9933917942873)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.fork (.leaf (12905)) (.leaf (292590414985912717377))) (.fork (.leaf (1553595004489)) (.leaf (2060045771158407961092702173))))
def l5DataPart3 : Table Int := (.fork (.fork (.leaf (201992473)) (.leaf (531416431047585475781443))) (.fork (.leaf (1186991897358667)) (.leaf (1))))
def l5DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1520))) (.fork (.leaf (0)) (.leaf (338476686256))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-9768664))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (34960))) (.fork (.leaf (0)) (.leaf (976947374448))))
def l5DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2491957136))) (.fork (.leaf (8)) (.leaf (1))))
def l5DataPart8 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart2 l5DataPart3)) (.fork (.fork l5DataPart4 l5DataPart5) (.fork l5DataPart6 l5DataPart7)))
def l5DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1456))))
def l5DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2432))))
def l5DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-163662519768))) (.fork (.leaf (0)) (.leaf (22089704813645948672))))
def l5DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (144617157050896))) (.fork (.leaf (-12542360)) (.leaf (1))))
def l5DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-509365551360))) (.fork (.leaf (40784)) (.leaf (-631467030907740482112))))
def l5DataPart16 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (-134414858379842120))) (.fork (.leaf (3503095568)) (.leaf (1))))
def l5DataPart17 : Table Int := (.fork (.fork (.fork l5DataPart9 l5DataPart10) (.fork l5DataPart11 l5DataPart12)) (.fork (.fork l5DataPart13 l5DataPart14) (.fork l5DataPart15 l5DataPart16)))
def l5DataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-21294640))) (.fork (.leaf (0)) (.leaf (-9108528815944))))
def l5DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (185822010840))) (.fork (.leaf (-1520)) (.leaf (1))))
def l5DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2317839888))) (.fork (.leaf (-16)) (.leaf (255593318593863560))))
def l5DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (463098281280))) (.fork (.leaf (-3392)) (.leaf (1))))
def l5DataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) l5DataPart10) (.fork (.leaf (0)) l5DataPart10)) (.fork (.fork l5DataPart18 l5DataPart19) (.fork l5DataPart20 l5DataPart21)))
def l5DataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (21290544))))
def l5DataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1456))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (2687571216))))
def l5DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-37392))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-182943159854352))) (.fork (.leaf (-26736560)) (.leaf (-52339978609941546759504))))
def l5DataPart28 : Table Int := (.fork (.fork (.leaf (792)) (.leaf (-52870126043850005232))) (.fork (.leaf (-245370429272)) (.leaf (1))))
def l5DataPart29 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-150264301549376840))) (.fork (.leaf (2590932240)) (.leaf (3282638563252234695279128))))
def l5DataPart30 : Table Int := (.fork (.fork (.leaf (-7808)) (.leaf (-179399594164491455384))) (.fork (.leaf (-399663836824)) (.leaf (1))))
def l5DataPart31 : Table Int := (.fork (.fork (.fork l5DataPart23 l5DataPart24) (.fork l5DataPart25 l5DataPart26)) (.fork (.fork l5DataPart27 l5DataPart28) (.fork l5DataPart29 l5DataPart30)))
def l5DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (47632))) (.fork (.leaf (0)) (.leaf (1218214476464))))
def l5DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2674611272))) (.fork (.leaf (8)) (.leaf (1))))
def l5DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (24987440))) (.fork (.leaf (0)) (.leaf (195028130104848))))
def l5DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (265338206640))) (.fork (.leaf (1648)) (.leaf (1))))
def l5DataPart36 : Table Int := (.fork (.fork (.fork (.leaf (0)) l5DataPart10) (.fork (.leaf (0)) l5DataPart10)) (.fork (.fork l5DataPart32 l5DataPart33) (.fork l5DataPart34 l5DataPart35)))
def l5DataPart37 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-49104))))
def l5DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart39 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (24017648))))
def l5DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-728))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (613543732120))) (.fork (.leaf (-41296)) (.leaf (-1261828103334857567000))))
def l5DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-154920649798512520))) (.fork (.leaf (3960823696)) (.leaf (1))))
def l5DataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (119406852868808))) (.fork (.leaf (27600880)) (.leaf (2658275771436517052168))))
def l5DataPart44 : Table Int := (.fork (.fork (.leaf (1456)) (.leaf (-38492937360924454128))) (.fork (.leaf (-59208158464)) (.leaf (1))))
def l5DataPart45 : Table Int := (.fork (.fork (.fork l5DataPart37 l5DataPart38) (.fork l5DataPart39 l5DataPart40)) (.fork (.fork l5DataPart41 l5DataPart42) (.fork l5DataPart43 l5DataPart44)))
def l5DataPart46 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-16))))
def l5DataPart47 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (792))))
def l5DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1021330304))) (.fork (.leaf (0)) (.leaf (68663638788065152))))
def l5DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1216871775536))) (.fork (.leaf (-34960)) (.leaf (1))))
def l5DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (258840027096))) (.fork (.leaf (-920)) (.leaf (-19367819047657500592))))
def l5DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (85726896015496))) (.fork (.leaf (-26631088)) (.leaf (1))))
def l5DataPart52 : Table Int := (.fork (.fork (.fork l5DataPart46 l5DataPart10) (.fork l5DataPart47 l5DataPart10)) (.fork (.fork l5DataPart48 l5DataPart49) (.fork l5DataPart50 l5DataPart51)))
def l5DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (-1270589696))))
def l5DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (28456))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart55 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1520))) (.fork (.leaf (0)) (.leaf (390214107312))))
def l5DataPart56 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-25859952))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart57 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-454714932116593680))) (.fork (.leaf (316545792)) (.leaf (3055464213085389810353688))))
def l5DataPart58 : Table Int := (.fork (.fork (.leaf (-23080)) (.leaf (-562652914224995033688))) (.fork (.leaf (-1190494224048)) (.leaf (1))))
def l5DataPart59 : Table Int := (.fork (.fork (.leaf (1520)) (.leaf (49842690843032200752))) (.fork (.leaf (93802132992)) (.leaf (-32161338379589533584923464))))
def l5DataPart60 : Table Int := (.fork (.fork (.leaf (23136944)) (.leaf (-28946653713949819062528))) (.fork (.leaf (-198952691988816)) (.leaf (1))))
def l5DataPart61 : Table Int := (.fork (.fork (.fork l5DataPart53 l5DataPart54) (.fork l5DataPart55 l5DataPart56)) (.fork (.fork l5DataPart57 l5DataPart58) (.fork l5DataPart59 l5DataPart60)))
def l5DataPart62 : Table Int := (.fork (.fork (.fork l5DataPart8 l5DataPart17) (.fork l5DataPart22 l5DataPart31)) (.fork (.fork l5DataPart36 l5DataPart45) (.fork l5DataPart52 l5DataPart61)))
def l5DataTree : Table Int := l5DataPart62
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*15+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-104439750997217524480874305865860107417892067827669861962921895853853910020747622525140291392354398918282387646937067077565091594089203232232883569486619823763495213339928740772950714549777797703300405)) (.leaf (-182249373311466770374982378812565368625672199432938482538370002687001952193379127978088972944520719173731240270535191165405514857976960142309249721638645782552897552045))) (.fork (.leaf (-2325426316453068801518049290629583348589827846082880199220660072423116079197749453730257128794139875851536049120958694792188512851204158445044335142631526226251595695955231461599337365)) (.leaf (-355612777224024890632470384800619792525995626122616436765103419786296375971337009615598310515349933146264694919128139815307645891728727136028531612873885))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-12875832441420246527316373085951413281656279250835654900224977786891475419558290645557323489921146132425363015880187172605893301242068101192575801317056063537136181747455113197148799384724733685)) (.leaf (-24389978514725844706400194707178337290141205741383160437278104652337135195543382233988577707125375602078056972440623930048505398716306492107012721291942163817845))) (.fork (.leaf (-12729057224107479207286252294771173800412401461807075421488412205034509052181301027981412822670218505331997118466013398516033208912177301678773251985233271769935666718162550695565)) (.leaf (-942939074339755917978659864742167789625158586300027610971327667071667909479923684004916292263336584454675605724470352251476587888523973838922687447704634134521292730171718280731851921205530440008346029525))))
def d5Part2 : Table Int := (.fork (.fork (.leaf (-8092967919195468770311840826490515878953279180757060206348074068489260753254368270061239162522619056046678624326777766568391444718264489130792992598730710868926401653617105057958211123578287307501)) (.leaf (-14047767283034913875385254242208516927578745062995827627826604850496001067383718364617276044946976839091363906628129516020902566114018292461140338103419894766422205))) (.fork (.leaf (-302343024457737131534920585409908476556761085103417443654281132571253328628671613888604712054982971119465620097458317176893587444560322962913146649920883112207539959978312507360805)) (.leaf (-152891807513128495382735782284890921947538901660098463501491766636158128493032260760229965952865686085790454929087007207951725860518151843886573966725))))
def d5Part3 : Table Int := (.fork (.fork (.leaf (-32904714752718192907122394540751622640864302647957407103462382648255312026285205346422440134674204585623209775729378878881106238553530427025405192399740261598112604017855306085431263779789)) (.leaf (-4476259745458839694927439375947671882747431259091152896504638920232259782981041438573648718360293987497443605320478542450763004681640150570017013359243417485))) (.fork (.leaf (-876864927448502836938915209801841690431192827393506513765326204069869802030825119147639022512689691192348833334857335351557541649032152832417699203954131898022536561965747045)) (.leaf (-942939074339755917978659864742167789625158586300027610971327667071667909479923684004916292263336584454675605724470352251476587888523973838922687447704634134521292730171718280731851921205530440008346029525))))
def d5Tree : Table Int := (.fork (.fork d5Part0 d5Part1) (.fork d5Part2 d5Part3))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l5 d5 i k=
  10339535348724534923606556280720150634371314714939316334329267689531537092054014629988888847843085492909956377046769640678944067814831119991055473379175362552586026120652945336522120740428001972626740095*(8*coeff task 14 i k-(if i=k then (99) else 0)))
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l5 d5 (99) 8 10339535348724534923606556280720150634371314714939316334329267689531537092054014629988888847843085492909956377046769640678944067814831119991055473379175362552586026120652945336522120740428001972626740095
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts23
