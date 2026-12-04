import IntegerLDL

namespace SpectralMenus.BandTestCounts16
open PackedBand PackedTrace PivotBox
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (4)) (.leaf (5))) (.fork (.leaf (-5)) (.leaf (0))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (-4)) (.leaf (1))) (.fork (.leaf (-2)) (.leaf (0))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4))) (.fork (.leaf (-1)) (.leaf (0))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (3))) (.fork (.leaf (3)) (.leaf (0))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.leaf (0)))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.leaf (0)))
def taskDataPart6 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart7 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.leaf (-2)) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.fork (.leaf (-1)) (.leaf (0))))
def taskDataPart11 : Table Int := (.fork (.fork (.leaf (-2)) (.leaf (1))) (.leaf (0)))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1))) (.leaf (0)))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.fork (.leaf (-1)) (.leaf (0))))
def taskDataPart14 : Table Int := (.fork (.fork (.fork taskDataPart6 taskDataPart9) (.fork taskDataPart10 taskDataPart11)) (.fork (.fork taskDataPart12 taskDataPart13) (.fork taskDataPart12 taskDataPart4)))
def taskDataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2))) (.leaf (0)))
def taskDataPart16 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (0))) (.fork (.leaf (-1)) (.leaf (0))))
def taskDataPart17 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (2))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart18 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-1)) (.leaf (0))))
def taskDataPart19 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart20 : Table Int := (.fork (.fork (.fork taskDataPart15 taskDataPart16) (.fork taskDataPart17 taskDataPart18)) (.fork (.fork taskDataPart5 taskDataPart7) (.fork taskDataPart19 taskDataPart10)))
def taskDataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2))) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart22 : Table Int := (.fork (.fork (.leaf (-1)) (.leaf (-2))) (.fork (.leaf (2)) (.leaf (0))))
def taskDataPart23 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (1)) (.leaf (0))))
def taskDataPart24 : Table Int := (.fork (.fork (.fork taskDataPart21 taskDataPart6) (.fork taskDataPart5 taskDataPart22)) (.fork (.fork (.leaf (0)) taskDataPart4) (.fork taskDataPart4 taskDataPart23)))
def taskDataTree : Table Int := (.fork (.fork taskDataPart8 taskDataPart14) (.fork taskDataPart20 taskDataPart24))
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*8+j)
noncomputable def H := matrix 12 7 task 1
theorem sym : H.IsHermitian := symmetric ..
def l0DataPart0 : Table Int := (.fork (.fork (.leaf (113)) (.leaf (-255557265956272))) (.fork (.leaf (493150160)) (.leaf (1))))
def l0DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (222295496)) (.leaf (1))))
def l0DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-8)) (.leaf (1))))
def l0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (3643988744861651)) (.leaf (1))))
def l0DataPart5 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (545457232)) (.leaf (1))))
def l0DataPart6 : Table Int := (.fork (.fork (.fork l0DataPart0 l0DataPart1) (.fork l0DataPart1 l0DataPart2)) (.fork (.fork l0DataPart3 l0DataPart4) (.fork l0DataPart5 l0DataPart1)))
def l0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart8 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (287710792)) (.leaf (1))))
def l0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l0DataPart10 : Table Int := (.fork (.fork (.leaf (1257273385)) (.leaf (1))) (.fork (.leaf (737660225388464)) (.leaf (1))))
def l0DataPart11 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-848086613164016))) (.fork (.leaf (492444624)) (.leaf (1))))
def l0DataPart12 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-519568400)) (.leaf (1))))
def l0DataPart13 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart8) (.fork l0DataPart9 l0DataPart10)) (.fork (.fork l0DataPart11 l0DataPart1) (.fork l0DataPart1 l0DataPart12)))
def l0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (32331961805183918993))) (.fork (.leaf (0)) (.leaf (1))))
def l0DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-72712)) (.leaf (1))))
def l0DataPart16 : Table Int := (.fork (.fork (.leaf (64456)) (.leaf (1))) (.fork (.leaf (201174586704)) (.leaf (1))))
def l0DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-104117259432))) (.fork (.leaf (-19136)) (.leaf (1))))
def l0DataPart18 : Table Int := (.fork (.fork (.leaf (415345)) (.leaf (1))) (.fork (.leaf (-273555451112)) (.leaf (1))))
def l0DataPart19 : Table Int := (.fork (.fork (.fork l0DataPart14 l0DataPart15) (.fork l0DataPart1 l0DataPart16)) (.fork (.fork l0DataPart17 l0DataPart1) (.fork l0DataPart18 l0DataPart1)))
def l0DataPart20 : Table Int := (.fork (.fork (.leaf (5632)) (.leaf (1))) (.fork (.leaf (-179045209704)) (.leaf (1))))
def l0DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-61832)) (.leaf (1))))
def l0DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1107978655375721856))) (.fork (.leaf (879049940797)) (.leaf (1))))
def l0DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (72712)) (.leaf (1))))
def l0DataPart24 : Table Int := (.fork (.fork (.leaf (2624)) (.leaf (1))) (.fork (.leaf (320229193488)) (.leaf (1))))
def l0DataPart25 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart20) (.fork l0DataPart21 l0DataPart1)) (.fork (.fork l0DataPart22 l0DataPart23) (.fork l0DataPart1 l0DataPart24)))
def l0DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-8970737449325056))) (.fork (.leaf (16411516925)) (.leaf (1))))
def l0DataPart27 : Table Int := (.fork (.fork (.leaf (904)) (.leaf (1))) (.fork (.leaf (-2864012392)) (.leaf (1))))
def l0DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2011637416))) (.fork (.leaf (968)) (.leaf (1))))
def l0DataPart29 : Table Int := (.fork (.fork (.leaf (1032)) (.leaf (1))) (.fork (.leaf (-1623713024)) (.leaf (1))))
def l0DataPart30 : Table Int := (.fork (.fork (.fork l0DataPart26 l0DataPart1) (.fork l0DataPart1 l0DataPart27)) (.fork (.fork l0DataPart28 l0DataPart1) (.fork l0DataPart29 l0DataPart1)))
def l0DataPart31 : Table Int := (.fork (.fork (.leaf (-1744)) (.leaf (1))) (.fork (.leaf (3468328272)) (.leaf (1))))
def l0DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-64)) (.leaf (1))))
def l0DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1337692687084917099)) (.leaf (1))))
def l0DataPart34 : Table Int := (.fork (.fork (.leaf (9089)) (.leaf (193233894082857624))) (.fork (.leaf (-3396859496)) (.leaf (1))))
def l0DataPart35 : Table Int := (.fork (.fork (.leaf (840)) (.leaf (1))) (.fork (.leaf (-2274435344)) (.leaf (1))))
def l0DataPart36 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart31) (.fork l0DataPart32 l0DataPart33)) (.fork (.fork l0DataPart34 l0DataPart1) (.fork l0DataPart1 l0DataPart35)))
def l0DataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (6690576)) (.leaf (1))))
def l0DataPart38 : Table Int := (.fork (.fork (.leaf (597632)) (.leaf (1))) (.fork (.leaf (-27354987757832)) (.leaf (1))))
def l0DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-75522553462096))) (.fork (.leaf (3782088)) (.leaf (1))))
def l0DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (392461402676761)) (.leaf (1))))
def l0DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (3322760)) (.leaf (1))))
def l0DataPart42 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart37) (.fork l0DataPart1 l0DataPart38)) (.fork (.fork l0DataPart39 l0DataPart1) (.fork l0DataPart40 l0DataPart41)))
def l0DataPart43 : Table Int := (.fork (.fork (.leaf (32174209)) (.leaf (1))) (.fork (.leaf (-109348663113360)) (.leaf (1))))
def l0DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (3551176)) (.leaf (1))))
def l0DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-3367816)) (.leaf (1))))
def l0DataPart46 : Table Int := (.fork (.fork (.leaf (-2496712)) (.leaf (1))) (.fork (.leaf (14505269861304)) (.leaf (1))))
def l0DataPart47 : Table Int := (.fork (.fork (.fork l0DataPart7 l0DataPart43) (.fork l0DataPart44 l0DataPart1)) (.fork (.fork l0DataPart1 l0DataPart45) (.fork l0DataPart1 l0DataPart46)))
def l0DataPart48 : Table Int := (.fork (.fork (.fork l0DataPart6 l0DataPart13) (.fork l0DataPart19 l0DataPart25)) (.fork (.fork l0DataPart30 l0DataPart36) (.fork l0DataPart42 l0DataPart47)))
def l0DataTree : Table Int := l0DataPart48
def l0Data := l0DataTree.get

