import IntegerLDL

namespace SpectralMenus.BandTestCounts18
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (4))) (.fork (.leaf (-3)) (.leaf (0))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (2)) (.leaf (1))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart2 : Table Int := (.fork (.leaf (-1)) (.fork (.leaf (3)) (.leaf (0))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (-5)) (.leaf (-1))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart4 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (-1)) (.leaf (0))))
def taskDataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.leaf (0)))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart11 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (0))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.leaf (0)))
def taskDataPart14 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-1)) (.leaf (0))))
def taskDataPart15 : Table Int := (.fork (.fork (.fork taskDataPart7 taskDataPart9) (.fork taskDataPart10 taskDataPart11)) (.fork (.fork taskDataPart9 taskDataPart12) (.fork taskDataPart13 taskDataPart14)))
def taskDataPart16 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (2))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart17 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart18 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.leaf (0)))
def taskDataPart19 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart20 : Table Int := (.fork (.fork (.fork (.leaf (0)) taskDataPart16) (.fork taskDataPart7 taskDataPart17)) (.fork (.fork taskDataPart18 taskDataPart13) (.fork taskDataPart12 taskDataPart19)))
def taskDataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart22 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (1))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart23 : Table Int := (.fork (.fork (.fork taskDataPart6 taskDataPart10) (.fork taskDataPart21 taskDataPart22)) (.fork (.fork taskDataPart9 taskDataPart18) (.fork taskDataPart18 taskDataPart4)))
def taskDataTree : Table Int := (.fork (.fork taskDataPart8 taskDataPart15) (.fork taskDataPart20 taskDataPart23))
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*8+j)
noncomputable def H := matrix 12 7 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (73)) (.leaf (-1535560995574872))) (.fork (.leaf (50186760)) (.leaf (1))))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-110406216)) (.leaf (1))))
def l0DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (16)) (.leaf (1))))
def l0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (5887670121715947)) (.leaf (1))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-326877456)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart1 l0DataPart2)) (.fork (.fork l0DataPart3 l0DataPart4) (.fork l0DataPart5 l0DataPart1)))
def l0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart8 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (26782208)) (.leaf (1))))
def l0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (16)) (.leaf (1))))
def l0DataPart10 : Table Int := (.fork (.fork (.leaf (773374673)) (.leaf (1))) (.fork (.leaf (-880631768222768)) (.leaf (1))))
def l0DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (652544482077912))) (.fork (.leaf (-92486464)) (.leaf (1))))
def l0DataPart12 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-94873288)) (.leaf (1))))
def l0DataPart13 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart8) (.fork l0DataPart9 l0DataPart10)) (.fork (.fork l0DataPart11 l0DataPart1) (.fork l0DataPart1 l0DataPart12)))
def l0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (47019466658043127969))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-712)) (.leaf (1))))
def l0DataPart16 : Table Int := (.fork (.fork (.leaf (456)) (.leaf (1))) (.fork (.leaf (-516865085128)) (.leaf (1))))
def l0DataPart17 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (584)) (.leaf (1))))
def l0DataPart18 : Table Int := (.fork (.fork (.leaf (6825)) (.leaf (1))) (.fork (.leaf (-261584665848)) (.leaf (1))))
def l0DataPart19 : Table Int := (.fork (.fork (.fork l0DataPart14 l0DataPart15) (.fork l0DataPart1 l0DataPart16)) (.fork (.fork l0DataPart17 l0DataPart1) (.fork l0DataPart18 l0DataPart1)))
def l0DataPart20 : Table Int := (.fork (.fork (.leaf (-1424)) (.leaf (1))) (.fork (.leaf (411946040496)) (.leaf (1))))
def l0DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (456)) (.leaf (1))))
def l0DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (14720636867944979920))) (.fork (.leaf (4244822102673)) (.leaf (1))))
def l0DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1168)) (.leaf (1))))
def l0DataPart24 : Table Int := (.fork (.fork (.leaf (-1296)) (.leaf (1))) (.fork (.leaf (2196881537808)) (.leaf (1))))
def l0DataPart25 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart20) (.fork l0DataPart21 l0DataPart1)) (.fork (.fork l0DataPart22 l0DataPart23) (.fork l0DataPart1 l0DataPart24)))
def l0DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (59264188430236912))) (.fork (.leaf (69935446073)) (.leaf (1))))
def l0DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8)) (.leaf (1))))
def l0DataPart28 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (8702959568)) (.leaf (1))))
def l0DataPart29 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (6986121808)) (.leaf (1))))
def l0DataPart30 : Table Int := (.fork (.fork (.fork l0DataPart26 l0DataPart27) (.fork l0DataPart1 l0DataPart28)) (.fork (.fork l0DataPart7 l0DataPart1) (.fork l0DataPart29 l0DataPart1)))
def l0DataPart31 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (17360426832)) (.leaf (1))))
def l0DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (318851885000519875)) (.leaf (1))))
def l0DataPart33 : Table Int := (.fork (.fork (.leaf (73)) (.leaf (-35143825502099840))) (.fork (.leaf (-21290789008)) (.leaf (1))))
def l0DataPart34 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (12317509576)) (.leaf (1))))
def l0DataPart35 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart31) (.fork l0DataPart27 l0DataPart32)) (.fork (.fork l0DataPart33 l0DataPart1) (.fork l0DataPart1 l0DataPart34)))
def l0DataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-9859088)) (.leaf (1))))
def l0DataPart37 : Table Int := (.fork (.fork (.leaf (1522944)) (.leaf (1))) (.fork (.leaf (-10076389572496)) (.leaf (1))))
def l0DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-7546350404752))) (.fork (.leaf (10550416)) (.leaf (1))))
def l0DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (21559202712713)) (.leaf (1))))
def l0DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-7971600)) (.leaf (1))))
def l0DataPart41 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart36) (.fork l0DataPart1 l0DataPart37)) (.fork (.fork l0DataPart38 l0DataPart1) (.fork l0DataPart39 l0DataPart40)))
def l0DataPart42 : Table Int := (.fork (.fork (.leaf (14905049)) (.leaf (1))) (.fork (.leaf (2815075353600)) (.leaf (1))))
def l0DataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (5508744)) (.leaf (1))))
def l0DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2322568)) (.leaf (1))))
def l0DataPart45 : Table Int := (.fork (.fork (.leaf (6999696)) (.leaf (1))) (.fork (.leaf (-5863562760080)) (.leaf (1))))
def l0DataPart46 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart42) (.fork l0DataPart43 l0DataPart1)) (.fork (.fork l0DataPart1 l0DataPart44) (.fork l0DataPart1 l0DataPart45)))
def l0DataPart47 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart13) (.fork l0DataPart19 l0DataPart25)) (.fork (.fork l0DataPart30 l0DataPart35) (.fork l0DataPart41 l0DataPart46)))
def l0DataTree : Table Int := l0DataPart47
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*12+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (910297716091426903368360672444691632284967337118711052837441020213439410538887654714163478423753440311625)) (.leaf (174505409169028884702857481062484139837520826501687278996056916678444845591625))) (.fork (.leaf (5764782942219639834889422565451071499676898864952519967436054677751804358297917449568619625)) (.leaf (4040626393170706696488170379848401736219755471684041292857826464131893365754853471870181886022465378198273625))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (133376954738670608552140757867354085316478730713364256825998684280357422789580608749327982186630540705)) (.leaf (1477468978644637450881638945259222706231446328230912413597710737814953))) (.fork (.leaf (223846067888617378365888472107324390839946950437194185973514962566642822956978167625)) (.leaf (4040626393170706696488170379848401736219755471684041292857826464131893365754853471870181886022465378198273625))))
def d0Part2 : Table Int := (.fork (.fork (.leaf (910297716091426903368360672444691632284967337118711052837441020213439410538887654714163478423753440311625)) (.leaf (35397603097756992510107466755335663641566435064957421440932635842443958993))) (.fork (.leaf (1228624067664605206948456049204528361959071388879817559180020350745005160823005825167625)) (.leaf (4040626393170706696488170379848401736219755471684041292857826464131893365754853471870181886022465378198273625))))
def d0Part3 : Table Int := (.fork (.fork (.leaf (8948441212012829246796891299542462779993459311228313092160829815477790297071858586263485761545)) (.leaf (4040626393170706696488170379848401736219755471684041292857826464131893365754853471870181886022465378198273625))) (.fork (.leaf (6535166135907981032681969638221429516242413393995362287741557217859645079147218625)) (.leaf (4040626393170706696488170379848401736219755471684041292857826464131893365754853471870181886022465378198273625))))
def d0Tree : Table Int := (.fork (.fork d0Part0 d0Part1) (.fork d0Part2 d0Part3))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l0 d0 i k=
  66451733274674163945890329088462489156802615609665906857133194475581076969338798794133933924934001142748625*(8*coeff task 7 i k-(if i=k then (-81) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l0 d0 (-81) 8 66451733274674163945890329088462489156802615609665906857133194475581076969338798794133933924934001142748625
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (19)) (.leaf (-2827728076968))) (.fork (.leaf (5815176)) (.leaf (1))))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (6088632)) (.leaf (1))))
def l1DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (16)) (.leaf (1))))
def l1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1549589547207)) (.leaf (1))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (22959600)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart1 l1DataPart2)) (.fork (.fork l1DataPart3 l1DataPart4) (.fork l1DataPart5 l1DataPart1)))
def l1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart8 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (5216768)) (.leaf (1))))
def l1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (16)) (.leaf (1))))
def l1DataPart10 : Table Int := (.fork (.fork (.leaf (9593003)) (.leaf (1))) (.fork (.leaf (-668918063824)) (.leaf (1))))
def l1DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1086489910488))) (.fork (.leaf (7022144)) (.leaf (1))))
def l1DataPart12 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (7279160)) (.leaf (1))))
def l1DataPart13 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart8) (.fork l1DataPart9 l1DataPart10)) (.fork (.fork l1DataPart11 l1DataPart1) (.fork l1DataPart1 l1DataPart12)))
def l1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4160972204964173))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-280)) (.leaf (1))))
def l1DataPart16 : Table Int := (.fork (.fork (.leaf (24)) (.leaf (1))) (.fork (.leaf (1058773112)) (.leaf (1))))
def l1DataPart17 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (152)) (.leaf (1))))
def l1DataPart18 : Table Int := (.fork (.fork (.leaf (561)) (.leaf (1))) (.fork (.leaf (8439648840)) (.leaf (1))))
def l1DataPart19 : Table Int := (.fork (.fork (.fork l1DataPart14 l1DataPart15) (.fork l1DataPart1 l1DataPart16)) (.fork (.fork l1DataPart17 l1DataPart1) (.fork l1DataPart18 l1DataPart1)))
def l1DataPart20 : Table Int := (.fork (.fork (.leaf (-560)) (.leaf (1))) (.fork (.leaf (-4628815440)) (.leaf (1))))
def l1DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (24)) (.leaf (1))))
def l1DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3012316328896304))) (.fork (.leaf (6612134931)) (.leaf (1))))
def l1DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-304)) (.leaf (1))))
def l1DataPart24 : Table Int := (.fork (.fork (.leaf (-432)) (.leaf (1))) (.fork (.leaf (5340571536)) (.leaf (1))))
def l1DataPart25 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart20) (.fork l1DataPart21 l1DataPart1)) (.fork (.fork l1DataPart22 l1DataPart23) (.fork l1DataPart1 l1DataPart24)))
def l1DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (57782159416880))) (.fork (.leaf (205451921)) (.leaf (1))))
def l1DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8)) (.leaf (1))))
def l1DataPart28 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (83134832)) (.leaf (1))))
def l1DataPart29 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (181913584)) (.leaf (1))))
def l1DataPart30 : Table Int := (.fork (.fork (.fork l1DataPart26 l1DataPart27) (.fork l1DataPart1 l1DataPart28)) (.fork (.fork l1DataPart7 l1DataPart1) (.fork l1DataPart29 l1DataPart1)))
def l1DataPart31 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (53130480)) (.leaf (1))))
def l1DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (15702285944069)) (.leaf (1))))
def l1DataPart33 : Table Int := (.fork (.fork (.leaf (19)) (.leaf (13758839116160))) (.fork (.leaf (-168206896)) (.leaf (1))))
def l1DataPart34 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (133903000)) (.leaf (1))))
def l1DataPart35 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart31) (.fork l1DataPart27 l1DataPart32)) (.fork (.fork l1DataPart33 l1DataPart1) (.fork l1DataPart1 l1DataPart34)))
def l1DataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (399152)) (.leaf (1))))
def l1DataPart37 : Table Int := (.fork (.fork (.leaf (-85248)) (.leaf (1))) (.fork (.leaf (-8593250992)) (.leaf (1))))
def l1DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-11754906544))) (.fork (.leaf (-399280)) (.leaf (1))))
def l1DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2122372745)) (.leaf (1))))
def l1DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (170544)) (.leaf (1))))
def l1DataPart41 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart36) (.fork l1DataPart1 l1DataPart37)) (.fork (.fork l1DataPart38 l1DataPart1) (.fork l1DataPart39 l1DataPart40)))
def l1DataPart42 : Table Int := (.fork (.fork (.leaf (739399)) (.leaf (1))) (.fork (.leaf (21574020096)) (.leaf (1))))
def l1DataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-170520)) (.leaf (1))))
def l1DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (84968)) (.leaf (1))))
def l1DataPart45 : Table Int := (.fork (.fork (.leaf (-432)) (.leaf (1))) (.fork (.leaf (-30611163824)) (.leaf (1))))
def l1DataPart46 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart42) (.fork l1DataPart43 l1DataPart1)) (.fork (.fork l1DataPart1 l1DataPart44) (.fork l1DataPart1 l1DataPart45)))
def l1DataPart47 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart13) (.fork l1DataPart19 l1DataPart25)) (.fork (.fork l1DataPart30 l1DataPart35) (.fork l1DataPart41 l1DataPart46)))
def l1DataTree : Table Int := l1DataPart47
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*12+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (93051907062071262016249666466305046711917802787339371316204875778229613960277795)) (.leaf (-179192276303547680948942589760657107834306129258640503663949))) (.fork (.leaf (-249255895976873210345569117927053794792460111918718966834148407279965)) (.leaf (-7154446228186309107556871961315244610567411229126250249021532091012383582968351845))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (165867927026864994681371954485392240128195726893653068299830438107361165704595)) (.leaf (9019862725243353887973283037375685193268888978853555))) (.fork (.leaf (1301448434793346396065112732092244007467021159232482297874058355)) (.leaf (-7154446228186309107556871961315244610567411229126250249021532091012383582968351845))))
def d1Part2 : Table Int := (.fork (.fork (.leaf (93051907062071262016249666466305046711917802787339371316204875778229613960277795)) (.leaf (72660656804204179587476526394969099064377543113445860435))) (.fork (.leaf (897044716507683930861388539784671318871485335455144687394782247835)) (.leaf (-7154446228186309107556871961315244610567411229126250249021532091012383582968351845))))
def d1Part3 : Table Int := (.fork (.fork (.leaf (-224328038078040401300748248895917143691289448448879520123546878082552405)) (.leaf (-7154446228186309107556871961315244610567411229126250249021532091012383582968351845))) (.fork (.leaf (1133856310002994453177468723576729178556022482190159939728436131)) (.leaf (-7154446228186309107556871961315244610567411229126250249021532091012383582968351845))))
def d1Tree : Table Int := (.fork (.fork d1Part0 d1Part1) (.fork d1Part2 d1Part3))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l1 d1 i k=
  1767986234179353978308743662859795887526438252959448055007892639786362665245278105*(8*coeff task 7 i k-(if i=k then (-27) else 0)))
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
theorem count1 : (Finset.univ.filter fun i => sym.eigenvalues i<((-27:ℝ)/8)).card=4 := by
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l1 d1 (-27) 8 1767986234179353978308743662859795887526438252959448055007892639786362665245278105
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (7)) (.leaf (-518112131336))) (.fork (.leaf (-3387400)) (.leaf (1))))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (-1043384)) (.leaf (1))))
def l2DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-16)) (.leaf (1))))
def l2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (998367620081)) (.leaf (1))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (359696)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart1 l2DataPart2)) (.fork (.fork l2DataPart3 l2DataPart4) (.fork l2DataPart5 l2DataPart1)))
def l2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart8 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-158208)) (.leaf (1))))
def l2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-16)) (.leaf (1))))
def l2DataPart10 : Table Int := (.fork (.fork (.leaf (1437887)) (.leaf (1))) (.fork (.leaf (-2095334671504)) (.leaf (1))))
def l2DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-164556367224))) (.fork (.leaf (-487616)) (.leaf (1))))
def l2DataPart12 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (1743048)) (.leaf (1))))
def l2DataPart13 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart8) (.fork l2DataPart9 l2DataPart10)) (.fork (.fork l2DataPart11 l2DataPart1) (.fork l2DataPart1 l2DataPart12)))
def l2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1488303643745231))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (72)) (.leaf (1))))
def l2DataPart16 : Table Int := (.fork (.fork (.leaf (184)) (.leaf (1))) (.fork (.leaf (634850248)) (.leaf (1))))
def l2DataPart17 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (56)) (.leaf (1))))
def l2DataPart18 : Table Int := (.fork (.fork (.leaf (375)) (.leaf (1))) (.fork (.leaf (3244450808)) (.leaf (1))))
def l2DataPart19 : Table Int := (.fork (.fork (.fork l2DataPart14 l2DataPart15) (.fork l2DataPart1 l2DataPart16)) (.fork (.fork l2DataPart17 l2DataPart1) (.fork l2DataPart18 l2DataPart1)))
def l2DataPart20 : Table Int := (.fork (.fork (.leaf (144)) (.leaf (1))) (.fork (.leaf (-6349381296)) (.leaf (1))))
def l2DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (184)) (.leaf (1))))
def l2DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1851855397916720))) (.fork (.leaf (5148674207)) (.leaf (1))))
def l2DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-112)) (.leaf (1))))
def l2DataPart24 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (749896432)) (.leaf (1))))
def l2DataPart25 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart20) (.fork l2DataPart21 l2DataPart1)) (.fork (.fork l2DataPart22 l2DataPart23) (.fork l2DataPart1 l2DataPart24)))
def l2DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-18700034681296))) (.fork (.leaf (267555367)) (.leaf (1))))
def l2DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l2DataPart28 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (77744432)) (.leaf (1))))
def l2DataPart29 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (65906352)) (.leaf (1))))
def l2DataPart30 : Table Int := (.fork (.fork (.fork l2DataPart26 l2DataPart27) (.fork l2DataPart1 l2DataPart28)) (.fork (.fork l2DataPart7 l2DataPart1) (.fork l2DataPart29 l2DataPart1)))
def l2DataPart31 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (43012528)) (.leaf (1))))
def l2DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (63038194119255)) (.leaf (1))))
def l2DataPart33 : Table Int := (.fork (.fork (.leaf (7)) (.leaf (-11827067286400))) (.fork (.leaf (48967568)) (.leaf (1))))
def l2DataPart34 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-76979016)) (.leaf (1))))
def l2DataPart35 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart31) (.fork l2DataPart27 l2DataPart32)) (.fork (.fork l2DataPart33 l2DataPart1) (.fork l2DataPart1 l2DataPart34)))
def l2DataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1456)) (.leaf (1))))
def l2DataPart37 : Table Int := (.fork (.fork (.leaf (-24832)) (.leaf (1))) (.fork (.leaf (81186305776)) (.leaf (1))))
def l2DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (82378787312))) (.fork (.leaf (-20688)) (.leaf (1))))
def l2DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (80498383697)) (.leaf (1))))
def l2DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-14000)) (.leaf (1))))
def l2DataPart41 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart36) (.fork l2DataPart1 l2DataPart37)) (.fork (.fork l2DataPart38 l2DataPart1) (.fork l2DataPart39 l2DataPart40)))
def l2DataPart42 : Table Int := (.fork (.fork (.leaf (22963)) (.leaf (1))) (.fork (.leaf (-50533964800)) (.leaf (1))))
def l2DataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-17832)) (.leaf (1))))
def l2DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (12376)) (.leaf (1))))
def l2DataPart45 : Table Int := (.fork (.fork (.leaf (-2768)) (.leaf (1))) (.fork (.leaf (54957238000)) (.leaf (1))))
def l2DataPart46 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart42) (.fork l2DataPart43 l2DataPart1)) (.fork (.fork l2DataPart1 l2DataPart44) (.fork l2DataPart1 l2DataPart45)))
def l2DataPart47 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart13) (.fork l2DataPart19 l2DataPart25)) (.fork (.fork l2DataPart30 l2DataPart35) (.fork l2DataPart41 l2DataPart46)))
def l2DataTree : Table Int := l2DataPart47
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*12+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (-504343589507649701789037970151445546220755671745650842645214938025800715020861125)) (.leaf (43928552963548190895744249887885455350218818103734721779875))) (.fork (.leaf (-35641002175804962702146686274383289617090294558863592701846777783345125)) (.leaf (-89295389717399344365617790448365665001029634260093279850338764216493565902101867125))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (1344916238687065871437434587070521456588681791321735580387239834735468573388963)) (.leaf (37629568373659365313682066241061168895049933151202075))) (.fork (.leaf (2562804430908177962637494688229095682763508982805401615368970875)) (.leaf (-89295389717399344365617790448365665001029634260093279850338764216493565902101867125))))
def d2Part2 : Table Int := (.fork (.fork (.leaf (-504343589507649701789037970151445546220755671745650842645214938025800715020861125)) (.leaf (-56095793369714635019056922104380391532308053438822988325))) (.fork (.leaf (9176691263640501278332357544358250299765929576234417445408683110875)) (.leaf (-89295389717399344365617790448365665001029634260093279850338764216493565902101867125))))
def d2Part3 : Table Int := (.fork (.fork (.leaf (175706515527640012816805459269762851969082670990950953323246940913922646003)) (.leaf (-89295389717399344365617790448365665001029634260093279850338764216493565902101867125))) (.fork (.leaf (-8518085066674673535026656688943758824150620760535192970142125)) (.leaf (-89295389717399344365617790448365665001029634260093279850338764216493565902101867125))))
def d2Tree : Table Int := (.fork (.fork d2Part0 d2Part1) (.fork d2Part2 d2Part3))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l2 d2 i k=
  3530405126553547912523265791060118823545289702219555898516504566180605005146027875*(8*coeff task 7 i k-(if i=k then (-1) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l2 d2 (-1) 8 3530405126553547912523265791060118823545289702219555898516504566180605005146027875
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (11)) (.leaf (213087185752))) (.fork (.leaf (-719496)) (.leaf (1))))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (-772152)) (.leaf (1))))
def l3DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-16)) (.leaf (1))))
def l3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (159375085137)) (.leaf (1))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (495120)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart1 l3DataPart2)) (.fork (.fork l3DataPart3 l3DataPart4) (.fork l3DataPart5 l3DataPart1)))
def l3DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart8 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (312832)) (.leaf (1))))
def l3DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-16)) (.leaf (1))))
def l3DataPart10 : Table Int := (.fork (.fork (.leaf (1142707)) (.leaf (1))) (.fork (.leaf (203613503536)) (.leaf (1))))
def l3DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (95282176552))) (.fork (.leaf (433216)) (.leaf (1))))
def l3DataPart12 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (1166920)) (.leaf (1))))
def l3DataPart13 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart8) (.fork l3DataPart9 l3DataPart10)) (.fork (.fork l3DataPart11 l3DataPart1) (.fork l3DataPart1 l3DataPart12)))
def l3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2448854699767))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (40)) (.leaf (1))))
def l3DataPart16 : Table Int := (.fork (.fork (.leaf (216)) (.leaf (1))) (.fork (.leaf (1070000008)) (.leaf (1))))
def l3DataPart17 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (88)) (.leaf (1))))
def l3DataPart18 : Table Int := (.fork (.fork (.leaf (399)) (.leaf (1))) (.fork (.leaf (1466385720)) (.leaf (1))))
def l3DataPart19 : Table Int := (.fork (.fork (.fork l3DataPart14 l3DataPart15) (.fork l3DataPart1 l3DataPart16)) (.fork (.fork l3DataPart17 l3DataPart1) (.fork l3DataPart18 l3DataPart1)))
def l3DataPart20 : Table Int := (.fork (.fork (.leaf (80)) (.leaf (1))) (.fork (.leaf (-2514995760)) (.leaf (1))))
def l3DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (216)) (.leaf (1))))
def l3DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (972264202096))) (.fork (.leaf (655356459)) (.leaf (1))))
def l3DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-176)) (.leaf (1))))
def l3DataPart24 : Table Int := (.fork (.fork (.leaf (-48)) (.leaf (1))) (.fork (.leaf (-341294736)) (.leaf (1))))
def l3DataPart25 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart20) (.fork l3DataPart21 l3DataPart1)) (.fork (.fork l3DataPart22 l3DataPart23) (.fork l3DataPart1 l3DataPart24)))
def l3DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (9562949279440))) (.fork (.leaf (98124079)) (.leaf (1))))
def l3DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l3DataPart28 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (44584048)) (.leaf (1))))
def l3DataPart29 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (37059056)) (.leaf (1))))
def l3DataPart30 : Table Int := (.fork (.fork (.fork l3DataPart26 l3DataPart27) (.fork l3DataPart1 l3DataPart28)) (.fork (.fork l3DataPart7 l3DataPart1) (.fork l3DataPart29 l3DataPart1)))
def l3DataPart31 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (15467760)) (.leaf (1))))
def l3DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (396159061189)) (.leaf (1))))
def l3DataPart33 : Table Int := (.fork (.fork (.leaf (11)) (.leaf (3912293964160))) (.fork (.leaf (843856)) (.leaf (1))))
def l3DataPart34 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-36620200)) (.leaf (1))))
def l3DataPart35 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart31) (.fork l3DataPart27 l3DataPart32)) (.fork (.fork l3DataPart33 l3DataPart1) (.fork l3DataPart1 l3DataPart34)))
def l3DataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-22352)) (.leaf (1))))
def l3DataPart37 : Table Int := (.fork (.fork (.leaf (-68352)) (.leaf (1))) (.fork (.leaf (9246231184)) (.leaf (1))))
def l3DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3495234448))) (.fork (.leaf (-38960)) (.leaf (1))))
def l3DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (10985534395)) (.leaf (1))))
def l3DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-70224)) (.leaf (1))))
def l3DataPart41 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart36) (.fork l3DataPart1 l3DataPart37)) (.fork (.fork l3DataPart38 l3DataPart1) (.fork l3DataPart39 l3DataPart40)))
def l3DataPart42 : Table Int := (.fork (.fork (.leaf (9161)) (.leaf (1))) (.fork (.leaf (-11447903232)) (.leaf (1))))
def l3DataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-33240)) (.leaf (1))))
def l3DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (49192)) (.leaf (1))))
def l3DataPart45 : Table Int := (.fork (.fork (.leaf (22992)) (.leaf (1))) (.fork (.leaf (-223438192)) (.leaf (1))))
def l3DataPart46 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart42) (.fork l3DataPart43 l3DataPart1)) (.fork (.fork l3DataPart1 l3DataPart44) (.fork l3DataPart1 l3DataPart45)))
def l3DataPart47 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart13) (.fork l3DataPart19 l3DataPart25)) (.fork (.fork l3DataPart30 l3DataPart35) (.fork l3DataPart41 l3DataPart46)))
def l3DataTree : Table Int := l3DataPart47
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*12+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (-658331807658230981904557208726513108107368071127913458681939162124712645)) (.leaf (-4136146434840232692178532278954898611547074566682853))) (.fork (.leaf (-691766860427065617079508129297928788676286584089856766488604485)) (.leaf (-135493510601497703866808843563034429480206101968524978054657295204363671005))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (1649954405158473638858539370241887488990897421373216688425912687029355)) (.leaf (-1719339755495730095463213811577337456598921478531805))) (.fork (.leaf (112611915666032350805517290214355768201371309933325156395)) (.leaf (-135493510601497703866808843563034429480206101968524978054657295204363671005))))
def d3Part2 : Table Int := (.fork (.fork (.leaf (-658331807658230981904557208726513108107368071127913458681939162124712645)) (.leaf (114695796143904170599124137129965358619740566869915))) (.fork (.leaf (64584312769675505622482061436707351241110363918393341942115)) (.leaf (-135493510601497703866808843563034429480206101968524978054657295204363671005))))
def d3Part3 : Table Int := (.fork (.fork (.leaf (180106364497159004350893938461072752864414083765223959002937745555)) (.leaf (-135493510601497703866808843563034429480206101968524978054657295204363671005))) (.fork (.leaf (-3017588433618052316970500611006290240584253249947905437)) (.leaf (-135493510601497703866808843563034429480206101968524978054657295204363671005))))
def d3Tree : Table Int := (.fork (.fork d3Part0 d3Part1) (.fork d3Part2 d3Part3))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l3 d3 i k=
  7241649884240540800950129295991644189181048782407048045501330783371839095*(8*coeff task 7 i k-(if i=k then (3) else 0)))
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
theorem count3 : (Finset.univ.filter fun i => sym.eigenvalues i<((3:ℝ)/8)).card=7 := by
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l3 d3 (3) 8 7241649884240540800950129295991644189181048782407048045501330783371839095
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (41)) (.leaf (155856131672))) (.fork (.leaf (3540984)) (.leaf (1))))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (28304328)) (.leaf (1))))
def l4DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-16)) (.leaf (1))))
def l4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (2199157172667)) (.leaf (1))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-4331760)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart1 l4DataPart2)) (.fork (.fork l4DataPart3 l4DataPart4) (.fork l4DataPart5 l4DataPart1)))
def l4DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart8 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (1234432)) (.leaf (1))))
def l4DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-16)) (.leaf (1))))
def l4DataPart10 : Table Int := (.fork (.fork (.leaf (32056417)) (.leaf (1))) (.fork (.leaf (7569617595696)) (.leaf (1))))
def l4DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1132972068392))) (.fork (.leaf (-12962624)) (.leaf (1))))
def l4DataPart12 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (3651400)) (.leaf (1))))
def l4DataPart13 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart8) (.fork l4DataPart9 l4DataPart10)) (.fork (.fork l4DataPart11 l4DataPart1) (.fork l4DataPart1 l4DataPart12)))
def l4DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (24307038840165967))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (200)) (.leaf (1))))
def l4DataPart16 : Table Int := (.fork (.fork (.leaf (-456)) (.leaf (1))) (.fork (.leaf (-4834541128)) (.leaf (1))))
def l4DataPart17 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-328)) (.leaf (1))))
def l4DataPart18 : Table Int := (.fork (.fork (.leaf (441)) (.leaf (1))) (.fork (.leaf (-25095346680)) (.leaf (1))))
def l4DataPart19 : Table Int := (.fork (.fork (.fork l4DataPart14 l4DataPart15) (.fork l4DataPart1 l4DataPart16)) (.fork (.fork l4DataPart17 l4DataPart1) (.fork l4DataPart18 l4DataPart1)))
def l4DataPart20 : Table Int := (.fork (.fork (.leaf (400)) (.leaf (1))) (.fork (.leaf (5035053360)) (.leaf (1))))
def l4DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-456)) (.leaf (1))))
def l4DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-26816629886562224))) (.fork (.leaf (18381511551)) (.leaf (1))))
def l4DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (656)) (.leaf (1))))
def l4DataPart24 : Table Int := (.fork (.fork (.leaf (528)) (.leaf (1))) (.fork (.leaf (-12032308464)) (.leaf (1))))
def l4DataPart25 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart20) (.fork l4DataPart21 l4DataPart1)) (.fork (.fork l4DataPart22 l4DataPart23) (.fork l4DataPart1 l4DataPart24)))
def l4DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2432084989200))) (.fork (.leaf (843616279)) (.leaf (1))))
def l4DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l4DataPart28 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (1577339728)) (.leaf (1))))
def l4DataPart29 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (240422096)) (.leaf (1))))
def l4DataPart30 : Table Int := (.fork (.fork (.fork l4DataPart26 l4DataPart27) (.fork l4DataPart1 l4DataPart28)) (.fork (.fork l4DataPart7 l4DataPart1) (.fork l4DataPart29 l4DataPart1)))
def l4DataPart31 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (626024400)) (.leaf (1))))
def l4DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8579390445931)) (.leaf (1))))
def l4DataPart33 : Table Int := (.fork (.fork (.leaf (41)) (.leaf (-484046540160))) (.fork (.leaf (-630832784)) (.leaf (1))))
def l4DataPart34 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (26477000)) (.leaf (1))))
def l4DataPart35 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart31) (.fork l4DataPart27 l4DataPart32)) (.fork (.fork l4DataPart33 l4DataPart1) (.fork l4DataPart1 l4DataPart34)))
def l4DataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (152848)) (.leaf (1))))
def l4DataPart37 : Table Int := (.fork (.fork (.leaf (238848)) (.leaf (1))) (.fork (.leaf (-276384498256)) (.leaf (1))))
def l4DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-98034728272))) (.fork (.leaf (-45200)) (.leaf (1))))
def l4DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (60856720955)) (.leaf (1))))
def l4DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (289296)) (.leaf (1))))
def l4DataPart41 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart36) (.fork l4DataPart1 l4DataPart37)) (.fork (.fork l4DataPart38 l4DataPart1) (.fork l4DataPart39 l4DataPart40)))
def l4DataPart42 : Table Int := (.fork (.fork (.leaf (934121)) (.leaf (1))) (.fork (.leaf (-101239114752)) (.leaf (1))))
def l4DataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (94200)) (.leaf (1))))
def l4DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-407048)) (.leaf (1))))
def l4DataPart45 : Table Int := (.fork (.fork (.leaf (-444048)) (.leaf (1))) (.fork (.leaf (26482503088)) (.leaf (1))))
def l4DataPart46 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart42) (.fork l4DataPart43 l4DataPart1)) (.fork (.fork l4DataPart1 l4DataPart44) (.fork l4DataPart1 l4DataPart45)))
def l4DataPart47 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart13) (.fork l4DataPart19 l4DataPart25)) (.fork (.fork l4DataPart30 l4DataPart35) (.fork l4DataPart41 l4DataPart46)))
def l4DataTree : Table Int := l4DataPart47
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*12+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (-136830244992855305322570733961815602768221977374287450964123255031602393603216874365)) (.leaf (-41918056986733279464468675568823584970503371609684052774200269))) (.fork (.leaf (-187347476119138285944474844009707740382247292056400795840843420870401245)) (.leaf (-158169512432212828409336758727952871769234529197047077188347912426419609617298292307085))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-310272664382891848804015269754683906503904710599291272027490374221320620415457765)) (.leaf (-229927867641604243019438300190204672816499763590513885))) (.fork (.leaf (-361776029619467549525776743385423151678871863676199990443188033085)) (.leaf (-158169512432212828409336758727952871769234529197047077188347912426419609617298292307085))))
def d4Part2 : Table Int := (.fork (.fork (.leaf (-136830244992855305322570733961815602768221977374287450964123255031602393603216874365)) (.leaf (11596257917235177372664839581949067462908664285366171488031755))) (.fork (.leaf (207446461260007969576816079625689873812410420191781490991883167710755)) (.leaf (-158169512432212828409336758727952871769234529197047077188347912426419609617298292307085))))
def d4Part3 : Table Int := (.fork (.fork (.leaf (-332154682726211966976457300236997034114322138779977403385097192142474711965)) (.leaf (-158169512432212828409336758727952871769234529197047077188347912426419609617298292307085))) (.fork (.leaf (15045182018497844980983365775867173094872631125265551047837482819)) (.leaf (-158169512432212828409336758727952871769234529197047077188347912426419609617298292307085))))
def d4Tree : Table Int := (.fork (.fork d4Part0 d4Part1) (.fork d4Part2 d4Part3))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l4 d4 i k=
  5610040044707067518225400092434439713497101072345785489529053456295698137731891848965*(8*coeff task 7 i k-(if i=k then (33) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l4 d4 (33) 8 5610040044707067518225400092434439713497101072345785489529053456295698137731891848965
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (107)) (.leaf (24045945779757912))) (.fork (.leaf (-1088536200)) (.leaf (1))))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (1223324616)) (.leaf (1))))
def l5DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-16)) (.leaf (1))))
def l5DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (154764454548693873)) (.leaf (1))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1469396496)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart1 l5DataPart2)) (.fork (.fork l5DataPart3 l5DataPart4) (.fork l5DataPart5 l5DataPart1)))
def l5DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart8 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-12958208)) (.leaf (1))))
def l5DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-16)) (.leaf (1))))
def l5DataPart10 : Table Int := (.fork (.fork (.leaf (14475677587)) (.leaf (1))) (.fork (.leaf (22367085697925168)) (.leaf (1))))
def l5DataPart11 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-21848757170079192))) (.fork (.leaf (-371297216)) (.leaf (1))))
def l5DataPart12 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (933362248)) (.leaf (1))))
def l5DataPart13 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart8) (.fork l5DataPart9 l5DataPart10)) (.fork (.fork l5DataPart11 l5DataPart1) (.fork l5DataPart1 l5DataPart12)))
def l5DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3390207499070247834731))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (728)) (.leaf (1))))
def l5DataPart16 : Table Int := (.fork (.fork (.leaf (-984)) (.leaf (1))) (.fork (.leaf (12255078880648)) (.leaf (1))))
def l5DataPart17 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-856)) (.leaf (1))))
def l5DataPart18 : Table Int := (.fork (.fork (.leaf (8625)) (.leaf (1))) (.fork (.leaf (-7755303841992)) (.leaf (1))))
def l5DataPart19 : Table Int := (.fork (.fork (.fork l5DataPart14 l5DataPart15) (.fork l5DataPart1 l5DataPart16)) (.fork (.fork l5DataPart17 l5DataPart1) (.fork l5DataPart18 l5DataPart1)))
def l5DataPart20 : Table Int := (.fork (.fork (.leaf (1456)) (.leaf (1))) (.fork (.leaf (20310408202704)) (.leaf (1))))
def l5DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-984)) (.leaf (1))))
def l5DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-722687326140630214480))) (.fork (.leaf (80633530511307)) (.leaf (1))))
def l5DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1712)) (.leaf (1))))
def l5DataPart24 : Table Int := (.fork (.fork (.leaf (1584)) (.leaf (1))) (.fork (.leaf (-12729878874768)) (.leaf (1))))
def l5DataPart25 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart20) (.fork l5DataPart21 l5DataPart1)) (.fork (.fork l5DataPart22 l5DataPart23) (.fork l5DataPart1 l5DataPart24)))
def l5DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2745112496841257168))) (.fork (.leaf (960443250833)) (.leaf (1))))
def l5DataPart27 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l5DataPart28 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-283526392432)) (.leaf (1))))
def l5DataPart29 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-247286765552)) (.leaf (1))))
def l5DataPart30 : Table Int := (.fork (.fork (.fork l5DataPart26 l5DataPart27) (.fork l5DataPart1 l5DataPart28)) (.fork (.fork l5DataPart7 l5DataPart1) (.fork l5DataPart29 l5DataPart1)))
def l5DataPart31 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-232545919728)) (.leaf (1))))
def l5DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (14195060406159582715)) (.leaf (1))))
def l5DataPart33 : Table Int := (.fork (.fork (.leaf (107)) (.leaf (-123896026486102400))) (.fork (.leaf (191653453232)) (.leaf (1))))
def l5DataPart34 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-77081188184)) (.leaf (1))))
def l5DataPart35 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart31) (.fork l5DataPart27 l5DataPart32)) (.fork (.fork l5DataPart33 l5DataPart1) (.fork l5DataPart1 l5DataPart34)))
def l5DataPart36 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (12602032)) (.leaf (1))))
def l5DataPart37 : Table Int := (.fork (.fork (.leaf (2536704)) (.leaf (1))) (.fork (.leaf (112561895766064)) (.leaf (1))))
def l5DataPart38 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (143348498686768))) (.fork (.leaf (-11311664)) (.leaf (1))))
def l5DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (934909819405033)) (.leaf (1))))
def l5DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (14766000)) (.leaf (1))))
def l5DataPart41 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart36) (.fork l5DataPart1 l5DataPart37)) (.fork (.fork l5DataPart38 l5DataPart1) (.fork l5DataPart39 l5DataPart40)))
def l5DataPart42 : Table Int := (.fork (.fork (.leaf (121743689)) (.leaf (1))) (.fork (.leaf (-12272468659200)) (.leaf (1))))
def l5DataPart43 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-4846296)) (.leaf (1))))
def l5DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-9875672)) (.leaf (1))))
def l5DataPart45 : Table Int := (.fork (.fork (.leaf (-15968304)) (.leaf (1))) (.fork (.leaf (118378176407600)) (.leaf (1))))
def l5DataPart46 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart42) (.fork l5DataPart43 l5DataPart1)) (.fork (.fork l5DataPart1 l5DataPart44) (.fork l5DataPart1 l5DataPart45)))
def l5DataPart47 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart13) (.fork l5DataPart19 l5DataPart25)) (.fork (.fork l5DataPart30 l5DataPart35) (.fork l5DataPart41 l5DataPart46)))
def l5DataTree : Table Int := l5DataPart47
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*12+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-1702315383269615728813367917010290805681674204248060119594894901886248533878854306053230510496762630077424425604820375)) (.leaf (-419625241367696352357983476914231561527660199418611951094399578111732817504558388560375))) (.fork (.leaf (-103356654276817084861271373732173730415646886878206752167044739981803246214007450267441935283467748375)) (.leaf (-18182433824843361268537068928172248573615721380959652098955155893663474440052198923675201194232547737417540142501571297375))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-197369899509520664210245555595396035441353530927311318213900858189709974942475861571389044695276826675643411664327)) (.leaf (-1261650376223156496793481238468778338119582819953358671156335762470770867923975))) (.fork (.leaf (-2351995122264819720296936483276775367065106637160035245760905053589600582068759194438463026375)) (.leaf (-18182433824843361268537068928172248573615721380959652098955155893663474440052198923675201194232547737417540142501571297375))))
def d5Part2 : Table Int := (.fork (.fork (.leaf (-1702315383269615728813367917010290805681674204248060119594894901886248533878854306053230510496762630077424425604820375)) (.leaf (-82911607432392343666047713733626019518157977945502442831986385120490527580222337975))) (.fork (.leaf (-13101263779451817024018719156228059151391174915133960293039887519984438187390575610736051620921375)) (.leaf (-18182433824843361268537068928172248573615721380959652098955155893663474440052198923675201194232547737417540142501571297375))))
def d5Part3 : Table Int := (.fork (.fork (.leaf (-1621192039856133028877131820733607270939141091143634707946962722558127632738941084423596238284489857011343)) (.leaf (-18182433824843361268537068928172248573615721380959652098955155893663474440052198923675201194232547737417540142501571297375))) (.fork (.leaf (-21746076625316271379616726291697105774644363752671816862083070700820818050250656747019412375)) (.leaf (-18182433824843361268537068928172248573615721380959652098955155893663474440052198923675201194232547737417540142501571297375))))
def d5Tree : Table Int := (.fork (.fork d5Part0 d5Part1) (.fork d5Part2 d5Part3))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l5 d5 i k=
  182147746009848882983030367120101116207939139854542432796653754501828593125037410747695664623153601418284413539715780125*(8*coeff task 7 i k-(if i=k then (99) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l5 d5 (99) 8 182147746009848882983030367120101116207939139854542432796653754501828593125037410747695664623153601418284413539715780125
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts18
