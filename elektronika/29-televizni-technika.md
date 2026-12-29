# 29. Televizní technika

> **Téma:** Princip přenosu obrazu a prokládaného řádkování, úplný televizní obrazový signál (FBAS), systémy barevné televize (PAL, SECAM, NTSC), blokové schéma televizního přijímače a digitální vysílání (DVB, HDTV).

## 1. Princip přenosu obrazu a řádkování

Lidské oko nedokáže rozlišit rychle se střídající statické obrazy a díky **setrvačnosti zraku** vnímá sled alespoň 16–25 obrázků za sekundu jako plynulý pohyb. Protože však elektrickým kanálem lze přenášet v každém okamžiku jen jedinou hodnotu napětí, je nutné dvourozměrný obraz rozložit do časové posloupnosti bodů – tento proces se nazývá **řádkování (rozklad obrazu)**.

![Princip snímání obrazu snímací elektronkou](obrazky/29-obr-01.png)

Legenda ke schématu snímací kamery:
- **O** – objektiv (promítá optický obraz scény na světlocitlivou vrstvu),
- **SE** – snímací elektronka (např. vidikon; v moderních kamerách nahrazena polovodičovým snímačem **CCD** nebo **CMOS**),
- **RE** – rozkladová elektroda (světlocitlivá destička),
- **ET** – elektronová tryska,
- **ES** – elektronový svazek.

**Princip rozkladu:**
Elektronová tryska vytváří elektronový svazek, který dopadá na rozkladovou elektrodu. Pomocí vychylovacích cívek se stopa svazku pohybuje **bod po bodu zleva doprava** (činný běh řádku) a **řádek po řádku shora dolů**. Při činném běhu svazek snímá jas jednotlivých bodů obrazu. Ve snímací elektronce vzniká výstupní proud a na zatěžovacím rezistoru napětí, jehož okamžitá hodnota závisí na jasu jednotlivých bodů scény – toto napětí se nazývá **obrazový signál**.

### Základní parametry evropské televizní normy (PAL/SECAM D/K a B/G)

Počet řádků v jednom snímku je zvolen tak, aby rozlišovací schopnost televizní soustavy byla o něco lepší než rozlišovací schopnost lidského oka. Pro pohodlné sledování ze vzdálenosti čtyřnásobku výšky obrazu je zorný úhel přibližně $10\text{–}15^\circ$, což odpovídá $600\text{–}900$ řádkům.

- **Celkový počet řádků na 1 snímek:** **$625$ řádků** (z toho $576$ viditelných aktivních řádků; zbývajících $49$ řádků tvoří snímkový zpětný běh a prostor pro teletext).
- **Poměr stran obrazu:** **$4:3$** (u širokoúhlé TV a HDTV **$16:9$**).
- **Snímková frekvence:** **$25\text{ snímků/s}$**.
- **Prokládané řádkování (*interlaced*):** Aby obraz při $25\text{ Hz}$ viditelně neblikal (a přitom se nemusela zdvojnásobit potřebná šířka pásma), rozdělí se každý snímek na **dva půlsnímky** po $312{,}5$ řádcích – nejprve se vykreslí všechny liché řádky ($1, 3, 5, \dots$), poté všechny sudé řádky ($2, 4, 6, \dots$). Půlsnímková (vertikální) frekvence je tedy **$f_V = 50\text{ Hz}$** (shodná s kmitočtem rozvodné sítě, což potlačuje rušení síťovým brumem).
- **Řádková (horizontální) frekvence:**
  $$f_H = 625 \cdot 25 = 15\,625\text{ Hz} \qquad \Rightarrow \qquad \text{doba jednoho řádku } H = \frac{1}{15\,625} = 64\,\mu\text{s}$$
  (z toho činný běh trvá $52\,\mu\text{s}$ a řádkový zatemňovací impuls $12\,\mu\text{s}$).
