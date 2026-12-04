import Dense16R4S3Seed5100K2Data

namespace SpectralMenus.Dense16R4S3Seed5100K2E1S2
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual Dense16R4S3Seed5100K2Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-1058699143341019799893184220553785)) (.leaf (1142089390896078877292139707607406))) (.fork (.leaf (184463456654550121646248988496044)) (.leaf (-2832812165473685781773494135827017))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-2092402288142312553132678849013290)) (.leaf (-1582968415250965114732425824225174))) (.fork (.leaf (-2113910201107811090278364581162093)) (.leaf (-1096071757132591248041144863976782))))
def negFactorDataPart2 : Table Int := (.fork (.fork (.leaf (473434183630090569034212560570815)) (.leaf (1505973274230128497340323588528165))) (.fork (.leaf (3188814667952497307373078163683284)) (.leaf (2551605044826007348046723972929862))))
def negFactorDataPart3 : Table Int := (.fork (.fork (.leaf (138493588640759302534693126629965)) (.leaf (920504460755029866635502255655531))) (.fork (.leaf (-1299270537519341407592599365137666)) (.leaf (536738701762707603859715823283582))))
def negFactorDataPart4 : Table Int := (.fork (.fork (.leaf (-443531370033417105906828278309520)) (.leaf (229222531413640204075136848734476))) (.fork (.leaf (169201535801358355156897600512281)) (.leaf (-829834992699741393510336499272307))))
def negFactorDataPart5 : Table Int := (.fork (.fork (.leaf (708936045819590574268149933848833)) (.leaf (999671063467905045666917702581017))) (.fork (.leaf (1616376098371553373984234838732205)) (.leaf (-148014623548663415354535151821067))))
def negFactorDataPart6 : Table Int := (.fork (.fork (.leaf (-1557162066211038482549510268463991)) (.leaf (707097437924057931106214527059675))) (.fork (.leaf (585078483499833690275292373995814)) (.leaf (539717877209478466357368929146068))))
def negFactorDataPart7 : Table Int := (.fork (.fork (.leaf (-2166686918518081763004507462207609)) (.leaf (290062655395521308378956380575426))) (.fork (.leaf (476417978884720827998599610868018)) (.leaf (537847658858337336131187220549443))))
def negFactorDataPart8 : Table Int := (.fork (.fork (.fork negFactorDataPart0 negFactorDataPart1) (.fork negFactorDataPart2 negFactorDataPart3)) (.fork (.fork negFactorDataPart4 negFactorDataPart5) (.fork negFactorDataPart6 negFactorDataPart7)))
def negFactorDataPart9 : Table Int := (.fork (.fork (.leaf (529788444652143634404441872378458)) (.leaf (2096109466727484044322095022641229))) (.fork (.leaf (242476407717790183649357140824225)) (.leaf (-751808885848124754398261335391811))))
def negFactorDataPart10 : Table Int := (.fork (.fork (.leaf (-11093143015291729675652164650484)) (.leaf (-913825127481930434970418409257925))) (.fork (.leaf (2005704447662433786571759700692234)) (.leaf (-893349007899789734624192369617593))))
def negFactorDataPart11 : Table Int := (.fork (.fork (.leaf (1324509552186679477120325375380098)) (.leaf (-182125592606149674208750427018984))) (.fork (.leaf (186094861777363221784876201708367)) (.leaf (-577392777432335692813378596742100))))
def negFactorDataPart12 : Table Int := (.fork (.fork (.leaf (1610945706691731785653191817285965)) (.leaf (136044995652778229633225259121003))) (.fork (.leaf (2543790425765706184738450134283210)) (.leaf (2360959598319548186820171247049528))))
def negFactorDataPart13 : Table Int := (.fork (.fork (.leaf (-233245932924166075893770846821656)) (.leaf (-358973051830580662679639945894583))) (.fork (.leaf (-966322586758691783444133226457436)) (.leaf (-128669129126390390494309239503280))))
def negFactorDataPart14 : Table Int := (.fork (.fork (.leaf (-326208928276024494686571984675840)) (.leaf (1175493570017485358332327379623040))) (.fork (.leaf (117615688070743411759286411057327)) (.leaf (314215144353178990302650478031319))))
def negFactorDataPart15 : Table Int := (.fork (.fork (.leaf (730456063811751354069423615812331)) (.leaf (871070566108689432243892901667671))) (.fork (.leaf (-222131049308243483973488988141922)) (.leaf (573866459807186074120076732164917))))
def negFactorDataPart16 : Table Int := (.fork (.fork (.leaf (480924458014511272640374229492402)) (.leaf (829475613492060107919356574321061))) (.fork (.leaf (894099326074337195239768750708276)) (.leaf (-622283622828193217214327205162581))))
def negFactorDataPart17 : Table Int := (.fork (.fork (.fork negFactorDataPart9 negFactorDataPart10) (.fork negFactorDataPart11 negFactorDataPart12)) (.fork (.fork negFactorDataPart13 negFactorDataPart14) (.fork negFactorDataPart15 negFactorDataPart16)))
def negFactorDataTree : Table Int := (.fork negFactorDataPart8 negFactorDataPart17)
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*4+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-316220792534341704244097516682780)) (.leaf (-1506048456775888133251468658882756))) (.fork (.leaf (-192498000359818367889978565870437)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (1190993964283754441470698481312406)) (.leaf (514240152397839344545499174967141))) (.fork (.leaf (302078258496538779126721673725668)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart2 : Table Int := (.fork (.fork (.leaf (-1569666731292289459459473776439193)) (.leaf (1226670888998673880875050974640002))) (.fork (.leaf (284968361276766160620311767741030)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart3 : Table Int := (.fork (.fork (.leaf (-397458273690543346629230111400292)) (.leaf (3936086630568495413166607058520186))) (.fork (.leaf (2664748373372715598527208497942198)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart4 : Table Int := (.fork (.fork (.leaf (-615181414921837954148803122132742)) (.leaf (-334940426651502939418612245460213))) (.fork (.leaf (610857650250427558204775018151941)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart5 : Table Int := (.fork (.fork (.leaf (424774890207565755563215480887711)) (.leaf (635607559568028900499479164449152))) (.fork (.leaf (-4281891650216365445064890665746145)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart6 : Table Int := (.fork (.fork (.leaf (4152920914329016402582969208181)) (.leaf (-1594608005014515750661282125063110))) (.fork (.leaf (2042562604795174290833596054124054)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart7 : Table Int := (.fork (.fork (.leaf (3342592823737345168815023035411032)) (.leaf (680517644658948203215213538517052))) (.fork (.leaf (455941001771392993103574290467109)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart8 : Table Int := (.fork (.fork (.fork posFactorDataPart0 posFactorDataPart1) (.fork posFactorDataPart2 posFactorDataPart3)) (.fork (.fork posFactorDataPart4 posFactorDataPart5) (.fork posFactorDataPart6 posFactorDataPart7)))
def posFactorDataPart9 : Table Int := (.fork (.fork (.leaf (-2333754251401751623076046622423227)) (.leaf (108153388202172728790819872577397))) (.fork (.leaf (213047674231023518921899805651610)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart10 : Table Int := (.fork (.fork (.leaf (201873337524373384389234787169063)) (.leaf (1790731939971252088222771414792364))) (.fork (.leaf (797685668564620820352735495989152)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart11 : Table Int := (.fork (.fork (.leaf (1012071015650291664777054213794174)) (.leaf (3399100715443883387630039051477466))) (.fork (.leaf (-967563660783963253357977622603422)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart12 : Table Int := (.fork (.fork (.leaf (1251597592525963640120769971848412)) (.leaf (971067802201516169890631446681710))) (.fork (.leaf (-153458593240087982121822686065541)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart13 : Table Int := (.fork (.fork (.leaf (395920918925668815736917918262879)) (.leaf (-182732276686744898561890300196762))) (.fork (.leaf (-1893676704811345339118566710509768)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart14 : Table Int := (.fork (.fork (.leaf (603038393190473625976119040370284)) (.leaf (-390948517121498191176230234367092))) (.fork (.leaf (-529421522313638766406738305676237)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart15 : Table Int := (.fork (.fork (.leaf (527915293901272046437620127472778)) (.leaf (1005466494955590716109309041442680))) (.fork (.leaf (1597369257929224668111648808880136)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart16 : Table Int := (.fork (.fork (.leaf (541050416518515433396126406723718)) (.leaf (1477983869670590442385281166175610))) (.fork (.leaf (-795513320227186405086218683763469)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart17 : Table Int := (.fork (.fork (.fork posFactorDataPart9 posFactorDataPart10) (.fork posFactorDataPart11 posFactorDataPart12)) (.fork (.fork posFactorDataPart13 posFactorDataPart14) (.fork posFactorDataPart15 posFactorDataPart16)))
def posFactorDataPart18 : Table Int := (.fork (.fork (.leaf (-492678874775975755722895987680816)) (.leaf (-2370258853753200111699814090228740))) (.fork (.leaf (1518833054255976308369209385365239)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart19 : Table Int := (.fork (.fork (.leaf (-3552787782135245849800357561263211)) (.leaf (36641261299885891309154828614319))) (.fork (.leaf (-813374718594553837279477976944442)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart20 : Table Int := (.fork (.fork (.leaf (-1680283311754982085979044911196574)) (.leaf (254246995387683276096974924584148))) (.fork (.leaf (2433805525253288873933057457429364)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart21 : Table Int := (.fork (.fork (.leaf (-1237063864656714943995149332411903)) (.leaf (608006258175369335719132497116917))) (.fork (.leaf (-77209326378412382712915536118000)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart22 : Table Int := (.fork (.fork (.leaf (2513366363725058865699692498579903)) (.leaf (-1726020275427358163882609941019637))) (.fork (.leaf (-730068084844178507119478082791362)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart23 : Table Int := (.fork (.fork (.leaf (2272913360890143911429291847238079)) (.leaf (-1523558859548595362867235900570629))) (.fork (.leaf (-1644665983581173648639205813166715)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart24 : Table Int := (.fork (.fork (.leaf (213667070618631945423669696234124)) (.leaf (1366285361650852308620741557451548))) (.fork (.leaf (204023052865111496967492912632232)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart25 : Table Int := (.fork (.fork (.leaf (-2537189836784743745817067760713110)) (.leaf (2626517319064357814920992165641533))) (.fork (.leaf (-1110337817549687269052101926266797)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart26 : Table Int := (.fork (.fork (.fork posFactorDataPart18 posFactorDataPart19) (.fork posFactorDataPart20 posFactorDataPart21)) (.fork (.fork posFactorDataPart22 posFactorDataPart23) (.fork posFactorDataPart24 posFactorDataPart25)))
def posFactorDataPart27 : Table Int := (.fork (.fork (.leaf (1341744332824599224747190059471753)) (.leaf (540688842501305044892104657592694))) (.fork (.leaf (1793073699638165465098908504962401)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart28 : Table Int := (.fork (.fork (.leaf (-1395605312837081768574056646308754)) (.leaf (1713477160524630483804182117630158))) (.fork (.leaf (-2071793066055364556622314085220941)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart29 : Table Int := (.fork (.fork (.leaf (-2132554208573877758683664398931967)) (.leaf (-916554518876063189018924735644008))) (.fork (.leaf (1267662691497026578584667005747940)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart30 : Table Int := (.fork (.fork (.leaf (-1598329742352202045080072749320098)) (.leaf (358543278650263606731351641367407))) (.fork (.leaf (945404151329975893116535928719121)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart31 : Table Int := (.fork (.fork (.leaf (337550008380017005998836783083786)) (.leaf (-4335115488020662642437911315514875))) (.fork (.leaf (-2106632581818783582392441619947490)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart32 : Table Int := (.fork (.fork (.leaf (299455539313153995586385515166558)) (.leaf (-1843862025603899387580104305837059))) (.fork (.leaf (-2021034838005602706391342539773948)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart33 : Table Int := (.fork (.fork (.leaf (2373508606957593053895401916855396)) (.leaf (1671768680786801421437158054441296))) (.fork (.leaf (1743441382849862194995279636811965)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart34 : Table Int := (.fork (.fork (.leaf (-1066137053592880060900577724879039)) (.leaf (-1465781934410258887210132272989755))) (.fork (.leaf (2475386464486623818147232733345343)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart35 : Table Int := (.fork (.fork (.fork posFactorDataPart27 posFactorDataPart28) (.fork posFactorDataPart29 posFactorDataPart30)) (.fork (.fork posFactorDataPart31 posFactorDataPart32) (.fork posFactorDataPart33 posFactorDataPart34)))
def posFactorDataPart36 : Table Int := (.fork (.fork (.leaf (-962304293654416995392881729702119)) (.leaf (-1348234264264859208382706567135754))) (.fork (.leaf (-1542093600313893846009270348585371)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart37 : Table Int := (.fork (.fork (.leaf (-163810689623311443012378284178326)) (.leaf (3166638184486035712909829011494046))) (.fork (.leaf (368215655844502842446079856525767)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart38 : Table Int := (.fork (.fork (.leaf (-130106938791392281603966195807015)) (.leaf (-1069469763958778713414460940988377))) (.fork (.leaf (-999246324206853141770637270534800)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart39 : Table Int := (.fork (.fork (.leaf (-426080158920457717256745745637277)) (.leaf (1831507565094371574213972514323758))) (.fork (.leaf (-76285854254327056816286680298518)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart40 : Table Int := (.fork (.fork (.leaf (4253879555116042837582973443378854)) (.leaf (-237432410539263100269567543117545))) (.fork (.leaf (-46894703883793526847066553061789)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart41 : Table Int := (.fork (.fork (.leaf (1106281427989010532087845708194529)) (.leaf (696107074301845999522831967750349))) (.fork (.leaf (446555276677745405785315305916307)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart42 : Table Int := (.fork (.fork (.leaf (-1336654549690084737539395259458653)) (.leaf (975870326073664653005971834270753))) (.fork (.leaf (-446027658946720687003654818646336)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart43 : Table Int := (.fork (.fork (.leaf (-254244496090894812326350881968555)) (.leaf (-1083790929544600813341418820812660))) (.fork (.leaf (210431925409191059923311511472412)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart44 : Table Int := (.fork (.fork (.fork posFactorDataPart36 posFactorDataPart37) (.fork posFactorDataPart38 posFactorDataPart39)) (.fork (.fork posFactorDataPart40 posFactorDataPart41) (.fork posFactorDataPart42 posFactorDataPart43)))
def posFactorDataPart45 : Table Int := (.fork (.fork (.leaf (2117730843112096641139697700295938)) (.leaf (-322353043864771106610084346462037))) (.fork (.leaf (477386266169742356551471756713019)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart46 : Table Int := (.fork (.fork (.leaf (804935590332379065230060834487084)) (.leaf (253429510354850268833834569759675))) (.fork (.leaf (93954224601429127780034610502536)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart47 : Table Int := (.fork (.fork (.leaf (-3605216567787054417281881389557099)) (.leaf (483359927933266161079318577877177))) (.fork (.leaf (-494897633865920099041397121063726)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart48 : Table Int := (.fork (.fork (.leaf (3788675037068400030690971042465239)) (.leaf (1050905024243128498488776352429520))) (.fork (.leaf (-526992433470983435067958403757625)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart49 : Table Int := (.fork (.fork (.leaf (-1498929155111086161425379870295954)) (.leaf (5424435710983433241700332363054621))) (.fork (.leaf (812371058821368521670986296429644)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart50 : Table Int := (.fork (.fork (.leaf (826195312515093838182032244853648)) (.leaf (-2644714438535981227467322621329112))) (.fork (.leaf (-151316780866251428861725112612324)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart51 : Table Int := (.fork (.fork (.leaf (-753091959999225774965705502492171)) (.leaf (303530842733183693658708716299833))) (.fork (.leaf (619017842719035555740792026215928)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart52 : Table Int := (.fork (.fork (.leaf (-2210533709759138716532101026753281)) (.leaf (468119599627701609855462959080457))) (.fork (.leaf (1813484239699189364688242217038041)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart53 : Table Int := (.fork (.fork (.fork posFactorDataPart45 posFactorDataPart46) (.fork posFactorDataPart47 posFactorDataPart48)) (.fork (.fork posFactorDataPart49 posFactorDataPart50) (.fork posFactorDataPart51 posFactorDataPart52)))
def posFactorDataPart54 : Table Int := (.fork (.fork (.leaf (1382271622803701534463095782373796)) (.leaf (-2793593951844825583358205671869125))) (.fork (.leaf (-1537752979541647475714163348489513)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart55 : Table Int := (.fork (.fork (.leaf (5467872831754142350900188767982066)) (.leaf (-1364181416835013702747026486749027))) (.fork (.leaf (2054767314608041481013540965511918)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart56 : Table Int := (.fork (.fork (.leaf (2003931002441534988264323193823630)) (.leaf (-173518438493176464105108861267263))) (.fork (.leaf (-290256904673791431652698460951299)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart57 : Table Int := (.fork (.fork (.leaf (555115001102999860797923499116120)) (.leaf (1539201738093201329237564787802644))) (.fork (.leaf (3002351954629381304408813559217147)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart58 : Table Int := (.fork (.fork (.leaf (2849912646164860881302510640846999)) (.leaf (495547540531542508482628798258504))) (.fork (.leaf (-2384611891686376226629254428702751)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart59 : Table Int := (.fork (.fork (.leaf (-2611454998848402013898211352535828)) (.leaf (2029441468947939455169897388524624))) (.fork (.leaf (2739023490816155799243381820035533)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart60 : Table Int := (.fork (.fork (.leaf (-884900397095092466717244626956825)) (.leaf (-1251333606768452859651016768084622))) (.fork (.leaf (-1131594699462837884298037697763311)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart61 : Table Int := (.fork (.fork (.leaf (-2293001108761030043587054099339955)) (.leaf (3552993002712094199430976251148431))) (.fork (.leaf (1815616733917144308273843548887006)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart62 : Table Int := (.fork (.fork (.fork posFactorDataPart54 posFactorDataPart55) (.fork posFactorDataPart56 posFactorDataPart57)) (.fork (.fork posFactorDataPart58 posFactorDataPart59) (.fork posFactorDataPart60 posFactorDataPart61)))
def posFactorDataPart63 : Table Int := (.fork (.fork (.leaf (2179966988065797003225310978203911)) (.leaf (-1571175497234034810268356691636223))) (.fork (.leaf (-3224109116332506177169470538308858)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart64 : Table Int := (.fork (.fork (.leaf (-1736670090963703355760828381350129)) (.leaf (3334642420923326747571759688266007))) (.fork (.leaf (-2092317976674097998629423981588150)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart65 : Table Int := (.fork (.fork (.leaf (1317426601161239468155708688927496)) (.leaf (980957660916851117830624892546373))) (.fork (.leaf (1649734952131259484005908696853238)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart66 : Table Int := (.fork (.fork (.leaf (10780054600092659699945769683520)) (.leaf (379713617143680849092528267209720))) (.fork (.leaf (3719915907090735834830068470711649)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart67 : Table Int := (.fork (.fork (.leaf (638652784277178752862289956554908)) (.leaf (-1771630693078737402500133090847577))) (.fork (.leaf (-478911116068086264871812274634403)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart68 : Table Int := (.fork (.fork (.leaf (-357925322987345410206727840345559)) (.leaf (-987658485233011780149931798720845))) (.fork (.leaf (-1089079543446301026919649265735143)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart69 : Table Int := (.fork (.fork (.leaf (-2271955097358109067996190925851912)) (.leaf (390893279265066016432234343478458))) (.fork (.leaf (-1825058878557490038273369212298240)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart70 : Table Int := (.fork (.fork (.leaf (218133960415840010909506885670544)) (.leaf (-530619854413609177257291644737290))) (.fork (.leaf (-43064443993275404061152319044454)) (.leaf (-530619854413609177257291644737290))))
def posFactorDataPart71 : Table Int := (.fork (.fork (.fork posFactorDataPart63 posFactorDataPart64) (.fork posFactorDataPart65 posFactorDataPart66)) (.fork (.fork posFactorDataPart67 posFactorDataPart68) (.fork posFactorDataPart69 posFactorDataPart70)))
def posFactorDataPart72 : Table Int := (.fork (.fork (.fork posFactorDataPart8 posFactorDataPart17) (.fork posFactorDataPart26 posFactorDataPart35)) (.fork (.fork posFactorDataPart44 posFactorDataPart53) (.fork posFactorDataPart62 posFactorDataPart71)))
def posFactorDataTree : Table Int := posFactorDataPart72
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*12+j)
noncomputable def price : ℝ := ((27359341:ℝ)/33554432)
noncomputable def value : ℝ := ((-228185954125697405174697753982656176991865799694574190951506220987637:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
def test (i : Nat) := decide (rowError 16 15 4 12 (priced task cost2 33554432 27359341 174224571863520493293247799005065324265472)
  negFactor posFactor (-36169492038944218461370773883656825650499580367812352980343234737746) i≤(45539233297611162290563366879321695))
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
    task cost overhead (2:Fin 3) base 33554432 27359341 174224571863520493293247799005065324265472 5192296858534827628530496329220096 (-36169492038944218461370773883656825650499580367812352980343234737746) 45539233297611162290563366879321695 negFactor posFactor 93288293449307943306461444036659729489131447023285811658210181145137
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 4 row0d4 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((27359341:Int):ℝ)/((33554432:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead2_eq,value] : value≤_).trans e

end SpectralMenus.Dense16R4S3Seed5100K2E1S2
