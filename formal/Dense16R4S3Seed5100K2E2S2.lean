import Dense16R4S3Seed5100K2Data

namespace SpectralMenus.Dense16R4S3Seed5100K2E2S2
open PackedBand PackedTrace PivotBox ArchiveModel IntegerDual Dense16R4S3Seed5100K2Data
set_option maxHeartbeats 0
set_option maxRecDepth 12000
def negFactorDataPart0 : Table Int := (.fork (.fork (.leaf (-1023899191021858485245412266498255)) (.leaf (2245632883430964997185960936252084))) (.fork (.leaf (487238678142126480277410756176990)) (.leaf (-3094558193280279996256712383608365))))
def negFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-1837496230497462697533195489948324)) (.leaf (-1972075918221281853738757870821365))) (.fork (.leaf (-1539935475289501679835267333732735)) (.leaf (-1697657906510256059676502862170537))))
def negFactorDataPart2 : Table Int := (.fork (.fork (.leaf (848783283458310331075899741043528)) (.leaf (705333121303242038412401213060572))) (.fork (.leaf (3134760970451682693942052123649792)) (.leaf (2547804546846484192998649216881737))))
def negFactorDataPart3 : Table Int := (.fork (.fork (.leaf (71828779532176240975110492563336)) (.leaf (1177965047656529900156338692528115))) (.fork (.leaf (-729239057194559527161213222326491)) (.leaf (1015757360472264292928570349731571))))
def negFactorDataPart4 : Table Int := (.fork (.fork (.leaf (-93038368785015776978580338652044)) (.leaf (76714112966041117463201611261450))) (.fork (.leaf (-671121180504904086012753425644753)) (.leaf (301742028678400230918678545900546))))
def negFactorDataPart5 : Table Int := (.fork (.fork (.leaf (-918995445519812365208498537135485)) (.leaf (-612733954773828519308448131379634))) (.fork (.leaf (-1675029306923715120356051739065814)) (.leaf (202589966841154184237089878605671))))
def negFactorDataPart6 : Table Int := (.fork (.fork (.leaf (2117308958810896317920902161386734)) (.leaf (350258853169763208718814958211288))) (.fork (.leaf (-1216989136987880437056030679281533)) (.leaf (-553291200264528332791562453522482))))
def negFactorDataPart7 : Table Int := (.fork (.fork (.leaf (2510844524213719297882456037153267)) (.leaf (166665732394968999187360365291925))) (.fork (.leaf (511812423782007500335047432070566)) (.leaf (-947350014227391957698329928017005))))
def negFactorDataPart8 : Table Int := (.fork (.fork (.fork negFactorDataPart0 negFactorDataPart1) (.fork negFactorDataPart2 negFactorDataPart3)) (.fork (.fork negFactorDataPart4 negFactorDataPart5) (.fork negFactorDataPart6 negFactorDataPart7)))
def negFactorDataPart9 : Table Int := (.fork (.fork (.leaf (-190248712689554212608020601675206)) (.leaf (-1690166538729943871081256048391598))) (.fork (.leaf (23627828677304209221238538556080)) (.leaf (755836300406903698283606373682081))))
def negFactorDataPart10 : Table Int := (.fork (.fork (.leaf (-167552995231481230008244927678070)) (.leaf (-145035034151598588688787184813764))) (.fork (.leaf (-2810823593844468636824696598032520)) (.leaf (659162925166291435808754878362967))))
def negFactorDataPart11 : Table Int := (.fork (.fork (.leaf (-1056614607425963105951114418648943)) (.leaf (-230321575714791779062429103876672))) (.fork (.leaf (322271825118089535800677145399563)) (.leaf (1197724491808592418332297560911950))))
def negFactorDataPart12 : Table Int := (.fork (.fork (.leaf (-1053748088159099616059561265085004)) (.leaf (-350185633244212272638277696420393))) (.fork (.leaf (-3141560006373849663710138623387950)) (.leaf (-2638880220274948654498310335122231))))
def negFactorDataPart13 : Table Int := (.fork (.fork (.leaf (-513504115710733458774863910454057)) (.leaf (-49172566826096088699248328062374))) (.fork (.leaf (-913403154990654141483462192567496)) (.leaf (407255790374529448396072594595221))))
def negFactorDataPart14 : Table Int := (.fork (.fork (.leaf (-246663002218959493754364976246142)) (.leaf (1320039436791918745430109853636120))) (.fork (.leaf (527131952724782476266023519666803)) (.leaf (708426747265538362608937117440547))))
def negFactorDataPart15 : Table Int := (.fork (.fork (.leaf (403914981187810136217271714164406)) (.leaf (253959587064948708203149416968911))) (.fork (.leaf (334342689215583232884923557111196)) (.leaf (1205243044577791915594044036975198))))
def negFactorDataPart16 : Table Int := (.fork (.fork (.leaf (194264247295106791437875049431469)) (.leaf (736621992363438515639144816685121))) (.fork (.leaf (16369856453515649992952131937627)) (.leaf (-55270498872648608786811530491403))))
def negFactorDataPart17 : Table Int := (.fork (.fork (.fork negFactorDataPart9 negFactorDataPart10) (.fork negFactorDataPart11 negFactorDataPart12)) (.fork (.fork negFactorDataPart13 negFactorDataPart14) (.fork negFactorDataPart15 negFactorDataPart16)))
def negFactorDataTree : Table Int := (.fork negFactorDataPart8 negFactorDataPart17)
def negFactorData := negFactorDataTree.get