def l0 (i j : Nat) : Int := l0Data (i*12+j)
def d0Part0 : Table Int := (.fork (.fork (.leaf (259554193545772703845341852780009201494964003729297914490633287616603042511516707508952419342137649948470980749725)) (.leaf (225592782052909437807048594118576973398677312690839996661489762147536575602450336248925))) (.fork (.leaf (725051562452311542045578895359197776960958086475584083812266733187418917135964245516400810382186245)) (.leaf (2705803516134086844729262684295150713481575361835599987823000680580863772256919588695192908401330278354017115919392725))))
def d0Part1 : Table Int := (.fork (.fork (.leaf (7769291269651150953614689811257731070478303113374578327915466553010202176809662681142186285398740483769885)) (.leaf (2034414011653556379290004745689546840312159922077999514042200371649939753276325))) (.fork (.leaf (2033032023587996793476591963234976096429946065398109300702180050281541235706201310777662356453)) (.leaf (2705803516134086844729262684295150713481575361835599987823000680580863772256919588695192908401330278354017115919392725))))
def d0Part2 : Table Int := (.fork (.fork (.leaf (28556958251267763653354808315547277092635493863934196775292473057168340027672649082292047457601237754260202525)) (.leaf (1640973936832385111078751522800672763010740170762612110898865392642648995079634725))) (.fork (.leaf (7107192044685785219359526969892199452573531777442783738788785558078219028033630429251741030333133)) (.leaf (2705803516134086844729262684295150713481575361835599987823000680580863772256919588695192908401330278354017115919392725))))
def d0Part3 : Table Int := (.fork (.fork (.leaf (2194773097603092931279333571014022992751035371140329896608295032220053260206739631389269931950437453085)) (.leaf (2705803516134086844729262684295150713481575361835599987823000680580863772256919588695192908401330278354017115919392725))) (.fork (.leaf (17003016977779901391928625565290491994712233466949189813495972295760247256428408555573605)) (.leaf (2705803516134086844729262684295150713481575361835599987823000680580863772256919588695192908401330278354017115919392725))))
def d0Tree : Table Int := (.fork (.fork d0Part0 d0Part1) (.fork d0Part2 d0Part3))
def d0 := d0Tree.get

