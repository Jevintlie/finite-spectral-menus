import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite9Data
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame
open scoped Matrix
def base : Int := 72057594037927936
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (20044890955325448)) (.leaf (69068949016828960))) (.fork (.leaf (41583298379076616)) (.leaf (20943015465533680))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2519209192349799))) (.fork (.leaf (0)) (.leaf (4222614690170382))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (31757841238043748))) (.fork (.leaf (11164757221183536)) (.leaf (16520812980253564))))
def taskDataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-9451496866372346))))
def taskDataTree : Table Int := (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3))
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*4+j)
def cost0DataPart0 : Table Int := (.fork (.fork (.leaf (59162935108613728)) (.leaf (49525988993188200))) (.fork (.leaf (121039583921632304)) (.leaf (22981163474168088))))
def cost0DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (37549251007111344))) (.fork (.leaf (0)) (.leaf (20755386710254120))))
def cost0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (63210632357352088))) (.fork (.leaf (38111416424386600)) (.leaf (6583980853434938))))
def cost0DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-5771668514934602))))
def cost0DataTree : Table Int := (.fork (.fork cost0DataPart0 cost0DataPart1) (.fork cost0DataPart2 cost0DataPart3))
def cost0Data := cost0DataTree.get

def cost0 (i j : Nat) : Int := cost0Data (i*4+j)
def cost : Fin 1 → Entries := ![cost0]
noncomputable def overhead : Fin 1 → ℝ := ![((1092598223151459:ℝ)/9007199254740992)]
theorem overhead0_eq : overhead (0:Fin 1)=((1092598223151459:ℝ)/9007199254740992) := rfl
noncomputable def M := MultiCertificate.data 4 3 task cost base overhead
abbrev Preset := ArchiveModel.Preset 4 2
noncomputable abbrev L := @effective 4 2 (Fin 1) M

end SpectralMenus.PrimitiveSite9Data

namespace SpectralMenus.PrimitiveSite9Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite9Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-530541191064962426701219965480282)) (.leaf (4189417892127803089877341954520385))) (.fork (.leaf (1286964825031290159510330761960325)) (.leaf (1263421871488378438560741282075143))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-806043443335134010938371661628584)) (.leaf (-166186895562605844775514720616964))) (.fork (.leaf (-927518569406161094627370001990483)) (.leaf (1157389239190920024997889518646116))))
def negFactorDataTree : Table Int := (.fork negFactorDataPart0 negFactorDataPart1)
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*2+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-126664542691612499800217211949729)) (.leaf (-671820957540482445384195885053170))) (.fork (.leaf (1296247434005474467013038260207928)) (.leaf (854119399649031090420648955102069))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (1721470540947155541889607768707614)) (.leaf (66736528381852410606700368083966))) (.fork (.leaf (-388389243835026482699750630848675)) (.leaf (897219801186993052677086068076996))))
def posFactorDataTree : Table Int := (.fork posFactorDataPart0 posFactorDataPart1)
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*2+j)
noncomputable def price : ℝ := ((8286623314361713:ℝ)/36028797018963968)
noncomputable def value : ℝ := ((-16061948692273084221261052854592462853570381706463861678724225089811:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
def test (i : Nat) := decide (rowError 4 3 2 2 (priced task cost0 36028797018963968 8286623314361713 10384593717069655257060992658440192)
  negFactor posFactor (-4456847967185582007159091573541775405637784949324044245801469621269) i≤(4887299107122522984548565691343138))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem row2d0 : testBlock test 2 0=true := by decide
theorem row3d0 : testBlock test 3 0=true := by decide
theorem row2d1 : testBlock test 2 1=true := Bool.and_eq_true_iff.mpr ⟨row2d0,row3d0⟩
theorem row0d2 : testBlock test 0 2=true := Bool.and_eq_true_iff.mpr ⟨row0d1,row2d1⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=4) (w:=3) (k:=2) (l:=2)
    task cost overhead (0:Fin 1) base 36028797018963968 8286623314361713 10384593717069655257060992658440192 5192296858534827628530496329220096 (-4456847967185582007159091573541775405637784949324044245801469621269) 4887299107122522984548565691343138 negFactor posFactor 23962374180908693888066145315163718694209907552911307376711118804920
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 2 row0d2 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((8286623314361713:Int):ℝ)/((36028797018963968:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite9Floor

namespace SpectralMenus.PrimitiveSite9Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite9Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (-4262651874465372050)) (.leaf (33660025520262970006))) (.fork (.leaf (10340164187400307637)) (.leaf (10151007498456516011))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-17531771789116107318)) (.leaf (-3614632376748819605))) (.fork (.leaf (-20173905046251090886)) (.leaf (25173685339733441764))))
def uDataTree : Table Int := (.fork uDataPart0 uDataPart1)
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*2+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853842659020275516718426)) (.leaf (42261381056733081292))) (.fork (.leaf (42261381056733081292)) (.leaf (1361129467683753853862620179432337205841))))
def gDataTree : Table Int := gDataPart0
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*2+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853862620179432337205841)) (.leaf (-42261381056733081292))) (.fork (.leaf (-42261381056733081292)) (.leaf (1361129467683753853842659020275516718426))))
def invDataTree : Table Int := invDataPart0
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*2+j)
def denom : Int := 1852673427797059126774797802842874600617510321709252760288971171263893719137002
theorem gram_ok : (ints 4 2 u)ᵀ*ints 4 2 u=ints 2 2 g :=
  checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 2 2 inv)ᵀ=ints 2 2 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 2 2 inv*ints 2 2 g=ints 2 2 (diagonalScaled denom) :=
  checked_mul (depth:=1) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 4 2 u)=realMat (ints 4 2 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 1
theorem archived_span : P.val*basis 4 2 u originalScale=basis 4 2 u originalScale := by
  have eq : basis 4 2 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 4 2 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (18855460918520322699152435847033020)) (.leaf (2810208263860180779431852983504772490))) (.fork (.leaf (1494220199320504986672259524359156282)) (.leaf (852634663592185767253706526653488498))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-823694229025091070237944364847349099)) (.leaf (-518614986082288354797391734904123714))) (.fork (.leaf (-1043129636325490945053177206439483916)) (.leaf (548011074226262982690745235642378876))))
