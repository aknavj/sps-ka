# 30. Zdroje a záznam signálu ve sdělovací technice

> **Téma:** Elektroakustické měniče (typy a charakteristiky mikrofonů, reproduktorů a sluchátek) a principy analogového i digitálního záznamu signálu (magnetický, optický a polovodičový záznam).

## 1. Elektroakustické měniče – mikrofony

**Mikrofon** je elektroakustický měnič, který přeměňuje akustickou energii (zvukové vlnění / změny akustického tlaku) na elektrický nízkofrekvenční signál.

### 1.1 Základní parametry mikrofonů

- **Citlivost:** Udává velikost výstupního napětí naprázdno při standardním akustickém tlaku $1\text{ Pa}$ (dříve $1\,\mu\text{bar} = 0{,}1\text{ Pa}$) a kmitočtu $1\text{ kHz}$. Vyjadřuje se v $\text{mV/Pa}$ (příp. $\text{mV}/\mu\text{bar}$ nebo v $\text{dB}$).
- **Amplitudová kmitočtová charakteristika:** Závislost citlivosti (výstupního napětí) na kmitočtu v akustickém pásmu ($20\text{ Hz}\text{–}20\text{ kHz}$). Pro věrný záznam má být co nejvyrovnanější; u vokálních mikrofonů bývá mírné zdůraznění v pásmu prezence ($3\text{–}8\text{ kHz}$) pro lepší srozumitelnost.

![Amplitudová kmitočtová charakteristika mikrofonu](obrazky/30-obr-01.png)

- **Směrová charakteristika:** Vyjadřuje závislost citlivosti mikrofonu na úhlu dopadu zvukové vlny:
  - *a) kulová (všesměrová)* – snímá zvuk rovnoměrně ze všech směrů ($360^\circ$),
  - *b) kardioidní (ledvinová)* – nejvyšší citlivost zepředu ($0^\circ$), silné potlačení zezadu ($180^\circ$) $\Rightarrow$ omezuje akustickou zpětnou vazbu na pódiích,
  - *c) osmičková (dvousměrová)* – snímá zepředu i zezadu ($0^\circ, 180^\circ$), potlačuje zvuky z boků ($90^\circ, 270^\circ$).

![Základní směrové charakteristiky mikrofonů: a) kulová, b) kardioidní (ledvinová), c) osmičková](obrazky/30-obr-02.png)

- **Mezní akustický tlak (Max SPL):** Maximální hodnota sinusového akustického tlaku, při kterém harmonické zkreslení výstupního napětí dosáhne stanovené meze (obvykle $1\,\%$, příp. $0{,}5\,\%$).
- **Vnitřní impedance ($Z_i$):** Poměr výstupního napětí mikrofonu naprázdno k výstupnímu proudu nakrátko (nízkoimpedanční studiové mikrofony $150\text{–}600\,\Omega$ umožňují dlouhé symetrické kabely; vysokoimpedanční řádově $\text{k}\Omega$ až $\text{M}\Omega$).
- **Vlastní šum a dynamický rozsah.**

### 1.2 Rozdělení mikrofonů podle akustického působení

- **Tlakové mikrofony (gradientní nultého řádu):**
  - Zvuk působí pouze na přední stranu membrány (zadní prostor je uzavřen).
  - Výstupní napětí je úměrné okamžitému **akustickému tlaku**.
  - Směrová charakteristika je **kulová**; lze použít libovolný typ elektroakustického měniče.
- **Gradientní mikrofony prvního řádu (tlakově gradientní):**
  - Zvuk působí na obě strany membrány.
  - Výstupní napětí je úměrné **rozdílu (gradientu) akustických tlaků** ve dvou blízkých místech akustického pole.
  - Základní směrová charakteristika je **osmičková** (kombinací tlakového a gradientního principu vzniká **kardioidní** charakteristika). Používají např. elektrostatické měniče.
- **Rychlostní mikrofony:**
  - Výstupní napětí je úměrné **akustické rychlosti** částic vzduchu.
  - Mají **osmičkovou** charakteristiku (typicky elektrodynamické páskové měniče).

### 1.3 Konstrukční provedení mikrofonů

