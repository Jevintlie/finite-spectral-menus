import Dense16R4S3Seed5100K2Data

namespace SpectralMenus.Dense16R4S3Seed5100K2E0S2
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual Dense16R4S3Seed5100K2Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-1145002764263551162725481880015232)) (.leaf (-516454518899080828664895884458036))) (.fork (.leaf (-436021495485233860279366557664712)) (.leaf (-2584644548913312803964754304547727))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-2612788018298592938515020726558122)) (.leaf (-889192318437240663310280067660225))) (.fork (.leaf (-2194895386825598775515296986452446)) (.leaf (-684766333944964292826322683517976))))
def negFactorDataPart2 : Table Int := (.fork (.fork (.leaf (-147621460280464376411881321359205)) (.leaf (2796703657866681389809551651922360))) (.fork (.leaf (2950188525687099670020922458753534)) (.leaf (2338224029012418360448805290066384))))
def negFactorDataPart3 : Table Int := (.fork (.fork (.leaf (-237269253087689318999045498322430)) (.leaf (734484418230878567405479524380195))) (.fork (.leaf (-1010527367401300877999607783179635)) (.leaf (-55687432062564423491021241727641))))
def negFactorDataPart4 : Table Int := (.fork (.fork (.leaf (109155525162943870683186273775864)) (.leaf (1407939739859927864609454523805195))) (.fork (.leaf (-379400607888165216951991233102503)) (.leaf (-1102450504031352924883782426305620))))
def negFactorDataPart5 : Table Int := (.fork (.fork (.leaf (532863350510781512387010674102919)) (.leaf (288836032504108894828958995491350))) (.fork (.leaf (2079157215703445974762866033633762)) (.leaf (-319449996349052397570150357476924))))
def negFactorDataPart6 : Table Int := (.fork (.fork (.leaf (-502014059269168858524585446827207)) (.leaf (1604855693151153741706030473096920))) (.fork (.leaf (-314374178894409649333890299382010)) (.leaf (759576971597981187112974858325115))))
def negFactorDataPart7 : Table Int := (.fork (.fork (.leaf (-832297469217335307208333959836961)) (.leaf (312568715658069660822993265023100))) (.fork (.leaf (1928522729327322846559353880476123)) (.leaf (1043644293185598638925456652628631))))
def negFactorDataPart8 : Table Int := (.fork (.fork (.fork negFactorDataPart0 negFactorDataPart1) (.fork negFactorDataPart2 negFactorDataPart3)) (.fork (.fork negFactorDataPart4 negFactorDataPart5) (.fork negFactorDataPart6 negFactorDataPart7)))
def negFactorDataPart9 : Table Int := (.fork (.fork (.leaf (991986535215016135192097794353453)) (.leaf (1490298918913846346539984748331057))) (.fork (.leaf (407235992067757228444579095983952)) (.leaf (-455891812374875699563012460718156))))
def negFactorDataPart10 : Table Int := (.fork (.fork (.leaf (-618532937947017823769028898309028)) (.leaf (-2079748977741970607186862292039870))) (.fork (.leaf (358332838902323720040069077525085)) (.leaf (-614408681235896363025950888648138))))
def negFactorDataPart11 : Table Int := (.fork (.fork (.leaf (1662170145075477586594430084312473)) (.leaf (-1184159302717907255157013302508943))) (.fork (.leaf (1180063804270325973396855441052651)) (.leaf (-145967116829670240949418500050433))))
def negFactorDataPart12 : Table Int := (.fork (.fork (.leaf (2869156782056714666035950566502893)) (.leaf (-329938985353217989920421766191133))) (.fork (.leaf (757034880558586409977744565388543)) (.leaf (1611877112075720019545321872504505))))
def negFactorDataPart13 : Table Int := (.fork (.fork (.leaf (-403948591182914604422345579798312)) (.leaf (1113194912728025777095107611738318))) (.fork (.leaf (650367858609442535914238882549473)) (.leaf (-163664453873673761008122653831509))))
def negFactorDataPart14 : Table Int := (.fork (.fork (.leaf (429763761507141152453275239859557)) (.leaf (-268448572519188732117106681577539))) (.fork (.leaf (156346285044095114545635532666464)) (.leaf (130807986117003276619936265736150))))
def negFactorDataPart15 : Table Int := (.fork (.fork (.leaf (-625887013809679874026583403924083)) (.leaf (-382001746623331647333588720220865))) (.fork (.leaf (212862803155780397478256190443239)) (.leaf (168918950179490532044157261503838))))
def negFactorDataPart16 : Table Int := (.fork (.fork (.leaf (-764715003906986795669087189446494)) (.leaf (-727474170892482325724339191664953))) (.fork (.leaf (-1636851215671291657677142230276958)) (.leaf (1047709013905792623410677561174194))))
def negFactorDataPart17 : Table Int := (.fork (.fork (.fork negFactorDataPart9 negFactorDataPart10) (.fork negFactorDataPart11 negFactorDataPart12)) (.fork (.fork negFactorDataPart13 negFactorDataPart14) (.fork negFactorDataPart15 negFactorDataPart16)))
def negFactorDataTree : Table Int := (.fork negFactorDataPart8 negFactorDataPart17)
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*4+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-155771941127476792908537990771761)) (.leaf (-280259542947979998738569737767318))) (.fork (.leaf (-1459073821345625314054282276658047)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (2901896264229840917646001540040866)) (.leaf (1012838905101212795749331099708928))) (.fork (.leaf (-428226200056258023135178466702425)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart2 : Table Int := (.fork (.fork (.leaf (-1490263308042510694421971082603815)) (.leaf (-248964786318396497051263583096311))) (.fork (.leaf (-2290193276264295766481512615425138)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart3 : Table Int := (.fork (.fork (.leaf (1006802727259490209766080983068334)) (.leaf (1561702460305624148106239348628239))) (.fork (.leaf (696300443079676134217293561737205)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart4 : Table Int := (.fork (.fork (.leaf (756012313880599429969602132112811)) (.leaf (372520273352910179988447407030246))) (.fork (.leaf (-209019443569139315007459895010423)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart5 : Table Int := (.fork (.fork (.leaf (1522170114852260284761908848590917)) (.leaf (-684054464895328858329768282453882))) (.fork (.leaf (-20016219565231869856171211685146)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart6 : Table Int := (.fork (.fork (.leaf (871133644582178827591702748199027)) (.leaf (-1888914733231090413268168929832869))) (.fork (.leaf (879555563310285858209924832846870)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart7 : Table Int := (.fork (.fork (.leaf (-4222742361359663584544679165274200)) (.leaf (1684634025241303939894214340650811))) (.fork (.leaf (-1040379512528479882626437438008472)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart8 : Table Int := (.fork (.fork (.fork posFactorDataPart0 posFactorDataPart1) (.fork posFactorDataPart2 posFactorDataPart3)) (.fork (.fork posFactorDataPart4 posFactorDataPart5) (.fork posFactorDataPart6 posFactorDataPart7)))
def posFactorDataPart9 : Table Int := (.fork (.fork (.leaf (-3490381517272832586323147215677006)) (.leaf (111105982146714127947318702572350))) (.fork (.leaf (652942404455734973318502326035706)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart10 : Table Int := (.fork (.fork (.leaf (-867269113761828703173658448939087)) (.leaf (348644108565253501229365025722333))) (.fork (.leaf (-1475628882219520782661447043239836)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart11 : Table Int := (.fork (.fork (.leaf (-1805542088140003289159707524853364)) (.leaf (1665130768812285569463396329652580))) (.fork (.leaf (925856594882272719581457697264043)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart12 : Table Int := (.fork (.fork (.leaf (268507576629614656972432891063120)) (.leaf (-487024064236515594743462965054310))) (.fork (.leaf (-1088091340341480109276344017328942)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart13 : Table Int := (.fork (.fork (.leaf (-576266254819322364928053661843493)) (.leaf (-1904071489418022473621976962162881))) (.fork (.leaf (-80706251160440629758685103835248)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart14 : Table Int := (.fork (.fork (.leaf (761613162248067986412703181510039)) (.leaf (1130473214954043084965642039213282))) (.fork (.leaf (-417763022385553105566621894851123)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart15 : Table Int := (.fork (.fork (.leaf (366195805452023741068516265034628)) (.leaf (-704284875303446243452386001585992))) (.fork (.leaf (846299126585829370259323386430392)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart16 : Table Int := (.fork (.fork (.leaf (1074828469251618464729762361962456)) (.leaf (415379411126915807711533278159871))) (.fork (.leaf (-2311259577969209877163724311705933)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart17 : Table Int := (.fork (.fork (.fork posFactorDataPart9 posFactorDataPart10) (.fork posFactorDataPart11 posFactorDataPart12)) (.fork (.fork posFactorDataPart13 posFactorDataPart14) (.fork posFactorDataPart15 posFactorDataPart16)))
def posFactorDataPart18 : Table Int := (.fork (.fork (.leaf (-134922090035555476644872384514320)) (.leaf (1420424504253989299093545624213926))) (.fork (.leaf (-556074185985665974383805804208719)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart19 : Table Int := (.fork (.fork (.leaf (-692004193774469585242131418288985)) (.leaf (-1599378498173550123243392619381047))) (.fork (.leaf (811969640308972229523096211009993)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart20 : Table Int := (.fork (.fork (.leaf (982705462197690265239515775709127)) (.leaf (-227582413616606613225661924721460))) (.fork (.leaf (-692363172029060325185358585810920)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart21 : Table Int := (.fork (.fork (.leaf (-239687645094425906010384395723114)) (.leaf (648264146815453077430312801594496))) (.fork (.leaf (-1600666765542386907863913133874583)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart22 : Table Int := (.fork (.fork (.leaf (3133712686759290045760507100917552)) (.leaf (164314833019950754898870561454249))) (.fork (.leaf (-1735969928328673226921569053272649)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart23 : Table Int := (.fork (.fork (.leaf (709439538176562067704569597281060)) (.leaf (-1224270485994944055171827483419625))) (.fork (.leaf (-1072181871217951207014011297868630)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart24 : Table Int := (.fork (.fork (.leaf (-516494976696100067487475583747272)) (.leaf (672714838793860472682752650537281))) (.fork (.leaf (58253265089546270137936890090094)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart25 : Table Int := (.fork (.fork (.leaf (916657024013276888323728884844735)) (.leaf (1979445687653477151053033200693137))) (.fork (.leaf (-446395270625762618807898993965250)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart26 : Table Int := (.fork (.fork (.fork posFactorDataPart18 posFactorDataPart19) (.fork posFactorDataPart20 posFactorDataPart21)) (.fork (.fork posFactorDataPart22 posFactorDataPart23) (.fork posFactorDataPart24 posFactorDataPart25)))
def posFactorDataPart27 : Table Int := (.fork (.fork (.leaf (-2377284772704923086253679762011675)) (.leaf (1294122304957182606005888748621227))) (.fork (.leaf (922148543122573355558219781659860)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart28 : Table Int := (.fork (.fork (.leaf (-1739811847435110759252872273372760)) (.leaf (-90447549696704932997937178778701))) (.fork (.leaf (-2157490540703099893343193118548579)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart29 : Table Int := (.fork (.fork (.leaf (-3537763900675471580328986682127392)) (.leaf (-3810763779150023234216313199643863))) (.fork (.leaf (948699770799905761951532689964029)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart30 : Table Int := (.fork (.fork (.leaf (804383175072461650619850236119119)) (.leaf (416359919364569044019306947405362))) (.fork (.leaf (-658366609143266231686135796098995)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart31 : Table Int := (.fork (.fork (.leaf (760556480030749158967906815681129)) (.leaf (3592997022605555067256673805398059))) (.fork (.leaf (417668591226374197523789495822450)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart32 : Table Int := (.fork (.fork (.leaf (717264428096865900548141613619713)) (.leaf (-601489370306474063000264289182222))) (.fork (.leaf (-2413275493740066754384544798682541)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart33 : Table Int := (.fork (.fork (.leaf (141174047461654586445226832276520)) (.leaf (2234148736847703110948546085890411))) (.fork (.leaf (-57199647741696772682410601506314)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart34 : Table Int := (.fork (.fork (.leaf (-1886929225403693041362062925935409)) (.leaf (2956392049612364341417038881535305))) (.fork (.leaf (2522110849454821735033088274238544)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart35 : Table Int := (.fork (.fork (.fork posFactorDataPart27 posFactorDataPart28) (.fork posFactorDataPart29 posFactorDataPart30)) (.fork (.fork posFactorDataPart31 posFactorDataPart32) (.fork posFactorDataPart33 posFactorDataPart34)))
def posFactorDataPart36 : Table Int := (.fork (.fork (.leaf (676321795067174640789691857029694)) (.leaf (-1058166377580148745127241786396994))) (.fork (.leaf (1885489080542887459253084681014386)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart37 : Table Int := (.fork (.fork (.leaf (-1294598115528743475317007442289083)) (.leaf (406647754025072298021872320164917))) (.fork (.leaf (243874150317766438704852508292410)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart38 : Table Int := (.fork (.fork (.leaf (-1033055727601862436371598755406063)) (.leaf (-989024506123623002993981557637591))) (.fork (.leaf (-838809708430064632570361576512025)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart39 : Table Int := (.fork (.fork (.leaf (410250757650742983350570677953790)) (.leaf (4224009655572041413002366971210634))) (.fork (.leaf (-1356713359463662988171725084691622)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart40 : Table Int := (.fork (.fork (.leaf (1347987105604672443109971585060543)) (.leaf (-3037304094544368317107331732176376))) (.fork (.leaf (-603606815700897244708228525043322)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart41 : Table Int := (.fork (.fork (.leaf (-909709429008248050743959864064734)) (.leaf (-541163674941704665904033955098533))) (.fork (.leaf (-1386749405454449249952858480832963)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart42 : Table Int := (.fork (.fork (.leaf (-1535853208188997925770727919479533)) (.leaf (-45930095255344554295063890131853))) (.fork (.leaf (1363399134607054335592045137010144)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart43 : Table Int := (.fork (.fork (.leaf (720815842649060912187437566275864)) (.leaf (1421918090203814805440244404782013))) (.fork (.leaf (-775641012233453356327505424306352)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart44 : Table Int := (.fork (.fork (.fork posFactorDataPart36 posFactorDataPart37) (.fork posFactorDataPart38 posFactorDataPart39)) (.fork (.fork posFactorDataPart40 posFactorDataPart41) (.fork posFactorDataPart42 posFactorDataPart43)))
def posFactorDataPart45 : Table Int := (.fork (.fork (.leaf (-649076472503224183979640185410984)) (.leaf (-1179117997933754510701379128618637))) (.fork (.leaf (92504095233713533777802045455529)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart46 : Table Int := (.fork (.fork (.leaf (189411026424723907454926038303332)) (.leaf (-899143898071513407748566835625717))) (.fork (.leaf (-1056614992239137859259404483298288)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart47 : Table Int := (.fork (.fork (.leaf (2499313065465678211030398709014774)) (.leaf (2299958098399002878692411076087035))) (.fork (.leaf (240036843694894997341651918042080)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart48 : Table Int := (.fork (.fork (.leaf (-1427361530274141541618923445227231)) (.leaf (-285785893857394024378684992503930))) (.fork (.leaf (603068041357549200248128511695723)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart49 : Table Int := (.fork (.fork (.leaf (-1482176364474785591953119801771627)) (.leaf (-1276271203151685549079764319898261))) (.fork (.leaf (880740164724906195444169492489903)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart50 : Table Int := (.fork (.fork (.leaf (-2977283236754505892593401190000468)) (.leaf (-2018078111122706569531593631006823))) (.fork (.leaf (438678887078366862647528895179584)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart51 : Table Int := (.fork (.fork (.leaf (-2477078146096595187361282788939676)) (.leaf (-1175597437697983312127897834440409))) (.fork (.leaf (1363605529137988624659346021939338)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart52 : Table Int := (.fork (.fork (.leaf (-1841999968841231600168074098683015)) (.leaf (2306451715520754433373941297977985))) (.fork (.leaf (1447549433511892493860082521740913)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart53 : Table Int := (.fork (.fork (.fork posFactorDataPart45 posFactorDataPart46) (.fork posFactorDataPart47 posFactorDataPart48)) (.fork (.fork posFactorDataPart49 posFactorDataPart50) (.fork posFactorDataPart51 posFactorDataPart52)))
def posFactorDataPart54 : Table Int := (.fork (.fork (.leaf (1231756385608318390297577588984653)) (.leaf (-381374299839759307840613258345389))) (.fork (.leaf (-92678474950129579901000577312897)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart55 : Table Int := (.fork (.fork (.leaf (-2771266654481660905395761142294048)) (.leaf (-3925786456277769269518220163369168))) (.fork (.leaf (-2490144748177103508317151925456267)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart56 : Table Int := (.fork (.fork (.leaf (999641866869094737398169045359238)) (.leaf (-882430212205529412574181983950566))) (.fork (.leaf (1715430183977482539258515915511982)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart57 : Table Int := (.fork (.fork (.leaf (-1595608408527081078841443301169002)) (.leaf (3144743936917014306150975901011312))) (.fork (.leaf (1284727262378804189710322667185693)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart58 : Table Int := (.fork (.fork (.leaf (-2057392306974557763135956789317323)) (.leaf (2108114773033161369864822337976454))) (.fork (.leaf (2713094663768118785720491862954287)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart59 : Table Int := (.fork (.fork (.leaf (-1260791055949504273130753196009157)) (.leaf (-598656460717365108514213114710305))) (.fork (.leaf (2132673734963292110818268998146535)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart60 : Table Int := (.fork (.fork (.leaf (-211765758737295063526499105263169)) (.leaf (-814386525137414397431167775114751))) (.fork (.leaf (-775820211062681401161929573817799)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart61 : Table Int := (.fork (.fork (.leaf (-1243204248297893776899551470748559)) (.leaf (1820559108160987261274383213851517))) (.fork (.leaf (-2300703520018860083223048118287249)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart62 : Table Int := (.fork (.fork (.fork posFactorDataPart54 posFactorDataPart55) (.fork posFactorDataPart56 posFactorDataPart57)) (.fork (.fork posFactorDataPart58 posFactorDataPart59) (.fork posFactorDataPart60 posFactorDataPart61)))
def posFactorDataPart63 : Table Int := (.fork (.fork (.leaf (-1022553937964955027747107187419268)) (.leaf (461329911188132080069565806006867))) (.fork (.leaf (1224722787558420387753537728381728)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart64 : Table Int := (.fork (.fork (.leaf (-757251772575547958524289299625313)) (.leaf (-1268385458227557752668204041345584))) (.fork (.leaf (1030409170752075135124917502586450)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart65 : Table Int := (.fork (.fork (.leaf (-1453918092777182764222844134002313)) (.leaf (1172819653632046181347651345119264))) (.fork (.leaf (-1738710157113911537377716175879190)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart66 : Table Int := (.fork (.fork (.leaf (-3044627113070791377468154943081643)) (.leaf (-75266165872792026407300213318081))) (.fork (.leaf (-2645886361360394692534572147625479)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart67 : Table Int := (.fork (.fork (.leaf (15978605064076400375271735445558)) (.leaf (1799347939519276081743969361853818))) (.fork (.leaf (-1073721382885483589779318736543126)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart68 : Table Int := (.fork (.fork (.leaf (-355799352298896989691234758717647)) (.leaf (-1855990710646817951286577935616437))) (.fork (.leaf (-766026131971183023209667960928789)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart69 : Table Int := (.fork (.fork (.leaf (-50964258643933405562838550885818)) (.leaf (623266876698945508928538183493661))) (.fork (.leaf (540255641149076367739007534158126)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart70 : Table Int := (.fork (.fork (.leaf (-507956112504382457904767923350226)) (.leaf (-2068140629875944594078286716055479))) (.fork (.leaf (-878967594433561702831287208408912)) (.leaf (-2068140629875944594078286716055479))))
def posFactorDataPart71 : Table Int := (.fork (.fork (.fork posFactorDataPart63 posFactorDataPart64) (.fork posFactorDataPart65 posFactorDataPart66)) (.fork (.fork posFactorDataPart67 posFactorDataPart68) (.fork posFactorDataPart69 posFactorDataPart70)))
def posFactorDataPart72 : Table Int := (.fork (.fork (.fork posFactorDataPart8 posFactorDataPart17) (.fork posFactorDataPart26 posFactorDataPart35)) (.fork (.fork posFactorDataPart44 posFactorDataPart53) (.fork posFactorDataPart62 posFactorDataPart71)))
def posFactorDataTree : Table Int := posFactorDataPart72
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*12+j)
noncomputable def price : ℝ := ((0:ℝ)/1)
noncomputable def value : ℝ := ((-314151043486323635010883568635693341448754513072112791591078731774133:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
def test (i : Nat) := decide (rowError 16 15 4 12 (priced task cost2 1 0 5846006549323611672814739330865132078623730171904)
  negFactor posFactor (-54595026566770281887726538268019897607014101006992369150923036392565) i≤(49362723504386097958609578106292979))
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
theorem row8d0 : testBlock test 8 0=true := by decide
theorem row9d0 : testBlock test 9 0=true := by decide
theorem row8d1 : testBlock test 8 1=true := Bool.and_eq_true_iff.mpr ⟨row8d0,row9d0⟩
theorem row10d0 : testBlock test 10 0=true := by decide
theorem row11d0 : testBlock test 11 0=true := by decide
theorem row10d1 : testBlock test 10 1=true := Bool.and_eq_true_iff.mpr ⟨row10d0,row11d0⟩
theorem row8d2 : testBlock test 8 2=true := Bool.and_eq_true_iff.mpr ⟨row8d1,row10d1⟩
theorem row12d0 : testBlock test 12 0=true := by decide
theorem row13d0 : testBlock test 13 0=true := by decide
theorem row12d1 : testBlock test 12 1=true := Bool.and_eq_true_iff.mpr ⟨row12d0,row13d0⟩
theorem row14d0 : testBlock test 14 0=true := by decide
theorem row15d0 : testBlock test 15 0=true := by decide
theorem row14d1 : testBlock test 14 1=true := Bool.and_eq_true_iff.mpr ⟨row14d0,row15d0⟩
theorem row12d2 : testBlock test 12 2=true := Bool.and_eq_true_iff.mpr ⟨row12d1,row14d1⟩
theorem row8d3 : testBlock test 8 3=true := Bool.and_eq_true_iff.mpr ⟨row8d2,row12d2⟩
theorem row0d4 : testBlock test 0 4=true := Bool.and_eq_true_iff.mpr ⟨row0d3,row8d3⟩
theorem floor (P : Preset) : value≤(branch M (2:Fin 3) P).eval price := by
  have e := MultiCertificate.site_floor (n:=16) (w:=15) (k:=4) (l:=12)
    task cost overhead (2:Fin 3) base 1 0 5846006549323611672814739330865132078623730171904 5192296858534827628530496329220096 (-54595026566770281887726538268019897607014101006992369150923036392565) 49362723504386097958609578106292979 negFactor posFactor 95770937219242507459977415563613553569804091499751480549074161031957
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 4 row0d4 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((0:Int):ℝ)/((1:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead2_eq,value] : value≤_).trans e

end SpectralMenus.Dense16R4S3Seed5100K2E0S2
