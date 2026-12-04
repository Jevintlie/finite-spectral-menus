import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite6Data
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame
open scoped Matrix
def base : Int := 144115188075855872
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (40089781910650896)) (.leaf (138137898033657920))) (.fork (.leaf (83166596758153232)) (.leaf (41886030931067360))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (5038418384699598))) (.fork (.leaf (0)) (.leaf (8445229380340764))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (63515682476087496))) (.fork (.leaf (22329514442367072)) (.leaf (33041625960507128))))
def taskDataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-18902993732744692))))
def taskDataTree : Table Int := (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3))
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*4+j)
def cost0DataPart0 : Table Int := (.fork (.fork (.leaf (347798176772256960)) (.leaf (96692737973464288))) (.fork (.leaf (45618093397677944)) (.leaf (56294613922104528))))
def cost0DataPart1 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (94011694928080240))) (.fork (.leaf (0)) (.leaf (9704116665987928))))
def cost0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-42563032362346624))) (.fork (.leaf (-32049540559581164)) (.leaf (-6478400253274695))))
def cost0DataPart3 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (75757009556868928))))
def cost0DataTree : Table Int := (.fork (.fork cost0DataPart0 cost0DataPart1) (.fork cost0DataPart2 cost0DataPart3))
def cost0Data := cost0DataTree.get

def cost0 (i j : Nat) : Int := cost0Data (i*4+j)
def cost : Fin 1 → Entries := ![cost0]
noncomputable def overhead : Fin 1 → ℝ := ![((531523734524583:ℝ)/18014398509481984)]
theorem overhead0_eq : overhead (0:Fin 1)=((531523734524583:ℝ)/18014398509481984) := rfl
noncomputable def M := MultiCertificate.data 4 3 task cost base overhead
abbrev Preset := ArchiveModel.Preset 4 2
noncomputable abbrev L := @effective 4 2 (Fin 1) M

end SpectralMenus.PrimitiveSite6Data