def negFactor (i j : Nat) : Int := negFactorData (i*4+j)
def posFactorDataPart0 : Table Int := (.fork (.fork (.leaf (745903727661320886115128805439908)) (.leaf (2181642517007903125452550708760721))) (.fork (.leaf (-1298015509059067806700652006653066)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart1 : Table Int := (.fork (.fork (.leaf (-3452490273217397569497879966430161)) (.leaf (3156235705712824235076508085185461))) (.fork (.leaf (166667164525796684441748026133409)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart2 : Table Int := (.fork (.fork (.leaf (-1615290974425122650552921912571285)) (.leaf (-446719118716408637241216957527549))) (.fork (.leaf (-899079252641178984625237280150464)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart3 : Table Int := (.fork (.fork (.leaf (649195866707230566044846192452293)) (.leaf (-3657496226119681958210028555266586))) (.fork (.leaf (1378006500377353663547652579000358)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart4 : Table Int := (.fork (.fork (.leaf (3405333370420075738979814884695531)) (.leaf (-1366368418820084693868884613797979))) (.fork (.leaf (144928188667700647348197314032294)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart5 : Table Int := (.fork (.fork (.leaf (1612738734267281639854265602810008)) (.leaf (242940954530954731767198352568974))) (.fork (.leaf (4733805302273659539159886788563478)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart6 : Table Int := (.fork (.fork (.leaf (247967874979008486980960027354652)) (.leaf (2225266609004694953111807239828779))) (.fork (.leaf (1877283876261536709207355167130886)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart7 : Table Int := (.fork (.fork (.leaf (-2945620015707778828228124067106520)) (.leaf (847388416143175148933830837860785))) (.fork (.leaf (730461702060849166253276477718058)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart8 : Table Int := (.fork (.fork (.fork posFactorDataPart0 posFactorDataPart1) (.fork posFactorDataPart2 posFactorDataPart3)) (.fork (.fork posFactorDataPart4 posFactorDataPart5) (.fork posFactorDataPart6 posFactorDataPart7)))
def posFactorDataPart9 : Table Int := (.fork (.fork (.leaf (1273812046452075668747544770160785)) (.leaf (88753854705450427132447144254864))) (.fork (.leaf (-1691751979947946815783576666446962)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart10 : Table Int := (.fork (.fork (.leaf (-163579741401097118182184986222274)) (.leaf (-2187627088475097680758226958616388))) (.fork (.leaf (-6428495036549804431614701337888)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart11 : Table Int := (.fork (.fork (.leaf (-2143556628804148292486309061479461)) (.leaf (972553826079252677226383778363549))) (.fork (.leaf (170359827720101217374940536205198)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart12 : Table Int := (.fork (.fork (.leaf (3501027710250517299052344526724187)) (.leaf (-1115406499186946473241639317063494))) (.fork (.leaf (306778352562656715431244346047009)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart13 : Table Int := (.fork (.fork (.leaf (537137989098625077539207144715565)) (.leaf (2754474497054076892036950490991409))) (.fork (.leaf (-2037254986533137409319060462525301)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart14 : Table Int := (.fork (.fork (.leaf (-1619715979949444504023512195548369)) (.leaf (-1982487617815394679478141297783150))) (.fork (.leaf (1104176150569412056389644428294631)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart15 : Table Int := (.fork (.fork (.leaf (49855468970762493655973169786873)) (.leaf (-753883599354277973764992377899382))) (.fork (.leaf (-1828763759251582140586682683572709)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart16 : Table Int := (.fork (.fork (.leaf (980285419674311570219319773126268)) (.leaf (-432709993454739507882792846229864))) (.fork (.leaf (2718060874115092664969173705163215)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart17 : Table Int := (.fork (.fork (.fork posFactorDataPart9 posFactorDataPart10) (.fork posFactorDataPart11 posFactorDataPart12)) (.fork (.fork posFactorDataPart13 posFactorDataPart14) (.fork posFactorDataPart15 posFactorDataPart16)))
def posFactorDataPart18 : Table Int := (.fork (.fork (.leaf (-605277866555082534395352112259458)) (.leaf (3855465576583695257600985927923284))) (.fork (.leaf (2533382069712517306698357645396470)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart19 : Table Int := (.fork (.fork (.leaf (5493982382262513623805936606240366)) (.leaf (-1531360197593507310915913619917997))) (.fork (.leaf (849660764496937665258189275794833)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart20 : Table Int := (.fork (.fork (.leaf (-758845324505500167921619171360633)) (.leaf (533788548435134373851088320382690))) (.fork (.leaf (-3107998522261377610403610407745307)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart21 : Table Int := (.fork (.fork (.leaf (1323444479899039670992031882559473)) (.leaf (-442209729809877715109390402943706))) (.fork (.leaf (29460677047315545218128376625729)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart22 : Table Int := (.fork (.fork (.leaf (-4359335269055602299175828391327351)) (.leaf (-978875550208237650825750742575517))) (.fork (.leaf (1154519096967541239928011558449645)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart23 : Table Int := (.fork (.fork (.leaf (2485136962760209742316950378854648)) (.leaf (1358175515328068099224126611097106))) (.fork (.leaf (2974222318608740747468101085898236)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart24 : Table Int := (.fork (.fork (.leaf (-754956332404206696211481456067797)) (.leaf (-860595027719077976107928069169514))) (.fork (.leaf (-1366765259004165675107279314626032)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart25 : Table Int := (.fork (.fork (.leaf (3809697285461625060211865410063252)) (.leaf (3238814679671083890763043477221207))) (.fork (.leaf (-161080593092587302902629813418609)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart26 : Table Int := (.fork (.fork (.fork posFactorDataPart18 posFactorDataPart19) (.fork posFactorDataPart20 posFactorDataPart21)) (.fork (.fork posFactorDataPart22 posFactorDataPart23) (.fork posFactorDataPart24 posFactorDataPart25)))
def posFactorDataPart27 : Table Int := (.fork (.fork (.leaf (1886912356259675268244598381417500)) (.leaf (-120585996141827857714514779764678))) (.fork (.leaf (-2193517181838221915821894661688191)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart28 : Table Int := (.fork (.fork (.leaf (2221293169608647864602937139546136)) (.leaf (-2318337512569846902355478076951743))) (.fork (.leaf (-2037571450435741244197582973601511)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart29 : Table Int := (.fork (.fork (.leaf (2943727804697030064621389015356436)) (.leaf (-1511500801223820380045307969114221))) (.fork (.leaf (-2367209552459586190373060336831747)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart30 : Table Int := (.fork (.fork (.leaf (-3334840618941426536783881420573848)) (.leaf (869155398144049892644259238285403))) (.fork (.leaf (-2956426307766627352454158209333963)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart31 : Table Int := (.fork (.fork (.leaf (-1273858461419258127867479041906093)) (.leaf (4581559071328684784106807201599340))) (.fork (.leaf (-2219390135551616371218474994969451)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart32 : Table Int := (.fork (.fork (.leaf (-1026541240597905852186144097004600)) (.leaf (-994894377163999774495695747075921))) (.fork (.leaf (1125686112481879848754199543748514)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart33 : Table Int := (.fork (.fork (.leaf (2410308821689658259040131502893676)) (.leaf (-740402558514426037477121322086026))) (.fork (.leaf (-2668994474155042016994738529507347)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart34 : Table Int := (.fork (.fork (.leaf (129188219657443641267883579634818)) (.leaf (1574849763343404393264842152466371))) (.fork (.leaf (2003619445459134848407915155574523)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart35 : Table Int := (.fork (.fork (.fork posFactorDataPart27 posFactorDataPart28) (.fork posFactorDataPart29 posFactorDataPart30)) (.fork (.fork posFactorDataPart31 posFactorDataPart32) (.fork posFactorDataPart33 posFactorDataPart34)))
def posFactorDataPart36 : Table Int := (.fork (.fork (.leaf (515400324167345349146227336262719)) (.leaf (2903842849655688888848372936800022))) (.fork (.leaf (1184419224430441167337860230870827)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart37 : Table Int := (.fork (.fork (.leaf (-1817821984592398004974758016861702)) (.leaf (-1464597982182214444461045770499781))) (.fork (.leaf (202119055914144420938493576115790)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart38 : Table Int := (.fork (.fork (.leaf (-2502463666159990434111396660879018)) (.leaf (1916434503839142251997256704770981))) (.fork (.leaf (1139932780266312205278896227919805)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart39 : Table Int := (.fork (.fork (.leaf (335307754220163888392891170393503)) (.leaf (-3269483603472706487071315837074362))) (.fork (.leaf (3650355577485218208951208503368852)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart40 : Table Int := (.fork (.fork (.leaf (-4179986763556013565078271670492184)) (.leaf (108267269407924783457482022660789))) (.fork (.leaf (23514559924116355843346992663289)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart41 : Table Int := (.fork (.fork (.leaf (-938871792128701744524321645221846)) (.leaf (-279528644232556014686502002162218))) (.fork (.leaf (758990269766753365886668561933813)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart42 : Table Int := (.fork (.fork (.leaf (372300197103486052323434374977691)) (.leaf (-435700925100301802846921850676517))) (.fork (.leaf (2684011795503553461203648165744738)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart43 : Table Int := (.fork (.fork (.leaf (-1091046198765917383057605857136127)) (.leaf (293045315705970920407668001234214))) (.fork (.leaf (-527803541647360510659707443429848)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart44 : Table Int := (.fork (.fork (.fork posFactorDataPart36 posFactorDataPart37) (.fork posFactorDataPart38 posFactorDataPart39)) (.fork (.fork posFactorDataPart40 posFactorDataPart41) (.fork posFactorDataPart42 posFactorDataPart43)))
def posFactorDataPart45 : Table Int := (.fork (.fork (.leaf (-3736563133640319336900591348234801)) (.leaf (-196441685953676112496302233140682))) (.fork (.leaf (-838895607712439574652691342485590)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart46 : Table Int := (.fork (.fork (.leaf (-157728933058793415921578606450065)) (.leaf (-993797993412569408167049234446571))) (.fork (.leaf (1152791635731508998149997371120913)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart47 : Table Int := (.fork (.fork (.leaf (3110978810102275557149896238382496)) (.leaf (2300568696710906619630337282766745))) (.fork (.leaf (-298229952074958423440361218203648)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart48 : Table Int := (.fork (.fork (.leaf (-1461413447177488051110245383680594)) (.leaf (538645388465503296542375371979780))) (.fork (.leaf (1538557342005346613525741477454764)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart49 : Table Int := (.fork (.fork (.leaf (1091125661846609872757818746162827)) (.leaf (-7146710384191416905257312047435443))) (.fork (.leaf (-2499459452080262396211645476258854)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart50 : Table Int := (.fork (.fork (.leaf (-1833507312896179444639119556402205)) (.leaf (593050413098609437772000655350645))) (.fork (.leaf (-189709951940590101164038842588412)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart51 : Table Int := (.fork (.fork (.leaf (1274060173727354733680661131979050)) (.leaf (207843617126811067505488745021902))) (.fork (.leaf (-2303653882994236273376025300041975)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart52 : Table Int := (.fork (.fork (.leaf (1021489673344567748708108885679948)) (.leaf (95172781589253068260525482919624))) (.fork (.leaf (-1056276996007330183513043186958933)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart53 : Table Int := (.fork (.fork (.fork posFactorDataPart45 posFactorDataPart46) (.fork posFactorDataPart47 posFactorDataPart48)) (.fork (.fork posFactorDataPart49 posFactorDataPart50) (.fork posFactorDataPart51 posFactorDataPart52)))
def posFactorDataPart54 : Table Int := (.fork (.fork (.leaf (926026840004272963343039202331801)) (.leaf (-3225919192909621875390269957884336))) (.fork (.leaf (-2269409959001670943352491692301824)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart55 : Table Int := (.fork (.fork (.leaf (7386756372623385487469426209076222)) (.leaf (-721029711542608739404145648881242))) (.fork (.leaf (1638359515986802020854212032702736)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart56 : Table Int := (.fork (.fork (.leaf (2071151741714613848576549741973260)) (.leaf (-345059511902702710610550948365012))) (.fork (.leaf (746861217664413664347964962946622)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart57 : Table Int := (.fork (.fork (.leaf (193622700632247204234226719781467)) (.leaf (2172154875463053756505721804696893))) (.fork (.leaf (4179142949193804817591147857032401)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart58 : Table Int := (.fork (.fork (.leaf (3886303560494980154899362291402149)) (.leaf (2356484875086848021990292817269181))) (.fork (.leaf (-1732262900134798531564646345297171)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart59 : Table Int := (.fork (.fork (.leaf (-3120398644877060611737310352668198)) (.leaf (3336947930582420617759243061035353))) (.fork (.leaf (5124261754617652567617000559753306)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart60 : Table Int := (.fork (.fork (.leaf (-1291490832721114181035474823080345)) (.leaf (-1847139227642644592612449174848122))) (.fork (.leaf (-1036255021236283891466997914184127)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart61 : Table Int := (.fork (.fork (.leaf (-3302978589712011879071170420863461)) (.leaf (4027865518046289771556982120121148))) (.fork (.leaf (773129807208954315657174953728884)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart62 : Table Int := (.fork (.fork (.fork posFactorDataPart54 posFactorDataPart55) (.fork posFactorDataPart56 posFactorDataPart57)) (.fork (.fork posFactorDataPart58 posFactorDataPart59) (.fork posFactorDataPart60 posFactorDataPart61)))
def posFactorDataPart63 : Table Int := (.fork (.fork (.leaf (820706083602994942688525927703209)) (.leaf (-1603359871207631048132219265344019))) (.fork (.leaf (-5241051564764684296695072099152865)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart64 : Table Int := (.fork (.fork (.leaf (-1142374806874267786934896538033056)) (.leaf (4805296026363091687299005964324444))) (.fork (.leaf (-4022676012983866021377326038991740)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart65 : Table Int := (.fork (.fork (.leaf (1483588724079685481112808323888937)) (.leaf (-297822755563363670341543883917876))) (.fork (.leaf (688035251157810508347860144141902)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart66 : Table Int := (.fork (.fork (.leaf (1002176670959936180334806744955713)) (.leaf (1280595971076626963439850851326599))) (.fork (.leaf (5406052474884669958731819780688729)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart67 : Table Int := (.fork (.fork (.leaf (225146821898212875187345560574621)) (.leaf (-2177938872964343790122592379962206))) (.fork (.leaf (-841093168005093060736725856767180)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart68 : Table Int := (.fork (.fork (.leaf (-1163250335204381408451332187694777)) (.leaf (611004434386871291854973451211307))) (.fork (.leaf (-1214096866884963515878937575131507)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart69 : Table Int := (.fork (.fork (.leaf (-2365317326702744629346041636818619)) (.leaf (-264071091994243818905722653556010))) (.fork (.leaf (-2924252702482104593129264557294386)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart70 : Table Int := (.fork (.fork (.leaf (244232042818127917282200796782052)) (.leaf (44392459933560383995063750133591))) (.fork (.leaf (-358175829061461792759304926069115)) (.leaf (44392459933560383995063750133591))))
def posFactorDataPart71 : Table Int := (.fork (.fork (.fork posFactorDataPart63 posFactorDataPart64) (.fork posFactorDataPart65 posFactorDataPart66)) (.fork (.fork posFactorDataPart67 posFactorDataPart68) (.fork posFactorDataPart69 posFactorDataPart70)))
def posFactorDataPart72 : Table Int := (.fork (.fork (.fork posFactorDataPart8 posFactorDataPart17) (.fork posFactorDataPart26 posFactorDataPart35)) (.fork (.fork posFactorDataPart44 posFactorDataPart53) (.fork posFactorDataPart62 posFactorDataPart71)))
def posFactorDataTree : Table Int := posFactorDataPart72
def posFactorData := posFactorDataTree.get

def posFactor (i j : Nat) : Int := posFactorData (i*12+j)
noncomputable def price : ℝ := ((2:ℝ)/1)
noncomputable def value : ℝ := ((-160064153451829116333293816543929155901183830312216834326689817055831:ℝ)/26959946667150639794667015087019630673637144422540572481103610249216)
def test (i : Nat) := decide (rowError 16 15 4 12 (priced task cost2 1 2 5846006549323611672814739330865132078623730171904)
  negFactor posFactor (-19445644820014646088311924682885416313053489322165621652935097944529) i≤(51451991509121595920695176411321286))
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
    task cost overhead (2:Fin 3) base 1 2 5846006549323611672814739330865132078623730171904 5192296858534827628530496329220096 (-19445644820014646088311924682885416313053489322165621652935097944529) 51451991509121595920695176411321286 negFactor posFactor 106271381693537691272845810191841900557262072323364795170021767109627
    (by decide) (by decide) (by decide) (by decide) (fun i hi => of_decide_eq_true (block_sound test 0 4 row0d4 i (Nat.zero_le _) hi))
    (by decide) P
  have eqp : ((2:Int):ℝ)/((1:Int):ℝ)=price := by norm_num [price]
  rw [eqp] at e
  exact (by norm_num [price,overhead2_eq,value] : value≤_).trans e

end SpectralMenus.Dense16R4S3Seed5100K2E2S2