- **Nejvyšší frekvence obrazového signálu (šířka video pásma):**
  Při uvažování čtvercových obrazových bodů (počet bodů v řádku $\approx 625 \cdot \frac{4}{3}$, střídání černého a bílého bodu tvoří jednu periodu):
  $$f_{\max} \approx \frac{1}{2} \cdot 625 \cdot \frac{4}{3} \cdot 625 \cdot 25 \approx 6{,}5\text{ MHz}$$
  *(V praxi je šířka videopásma v normě D/K omezena na **$6\text{ MHz}$** a na odstupu $6{,}5\text{ MHz}$ od obrazové nosné leží nosná vlna FM zvuku; v západoevropské normě B/G je videopásmo $5\text{ MHz}$ a zvuková nosná na $5{,}5\text{ MHz}$; celková šířka TV kanálu je $8\text{ MHz}$ v UHF / $7\text{ MHz}$ v VHF.)*

---

## 2. Úplný televizní obrazový signál (FBAS / CVBS)

Aby se elektronový svazek v přijímači pohyboval naprosto shodně se svazkem v kameře, musí přenášený signál kromě samotné jasové informace obsahovat také **zatemňovací** a **synchronizační impulsy**.

![Průběh úplného televizního obrazového signálu během jednoho řádku (negativní modulace)](obrazky/29-obr-02.png)

**Úrovně signálu (při negativní amplitudové modulaci, používané v ČR a většině Evropy):**
- **ÚB – úroveň bílé ($10\,\%$ $U_{\max}$):** malé napětí (malá amplituda nosné) odpovídá velkému jasu (bílé). Výhodou negativní modulace je, že krátké rušivé impulsy se na obrazovce projeví jako nenápadné černé tečky místo zářivých bílých záblesků, a synchronizační špičky mají nejvyšší energii (snadná stabilní synchronizace).
- **OS – obrazový (jasový) signál ($10\,\%\text{–}75\,\%$ $U_{\max}$):** vyjadřuje odstíny šedi od bílé po černou.
- **ÚČ – úroveň černé ($75\,\%$ $U_{\max}$):** temné body obrazu.
- **ZI – zatemňovací řádkové (a snímkové) impulsy ($75\,\%$ $U_{\max}$, délka $12\,\mu\text{s}$):** přicházejí před začátkem zpětného běhu a zcela zhasnou elektronový svazek, aby obraz na stínítku nebyl rušen vracející se stopou svazku.
- **SI – synchronizační impulsy ($75\,\%\text{–}100\,\%$ $U_{\max}$, délka řádkového impulsu $4{,}5\text{–}4{,}7\,\mu\text{s}$):** leží v oblasti „černější než černá“ a řídí přesný okamžik začátku řádkového zpětného běhu a (v případě širších snímkových impulsů) okamžik výměny půlsnímku.

Na obrazovce CRT přijímače je obrazový signál přiveden mezi řídicí mřížku (Wehneltův válec) a katodu, čímž řídí množství elektronů ve svazku (a tím jas bodu na luminoforu stínítka).

---

## 3. Barevná televize

Barevná televize je založena na **aditivním míchání tří základních barev** – červené (**R**), zelené (**G**) a modré (**B**). V barevné obrazovce CRT dopadají na trojice luminoforů (triády R, G, B) skrz děrovanou/štěrbinovou masku tři nezávislé elektronové svazky.

### Zpětná kompatibilita – signály Y, U, V
Při zavádění barevné TV bylo nutné zajistit, aby barevné vysílání mohly přijímat starší černobílé přijímače a nezvětšila se šířka kanálu. Proto se signály $R, G, B$ v maticovém obvodu převádějí na:
- **Jasový signál $Y$ (luminance)** – odpovídá citlivosti lidského oka a přenáší se v plné šířce pásma (ČB přijímač zpracuje jen $Y$):
  $$Y = 0{,}30 \cdot R + 0{,}59 \cdot G + 0{,}11 \cdot B$$