def ok0 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l0 d0 i k=
  29329623870672315534523629364141039768930932421410664337441561500676143803801387948511623385661554444177220824718925*(8*coeff task 7 i k-(if i=k then (-81) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l0 d0 (-81) 8 29329623870672315534523629364141039768930932421410664337441561500676143803801387948511623385661554444177220824718925
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l0 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-81:Int):ℝ)/((8:Int):ℝ)=((-81:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l1DataPart0 : Table Int := (.fork (.fork (.leaf (59)) (.leaf (-39470701040))) (.fork (.leaf (-5484976)) (.leaf (1))))
def l1DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-4784440)) (.leaf (1))))
def l1DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-8)) (.leaf (1))))
def l1DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (103479386605)) (.leaf (1))))
def l1DataPart5 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (-4527152)) (.leaf (1))))
def l1DataPart6 : Table Int := (.fork (.fork (.fork l1DataPart0 l1DataPart1) (.fork l1DataPart1 l1DataPart2)) (.fork (.fork l1DataPart3 l1DataPart4) (.fork l1DataPart5 l1DataPart1)))
def l1DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart8 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (-229304)) (.leaf (1))))
def l1DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l1DataPart10 : Table Int := (.fork (.fork (.leaf (5843203)) (.leaf (1))) (.fork (.leaf (512741003248)) (.leaf (1))))
def l1DataPart11 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-424529865136))) (.fork (.leaf (-2872752)) (.leaf (1))))
def l1DataPart12 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (6953200)) (.leaf (1))))
def l1DataPart13 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart8) (.fork l1DataPart9 l1DataPart10)) (.fork (.fork l1DataPart11 l1DataPart1) (.fork l1DataPart1 l1DataPart12)))
def l1DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (313385946850477))) (.fork (.leaf (0)) (.leaf (1))))
def l1DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (12232)) (.leaf (1))))
def l1DataPart16 : Table Int := (.fork (.fork (.leaf (-7432)) (.leaf (1))) (.fork (.leaf (3804534288)) (.leaf (1))))
def l1DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-1366017288))) (.fork (.leaf (8768)) (.leaf (1))))
def l1DataPart18 : Table Int := (.fork (.fork (.leaf (20381)) (.leaf (1))) (.fork (.leaf (-380434120)) (.leaf (1))))
def l1DataPart19 : Table Int := (.fork (.fork (.fork l1DataPart14 l1DataPart15) (.fork l1DataPart1 l1DataPart16)) (.fork (.fork l1DataPart17 l1DataPart1) (.fork l1DataPart18 l1DataPart1)))
def l1DataPart20 : Table Int := (.fork (.fork (.leaf (-5632)) (.leaf (1))) (.fork (.leaf (-2076981576)) (.leaf (1))))
def l1DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8264)) (.leaf (1))))
def l1DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-118365845395584))) (.fork (.leaf (1182496307)) (.leaf (1))))
def l1DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-12232)) (.leaf (1))))
def l1DataPart24 : Table Int := (.fork (.fork (.leaf (832)) (.leaf (1))) (.fork (.leaf (364347984)) (.leaf (1))))
def l1DataPart25 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart20) (.fork l1DataPart21 l1DataPart1)) (.fork (.fork l1DataPart22 l1DataPart23) (.fork l1DataPart1 l1DataPart24)))
def l1DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-231144220160))) (.fork (.leaf (171446137)) (.leaf (1))))
def l1DataPart27 : Table Int := (.fork (.fork (.leaf (472)) (.leaf (1))) (.fork (.leaf (15830824)) (.leaf (1))))
def l1DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (46745624))) (.fork (.leaf (536)) (.leaf (1))))
def l1DataPart29 : Table Int := (.fork (.fork (.leaf (600)) (.leaf (1))) (.fork (.leaf (69887744)) (.leaf (1))))
def l1DataPart30 : Table Int := (.fork (.fork (.fork l1DataPart26 l1DataPart1) (.fork l1DataPart1 l1DataPart27)) (.fork (.fork l1DataPart28 l1DataPart1) (.fork l1DataPart29 l1DataPart1)))
def l1DataPart31 : Table Int := (.fork (.fork (.leaf (-880)) (.leaf (1))) (.fork (.leaf (112312368)) (.leaf (1))))
def l1DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-64)) (.leaf (1))))
def l1DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (9753348726027)) (.leaf (1))))
def l1DataPart34 : Table Int := (.fork (.fork (.leaf (1529)) (.leaf (-9305126420664))) (.fork (.leaf (-693976)) (.leaf (1))))
def l1DataPart35 : Table Int := (.fork (.fork (.leaf (408)) (.leaf (1))) (.fork (.leaf (-187612912)) (.leaf (1))))
def l1DataPart36 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart31) (.fork l1DataPart32 l1DataPart33)) (.fork (.fork l1DataPart34 l1DataPart1) (.fork l1DataPart1 l1DataPart35)))
def l1DataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (281040)) (.leaf (1))))
def l1DataPart38 : Table Int := (.fork (.fork (.leaf (121216)) (.leaf (1))) (.fork (.leaf (8160944872)) (.leaf (1))))
def l1DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-25807326064))) (.fork (.leaf (215208)) (.leaf (1))))
def l1DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (62915758633)) (.leaf (1))))
def l1DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (163048)) (.leaf (1))))
def l1DataPart42 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart37) (.fork l1DataPart1 l1DataPart38)) (.fork (.fork l1DataPart39 l1DataPart1) (.fork l1DataPart40 l1DataPart41)))
def l1DataPart43 : Table Int := (.fork (.fork (.leaf (373967)) (.leaf (1))) (.fork (.leaf (-34587420336)) (.leaf (1))))
def l1DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (141992)) (.leaf (1))))
def l1DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-117992)) (.leaf (1))))
def l1DataPart46 : Table Int := (.fork (.fork (.leaf (-62888)) (.leaf (1))) (.fork (.leaf (-13800770136)) (.leaf (1))))
def l1DataPart47 : Table Int := (.fork (.fork (.fork l1DataPart7 l1DataPart43) (.fork l1DataPart44 l1DataPart1)) (.fork (.fork l1DataPart1 l1DataPart45) (.fork l1DataPart1 l1DataPart46)))
def l1DataPart48 : Table Int := (.fork (.fork (.fork l1DataPart6 l1DataPart13) (.fork l1DataPart19 l1DataPart25)) (.fork (.fork l1DataPart30 l1DataPart36) (.fork l1DataPart42 l1DataPart47)))
def l1DataTree : Table Int := l1DataPart48
def l1Data := l1DataTree.get

def l1 (i j : Nat) : Int := l1Data (i*12+j)
def d1Part0 : Table Int := (.fork (.fork (.leaf (1189266813141667600952290315929112544122359325691300333164145197480679771351109808335)) (.leaf (75442499427615947530240913735869355490861907980722689535208587847))) (.fork (.leaf (-32110499153649820247237068601520112535314652647489024879514353254444572265)) (.leaf (6475800619481705160145603615188976040758482573089932816522807313861646792605873173993935))))
def d1Part1 : Table Int := (.fork (.fork (.leaf (-2251636795672856814639429163507055860649242788700844711280985603949154047369985)) (.leaf (9838327068346827383111111434403843041222446593672802871015))) (.fork (.leaf (346101765266122253830210037614517243164067452086859888932998637268335)) (.leaf (6475800619481705160145603615188976040758482573089932816522807313861646792605873173993935))))
def d1Part2 : Table Int := (.fork (.fork (.leaf (777806941230652453206206877651479754167664699601896882383351993120130654905892615)) (.leaf (-208566699264981947847232250667222421136861690450456275943068177))) (.fork (.leaf (70041047568152336546366774269779388056401729871717833847241155066123615)) (.leaf (6475800619481705160145603615188976040758482573089932816522807313861646792605873173993935))))
def d1Part3 : Table Int := (.fork (.fork (.leaf (9206033314660914116977399586065851828992109528176527777982086623788346400695)) (.leaf (6475800619481705160145603615188976040758482573089932816522807313861646792605873173993935))) (.fork (.leaf (943131132056859758360230481616509835216771864617893121699103142815)) (.leaf (6475800619481705160145603615188976040758482573089932816522807313861646792605873173993935))))
def d1Tree : Table Int := (.fork (.fork d1Part0 d1Part1) (.fork d1Part2 d1Part3))
def d1 := d1Tree.get