namespace SpectralMenus.PrimitiveSite6Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite6Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (414291877460002630585622446234341)) (.leaf (4154597867444474960912864058346834))) (.fork (.leaf (2688642964977649959407618917603039)) (.leaf (1041132055925864115842124725482844))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (1262872475111839414638006499147407)) (.leaf (-481163135612076192109178196044252))) (.fork (.leaf (964986482192673163894205892589909)) (.leaf (-1074467529722601811332257276011607))))
def negFactorDataTree : Table Int := (.fork negFactorDataPart0 negFactorDataPart1)
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*2+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-581590252949341378930089423049869)) (.leaf (-1013596009366469026651708280780354))) (.fork (.leaf (1294576621749561755054496612617075)) (.leaf (933001346515701052810416695163655))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (1832388365356290006417255073516480)) (.leaf (-228377977508377984435458222412842))) (.fork (.leaf (-595823828771771390761999658103543)) (.leaf (1720850470028284901122074369848166))))
def posFactorDataTree : Table Int := (.fork posFactorDataPart0 posFactorDataPart1)
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*2+j)
noncomputable def price : ℝ := ((0:ℝ)/1)
noncomputable def value : ℝ := ((-48515309944082048885357656219589694057003347559147944458087866100053:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
def test (i : Nat) := decide (rowError 4 3 2 2 (priced task cost0 1 0 187072209578355573530071658587684226515959365500928)
  negFactor posFactor (-9429093779234190693011388297999691226305683825580198523625926109283) i≤(6972056479734219841470955131787955))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem row2d0 : testBlock test 2 0=true := by decide
theorem row3d0 : testBlock test 3 0=true := by decide
theorem row2d1 : testBlock test 2 1=true := Bool.and_eq_true_iff.mpr ⟨row2d0,row3d0⟩
theorem row0d2 : testBlock test 0 2=true := Bool.and_eq_true_iff.mpr ⟨row0d1,row2d1⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=4) (w:=3) (k:=2) (l:=2)
    task cost overhead (0:Fin 1) base 1 0 187072209578355573530071658587684226515959365500928 5192296858534827628530496329220096 (-9429093779234190693011388297999691226305683825580198523625926109283) 6972056479734219841470955131787955 negFactor posFactor 29657122385613667499334879623590297660279020439547864468925750305577
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 2 row0d2 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((0:Int):ℝ)/((1:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite6Floor

namespace SpectralMenus.PrimitiveSite6Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite6Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (3012374964583459067)) (.leaf (30208669985353097249))) (.fork (.leaf (19549504098554390340)) (.leaf (7570218753321244335))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (23556314147091701625)) (.leaf (-8975118392277875375))) (.fork (.leaf (17999857602577352651)) (.leaf (-20042003582945865142))))
def uDataTree : Table Int := (.fork uDataPart0 uDataPart1)
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*2+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853867746843577970786315)) (.leaf (21545038976033861270))) (.fork (.leaf (21545038976033861270)) (.leaf (1361129467683753853888967475704526439215))))
def gDataTree : Table Int := gDataPart0
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*2+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (272225893536750770777793495140905287843)) (.leaf (-4309007795206772254))) (.fork (.leaf (-4309007795206772254)) (.leaf (272225893536750770773549368715594157263))))
def invDataTree : Table Int := invDataPart0
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*2+j)
def denom : Int := 370534685559411825368961531953951813043048379661909579651382719611434999065965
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (566400510055028280616710110032644594)) (.leaf (5679972210947503643802397296857725666))) (.fork (.leaf (3675787119109585464662261015086691148)) (.leaf (1423387132585000789122228198571393868))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (1679929043680552430546525464796940886)) (.leaf (-640064568824771219573549867962453530))) (.fork (.leaf (1283667868405345680496505641475250544)) (.leaf (-1429304419286550239896482242648897256))))
def taskUDataTree : Table Int := (.fork taskUDataPart0 taskUDataPart1)
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*2+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (255925784077683994681695001858293174582728595373582574732)) (.leaf (1820104141646851744220006108252674592))) (.fork (.leaf (1820104141646851744220006108252674592)) (.leaf (97069554714428667703009982289546584593080640628501405996))))
def taskSmallDataTree : Table Int := taskSmallDataPart0
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*2+j)
noncomputable def taskValue : ℝ := ((12011808939623866381438333522280695439021855538590156454756323278821642900583710590590740123911:ℝ)/6674959487252844007728256545348258952557830994054110485987651430795291755253534175235995074560)
theorem task_value : (matrix 4 3 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 task base)
  have v := trace_value (w:=3) (r:=2) (n:=4) task base denom u inv taskU taskSmall
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 2 inv taskSmall=(96094471516990931051506668178245563512174844308721251638050586230573143204669684724725920991288) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (3834611297199217500811132066651083200)) (.leaf (2323028404896549298622801547979264807))) (.fork (.leaf (-417044442002696455479926748344002524)) (.leaf (648377874255294494035285099864020521))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (5253867596322268029441648145286296460)) (.leaf (710451847672819119509945202465163466))) (.fork (.leaf (253668453165186887422416614090416268)) (.leaf (889116189450743397763163262909977777))))
def cost0UDataTree : Table Int := (.fork cost0UDataPart0 cost0UDataPart1)
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*2+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (78482235835427846529978405646516391123477552253259370718)) (.leaf (48978321137318332447467203089874505741028514655012102269))) (.fork (.leaf (48978321137318332447467203089874505741028514655012102269)) (.leaf (104131692321929249907494820671977846554847372645827074884))))
def cost0SmallDataTree : Table Int := cost0SmallDataPart0
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*2+j)
noncomputable def cost0Value : ℝ := ((24856119882446273394968125908296301367298083093691642593863589759643609928017893834962164887557:ℝ)/26699837949011376030913026181393035810231323976216441943950605723181167021014136700943980298240)
theorem cost0_value : (matrix 4 3 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 cost0 base)
  have v := trace_value (w:=3) (r:=2) (n:=4) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 2 inv cost0Small=(49712239764892546789936251816592602734596166187383285187727179519287219856035787669924329775114) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-12011808939623866381438333522280695439021855538590156454756323278821642900583710590590740123911:ℝ)/6674959487252844007728256545348258952557830994054110485987651430795291755253534175235995074560),((25643911801803995991842843087312504291464926619460079735843017257296434972032908375875489357937:ℝ)/26699837949011376030913026181393035810231323976216441943950605723181167021014136700943980298240)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 4 3 task base*P.val).trace) ((matrix 4 3 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite6Trial

namespace SpectralMenus.PrimitiveSite6Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite6Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (-2941772720528291)) (.leaf (-29500657232636804))) (.fork (.leaf (-19091314505375780)) (.leaf (-7392792490569430))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-23004215334690540)) (.leaf (8764764931435283))) (.fork (.leaf (-17577987697815520)) (.leaf (19572271081197496))))
def uDataTree : Table Int := (.fork uDataPart0 uDataPart1)
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*2+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1298074474248562016494665367848397)) (.leaf (-99754035183930072))) (.fork (.leaf (-99754035183930072)) (.leaf (1298074474248562698300913292322105))))
def gDataTree : Table Int := gDataPart0
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*2+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (1298074474248562698300913292322105)) (.leaf (99754035183930072))) (.fork (.leaf (99754035183930072)) (.leaf (1298074474248562016494665367848397))))
def invDataTree : Table Int := invDataPart0
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*2+j)
def denom : Int := 1684997340695681578732454032341469324267603661137058775192345990501
theorem gram_ok : (ints 4 2 u)ᵀ*ints 4 2 u=ints 2 2 g :=
  checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 2 2 inv)ᵀ=ints 2 2 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 2 2 inv*ints 2 2 g=ints 2 2 (diagonalScaled denom) :=
  checked_mul (depth:=1) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 4 2 u)=realMat (ints 4 2 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 36028797018963968
theorem archived_span : P.val*basis 4 2 u originalScale=basis 4 2 u originalScale := by
  have eq : basis 4 2 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 4 2 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-553125553413164288457891939654128)) (.leaf (-5546848416938205833695094766558618))) (.fork (.leaf (-3589636217469039882280940659402216)) (.leaf (-1390026635667687991664167170158260))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-1640555870774859732724721776856278)) (.leaf (625063117999249928462608145002008))) (.fork (.leaf (-1253582028097782887359122800611208)) (.leaf (1395805236540032520880554471284184))))