| Typ mikrofonu | Princip činnosti | Vlastnosti a typické použití |
| :--- | :--- | :--- |
| **Elektrodynamický cívkový** | V kruhové vzduchové mezeře permanentního magnetu (mezi pólovými nástavci a trnem) se pohybuje kmitací cívka spojená s lehkou, na okrajích zvlněnou membránou. Pohybem cívky v magnetickém poli se indukuje napětí. | Mechanicky velmi odolný, nepotřebuje napájení, snese velký akustický tlak; pódia, zpěv, ozvučování nástrojů (např. Shure SM58). |
| **Elektrodynamický páskový** | Funkci membrány i vodiče, ve kterém se v magnetickém poli indukuje napětí, zastává tenký příčně zvlněný hliníkový pásek. | Velmi jemná a vyrovnaná charakteristika, osmičková směrovost, nízké napětí (vyžaduje vestavěný transformátor), choulostivý na vítr; nahrávací studia. |
| **Kondenzátorový (elektrostatický)** | Tenká pozlacená plastová (mylarová) membrána napnutá na kovovém rámečku ve vzdálenosti cca $10\text{–}30\,\mu\text{m}$ od pevné zadní elektrody tvoří deskový kondenzátor. Kmitání membrány mění jeho kapacitu a při stálém polarizačním náboji vzniká napětí. | Vynikající kmitočtová charakteristika a citlivost, rychlá odezva na přechodové děje. Vyžaduje **polarizační a fantomové napájení** ($+48\text{ V}$) a vestavěný předzesilovač FET; nahrávací studia, měřicí technika. |
| **Elektretový** | Varianta kondenzátorového mikrofonu, kde polarizační elektrické pole zajišťuje trvale nabitá dielektrická vrstva – **elektret** (odpadá vysoké polarizační napětí; stačí $1{,}5\text{–}5\text{ V}$ pro integrovaný FET předzesilovač). | Miniaturní rozměry, nízká cena, dobrá kvalita; mobilní telefony, notebooky, diktafony, kamery, náhlavní soupravy. |
| **Piezoelektrický (krystalový)** | Kmitání membrány mechanicky deformuje piezoelektrický výbrus (krystal / keramiku), čímž vzniká elektrické napětí. | Velké výstupní napětí a vysoká impedance, ale horší kmitočtová charakteristika; kontaktní snímače na hudební nástroje, jednoduché aplikace. |
| **Uhlíkový** | Kmitání membrány stlačuje uhlíkový prášek v komůrce, čímž se mění jeho elektrický odpor (moduluje stejnosměrný napájecí proud). | Velký výstupní signál bez zesilovače, ale značný šum, zkreslení a úzké pásmo ($300\text{–}3400\text{ Hz}$); historicky klasické telefonní přístroje. |
| **Elektromagnetický** | Chvění feromagnetické kotvičky mění magnetický tok v cívce na permanentním magnetu. | Miniaturní rozměry, vysoká odolnost; sluchadla (akustické protézy), speciální komunikační soupravy. |

---

## 2. Reproduktory a sluchátka

**Reproduktor** je elektroakustický měnič s opačnou funkcí než mikrofon – převádí střídavé elektrické proudy (signál z výkonového NF zesilovače) na zvukové vlny.

### 2.1 Druhy reproduktorů

- **Elektrodynamický přímo vyzařující reproduktor:**
  - Nejběžnější typ reproduktoru. Kónická membrána vyrobená ze speciálně upravené papíroviny (nebo polypropylenu, kevlaru či hliníku) je uprostřed pevně spojena s **kmitací cívkou** umístěnou ve vzduchové mezeře magnetického obvodu (mezi pólovými nástavci a středním trnem permanentního magnetu) a vystředěna pružnou vlnovkou a horním závěsem.
  - Průchodem střídavého proudu cívkou na ni působí elektrodynamická (Lorentzova) síla $F = B \cdot I \cdot l$, cívka s membránou kmitá a rozkmitává okolní vzduch.

![Řez elektrodynamickým přímo vyzařujícím reproduktorem](obrazky/30-obr-03.png)

- **Elektrodynamický nepřímo vyzařující (tlakový) reproduktor:**
  - Pracuje na stejném elektrodynamickém principu, avšak malá kopulovitá membrána bývá zhotovena z **duralové fólie** (nebo titanu/hedvábí) a vyzařuje zvuk přes akustický zvukovod (hornu), který zlepšuje akustické přizpůsobení a výrazně zvyšuje účinnost.
  - Používá se jako **výškové reproduktory** a pro ozvučování velkých venkovních prostor (tlampače).