def ok1 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l1 d1 i k=
  70166741975358388456185128639817640103219200215786719656684566651360106509715478691765*(8*coeff task 7 i k-(if i=k then (-27) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l1 d1 (-27) 8 70166741975358388456185128639817640103219200215786719656684566651360106509715478691765
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l1 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-27:Int):ℝ)/((8:Int):ℝ)=((-27:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l2DataPart0 : Table Int := (.fork (.fork (.leaf (33)) (.leaf (-6387579248))) (.fork (.leaf (-3565520)) (.leaf (1))))
def l2DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1062856)) (.leaf (1))))
def l2DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-8)) (.leaf (1))))
def l2DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (758496017599)) (.leaf (1))))
def l2DataPart5 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (-6689872)) (.leaf (1))))
def l2DataPart6 : Table Int := (.fork (.fork (.fork l2DataPart0 l2DataPart1) (.fork l2DataPart1 l2DataPart2)) (.fork (.fork l2DataPart3 l2DataPart4) (.fork l2DataPart5 l2DataPart1)))
def l2DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart8 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (-5335112)) (.leaf (1))))
def l2DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l2DataPart10 : Table Int := (.fork (.fork (.leaf (11580775)) (.leaf (1))) (.fork (.leaf (187285201776)) (.leaf (1))))
def l2DataPart11 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-37654627504))) (.fork (.leaf (-5645264)) (.leaf (1))))
def l2DataPart12 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (3180560)) (.leaf (1))))
def l2DataPart13 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart8) (.fork l2DataPart9 l2DataPart10)) (.fork (.fork l2DataPart11 l2DataPart1) (.fork l2DataPart1 l2DataPart12)))
def l2DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (4269798147880221))) (.fork (.leaf (0)) (.leaf (1))))
def l2DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-248)) (.leaf (1))))
def l2DataPart16 : Table Int := (.fork (.fork (.leaf (3384)) (.leaf (1))) (.fork (.leaf (348059472)) (.leaf (1))))
def l2DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-232029608))) (.fork (.leaf (3776)) (.leaf (1))))
def l2DataPart18 : Table Int := (.fork (.fork (.leaf (3455)) (.leaf (1))) (.fork (.leaf (217433624)) (.leaf (1))))
def l2DataPart19 : Table Int := (.fork (.fork (.fork l2DataPart14 l2DataPart15) (.fork l2DataPart1 l2DataPart16)) (.fork (.fork l2DataPart17 l2DataPart1) (.fork l2DataPart18 l2DataPart1)))
def l2DataPart20 : Table Int := (.fork (.fork (.leaf (-5632)) (.leaf (1))) (.fork (.leaf (153580696)) (.leaf (1))))
def l2DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-888)) (.leaf (1))))
def l2DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2274756031416448))) (.fork (.leaf (15661517)) (.leaf (1))))
def l2DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (248)) (.leaf (1))))
def l2DataPart24 : Table Int := (.fork (.fork (.leaf (2496)) (.leaf (1))) (.fork (.leaf (463887632)) (.leaf (1))))
def l2DataPart25 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart20) (.fork l2DataPart21 l2DataPart1)) (.fork (.fork l2DataPart22 l2DataPart23) (.fork l2DataPart1 l2DataPart24)))
def l2DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (278488231761408))) (.fork (.leaf (24597405)) (.leaf (1))))
def l2DataPart27 : Table Int := (.fork (.fork (.leaf (-264)) (.leaf (1))) (.fork (.leaf (24737304)) (.leaf (1))))
def l2DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-18529240))) (.fork (.leaf (-328)) (.leaf (1))))
def l2DataPart29 : Table Int := (.fork (.fork (.leaf (-392)) (.leaf (1))) (.fork (.leaf (-23274752)) (.leaf (1))))
def l2DataPart30 : Table Int := (.fork (.fork (.fork l2DataPart26 l2DataPart1) (.fork l2DataPart1 l2DataPart27)) (.fork (.fork l2DataPart28 l2DataPart1) (.fork l2DataPart29 l2DataPart1)))
def l2DataPart31 : Table Int := (.fork (.fork (.leaf (464)) (.leaf (1))) (.fork (.leaf (-65882032)) (.leaf (1))))
def l2DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (64)) (.leaf (1))))
def l2DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (211249582419423)) (.leaf (1))))
def l2DataPart34 : Table Int := (.fork (.fork (.leaf (31)) (.leaf (-85175595731272))) (.fork (.leaf (4406296)) (.leaf (1))))
def l2DataPart35 : Table Int := (.fork (.fork (.leaf (-200)) (.leaf (1))) (.fork (.leaf (37262320)) (.leaf (1))))
def l2DataPart36 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart31) (.fork l2DataPart32 l2DataPart33)) (.fork (.fork l2DataPart34 l2DataPart1) (.fork l2DataPart1 l2DataPart35)))
def l2DataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-10224)) (.leaf (1))))
def l2DataPart38 : Table Int := (.fork (.fork (.leaf (-201088)) (.leaf (1))) (.fork (.leaf (16515110792)) (.leaf (1))))
def l2DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-9595211184))) (.fork (.leaf (-192952)) (.leaf (1))))
def l2DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (6257850599)) (.leaf (1))))
def l2DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-27640)) (.leaf (1))))
def l2DataPart42 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart37) (.fork l2DataPart1 l2DataPart38)) (.fork (.fork l2DataPart39 l2DataPart1) (.fork l2DataPart40 l2DataPart41)))
def l2DataPart43 : Table Int := (.fork (.fork (.leaf (299329)) (.leaf (1))) (.fork (.leaf (5308715920)) (.leaf (1))))
def l2DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (26696)) (.leaf (1))))
def l2DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-17416)) (.leaf (1))))
def l2DataPart46 : Table Int := (.fork (.fork (.leaf (-119112)) (.leaf (1))) (.fork (.leaf (22858195656)) (.leaf (1))))
def l2DataPart47 : Table Int := (.fork (.fork (.fork l2DataPart7 l2DataPart43) (.fork l2DataPart44 l2DataPart1)) (.fork (.fork l2DataPart1 l2DataPart45) (.fork l2DataPart1 l2DataPart46)))
def l2DataPart48 : Table Int := (.fork (.fork (.fork l2DataPart6 l2DataPart13) (.fork l2DataPart19 l2DataPart25)) (.fork (.fork l2DataPart30 l2DataPart36) (.fork l2DataPart42 l2DataPart47)))
def l2DataTree : Table Int := l2DataPart48
def l2Data := l2DataTree.get

def l2 (i j : Nat) : Int := l2Data (i*12+j)
def d2Part0 : Table Int := (.fork (.fork (.leaf (1071059994847052332312707557511340173970997004564152027918712729230055963812025)) (.leaf (7446449399925769225534989530717335702165765786496475261825))) (.fork (.leaf (-10196269819043623591004360696445388424143037105217946682391817712127)) (.leaf (578456317055473608381091762393534756873951999504672714511000132735881345146311025))))
def d2Part1 : Table Int := (.fork (.fork (.leaf (330003079500982465490120436934542978768898754965846757119812521026953427065)) (.leaf (117556267714264124128235585209823392625241544524825))) (.fork (.leaf (91749693056313650153052135189064150304716090156367063910675795745)) (.leaf (578456317055473608381091762393534756873951999504672714511000132735881345146311025))))
def d2Part2 : Table Int := (.fork (.fork (.leaf (-34550322414421042977829276048752908837774096921424258965119765459034063348775)) (.leaf (220586319291413744465479100381432079729278403249231225))) (.fork (.leaf (-620398625111980065757291121341113355577612994880513363603530617143)) (.leaf (578456317055473608381091762393534756873951999504672714511000132735881345146311025))))
def d2Part3 : Table Int := (.fork (.fork (.leaf (-34176760235494911719859196886939896708424046463728036610933748991362535)) (.leaf (578456317055473608381091762393534756873951999504672714511000132735881345146311025))) (.fork (.leaf (-72127140877810996773620333448940572127774285318717753545134655)) (.leaf (578456317055473608381091762393534756873951999504672714511000132735881345146311025))))
def d2Tree : Table Int := (.fork (.fork d2Part0 d2Part1) (.fork d2Part2 d2Part3))
def d2 := d2Tree.get

