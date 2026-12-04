import SiteDiagnostic


namespace SpectralMenus.PrimitiveSite16Data
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame
open scoped Matrix
def base : Int := 144115188075855872
def taskDataPart0 : Table Int := (.fork (.fork (.leaf (61628189334402048)) (.leaf (180202519030246016))) (.fork (.leaf (196708135084967456)) (.leaf (277566349953784800))))
def taskDataPart1 : Table Int := (.fork (.fork (.leaf (90011964482362640)) (.leaf (72507152467356288))) (.fork (.leaf (76493675947784400)) (.leaf (109263957668525584))))
def taskDataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (55178904323376680))) (.fork (.leaf (0)) (.leaf (13137905709983734))))
def taskDataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (48812287985782232))) (.fork (.leaf (0)) (.leaf (20274679263158532))))
def taskDataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-14401575585759462))) (.fork (.leaf (-16058342589517204)) (.leaf (23700153672543984))))
def taskDataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-24497701029974940))) (.fork (.leaf (-17078869928453818)) (.leaf (26911800282243084))))
def taskDataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (17059461291763292))))
def taskDataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (15578645423202348))))
def taskDataPart8 : Table Int := (.fork (.fork (.fork taskDataPart0 taskDataPart1) (.fork taskDataPart2 taskDataPart3)) (.fork (.fork taskDataPart4 taskDataPart5) (.fork taskDataPart6 taskDataPart7)))
def taskDataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-66541181856808112))) (.fork (.leaf (-81305000084897776)) (.leaf (52873568830883600))))
def taskDataPart10 : Table Int := (.fork (.fork (.leaf (6741823882520182)) (.leaf (58304637717365472))) (.fork (.leaf (51857905797034080)) (.leaf (100200693655011024))))
def taskDataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (60353469630122736))))
def taskDataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (2104496456616915))) (.fork (.leaf (0)) (.leaf (31202083548143256))))
def taskDataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (42931829246022968))) (.fork (.leaf (0)) (.leaf (59865895249163088))))
def taskDataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-40804058611965016))) (.fork (.leaf (-20444351819160900)) (.leaf (24077755604367636))))
def taskDataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (11211164465008932))))
def taskDataPart16 : Table Int := (.fork (.fork (.fork taskDataPart9 taskDataPart10) (.fork taskDataPart11 taskDataPart12)) (.fork (.fork taskDataPart13 taskDataPart14) (.fork (.leaf (0)) taskDataPart15)))
def taskDataTree : Table Int := (.fork taskDataPart8 taskDataPart16)
def taskData := taskDataTree.get

def task (i j : Nat) : Int := taskData (i*8+j)
def cost0DataPart0 : Table Int := (.fork (.fork (.leaf (172567082726349568)) (.leaf (97743580181635856))) (.fork (.leaf (181248099267041376)) (.leaf (193342988915907744))))
def cost0DataPart1 : Table Int := (.fork (.fork (.leaf (158074959682141760)) (.leaf (51003965774708960))) (.fork (.leaf (111308104637613392)) (.leaf (186235238859048448))))
def cost0DataPart2 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (32917965563570664))) (.fork (.leaf (0)) (.leaf (-47870339333429320))))
def cost0DataPart3 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-36518016811433320))) (.fork (.leaf (0)) (.leaf (-32470299202456424))))
def cost0DataPart4 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-2284934713567116))) (.fork (.leaf (80815207197026384)) (.leaf (75523991654128256))))
def cost0DataPart5 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-28590986415818848))) (.fork (.leaf (42311431809980296)) (.leaf (18821827539015156))))
def cost0DataPart6 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (56180484735456656))))
def cost0DataPart7 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-26105222747118992))))
def cost0DataPart8 : Table Int := (.fork (.fork (.fork cost0DataPart0 cost0DataPart1) (.fork cost0DataPart2 cost0DataPart3)) (.fork (.fork cost0DataPart4 cost0DataPart5) (.fork cost0DataPart6 cost0DataPart7)))
def cost0DataPart9 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (63431025850673504))) (.fork (.leaf (-4565682991398955)) (.leaf (-26216292199558692))))
def cost0DataPart10 : Table Int := (.fork (.fork (.leaf (28748459930321736)) (.leaf (5183433397447801))) (.fork (.leaf (-12270097574470916)) (.leaf (-70886108010326712))))
def cost0DataPart11 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (106678836134552848))))
def cost0DataPart12 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-32940762181640588))) (.fork (.leaf (0)) (.leaf (-29346467728639908))))
def cost0DataPart13 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (30341095480066708))) (.fork (.leaf (0)) (.leaf (62320135235392984))))
def cost0DataPart14 : Table Int := (.fork (.fork (.leaf (0)) (.leaf (-9159560657240600))) (.fork (.leaf (22073367264227312)) (.leaf (-42055114714027552))))
def cost0DataPart15 : Table Int := (.fork (.leaf (0)) (.fork (.leaf (0)) (.leaf (-101013815705922864))))
def cost0DataPart16 : Table Int := (.fork (.fork (.fork cost0DataPart9 cost0DataPart10) (.fork cost0DataPart11 cost0DataPart12)) (.fork (.fork cost0DataPart13 cost0DataPart14) (.fork (.leaf (0)) cost0DataPart15)))
def cost0DataTree : Table Int := (.fork cost0DataPart8 cost0DataPart16)
def cost0Data := cost0DataTree.get

def cost0 (i j : Nat) : Int := cost0Data (i*8+j)
def cost : Fin 1 → Entries := ![cost0]
noncomputable def overhead : Fin 1 → ℝ := ![((3168226781113169:ℝ)/18014398509481984)]
theorem overhead0_eq : overhead (0:Fin 1)=((3168226781113169:ℝ)/18014398509481984) := rfl
noncomputable def M := MultiCertificate.data 8 7 task cost base overhead
abbrev Preset := ArchiveModel.Preset 8 3
noncomputable abbrev L := @effective 8 3 (Fin 1) M

end SpectralMenus.PrimitiveSite16Data