def taskUDataTree : Table Int := (.fork taskUDataPart0 taskUDataPart1)
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*2+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (244069895994990551107003955221216511339932811832400)) (.leaf (-114271652653629987553645114167894414))) (.fork (.leaf (-114271652653629987553645114167894414)) (.leaf (92572759750691006263491268567055813714125616809808))))
def taskSmallDataTree : Table Int := taskSmallDataPart0
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*2+j)
noncomputable def taskValue : ℝ := ((6827925599479928267403945073928439018427691749657781925277855544712586718763922565:ℝ)/3794276697838674126614319177520873237284953457622271190934980992024456281611829248)
theorem task_value : (matrix 4 3 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 task base)
  have v := trace_value (w:=3) (r:=2) (n:=4) task base denom u inv taskU taskSmall
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 2 inv taskSmall=(436987238366715409113852484731420097179372271978098043217782754861605550000891044160) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (-3744737969394872783207855854671440)) (.leaf (-2268582653515029825052321512584822))) (.fork (.leaf (407270003620254933324732956623060)) (.leaf (-633181581145587637953720708930148))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-5130730587606469502355692477380912)) (.leaf (-693800701873049854659839292615336))) (.fork (.leaf (-247723123566437407886193481608624)) (.leaf (-868277615588243442901563002785477))))
def cost0UDataTree : Table Int := (.fork cost0UDataPart0 cost0UDataPart1)
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*2+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (74846507579685059397227515466157746735019299386768)) (.leaf (46709376271231699664666978907586963926447120702366))) (.fork (.leaf (46709376271231699664666978907586963926447120702366)) (.leaf (99307740352886835135225957149254816728777561151280))))
def cost0SmallDataTree : Table Int := cost0SmallDataPart0
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*2+j)
noncomputable def cost0Value : ℝ := ((7064536994475845026854500806127521124279317629456556148327842775714662981087228297:ℝ)/7588553395677348253228638355041746474569906915244542381869961984048912563223658496)
theorem cost0_value : (matrix 4 3 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 cost0 base)
  have v := trace_value (w:=3) (r:=2) (n:=4) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 2 inv cost0Small=(226065183823227040859344025796080675976938164142609796746490968822869215394791305504) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-6827925599479928267403945073928439018427691749657781925277855544712586718763922565:ℝ)/3794276697838674126614319177520873237284953457622271190934980992024456281611829248),((29153764057093939897795054908379785969046229033558137090649335115416398411817899271:ℝ)/30354213582709393012914553420166985898279627660978169527479847936195650252894633984)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 4 3 task base*P.val).trace) ((matrix 4 3 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite6Saved

namespace SpectralMenus.PrimitiveSite6
open PrimitiveSite6Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((0:ℝ)/1)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 4 3 task base) (PackedBand.symmetric 4 3 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 4), J.card=2 ∧
    (∀ T : Finset (Fin 4), T.card=2 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-8104375519858039:ℝ)/4503599627370496)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-8104375519857893:ℝ)/4503599627370496) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite6Floor.value] : ((-8104375519858039:ℝ)/4503599627370496)≤PrimitiveSite6Floor.value).trans (PrimitiveSite6Floor.floor P)) PrimitiveSite6Trial.P
  rw [PrimitiveSite6Trial.branch0]; norm_num [PrimitiveSite6Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-8104380137403637:ℝ)/4503599627370496)≤(branch M 0 PrimitiveSite6Saved.P).eval price ∧
    (branch M 0 PrimitiveSite6Saved.P).eval price≤((-8104374144062659:ℝ)/4503599627370496) := by
  rw [PrimitiveSite6Saved.branch0]; norm_num [PrimitiveSite6Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 4) (Fin 2) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 4 2 PrimitiveSite6Saved.u PrimitiveSite6Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-8104380137403637:ℝ)/4503599627370496)≤x ∧ x≤((-8104374144062659:ℝ)/4503599627370496) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite6Saved.P _ PrimitiveSite6Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite6