def ok2 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l2 d2 i k=
  35344979829952726966319349397874225741042901150617016921317520064591846805796825*(8*coeff task 7 i k-(if i=k then (-1) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l2 d2 (-1) 8 35344979829952726966319349397874225741042901150617016921317520064591846805796825
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l2 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((-1:Int):ℝ)/((8:Int):ℝ)=((-1:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l3DataPart0 : Table Int := (.fork (.fork (.leaf (29)) (.leaf (-2492651390320))) (.fork (.leaf (-2880464)) (.leaf (1))))
def l3DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-704840)) (.leaf (1))))
def l3DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (-8)) (.leaf (1))))
def l3DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (5600864100515)) (.leaf (1))))
def l3DataPart5 : Table Int := (.fork (.fork (.leaf (-16)) (.leaf (1))) (.fork (.leaf (-6599248)) (.leaf (1))))
def l3DataPart6 : Table Int := (.fork (.fork (.fork l3DataPart0 l3DataPart1) (.fork l3DataPart1 l3DataPart2)) (.fork (.fork l3DataPart3 l3DataPart4) (.fork l3DataPart5 l3DataPart1)))
def l3DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart8 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (-5317576)) (.leaf (1))))
def l3DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8)) (.leaf (1))))
def l3DataPart10 : Table Int := (.fork (.fork (.leaf (12478427)) (.leaf (1))) (.fork (.leaf (210989508464)) (.leaf (1))))
def l3DataPart11 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (-96647438768))) (.fork (.leaf (-4755408)) (.leaf (1))))
def l3DataPart12 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (2854160)) (.leaf (1))))
def l3DataPart13 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart8) (.fork l3DataPart9 l3DataPart10)) (.fork (.fork l3DataPart11 l3DataPart1) (.fork l3DataPart1 l3DataPart12)))
def l3DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1188302028641201))) (.fork (.leaf (0)) (.leaf (1))))
def l3DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1208)) (.leaf (1))))
def l3DataPart16 : Table Int := (.fork (.fork (.leaf (-4088)) (.leaf (1))) (.fork (.leaf (-3254392848)) (.leaf (1))))
def l3DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2194593288))) (.fork (.leaf (-3008)) (.leaf (1))))
def l3DataPart18 : Table Int := (.fork (.fork (.leaf (2149)) (.leaf (1))) (.fork (.leaf (-1431137720)) (.leaf (1))))
def l3DataPart19 : Table Int := (.fork (.fork (.fork l3DataPart14 l3DataPart15) (.fork l3DataPart1 l3DataPart16)) (.fork (.fork l3DataPart17 l3DataPart1) (.fork l3DataPart18 l3DataPart1)))
def l3DataPart20 : Table Int := (.fork (.fork (.leaf (5632)) (.leaf (1))) (.fork (.leaf (-471866424)) (.leaf (1))))
def l3DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1336)) (.leaf (1))))
def l3DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2902518196678272))) (.fork (.leaf (1688415883)) (.leaf (1))))
def l3DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-1208)) (.leaf (1))))
def l3DataPart24 : Table Int := (.fork (.fork (.leaf (-2752)) (.leaf (1))) (.fork (.leaf (-4430618064)) (.leaf (1))))
def l3DataPart25 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart20) (.fork l3DataPart21 l3DataPart1)) (.fork (.fork l3DataPart22 l3DataPart23) (.fork l3DataPart1 l3DataPart24)))
def l3DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (96262718855680))) (.fork (.leaf (222187177)) (.leaf (1))))
def l3DataPart27 : Table Int := (.fork (.fork (.leaf (-232)) (.leaf (1))) (.fork (.leaf (157611544)) (.leaf (1))))
def l3DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-99827416))) (.fork (.leaf (-296)) (.leaf (1))))
def l3DataPart29 : Table Int := (.fork (.fork (.leaf (-360)) (.leaf (1))) (.fork (.leaf (-130345216)) (.leaf (1))))
def l3DataPart30 : Table Int := (.fork (.fork (.fork l3DataPart26 l3DataPart1) (.fork l3DataPart1 l3DataPart27)) (.fork (.fork l3DataPart28 l3DataPart1) (.fork l3DataPart29 l3DataPart1)))
def l3DataPart31 : Table Int := (.fork (.fork (.leaf (400)) (.leaf (1))) (.fork (.leaf (-373263792)) (.leaf (1))))
def l3DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (64)) (.leaf (1))))
def l3DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (119633606940989)) (.leaf (1))))
def l3DataPart34 : Table Int := (.fork (.fork (.leaf (151)) (.leaf (-28956145014968))) (.fork (.leaf (52136984)) (.leaf (1))))
def l3DataPart35 : Table Int := (.fork (.fork (.leaf (-168)) (.leaf (1))) (.fork (.leaf (176004848)) (.leaf (1))))
def l3DataPart36 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart31) (.fork l3DataPart32 l3DataPart33)) (.fork (.fork l3DataPart34 l3DataPart1) (.fork l3DataPart1 l3DataPart35)))
def l3DataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (79440)) (.leaf (1))))
def l3DataPart38 : Table Int := (.fork (.fork (.leaf (-198016)) (.leaf (1))) (.fork (.leaf (3683200808)) (.leaf (1))))
def l3DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-33226307696))) (.fork (.leaf (-157848)) (.leaf (1))))
def l3DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (63262929767)) (.leaf (1))))
def l3DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (17192)) (.leaf (1))))
def l3DataPart42 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart37) (.fork l3DataPart1 l3DataPart38)) (.fork (.fork l3DataPart39 l3DataPart1) (.fork l3DataPart40 l3DataPart41)))
def l3DataPart43 : Table Int := (.fork (.fork (.leaf (277393)) (.leaf (1))) (.fork (.leaf (12193822416)) (.leaf (1))))
def l3DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (84328)) (.leaf (1))))
def l3DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-62248)) (.leaf (1))))
def l3DataPart46 : Table Int := (.fork (.fork (.leaf (-148072)) (.leaf (1))) (.fork (.leaf (-12233627544)) (.leaf (1))))
def l3DataPart47 : Table Int := (.fork (.fork (.fork l3DataPart7 l3DataPart43) (.fork l3DataPart44 l3DataPart1)) (.fork (.fork l3DataPart1 l3DataPart45) (.fork l3DataPart1 l3DataPart46)))
def l3DataPart48 : Table Int := (.fork (.fork (.fork l3DataPart6 l3DataPart13) (.fork l3DataPart19 l3DataPart25)) (.fork (.fork l3DataPart30 l3DataPart36) (.fork l3DataPart42 l3DataPart47)))
def l3DataTree : Table Int := l3DataPart48
def l3Data := l3DataTree.get