- **Piezoelektrický reproduktor:** Využívá nepřímý piezoelektrický jev – vysoká účinnost na výškách a jednoduché bzučáky (bez magnetu).
- **Elektrostatický reproduktor:** Tenká vodivá fólie kmitající mezi dvěma perforovanými statory s vysokým napětím – mimořádná věrnost v hi-fi, ale vysoká cena.

Protože jediný reproduktor jen obtížně věrně vyzáří celé akustické pásmo ($20\text{ Hz}\text{–}20\text{ kHz}$), spojují se v **ozvučnicích** (uzavřených či bassreflexových) do **dvou- nebo třípásmových reprosoustav** (hlubokotónový – basový, středotónový a vysokotónový – výškový reproduktor) oddělených **kmitočtovou výhybkou** (LC filtry). Hlavními parametry reproduktorů jsou jmenovitá impedance ($4\,\Omega$, $8\,\Omega$), příkon (W), citlivost ($\text{dB/W/m}$) a kmitočtový rozsah.

### 2.2 Sluchátka
Fungují nejčastěji na **elektrodynamickém** (vzácněji elektrostatickém či tlakovém/balanced-armature) principu v miniaturním provedení. Podle akustické konstrukce se dělí na **otevřená** (přirozenější prostorový zvuk, ale propouštějí okolní hluk), **polootevřená** a **uzavřená** (dobrá izolace od okolí – studia, DJs, přenosné přehrávače).

---

## 3. Záznam a reprodukce signálu

### 3.1 Mechanický záznam (gramofon)
- Při záznamu (řezání matrice) ryje záznamový nůž (poháněný elektromagnetickým měničem) do rotující fólie/lakové desky spirálovou drážku, jejíž výchylka odpovídá zvukovému signálu. Z matrice se pak lisují vinylové gramofonové desky (LP, SP).
- Standardní rychlosti otáčení desky: **$33\tfrac{1}{3}\text{ ot./min}$** (dlouhohrající LP), **$45\text{ ot./min}$** (singly SP) a historicky $78\text{ ot./min}$ (šelakové desky).
- Pro **stereofonní záznam** se zaznamenávají oba kanály do jedné drážky pod úhlem **$45^\circ / 45^\circ$** (každá stěna drážky nese jeden kanál).
- K reprodukci slouží **přenoska** s diamantovým hrotem: buď **magnetodynamická (MM/MC)** (vyžaduje korekční předzesilovač podle křivky RIAA), nebo jednodušší **piezoelektrická**.

### 3.2 Magnetický záznam
- Založen na **zmagnetování magneticky tvrdé vrstvy** (oxidy železa $\gamma\text{-Fe}_2\text{O}_3$, oxid chromičitý $\text{CrO}_2$, čisté kovové částice) nanesené na plastovém nemagnetickém nosiči (magnetofonový pásek) při jeho pohybu před úzkou **štěrbinou záznamové hlavy** (elektromagnet s feritovým jádrem).
- Rychlosti posuvu pásku: u mikrokazet **$2{,}4\text{ cm/s}$**, u klasické kompaktní audiokazety **$4{,}76\text{ cm/s}$**, u kotoučových magnetofonů **$9{,}53$ a $19{,}05\text{ cm/s}$** (čím vyšší rychlost, tím lepší záznam vysokých kmitočtů).
- **Princip vysokofrekvenční předmagnetizace (bias):** Hysterezní (magnetizační) křivka feromagnetika je v okolí nuly silně nelineární, což by způsobilo velké zkreslení záznamu. Proto se k nízkofrekvenčnímu záznamovému proudu v hlavě přimíchává silný **vysokofrekvenční střídavý proud** (typicky $60\text{–}150\text{ kHz}$), který posune pracovní bod na lineární část magnetizační charakteristiky a drasticky sníží zkreslení i šum. Stejný VF oscilátor slouží i k **mazání** pásku (mazací hlava jej uvede do střídavého pole s klesající amplitudou až k úplnému odmagnetování).
- **Další magnetická média:** videokazety **VHS** (šikmý záznam rotujícím bubnem videohlav pro dosažení vysoké relativní rychlosti) a počítačové **pevné disky (HDD)** využívající digitální magnetický záznam.

### 3.3 Optický záznam