namespace SpectralMenus.PrimitiveSite16Floor
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual PrimitiveSite16Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-1257027961362381508258877076559481)) (.leaf (2592222949541102508131572552199535))) (.fork (.leaf (-1041883684981659350927703912159465)) (.leaf (-238505905114122577191383366073691))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (335180543059473195785328801928489)) (.leaf (-212425998425843446213589663615194))) (.fork (.leaf (-3403168220408921447530409030658139)) (.leaf (-238505905114122577191383366073691))))
def negFactorDataPart2 : Table Int := (.fork (.fork (.leaf (625813473281046374416739562058332)) (.leaf (3627272537174801830307090404109614))) (.fork (.leaf (-1256060864476594078395037564645494)) (.leaf (-238505905114122577191383366073691))))
def negFactorDataPart3 : Table Int := (.fork (.fork (.leaf (2816901310606240722515037251167033)) (.leaf (2599461134841752700302392900594370))) (.fork (.leaf (-1527589507473895103568142555669667)) (.leaf (-238505905114122577191383366073691))))
def negFactorDataPart4 : Table Int := (.fork (.fork (.leaf (1112221429194617060525194779378203)) (.leaf (1845073328176028056394730410432297))) (.fork (.leaf (2671614557516472800469615646341733)) (.leaf (-238505905114122577191383366073691))))
def negFactorDataPart5 : Table Int := (.fork (.fork (.leaf (937962429587258261303712475644291)) (.leaf (1225466881442370486507853976058890))) (.fork (.leaf (2154637728670772534622322585674180)) (.leaf (-238505905114122577191383366073691))))
def negFactorDataPart6 : Table Int := (.fork (.fork (.leaf (-1875571997826845834581166520311148)) (.leaf (2587711234566520828469017731813831))) (.fork (.leaf (748054106845033746044762548306502)) (.leaf (-238505905114122577191383366073691))))
def negFactorDataPart7 : Table Int := (.fork (.fork (.leaf (376802031229087745988158091514775)) (.leaf (-238505905114122577191383366073691))) (.fork (.leaf (-354231779919332532348608404883860)) (.leaf (-238505905114122577191383366073691))))
def negFactorDataPart8 : Table Int := (.fork (.fork (.fork negFactorDataPart0 negFactorDataPart1) (.fork negFactorDataPart2 negFactorDataPart3)) (.fork (.fork negFactorDataPart4 negFactorDataPart5) (.fork negFactorDataPart6 negFactorDataPart7)))
def negFactorDataTree : Table Int := negFactorDataPart8
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*3+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (1848357925224927596294430569622113)) (.leaf (403930047930328255116237869066465))) (.fork (.leaf (3250445993906963718857529720334162)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (1323413016020461509630817654533454)) (.leaf (-6471159383012080838469035871840922))) (.fork (.leaf (2837592770128989475566356038937464)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart2 : Table Int := (.fork (.fork (.leaf (5432532072367109438906949743094632)) (.leaf (1381057168365718437329726941072605))) (.fork (.leaf (-533808739196945449764893682689015)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart3 : Table Int := (.fork (.fork (.leaf (-1431407311070692028239925247294068)) (.leaf (-6471159383012080838469035871840922))) (.fork (.leaf (-1284366728273853390995524945913458)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart4 : Table Int := (.fork (.fork (.leaf (514662050419113644125829764558239)) (.leaf (4835962486803319483677418395823289))) (.fork (.leaf (3163342713119038436845454880115927)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart5 : Table Int := (.fork (.fork (.leaf (-1206933271793148148073875172056496)) (.leaf (-6471159383012080838469035871840922))) (.fork (.leaf (521166871622612883626141552450523)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart6 : Table Int := (.fork (.fork (.leaf (-95950267134711200446399081340554)) (.leaf (877265073414204568528055424556675))) (.fork (.leaf (1199991732779866400119868656467787)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart7 : Table Int := (.fork (.fork (.leaf (1675039315466110699356430207092671)) (.leaf (-6471159383012080838469035871840922))) (.fork (.leaf (97926103255646866695404278220937)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart8 : Table Int := (.fork (.fork (.fork posFactorDataPart0 posFactorDataPart1) (.fork posFactorDataPart2 posFactorDataPart3)) (.fork (.fork posFactorDataPart4 posFactorDataPart5) (.fork posFactorDataPart6 posFactorDataPart7)))
def posFactorDataPart9 : Table Int := (.fork (.fork (.leaf (588472447185179786866332440510022)) (.leaf (2508279113681930875831953160402331))) (.fork (.leaf (682235335740219785566615657552080)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart10 : Table Int := (.fork (.fork (.leaf (3968258367943612546576556306331034)) (.leaf (-6471159383012080838469035871840922))) (.fork (.leaf (-1309421675983754959294815765879329)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart11 : Table Int := (.fork (.fork (.leaf (-659432777524728158665074924221157)) (.leaf (-2383961641760531668722567515154914))) (.fork (.leaf (1624017452374930971397148076390011)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart12 : Table Int := (.fork (.fork (.leaf (-5144974176563685849192309039490029)) (.leaf (-6471159383012080838469035871840922))) (.fork (.leaf (-2183741970970169834913710682620410)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart13 : Table Int := (.fork (.fork (.leaf (-4127274768706688888811755802244698)) (.leaf (1190706451534003441920611557658634))) (.fork (.leaf (3303347350338536532100266238983118)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart14 : Table Int := (.fork (.fork (.leaf (1256185861208692890374666683283766)) (.leaf (-6471159383012080838469035871840922))) (.fork (.leaf (1933871701715246066384735173209835)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart15 : Table Int := (.fork (.fork (.leaf (-4842001313783337590822137982525159)) (.leaf (-6471159383012080838469035871840922))) (.fork (.leaf (2142863829857747897760999965017690)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart16 : Table Int := (.fork (.fork (.leaf (146570605336356149620643633010599)) (.leaf (-6471159383012080838469035871840922))) (.fork (.leaf (-2107298814510393588280381685648554)) (.leaf (-6471159383012080838469035871840922))))
def posFactorDataPart17 : Table Int := (.fork (.fork (.fork posFactorDataPart9 posFactorDataPart10) (.fork posFactorDataPart11 posFactorDataPart12)) (.fork (.fork posFactorDataPart13 posFactorDataPart14) (.fork posFactorDataPart15 posFactorDataPart16)))
def posFactorDataTree : Table Int := (.fork posFactorDataPart8 posFactorDataPart17)
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*5+j)
noncomputable def price : ℝ := ((8601875288277647:ℝ)/4503599627370496)
noncomputable def value : ℝ := ((-32912883158623300703922320082442647125626978290734151215722439872515:ℝ)/13479973333575319897333507543509815336818572211270286240551805124608)
def test (i : Nat) := decide (rowError 8 7 3 5 (priced task cost0 4503599627370496 8601875288277647 41538374868278621028243970633760768)
  negFactor posFactor (2765056595035538121006448824258723600420204170993304864496596846645) i≤(28989285361799888454182677897680757))
theorem row0d0 : testBlock test 0 0=true := by decide
theorem row1d0 : testBlock test 1 0=true := by decide
theorem row0d1 : testBlock test 0 1=true := Bool.and_eq_true_iff.mpr ⟨row0d0,row1d0⟩
theorem row2d0 : testBlock test 2 0=true := by decide
theorem row3d0 : testBlock test 3 0=true := by decide
theorem row2d1 : testBlock test 2 1=true := Bool.and_eq_true_iff.mpr ⟨row2d0,row3d0⟩
theorem row0d2 : testBlock test 0 2=true := Bool.and_eq_true_iff.mpr ⟨row0d1,row2d1⟩
theorem row4d0 : testBlock test 4 0=true := by decide
theorem row5d0 : testBlock test 5 0=true := by decide
theorem row4d1 : testBlock test 4 1=true := Bool.and_eq_true_iff.mpr ⟨row4d0,row5d0⟩
theorem row6d0 : testBlock test 6 0=true := by decide
theorem row7d0 : testBlock test 7 0=true := by decide
theorem row6d1 : testBlock test 6 1=true := Bool.and_eq_true_iff.mpr ⟨row6d0,row7d0⟩
theorem row4d2 : testBlock test 4 2=true := Bool.and_eq_true_iff.mpr ⟨row4d1,row6d1⟩
theorem row0d3 : testBlock test 0 3=true := Bool.and_eq_true_iff.mpr ⟨row0d2,row4d2⟩
theorem floor (P : Preset) : value≤(branch M (0:Fin 1) P).eval price := by
  have e := MultiCertificate.site_floor (n:=8) (w:=7) (k:=3) (l:=5)
    task cost overhead (0:Fin 1) base 4503599627370496 8601875288277647 41538374868278621028243970633760768 5192296858534827628530496329220096 (2765056595035538121006448824258723600420204170993304864496596846645) 28989285361799888454182677897680757 negFactor posFactor 83177196279804324958960401414025302513202554032501087385162459542086
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 3 row0d3 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((8601875288277647:Int):ℝ)/((4503599627370496:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead0_eq,value] : value≤_).trans e

end SpectralMenus.PrimitiveSite16Floor

namespace SpectralMenus.PrimitiveSite16Trial
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite16Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (-6798278243290676365)) (.leaf (18110898526137131751))) (.fork (.leaf (-12989941861057903124)) (.leaf (-2973631208176547472))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (2341781907439826644)) (.leaf (-2648473537981793754))) (.fork (.leaf (-18405067494273950911)) (.leaf (-2973631208176547472))))
def uDataPart2 : Table Int := (.fork (.fork (.leaf (7802483857812408772)) (.leaf (19617071958554756637))) (.fork (.leaf (-8775630531013852077)) (.leaf (-2973631208176547472))))
def uDataPart3 : Table Int := (.fork (.fork (.leaf (15234409640845474983)) (.leaf (18161469037256424055))) (.fork (.leaf (-19045599020007001283)) (.leaf (-2973631208176547472))))
def uDataPart4 : Table Int := (.fork (.fork (.leaf (7770677844783709261)) (.leaf (23003906873555774817))) (.fork (.leaf (14448667554807839649)) (.leaf (-2973631208176547472))))
def uDataPart5 : Table Int := (.fork (.fork (.leaf (11694277973466474469)) (.leaf (6627589118187663173))) (.fork (.leaf (15053653186525115508)) (.leaf (-2973631208176547472))))
def uDataPart6 : Table Int := (.fork (.fork (.leaf (-10143497756988762601)) (.leaf (18079376850079920936))) (.fork (.leaf (9326549111874844390)) (.leaf (-2973631208176547472))))
def uDataPart7 : Table Int := (.fork (.fork (.leaf (2632575779502471102)) (.leaf (-2973631208176547472))) (.fork (.leaf (-1915761841842985695)) (.leaf (-2973631208176547472))))
def uDataPart8 : Table Int := (.fork (.fork (.fork uDataPart0 uDataPart1) (.fork uDataPart2 uDataPart3)) (.fork (.fork uDataPart4 uDataPart5) (.fork uDataPart6 uDataPart7)))
def uDataTree : Table Int := uDataPart8
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*3+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (1361129467683753853896654269264089532560)) (.leaf (1361129467683753853842391594511972844299))) (.fork (.leaf (1361129467683753853835000546608799960376)) (.leaf (1361129467683753853842391594511972844299))))
def gDataPart1 : Table Int := (.fork (.fork (.leaf (-6583919721333453387)) (.leaf (1361129467683753853842391594511972844299))) (.fork (.leaf (-6583919721333453387)) (.leaf (1361129467683753853842391594511972844299))))
def gDataPart2 : Table Int := (.fork (.fork (.leaf (-9346935585059068002)) (.leaf (1361129467683753853842391594511972844299))) (.fork (.leaf (4141987433256013949)) (.leaf (1361129467683753853842391594511972844299))))
def gDataTree : Table Int := (.fork (.fork gDataPart0 gDataPart1) (.fork gDataPart2 gDataPart2))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*3+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (1852673427797059126736839905632975219442006287575406309919194586971843134921823)) (.leaf (1852673427797059126810698431233420477437591133900003900385589059070875501570556))) (.fork (.leaf (1852673427797059126820758604331491310028730255111126549028408113924121269103671)) (.leaf (1852673427797059126810698431233420477437591133900003900385589059070875501570556))))
def invDataPart1 : Table Int := (.fork (.fork (.leaf (8961567145571172420679951456566273494559964669625391433614)) (.leaf (1852673427797059126810698431233420477437591133900003900385589059070875501570556))) (.fork (.leaf (8961567145571172420679951456566273494559964669625391433614)) (.leaf (1852673427797059126810698431233420477437591133900003900385589059070875501570556))))
def invDataPart2 : Table Int := (.fork (.fork (.leaf (12722389457365785620952471371507790180102201038387585725335)) (.leaf (1852673427797059126810698431233420477437591133900003900385589059070875501570556))) (.fork (.leaf (-5637781150180556211165706297785204661315216563337919456666)) (.leaf (1852673427797059126810698431233420477437591133900003900385589059070875501570556))))
def invDataTree : Table Int := (.fork (.fork invDataPart0 invDataPart1) (.fork invDataPart2 invDataPart2))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*3+j)
def denom : Int := 2521728396569246669610964368580039451751089144449722236029778906878350723462823743729757807661245579368303440579875592
theorem gram_ok : (ints 8 3 u)ᵀ*ints 8 3 u=ints 3 3 g :=
  checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 3 3 inv)ᵀ=ints 3 3 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 3 3 inv*ints 3 3 g=ints 3 3 (diagonalScaled denom) :=
  checked_mul_padded (depth:=2) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 8 3 u)=realMat (ints 8 3 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 1
theorem archived_span : P.val*basis 8 3 u originalScale=basis 8 3 u originalScale := by
  have eq : basis 8 3 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 8 3 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (-1638027767120655374452473580510896699)) (.leaf (3873770573530370542266663195511397255))) (.fork (.leaf (-3939615179085613629733408026005174370)) (.leaf (-376352850699168055087705444026020652))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (3103412680579210779185331453924314508)) (.leaf (958405989966802851753757782249815112))) (.fork (.leaf (-4795263610185060271373326013840112582)) (.leaf (-376352850699168055087705444026020652))))
def taskUDataPart2 : Table Int := (.fork (.fork (.leaf (-503407645620078260049268226071956247)) (.leaf (5908592401016602025184634758501078046))) (.fork (.leaf (-728429043046173086452690758344887540)) (.leaf (-376352850699168055087705444026020652))))
def taskUDataPart3 : Table Int := (.fork (.fork (.leaf (5487650777810637477015902948474219852)) (.leaf (4673634044146329128306621424319977268))) (.fork (.leaf (-1726132774430151602383377897546103472)) (.leaf (-376352850699168055087705444026020652))))
def taskUDataPart4 : Table Int := (.fork (.fork (.leaf (2012612017444063071087597602572108405)) (.leaf (1226249116098056790016341850519317244))) (.fork (.leaf (4787874667519487910570897765361915782)) (.leaf (-376352850699168055087705444026020652))))
def taskUDataPart5 : Table Int := (.fork (.fork (.leaf (2101129419205838750764591778109074268)) (.leaf (2729140369998883655832153976177805132))) (.fork (.leaf (5709769082973329533596108633808824976)) (.leaf (-376352850699168055087705444026020652))))
def taskUDataPart6 : Table Int := (.fork (.fork (.leaf (-2040738261496397558471028036065058812)) (.leaf (7935503966092772869562905393745788880))) (.fork (.leaf (165480243131384142985548000711200898)) (.leaf (-376352850699168055087705444026020652))))
def taskUDataPart7 : Table Int := (.fork (.fork (.leaf (-404013201072918135753928243050379244)) (.leaf (-376352850699168055087705444026020652))) (.fork (.leaf (-1481441437326777330629764792740656615)) (.leaf (-376352850699168055087705444026020652))))
def taskUDataPart8 : Table Int := (.fork (.fork (.fork taskUDataPart0 taskUDataPart1) (.fork taskUDataPart2 taskUDataPart3)) (.fork (.fork taskUDataPart4 taskUDataPart5) (.fork taskUDataPart6 taskUDataPart7)))
def taskUDataTree : Table Int := taskUDataPart8
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*3+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (409707664486930189620666053429761440761288747926587191946)) (.leaf (133026668030087997124425103130982887593687024169867639328))) (.fork (.leaf (412695080066381912359898620383946457197449157883964848282)) (.leaf (133026668030087997124425103130982887593687024169867639328))))
def taskSmallDataPart1 : Table Int := (.fork (.fork (.leaf (-29790042586674353696670157187555023315630107562108941861)) (.leaf (133026668030087997124425103130982887593687024169867639328))) (.fork (.leaf (-29790042586674353696670157187555023315630107562108941861)) (.leaf (133026668030087997124425103130982887593687024169867639328))))
def taskSmallDataPart2 : Table Int := (.fork (.fork (.leaf (12294883525411581466242998646470691022659197135593538118)) (.leaf (133026668030087997124425103130982887593687024169867639328))) (.fork (.leaf (-4098829162374352100608036293218742572558775203564356321)) (.leaf (133026668030087997124425103130982887593687024169867639328))))
def taskSmallDataTree : Table Int := (.fork (.fork taskSmallDataPart0 taskSmallDataPart1) (.fork taskSmallDataPart2 taskSmallDataPart2))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*3+j)
noncomputable def taskValue : ℝ := ((221262335603627314777210120008435286197270778301553214516039638809233311987132466581750804236754438546907104752758426885670479944335809:ℝ)/45427420268475430659785003918206160197011679458013958824397450141879588073780618361072652788561694729223004451167933325434743085334528)
theorem task_value : (matrix 8 7 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 task base)
  have v := trace_value (w:=7) (r:=3) (n:=8) task base denom u inv taskU taskSmall
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 3 inv taskSmall=(1770098684829018518217680960067482289578166226412425716128317110473866495897059732654006433894035508375256838022067415085363839554686472) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (-24798442541622709940027537864458540)) (.leaf (754916482869293089392470237867131284))) (.fork (.leaf (-1844811786715430304373140700751339827)) (.leaf (-147181845968319656911568708785057964))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (1460191019573056620139080176688114846)) (.leaf (546192563001887863991974754875008860))) (.fork (.leaf (-255938005357169147329552846798421735)) (.leaf (-147181845968319656911568708785057964))))
def cost0UDataPart2 : Table Int := (.fork (.fork (.leaf (-394395430609382605698220519571636380)) (.leaf (690358791376339557827141169921337444))) (.fork (.leaf (235569495711819644099420085563949328)) (.leaf (-147181845968319656911568708785057964))))
def cost0UDataPart3 : Table Int := (.fork (.fork (.leaf (1006858653366456696648955571066970671)) (.leaf (1170137951875447586546226821904103628))) (.fork (.leaf (-584379861157179795906538595304284707)) (.leaf (-147181845968319656911568708785057964))))
def cost0UDataPart4 : Table Int := (.fork (.fork (.leaf (507427976037218850214530188036315596)) (.leaf (256288183845721441299754197552482437))) (.fork (.leaf (736739285698392454990285586480472876)) (.leaf (-147181845968319656911568708785057964))))
def cost0UDataPart5 : Table Int := (.fork (.fork (.leaf (903979351308512208919800647737556520)) (.leaf (616971471078017316139558047478275224))) (.fork (.leaf (1931103259435955863898160730568426271)) (.leaf (-147181845968319656911568708785057964))))
def cost0UDataPart6 : Table Int := (.fork (.fork (.leaf (174156926050810369960103908040382911)) (.leaf (2883694511051133183291494480758270500))) (.fork (.leaf (-69747711337081682600468035462262104)) (.leaf (-147181845968319656911568708785057964))))
def cost0UDataPart7 : Table Int := (.fork (.fork (.leaf (-396601052728492009917726775704761900)) (.leaf (-147181845968319656911568708785057964))) (.fork (.leaf (-540937712624669695110105153065458939)) (.leaf (-147181845968319656911568708785057964))))
def cost0UDataPart8 : Table Int := (.fork (.fork (.fork cost0UDataPart0 cost0UDataPart1) (.fork cost0UDataPart2 cost0UDataPart3)) (.fork (.fork cost0UDataPart4 cost0UDataPart5) (.fork cost0UDataPart6 cost0UDataPart7)))
def cost0UDataTree : Table Int := cost0UDataPart8
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*3+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (47764540100283222779620061623567779836355684189342249476)) (.leaf (46824196239994798275362594163880840386862914420433760186))) (.fork (.leaf (120380353577951965798610022378447540672562201225162191816)) (.leaf (46824196239994798275362594163880840386862914420433760186))))
def cost0SmallDataPart1 : Table Int := (.fork (.fork (.leaf (-15596880935431599445569847698586672977649867105799035847)) (.leaf (46824196239994798275362594163880840386862914420433760186))) (.fork (.leaf (-15596880935431599445569847698586672977649867105799035847)) (.leaf (46824196239994798275362594163880840386862914420433760186))))
def cost0SmallDataPart2 : Table Int := (.fork (.fork (.leaf (6437111793409205225871583503985337377606738832599830069)) (.leaf (46824196239994798275362594163880840386862914420433760186))) (.fork (.leaf (-2145983854646257734471600842743615999464887332518795675)) (.leaf (46824196239994798275362594163880840386862914420433760186))))
def cost0SmallDataTree : Table Int := (.fork (.fork cost0SmallDataPart0 cost0SmallDataPart1) (.fork cost0SmallDataPart2 cost0SmallDataPart2))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*3+j)
noncomputable def cost0Value : ℝ := ((28447680049230098186951219630355977784732695474729264727349927887156219669608930350433751246481091913647558947710459167209960065804851:ℝ)/25958525867700246091305716524689234398292388261722262185369971509645478899303210492041515879178111273841716829238819043105567477334016)
theorem cost0_value : (matrix 8 7 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 cost0 base)
  have v := trace_value (w:=7) (r:=3) (n:=8) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 3 inv cost0Small=(398267520689221374617317074824983688986257736646209706182898990420187075374525024906072517450735286791065825267946428340939440921267914) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-221262335603627314777210120008435286197270778301553214516039638809233311987132466581750804236754438546907104752758426885670479944335809:ℝ)/45427420268475430659785003918206160197011679458013958824397450141879588073780618361072652788561694729223004451167933325434743085334528),((33013055729632530930132854624713257304562519736488811300829344608304876766922164245171387711127010874623407818539679482804024804588307:ℝ)/25958525867700246091305716524689234398292388261722262185369971509645478899303210492041515879178111273841716829238819043105567477334016)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 8 7 task base*P.val).trace) ((matrix 8 7 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite16Trial

namespace SpectralMenus.PrimitiveSite16Saved
open PackedBand PackedTrace PivotBox ArchiveModel ExactFrame PrimitiveSite16Data
open scoped Matrix
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def uDataPart0 : Table Int := (.fork (.fork (.leaf (13277888521715806)) (.leaf (35372852221146400))) (.fork (.leaf (-25370982734476716)) (.leaf (-5807874034257237))))
def uDataPart1 : Table Int := (.fork (.fork (.leaf (4573793245347679)) (.leaf (-5172800396150561))) (.fork (.leaf (35947401044493528)) (.leaf (-5807874034257237))))
def uDataPart2 : Table Int := (.fork (.fork (.leaf (15239227808712432)) (.leaf (-38314597500511632))) (.fork (.leaf (-17139905094876792)) (.leaf (-5807874034257237))))
def uDataPart3 : Table Int := (.fork (.fork (.leaf (-29754709305246984)) (.leaf (35471622760553372))) (.fork (.leaf (-37198439305794728)) (.leaf (-5807874034257237))))
def uDataPart4 : Table Int := (.fork (.fork (.leaf (15177106683303662)) (.leaf (44929510105364304))) (.fork (.leaf (-28220056639989392)) (.leaf (-5807874034257237))))
def uDataPart5 : Table Int := (.fork (.fork (.leaf (22840388950965324)) (.leaf (-12944511290911302))) (.fork (.leaf (29401669320098604)) (.leaf (-5807874034257237))))
def uDataPart6 : Table Int := (.fork (.fork (.leaf (19811521037770592)) (.leaf (35311286441440600))) (.fork (.leaf (18215918055722040)) (.leaf (-5807874034257237))))
def uDataPart7 : Table Int := (.fork (.fork (.leaf (5141750083515768)) (.leaf (-5807874034257237))) (.fork (.leaf (3741722721521775)) (.leaf (-5807874034257237))))
def uDataPart8 : Table Int := (.fork (.fork (.fork uDataPart0 uDataPart1) (.fork uDataPart2 uDataPart3)) (.fork (.fork uDataPart4 uDataPart5) (.fork uDataPart6 uDataPart7)))
def uDataTree : Table Int := uDataPart8
def uData := uDataTree.get

def u (i j : Nat) : Int := uData (i*3+j)
def gDataPart0 : Table Int := (.fork (.fork (.leaf (5192297896994249023600112195562057)) (.leaf (5192297896994251124491070707173146))) (.fork (.leaf (5192297896994250642878426762777573)) (.leaf (5192297896994251124491070707173146))))
def gDataPart1 : Table Int := (.fork (.fork (.leaf (-337393092007705794)) (.leaf (5192297896994251124491070707173146))) (.fork (.leaf (-337393092007705794)) (.leaf (5192297896994251124491070707173146))))
def gDataPart2 : Table Int := (.fork (.fork (.leaf (-1140198260590090340)) (.leaf (5192297896994251124491070707173146))) (.fork (.leaf (-1006434891549528464)) (.leaf (5192297896994251124491070707173146))))
def gDataTree : Table Int := (.fork (.fork gDataPart0 gDataPart1) (.fork gDataPart2 gDataPart2))
def gData := gDataTree.get

def g (i j : Nat) : Int := gData (i*3+j)
def invDataPart0 : Table Int := (.fork (.fork (.leaf (26959957451130920359893457987509274346745243073377947680741250455362)) (.leaf (26959957451130909451441752293435252103250441390344522717399848032061))) (.fork (.leaf (26959957451130911952118070611761613996023553486368986610101825750886)) (.leaf (26959957451130909451441752293435252103250441390344522717399848032061))))
def invDataPart1 : Table Int := (.fork (.fork (.leaf (1751845442091999656139923842176030402000785006795722)) (.leaf (26959957451130909451441752293435252103250441390344522717399848032061))) (.fork (.leaf (1751845442091999656139923842176030402000785006795722)) (.leaf (26959957451130909451441752293435252103250441390344522717399848032061))))
def invDataPart2 : Table Int := (.fork (.fork (.leaf (5920249030618429533130564794287568388149497302730056)) (.leaf (26959957451130909451441752293435252103250441390344522717399848032061))) (.fork (.leaf (5225709770854252116354531870199196212782506401320408)) (.leaf (26959957451130909451441752293435252103250441390344522717399848032061))))
def invDataTree : Table Int := (.fork (.fork invDataPart0 invDataPart1) (.fork invDataPart2 invDataPart2))
def invData := invDataTree.get

def inv (i j : Nat) : Int := invData (i*3+j)
def denom : Int := 139984130376561511977305851763874151795723488696430908070889505813535663245198084291902271644672327326
theorem gram_ok : (ints 8 3 u)ᵀ*ints 8 3 u=ints 3 3 g :=
  checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=u) (out:=g)
theorem inv_sym : (ints 3 3 inv)ᵀ=ints 3 3 inv := by
  ext i j; fin_cases i <;> fin_cases j <;> decide
theorem inverse_ok : ints 3 3 inv*ints 3 3 g=ints 3 3 (diagonalScaled denom) :=
  checked_mul_padded (depth:=2) (by decide) (by decide)
noncomputable def P : Preset := Classical.choose (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)
theorem span : P.val*realMat (ints 8 3 u)=realMat (ints 8 3 u) :=
  (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).1
def originalScale : Int := 72057594037927936
theorem archived_span : P.val*basis 8 3 u originalScale=basis 8 3 u originalScale := by
  have eq : basis 8 3 u originalScale=(originalScale:ℝ)⁻¹ • realMat (ints 8 3 u) := by
    ext i j; simp [basis,realMat,ints,div_eq_mul_inv,mul_comm]
  rw [eq,Matrix.mul_smul,span]
def taskUDataPart0 : Table Int := (.fork (.fork (.leaf (3199273302584824908082437690333125)) (.leaf (7565958908022318056720600546105986))) (.fork (.leaf (-7694561666107682542739072559221822)) (.leaf (-735064235028225110481250783743984))))
def taskUDataPart1 : Table Int := (.fork (.fork (.leaf (6061353497891554952351570980379460)) (.leaf (1871886886342601575815725519619144))) (.fork (.leaf (9365750175217608262755566921164936)) (.leaf (-735064235028225110481250783743984))))
def taskUDataPart2 : Table Int := (.fork (.fork (.leaf (-983218156173520782327428554972808)) (.leaf (-11540220687257507972149207039408984))) (.fork (.leaf (-1422713116970860295895499779024526)) (.leaf (-735064235028225110481250783743984))))
def taskUDataPart3 : Table Int := (.fork (.fork (.leaf (-10718068997218196844226161728620416)) (.leaf (9128192405292445728701895781251932))) (.fork (.leaf (-3371353412194184805774281528303212)) (.leaf (-735064235028225110481250783743984))))
def taskUDataPart4 : Table Int := (.fork (.fork (.leaf (3930883239658722478220608272302106)) (.leaf (2395018044380810894885245054613732))) (.fork (.leaf (-9351318645130766406383946127791092)) (.leaf (-735064235028225110481250783743984))))
def taskUDataPart5 : Table Int := (.fork (.fork (.leaf (4103768807263251293585831524119332)) (.leaf (-5330352818189303012818542991070868))) (.fork (.leaf (11151893855371570590945704948914776)) (.leaf (-735064235028225110481250783743984))))
def taskUDataPart6 : Table Int := (.fork (.fork (.leaf (3985817315566841793633018678736468)) (.leaf (15499032733678052363392928711060328))) (.fork (.leaf (323203632186339446958284713682212)) (.leaf (-735064235028225110481250783743984))))
def taskUDataPart7 : Table Int := (.fork (.fork (.leaf (-789088362254361833661503944561920)) (.leaf (-735064235028225110481250783743984))) (.fork (.leaf (2893440596622887686179772906393906)) (.leaf (-735064235028225110481250783743984))))
def taskUDataPart8 : Table Int := (.fork (.fork (.fork taskUDataPart0 taskUDataPart1) (.fork taskUDataPart2 taskUDataPart3)) (.fork (.fork taskUDataPart4 taskUDataPart5) (.fork taskUDataPart6 taskUDataPart7)))
def taskUDataTree : Table Int := taskUDataPart8
def taskUData := taskUDataTree.get

def taskU (i j : Nat) : Int := taskUData (i*3+j)
def taskSmallDataPart0 : Table Int := (.fork (.fork (.leaf (1562911020006053967951238151142404588090475923433596)) (.leaf (507456568280880097052988178176563212228557102304832))) (.fork (.leaf (1574307108327491759414164922436950707036902021786152)) (.leaf (507456568280880097052988178176563212228557102304832))))
def taskSmallDataPart1 : Table Int := (.fork (.fork (.leaf (113640016726239327023356755291480180026474362497564)) (.leaf (507456568280880097052988178176563212228557102304832))) (.fork (.leaf (113640016726239327023356755291480180026474362497564)) (.leaf (507456568280880097052988178176563212228557102304832))))
def taskSmallDataPart2 : Table Int := (.fork (.fork (.leaf (-46901267945817799863413866084667400701622108250654)) (.leaf (507456568280880097052988178176563212228557102304832))) (.fork (.leaf (-15635795525131220825943411577863677107637664924564)) (.leaf (507456568280880097052988178176563212228557102304832))))
def taskSmallDataTree : Table Int := (.fork (.fork taskSmallDataPart0 taskSmallDataPart1) (.fork taskSmallDataPart2 taskSmallDataPart2))
def taskSmallData := taskSmallDataTree.get

def taskSmall (i j : Nat) : Int := taskSmallData (i*3+j)
noncomputable def taskValue : ℝ := ((12282534342992299626189199950651003906519193139907242250728166421593189710215653074518620785566465143935184514504477015:ℝ)/2521729909606661421006180801640979323829080006528373293949608534626743291552653644191274156548846375671440103947894784)
theorem task_value : (matrix 8 7 task base*P.val).trace=taskValue := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 task base)
  have v := trace_value (w:=7) (r:=3) (n:=8) task base denom u inv taskU taskSmall
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=taskU) (out:=taskSmall))
  have num : sumDiagProduct 3 inv taskSmall=(98260274743938397009513599605208031252153545119257938005825331372745517681725224596148966284531721151481476116035816120) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [taskValue,denom,base]))
def cost0UDataPart0 : Table Int := (.fork (.fork (.leaf (48434462932551138793594755804588)) (.leaf (1474446403048714182921474746021916))) (.fork (.leaf (-3603148381243380467988654567535624)) (.leaf (-287464571653337383933642345476952))))
def cost0UDataPart1 : Table Int := (.fork (.fork (.leaf (2851935870297181815163685224674808)) (.leaf (1066782456291304058806206039876248))) (.fork (.leaf (499878966701113392592620152900551)) (.leaf (-287464571653337383933642345476952))))
def cost0UDataPart2 : Table Int := (.fork (.fork (.leaf (-770303652439310545333478967654016)) (.leaf (-1348357149242610280221377888874412))) (.fork (.leaf (460096717321816000708473576077464)) (.leaf (-287464571653337383933642345476952))))
def cost0UDataPart3 : Table Int := (.fork (.fork (.leaf (-1966521004008447944388617415792560)) (.leaf (2285425915799302597260200410655376))) (.fork (.leaf (-1141367030459307651456797934602000)) (.leaf (-287464571653337383933642345476952))))
def cost0UDataPart4 : Table Int := (.fork (.fork (.leaf (991070364804719523126282995254616)) (.leaf (500562909129969815131455313786936))) (.fork (.leaf (-1438944061274058500573754834290544)) (.leaf (-287464571653337383933642345476952))))
def cost0UDataPart5 : Table Int := (.fork (.fork (.leaf (1765584847082899559905423400380484)) (.leaf (-1205022524951495821989437327686836))) (.fork (.leaf (3771686430754460288938745020837724)) (.leaf (-287464571653337383933642345476952))))
def cost0UDataPart6 : Table Int := (.fork (.fork (.leaf (-340150280208009634607817432194704)) (.leaf (5632216405118323721804470012748336))) (.fork (.leaf (-136226012327850077320019787662016)) (.leaf (-287464571653337383933642345476952))))
def cost0UDataPart7 : Table Int := (.fork (.fork (.leaf (-774611508571471040960647059966837)) (.leaf (-287464571653337383933642345476952))) (.fork (.leaf (1056519075621951481619314563299608)) (.leaf (-287464571653337383933642345476952))))
def cost0UDataPart8 : Table Int := (.fork (.fork (.fork cost0UDataPart0 cost0UDataPart1) (.fork cost0UDataPart2 cost0UDataPart3)) (.fork (.fork cost0UDataPart4 cost0UDataPart5) (.fork cost0UDataPart6 cost0UDataPart7)))
def cost0UDataTree : Table Int := cost0UDataPart8
def cost0UData := cost0UDataTree.get

def cost0U (i j : Nat) : Int := cost0UData (i*3+j)
def cost0SmallDataPart0 : Table Int := (.fork (.fork (.leaf (182207296955839927034505016042221870523972563400432)) (.leaf (178620169085825221283777927361443611110517344023088))) (.fork (.leaf (459214697471709704926685941207046165074552680382288)) (.leaf (178620169085825221283777927361443611110517344023088))))
def cost0SmallDataPart1 : Table Int := (.fork (.fork (.leaf (59497390956146402103963472081812135127185010712088)) (.leaf (178620169085825221283777927361443611110517344023088))) (.fork (.leaf (59497390956146402103963472081812135127185010712088)) (.leaf (178620169085825221283777927361443611110517344023088))))
def cost0SmallDataPart2 : Table Int := (.fork (.fork (.leaf (-24555637667967532150076438797839036156697813318180)) (.leaf (178620169085825221283777927361443611110517344023088))) (.fork (.leaf (-8186280379650231914582339012204056419251644087460)) (.leaf (178620169085825221283777927361443611110517344023088))))
def cost0SmallDataTree : Table Int := (.fork (.fork cost0SmallDataPart0 cost0SmallDataPart1) (.fork cost0SmallDataPart2 cost0SmallDataPart2))
def cost0SmallData := cost0SmallDataTree.get

def cost0Small (i j : Nat) : Int := cost0SmallData (i*3+j)
noncomputable def cost0Value : ℝ := ((1381768864778370309423776731226163944664039850715356312915360113675854424125129991563009095261275455307486143846901217:ℝ)/1260864954803330710503090400820489661914540003264186646974804267313371645776326822095637078274423187835720051973947392)
theorem cost0_value : (matrix 8 7 cost0 base*P.val).trace=cost0Value := by
  have raw := (Classical.choose_spec (projector u g inv denom (by decide) gram_ok inv_sym inverse_ok)).2 (matrix 8 7 cost0 base)
  have v := trace_value (w:=7) (r:=3) (n:=8) cost0 base denom u inv cost0U cost0Small
    (checked_mul (depth:=3) (by decide) (by decide)) (checked_mul_padded (depth:=2) (by decide) (by decide) (a:=trans u) (b:=cost0U) (out:=cost0Small))
  have num : sumDiagProduct 3 inv cost0Small=(22108301836453924950780427699618623114624637611445701006645761818813670786002079865008145524180407284919778301550419472) := by decide
  dsimp only at v; rw [num] at v
  exact raw.trans (v.trans (by norm_num [cost0Value,denom,base]))
noncomputable def line0 : Line := ⟨((-12282534342992299626189199950651003906519193139907242250728166421593189710215653074518620785566465143935184514504477015:ℝ)/2521729909606661421006180801640979323829080006528373293949608534626743291552653644191274156548846375671440103947894784),((50109987505415629372476425249806402989050249585532281865458559306210659739464155326614284546612015346852492623608727:ℝ)/39402029837604084703221575025640301934829375102005832717962633353542863930510213190488658696075724619866251624185856)⟩
theorem branch0 : branch M (0:Fin 1) P=line0 := by
  change Line.mk (-(_*P.val).trace) ((_ *P.val).trace+overhead 0)=_
  change Line.mk (-(matrix 8 7 task base*P.val).trace) ((matrix 8 7 cost0 base*P.val).trace+overhead 0)=_
  rw [task_value,cost0_value,overhead0_eq]; congr 1 <;> norm_num [line0,taskValue,cost0Value]

end SpectralMenus.PrimitiveSite16Saved

namespace SpectralMenus.PrimitiveSite16
open PrimitiveSite16Data ArchiveModel Matrix
set_option maxHeartbeats 0
noncomputable def price : ℝ := ((8601875288277647:ℝ)/4503599627370496)
noncomputable def H := Pencils.pencil M.task (M.cost 0) price
theorem symmetric : H.IsHermitian := Pencils.symmetric_pencil
  (PackedBand.symmetric 8 7 task base) (PackedBand.symmetric 8 7 cost0 base) price
theorem branch_enclosure : ∃ J : Finset (Fin 8), J.card=3 ∧
    (∀ T : Finset (Fin 8), T.card=3 → ∑ j∈J,symmetric.eigenvalues j≤∑ j∈T,symmetric.eigenvalues j) ∧
    ((-5498024538360215:ℝ)/2251799813685248)≤(∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0 ∧
    (∑ j∈J,symmetric.eigenvalues j)+price*M.overhead 0≤((-2749012269179651:ℝ)/1125899906842624) := by
  apply SiteDiagnostic.eigen_sum M (0:Fin 1) price _ _ (by decide) symmetric
    (fun P => (by norm_num [PrimitiveSite16Floor.value] : ((-5498024538360215:ℝ)/2251799813685248)≤PrimitiveSite16Floor.value).trans (PrimitiveSite16Floor.floor P)) PrimitiveSite16Trial.P
  rw [PrimitiveSite16Trial.branch0]; norm_num [PrimitiveSite16Trial.line0,price,Line.eval]
theorem saved_enclosure : ((-2749017744374309:ℝ)/1125899906842624)≤(branch M 0 PrimitiveSite16Saved.P).eval price ∧
    (branch M 0 PrimitiveSite16Saved.P).eval price≤((-2749008044873245:ℝ)/1125899906842624) := by
  rw [PrimitiveSite16Saved.branch0]; norm_num [PrimitiveSite16Saved.line0,price,Line.eval]
theorem polar_enclosure (Q : Matrix (Fin 8) (Fin 3) ℝ) (orth : Qᵀ*Q=1)
    (span : ∃ T, Q=PackedTrace.basis 8 3 PrimitiveSite16Saved.u PrimitiveSite16Saved.originalScale*T) :
    let x := (H*(Q*Qᵀ)).trace+price*M.overhead 0
    ((-2749017744374309:ℝ)/1125899906842624)≤x ∧ x≤((-2749008044873245:ℝ)/1125899906842624) :=
  SiteDiagnostic.frame_objective M 0 price _ _ PrimitiveSite16Saved.P _ PrimitiveSite16Saved.archived_span saved_enclosure Q orth span

end SpectralMenus.PrimitiveSite16