def l3 (i j : Nat) : Int := l3Data (i*12+j)
def d3Part0 : Table Int := (.fork (.fork (.leaf (20080591748829911370337338364619787821439793976681765766458054878794019213002326566115)) (.leaf (1643501742778590635278185427753230698475805309368854750840381467))) (.fork (.leaf (-168236089298636623881126906660577058759248611525485182888264681999232484485)) (.leaf (-20931737682003633748836011317803876356924680288597160779053994702842873032965633437325885))))
def d3Part1 : Table Int := (.fork (.fork (.leaf (-1794573051738425787875410440629936754263507823826178839464169663034482562895625165)) (.leaf (4096325596506196978796940338861941942079117861077786454515))) (.fork (.leaf (-1552301526853020693655703972467225417962147877403612470351111556178685)) (.leaf (-20931737682003633748836011317803876356924680288597160779053994702842873032965633437325885))))
def d3Part2 : Table Int := (.fork (.fork (.leaf (-132984051316754379936008863341852899479733734944912356069258641581417345781472361365)) (.leaf (2607279124584870075792507365526963598131596287951481092994403))) (.fork (.leaf (-210036934394358451245174405448688211473177185634294779022843451194364365)) (.leaf (-20931737682003633748836011317803876356924680288597160779053994702842873032965633437325885))))
def d3Part3 : Table Int := (.fork (.fork (.leaf (976883089380418013321125538622533553095390588074511630643489991161301355828155)) (.leaf (-20931737682003633748836011317803876356924680288597160779053994702842873032965633437325885))) (.fork (.leaf (5451873559674660994205274514474867074798760635414167071313494381235)) (.leaf (-20931737682003633748836011317803876356924680288597160779053994702842873032965633437325885))))
def d3Tree : Table Int := (.fork (.fork d3Part0 d3Part1) (.fork d3Part2 d3Part3))
def d3 := d3Tree.get

def ok3 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l3 d3 i k=
  582337160716067429739782812573973846821754025323771207227283591485026557177067470417335*(8*coeff task 7 i k-(if i=k then (3) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l3 d3 (3) 8 582337160716067429739782812573973846821754025323771207227283591485026557177067470417335
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l3 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((3:Int):ℝ)/((8:Int):ℝ)=((3:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l4DataPart0 : Table Int := (.fork (.fork (.leaf (1)) (.leaf (-6482969399920))) (.fork (.leaf (-8165296)) (.leaf (1))))
def l4DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-4836280)) (.leaf (1))))
def l4DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (8)) (.leaf (1))))
def l4DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (14453971514465)) (.leaf (1))))
def l4DataPart5 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-5602352)) (.leaf (1))))
def l4DataPart6 : Table Int := (.fork (.fork (.fork l4DataPart0 l4DataPart1) (.fork l4DataPart1 l4DataPart2)) (.fork (.fork l4DataPart3 l4DataPart4) (.fork l4DataPart5 l4DataPart1)))
def l4DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart8 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-2239544)) (.leaf (1))))
def l4DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8)) (.leaf (1))))
def l4DataPart10 : Table Int := (.fork (.fork (.leaf (32052343)) (.leaf (1))) (.fork (.leaf (10105483927664)) (.leaf (1))))
def l4DataPart11 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (7473140757712))) (.fork (.leaf (-8870832)) (.leaf (1))))
def l4DataPart12 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (7786480)) (.leaf (1))))
def l4DataPart13 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart8) (.fork l4DataPart9 l4DataPart10)) (.fork (.fork l4DataPart11 l4DataPart1) (.fork l4DataPart1 l4DataPart12)))
def l4DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2817374648869229))) (.fork (.leaf (0)) (.leaf (1))))
def l4DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (248)) (.leaf (1))))
def l4DataPart16 : Table Int := (.fork (.fork (.leaf (-1208)) (.leaf (1))) (.fork (.leaf (-31980308592)) (.leaf (1))))
def l4DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (10936838712))) (.fork (.leaf (2752)) (.leaf (1))))
def l4DataPart18 : Table Int := (.fork (.fork (.leaf (8479)) (.leaf (1))) (.fork (.leaf (350570360)) (.leaf (1))))
def l4DataPart19 : Table Int := (.fork (.fork (.fork l4DataPart14 l4DataPart15) (.fork l4DataPart1 l4DataPart16)) (.fork (.fork l4DataPart17 l4DataPart1) (.fork l4DataPart18 l4DataPart1)))
def l4DataPart20 : Table Int := (.fork (.fork (.leaf (5632)) (.leaf (1))) (.fork (.leaf (9769893624)) (.leaf (1))))
def l4DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-3464)) (.leaf (1))))
def l4DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1293536529105792))) (.fork (.leaf (79563047327)) (.leaf (1))))
def l4DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-248)) (.leaf (1))))
def l4DataPart24 : Table Int := (.fork (.fork (.leaf (-4672)) (.leaf (1))) (.fork (.leaf (-9797707056)) (.leaf (1))))
def l4DataPart25 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart20) (.fork l4DataPart21 l4DataPart1)) (.fork (.fork l4DataPart22 l4DataPart23) (.fork l4DataPart1 l4DataPart24)))
def l4DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (76568304340480))) (.fork (.leaf (1707685583)) (.leaf (1))))
def l4DataPart27 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (136841336)) (.leaf (1))))
def l4DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-256418744))) (.fork (.leaf (-56)) (.leaf (1))))
def l4DataPart29 : Table Int := (.fork (.fork (.leaf (-120)) (.leaf (1))) (.fork (.leaf (360990976)) (.leaf (1))))
def l4DataPart30 : Table Int := (.fork (.fork (.fork l4DataPart26 l4DataPart1) (.fork l4DataPart1 l4DataPart27)) (.fork (.fork l4DataPart28 l4DataPart1) (.fork l4DataPart29 l4DataPart1)))
def l4DataPart31 : Table Int := (.fork (.fork (.leaf (-80)) (.leaf (1))) (.fork (.leaf (-581793648)) (.leaf (1))))
def l4DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (64)) (.leaf (1))))
def l4DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (81176056492789)) (.leaf (1))))
def l4DataPart34 : Table Int := (.fork (.fork (.leaf (31)) (.leaf (147313228085912))) (.fork (.leaf (-340580744)) (.leaf (1))))
def l4DataPart35 : Table Int := (.fork (.fork (.leaf (72)) (.leaf (1))) (.fork (.leaf (585593392)) (.leaf (1))))
def l4DataPart36 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart31) (.fork l4DataPart32 l4DataPart33)) (.fork (.fork l4DataPart34 l4DataPart1) (.fork l4DataPart1 l4DataPart35)))
def l4DataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-180720)) (.leaf (1))))
def l4DataPart38 : Table Int := (.fork (.fork (.leaf (44416)) (.leaf (1))) (.fork (.leaf (842086612088)) (.leaf (1))))
def l4DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1405315434544))) (.fork (.leaf (114888)) (.leaf (1))))
def l4DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (374117564567)) (.leaf (1))))
def l4DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-67832)) (.leaf (1))))
def l4DataPart42 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart37) (.fork l4DataPart1 l4DataPart38)) (.fork (.fork l4DataPart39 l4DataPart1) (.fork l4DataPart40 l4DataPart41)))
def l4DataPart43 : Table Int := (.fork (.fork (.leaf (464447)) (.leaf (1))) (.fork (.leaf (687606397296)) (.leaf (1))))
def l4DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-296248)) (.leaf (1))))
def l4DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (112888)) (.leaf (1))))
def l4DataPart46 : Table Int := (.fork (.fork (.leaf (-116168)) (.leaf (1))) (.fork (.leaf (158384897976)) (.leaf (1))))
def l4DataPart47 : Table Int := (.fork (.fork (.fork l4DataPart7 l4DataPart43) (.fork l4DataPart44 l4DataPart1)) (.fork (.fork l4DataPart1 l4DataPart45) (.fork l4DataPart1 l4DataPart46)))
def l4DataPart48 : Table Int := (.fork (.fork (.fork l4DataPart6 l4DataPart13) (.fork l4DataPart19 l4DataPart25)) (.fork (.fork l4DataPart30 l4DataPart36) (.fork l4DataPart42 l4DataPart47)))
def l4DataTree : Table Int := l4DataPart48
def l4Data := l4DataTree.get