def taskUDataTree : Table Int := (.fork taskUDataPart0 taskUDataPart1)
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*2+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (118616890669631601880292010288569299664368510276691311052)) (.leaf (-19168739102021279702606331019107946381561989996119322190))) (.fork (.leaf (-19168739102021279702606331019107946381561989996119322190)) (.leaf (51154878346462149927107133416255415992270118448504186292))))
def taskSmallDataTree : Table Int := taskSmallDataPart0
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*2+j)
noncomputable def taskValue : ℝ := ((57770339397151226040515810723190291967949635480453886388506772230061662223464657138718578552521:ℝ)/33374797436264220037380097264468580310843468490195303351352489159175390140566530145854546771968)
theorem task_value : (matrix 4 3 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 task base)
  have v := trace_value (w:=3) (r:=2) (n:=4) task base denom u inv taskU taskSmall
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 2 inv taskSmall=(231081357588604904162063242892761167871798541921815545554027088920246648893858628554874314210084) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (1347207803795358066532660995506397242)) (.leaf (2227429024214075170768551435645682374))) (.fork (.leaf (3427473054693940360474601623146763496)) (.leaf (694115646272070730415502561639115136))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-2087108078315393754894967639697206152)) (.leaf (-1946785375617704988577499972697795728))) (.fork (.leaf (-2815995352310296573066020150419737704)) (.leaf (237192282234334289164735867036534858))))
def cost0UDataTree : Table Int := (.fork cost0UDataPart0 cost0UDataPart1)
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*2+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (111719247193007153622037206151470129398461077149879049592)) (.leaf (-83342343921831647268505801150078620402814444522361516778))) (.fork (.leaf (-83342343921831647268505801150078620402814444522361516778)) (.leaf (106408242703707708448939476689091978039694434812497443032))))
def cost0SmallDataTree : Table Int := cost0SmallDataPart0
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*2+j)
noncomputable def cost0Value : ℝ := ((37112469276288612139603229397812884487729453297095649071538952734952212964860449614969982826107:ℝ)/16687398718132110018690048632234290155421734245097651675676244579587695070283265072927273385984)
theorem cost0_value : (matrix 4 3 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 cost0 base)
  have v := trace_value (w:=3) (r:=2) (n:=4) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 2 inv cost0Small=(296899754210308897116825835182503075901835626376765192572311621879617703718883596919759862608856) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-57770339397151226040515810723190291967949635480453886388506772230061662223464657138718578552521:ℝ)/33374797436264220037380097264468580310843468490195303351352489159175390140566530145854546771968),((39136696971579601810844019976665497724996758721414264455904289316993979191078857172524200012025:ℝ)/16687398718132110018690048632234290155421734245097651675676244579587695070283265072927273385984)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 4 3 task base*P.val).trace) ((matrix 4 3 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite9Trial

namespace SpectralMenus.PrimitiveSite9Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite9Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (348778888831866)) (.leaf (-14357574027645024))) (.fork (.leaf (-10170926771165258)) (.leaf (-3848283838951183))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-7994048049635185)) (.leaf (4022612402353426))) (.fork (.leaf (-10377098614854824)) (.leaf (11693939804029906))))
def uDataTree : Table Int := (.fork uDataPart0 uDataPart1)
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*2+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (324518618562140742579717972308585)) (.leaf (-14769203044631640))) (.fork (.leaf (-14769203044631640)) (.leaf (324518618562140609678631342361513))))
def gDataTree : Table Int := gDataPart0
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*2+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (324518618562140609678631342361513)) (.leaf (14769203044631640))) (.fork (.leaf (14769203044631640)) (.leaf (324518618562140742579717972308585))))
def invDataTree : Table Int := invDataPart0
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*2+j)
def denom : Int := 105312333793480154994052838316948329489970270073275702170974399505
theorem gram_ok : (ints 4 2 u)ᵀ*ints 4 2 u=ints 2 2 g :=
  checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 2 2 inv)ᵀ=ints 2 2 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 2 2 inv*ints 2 2 g=ints 2 2 (diagonalScaled denom) :=
  checked_mul (depth:=1) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 4 2 u)=realMat (ints 4 2 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 18014398509481984
theorem archived_span : P.val*basis 4 2 u originalScale=basis 4 2 u originalScale := by
  have eq : basis 4 2 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 4 2 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-106362383145869553030082236231178)) (.leaf (-1377367356778598903757595732673302))) (.fork (.leaf (-891262027503132835184458925020610)) (.leaf (-364037850687208142318211510175168))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-376489041413769866529892742983646)) (.leaf (121338073784523606456462992183777))) (.fork (.leaf (-343637105660672692846895832385004)) (.leaf (343100420398471877404529712315586))))