- **Dva barvonosné (rozdílové) signály $U$ a $V$ (chrominance):**
  $$U = B - Y, \qquad V = R - Y$$
  *(Zelený rozdíl $G - Y$ není třeba vysílat – dopočítá se v přijímači z $Y, U, V$.)* Protože lidské oko má mnohem menší rozlišovací schopnost pro barvy než pro jas, stačí signály $U, V$ přenášet s menší šířkou pásma (cca $1{,}3\text{ MHz}$) namodulované na pomocnou **barvonosnou frekvenci** ($4{,}43\text{ MHz}$ u PAL) uvnitř jasového pásma.

### Porovnání analogových norem barevné televize

| Norma | Rozšíření | Řádky / půlsnímky | Způsob přenosu barvy | Hlavní vlastnosti |
| :--- | :--- | :---: | :--- | :--- |
| **NTSC** | USA, Japonsko, Kanada | $525 / 60\text{ Hz}$ | Kvadraturní AM (QAM) obou signálů současně na jedné barvonosné ($3{,}58\text{ MHz}$) | Nejstarší (1953); citlivá na fázové zkreslení (mění se odstín barev – nutný ovladač *Tint/Hue*). |
| **PAL** | Západní a střední Evropa (vč. ČR od 90. let) | $625 / 50\text{ Hz}$ | QAM na $4{,}43\text{ MHz}$, ale **fáze složky $V$ se v každém druhém řádku otáčí o $180^\circ$** (*Phase Alternating Line*) | Zpožďovací linka ($64\,\mu\text{s}$) v přijímači zprůměruje dva po sobě jdoucí řádky $\Rightarrow$ fázové chyby odstínu se vyruší! |
| **SECAM** | Francie, bývalý SSSR (a ČSSR do 1993) | $625 / 50\text{ Hz}$ | Signály $D_R$ a $D_B$ se vysílají **střídavě po řádcích pomocí FM** (dva kmitočty cca $4{,}25$ a $4{,}40\text{ MHz}$) | Vysoká odolnost proti fázovým chybám, ale horší míchání/střih ve studiu a viditelnější šum barvy. |

---

## 4. Blokové schéma analogového televizního přijímače

Televizní přijímač je v principu specializovaný širokopásmový **superheterodyn** doplněný o zpracování barvy, synchronizace a rozkladů:

![Blokové schéma barevného televizního přijímače](obrazky/29-obr-03.png)

**Funkce hlavních bloků:**
- **Kanálový volič (tuner):** Přijímá TV kanály z antény (pásma VHF/UHF), směšuje je s místním oscilátorem na pevnou mezifrekvenci (obrazová MF $38{,}9\text{ MHz}$). Je řízen mikroprocesorem ($\mu\text{P}$) přes sériovou sběrnici **$\text{I}^2\text{C}$**.
- **PAW (SAW) filtr:** Filtr s **povrchovou akustickou vlnou** (*Surface Acoustic Wave*) – soustřeďuje selektivitu přijímače a přesně tvaruje přenosovou charakteristiku (včetně sklonu pro VSB modulaci a oddělení zvuku).
- **OMF (obrazový mezifrekvenční zesilovač a demodulátor):** Zesiluje obrazový MF signál, demoduluje úplný obrazový signál (FBAS) a generuje regulační napětí AGC pro tuner.
- **ZMF + NF ZES (zvuková cesta):** Oddělí rozdílovou mezifrekvenci zvuku ($6{,}5\text{ MHz}$ v D/K, $5{,}5\text{ MHz}$ v B/G), provede FM demodulaci (příp. dekódování sterea A2 / NICAM) a zesílí stereo kanály L, R do reproduktorů.
- **Dekodér barvy (PAL/SECAM) a RGB zesilovače:** Oddělí jas $Y$ a barvonosné složky $U, V$, dekóduje je zpět na složky **R, G, B** a koncovými videozesilovači (napětí řádově $100\text{–}150\text{ V}$) budí katody obrazovky.
- **Rozkladový obvod a zdroj VN:** Z obrazového signálu oddělí synchronizační impulsy (amplitudovou selekcí), generuje pilovité proudy pro **horizontální a vertikální vychylovací cívky (VC)** a z řádkového transformátoru vyrábí **vysoké anodové napětí (VN)** pro urychlení elektronů v CRT obrazovce ($25\text{–}30\text{ kV}$).
- **Řídicí mikroprocesor ($\mu\text{P}$):** Zpracovává povely z tlačítek a infračerveného dálkového ovládání, řídí ladění, hlasitost, obrazové parametry a OSD menu po sběrnici $\text{I}^2\text{C}$.