def l4 (i j : Nat) : Int := l4Data (i*12+j)
def d4Part0 : Table Int := (.fork (.fork (.leaf (-657490433544824900474664625954226877049104382125226054551586418783081906603033221536231642895)) (.leaf (121588960411180398024053277106311431099832397715771241685541817829609))) (.fork (.leaf (-44166551862177017889475940055234454924918343977626908470764099258197743153049495)) (.leaf (612241304467440489550826419419110947744957963109902469648301080838304406718304491742074597305))))
def d4Part1 : Table Int := (.fork (.fork (.leaf (-2501399790544475727412562444423326233119031771569327083426554481025539022796484755643855)) (.leaf (-2874861230848104760055532505619471567719904956726939163051827295))) (.fork (.leaf (-4839161515764630032530207906243294240592864991947269222341445013987432095)) (.leaf (612241304467440489550826419419110947744957963109902469648301080838304406718304491742074597305))))
def d4Part2 : Table Int := (.fork (.fork (.leaf (21209368824026609692731116966265383130616270391136324340373755444615545374291394243104246545)) (.leaf (1681107744546756052694826229290746849503840238379867645275852793081))) (.fork (.leaf (-12012177602797346698518934519126567391365949187952408191362574505129008408455)) (.leaf (612241304467440489550826419419110947744957963109902469648301080838304406718304491742074597305))))
def d4Part3 : Table Int := (.fork (.fork (.leaf (-166958541032407890566177488017197039116820616601354168691418372627644725246779562415)) (.leaf (612241304467440489550826419419110947744957963109902469648301080838304406718304491742074597305))) (.fork (.leaf (-22088688521866349840721289134116457376599772757211932433818962490085655)) (.leaf (612241304467440489550826419419110947744957963109902469648301080838304406718304491742074597305))))
def d4Tree : Table Int := (.fork (.fork d4Part0 d4Part1) (.fork d4Part2 d4Part3))
def d4 := d4Tree.get

def ok4 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l4 d4 i k=
  657490433544824900474664625954226877049104382125226054551586418783081906603033221536231642895*(8*coeff task 7 i k-(if i=k then (33) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l4 d4 (33) 8 657490433544824900474664625954226877049104382125226054551586418783081906603033221536231642895
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l4 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((33:Int):ℝ)/((8:Int):ℝ)=((33:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)
def l5DataPart0 : Table Int := (.fork (.fork (.leaf (67)) (.leaf (21600898952785136))) (.fork (.leaf (-1329824720)) (.leaf (1))))
def l5DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-685002056)) (.leaf (1))))
def l5DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (8)) (.leaf (1))))
def l5DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (62519011478974757)) (.leaf (1))))
def l5DataPart5 : Table Int := (.fork (.fork (.leaf (16)) (.leaf (1))) (.fork (.leaf (-1213870672)) (.leaf (1))))
def l5DataPart6 : Table Int := (.fork (.fork (.fork l5DataPart0 l5DataPart1) (.fork l5DataPart1 l5DataPart2)) (.fork (.fork l5DataPart3 l5DataPart4) (.fork l5DataPart5 l5DataPart1)))
def l5DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart8 : Table Int := (.fork (.fork (.leaf (8)) (.leaf (1))) (.fork (.leaf (-573677512)) (.leaf (1))))
def l5DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-8)) (.leaf (1))))
def l5DataPart10 : Table Int := (.fork (.fork (.leaf (10913260475)) (.leaf (1))) (.fork (.leaf (-17724883165077232)) (.leaf (1))))
def l5DataPart11 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (14273411601806128))) (.fork (.leaf (-1316954064)) (.leaf (1))))
def l5DataPart12 : Table Int := (.fork (.fork (.leaf (-8)) (.leaf (1))) (.fork (.leaf (1276351760)) (.leaf (1))))
def l5DataPart13 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart8) (.fork l5DataPart9 l5DataPart10)) (.fork (.fork l5DataPart11 l5DataPart1) (.fork l5DataPart1 l5DataPart12)))
def l5DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (207754269222365698907))) (.fork (.leaf (0)) (.leaf (1))))
def l5DataPart15 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (52552)) (.leaf (1))))
def l5DataPart16 : Table Int := (.fork (.fork (.leaf (-55816)) (.leaf (1))) (.fork (.leaf (-3779615412432)) (.leaf (1))))
def l5DataPart17 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1906291239528))) (.fork (.leaf (-15424)) (.leaf (1))))
def l5DataPart18 : Table Int := (.fork (.fork (.leaf (832955)) (.leaf (1))) (.fork (.leaf (1519187833256)) (.leaf (1))))
def l5DataPart19 : Table Int := (.fork (.fork (.fork l5DataPart14 l5DataPart15) (.fork l5DataPart1 l5DataPart16)) (.fork (.fork l5DataPart17 l5DataPart1) (.fork l5DataPart18 l5DataPart1)))
def l5DataPart20 : Table Int := (.fork (.fork (.leaf (-5632)) (.leaf (1))) (.fork (.leaf (1568038724904)) (.leaf (1))))
def l5DataPart21 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (64712)) (.leaf (1))))
def l5DataPart22 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-9478931540691206016))) (.fork (.leaf (24569155830383)) (.leaf (1))))
def l5DataPart23 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-52552)) (.leaf (1))))
def l5DataPart24 : Table Int := (.fork (.fork (.leaf (8896)) (.leaf (1))) (.fork (.leaf (-3569455719312)) (.leaf (1))))
def l5DataPart25 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart20) (.fork l5DataPart21 l5DataPart1)) (.fork (.fork l5DataPart22 l5DataPart23) (.fork l5DataPart1 l5DataPart24)))
def l5DataPart26 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (33375288258570752))) (.fork (.leaf (222640880405)) (.leaf (1))))
def l5DataPart27 : Table Int := (.fork (.fork (.leaf (-536)) (.leaf (1))) (.fork (.leaf (13430842424)) (.leaf (1))))
def l5DataPart28 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-17461216760))) (.fork (.leaf (-472)) (.leaf (1))))
def l5DataPart29 : Table Int := (.fork (.fork (.leaf (-408)) (.leaf (1))) (.fork (.leaf (-4936570112)) (.leaf (1))))
def l5DataPart30 : Table Int := (.fork (.fork (.fork l5DataPart26 l5DataPart1) (.fork l5DataPart1 l5DataPart27)) (.fork (.fork l5DataPart28 l5DataPart1) (.fork l5DataPart29 l5DataPart1)))
def l5DataPart31 : Table Int := (.fork (.fork (.leaf (1136)) (.leaf (1))) (.fork (.leaf (-33187683312)) (.leaf (1))))
def l5DataPart32 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-64)) (.leaf (1))))
def l5DataPart33 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (1187753825699830437)) (.leaf (1))))
def l5DataPart34 : Table Int := (.fork (.fork (.leaf (6569)) (.leaf (-103649802091285368))) (.fork (.leaf (15645524536)) (.leaf (1))))
def l5DataPart35 : Table Int := (.fork (.fork (.leaf (-600)) (.leaf (1))) (.fork (.leaf (41137687600)) (.leaf (1))))
def l5DataPart36 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart31) (.fork l5DataPart32 l5DataPart33)) (.fork (.fork l5DataPart34 l5DataPart1) (.fork l5DataPart1 l5DataPart35)))
def l5DataPart37 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-13282224)) (.leaf (1))))
def l5DataPart38 : Table Int := (.fork (.fork (.leaf (1104512)) (.leaf (1))) (.fork (.leaf (1156602472898008)) (.leaf (1))))
def l5DataPart39 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1878703997788784))) (.fork (.leaf (-6457752)) (.leaf (1))))
def l5DataPart40 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (8673610066882201)) (.leaf (1))))
def l5DataPart41 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-6663640)) (.leaf (1))))
def l5DataPart42 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart37) (.fork l5DataPart1 l5DataPart38)) (.fork (.fork l5DataPart39 l5DataPart1) (.fork l5DataPart40 l5DataPart41)))
def l5DataPart43 : Table Int := (.fork (.fork (.leaf (79219729)) (.leaf (1))) (.fork (.leaf (1554993580376880)) (.leaf (1))))
def l5DataPart44 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (-5674904)) (.leaf (1))))
def l5DataPart45 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (1))) (.fork (.leaf (6618584)) (.leaf (1))))
def l5DataPart46 : Table Int := (.fork (.fork (.leaf (8756888)) (.leaf (1))) (.fork (.leaf (1305632383317144)) (.leaf (1))))
def l5DataPart47 : Table Int := (.fork (.fork (.fork l5DataPart7 l5DataPart43) (.fork l5DataPart44 l5DataPart1)) (.fork (.fork l5DataPart1 l5DataPart45) (.fork l5DataPart1 l5DataPart46)))
def l5DataPart48 : Table Int := (.fork (.fork (.fork l5DataPart6 l5DataPart13) (.fork l5DataPart19 l5DataPart25)) (.fork (.fork l5DataPart30 l5DataPart36) (.fork l5DataPart42 l5DataPart47)))
def l5DataTree : Table Int := l5DataPart48
def l5Data := l5DataTree.get

