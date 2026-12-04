import IntegerLDL

namespace SpectralMenus.BandTestCounts17
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (3)) (.leaf (5))) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (-2))) (.fork (.leaf (-4)) (.leaf (-2))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (0))) (.fork (.leaf (5)) (.leaf (-2))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (2)) (.leaf (-4))) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2)) (.leaf (-2))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1)) (.leaf (-2))))
def taskDataPart7 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart4) (.fork taskDataPart5 taskDataPart6)))
def taskDataPart8 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (1)) (.leaf (-2))))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (-2))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart11 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (2))) (.leaf (-2)))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.leaf (-2)))
def taskDataPart13 : Table Int := (.fork (.fork (.fork taskDataPart8 taskDataPart9) (.fork taskDataPart10 taskDataPart11)) (.fork (.fork taskDataPart10 taskDataPart12) (.fork taskDataPart10 taskDataPart5)))
def taskDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (-1)) (.leaf (-2))))
def taskDataPart15 : Table Int := (.fork (.leaf (-2)) (.fork (.leaf (1)) (.leaf (-2))))
def taskDataPart16 : Table Int := (.fork (.leaf (-1)) (.fork (.leaf (2)) (.leaf (-2))))
def taskDataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (-1)) (.leaf (-2))))
def taskDataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (2)) (.leaf (-2))))
def taskDataPart19 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (1)) (.leaf (-2))))
def taskDataPart20 : Table Int := (.fork (.fork (.fork taskDataPart14 taskDataPart9) (.fork taskDataPart15 taskDataPart16)) (.fork (.fork taskDataPart10 taskDataPart17) (.fork taskDataPart18 taskDataPart19)))
def taskDataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart22 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart23 : Table Int := (.fork (.fork (.leaf (2)) (.leaf (0))) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart24 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (0)) (.leaf (-2))))
def taskDataPart25 : Table Int := (.fork (.fork (.fork taskDataPart17 taskDataPart21) (.fork taskDataPart22 taskDataPart23)) (.fork (.fork taskDataPart21 taskDataPart5) (.fork taskDataPart24 taskDataPart17)))
def taskDataTree : Table Int := (.fork (.fork taskDataPart7 taskDataPart13) (.fork taskDataPart20 taskDataPart25))
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*8+j)
noncomputable def H := matrix 12 7 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (105)) (.leaf (45917992584856208))) (.fork (.leaf (356880072)) (.leaf (1))))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-982922512)) (.leaf (1))))
def l0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1100435344))) (.fork (.leaf (-16)) (.leaf (1))))
def l0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (187735522650489785)) (.leaf (1))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (-20844032)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart1 l0DataPart2)) (.fork (.fork l0DataPart3 l0DataPart4) (.fork l0DataPart5 l0DataPart1)))
def l0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart8 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (490556744)) (.leaf (1))))
def l0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8)) (.leaf (1))))
def l0DataPart10 : Table Int := (.fork (.fork (.leaf (5226761993)) (.leaf (1))) (.fork (.leaf (-27709241239721232)) (.leaf (1))))
def l0DataPart11 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (2222921284578560))) (.fork (.leaf (599723016)) (.leaf (1))))
def l0DataPart12 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-975900432)) (.leaf (1))))
def l0DataPart13 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart8) (.fork l0DataPart9 l0DataPart10)) (.fork (.fork l0DataPart11 l0DataPart1) (.fork l0DataPart1 l0DataPart12)))
def l0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (490584974308438391753))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (41736)) (.leaf (1))))
def l0DataPart16 : Table Int := (.fork (.fork (.leaf (84104)) (.leaf (1))) (.fork (.leaf (705074058368)) (.leaf (1))))
def l0DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (259572041728))) (.fork (.leaf (103056)) (.leaf (1))))
def l0DataPart18 : Table Int := (.fork (.fork (.leaf (751065)) (.leaf (1))) (.fork (.leaf (9348418941840)) (.leaf (1))))
def l0DataPart19 : Table Int := (.fork (.fork (.fork l0DataPart14 l0DataPart15) (.fork l0DataPart1 l0DataPart16)) (.fork (.fork l0DataPart17 l0DataPart1) (.fork l0DataPart18 l0DataPart1)))
def l0DataPart20 : Table Int := (.fork (.fork (.leaf (-76808)) (.leaf (1))) (.fork (.leaf (-11208849231056)) (.leaf (1))))
def l0DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (59272)) (.leaf (1))))
def l0DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-120206152336573165256))) (.fork (.leaf (25839696363889)) (.leaf (1))))
def l0DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-72712)) (.leaf (1))))
def l0DataPart24 : Table Int := (.fork (.fork (.leaf (26880)) (.leaf (1))) (.fork (.leaf (6478529549576)) (.leaf (1))))
def l0DataPart25 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart20) (.fork l0DataPart21 l0DataPart1)) (.fork (.fork l0DataPart22 l0DataPart23) (.fork l0DataPart1 l0DataPart24)))
def l0DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3890112266535224464))) (.fork (.leaf (616755350529)) (.leaf (1))))
def l0DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1680)) (.leaf (1))))
def l0DataPart28 : Table Int := (.fork (.fork (.leaf (-584)) (.leaf (1))) (.fork (.leaf (90943871248)) (.leaf (1))))
def l0DataPart29 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (89338273040))) (.fork (.leaf (-1096)) (.leaf (1))))
def l0DataPart30 : Table Int := (.fork (.fork (.leaf (-1936)) (.leaf (1))) (.fork (.leaf (-78819885072)) (.leaf (1))))
def l0DataPart31 : Table Int := (.fork (.fork (.fork l0DataPart26 l0DataPart27) (.fork l0DataPart1 l0DataPart28)) (.fork (.fork l0DataPart29 l0DataPart1) (.fork l0DataPart30 l0DataPart1)))
def l0DataPart32 : Table Int := (.fork (.fork (.leaf (-1424)) (.leaf (1))) (.fork (.leaf (-84080313040)) (.leaf (1))))
def l0DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-128)) (.leaf (1))))
def l0DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (13242193933312341449)) (.leaf (1))))
def l0DataPart35 : Table Int := (.fork (.fork (.leaf (9089)) (.leaf (1713962174385089360))) (.fork (.leaf (51057588488)) (.leaf (1))))
def l0DataPart36 : Table Int := (.fork (.fork (.leaf (256)) (.leaf (1))) (.fork (.leaf (-76962789392)) (.leaf (1))))
def l0DataPart37 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart32) (.fork l0DataPart33 l0DataPart34)) (.fork (.fork l0DataPart35 l0DataPart1) (.fork l0DataPart1 l0DataPart36)))
def l0DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (4478472)) (.leaf (1))))
def l0DataPart39 : Table Int := (.fork (.fork (.leaf (-7783432)) (.leaf (1))) (.fork (.leaf (281106940586760)) (.leaf (1))))
def l0DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (257578024903816))) (.fork (.leaf (1473792)) (.leaf (1))))
def l0DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1860778882646529)) (.leaf (1))))
def l0DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (12017040)) (.leaf (1))))
def l0DataPart43 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart38) (.fork l0DataPart1 l0DataPart39)) (.fork (.fork l0DataPart40 l0DataPart1) (.fork l0DataPart41 l0DataPart42)))
def l0DataPart44 : Table Int := (.fork (.fork (.leaf (68777209)) (.leaf (1))) (.fork (.leaf (526368090512656)) (.leaf (1))))
def l0DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-4735496)) (.leaf (1))))
def l0DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (5394056)) (.leaf (1))))
def l0DataPart47 : Table Int := (.fork (.fork (.leaf (-1317120)) (.leaf (1))) (.fork (.leaf (-533253829808144)) (.leaf (1))))
def l0DataPart48 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart44) (.fork l0DataPart45 l0DataPart1)) (.fork (.fork l0DataPart1 l0DataPart46) (.fork l0DataPart1 l0DataPart47)))
def l0DataPart49 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart13) (.fork l0DataPart19 l0DataPart25)) (.fork (.fork l0DataPart31 l0DataPart37) (.fork l0DataPart43 l0DataPart48)))
def l0DataTree : Table Int := l0DataPart49
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*12+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (116669934522666556427016074341689485900610503489735481515835694928658004561137163337558039968916373943067332390859726541)) (.leaf (35067679476860724147729941063338429987689851133972794712998485769533236029715751367327037))) (.fork (.leaf (34077755351957118936727680597528429080773450310214384552501871145987456766006494683542216978983986983765)) (.leaf (469817456662034264358403882367073398830202161202530982976160745677468144999304663296783550105153228781850332153252754552965))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (1794546125970295675550801524266669948552631727746134806125856602143178783009983329147154510245390191766554572573)) (.leaf (1885706364490541756780374346029219853539378311521407767337805244956675324174306565))) (.fork (.leaf (768684141457538039722230899577082543254415248368594584533543946227667442606955254940987387698405)) (.leaf (469817456662034264358403882367073398830202161202530982976160745677468144999304663296783550105153228781850332153252754552965))))
def d0Part2 : Table Int := (.fork (.fork (.leaf (12836388439065524967214883303079490141996974748568102268218252275130157834870410753389596211785276041706164857614669)) (.leaf (4927672692499027643174581497583347789575387266793968148315484469730462848591068037077))) (.fork (.leaf (3800166305946329208662023463856855458083593334553982688913417325465358444321428526175470106809947565)) (.leaf (469817456662034264358403882367073398830202161202530982976160745677468144999304663296783550105153228781850332153252754552965))))
def d0Part3 : Table Int := (.fork (.fork (.leaf (237151666607233471702540809035443167843505684760843075979979220396677509242600095601705607792551620595220933)) (.leaf (469817456662034264358403882367073398830202161202530982976160745677468144999304663296783550105153228781850332153252754552965))) (.fork (.leaf (254780437123428378109281991728839152308043569376626259193313555556719361480029665220708978405)) (.leaf (469817456662034264358403882367073398830202161202530982976160745677468144999304663296783550105153228781850332153252754552965))))
def d0Tree : Table Int := (.fork (.fork d0Part0 d0Part1) (.fork d0Part2 d0Part3))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l0 d0 i k=
  12250343124879988424836687805877396019564102866422225559162747967509090478919402150443594196736219264022069901040271286805*(8*coeff task 7 i k-(if i=k then (-81) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l0 d0 (-81) 8 12250343124879988424836687805877396019564102866422225559162747967509090478919402150443594196736219264022069901040271286805
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (51)) (.leaf (-263108977040))) (.fork (.leaf (-1209912)) (.leaf (1))))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-5973520)) (.leaf (1))))
def l1DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-9873808))) (.fork (.leaf (-16)) (.leaf (1))))
def l1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (28457369123677)) (.leaf (1))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (-826880)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart1 l1DataPart2)) (.fork (.fork l1DataPart3 l1DataPart4) (.fork l1DataPart5 l1DataPart1)))
def l1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart8 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (5361992)) (.leaf (1))))
def l1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8)) (.leaf (1))))
def l1DataPart10 : Table Int := (.fork (.fork (.leaf (7574243)) (.leaf (1))) (.fork (.leaf (-3749025713904)) (.leaf (1))))
def l1DataPart11 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (2156096704768))) (.fork (.leaf (6649224)) (.leaf (1))))
def l1DataPart12 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-7467024)) (.leaf (1))))
def l1DataPart13 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart8) (.fork l1DataPart9 l1DataPart10)) (.fork (.fork l1DataPart11 l1DataPart1) (.fork l1DataPart1 l1DataPart12)))
def l1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (9510136602020123))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-4920)) (.leaf (1))))
def l1DataPart16 : Table Int := (.fork (.fork (.leaf (16712)) (.leaf (1))) (.fork (.leaf (-1715069312)) (.leaf (1))))
def l1DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4330129408))) (.fork (.leaf (2832)) (.leaf (1))))
def l1DataPart18 : Table Int := (.fork (.fork (.leaf (23307)) (.leaf (1))) (.fork (.leaf (-7417563408)) (.leaf (1))))
def l1DataPart19 : Table Int := (.fork (.fork (.fork l1DataPart14 l1DataPart15) (.fork l1DataPart1 l1DataPart16)) (.fork (.fork l1DataPart17 l1DataPart1) (.fork l1DataPart18 l1DataPart1)))
def l1DataPart20 : Table Int := (.fork (.fork (.leaf (-16328)) (.leaf (1))) (.fork (.leaf (11537863376)) (.leaf (1))))
def l1DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (5704)) (.leaf (1))))
def l1DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-4292890179805448))) (.fork (.leaf (12616848653)) (.leaf (1))))
def l1DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-12232)) (.leaf (1))))
def l1DataPart24 : Table Int := (.fork (.fork (.leaf (13056)) (.leaf (1))) (.fork (.leaf (-9804554312)) (.leaf (1))))
def l1DataPart25 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart20) (.fork l1DataPart21 l1DataPart1)) (.fork (.fork l1DataPart22 l1DataPart23) (.fork l1DataPart1 l1DataPart24)))
def l1DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-521106161745104))) (.fork (.leaf (422242857)) (.leaf (1))))
def l1DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-816)) (.leaf (1))))
def l1DataPart28 : Table Int := (.fork (.fork (.leaf (-152)) (.leaf (1))) (.fork (.leaf (141500080)) (.leaf (1))))
def l1DataPart29 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (101829296))) (.fork (.leaf (-664)) (.leaf (1))))
def l1DataPart30 : Table Int := (.fork (.fork (.leaf (-1072)) (.leaf (1))) (.fork (.leaf (-113403312)) (.leaf (1))))
def l1DataPart31 : Table Int := (.fork (.fork (.fork l1DataPart26 l1DataPart27) (.fork l1DataPart1 l1DataPart28)) (.fork (.fork l1DataPart29 l1DataPart1) (.fork l1DataPart30 l1DataPart1)))
def l1DataPart32 : Table Int := (.fork (.fork (.leaf (-560)) (.leaf (1))) (.fork (.leaf (-76640368)) (.leaf (1))))
def l1DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-128)) (.leaf (1))))
def l1DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (34725852910961)) (.leaf (1))))
def l1DataPart35 : Table Int := (.fork (.fork (.leaf (1529)) (.leaf (220161318520304))) (.fork (.leaf (119061464)) (.leaf (1))))
def l1DataPart36 : Table Int := (.fork (.fork (.leaf (256)) (.leaf (1))) (.fork (.leaf (-148647344)) (.leaf (1))))
def l1DataPart37 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart32) (.fork l1DataPart33 l1DataPart34)) (.fork (.fork l1DataPart35 l1DataPart1) (.fork l1DataPart1 l1DataPart36)))
def l1DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-2664)) (.leaf (1))))
def l1DataPart39 : Table Int := (.fork (.fork (.leaf (-150424)) (.leaf (1))) (.fork (.leaf (210069954792)) (.leaf (1))))
def l1DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (200520546152))) (.fork (.leaf (36096)) (.leaf (1))))
def l1DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (381510916383)) (.leaf (1))))
def l1DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (372912)) (.leaf (1))))
def l1DataPart43 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart38) (.fork l1DataPart1 l1DataPart39)) (.fork (.fork l1DataPart40 l1DataPart1) (.fork l1DataPart41 l1DataPart42)))
def l1DataPart44 : Table Int := (.fork (.fork (.leaf (617113)) (.leaf (1))) (.fork (.leaf (-30306570544)) (.leaf (1))))
def l1DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-88472)) (.leaf (1))))
def l1DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (55832)) (.leaf (1))))
def l1DataPart47 : Table Int := (.fork (.fork (.leaf (65280)) (.leaf (1))) (.fork (.leaf (-83859374032)) (.leaf (1))))
def l1DataPart48 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart44) (.fork l1DataPart45 l1DataPart1)) (.fork (.fork l1DataPart1 l1DataPart46) (.fork l1DataPart1 l1DataPart47)))
def l1DataPart49 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart13) (.fork l1DataPart19 l1DataPart25)) (.fork (.fork l1DataPart31 l1DataPart37) (.fork l1DataPart43 l1DataPart48)))
def l1DataTree : Table Int := l1DataPart49
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*12+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (6931699119862821881002416782994353537994772690501043508391538010416711872495653548475437199)) (.leaf (32561781897318583025243941560601308654155582485369624007232829483839))) (.fork (.leaf (75632063550200685683622689374188261979868090067667710796432667453168064429601911)) (.leaf (-14535073966415352712319721745257370508659645083340020369687975441304012724565320426498071794417))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (9920099262347098160583806843039462496754608124045325756585714852625622891773850771983)) (.leaf (1070459406728637741727907957707047253598607461489145228160272183))) (.fork (.leaf (-66358517425157055068691508129503973811269168429094896167667429894366439369)) (.leaf (-14535073966415352712319721745257370508659645083340020369687975441304012724565320426498071794417))))
def d1Part2 : Table Int := (.fork (.fork (.leaf (4533485362892623859386799727269034361016855912688713870759671687649909661540649802796231)) (.leaf (-357735641009648251414125240481960275545403756369518554630094068017))) (.fork (.leaf (110537168029949635700474262156135043665599147520756340497949389135615155579399)) (.leaf (-14535073966415352712319721745257370508659645083340020369687975441304012724565320426498071794417))))
def d1Part3 : Table Int := (.fork (.fork (.leaf (24578694294446419193134224466195556012493329133668069027584183139335222887092344239)) (.leaf (-14535073966415352712319721745257370508659645083340020369687975441304012724565320426498071794417))) (.fork (.leaf (73443271950189297988496173238320786461183750922822492131557336980779951)) (.leaf (-14535073966415352712319721745257370508659645083340020369687975441304012724565320426498071794417))))
def d1Tree : Table Int := (.fork (.fork d1Part0 d1Part1) (.fork d1Part2 d1Part3))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l1 d1 i k=
  353516655113003915931123255932712030437733407215553218927968438531252305497278330972247297149*(8*coeff task 7 i k-(if i=k then (-27) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l1 d1 (-27) 8 353516655113003915931123255932712030437733407215553218927968438531252305497278330972247297149
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (25)) (.leaf (41026433552))) (.fork (.leaf (3858632)) (.leaf (1))))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-2109712)) (.leaf (1))))
def l2DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1567856))) (.fork (.leaf (-16)) (.leaf (1))))
def l2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (292586205665)) (.leaf (1))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (1356288)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart1 l2DataPart2)) (.fork (.fork l2DataPart3 l2DataPart4) (.fork l2DataPart5 l2DataPart1)))
def l2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart8 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-1513656)) (.leaf (1))))
def l2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8)) (.leaf (1))))
def l2DataPart10 : Table Int := (.fork (.fork (.leaf (9056633)) (.leaf (1))) (.fork (.leaf (51905898352)) (.leaf (1))))
def l2DataPart11 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (190728541440))) (.fork (.leaf (-3313144)) (.leaf (1))))
def l2DataPart12 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-4508432)) (.leaf (1))))
def l2DataPart13 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart8) (.fork l2DataPart9 l2DataPart10)) (.fork (.fork l2DataPart11 l2DataPart1) (.fork l2DataPart1 l2DataPart12)))
def l2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2050413862289549))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (10744)) (.leaf (1))))
def l2DataPart16 : Table Int := (.fork (.fork (.leaf (-904)) (.leaf (1))) (.fork (.leaf (290174848)) (.leaf (1))))
def l2DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (503134208))) (.fork (.leaf (12144)) (.leaf (1))))
def l2DataPart18 : Table Int := (.fork (.fork (.leaf (17175)) (.leaf (1))) (.fork (.leaf (-434726160)) (.leaf (1))))
def l2DataPart19 : Table Int := (.fork (.fork (.fork l2DataPart14 l2DataPart15) (.fork l2DataPart1 l2DataPart16)) (.fork (.fork l2DataPart17 l2DataPart1) (.fork l2DataPart18 l2DataPart1)))
def l2DataPart20 : Table Int := (.fork (.fork (.leaf (3848)) (.leaf (1))) (.fork (.leaf (606859344)) (.leaf (1))))
def l2DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (3448)) (.leaf (1))))
def l2DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (168138330071192))) (.fork (.leaf (1682147719)) (.leaf (1))))
def l2DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-248)) (.leaf (1))))
def l2DataPart24 : Table Int := (.fork (.fork (.leaf (-6400)) (.leaf (1))) (.fork (.leaf (-192860104)) (.leaf (1))))
def l2DataPart25 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart20) (.fork l2DataPart21 l2DataPart1)) (.fork (.fork l2DataPart22 l2DataPart23) (.fork l2DataPart1 l2DataPart24)))
def l2DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-105657674983536))) (.fork (.leaf (287821089)) (.leaf (1))))
def l2DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (400)) (.leaf (1))))
def l2DataPart28 : Table Int := (.fork (.fork (.leaf (-56)) (.leaf (1))) (.fork (.leaf (214392848)) (.leaf (1))))
def l2DataPart29 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (206644240))) (.fork (.leaf (456)) (.leaf (1))))
def l2DataPart30 : Table Int := (.fork (.fork (.leaf (656)) (.leaf (1))) (.fork (.leaf (-126338832)) (.leaf (1))))
def l2DataPart31 : Table Int := (.fork (.fork (.fork l2DataPart26 l2DataPart27) (.fork l2DataPart1 l2DataPart28)) (.fork (.fork l2DataPart29 l2DataPart1) (.fork l2DataPart30 l2DataPart1)))
def l2DataPart32 : Table Int := (.fork (.fork (.leaf (144)) (.leaf (1))) (.fork (.leaf (-145832400)) (.leaf (1))))
def l2DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (128)) (.leaf (1))))
def l2DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (122417232668969)) (.leaf (1))))
def l2DataPart35 : Table Int := (.fork (.fork (.leaf (31)) (.leaf (136156993748560))) (.fork (.leaf (124624008)) (.leaf (1))))
def l2DataPart36 : Table Int := (.fork (.fork (.leaf (-256)) (.leaf (1))) (.fork (.leaf (-29048592)) (.leaf (1))))
def l2DataPart37 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart32) (.fork l2DataPart33 l2DataPart34)) (.fork (.fork l2DataPart35 l2DataPart1) (.fork l2DataPart1 l2DataPart36)))
def l2DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (80248)) (.leaf (1))))
def l2DataPart39 : Table Int := (.fork (.fork (.leaf (-379768)) (.leaf (1))) (.fork (.leaf (-35866065080)) (.leaf (1))))
def l2DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-27495832376))) (.fork (.leaf (123648)) (.leaf (1))))
def l2DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (10284175801)) (.leaf (1))))
def l2DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (274800)) (.leaf (1))))
def l2DataPart43 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart38) (.fork l2DataPart1 l2DataPart39)) (.fork (.fork l2DataPart40 l2DataPart1) (.fork l2DataPart41 l2DataPart42)))
def l2DataPart44 : Table Int := (.fork (.fork (.leaf (97991)) (.leaf (1))) (.fork (.leaf (-2506187376)) (.leaf (1))))
def l2DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-68984)) (.leaf (1))))
def l2DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (168184)) (.leaf (1))))
def l2DataPart47 : Table Int := (.fork (.fork (.leaf (-198400)) (.leaf (1))) (.fork (.leaf (19303876464)) (.leaf (1))))
def l2DataPart48 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart44) (.fork l2DataPart45 l2DataPart1)) (.fork (.fork l2DataPart1 l2DataPart46) (.fork l2DataPart1 l2DataPart47)))
def l2DataPart49 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart13) (.fork l2DataPart19 l2DataPart25)) (.fork (.fork l2DataPart31 l2DataPart37) (.fork l2DataPart43 l2DataPart48)))
def l2DataTree : Table Int := l2DataPart49
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*12+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (2123315675648456137828156688279771582650752891398410984665626703128772549774701763)) (.leaf (17641326415380183653734725986793026866499229919264452834591555))) (.fork (.leaf (-59813830505033001939659684898613266245811105084871167527654990744595525)) (.leaf (-3475097191104926592402709200795443413622854250286007091745860339735540618594952717525))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (99700224240430865278121645690931660921761416697112785118355951689382192316979)) (.leaf (-634441732390110168765403459698599350464184816118341725))) (.fork (.leaf (-986757284250140291540938135887945780204248474338761512540684405925)) (.leaf (-3475097191104926592402709200795443413622854250286007091745860339735540618594952717525))))
def d2Part2 : Table Int := (.fork (.fork (.leaf (-68494054053176004446069570589670051053250093270916483376310538810605566121764573)) (.leaf (164670445549292665802230943838644657184324924010125132955))) (.fork (.leaf (20364098702366764004110873831416893057107695115320790747207687057475)) (.leaf (-3475097191104926592402709200795443413622854250286007091745860339735540618594952717525))))
def d2Part3 : Table Int := (.fork (.fork (.leaf (31540722632214762821297578516587048694008673425217584662561199522107621739)) (.leaf (-3475097191104926592402709200795443413622854250286007091745860339735540618594952717525))) (.fork (.leaf (-3068463429503258526653270504434363907697582047918843055296201925)) (.leaf (-3475097191104926592402709200795443413622854250286007091745860339735540618594952717525))))
def d2Tree : Table Int := (.fork (.fork d2Part0 d2Part1) (.fork d2Part2 d2Part3))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l2 d2 i k=
  53082891891211403445703917206994289566268822284960274616640667578219313744367544075*(8*coeff task 7 i k-(if i=k then (-1) else 0)))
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
theorem count2 : (Finset.univ.filter fun i => sym.eigenvalues i<((-1:ℝ)/8)).card=6 := by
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l2 d2 (-1) 8 53082891891211403445703917206994289566268822284960274616640667578219313744367544075
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (21)) (.leaf (1371021948560))) (.fork (.leaf (4394568)) (.leaf (1))))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-3592720)) (.leaf (1))))
def l3DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-177808))) (.fork (.leaf (-16)) (.leaf (1))))
def l3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (3209374234373)) (.leaf (1))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (1262080)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart1 l3DataPart2)) (.fork (.fork l3DataPart3 l3DataPart4) (.fork l3DataPart5 l3DataPart1)))
def l3DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart8 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-1263928)) (.leaf (1))))
def l3DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8)) (.leaf (1))))
def l3DataPart10 : Table Int := (.fork (.fork (.leaf (8187653)) (.leaf (1))) (.fork (.leaf (785146297584)) (.leaf (1))))
def l3DataPart11 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (3003648250112))) (.fork (.leaf (-2655096)) (.leaf (1))))
def l3DataPart12 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-5946384)) (.leaf (1))))
def l3DataPart13 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart8) (.fork l3DataPart9 l3DataPart10)) (.fork (.fork l3DataPart11 l3DataPart1) (.fork l3DataPart1 l3DataPart12)))
def l3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3731170436729827))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (10680)) (.leaf (1))))
def l3DataPart16 : Table Int := (.fork (.fork (.leaf (568)) (.leaf (1))) (.fork (.leaf (2903993728)) (.leaf (1))))
def l3DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4142692352))) (.fork (.leaf (12528)) (.leaf (1))))
def l3DataPart18 : Table Int := (.fork (.fork (.leaf (15603)) (.leaf (1))) (.fork (.leaf (-3101572368)) (.leaf (1))))
def l3DataPart19 : Table Int := (.fork (.fork (.fork l3DataPart14 l3DataPart15) (.fork l3DataPart1 l3DataPart16)) (.fork (.fork l3DataPart17 l3DataPart1) (.fork l3DataPart18 l3DataPart1)))
def l3DataPart20 : Table Int := (.fork (.fork (.leaf (2888)) (.leaf (1))) (.fork (.leaf (4079513936)) (.leaf (1))))
def l3DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (3896)) (.leaf (1))))
def l3DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1211802815938552))) (.fork (.leaf (13224501323)) (.leaf (1))))
def l3DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1208)) (.leaf (1))))
def l3DataPart24 : Table Int := (.fork (.fork (.leaf (-5376)) (.leaf (1))) (.fork (.leaf (-716977352)) (.leaf (1))))
def l3DataPart25 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart20) (.fork l3DataPart21 l3DataPart1)) (.fork (.fork l3DataPart22 l3DataPart23) (.fork l3DataPart1 l3DataPart24)))
def l3DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-94991830599344))) (.fork (.leaf (205869177)) (.leaf (1))))
def l3DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (336)) (.leaf (1))))
def l3DataPart28 : Table Int := (.fork (.fork (.leaf (-88)) (.leaf (1))) (.fork (.leaf (214843600)) (.leaf (1))))
def l3DataPart29 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (201315536))) (.fork (.leaf (424)) (.leaf (1))))
def l3DataPart30 : Table Int := (.fork (.fork (.leaf (592)) (.leaf (1))) (.fork (.leaf (-113571792)) (.leaf (1))))
def l3DataPart31 : Table Int := (.fork (.fork (.fork l3DataPart26 l3DataPart27) (.fork l3DataPart1 l3DataPart28)) (.fork (.fork l3DataPart29 l3DataPart1) (.fork l3DataPart30 l3DataPart1)))
def l3DataPart32 : Table Int := (.fork (.fork (.leaf (80)) (.leaf (1))) (.fork (.leaf (-123088528)) (.leaf (1))))
def l3DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (128)) (.leaf (1))))
def l3DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (21226883898161)) (.leaf (1))))
def l3DataPart35 : Table Int := (.fork (.fork (.leaf (151)) (.leaf (73099037728784))) (.fork (.leaf (125043944)) (.leaf (1))))
def l3DataPart36 : Table Int := (.fork (.fork (.leaf (-256)) (.leaf (1))) (.fork (.leaf (2388016)) (.leaf (1))))
def l3DataPart37 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart32) (.fork l3DataPart33 l3DataPart34)) (.fork (.fork l3DataPart35 l3DataPart1) (.fork l3DataPart1 l3DataPart36)))
def l3DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-52824)) (.leaf (1))))
def l3DataPart39 : Table Int := (.fork (.fork (.leaf (360536)) (.leaf (1))) (.fork (.leaf (-331398391512)) (.leaf (1))))
def l3DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-255379919192))) (.fork (.leaf (-117504)) (.leaf (1))))
def l3DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (161676616737)) (.leaf (1))))
def l3DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-249648)) (.leaf (1))))
def l3DataPart43 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart38) (.fork l3DataPart1 l3DataPart39)) (.fork (.fork l3DataPart40 l3DataPart1) (.fork l3DataPart41 l3DataPart42)))
def l3DataPart44 : Table Int := (.fork (.fork (.leaf (11113)) (.leaf (1))) (.fork (.leaf (-1168627376)) (.leaf (1))))
def l3DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (53848)) (.leaf (1))))
def l3DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-147928)) (.leaf (1))))
def l3DataPart47 : Table Int := (.fork (.fork (.leaf (188160)) (.leaf (1))) (.fork (.leaf (133172769712)) (.leaf (1))))
def l3DataPart48 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart44) (.fork l3DataPart45 l3DataPart1)) (.fork (.fork l3DataPart1 l3DataPart46) (.fork l3DataPart1 l3DataPart47)))
def l3DataPart49 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart13) (.fork l3DataPart19 l3DataPart25)) (.fork (.fork l3DataPart31 l3DataPart37) (.fork l3DataPart43 l3DataPart48)))
def l3DataTree : Table Int := l3DataPart49
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*12+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (788238526014691218425383249743934595370322792832768952323269822755445453922377642401)) (.leaf (31901373235154532131077924710519861662461865349902773438621521))) (.fork (.leaf (181922413685144743192454366856830577974302130728320731011668531294291314889)) (.leaf (-1653096018436258709616173287704363498016712341462074421728697667575204487141057762947263))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (7025737131681042653511210590178839993317968080297068019602558294683674150101857)) (.leaf (-208999679529578299997578301577716850465383161004752508343))) (.fork (.leaf (-6080038364647149593765867026599568728531915864878192304469396621751)) (.leaf (-1653096018436258709616173287704363498016712341462074421728697667575204487141057762947263))))
def d3Part2 : Table Int := (.fork (.fork (.leaf (-5220122688839014691558829468502878115035250283660721538564700812949969893525679751)) (.leaf (242979898447124832089419401135769326213575156688970999393857))) (.fork (.leaf (9820332566263737145545325509704438236659485838347856628059830385747641)) (.leaf (-1653096018436258709616173287704363498016712341462074421728697667575204487141057762947263))))
def d3Part3 : Table Int := (.fork (.fork (.leaf (-95463538817946318787023557915684769098444450654625867988840664311818122619039)) (.leaf (-1653096018436258709616173287704363498016712341462074421728697667575204487141057762947263))) (.fork (.leaf (-7741951306999872319232346353558334373632050190665146433103443871)) (.leaf (-1653096018436258709616173287704363498016712341462074421728697667575204487141057762947263))))
def d3Tree : Table Int := (.fork (.fork d3Part0 d3Part1) (.fork d3Part2 d3Part3))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l3 d3 i k=
  16553009046308515586933048244622626502776778649488147998788666277864354532369930490421*(8*coeff task 7 i k-(if i=k then (3) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l3 d3 (3) 8 16553009046308515586933048244622626502776778649488147998788666277864354532369930490421
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (9)) (.leaf (7069292616080))) (.fork (.leaf (-1492152)) (.leaf (1))))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (6794480)) (.leaf (1))))
def l4DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3930992))) (.fork (.leaf (16)) (.leaf (1))))
def l4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (22790608705223)) (.leaf (1))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-3100160)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart1 l4DataPart2)) (.fork (.fork l4DataPart3 l4DataPart4) (.fork l4DataPart5 l4DataPart1)))
def l4DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart8 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (-3944248)) (.leaf (1))))
def l4DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l4DataPart10 : Table Int := (.fork (.fork (.leaf (4952663)) (.leaf (1))) (.fork (.leaf (-5835285374736)) (.leaf (1))))
def l4DataPart11 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (-7150604977408))) (.fork (.leaf (-6516216)) (.leaf (1))))
def l4DataPart12 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (6345456)) (.leaf (1))))
def l4DataPart13 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart8) (.fork l4DataPart9 l4DataPart10)) (.fork (.fork l4DataPart11 l4DataPart1) (.fork l4DataPart1 l4DataPart12)))
def l4DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (33438351387352823))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-2040)) (.leaf (1))))
def l4DataPart16 : Table Int := (.fork (.fork (.leaf (-3448)) (.leaf (1))) (.fork (.leaf (1564451968)) (.leaf (1))))
def l4DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1430976512))) (.fork (.leaf (912)) (.leaf (1))))
def l4DataPart18 : Table Int := (.fork (.fork (.leaf (1287)) (.leaf (1))) (.fork (.leaf (-1705066128)) (.leaf (1))))
def l4DataPart19 : Table Int := (.fork (.fork (.fork l4DataPart14 l4DataPart15) (.fork l4DataPart1 l4DataPart16)) (.fork (.fork l4DataPart17 l4DataPart1) (.fork l4DataPart18 l4DataPart1)))
def l4DataPart20 : Table Int := (.fork (.fork (.leaf (-3848)) (.leaf (1))) (.fork (.leaf (-3322070704)) (.leaf (1))))
def l4DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (904)) (.leaf (1))))
def l4DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-19036352911871048))) (.fork (.leaf (585426593)) (.leaf (1))))
def l4DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (248)) (.leaf (1))))
def l4DataPart24 : Table Int := (.fork (.fork (.leaf (-2304)) (.leaf (1))) (.fork (.leaf (-1873603592)) (.leaf (1))))
def l4DataPart25 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart20) (.fork l4DataPart21 l4DataPart1)) (.fork (.fork l4DataPart22 l4DataPart23) (.fork l4DataPart1 l4DataPart24)))
def l4DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-489331544450416))) (.fork (.leaf (31505697)) (.leaf (1))))
def l4DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-144)) (.leaf (1))))
def l4DataPart28 : Table Int := (.fork (.fork (.leaf (-328)) (.leaf (1))) (.fork (.leaf (15105520)) (.leaf (1))))
def l4DataPart29 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (55368176))) (.fork (.leaf (184)) (.leaf (1))))
def l4DataPart30 : Table Int := (.fork (.fork (.leaf (112)) (.leaf (1))) (.fork (.leaf (-31429872)) (.leaf (1))))
def l4DataPart31 : Table Int := (.fork (.fork (.fork l4DataPart26 l4DataPart27) (.fork l4DataPart1 l4DataPart28)) (.fork (.fork l4DataPart29 l4DataPart1) (.fork l4DataPart30 l4DataPart1)))
def l4DataPart32 : Table Int := (.fork (.fork (.leaf (-400)) (.leaf (1))) (.fork (.leaf (-121095088)) (.leaf (1))))
def l4DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (128)) (.leaf (1))))
def l4DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (583222703521639)) (.leaf (1))))
def l4DataPart35 : Table Int := (.fork (.fork (.leaf (31)) (.leaf (-651755041519664))) (.fork (.leaf (68674424)) (.leaf (1))))
def l4DataPart36 : Table Int := (.fork (.fork (.leaf (-256)) (.leaf (1))) (.fork (.leaf (-166083824)) (.leaf (1))))
def l4DataPart37 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart32) (.fork l4DataPart33 l4DataPart34)) (.fork (.fork l4DataPart35 l4DataPart1) (.fork l4DataPart1 l4DataPart36)))
def l4DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (168)) (.leaf (1))))
def l4DataPart39 : Table Int := (.fork (.fork (.leaf (11608)) (.leaf (1))) (.fork (.leaf (-88664514168)) (.leaf (1))))
def l4DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-72094258168))) (.fork (.leaf (-14592)) (.leaf (1))))
def l4DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (72490553343)) (.leaf (1))))
def l4DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1584)) (.leaf (1))))
def l4DataPart43 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart38) (.fork l4DataPart1 l4DataPart39)) (.fork (.fork l4DataPart40 l4DataPart1) (.fork l4DataPart41 l4DataPart42)))
def l4DataPart44 : Table Int := (.fork (.fork (.leaf (18899)) (.leaf (1))) (.fork (.leaf (191988551696)) (.leaf (1))))
def l4DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-7336)) (.leaf (1))))
def l4DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1576)) (.leaf (1))))
def l4DataPart47 : Table Int := (.fork (.fork (.leaf (11520)) (.leaf (1))) (.fork (.leaf (66618081008)) (.leaf (1))))
def l4DataPart48 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart44) (.fork l4DataPart45 l4DataPart1)) (.fork (.fork l4DataPart1 l4DataPart46) (.fork l4DataPart1 l4DataPart47)))
def l4DataPart49 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart13) (.fork l4DataPart19 l4DataPart25)) (.fork (.fork l4DataPart31 l4DataPart37) (.fork l4DataPart43 l4DataPart48)))
def l4DataTree : Table Int := l4DataPart49
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*12+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (-234166691439004363870437675048602197313541686634531023996301939335962599336372764001)) (.leaf (-1275646346763643578991044661395316485243678847022298510997681))) (.fork (.leaf (-1731995160333441587920439374267425449269054758774884333673884299851311289)) (.leaf (-4031683509986634561301627245022229946609848778179459154409795222212569293070824066857))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-52823526153621557381104821802075839682729909008466281072930732988035776976398097)) (.leaf (-108065819262264599686718888640313147093180821427001097))) (.fork (.leaf (-114263123276369206642092977335240482129768333658820686919586188802729)) (.leaf (-4031683509986634561301627245022229946609848778179459154409795222212569293070824066857))))
def d4Part2 : Table Int := (.fork (.fork (.leaf (7553764239967882705497989517696845074630376988210678193429094817289116107624927871)) (.leaf (-158554029170165920399010215819999161647511570088835137497))) (.fork (.leaf (13506404729177782145603983576228799393156299843775080020839901176525919)) (.leaf (-4031683509986634561301627245022229946609848778179459154409795222212569293070824066857))))
def d4Part3 : Table Int := (.fork (.fork (.leaf (-1126402510180934844414267590149561531940322415493513480733958695919277111037009)) (.leaf (-4031683509986634561301627245022229946609848778179459154409795222212569293070824066857))) (.fork (.leaf (49660806466537493052009255232371858266977883516439609631362030391)) (.leaf (-4031683509986634561301627245022229946609848778179459154409795222212569293070824066857))))
def d4Tree : Table Int := (.fork (.fork d4Part0 d4Part1) (.fork d4Part2 d4Part3))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l4 d4 i k=
  2107500222951039274833939075437419775821875179710779215966717454023663394027354876009*(8*coeff task 7 i k-(if i=k then (33) else 0)))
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
theorem count4 : (Finset.univ.filter fun i => sym.eigenvalues i<((33:ℝ)/8)).card=9 := by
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l4 d4 (33) 8 2107500222951039274833939075437419775821875179710779215966717454023663394027354876009
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (75)) (.leaf (-39330610293569168))) (.fork (.leaf (-481589832)) (.leaf (1))))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (708573712)) (.leaf (1))))
def l5DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (670912144))) (.fork (.leaf (16)) (.leaf (1))))
def l5DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (95219138519015515)) (.leaf (1))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (35405312)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart1 l5DataPart2)) (.fork (.fork l5DataPart3 l5DataPart4) (.fork l5DataPart5 l5DataPart1)))
def l5DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart8 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (-438342344)) (.leaf (1))))
def l5DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l5DataPart10 : Table Int := (.fork (.fork (.leaf (3922767067)) (.leaf (1))) (.fork (.leaf (46227353698562832)) (.leaf (1))))
def l5DataPart11 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (10404245234487040))) (.fork (.leaf (-285163656)) (.leaf (1))))
def l5DataPart12 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (695100432)) (.leaf (1))))
def l5DataPart13 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart8) (.fork l5DataPart9 l5DataPart10)) (.fork (.fork l5DataPart11 l5DataPart1) (.fork l5DataPart1 l5DataPart12)))
def l5DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (710268640599886822147))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-67656)) (.leaf (1))))
def l5DataPart16 : Table Int := (.fork (.fork (.leaf (-40904)) (.leaf (1))) (.fork (.leaf (494096309632)) (.leaf (1))))
def l5DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-11204528128))) (.fork (.leaf (-131856)) (.leaf (1))))
def l5DataPart18 : Table Int := (.fork (.fork (.leaf (563475)) (.leaf (1))) (.fork (.leaf (-3956444551440)) (.leaf (1))))
def l5DataPart19 : Table Int := (.fork (.fork (.fork l5DataPart14 l5DataPart15) (.fork l5DataPart1 l5DataPart16)) (.fork (.fork l5DataPart17 l5DataPart1) (.fork l5DataPart18 l5DataPart1)))
def l5DataPart20 : Table Int := (.fork (.fork (.leaf (56648)) (.leaf (1))) (.fork (.leaf (2908405314896)) (.leaf (1))))
def l5DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-62152)) (.leaf (1))))
def l5DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (73792784338688659976))) (.fork (.leaf (25580907464171)) (.leaf (1))))
def l5DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (52552)) (.leaf (1))))
def l5DataPart24 : Table Int := (.fork (.fork (.leaf (19200)) (.leaf (1))) (.fork (.leaf (-919311592136)) (.leaf (1))))
def l5DataPart25 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart20) (.fork l5DataPart21 l5DataPart1)) (.fork (.fork l5DataPart22 l5DataPart23) (.fork l5DataPart1 l5DataPart24)))
def l5DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-701814523453455536))) (.fork (.leaf (210559679289)) (.leaf (1))))
def l5DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1200)) (.leaf (1))))
def l5DataPart28 : Table Int := (.fork (.fork (.leaf (856)) (.leaf (1))) (.fork (.leaf (-57767247152)) (.leaf (1))))
def l5DataPart29 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-55058835760))) (.fork (.leaf (344)) (.leaf (1))))
def l5DataPart30 : Table Int := (.fork (.fork (.leaf (944)) (.leaf (1))) (.fork (.leaf (73988113968)) (.leaf (1))))
def l5DataPart31 : Table Int := (.fork (.fork (.fork l5DataPart26 l5DataPart27) (.fork l5DataPart1 l5DataPart28)) (.fork (.fork l5DataPart29 l5DataPart1) (.fork l5DataPart30 l5DataPart1)))
def l5DataPart32 : Table Int := (.fork (.fork (.leaf (1456)) (.leaf (1))) (.fork (.leaf (54187372400)) (.leaf (1))))
def l5DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-128)) (.leaf (1))))
def l5DataPart34 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (7604018833438016369)) (.leaf (1))))
def l5DataPart35 : Table Int := (.fork (.fork (.leaf (6569)) (.leaf (-2385684761252435440))) (.fork (.leaf (-18246957592)) (.leaf (1))))
def l5DataPart36 : Table Int := (.fork (.fork (.leaf (256)) (.leaf (1))) (.fork (.leaf (66982735408)) (.leaf (1))))
def l5DataPart37 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart32) (.fork l5DataPart33 l5DataPart34)) (.fork (.fork l5DataPart35 l5DataPart1) (.fork l5DataPart1 l5DataPart36)))
def l5DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-5922648)) (.leaf (1))))
def l5DataPart39 : Table Int := (.fork (.fork (.leaf (1511768)) (.leaf (1))) (.fork (.leaf (-10920424207320)) (.leaf (1))))
def l5DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-82387414007384))) (.fork (.leaf (2487552)) (.leaf (1))))
def l5DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2197189023595809)) (.leaf (1))))
def l5DataPart42 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-9015600)) (.leaf (1))))
def l5DataPart43 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart38) (.fork l5DataPart1 l5DataPart39)) (.fork (.fork l5DataPart40 l5DataPart1) (.fork l5DataPart41 l5DataPart42)))
def l5DataPart44 : Table Int := (.fork (.fork (.leaf (41932009)) (.leaf (1))) (.fork (.leaf (-457609235755184)) (.leaf (1))))
def l5DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (6218584)) (.leaf (1))))
def l5DataPart46 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-4960984)) (.leaf (1))))
def l5DataPart47 : Table Int := (.fork (.fork (.leaf (-2515200)) (.leaf (1))) (.fork (.leaf (295404738694576)) (.leaf (1))))
def l5DataPart48 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart44) (.fork l5DataPart45 l5DataPart1)) (.fork (.fork l5DataPart1 l5DataPart46) (.fork l5DataPart1 l5DataPart47)))
def l5DataPart49 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart13) (.fork l5DataPart19 l5DataPart25)) (.fork (.fork l5DataPart31 l5DataPart37) (.fork l5DataPart43 l5DataPart48)))
def l5DataTree : Table Int := l5DataPart49
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*12+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-1097961161385652794714839383780814450596537093973152876785060921832690605845107778553627295279114804268493609573552105741)) (.leaf (-393601343894625369003887295321929509032727771027368566231586573870778345878581060775253245))) (.fork (.leaf (-500622137718745091667750415756057092911695005394449192736858812034942698898349736395871027802113012213525)) (.leaf (-9477018515024267259777358591636748969688964971903134489097862003154392833550507925942404173388918229629956158188353771900525))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-22247147140838617735344682679535802135314105147123437896362211965645919546427189037223636441830654931330446712653)) (.leaf (-15246930375160386199294999421814867994113873684253316050854144259651455461815221525))) (.fork (.leaf (-15288225650096928636988086992520976025358480092992056120883009871944264800593759192924989017147925)) (.leaf (-9477018515024267259777358591636748969688964971903134489097862003154392833550507925942404173388918229629956158188353771900525))))
def d5Part2 : Table Int := (.fork (.fork (.leaf (-167142816469120535045644600971352481442614871970338388915369298497897793552307471236661180587473710499085646152161989)) (.leaf (-113731511115526703093513012881273885267933355968884327211116041179182495355470166814445))) (.fork (.leaf (-99696637339617764431377203622013101462437377902778289693259708173408024157250791830157627955549355525)) (.leaf (-9477018515024267259777358591636748969688964971903134489097862003154392833550507925942404173388918229629956158188353771900525))))
def d5Part3 : Table Int := (.fork (.fork (.leaf (-3485201712328376155396685632731565144586283874723337571095231101432035977586483032222998611547220936729020173)) (.leaf (-9477018515024267259777358591636748969688964971903134489097862003154392833550507925942404173388918229629956158188353771900525))) (.fork (.leaf (-1465091922093294506941311891477009785132043132625444918960612458150170636100942534115561478925)) (.leaf (-9477018515024267259777358591636748969688964971903134489097862003154392833550507925942404173388918229629956158188353771900525))))
def d5Tree : Table Int := (.fork (.fork d5Part0 d5Part1) (.fork d5Part2 d5Part3))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l5 d5 i k=
  82347087103923959603612953783561083794740282047986465758879569137451795438383083391522047145933610320137020718016407930575*(8*coeff task 7 i k-(if i=k then (99) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l5 d5 (99) 8 82347087103923959603612953783561083794740282047986465758879569137451795438383083391522047145933610320137020718016407930575
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts17