*(Moderní ploché televizory nahrazují klasickou vakuovou obrazovku **CRT** panely **LCD** s podsvícením CCFL/LED nebo **plazmovými panely PDP**, u kterých odpadají vychylovací cívky i zdroj 25 kV VN a obraz se adresuje maticově digitálně.)*

---

## 5. Přechod k digitální televizi (DVB a HDTV)

Kolem roku **2010** probíhá v České republice i celé Evropě zásadní technologický přechod z analogového na **digitální televizní vysílání** (vypínání analogových vysílačů v ČR v letech 2008–2012).

### Rodina standardů DVB (Digital Video Broadcasting)
- **DVB-T (Terrestrial):** Pozemní digitální vysílání v pásmech VHF/UHF. Používá modulaci **COFDM** (tisíce nosných s QPSK / 16-QAM / 64-QAM), díky níž je mimořádně odolné proti odrazům signálu (odpadají tzv. „duchy“ známé z analogové TV) a umožňuje budování jednofrekvenčních sítí (**SFN**). *(Nástupce **DVB-T2** přináší vyšší kapacitu multiplexů.)*
- **DVB-S / DVB-S2 (Satellite):** Satelitní digitální vysílání (pásmo Ku kolem $10{,}7\text{–}12{,}75\text{ GHz}$, modulace QPSK / 8PSK).
- **DVB-C (Cable):** Digitální vysílání v kabelových rozvodech (modulace 64-QAM až 256-QAM).

### Komprese obrazu a HDTV
Nezkomprimovaný digitální video signál má obrovský datový tok (stovky Mbit/s), proto se před vysíláním komprimuje využitím časové i prostorové redundance:
- **MPEG-2:** Standardní komprese pro DVB-T ve standardním rozlišení (**SDTV** – $720 \times 576$ bodů, tok cca $3\text{–}5\text{ Mbit/s}$ na program).
- **MPEG-4 AVC (H.264):** Výrazně účinnější moderní kodek (poloviční datový tok při stejné kvalitě), nezbytný pro vysílání ve vysokém rozlišení **HDTV** ($1280 \times 720\text{ p}$ – *HD Ready*, nebo $1920 \times 1080\text{ i/p}$ – *Full HD*, poměr stran $16:9$).

**Hlavní výhody digitální televize oproti analogové:**
1. **Efektivní využití kmitočtového spektra (multiplexy):** Do jednoho 8 MHz kanálu (dříve jediný analogový program) se vejde **4 až 6 SD programů** (příp. 2–3 HD programy) plus rozhlasové stanice.
2. **Stabilní kvalita obrazu a zvuku:** Do určité hranice signálu je obraz bez šumu, zrnění a odrazů (při příliš slabém signálu se ale obraz náhle rozpadá na kostičky nebo zamrzne – tzv. *cliff effect*).
3. **Doplňkové služby:** Elektronický programový průvodce (**EPG**), vícejazyčné zvukové stopy (vč. prostorového zvuku Dolby Digital AC-3), titulky, interaktivní služby (**MHP / HbbTV**).
4. **Pro starší analogové TV** stačí doplnit externí přijímač – **set-top box** (připojený přes SCART nebo HDMI).