def taskUDataTree : Table Int := (.fork taskUDataPart0 taskUDataPart1)
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*2+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (30204438627624110559505821780017641769103365622224)) (.leaf (301328228318263450269793107023990467731011713710))) (.fork (.leaf (301328228318263450269793107023990467731011713710)) (.leaf (11075919323747239149683913483595952186405407328724))))
def taskSmallDataTree : Table Int := taskSmallDataPart0
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*2+j)
noncomputable def taskValue : ℝ := ((3349061184032427169964862888443066233618324796826482045360378921508534988308232313:ℝ)/1897138348919338077937071093468705619417517187303238960585727001555217263016017920)
theorem task_value : (matrix 4 3 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 task base)
  have v := trace_value (w:=3) (r:=2) (n:=4) task base denom u inv taskU taskSmall
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 2 inv taskSmall=(13396244736129708679859451553772264934473299187305928181441515686034139953232929252) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (-883898775178026283715163109304442)) (.leaf (-1366224407199218054420540456219254))) (.fork (.leaf (-2205216239660117426321161165732904)) (.leaf (-396082586966281860488909570886908))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-784884733985536114591291754120948)) (.leaf (-679896948924464585159129138282124))) (.fork (.leaf (-1063720076311615598096645236389288)) (.leaf (125983446084576789457994680533806))))
def cost0UDataTree : Table Int := (.fork cost0UDataPart0 cost0UDataPart1)
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*2+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (43260713938571561992803561694110392361300579204720)) (.leaf (19822118491613525869267747661605969385467889985814))) (.fork (.leaf (19822118491613525869267747661605969385467889985814)) (.leaf (16051015343143522955581138947511744646871557126104))))
def cost0SmallDataTree : Table Int := cost0SmallDataPart0
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*2+j)
noncomputable def cost0Value : ℝ := ((43744910115986014580524589624249572145590828026295677513164759233349246631895123:ℝ)/17246712262903073435791555395170051085613792611847626914415700014138338754691072)
theorem cost0_value : (matrix 4 3 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 cost0 base)
  have v := trace_value (w:=3) (r:=2) (n:=4) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 2 inv cost0Small=(19247760451033846415430819434669811744059964331570098105792494062673668518033854120) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-3349061184032427169964862888443066233618324796826482045360378921508534988308232313:ℝ)/1897138348919338077937071093468705619417517187303238960585727001555217263016017920),((5729623011722546747784422379186760846431141436107669959864031576106766490781499:ℝ)/2155839032862884179473944424396256385701724076480953364301962501767292344336384)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 4 3 task base*P.val).trace) ((matrix 4 3 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite9Saved

namespace SpectralMenus.PrimitiveSite9
open PrimitiveSite9Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((8286623314361713:ℝ)/36028797018963968)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 4 3 task base) (PackedBand.symmetric 4 3 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 4), J.card=2 ∧
    (∀ T : Finset (Fin 4), T.card=2 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-670778275625301:ℝ)/562949953421312)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-5366226205002335:ℝ)/4503599627370496) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite9Floor.value] : ((-670778275625301:ℝ)/562949953421312)≤PrimitiveSite9Floor.value).trans (PrimitiveSite9Floor.floor P)) PrimitiveSite9Trial.P
  rw [PrimitiveSite9Trial.branch0]; norm_num [PrimitiveSite9Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-1299341484561817:ℝ)/1125899906842624)≤(branch M 0 PrimitiveSite9Saved.P).eval price ∧
    (branch M 0 PrimitiveSite9Saved.P).eval price≤((-1299340284299455:ℝ)/1125899906842624) := by
  rw [PrimitiveSite9Saved.branch0]; norm_num [PrimitiveSite9Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 4) (Fin 2) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 4 2 PrimitiveSite9Saved.u PrimitiveSite9Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-1299341484561817:ℝ)/1125899906842624)≤x ∧ x≤((-1299340284299455:ℝ)/1125899906842624) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite9Saved.P _ PrimitiveSite9Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite9