def l5 (i j : Nat) : Int := l5Data (i*12+j)
def d5Part0 : Table Int := (.fork (.fork (.leaf (-98436940192526547583265929570966713795209579121690987507763428026478033969932987637867033152603586138840906711355232575)) (.leaf (-85137119405575629962271271023836097295952076101725375775276501679486140710734644521108775))) (.fork (.leaf (-7628603362204094989401990196317022697089801069402689307157604150789631384967143536862376056252766279351)) (.leaf (-443042535169869363898151866642740633952275909081397814993795290527182224546813308712347563870974137767989596050138986964575))))
def d5Part1 : Table Int := (.fork (.fork (.leaf (-1205347043584448083179890133433978902983813406254312101265930831444916078851025676676317375607071557444426230095)) (.leaf (-11454594726912185858794656170749815871923662409950639816385437868216942131672400775))) (.fork (.leaf (-1205695840966016321597275977293892123694079766439336685013025792654307224134881879452673623460935)) (.leaf (-443042535169869363898151866642740633952275909081397814993795290527182224546813308712347563870974137767989596050138986964575))))
def d5Part2 : Table Int := (.fork (.fork (.leaf (-14985072338640059001867244568574625330371377549351649795671095756808956305363523768894357307444601330315254484907175)) (.leaf (-266449937435402477835724195189221372403885481239139048568475550702395461089239812084175))) (.fork (.leaf (-13571988439476303366953610736034839301108609209418187100710121293926567068881057519961592012112599159)) (.leaf (-443042535169869363898151866642740633952275909081397814993795290527182224546813308712347563870974137767989596050138986964575))))
def d5Part3 : Table Int := (.fork (.fork (.leaf (-99948899462989067513834821203791386533279737244299033050414747464759109715868728484122040361471737183706295)) (.leaf (-443042535169869363898151866642740633952275909081397814993795290527182224546813308712347563870974137767989596050138986964575))) (.fork (.leaf (-6189745249403692579651440476622494494526216663301014879693120348537632539538249661774878735)) (.leaf (-443042535169869363898151866642740633952275909081397814993795290527182224546813308712347563870974137767989596050138986964575))))
def d5Tree : Table Int := (.fork (.fork d5Part0 d5Part1) (.fork d5Part2 d5Part3))
def d5 := d5Tree.get

def ok5 (i : Nat) := (List.range 12).all fun k => decide (IntegerLDL.gram 12 l5 d5 i k=
  6595274992899278688078817281254769824279041801153296163020149677774028275985510171737091221224440271302340749660800582525*(8*coeff task 7 i k-(if i=k then (99) else 0)))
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
  have raw := IntegerLDL.count (n:=12) (w:=7) task l5 d5 (99) 8 6595274992899278688078817281254769824279041801153296163020149677774028275985510171737091221224440271302340749660800582525
    (by decide) (by decide) (by
      have h : ∀ k : Fin 12, l5 k.val k.val≠0 := by decide
      exact fun i hi => h ⟨i,hi⟩)
    (fun i hi k hk => of_decide_eq_true (List.all_eq_true.mp (rows ⟨i,hi⟩) k (List.mem_range.mpr hk)))
  have eq : ((99:Int):ℝ)/((8:Int):ℝ)=((99:ℝ)/8) := by norm_num
  dsimp only at raw; rw [eq] at raw; exact raw.trans (by decide)

end SpectralMenus.BandTestCounts16
