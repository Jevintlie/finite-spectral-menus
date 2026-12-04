import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite8Data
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

end SpectralMenus.PrimitiveSite8Data

namespace SpectralMenus.PrimitiveSite8Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite8Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-100887150629529775878784205397938)) (.leaf (4153045898084524059209582452941953))) (.fork (.leaf (2942023884074962039976698916546015)) (.leaf (1113147623773221892906931525102943))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-1011894234126392007280872055458298)) (.leaf (509186118321181641081537047396341))) (.fork (.leaf (-1313543049795874416103226431915716)) (.leaf (1480230064724089980315412655398412))))
def negFactorDataTree : Table Int := (.fork negFactorDataPart0 negFactorDataPart1)
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*2+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (29853816423867709491040937091490)) (.leaf (-1241610484890297732371122967450938))) (.fork (.leaf (1186143275444696248979182482730059)) (.leaf (1500084369594623053945760365760042))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (3814227620618260398954439258562629)) (.leaf (578175156462516146518062926520533))) (.fork (.leaf (-1195332779203925002033791732035525)) (.leaf (1347814205743569915712171581060690))))
def posFactorDataTree : Table Int := (.fork posFactorDataPart0 posFactorDataPart1)
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*2+j)
noncomputable def price : ℝ := ((8286623314361713:ℝ)/36028797018963968)
noncomputable def value : ℝ := ((-22134868701886425794468077045832175386107805945009470808264329393729:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
def test (i : Nat) := decide (rowError 4 3 2 2 (priced task cost0 36028797018963968 8286623314361713 5192296858534827628530496329220096)
  negFactor posFactor (-6050223631856564115668133147156505017999385133637879787565533702626) i≤(9915281057789386802396858604178333))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem row2d0 : testBlock test 2 0=true := by decide
theorem row3d0 : testBlock test 3 0=true := by decide
theorem row2d1 : testBlock test 2 1=true := Bool.and_eq_true_iff.mpr ⟨row2d0,row3d0⟩
theorem row0d2 : testBlock test 0 2=true := Bool.and_eq_true_iff.mpr ⟨row0d1,row2d1⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=4) (w:=3) (k:=2) (l:=2)
    task cost overhead (0:Fin 1) base 36028797018963968 8286623314361713 5192296858534827628530496329220096 5192296858534827628530496329220096 (-6050223631856564115668133147156505017999385133637879787565533702626) 9915281057789386802396858604178333 negFactor posFactor 32352247447867692924077165628340527291349619680387172664672218907012
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 2 row0d2 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((8286623314361713:Int):ℝ)/((36028797018963968:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite8Floor

namespace SpectralMenus.PrimitiveSite8Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite8Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (-714299092897746325)) (.leaf (29404308668186125986))) (.fork (.leaf (20830055944340873184)) (.leaf (7881284514043571717))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-16371808768471982920)) (.leaf (8238309376188893002))) (.fork (.leaf (-21252295837993091014)) (.leaf (23949186323734622067))))
def uDataTree : Table Int := (.fork uDataPart0 uDataPart1)
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*2+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853859445843932808103766)) (.leaf (-3199183406000170565))) (.fork (.leaf (-3199183406000170565)) (.leaf (1361129467683753853858993003128387199089))))
def gDataTree : Table Int := gDataPart0
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*2+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853858993003128387199089)) (.leaf (3199183406000170565))) (.fork (.leaf (3199183406000170565)) (.leaf (1361129467683753853859445843932808103766))))
def invDataTree : Table Int := invDataPart0
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*2+j)
def denom : Int := 1852673427797059126792709786639834071519147475129196931410733570766228920249949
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (435660277799454488675067454725917512)) (.leaf (5641696129195527194852511119595037810))) (.fork (.leaf (3650608899591942830821067714710563132)) (.leaf (1491098887304915344332650406412814804))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-1542098959420905420984221262373292496)) (.leaf (497000700521341123956463034547242312))) (.fork (.leaf (-1407537444032369613457961278740525308)) (.leaf (1405339181418223484322994697728117320))))
def taskUDataTree : Table Int := (.fork taskUDataPart0 taskUDataPart1)
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*2+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (253373144832565096759393224042694778665565681289493538016)) (.leaf (-2527723881151546482675355223945482468926416869424705400))) (.fork (.leaf (-2527723881151546482675355223945482468926416869424705400)) (.leaf (92911526864234401372337348729582473646410805100062551696))))
def taskSmallDataTree : Table Int := taskSmallDataPart0
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*2+j)
noncomputable def taskValue : ℝ := ((29458641928356760331432415364081691789622954552543509584619843285403228059555522360570158515785:ℝ)/16687398718132110018851385439341196225892871713022802280112782478798235628937775626411896209408)
theorem task_value : (matrix 4 3 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 task base)
  have v := trace_value (w:=3) (r:=2) (n:=4) task base denom u inv taskU taskSmall
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 2 inv taskSmall=(471338270853708165302918645825307068633967272840696153353917492566451648952888357769122536252560) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (2445385797309010691978304877219247840)) (.leaf (1838382184074497314541748976906337837))) (.fork (.leaf (-201935241737015694226695588643462892)) (.leaf (401205118040821564452122395106943458))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-2424142757690816072785227400833148248)) (.leaf (6852939274968708166053979318553947))) (.fork (.leaf (-563021997742549888480157804198194408)) (.leaf (-151674899274408161424380581543753766))))
def cost0UDataTree : Table Int := (.fork cost0UDataPart0 cost0UDataPart1)
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*2+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (51265309635071940403393835342636866983948827080241633540)) (.leaf (-10990103831093679881664358322895328234909094181814035952))) (.fork (.leaf (-10990103831093679881664358322895328234909094181814035952)) (.leaf (48077077926239850001468251167492785003069913825323598444))))
def cost0SmallDataTree : Table Int := cost0SmallDataPart0
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*2+j)
noncomputable def cost0Value : ℝ := ((33804462774940371860284431204989478653287956300923862562664516330248026940595247361039935919851:ℝ)/66749594872528440075405541757364784903571486852091209120451129915192942515751102505647584837632)
theorem cost0_value : (matrix 4 3 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 cost0 base)
  have v := trace_value (w:=3) (r:=2) (n:=4) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 2 inv cost0Small=(135217851099761487441137724819957914613151825203695450250658065320992107762380989444159743679404) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-29458641928356760331432415364081691789622954552543509584619843285403228059555522360570158515785:ℝ)/16687398718132110018851385439341196225892871713022802280112782478798235628937775626411896209408),((35773942573334678352415841640356374646966285091358006213365465348414139111681850903962025912385:ℝ)/66749594872528440075405541757364784903571486852091209120451129915192942515751102505647584837632)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 4 3 task base*P.val).trace) ((matrix 4 3 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite8Trial

namespace SpectralMenus.PrimitiveSite8Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite8Data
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-212724766291739106060164472462356)) (.leaf (-2754734713557197807515191465346604))) (.fork (.leaf (-1782524055006265670368917850041220)) (.leaf (-728075701374416284636423020350336))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-752978082827539733059785485967292)) (.leaf (242676147569047212912925984367554))) (.fork (.leaf (-687274211321345385693791664770008)) (.leaf (686200840796943754809059424631172))))
def taskUDataTree : Table Int := (.fork taskUDataPart0 taskUDataPart1)
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*2+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (60408877255248221119011643560035283538206731244448)) (.leaf (602656456636526900539586214047980935462023427420))) (.fork (.leaf (602656456636526900539586214047980935462023427420)) (.leaf (22151838647494478299367826967191904372810814657448))))
def taskSmallDataTree : Table Int := taskSmallDataPart0
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*2+j)
noncomputable def taskValue : ℝ := ((3349061184032427169964862888443066233618324796826482045360378921508534988308232313:ℝ)/1897138348919338077937071093468705619417517187303238960585727001555217263016017920)
theorem task_value : (matrix 4 3 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 task base)
  have v := trace_value (w:=3) (r:=2) (n:=4) task base denom u inv taskU taskSmall
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 2 inv taskSmall=(26792489472259417359718903107544529868946598374611856362883031372068279906465858504) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (-1194036153245893789106705933979912)) (.leaf (-897647640582381622968230311371895))) (.fork (.leaf (98601202114522096494458595238576)) (.leaf (-195900956133463186518354522734720))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-1183663574270065058858940971139456)) (.leaf (3346162089971482123220471691794))) (.fork (.leaf (-274913112326537779084886088105572)) (.leaf (-74060016817333187112813800937054))))
def cost0UDataTree : Table Int := (.fork cost0UDataPart0 cost0UDataPart1)
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*2+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (12222604724916081084701871439165895556563227305840)) (.leaf (2620245463637007783808658696795128975896336014506))) (.fork (.leaf (2620245463637007783808658696795128975896336014506)) (.leaf (11462470899023036711115294365787959422559617288008))))
def cost0SmallDataTree : Table Int := cost0SmallDataPart0
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*2+j)
noncomputable def cost0Value : ℝ := ((192156200550513866888403266293485276811941183785137440981020232385194822095630607:ℝ)/379427669783867615587414218693741123883503437460647792117145400311043452603203584)
theorem cost0_value : (matrix 4 3 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 cost0 base)
  have v := trace_value (w:=3) (r:=2) (n:=4) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 2 inv cost0Small=(7686248022020554675536130651739411072477647351405497639240809295407792883825224280) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-3349061184032427169964862888443066233618324796826482045360378921508534988308232313:ℝ)/1897138348919338077937071093468705619417517187303238960585727001555217263016017920),((101675700770197935127773924403019425571809693795286023392033856884123572556368445:ℝ)/189713834891933807793707109346870561941751718730323896058572700155521726301601792)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 4 3 task base*P.val).trace) ((matrix 4 3 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite8Saved

namespace SpectralMenus.PrimitiveSite8
open PrimitiveSite8Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((8286623314361713:ℝ)/36028797018963968)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 4 3 task base) (PackedBand.symmetric 4 3 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 4), J.card=2 ∧
    (∀ T : Finset (Fin 4), T.card=2 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-3697580995557921:ℝ)/2251799813685248)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-3697580995557865:ℝ)/2251799813685248) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite8Floor.value] : ((-3697580995557921:ℝ)/2251799813685248)≤PrimitiveSite8Floor.value).trans (PrimitiveSite8Floor.floor P)) PrimitiveSite8Trial.P
  rw [PrimitiveSite8Trial.branch0]; norm_num [PrimitiveSite8Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-7395166480256931:ℝ)/4503599627370496)≤(branch M 0 PrimitiveSite8Saved.P).eval price ∧
    (branch M 0 PrimitiveSite8Saved.P).eval price≤((-3697580236132315:ℝ)/2251799813685248) := by
  rw [PrimitiveSite8Saved.branch0]; norm_num [PrimitiveSite8Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 4) (Fin 2) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 4 2 PrimitiveSite8Saved.u PrimitiveSite8Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-7395166480256931:ℝ)/4503599627370496)≤x ∧ x≤((-3697580236132315:ℝ)/2251799813685248) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite8Saved.P _ PrimitiveSite8Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite8