#### a) Analogový optický záznam (filmová technika)
Používal se k ozvučení klasického kinofilmu (zvuková stopa na okraji celuloidového pásu snímaná žárovkou/laserem a fotodiodou):
- **Amplitudový (příčný) záznam:** vzniká exponováním zvukové stopy konstantní intenzitou světla přes štěrbinu, která je v rytmu zvukového signálu zčásti zakrývána stínem pohyblivé masky (mění se šířka průhledné stopy).
- **Hustotní (intenzitní) záznam:** exponování celé šířky zvukové stopy světlem, jehož intenzita je úměrná okamžité hodnotě zvukového signálu (mění se zčernání/průhlednost pásu).

#### b) Digitální optické disky (CD, DVD, Blu-ray)
Informace je uložena digitálně v jediné jemné spirálové stopě (od středu k okraji) jako posloupnost mikroskopických prohlubní (**pitů**) a rovných plošek (**landů**) v odrazné vrstvě disku:
- Čtení zajišťuje **polovodičový laser** zaostřený optikou na datovou vrstvu.
- Hloubka pitu odpovídá čtvrtině vlnové délky laseru ($\lambda/4$) v polykarbonátu. Při přechodu hrany *pit–land* dochází k **destruktivní interferenci** odraženého paprsku (změně intenzity světla dopadajícího na fotodiodu), což se dekóduje jako logická `1`, zatímco stálá odrazivost (uvnitř pitu či landu) odpovídá logické `0` (kódování NRZI + EFM).
- Zápisové disky (**CD-R, DVD±R**) používají organické barvivo, které silnější laser nevratně ztmaví; přepisovatelné disky (**RW**) mění krystalickou/amorfní fázi speciální slitiny.

| Médium | Vlnová délka laseru | Rozteč stop | Typická kapacita (1 vrstva) | Hlavní použití |
| :--- | :---: | :---: | :---: | :--- |
| **CD** | $780\text{ nm}$ (infračervený) | $1{,}6\,\mu\text{m}$ | $700\text{ MB}$ ($80\text{ min}$ audio) | Digitální hudba (Audio CD), data |
| **DVD** | $650\text{ nm}$ (červený) | $0{,}74\,\mu\text{m}$ | $4{,}7\text{ GB}$ (dvouvrstvé $8{,}5\text{ GB}$) | SD video (MPEG-2), data |
| **Blu-ray (BD)** | $405\text{ nm}$ (modrofialový) | $0{,}32\,\mu\text{m}$ | $25\text{ GB}$ (dvouvrstvé $50\text{ GB}$) | HD video (Full HD 1080p), zálohování |

### 3.4 Digitální záznam zvuku a obrazu, polovodičové paměti

Základem digitálního záznamu je převod analogového signálu v **A/D převodníku** (vzorkování podle Shannon–Kotělnikova teorému $f_{\text{vz}} > 2 f_{\max}$, kvantování a kódování do binární podoby **PCM**).

- **Nezkomprimovaný zvuk (PCM / WAV / Audio CD):** Např. standard Audio CD používá vzorkování **$44{,}1\text{ kHz}$**, rozlišení **$16\text{ bitů}$**, stereo (2 kanály) $\Rightarrow$ datový tok $1411{,}2\text{ kbit/s}$ ($\approx 10\text{ MB/min}$).
- **Ztrátová komprese zvuku (MP3, AAC, Ogg Vorbis, WMA):** Využívá **psychoakustický model lidského sluchu** (odstraňuje frekvence nad prahem slyšitelnosti a slabší tóny zamaskované silnějšími sousedními tóny). Zmenšuje objem dat zhruba $5\times$ až $12\times$ (typický tok MP3 $128\text{–}320\text{ kbit/s}$) při téměř neslyšitelném rozdílu.
- **Digitální video formáty:** Komprese **MPEG-2** (DVD, DVB-T), **MPEG-4 Part 2 (DivX/Xvid)** a **MPEG-4 AVC / H.264** (Blu-ray, HDTV, internetové video).
- **Polovodičová paměť Flash (NAND Flash):** Moderní energeticky nezávislé ukládání digitálního zvuku a videa zcela bez pohyblivých mechanických částí – paměťové karty (**SD/SDHC, microSD, CompactFlash**), **USB flash disky**, přenosné **MP3/MP4 přehrávače**, digitální fotoaparáty, kamery a disky **SSD**. Vyniká odolností proti otřesům, malými rozměry, tichým provozem a nízkou spotřebou energie.
