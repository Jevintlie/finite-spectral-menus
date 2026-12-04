import IntegerLDL

namespace SpectralMenus.BandTestCounts20
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (-5)) (.leaf (2))) (.fork (.leaf (-2)) (.leaf (-1))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (2))) (.fork (.leaf (2)) (.leaf (-1))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (-1))))
def taskDataPart3 : Table Int := (.fork (.leaf (1)) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.leaf (0)))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (2))))
def taskDataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (3)) (.leaf (-1))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (-1))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (2)) (.leaf (-1))))
def taskDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.leaf (1)))
def taskDataPart15 : Table Int := (.fork (.fork (.leaf (-3)) (.leaf (2))) (.fork (.leaf (-2)) (.leaf (-1))))
def taskDataPart16 : Table Int := (.fork (.fork (.fork (.leaf (0)) taskDataPart9) (.fork taskDataPart10 taskDataPart11)) (.fork (.fork taskDataPart12 taskDataPart13) (.fork taskDataPart14 taskDataPart15)))
def taskDataPart17 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3))))
def taskDataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart19 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-2)) (.leaf (-1))))
def taskDataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.leaf (2)))
def taskDataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (-2)) (.leaf (-1))))
def taskDataPart22 : Table Int := (.fork (.fork (.fork (.leaf (0)) taskDataPart9) (.fork taskDataPart17 taskDataPart9)) (.fork (.fork taskDataPart18 taskDataPart19) (.fork taskDataPart20 taskDataPart21)))
def taskDataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4))) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.leaf (-1)))
def taskDataPart25 : Table Int := (.fork (.fork (.leaf (-5)) (.leaf (0))) (.fork (.leaf (-2)) (.leaf (1))))
def taskDataPart26 : Table Int := (.fork (.fork (.fork taskDataPart10 taskDataPart5) (.fork taskDataPart23 taskDataPart9)) (.fork (.fork taskDataPart24 (.leaf (-1))) (.fork taskDataPart25 taskDataPart9)))
def taskDataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (0)) (.leaf (2))))
def taskDataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-4)) (.leaf (-1))))
def taskDataPart29 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart30 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart31 : Table Int := (.fork (.fork (.fork (.leaf (0)) taskDataPart9) (.fork (.leaf (0)) taskDataPart9)) (.fork (.fork taskDataPart27 taskDataPart28) (.fork taskDataPart29 taskDataPart30)))
def taskDataPart32 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def taskDataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (1)) (.leaf (-1))))
def taskDataPart34 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (1))) (.fork (.leaf (1)) (.leaf (-1))))
def taskDataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.leaf (2)))
def taskDataPart36 : Table Int := (.fork (.leaf (0)) (.leaf (-1)))
def taskDataPart37 : Table Int := (.fork (.fork (.fork (.leaf (0)) taskDataPart30) (.fork taskDataPart32 taskDataPart11)) (.fork (.fork taskDataPart33 taskDataPart34) (.fork taskDataPart35 taskDataPart36)))
def taskDataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (1)) (.leaf (-1))))
def taskDataPart39 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart40 : Table Int := (.fork (.fork (.fork taskDataPart10 taskDataPart9) (.fork taskDataPart10 taskDataPart9)) (.fork (.fork taskDataPart38 taskDataPart38) (.fork taskDataPart39 taskDataPart24)))
def taskDataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.leaf (0)))
def taskDataPart42 : Table Int := (.fork (.fork (.leaf (5)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart43 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (-1))) (.fork (.leaf (0)) (.leaf (-1))))
def taskDataPart44 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-1)) (.leaf (1))))
def taskDataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.leaf (-1)))
def taskDataPart46 : Table Int := (.fork (.fork (.fork taskDataPart41 taskDataPart30) (.fork taskDataPart4 taskDataPart30)) (.fork (.fork taskDataPart42 taskDataPart43) (.fork taskDataPart44 taskDataPart45)))
def taskDataPart47 : Table Int := (.fork (.fork (.fork taskDataPart8 taskDataPart16) (.fork taskDataPart22 taskDataPart26)) (.fork (.fork taskDataPart31 taskDataPart37) (.fork taskDataPart40 taskDataPart46)))
def taskDataTree : Table Int := taskDataPart47
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*15+j)
noncomputable def H := matrix 15 14 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (41)) (.leaf (10047141030478417))) (.fork (.leaf (589227137)) (.leaf (154696082468305451635335))))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (193033)) (.leaf (18642718922226996383))) (.fork (.leaf (3578620837753)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.fork (.leaf (4897)) (.leaf (342666657724524977))) (.fork (.leaf (48364875225)) (.leaf (10296135824063991754171399))))
def l0DataPart3 : Table Int := (.fork (.fork (.leaf (11739017)) (.leaf (2082671866701746749919))) (.fork (.leaf (116307494321513)) (.leaf (1))))
def l0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-128))) (.fork (.leaf (0)) (.leaf (-3099468168))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (892936))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-15488))) (.fork (.leaf (0)) (.leaf (1025736038800))))
def l0DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (145613840))) (.fork (.leaf (16)) (.leaf (1))))
def l0DataPart8 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart2 l0DataPart3)) (.fork (.fork l0DataPart4 l0DataPart5) (.fork l0DataPart6 l0DataPart7)))
def l0DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-264))))
def l0DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (47432))))
def l0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-10654802632))) (.fork (.leaf (-64)) (.leaf (235604866311158976))))
def l0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-22194163471224))) (.fork (.leaf (1173000)) (.leaf (1))))
def l0DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1165258680520))) (.fork (.leaf (-94352)) (.leaf (-25967732896159223664))))
def l0DataPart16 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (2849434950752016))) (.fork (.leaf (-99930000)) (.leaf (1))))
def l0DataPart17 : Table Int := (.fork (.fork (.fork l0DataPart9 l0DataPart10) (.fork l0DataPart11 l0DataPart12)) (.fork (.fork l0DataPart13 l0DataPart14) (.fork l0DataPart15 l0DataPart16)))
def l0DataPart18 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-8))))
def l0DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4176720))) (.fork (.leaf (0)) (.leaf (81262729333456))))
def l0DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-10006061384))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (261985680))) (.fork (.leaf (16)) (.leaf (3824258800157520))))
def l0DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (789909241872))) (.fork (.leaf (-16000)) (.leaf (1))))
def l0DataPart23 : Table Int := (.fork (.fork (.fork (.leaf (0)) l0DataPart10) (.fork l0DataPart18 l0DataPart10)) (.fork (.fork l0DataPart19 l0DataPart20) (.fork l0DataPart21 l0DataPart22)))
def l0DataPart24 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1478664))))
def l0DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-392))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (31316936))))
def l0DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8256))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-96294715780496))) (.fork (.leaf (814536)) (.leaf (-923400791780954071232))))
def l0DataPart29 : Table Int := (.fork (.fork (.leaf (264)) (.leaf (-391495421171379088))) (.fork (.leaf (1089869064)) (.leaf (1))))
def l0DataPart30 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-1632041761780288))) (.fork (.leaf (182427976)) (.leaf (-100778429766644765707056))))
def l0DataPart31 : Table Int := (.fork (.fork (.leaf (15488)) (.leaf (16336718046963115392))) (.fork (.leaf (-1019025961872)) (.leaf (1))))
def l0DataPart32 : Table Int := (.fork (.fork (.fork l0DataPart24 l0DataPart25) (.fork l0DataPart26 l0DataPart27)) (.fork (.fork l0DataPart28 l0DataPart29) (.fork l0DataPart30 l0DataPart31)))
def l0DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-54664))) (.fork (.leaf (0)) (.leaf (544818104712))))
def l0DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (233213200))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (827336))) (.fork (.leaf (0)) (.leaf (51873528210952))))
def l0DataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5238145608))) (.fork (.leaf (-456)) (.leaf (1))))
def l0DataPart37 : Table Int := (.fork (.fork (.fork (.leaf (0)) l0DataPart10) (.fork (.leaf (0)) l0DataPart10)) (.fork (.fork l0DataPart33 l0DataPart34) (.fork l0DataPart35 l0DataPart36)))
def l0DataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-31944))))
def l0DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart40 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (3739856))))
def l0DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (392))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-452824773112))) (.fork (.leaf (-46920)) (.leaf (-20340829460783532912))))
def l0DataPart43 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (938383716139728))) (.fork (.leaf (191002768)) (.leaf (1))))
def l0DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-116208053077328))) (.fork (.leaf (1707472)) (.leaf (-998151566987982103688))))
def l0DataPart45 : Table Int := (.fork (.fork (.leaf (128)) (.leaf (-226448365599916752))) (.fork (.leaf (-5478069192)) (.leaf (1))))
def l0DataPart46 : Table Int := (.fork (.fork (.fork l0DataPart38 l0DataPart39) (.fork l0DataPart40 l0DataPart41)) (.fork (.fork l0DataPart42 l0DataPart43) (.fork l0DataPart44 l0DataPart45)))
def l0DataPart47 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (392))))
def l0DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (288105872))) (.fork (.leaf (8)) (.leaf (488453722457536))))
def l0DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-794863276544))) (.fork (.leaf (-39176)) (.leaf (1))))
def l0DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5550157120))) (.fork (.leaf (-456)) (.leaf (358668262046470592))))
def l0DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-49894513196880))) (.fork (.leaf (-2182792)) (.leaf (1))))
def l0DataPart52 : Table Int := (.fork (.fork (.fork l0DataPart18 l0DataPart10) (.fork l0DataPart47 l0DataPart10)) (.fork (.fork l0DataPart48 l0DataPart49) (.fork l0DataPart50 l0DataPart51)))
def l0DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16))) (.fork (.leaf (0)) (.leaf (-116949192))))
def l0DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-47432))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart55 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-128))) (.fork (.leaf (0)) (.leaf (1222936000))))
def l0DataPart56 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (280064))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart57 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-2705114698746248))) (.fork (.leaf (137039048)) (.leaf (-18603334036827434854592))))
def l0DataPart58 : Table Int := (.fork (.fork (.leaf (-46408)) (.leaf (26897993383549715632))) (.fork (.leaf (-1244792010576)) (.leaf (1))))
def l0DataPart59 : Table Int := (.fork (.fork (.leaf (-64)) (.leaf (-606802934709728456))) (.fork (.leaf (-2462142392)) (.leaf (198994034168244265617552))))
def l0DataPart60 : Table Int := (.fork (.fork (.leaf (716928)) (.leaf (850046942519173299512))) (.fork (.leaf (-13931911183232)) (.leaf (1))))
def l0DataPart61 : Table Int := (.fork (.fork (.fork l0DataPart53 l0DataPart54) (.fork l0DataPart55 l0DataPart56)) (.fork (.fork l0DataPart57 l0DataPart58) (.fork l0DataPart59 l0DataPart60)))
def l0DataPart62 : Table Int := (.fork (.fork (.fork l0DataPart8 l0DataPart17) (.fork l0DataPart23 l0DataPart32)) (.fork (.fork l0DataPart37 l0DataPart46) (.fork l0DataPart52 l0DataPart61)))
def l0DataTree : Table Int := l0DataPart62
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*15+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (60266319391004250290074841985413319521287110276402666316960145310055530790883926848474751036210735651412040823424344244810888248113677116072093850150489467910315477441226562787476425)) (.leaf (2114503106753049590729121085422954677239949316667497701603647611564287485101735047571408126784445305708801901695583024319063118831163898198493803158602425))) (.fork (.leaf (357226816970285926802286504389912441467221517183367469783451981750386391420398187530777839318953633437571969358054247155802198820941077015978114938923580087825843278825)) (.leaf (7669346495918230399941895454688452790633970005450227956194530434286934134554824078467464501361031965727596102469956808812632948419119328345))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (2613947503547856226640808044875826610472830993461297526828557333948302262707404894663310101996302544563489404329360034457300265249101693514568187694983363164983224498268628425)) (.leaf (-386791948557684035393773694239564028350863004711698117676542808039025941219382304276264120830174684713120069738555503061917333378024117295512350175))) (.fork (.leaf (14276204732519988223281795203042641159772337332149140054472950675951512749320421408921621061161218780473201996589155595022290937526764181882630510736414445637281)) (.leaf (78699883564416913076455912867716804935533725598600972373643568537331392119055762288285091598361000453776417691218878756455987732785449980783189888730672678691949384074045569326801835625))))
def d0Part2 : Table Int := (.fork (.fork (.leaf (12306783620789105634076953642110132636570780125873527938934070923025430016517036317842505827284201684993269516729496476375513221995849931809698560373798135166492848160348491482025)) (.leaf (717702036476542451125914065489801021755008949792370824660905356142975316871719738009014838277456774144993388128527804350598348954605332128735609419825))) (.fork (.leaf (86705313675707409820838567332492415809705385898291498074156959276048160330030262580771272505406636767259969438237662573937999042907843231986263495957936038526171289)) (.leaf (1551332699565332459742963618645934641519530271768938168153429377098584010383057152497422930505766630344945695206908910159760004414018945))))
def d0Part3 : Table Int := (.fork (.fork (.leaf (1090423578471166021981230370120166186954619230467080334654890206253627214312592082383578588349935395845104203614397703720626641815481738644797977134059310879175219728195425)) (.leaf (63639743910747678121345816173627931600655128560012457247136810974396204465886867157754674523455652145788730147774219092815607116843598915567025))) (.fork (.leaf (5936563801006677118195270243780206958618957988980017916254832747674318226372118455852328684266421282036763472607959823919521001968224539761323150804559655825)) (.leaf (78699883564416913076455912867716804935533725598600972373643568537331392119055762288285091598361000453776417691218878756455987732785449980783189888730672678691949384074045569326801835625))))
def d0Tree : Table Int := (.fork (.fork d0Part0 d0Part1) (.fork d0Part2 d0Part3))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l0 d0 i k=
  2470919095031174261893068521401946100372771521332509318995365957712276762426241000787464792484640161707893673760398114037246418172660761758955847856170068184322934575090289074286533425*(8*coeff task 14 i k-(if i=k then (-81) else 0)))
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l0 d0 (-81) 8 2470919095031174261893068521401946100372771521332509318995365957712276762426241000787464792484640161707893673760398114037246418172660761758955847856170068184322934575090289074286533425
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (13)) (.leaf (4742891693381))) (.fork (.leaf (3702491)) (.leaf (170171215738054689549))))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (7867)) (.leaf (8156496924771571))) (.fork (.leaf (1413494587)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.fork (.leaf (935)) (.leaf (78151972356713))) (.fork (.leaf (102932721)) (.leaf (2500254520649443927375))))
def l1DataPart3 : Table Int := (.fork (.fork (.leaf (121673)) (.leaf (284663905097683727))) (.fork (.leaf (168866801383)) (.leaf (1))))
def l1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (-18937944))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (116632))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8576))) (.fork (.leaf (0)) (.leaf (-1818162416))))
def l1DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3786512))) (.fork (.leaf (-16)) (.leaf (1))))
def l1DataPart8 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart2 l1DataPart3)) (.fork (.fork l1DataPart4 l1DataPart5) (.fork l1DataPart6 l1DataPart7)))
def l1DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-168))))
def l1DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2680))))
def l1DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (34318952))) (.fork (.leaf (64)) (.leaf (84486522043584))))
def l1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (90020098920))) (.fork (.leaf (92568)) (.leaf (1))))
def l1DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1741387144))) (.fork (.leaf (5872)) (.leaf (-1848248141481744))))
def l1DataPart16 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (6854965205232))) (.fork (.leaf (-5691792)) (.leaf (1))))
def l1DataPart17 : Table Int := (.fork (.fork (.fork l1DataPart9 l1DataPart10) (.fork l1DataPart11 l1DataPart12)) (.fork (.fork l1DataPart13 l1DataPart14) (.fork l1DataPart15 l1DataPart16)))
def l1DataPart18 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8))))
def l1DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-66672))) (.fork (.leaf (0)) (.leaf (-79846608112))))
def l1DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-63629336))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1154160))) (.fork (.leaf (-16)) (.leaf (3927589456944))))
def l1DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1072897680))) (.fork (.leaf (-9088)) (.leaf (1))))
def l1DataPart23 : Table Int := (.fork (.fork (.fork (.leaf (0)) l1DataPart10) (.fork l1DataPart18 l1DataPart10)) (.fork (.fork l1DataPart19 l1DataPart20) (.fork l1DataPart21 l1DataPart22)))
def l1DataPart24 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-38808))))
def l1DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-40))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (2113736))))
def l1DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4800))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-152522889808))) (.fork (.leaf (107352)) (.leaf (40509138642001216))))
def l1DataPart29 : Table Int := (.fork (.fork (.leaf (168)) (.leaf (62588498719184))) (.fork (.leaf (-16483368)) (.leaf (1))))
def l1DataPart30 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-650896039232))) (.fork (.leaf (282952)) (.leaf (3334565270344758096))))
def l1DataPart31 : Table Int := (.fork (.fork (.leaf (8576)) (.leaf (-5006482696815744))) (.fork (.leaf (762911472)) (.leaf (1))))
def l1DataPart32 : Table Int := (.fork (.fork (.fork l1DataPart24 l1DataPart25) (.fork l1DataPart26 l1DataPart27)) (.fork (.fork l1DataPart28 l1DataPart29) (.fork l1DataPart30 l1DataPart31)))
def l1DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1096))) (.fork (.leaf (0)) (.leaf (1508976072))))
def l1DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1516048))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (92504))) (.fork (.leaf (0)) (.leaf (91674283496))))
def l1DataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-53132568))) (.fork (.leaf (24)) (.leaf (1))))
def l1DataPart37 : Table Int := (.fork (.fork (.fork (.leaf (0)) l1DataPart10) (.fork (.leaf (0)) l1DataPart10)) (.fork (.fork l1DataPart33 l1DataPart34) (.fork l1DataPart35 l1DataPart36)))
def l1DataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (11256))))
def l1DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart40 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (72176))))
def l1DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (40))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4566844232))) (.fork (.leaf (3192)) (.leaf (-4494735814956816))))
def l1DataPart43 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (5298600567216))) (.fork (.leaf (3355792)) (.leaf (1))))
def l1DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (96468180848))) (.fork (.leaf (223984)) (.leaf (179015918245590760))))
def l1DataPart45 : Table Int := (.fork (.fork (.leaf (-128)) (.leaf (476461649499792))) (.fork (.leaf (35153256)) (.leaf (1))))
def l1DataPart46 : Table Int := (.fork (.fork (.fork l1DataPart38 l1DataPart39) (.fork l1DataPart40 l1DataPart41)) (.fork (.fork l1DataPart42 l1DataPart43) (.fork l1DataPart44 l1DataPart45)))
def l1DataPart47 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (40))))
def l1DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-691312))) (.fork (.leaf (-8)) (.leaf (2402436803264))))
def l1DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2002658816))) (.fork (.leaf (7480)) (.leaf (1))))
def l1DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-11460928))) (.fork (.leaf (24)) (.leaf (87170705471936))))
def l1DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (18373034352))) (.fork (.leaf (-24088)) (.leaf (1))))
def l1DataPart52 : Table Int := (.fork (.fork (.fork l1DataPart18 l1DataPart10) (.fork l1DataPart47 l1DataPart10)) (.fork (.fork l1DataPart48 l1DataPart49) (.fork l1DataPart50 l1DataPart51)))
def l1DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (1460280))))
def l1DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2680))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart55 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (-65681984))))
def l1DataPart56 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-24064))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart57 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (4320400308104))) (.fork (.leaf (713672)) (.leaf (6992645609746827712))))
def l1DataPart58 : Table Int := (.fork (.fork (.leaf (3704)) (.leaf (1521269997292880))) (.fork (.leaf (-3566216784)) (.leaf (1))))
def l1DataPart59 : Table Int := (.fork (.fork (.leaf (64)) (.leaf (-65708932493336))) (.fork (.leaf (-19625192)) (.leaf (-6113732228907056271312))))
def l1DataPart60 : Table Int := (.fork (.fork (.leaf (-29568)) (.leaf (-448796066676878680))) (.fork (.leaf (-78741487744)) (.leaf (1))))
def l1DataPart61 : Table Int := (.fork (.fork (.fork l1DataPart53 l1DataPart54) (.fork l1DataPart55 l1DataPart56)) (.fork (.fork l1DataPart57 l1DataPart58) (.fork l1DataPart59 l1DataPart60)))
def l1DataPart62 : Table Int := (.fork (.fork (.fork l1DataPart8 l1DataPart17) (.fork l1DataPart23 l1DataPart32)) (.fork (.fork l1DataPart37 l1DataPart46) (.fork l1DataPart52 l1DataPart61)))
def l1DataTree : Table Int := l1DataPart62
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*15+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (-104498843562510544558904240183346886479034192983745411461421013827380453104949924605047126612576601971331854200398644835764652294522543205355125)) (.leaf (1696162089023901237320561581573941987674503460747642425904913584098436595083611611142500570014484599368153619790055858875))) (.fork (.leaf (3015550521470479415384216990096903280391932665510131628644330348699607627785107526513625192111861761678005896639288732803267835428875)) (.leaf (28043765845631753637384223556749385297609084606491456302815087557552022680968033949560617096614419525058875))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (-184686042666909166941275050982410043473746287210528831801762208447518319653048647653008355618507394746118675466962092768878933095438001925)) (.leaf (2131136252603064783476648104598192006439522830704853039419329841745946413536069473850138719966737594730276456433875))) (.fork (.leaf (9336997307605143392712275191411166963242313014253610419551113942648119745451335021224079529941306716400930744621629459877509875)) (.leaf (-113868206487988894275680893355986429360999013822433080893764288778164843446460764289814038100791538587200817137898253480345753752931223393025094317))))
def d1Part2 : Table Int := (.fork (.fork (.leaf (111763469050813416640539294313739985539074003191171563060343330296663586208502593160478210280830590343670432299891598754828505127831597011075)) (.leaf (-3664980651969053976994746446090192389986318092523996508780059569236051657172557864977721096747276328364473562978595125))) (.fork (.leaf (3564571839103307508095932233600047479898327211330731708258655734140432942557667236577689595904363162892079880622141310986736737875)) (.leaf (3192894096713392229951999006214747797301557245565564304610528922200255291791724737364395808403042267643))))
def d1Part3 : Table Int := (.fork (.fork (.leaf (1419225710663500292506079184934647708595602792253371394924491587274330614644173198290194311830105397973428464504118060201538570136632875)) (.leaf (-585084721031528025957963203491464635207314376214722539482834518038713453385046639862509445354036580279883581125))) (.fork (.leaf (-5691364619749495661038721384761217540612331152269018664238884991338919005461158156987670315439811877535805154384650548509125)) (.leaf (-113868206487988894275680893355986429360999013822433080893764288778164843446460764289814038100791538587200817137898253480345753752931223393025094317))))
def d1Tree : Table Int := (.fork (.fork d1Part0 d1Part1) (.fork d1Part2 d1Part3))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l1 d1 i k=
  1358484966312637079265755122383509524227444508788690348998473179755945890364349019865612645963495825627314104605182382864940479828793061669616625*(8*coeff task 14 i k-(if i=k then (-27) else 0)))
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l1 d1 (-27) 8 1358484966312637079265755122383509524227444508788690348998473179755945890364349019865612645963495825627314104605182382864940479828793061669616625
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (39)) (.leaf (21784886696063))) (.fork (.leaf (14401777)) (.leaf (6732124042729934185))))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (62233)) (.leaf (25112641495258383))) (.fork (.leaf (5537102153)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.fork (.leaf (1663)) (.leaf (519692267829103))) (.fork (.leaf (291366265)) (.leaf (25726066667533309721))))
def l2DataPart3 : Table Int := (.fork (.fork (.leaf (891703)) (.leaf (1707520404938333))) (.fork (.leaf (398641893527)) (.leaf (1))))
def l2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (-184976648))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-757896))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5248))) (.fork (.leaf (0)) (.leaf (5132014480))))
def l2DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-18108400))) (.fork (.leaf (-16)) (.leaf (1))))
def l2DataPart8 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart2 l2DataPart3)) (.fork (.fork l2DataPart4 l2DataPart5) (.fork l2DataPart6 l2DataPart7)))
def l2DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-376))))
def l2DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-10168))))
def l2DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-148026952))) (.fork (.leaf (64)) (.leaf (-253061846293696))))
def l2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-232837182216))) (.fork (.leaf (-587400)) (.leaf (1))))
def l2DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1263863240))) (.fork (.leaf (20848)) (.leaf (-9653940442986864))))
def l2DataPart16 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (-10119521877776))) (.fork (.leaf (20180080)) (.leaf (1))))
def l2DataPart17 : Table Int := (.fork (.fork (.fork l2DataPart9 l2DataPart10) (.fork l2DataPart11 l2DataPart12)) (.fork (.fork l2DataPart13 l2DataPart14) (.fork l2DataPart15 l2DataPart16)))
def l2DataPart18 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8))))
def l2DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (783440))) (.fork (.leaf (0)) (.leaf (-269353119696))))
def l2DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (93653816))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-7177840))) (.fork (.leaf (-16)) (.leaf (-1777779941200))))
def l2DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5305053712))) (.fork (.leaf (-5760)) (.leaf (1))))
def l2DataPart23 : Table Int := (.fork (.fork (.fork (.leaf (0)) l2DataPart10) (.fork l2DataPart18 l2DataPart10)) (.fork (.fork l2DataPart19 l2DataPart20) (.fork l2DataPart21 l2DataPart22)))
def l2DataPart24 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (360584))))
def l2DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-248))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (-8585784))))
def l2DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3136))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-83325408624))) (.fork (.leaf (-648776)) (.leaf (9842045820945856))))
def l2DataPart29 : Table Int := (.fork (.fork (.leaf (376)) (.leaf (-242475066876272))) (.fork (.leaf (288053384)) (.leaf (1))))
def l2DataPart30 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1409131226688))) (.fork (.leaf (875336)) (.leaf (16037051345636424496))))
def l2DataPart31 : Table Int := (.fork (.fork (.leaf (5248)) (.leaf (2221975414566272))) (.fork (.leaf (1113248368)) (.leaf (1))))
def l2DataPart32 : Table Int := (.fork (.fork (.fork l2DataPart24 l2DataPart25) (.fork l2DataPart26 l2DataPart27)) (.fork (.fork l2DataPart28 l2DataPart29) (.fork l2DataPart30 l2DataPart31)))
def l2DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8056))) (.fork (.leaf (0)) (.leaf (4890303112))))
def l2DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-9869040))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-620616))) (.fork (.leaf (0)) (.leaf (-235061861512))))
def l2DataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-94877128))) (.fork (.leaf (-184)) (.leaf (1))))
def l2DataPart37 : Table Int := (.fork (.fork (.fork (.leaf (0)) l2DataPart10) (.fork (.leaf (0)) l2DataPart10)) (.fork (.fork l2DataPart33 l2DataPart34) (.fork l2DataPart35 l2DataPart36)))
def l2DataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (15416))))
def l2DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart40 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-735696))))
def l2DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (248))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3240605448))) (.fork (.leaf (10680)) (.leaf (-13836682771928432))))
def l2DataPart43 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-1095749179088))) (.fork (.leaf (-13710192)) (.leaf (1))))
def l2DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (114788735568))) (.fork (.leaf (-1406672)) (.leaf (21633239562033384))))
def l2DataPart45 : Table Int := (.fork (.fork (.leaf (-128)) (.leaf (-440285710993968))) (.fork (.leaf (-198403912)) (.leaf (1))))
def l2DataPart46 : Table Int := (.fork (.fork (.fork l2DataPart38 l2DataPart39) (.fork l2DataPart40 l2DataPart41)) (.fork (.fork l2DataPart42 l2DataPart43) (.fork l2DataPart44 l2DataPart45)))
def l2DataPart47 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (248))))
def l2DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-10548848))) (.fork (.leaf (-8)) (.leaf (-5580853137856))))
def l2DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3956870656))) (.fork (.leaf (13304)) (.leaf (1))))
def l2DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (170500800))) (.fork (.leaf (-184)) (.leaf (-158539069600192))))
def l2DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-199784852400))) (.fork (.leaf (265992)) (.leaf (1))))
def l2DataPart52 : Table Int := (.fork (.fork (.fork l2DataPart18 l2DataPart10) (.fork l2DataPart47 l2DataPart10)) (.fork (.fork l2DataPart48 l2DataPart49) (.fork l2DataPart50 l2DataPart51)))
def l2DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (3460408))))
def l2DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (10168))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart55 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (115520960))))
def l2DataPart56 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (170496))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart57 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-9872337859192))) (.fork (.leaf (-3522872)) (.leaf (7858786737932457152))))
def l2DataPart58 : Table Int := (.fork (.fork (.leaf (11192)) (.leaf (10920181732993712))) (.fork (.leaf (-8404792656)) (.leaf (1))))
def l2DataPart59 : Table Int := (.fork (.fork (.leaf (64)) (.leaf (18720964427336))) (.fork (.leaf (429466568)) (.leaf (156402173528196233328))))
def l2DataPart60 : Table Int := (.fork (.fork (.leaf (122752)) (.leaf (9821711467492904))) (.fork (.leaf (31455554432)) (.leaf (1))))
def l2DataPart61 : Table Int := (.fork (.fork (.fork l2DataPart53 l2DataPart54) (.fork l2DataPart55 l2DataPart56)) (.fork (.fork l2DataPart57 l2DataPart58) (.fork l2DataPart59 l2DataPart60)))
def l2DataPart62 : Table Int := (.fork (.fork (.fork l2DataPart8 l2DataPart17) (.fork l2DataPart23 l2DataPart32)) (.fork (.fork l2DataPart37 l2DataPart46) (.fork l2DataPart52 l2DataPart61)))
def l2DataTree : Table Int := l2DataPart62
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*15+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (-401024441743321402853242600581163502111042719525381806989716514707921426427249440176197529384625051422058058911622520605133844975367151161945)) (.leaf (1800931554088716706431977642046259132528362202210422651573482353980518274813563072847956896266030381381122804422524855))) (.fork (.leaf (-1217864973948767721451464207680495680646621071636842057740076290189242514842904822760544404821663703843045372276000611266360083705)) (.leaf (-31640911257590024439389202096412147211294656053768610098695035071495996374217496617995301701735271042558057))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (-151120180509049606026641170528873385175607692746418259575552041048005890599761634903313122230632299117708317618284706649007518184206745)) (.leaf (1198386196231250527340522634357524310498590923059224076909557515493793145131618963979768261196269083818256186895))) (.fork (.leaf (9694237321200032518640108840879269104074251762387775920398429073680165732778710940209633519826971249769988961865928963810319)) (.leaf (-1567847573772124685414599868928249267586904660685662905205843764653431681190451315250287873410612791478644336632361143476715215182523807620225625))))
def d2Part2 : Table Int := (.fork (.fork (.leaf (241145184451786772611691281167266086657271629299688398670905901808732066402435021152253475276383073615188249495864414074043202029685599015)) (.leaf (1381445923437394321162390133063011701548140520113974682386737188993470489978356311792549771622116274168592335329695))) (.fork (.leaf (3727177718618310268422581414431492403280228579110855449971187461220392546861808998958907364971342820720700413256924486669886391)) (.leaf (90304615896395271323005425878387465764881515844907537986201240488753663686418998359802460212968103900623))))
def d2Part3 : Table Int := (.fork (.fork (.leaf (-281834714233942798019412592073276011796568580611810844725366006689260657491792221002071006007091501803570171008965392240801592840145)) (.leaf (15683594553185520881179209036672131244529143664735584366172410173614430989003392612044057583488665027278961556135))) (.fork (.leaf (-7085491430193476452116760598201702598105296849659256238312613956694341051011423288320826739465920526343987824497967576705)) (.leaf (-1567847573772124685414599868928249267586904660685662905205843764653431681190451315250287873410612791478644336632361143476715215182523807620225625))))
def d2Tree : Table Int := (.fork (.fork d2Part0 d2Part1) (.fork d2Part2 d2Part3))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l2 d2 i k=
  15639953227989534711276461422665376582330666061489890472598944073608935630662728166871703646000377005460264297553278303600219954039318895315855*(8*coeff task 14 i k-(if i=k then (-1) else 0)))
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
theorem count2 : (Finset.univ.filter fun i => sym.eigenvalues i<((-1:ℝ)/8)).card=7 := by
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l2 d2 (-1) 8 15639953227989534711276461422665376582330666061489890472598944073608935630662728166871703646000377005460264297553278303600219954039318895315855
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (43)) (.leaf (18477904435811))) (.fork (.leaf (26921981)) (.leaf (9880223572583673579))))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (68797)) (.leaf (3599567691708299))) (.fork (.leaf (1045306237)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.fork (.leaf (1655)) (.leaf (83812581373447))) (.fork (.leaf (378552561)) (.leaf (129717834665417631665))))
def l3DataPart3 : Table Int := (.fork (.fork (.leaf (1287367)) (.leaf (49122799778557393))) (.fork (.leaf (488465620183)) (.leaf (1))))
def l3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (-316960104))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-834472))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4736))) (.fork (.leaf (0)) (.leaf (5885676304))))
def l3DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-25574128))) (.fork (.leaf (-16)) (.leaf (1))))
def l3DataPart8 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart2 l3DataPart3)) (.fork (.fork l3DataPart4 l3DataPart5) (.fork l3DataPart6 l3DataPart7)))
def l3DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-408))))
def l3DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-10360))))
def l3DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-235471528))) (.fork (.leaf (64)) (.leaf (-262127563195584))))
def l3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-170966625960))) (.fork (.leaf (-641448)) (.leaf (1))))
def l3DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-3173906824))) (.fork (.leaf (21232)) (.leaf (-1562718819004656))))
def l3DataPart16 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (-8696670186768))) (.fork (.leaf (28518768)) (.leaf (1))))
def l3DataPart17 : Table Int := (.fork (.fork (.fork l3DataPart9 l3DataPart10) (.fork l3DataPart11 l3DataPart12)) (.fork (.fork l3DataPart13 l3DataPart14) (.fork l3DataPart15 l3DataPart16)))
def l3DataPart18 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8))))
def l3DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (887952))) (.fork (.leaf (0)) (.leaf (-302185748752))))
def l3DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (106536664))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-11787120))) (.fork (.leaf (-16)) (.leaf (2017081808304))))
def l3DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8870121360))) (.fork (.leaf (-5248)) (.leaf (1))))
def l3DataPart23 : Table Int := (.fork (.fork (.fork (.leaf (0)) l3DataPart10) (.fork l3DataPart18 l3DataPart10)) (.fork (.fork l3DataPart19 l3DataPart20) (.fork l3DataPart21 l3DataPart22)))
def l3DataPart24 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (388008))))
def l3DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-280))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (-12779704))))
def l3DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2880))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-214556224048))) (.fork (.leaf (-702312)) (.leaf (-13094958717065536))))
def l3DataPart29 : Table Int := (.fork (.fork (.leaf (408)) (.leaf (-100825607747504))) (.fork (.leaf (479652072)) (.leaf (1))))
def l3DataPart30 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1529223009088))) (.fork (.leaf (-552248)) (.leaf (2834401888163030736))))
def l3DataPart31 : Table Int := (.fork (.fork (.leaf (4736)) (.leaf (831539706632064))) (.fork (.leaf (2088663792)) (.leaf (1))))
def l3DataPart32 : Table Int := (.fork (.fork (.fork l3DataPart24 l3DataPart25) (.fork l3DataPart26 l3DataPart27)) (.fork (.fork l3DataPart28 l3DataPart29) (.fork l3DataPart30 l3DataPart31)))
def l3DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8504))) (.fork (.leaf (0)) (.leaf (7990091592))))
def l3DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-15195632))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-672104))) (.fork (.leaf (0)) (.leaf (-215444634664))))
def l3DataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-177740328))) (.fork (.leaf (-216)) (.leaf (1))))
def l3DataPart37 : Table Int := (.fork (.fork (.fork (.leaf (0)) l3DataPart10) (.fork (.leaf (0)) l3DataPart10)) (.fork (.fork l3DataPart33 l3DataPart34) (.fork l3DataPart35 l3DataPart36)))
def l3DataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (15096))))
def l3DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart40 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-816656))))
def l3DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (280))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (6288705992))) (.fork (.leaf (10872)) (.leaf (-1919625606595824))))
def l3DataPart43 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (2702441238576))) (.fork (.leaf (-20171888)) (.leaf (1))))
def l3DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (127040808848))) (.fork (.leaf (-1536784)) (.leaf (-105967312997154520))))
def l3DataPart45 : Table Int := (.fork (.fork (.leaf (-128)) (.leaf (-584596268441712))) (.fork (.leaf (-338701224)) (.leaf (1))))
def l3DataPart46 : Table Int := (.fork (.fork (.fork l3DataPart38 l3DataPart39) (.fork l3DataPart40 l3DataPart41)) (.fork (.fork l3DataPart42 l3DataPart43) (.fork l3DataPart44 l3DataPart45)))
def l3DataPart47 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (280))))
def l3DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-15256432))) (.fork (.leaf (-8)) (.leaf (-5415441654976))))
def l3DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4394857984))) (.fork (.leaf (13240)) (.leaf (1))))
def l3DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (262868672))) (.fork (.leaf (-216)) (.leaf (-64815374830016))))
def l3DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-311277764208))) (.fork (.leaf (296488)) (.leaf (1))))
def l3DataPart52 : Table Int := (.fork (.fork (.fork l3DataPart18 l3DataPart10) (.fork l3DataPart47 l3DataPart10)) (.fork (.fork l3DataPart48 l3DataPart49) (.fork l3DataPart50 l3DataPart51)))
def l3DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (5916600))))
def l3DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (10360))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart55 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (159971776))))
def l3DataPart56 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (193024))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart57 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-11718770788216))) (.fork (.leaf (-5954488)) (.leaf (5082507694100564032))))
def l3DataPart58 : Table Int := (.fork (.fork (.leaf (11384)) (.leaf (1775456660407600))) (.fork (.leaf (-13008486864)) (.leaf (1))))
def l3DataPart59 : Table Int := (.fork (.fork (.leaf (64)) (.leaf (17306570626856))) (.fork (.leaf (685959208)) (.leaf (-112869161719674516048))))
def l3DataPart60 : Table Int := (.fork (.fork (.leaf (121728)) (.leaf (55829826242990440))) (.fork (.leaf (-68204343424)) (.leaf (1))))
def l3DataPart61 : Table Int := (.fork (.fork (.fork l3DataPart53 l3DataPart54) (.fork l3DataPart55 l3DataPart56)) (.fork (.fork l3DataPart57 l3DataPart58) (.fork l3DataPart59 l3DataPart60)))
def l3DataPart62 : Table Int := (.fork (.fork (.fork l3DataPart8 l3DataPart17) (.fork l3DataPart23 l3DataPart32)) (.fork (.fork l3DataPart37 l3DataPart46) (.fork l3DataPart52 l3DataPart61)))
def l3DataTree : Table Int := l3DataPart62
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*15+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (-17846424157033556538680047309534154583437753395555278904175160484165405716027445450968522092261205286226024025030298660135191697094480740066133624745)) (.leaf (85022319244761829418135893875887397856345767225311822288968600390765406762351297867534073446661497892605697059590857335134695))) (.fork (.leaf (-22141665245350655043392680067976674405188169721459704030287171805766136458023455856455781813631841139296954289819484055252979882185425705)) (.leaf (-1581138022605426829606306130321831453759177289594885159710320157973274685783796809623949273395176283775730699642905))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (-6739880052140288481834068190635628056111870226274770314710043878547824033368806914546978638693291466133706763598539565927405260154037594143001)) (.leaf (2543666112960912675306031384436946258620014670510145647296414672523910689821950962336170631947180396570081688647417594095))) (.fork (.leaf (1939322052355632489572230803236109583225358486275193481493227727201661142860851719248219145104373813390571461940730071024351866930255)) (.leaf (50773829062278124380385184975437218408039389308659916763593347184600814825445286456210866857007038313487597206436031260287031181720299836278039961229839))))
def d3Part2 : Table Int := (.fork (.fork (.leaf (10783337859234777364761357890957193101775077580395938914909462528196619767992414169769499753632148209200014516634621546909481387972495915447814879)) (.leaf (495516057598090411021005709218009767925365597885297052676046351544492332422004290050198555043082149609561478829176756316855))) (.fork (.leaf (75298524164287285672985591982485431921259353175545983952169605071232720556224905041807154663708066769553045378081697166906402072893135)) (.leaf (-598760584518275915926192387688129725027527223166358249318753987671456486110085125721801049009050838193610931001))))
def d3Part3 : Table Int := (.fork (.fork (.leaf (-8664585534888013625823392129440916562926613175951181652819376773675765166596141926564258402644620668738040274261794019584046900033115823465)) (.leaf (-4339964823675955913812453928183497419556817612200912584647366148098720855815097178249867687946219615367896754376584505))) (.fork (.leaf (-1502941658919541641682167200672751078537500034803258695710807894675003625349592918174447667458289891958967081332533541894159622585)) (.leaf (50773829062278124380385184975437218408039389308659916763593347184600814825445286456210866857007038313487597206436031260287031181720299836278039961229839))))
def d3Tree : Table Int := (.fork (.fork d3Part0 d3Part1) (.fork d3Part2 d3Part3))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l3 d3 i k=
  767396238752442931163242034309968647087823396008876992879531900819112445789180154391646449967231827307719033076302842385813242975062671822843745864035*(8*coeff task 14 i k-(if i=k then (3) else 0)))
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l3 d3 (3) 8 767396238752442931163242034309968647087823396008876992879531900819112445789180154391646449967231827307719033076302842385813242975062671822843745864035
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (73)) (.leaf (85194225559841))) (.fork (.leaf (127941071)) (.leaf (815834085088904391))))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (41527)) (.leaf (702070825261169))) (.fork (.leaf (24037391513)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.fork (.leaf (575)) (.leaf (141409573369807))) (.fork (.leaf (2731910199)) (.leaf (143391883654042292695))))
def l4DataPart3 : Table Int := (.fork (.fork (.leaf (2376007)) (.leaf (24625425588907159))) (.fork (.leaf (1223764782617)) (.leaf (1))))
def l4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (996380664))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-731512))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-896))) (.fork (.leaf (0)) (.leaf (61294315376))))
def l4DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-45891568))) (.fork (.leaf (-16)) (.leaf (1))))
def l4DataPart8 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart2 l4DataPart3)) (.fork (.fork l4DataPart4 l4DataPart5) (.fork l4DataPart6 l4DataPart7)))
def l4DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-648))))
def l4DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-3640))))
def l4DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (838967608))) (.fork (.leaf (64)) (.leaf (-241861114094784))))
def l4DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-350238564360))) (.fork (.leaf (-369528)) (.leaf (1))))
def l4DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (11253855304))) (.fork (.leaf (7792)) (.leaf (-3628474672377456))))
def l4DataPart16 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (-62474284881168))) (.fork (.leaf (49769328)) (.leaf (1))))
def l4DataPart17 : Table Int := (.fork (.fork (.fork l4DataPart9 l4DataPart10) (.fork l4DataPart11 l4DataPart12)) (.fork (.fork l4DataPart13 l4DataPart14) (.fork l4DataPart15 l4DataPart16)))
def l4DataPart18 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8))))
def l4DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (643632))) (.fork (.leaf (0)) (.leaf (-247273149008))))
def l4DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (181879736))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-30656880))) (.fork (.leaf (-16)) (.leaf (-95223185865936))))
def l4DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (30218738160))) (.fork (.leaf (-1408)) (.leaf (1))))
def l4DataPart23 : Table Int := (.fork (.fork (.fork (.leaf (0)) l4DataPart10) (.fork l4DataPart18 l4DataPart10)) (.fork (.fork l4DataPart19 l4DataPart20) (.fork l4DataPart21 l4DataPart22)))
def l4DataPart24 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-83592))))
def l4DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-520))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (-26722744))))
def l4DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (960))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (420976025488))) (.fork (.leaf (-361272)) (.leaf (6574552072937792))))
def l4DataPart29 : Table Int := (.fork (.fork (.leaf (648)) (.leaf (-1559223663630224))) (.fork (.leaf (-1555790712)) (.leaf (1))))
def l4DataPart30 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-14959095689792))) (.fork (.leaf (-8501048)) (.leaf (-208630619699581776))))
def l4DataPart31 : Table Int := (.fork (.fork (.leaf (896)) (.leaf (41359322937984))) (.fork (.leaf (-69338451312)) (.leaf (1))))
def l4DataPart32 : Table Int := (.fork (.fork (.fork l4DataPart24 l4DataPart25) (.fork l4DataPart26 l4DataPart27)) (.fork (.fork l4DataPart28 l4DataPart29) (.fork l4DataPart30 l4DataPart31)))
def l4DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3704))) (.fork (.leaf (0)) (.leaf (-13241029512))))
def l4DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-30697712))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-315704))) (.fork (.leaf (0)) (.leaf (-286221821576))))
def l4DataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1079804088))) (.fork (.leaf (-456)) (.leaf (1))))
def l4DataPart37 : Table Int := (.fork (.fork (.fork (.leaf (0)) l4DataPart10) (.fork (.leaf (0)) l4DataPart10)) (.fork (.fork l4DataPart33 l4DataPart34) (.fork l4DataPart35 l4DataPart36)))
def l4DataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (4536))))
def l4DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart40 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-265136))))
def l4DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (520))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (7775821048))) (.fork (.leaf (4152)) (.leaf (-3715258670884464))))
def l4DataPart43 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-23513349654864))) (.fork (.leaf (-38573168)) (.leaf (1))))
def l4DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (209114905552))) (.fork (.leaf (-1092784)) (.leaf (7715343190949960))))
def l4DataPart45 : Table Int := (.fork (.fork (.leaf (-128)) (.leaf (-264084787121232))) (.fork (.leaf (1062850104)) (.leaf (1))))
def l4DataPart46 : Table Int := (.fork (.fork (.fork l4DataPart38 l4DataPart39) (.fork l4DataPart40 l4DataPart41)) (.fork (.fork l4DataPart42 l4DataPart43) (.fork l4DataPart44 l4DataPart45)))
def l4DataPart47 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (520))))
def l4DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-30685552))) (.fork (.leaf (-8)) (.leaf (23472817755584))))
def l4DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (14125846016))) (.fork (.leaf (4600)) (.leaf (1))))
def l4DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-531438272))) (.fork (.leaf (-456)) (.leaf (-627022564815296))))
def l4DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (386033097168))) (.fork (.leaf (-21512)) (.leaf (1))))
def l4DataPart52 : Table Int := (.fork (.fork (.fork l4DataPart18 l4DataPart10) (.fork l4DataPart47 l4DataPart10)) (.fork (.fork l4DataPart48 l4DataPart49) (.fork l4DataPart50 l4DataPart51)))
def l4DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (19099320))))
def l4DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3640))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart55 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (128))) (.fork (.leaf (0)) (.leaf (-7539136))))
def l4DataPart56 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (361984))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart57 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-7607289615736))) (.fork (.leaf (-15819448)) (.leaf (-358284059984450752))))
def l4DataPart58 : Table Int := (.fork (.fork (.leaf (4664)) (.leaf (-687929084979920))) (.fork (.leaf (-204849456)) (.leaf (1))))
def l4DataPart59 : Table Int := (.fork (.fork (.leaf (64)) (.leaf (-213948228314824))) (.fork (.leaf (-2078682808)) (.leaf (117728027047657201008))))
def l4DataPart60 : Table Int := (.fork (.fork (.leaf (-16512)) (.leaf (1471877724219400))) (.fork (.leaf (275303730304)) (.leaf (1))))
def l4DataPart61 : Table Int := (.fork (.fork (.fork l4DataPart53 l4DataPart54) (.fork l4DataPart55 l4DataPart56)) (.fork (.fork l4DataPart57 l4DataPart58) (.fork l4DataPart59 l4DataPart60)))
def l4DataPart62 : Table Int := (.fork (.fork (.fork l4DataPart8 l4DataPart17) (.fork l4DataPart23 l4DataPart32)) (.fork (.fork l4DataPart37 l4DataPart46) (.fork l4DataPart52 l4DataPart61)))
def l4DataTree : Table Int := l4DataPart62
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*15+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (-377655614682698159090433868316580588499276451874716773471049168778507631766698339192476016332621944517983251261016971547043415157439841422839201925)) (.leaf (-264429982086216015944631729247917981590985107023695133159560779085988245130536603173043025405895157977812127462862166442325))) (.fork (.leaf (-90690356325292299068473430600801485914260291806132101007193279838376929658179056858086259965116228950487339481884763817144510084132325)) (.leaf (196035703282827075520538501385993895788122432800390580957278193551639407042081258889184550982602320949663532249675))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-1154570357968758539016592552655019959165265175275355665444968305411819324209978788490704285311762675087775364254549483172673171524575773074501)) (.leaf (277689250143048370501879746277659415648044305009396496762211826713936961201070344881445004081583827035022170856821754675))) (.fork (.leaf (419821860839818621890911112819382428109347702629877995571601667340471535020436931600759487652409393486612854854768877190176657075)) (.leaf (-1361445748962853427368017197135219245004890171314059303378928053625920161270829322350457606808853639929937271628122682836523305739122639907144642277445))))
def d4Part2 : Table Int := (.fork (.fork (.leaf (656792373361214189722493684028835806085698177173420475601824641353926316115997111639088724056733816553014350019159950516597243752069289431024699)) (.leaf (2288388910550582802909720118139132503517701192516621414294890416204092664982458710991599429301458155462542803779764247075))) (.fork (.leaf (-78875550719150406317139105355167838788350983111290956060374619674291297415497897318773090564876183106178510233064425857023595368725)) (.leaf (-235663536223933035295218336559321067803103456554261937588094801961492795685265929266222995541715910860542765645))))
def d4Part3 : Table Int := (.fork (.fork (.leaf (-279409090895791199240802202088056338436724923699016672775314540576604408749948044505826356595019938146424162237891535178257923325407319725)) (.leaf (-11162261044072748923091152252710588100924573895411827135962476869593464111268424330917212743788027627587504884853318925))) (.fork (.leaf (-937202671365325456981077698276485914101685161136662840985739739064200307235925782109828711267707877327447120333305102530702525)) (.leaf (-1361445748962853427368017197135219245004890171314059303378928053625920161270829322350457606808853639929937271628122682836523305739122639907144642277445))))
def d4Tree : Table Int := (.fork (.fork d4Part0 d4Part1) (.fork d4Part2 d4Part3))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l4 d4 i k=
  27568859871836965613601672387110382960447180986854324463386589320831057118968978761050749192281401949812777342054238922934169306493108423867261740525*(8*coeff task 14 i k-(if i=k then (33) else 0)))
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
theorem count4 : (Finset.univ.filter fun i => sym.eigenvalues i<((33:ℝ)/8)).card=10 := by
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l4 d4 (33) 8 27568859871836965613601672387110382960447180986854324463386589320831057118968978761050749192281401949812777342054238922934169306493108423867261740525
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (139)) (.leaf (822131600212468163))) (.fork (.leaf (15417725923)) (.leaf (26698286801908513422483915))))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (1127267)) (.leaf (3627643251000334579883))) (.fork (.leaf (102103751181347)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.fork (.leaf (8137)) (.leaf (59529098964316394297))) (.fork (.leaf (1372327270065)) (.leaf (2714390348385680562524011121))))
def l5DataPart3 : Table Int := (.fork (.fork (.leaf (127283897)) (.leaf (350427813967095293305681))) (.fork (.leaf (12743203568677673)) (.leaf (1))))
def l5DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-128))) (.fork (.leaf (0)) (.leaf (141667897752))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8770904))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-7552))) (.fork (.leaf (0)) (.leaf (-22374545336080))))
def l5DataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2138262800))) (.fork (.leaf (-16)) (.leaf (1))))
def l5DataPart8 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart2 l5DataPart3)) (.fork (.fork l5DataPart4 l5DataPart5) (.fork l5DataPart6 l5DataPart7)))
def l5DataPart9 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1176))))
def l5DataPart10 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-61832))))
def l5DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (8))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (108029762648))) (.fork (.leaf (-64)) (.leaf (592448736920700096))))
def l5DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-997464538512984))) (.fork (.leaf (-9504600)) (.leaf (1))))
def l5DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5500963317640))) (.fork (.leaf (123152)) (.leaf (947750237949216101136))))
def l5DataPart16 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (-119763147892808976))) (.fork (.leaf (2248306320)) (.leaf (1))))
def l5DataPart17 : Table Int := (.fork (.fork (.fork l5DataPart9 l5DataPart10) (.fork l5DataPart11 l5DataPart12)) (.fork (.fork l5DataPart13 l5DataPart14) (.fork l5DataPart15 l5DataPart16)))
def l5DataPart18 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (8))))
def l5DataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (16418160))) (.fork (.leaf (0)) (.leaf (-1316900723339504))))
def l5DataPart20 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (87685561816))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1789295760))) (.fork (.leaf (-16)) (.leaf (-101504680753246800))))
def l5DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-19529997466512))) (.fork (.leaf (-7040)) (.leaf (1))))
def l5DataPart23 : Table Int := (.fork (.fork (.fork (.leaf (0)) l5DataPart10) (.fork l5DataPart18 l5DataPart10)) (.fork (.fork l5DataPart19 l5DataPart20) (.fork l5DataPart21 l5DataPart22)))
def l5DataPart24 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (10397016))))
def l5DataPart25 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1048))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (-1095551816))))
def l5DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3264))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1723058139391024))) (.fork (.leaf (-10070424)) (.leaf (15865717403259129075392))))
def l5DataPart29 : Table Int := (.fork (.fork (.leaf (-1176)) (.leaf (13438508762685271472))) (.fork (.leaf (-154660296216)) (.leaf (1))))
def l5DataPart30 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (2162368892922688))) (.fork (.leaf (-792014536)) (.leaf (3266692997416584060970704))))
def l5DataPart31 : Table Int := (.fork (.fork (.leaf (7552)) (.leaf (-157452400705780480128))) (.fork (.leaf (22837699010832)) (.leaf (1))))
def l5DataPart32 : Table Int := (.fork (.fork (.fork l5DataPart24 l5DataPart25) (.fork l5DataPart26 l5DataPart27)) (.fork (.fork l5DataPart28 l5DataPart29) (.fork l5DataPart30 l5DataPart31)))
def l5DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (57544))) (.fork (.leaf (0)) (.leaf (-8432727287112))))
def l5DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1932102160))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart35 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-10149784))) (.fork (.leaf (0)) (.leaf (-759300235907288))))
def l5DataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (113336288472))) (.fork (.leaf (984)) (.leaf (1))))
def l5DataPart37 : Table Int := (.fork (.fork (.fork (.leaf (0)) l5DataPart10) (.fork (.leaf (0)) l5DataPart10)) (.fork (.fork l5DataPart33 l5DataPart34) (.fork l5DataPart35 l5DataPart36)))
def l5DataPart38 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (69384))))
def l5DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart40 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-18283504))))
def l5DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1048))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-11235826376648))) (.fork (.leaf (61320)) (.leaf (1219012263462882705168))))
def l5DataPart43 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (-186112319339022288))) (.fork (.leaf (-2033822608)) (.leaf (1))))
def l5DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1288665743147632))) (.fork (.leaf (-18841328)) (.leaf (-26096632752253964183512))))
def l5DataPart45 : Table Int := (.fork (.fork (.leaf (128)) (.leaf (9597318054678304368))) (.fork (.leaf (136503161688)) (.leaf (1))))
def l5DataPart46 : Table Int := (.fork (.fork (.fork l5DataPart38 l5DataPart39) (.fork l5DataPart40 l5DataPart41)) (.fork (.fork l5DataPart42 l5DataPart43) (.fork l5DataPart44 l5DataPart45)))
def l5DataPart47 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-1048))))
def l5DataPart48 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1822788752))) (.fork (.leaf (-8)) (.leaf (-14107202138328256))))
def l5DataPart49 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-5307662726656))) (.fork (.leaf (65096)) (.leaf (1))))
def l5DataPart50 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-37115924800))) (.fork (.leaf (984)) (.leaf (2118966330546080192))))
def l5DataPart51 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1714627251366000))) (.fork (.leaf (9186008)) (.leaf (1))))
def l5DataPart52 : Table Int := (.fork (.fork (.fork l5DataPart18 l5DataPart10) (.fork l5DataPart47 l5DataPart10)) (.fork (.fork l5DataPart48 l5DataPart49) (.fork l5DataPart50 l5DataPart51)))
def l5DataPart53 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-16))) (.fork (.leaf (0)) (.leaf (866411592))))
def l5DataPart54 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (61832))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart55 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-128))) (.fork (.leaf (0)) (.leaf (-14942987840))))
def l5DataPart56 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-733696))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart57 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (105799895668560008))) (.fork (.leaf (-896454728)) (.leaf (931371222033374850883648))))
def l5DataPart58 : Table Int := (.fork (.fork (.leaf (60808)) (.leaf (-1118059858872966100688))) (.fork (.leaf (16159711778256)) (.leaf (1))))
def l5DataPart59 : Table Int := (.fork (.fork (.leaf (-64)) (.leaf (3775895196754863064))) (.fork (.leaf (-175340566232)) (.leaf (303792298988734082264234928))))
def l5DataPart60 : Table Int := (.fork (.fork (.leaf (1131648)) (.leaf (-51562049850008730290072))) (.fork (.leaf (138099369021568)) (.leaf (1))))
def l5DataPart61 : Table Int := (.fork (.fork (.fork l5DataPart53 l5DataPart54) (.fork l5DataPart55 l5DataPart56)) (.fork (.fork l5DataPart57 l5DataPart58) (.fork l5DataPart59 l5DataPart60)))
def l5DataPart62 : Table Int := (.fork (.fork (.fork l5DataPart8 l5DataPart17) (.fork l5DataPart23 l5DataPart32)) (.fork (.fork l5DataPart37 l5DataPart46) (.fork l5DataPart52 l5DataPart61)))
def l5DataTree : Table Int := l5DataPart62
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*15+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-106164603615822692287974866697911648714205621087353895084932754100704551114979985697968956425858165526918487620618049885717789636419725446472651675185933024711675862083975976096654514976408412058144372405)) (.leaf (-1408557500219492448577971315276182799958386364084930433138580152349107715022363812969794503108137708768340022410885793435623498324409617968492983307596765809991922519599205))) (.fork (.leaf (-7519704218561136607500575851068916539675589860955661865343845500869517144517273903095653415851487266382393077106540065838039428377606199977917885050920163977833100108355443888082070555445)) (.leaf (-1577293738585141476701443650731172887279079092714342649030581969968749544266642245261409329417922248422033410278309611273730245133933010494490085993599154533))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-1608805096313912801794937780447896701147627133839147271134710522600538062803839801141298342894543358923148696560954788501713447295230078145100576145729599918876026339883704349060929533872517221605)) (.leaf (-68334600936699416643605872459631669583284331597470507356235791576162081525018695297163609017082312920567701013656703210620512253988055678833079540028890578611538045))) (.fork (.leaf (-105316192941727124268397719842643912766144742621356041103414396877822825473760672171117440717080017595496379597596924406690848891482481011850852869169773425912080602930562902496669)) (.leaf (-1564220185307948818184074123600937767039789402837485732398328457227672143963021361966734405185202085405255912612908424341476536704860287929296239547960771415146760737122230188996253867229563283741044627668125))))
def d5Part2 : Table Int := (.fork (.fork (.leaf (-13047143125946011095978231129152224249011382707060820337339652709930508924048173245418330641005059054555547206663149795467345414332029672664698497626389704401090802763177580938509833473812020653575565)) (.leaf (-301525393055995212962425856247899937570184228506105930012362589794895343754172521617833597026373686923636596627393646221142621875897822833111827286329445544663374077845))) (.fork (.leaf (-697455540018866337947803377908198306934198941718473506121869255297001807060327299874682120132382514487541459114378532260797837739245861675181694339129726522838962730368296610301986141)) (.leaf (-203628633267540113909095157802895080551494285574206374728200562162487984015500835951840252631042296104629563872132227250352847740969546721913264362729413))))
def d5Part3 : Table Int := (.fork (.fork (.leaf (-102847629411490351118063337733166163644708662463792582852983669429924652739339403333060619727355608161161666380441581813278723864349369707518331153058597463745898873033669783761482284103233205)) (.leaf (-11608374277704501794278718582050011679366057848278110802614237603763652106608622633187990607121408434382942745739897920220058866793959073326857743419682555332165))) (.fork (.leaf (-11341597328681496253006705292637477639208023362875510884207407768715601418877224968255661179897363928403433141036691218797020855325141195584463837661454315263666937313440213445)) (.leaf (-1564220185307948818184074123600937767039789402837485732398328457227672143963021361966734405185202085405255912612908424341476536704860287929296239547960771415146760737122230188996253867229563283741044627668125))))
def d5Tree : Table Int := (.fork (.fork d5Part0 d5Part1) (.fork d5Part2 d5Part3))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 15).all fun k => decide (IntegerLDL.gram 15 l5 d5 i k=
  14756879902599354228028506471009719171274581331142191416805652819997932604982218012017684943194285008241669779265908934114772759462341837059698582850844690434922944829672660677434977581720769276082067764295*(8*coeff task 14 i k-(if i=k then (99) else 0)))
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
  have raw := IntegerLDL.count (n:=15) (w:=14) task l5 d5 (99) 8 14756879902599354228028506471009719171274581331142191416805652819997932604982218012017684943194285008241669779265908934114772759462341837059698582850844690434922944829672660677434977581720769276082067764295
    (by decide) (by decide) (by
      have h : ∀ k : Fin 15, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts20
