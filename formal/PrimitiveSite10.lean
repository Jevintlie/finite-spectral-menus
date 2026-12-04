import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite10Data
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

end SpectralMenus.PrimitiveSite10Data

namespace SpectralMenus.PrimitiveSite10Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite10Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-927940881788783314980939539075822)) (.leaf (4478094249649178489718897867701203))) (.fork (.leaf (3998775151696007016288751991482440)) (.leaf (1570323126773436050702043669702190))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-1279714632208137442367884490003165)) (.leaf (638969043995130289642913427661490))) (.fork (.leaf (-2260005211265205664238431733045923)) (.leaf (3176664388744529595139016300086570))))
def negFactorDataTree : Table Int := (.fork negFactorDataPart0 negFactorDataPart1)
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*2+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (575593322520131930425104296551823)) (.leaf (-2626252484655776894915763099262139))) (.fork (.leaf (2169887118899691555875752188619237)) (.leaf (2303877444196629035622892329259486))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (10236995505943814211345219650514435)) (.leaf (2851141602310375531565007611274920))) (.fork (.leaf (-1728654078034139533524268172980233)) (.leaf (2320633717609596645399419932419091))))
def posFactorDataTree : Table Int := (.fork posFactorDataPart0 posFactorDataPart1)
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*2+j)
noncomputable def price : ℝ := ((8601875288277647:ℝ)/4503599627370496)
noncomputable def value : ℝ := ((-26810513277373388800152967112891249794470138883537317513795343077479:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
def test (i : Nat) := decide (rowError 4 3 2 2 (priced task cost0 4503599627370496 8601875288277647 41538374868278621028243970633760768)
  negFactor posFactor (14142718299568443779447297769622922473886465313006997560824885773032) i≤(13773524402909041485014750027432870))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem row2d0 : testBlock test 2 0=true := by decide
theorem row3d0 : testBlock test 3 0=true := by decide
theorem row2d1 : testBlock test 2 1=true := Bool.and_eq_true_iff.mpr ⟨row2d0,row3d0⟩
theorem row0d2 : testBlock test 0 2=true := Bool.and_eq_true_iff.mpr ⟨row0d1,row2d1⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=4) (w:=3) (k:=2) (l:=2)
    task cost overhead (0:Fin 1) base 4503599627370496 8601875288277647 41538374868278621028243970633760768 5192296858534827628530496329220096 (14142718299568443779447297769622922473886465313006997560824885773032) 13773524402909041485014750027432870 negFactor posFactor 56615290997872110455419072536900156130662145214379945555742132096747
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 2 row0d2 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((8601875288277647:Int):ℝ)/((4503599627370496:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite10Floor

namespace SpectralMenus.PrimitiveSite10Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite10Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (-5456126769131740768)) (.leaf (26330394952646582426))) (.fork (.leaf (23512084203952085200)) (.leaf (9233219719406015642))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-11369310722338072897)) (.leaf (5676763725519702857))) (.fork (.leaf (-20078461896338108562)) (.leaf (28222295492475531978))))
def uDataTree : Table Int := (.fork uDataPart0 uDataPart1)
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*2+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853834952084077172987464)) (.leaf (963777743634673454))) (.fork (.leaf (963777743634673454)) (.leaf (1361129467683753853823556353779058235386))))
def gDataTree : Table Int := gDataPart0
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*2+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (680564733841876926911778176889529117693)) (.leaf (-481888871817336727))) (.fork (.leaf (-481888871817336727)) (.leaf (680564733841876926917476042038586493732))))
def invDataTree : Table Int := invDataPart0
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*2+j)
def denom : Int := 926336713898529563355568370330305885645708522353936134433322287785066263455494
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (264406543067772433879938380611198756)) (.leaf (5408201830760835005984662648145058032))) (.fork (.leaf (3583957028174861084609521035342350888)) (.leaf (1558444062612374605613017971761273904))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-1409019456325436388258304224744845466)) (.leaf (384106185505468279266027615416280466))) (.fork (.leaf (-1324821250675308908104118130943492704)) (.leaf (1415036238639326531527807241942294132))))
def taskUDataTree : Table Int := (.fork taskUDataPart0 taskUDataPart1)
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*2+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (239613210450290449143865696858876842881304631437267324992)) (.leaf (-282511956786051042192491890134240366719406409494719652))) (.fork (.leaf (-282511956786051042192491890134240366719406409494719652)) (.leaf (84736003933992314092283358316092779962375984936856111108))))
def taskSmallDataTree : Table Int := taskSmallDataPart0
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*2+j)
noncomputable def taskValue : ℝ := ((27592579594907659751360571885083120540675756456945650216123636634619185100152086751464885297065:ℝ)/16687398718132110018116640760390192449295258259328401446855104134810477018414649679383778820096)
theorem task_value : (matrix 4 3 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 task base)
  have v := trace_value (w:=3) (r:=2) (n:=4) task base denom u inv taskU taskSmall
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 2 inv taskSmall=(220740636759261278010884575080664964325406051655565201728989093076953480801216694011719082376520) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (523663733270612058371273632966715936)) (.leaf (972456160737765020292418560503034378))) (.fork (.leaf (216341598252410359413142586104862704)) (.leaf (164025862414956843940534982566925802))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-639001172583162119797107461941461688)) (.leaf (151818553491480788684506234571313514))) (.fork (.leaf (-519307795060537265331524213555987604)) (.leaf (495838163424437524656054941141608817))))
def cost0UDataTree : Table Int := (.fork cost0UDataPart0 cost0UDataPart1)
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*2+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (29349107775509074724480164646833056166386552710617937864)) (.leaf (-147912019259712593694588267026046629721318545696343938))) (.fork (.leaf (-147912019259712593694588267026046629721318545696343938)) (.leaf (32547433880562863521036502208624648421388218228873695108))))
def cost0SmallDataTree : Table Int := cost0SmallDataPart0
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*2+j)
noncomputable def cost0Value : ℝ := ((10531150849474311689229710195245870335257129852449955742474861002024130040806875531515960128165:ℝ)/33374797436264220036233281520780384898590516518656802893710208269620954036829299358767557640192)
theorem cost0_value : (matrix 4 3 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 cost0 base)
  have v := trace_value (w:=3) (r:=2) (n:=4) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 2 inv cost0Small=(42124603397897246756918840780983481341028519409799822969899444008096520163227502126063840512660) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-27592579594907659751360571885083120540675756456945650216123636634619185100152086751464885297065:ℝ)/16687398718132110018116640760390192449295258259328401446855104134810477018414649679383778820096),((11515890748671464935252057402893896575484263547023694377581901633300883071771766190269698946169:ℝ)/33374797436264220036233281520780384898590516518656802893710208269620954036829299358767557640192)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 4 3 task base*P.val).trace) ((matrix 4 3 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite10Trial

namespace SpectralMenus.PrimitiveSite10Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite10Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (5328249330805091)) (.leaf (-25713278892271552))) (.fork (.leaf (-22961022026523952)) (.leaf (-9016817033914036))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (-11102843612567526)) (.leaf (5543715130074326))) (.fork (.leaf (-19607874906429996)) (.leaf (27560838197954180))))
def uDataTree : Table Int := (.fork uDataPart0 uDataPart1)
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*2+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1298074474248563037685154607514585)) (.leaf (430661340600944894))) (.fork (.leaf (430661340600944894)) (.leaf (1298074474248563849017203222147368))))
def gDataTree : Table Int := gDataPart0
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*2+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (185439210606937692716743317449624)) (.leaf (-61523048657277842))) (.fork (.leaf (-61523048657277842)) (.leaf (185439210606937576812164943930655))))
def invDataTree : Table Int := invDataPart0
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*2+j)
def denom : Int := 240713905813669199718457788524066561950895098103664801072493527292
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
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-258209540535573858594152961536192)) (.leaf (-5281447628497087697299582200391222))) (.fork (.leaf (-3499958385322817489740737732126608)) (.leaf (-1521918182086699283068523457893916))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (-1375995700417365513246087447786620)) (.leaf (375103734293057052383518070972396))) (.fork (.leaf (-1293770881989680960410749710629728)) (.leaf (1381871464983350950522523043275576))))
def taskUDataTree : Table Int := (.fork taskUDataPart0 taskUDataPart1)
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*2+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (228513010380682900290465455652933177071780926682864)) (.leaf (269424451149352012185676716418238540638847099308))) (.fork (.leaf (269424451149352012185676716418238540638847099308)) (.leaf (80810566788858435873326444202923045209445233235984))))
def taskSmallDataTree : Table Int := taskSmallDataPart0
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*2+j)
noncomputable def taskValue : ℝ := ((896261249569279847988478431665988898406093858545098286110316773704530235541357281:ℝ)/542039528262668639300888092615560392871118060536176017855063221805160040985788416)
theorem task_value : (matrix 4 3 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 task base)
  have v := trace_value (w:=3) (r:=2) (n:=4) task base denom u inv taskU taskSmall
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 2 inv taskSmall=(57360719972433910271262619626623289497990006946886290311060273517089935074646865984) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (-511390415661117538723995134582400)) (.leaf (-949664314436894425079958235376068))) (.fork (.leaf (-211271113170479713425538584337572)) (.leaf (-160181522282756697739427401117376))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (-624024645003199378017991475648336)) (.leaf (148260320970058676483614979842052))) (.fork (.leaf (-507136569327459965760306679564344)) (.leaf (484217004890872371294487025226054))))
def cost0UDataTree : Table Int := (.fork cost0UDataPart0 cost0UDataPart1)
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*2+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (27989495892840305303973334069459178725176260433216)) (.leaf (141059922067748746269498705886598565136210290264))) (.fork (.leaf (141059922067748746269498705886598565136210290264)) (.leaf (31039657964754099807663431716858827229329377762032))))
def cost0SmallDataTree : Table Int := cost0SmallDataPart0
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*2+j)
noncomputable def cost0Value : ℝ := ((684144980884235863417283622880027404705069364223257038714489398435498875872821323:ℝ)/2168158113050674557203552370462241571484472242144704071420252887220640163943153664)
theorem cost0_value : (matrix 4 3 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 4 3 cost0 base)
  have v := trace_value (w:=3) (r:=2) (n:=4) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=2) (by decide) (by decide)) (checked_mul (depth:=1) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 2 inv cost0Small=(10946319694147773814676537966080438475281109827572112619431830374967982013965141168) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-896261249569279847988478431665988898406093858545098286110316773704530235541357281:ℝ)/542039528262668639300888092615560392871118060536176017855063221805160040985788416),((748117557969275955481582854016828379680070612450378357413956276764542186050530941:ℝ)/2168158113050674557203552370462241571484472242144704071420252887220640163943153664)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 4 3 task base*P.val).trace) ((matrix 4 3 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite10Saved

namespace SpectralMenus.PrimitiveSite10
open PrimitiveSite10Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((8601875288277647:ℝ)/4503599627370496)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 4 3 task base) (PackedBand.symmetric 4 3 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 4), J.card=2 ∧
    (∀ T : Finset (Fin 4), T.card=2 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-4478637109201693:ℝ)/4503599627370496)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-4478637109201037:ℝ)/4503599627370496) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite10Floor.value] : ((-4478637109201693:ℝ)/4503599627370496)≤PrimitiveSite10Floor.value).trans (PrimitiveSite10Floor.floor P)) PrimitiveSite10Trial.P
  rw [PrimitiveSite10Trial.branch0]; norm_num [PrimitiveSite10Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-4478651129086071:ℝ)/4503599627370496)≤(branch M 0 PrimitiveSite10Saved.P).eval price ∧
    (branch M 0 PrimitiveSite10Saved.P).eval price≤((-4478624982292635:ℝ)/4503599627370496) := by
  rw [PrimitiveSite10Saved.branch0]; norm_num [PrimitiveSite10Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 4) (Fin 2) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 4 2 PrimitiveSite10Saved.u PrimitiveSite10Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-4478651129086071:ℝ)/4503599627370496)≤x ∧ x≤((-4478624982292635:ℝ)/4503599627370496) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite10Saved.P _ PrimitiveSite10Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite10
