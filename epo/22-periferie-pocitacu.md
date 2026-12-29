# 22. Periferie počítačů – vstupní, výstupní zařízení a rozhraní

> **Téma:** Vstupní a výstupní periferní zařízení PC – tiskárny (jehličkové, inkoustové, laserové, termální), plotry, klávesnice, polohovací zařízení, skenery a komunikační porty.

**Periferní zařízení (periferie)** jsou vnější zařízení připojovaná k počítači za účelem vstupu dat od uživatele (klávesnice, myš, skener), výstupu výsledků (tiskárna, plotr, monitor, reproduktory) nebo obousměrné komunikace a přenosu dat.

---

## 1. Tiskárny

### a) Mechanické (úderové – *impact*) tiskárny
Princip spočívá v mechanickém úderu na barvicí (inkoustovou) pásku, která obtiskne barvu na papír. Jedinou jejich výhodou oproti novějším typům je schopnost **tisknout více průklepových kopií najednou** (dodací listy, účtenky, sklady).
- **Psací stroje (řádkové / s typovým kolečkem):** Obsahovaly kladívka se znaky vychylovaná elektromagnetem přes barvicí pásku, nebo rotující **typové kolečko** (*daisy wheel*) se znaky po obvodu. Tiskly pouze předem dané znaky (bez grafiky) a byly pomalé.
- **Jehličkové (maticové) tiskárny:** Tisková hlava obsahuje svislou řadu tenkých železných jehel (typicky **9, 18 nebo 24 jehel**, historicky i 1–2), které jsou vystřelovány magnetickým polem cívek proti inkoustové pásce a skládají znaky i grafiku z rastru bodů. Vyšší počet jehel znamená kvalitnější tisk.
  - *Výhody:* Extrémně nízké náklady na tisk, odolnost v prašném prostředí, tisk na nekonečný traktorový papír a průklepy.
  - *Nevýhody:* Velmi hlučný provoz, pomalejší a méně kvalitní grafický tisk.

### b) Neúderové (*non-impact*) tiskárny
- **Inkoustové tiskárny:** Většinou barevné, pracují se subtraktivním barevným modelem **CMYK** (*Cyan* – azurová/modrozelená, *Magenta* – purpurová, *Yellow* – žlutá, *Key/Black* – černá). Tisková hlava vystřikuje na papír mikroskopické kapičky tekutého inkoustu dvěma hlavními technologiemi:
  1. **Termická technologie (*BubbleJet* – Canon, *Thermal Inkjet / DeskJet* – HP):** Trysky obsahují miniaturní odporové topné tělísko, které bleskově ohřeje inkoust až na cca **300 °C**; vzniklá parní bublina prudce vytlačí kapičku inkoustu z trysky na papír.
  2. **Piezoelektrická technologie (*Micro Piezo* – Epson):** Za každou tryskou je piezoelektrický krystal, který se po přivedení elektrického napětí mechanicky prohne a vytlačí kapičku inkoustu bez zahřívání (delší životnost hlavy, přesné řízení velikosti kapky).
  - *Vlastnosti:* Levný přístroj, výborný barevný tisk fotografií; nevýhodou jsou dražší inkoustové náplně a riziko zasychání trysek.
- **Termické (tepelné) tiskárny:** Využívají speciální teplocitlivý **termopapír** a řadu topných elementů (horkých „jehel“ zahřívaných na cca **90 °C**), které pokrývají celou šířku papíru a papír lokálně zčernají.
  - *Výhody:* Tichý a velmi rychlý tisk (až 10 a více řádků za sekundu), minimum pohyblivých částí, bez potřeby inkoustu či toneru (registrační pokladny, platební terminály, faxy).
  - *Nevýhoda:* Potisk časem vlivem tepla a světla vybledne (ztratí se).
- **Laserové tiskárny (elektrofotografický tisk):**
  1. **Nabití:** Fotocitlivý (dříve selenový, dnes organický OPC) válec je rovnoměrně nabit vysokým napětím (až několik kV, např. záporně nebo kladně dle konstrukce).
  2. **Expozice (osvit):** Rozmítaný **laserový paprsek** (příp. lišta LED diod u LED tiskáren) lokálně vybije (změní náboj) těch míst na válci, která odpovídají tištěnému obrazu.
  3. **Vyvolání:** Na osvětlená (či neosvětlená) místa s opačným nábojem se elektrostaticky přichytí jemný práškový **toner**.
  4. **Přenos:** Toner se přenese z válce na nabitý papír.
  5. **Zapékání (fixace):** Papír projde mezi přítlačným a vyhřívaným zapékacím válcem (teplota **180–250 °C**, až 300 °C), kde se toner nataví a pevně zapeče do vláken papíru.
  6. **Čištění a vybití:** Zbytky toneru z válce odstraní gumová stěrka a zbylý elektrostatický náboj smaže neutralizační světlo (žárovka/LED), čímž je válec připraven na další cyklus.
  - *Výhody:* Vysoká rychlost tisku (10–40+ stránek/min), velmi ostrý a voděodolný tisk, nízké náklady na stránku.
  - *Nevýhody:* Vyšší pořizovací cena tiskárny i tonerů (zejména u barevných laserových tiskáren se 4 válci CMYK).

---

## 2. Zapisovače (Plotry)

Slouží k vysoce přesnému vektorovému vykreslování technických výkresů (CAD), map, schémat a řezání reklamních fólií:
- **Stolní plotry (formáty A4 / A3):** Rovná deska (stůl) s pohyblivým ramenem a vozíkem pohybujícím se po osách $x$ a $y$. Na vozíku jsou upevněna písátka (pera ze zásobníku na kraji stolu) nebo řezací nože. Pohyb zajišťují přesné **krokové motory** (krok např. $\pm 0{,}1\text{ mm}$) nebo stejnosměrné **servomotory** řízené pomocí D/A převodníků.
- **Stojanové (rolové / bubnové) plotry:** Pro velkoformátový tisk (šířka 1 m a více, délka z role až 5 m i více). Papír se posouvá mezi dvěma válci (osa $x$) a tisková/kreslicí hlava se pohybuje kolmo přes šířku papíru (osa $y$). Dnešní velkoformátové plotry pracují většinou na principu velkoformátových inkoustových tiskáren.

---

## 3. Vstupní a polohovací zařízení

### Klávesnice
- **Princip snímání kláves:**
  - *Membránové s vodivou pryží a uhlíkem:* Nejrozšířenější a nejlevnější – stisk klávesy protlačí gumovou kopulku a vodivou ploškou spojí kontakty na plastové fólii.
  - *Mechanické s pružnými kovovými kontakty:* Vyšší odolnost, přesná hmatová odezva.
  - *Kapacitní (R, C) a bezkontaktní s Hallovou sondou (magnetické):* Vysoká spolehlivost a extrémní životnost bez opotřebení kontaktů.
- **Vyhodnocení stisku:** Klávesy jsou zapojeny v **maticovém systému** (řádky × sloupce), který periodicky skenuje vestavěný **jednočipový mikrokontrolér** (historicky např. Intel **8049**) a posílá do PC tzv. *scan kódy* stisku a uvolnění klávesy.
- **Rozhraní a konektory:** Historicky **DIN 5** (AT) a **Mini-DIN 6 (PS/2)** – vývody: $+5\text{ V}$, GND, datový signál (DATA) a hodinový signál pro synchronizaci (CLK). Moderně převládá **USB** a **bezdrátové připojení** (rádiové 2,4 GHz nebo Bluetooth).

### Myš, Trackball a další polohovací zařízení
- **Mechanická (kuličková) myš:** Pogumovaná koule se otáčí pohybem po podložce a přenáší pohyb na dva kolmé válečky (osy $x$ a $y$). Na koncích válečků jsou ozubená kolečka s otvory, přes které svítí infračervené LED diody na dvojice fototranzistorů (**optrony**). Počet impulzů určuje rychlost a fázové pořadí impulzů směr pohybu kurzoru. (*Trackball* je v podstatě obrácená myš, kde uživatel otáčí kuličkou přímo prsty.)
- **Optická a laserová myš:** Obsahuje LED diodu (červenou/IR) nebo laserovou diodu, která šikmo osvětluje povrch podložky, a miniaturní optický snímač (**CMOS/CCD** kameru), který tisíckrát za sekundu snímá mikrostrukturu povrchu. Vestavěný DSP procesor porovnává po sobě jdoucí snímky a vypočítává směr a velikost posunu.
  - Moderní myši mají 2 až 7+ tlačítek, rolovací kolečko a často tlačítko pro přepínání citlivosti (**DPI** – *dots per inch*).
  - **Připojení:** Dříve sériový port (RS-232) nebo **PS/2 (Mini-DIN)**, dnes téměř výhradně **USB** nebo **bezdrátově** (2,4 GHz přijímač, Bluetooth).
- **Další vstupní polohovací periferie:** **Touchpad** (dotyková kapacitní ploška u notebooků), **TrackPoint** (mini-joystick mezi klávesami), **grafický tablet** s tlakově citlivým perem (stylus pro grafiky), **dotykový displej** (odporový nebo kapacitní) a herní ovladače (**joystick, gamepad, volant**).

---

## 4. Skenery

Skener převádí fyzickou předlohu (papírový dokument, fotografii, film) do **digitální rastrové podoby** v počítači. Pomocí doprovodného softwaru (ovladač TWAIN/WIA) lze volit rozlišení (**DPI**), barevný režim, výřez, korekce či převod textu pomocí **OCR** (*Optical Character Recognition*).

### Barevné režimy a náročnost na paměť (příklad pro formát A4 při 300 DPI)
- **Černobílé (perokresba – 1 bit/pixel):** 2 úrovně $\rightarrow$ nekomprimovaná velikost cca **1,1 MB**.
- **Stupně šedi (8 bitů/pixel):** 256 úrovní šedi $\rightarrow$ cca **8,7 MB**.
- **Barevné True Color (24 bitů/pixel, RGB):** 16,7 milionu barev $\rightarrow$ cca **25 MB** (nekomprimovaný BMP).
- **Barevné s vysokou hloubkou / alfa kanálem (32 bitů/pixel):** 4,3 miliardy kombinací $\rightarrow$ cca **35 MB**.

**Komprese naskenovaného obrazu:**
- **Bezztrátová komprese** (PNG, TIFF-LZW): Zachovává 100 % původní kvality, zmenší soubor typicky o 20–50 %.
- **Ztrátová komprese** (JPEG / JPG): Využívá nedokonalosti lidského oka a podobnosti sousedních bodů; výrazně snižuje velikost souboru za cenu určité ztráty jemných detailů.

### Konstrukční typy skenerů
- **Stolní (ploché) skenery:** Nejběžnější typ – předloha leží na skleněné desce a pod ní se posouvá osvětlovací trubice (nebo LED) se zrcadly a řádkovým snímačem (**CCD** nebo kontaktní **CIS**), který snímá vždy celý řádek najednou.
- **Bubnové (válcové) skenery:** Profesionální polygrafické skenery; předloha se upevní na rotující skleněný válec a velmi citlivý bodový snímač (fotonásobič) ji snímá bod po bodu s extrémním rozlišením a dynamickým rozsahem.
- **Průtahové (dokumentové) skenery:** Papír se posouvá podavačem kolem pevného řádkového snímače (rychlé oboustranné skenování kancelářských dokumentů).
- **Kamerové (knižní) skenery:** Snímají předlohu shora digitálním fotoaparátem (rozlišení 10+ Mpix); velmi rychlé pro vázané knihy, nevýhodou může být perspektivní zkreslení a vznik optického rušení (**moiré**).

---

## 5. Komunikační porty a rozhraní PC

### 1. Sériový port (RS-232 / COM)
- Logicky označován **COM1 až COM4** (fyzicky na deskách obvykle 1–2 porty; standardně sdílené přerušení **IRQ 4** pro COM1+COM3 a **IRQ 3** pro COM2+COM4).
- **Konektor:** **Cannon 9 pinů** (DE-9, nejčastější) nebo starší **Cannon 25 pinů** (DB-25).
- **Princip:** Asynchronní sériový přenos **Full Duplex** (současné vysílání i příjem) podle normy **RS-232**.
  - Napěťové úrovně (negativní logika): výstup **+12 V pro log. `0`**, **−12 V pro log. `1`** (vstupní práh přijímače je $\pm 3\text{ V}$ – vysoká odolnost proti rušení).
  - Maximální délka kabelu standardně **15 m**, maximální běžná přenosová rychlost **115,2 kb/s** (112–115,2 kBd).
- **Přístup k portům:** Řízen obvodem **UART** (např. 16550) přes I/O registry (vysílací, přijímací, řídicí, stavový) na bázové adrese (COM1 `3F8h`, COM2 `2F8h`) s offsety.

| Skupina signálů | Signál | Význam |
| :--- | :---: | :--- |
| **Datové** | `TxD` (TD), `RxD` (RD) | Vysílání dat (*Transmit Data*), příjem dat (*Receive Data*) |
| **Handshake – pohotovost** | `DTR`, `DSR` | Vysílač/terminál připraven (*Data Terminal Ready*), zařízení/modem připraven (*Data Set Ready*) |
| **Handshake – události** | `CD` (DCD), `RI` | Přítomnost nosné (*Carrier Detect*), indikace vyzvánění (*Ring Indicator*) |
| **Handshake – řízení toku** | `RTS`, `CTS` | Výzva k vysílání (*Request to Send*), povolení k vysílání (*Clear to Send*) |
| **Země (GND)** | `SG`, `PG` | Signálová provozní zem (*Signal Ground*), ochranné stínění (*Protective Ground*) |

### 2. Paralelní port (LPT – *Line Printer Terminal*)
- Označení **LPT1** (bázová adresa `378h`, IRQ 7) a **LPT2** (adresa `278h`, IRQ 5).
- **Konektor:** **Cannon 25 pinů** (DB-25) na PC, na straně tiskárny **Centronics 36 pinů**.
- **Parametry:** Obsahuje **17 digitálních signálových linek** (TTL úroveň +5 V) + 8 zemnicích vodičů. Maximální délka kabelu **2–3 m**, přenosová rychlost od 150 kB/s (SPP) až po **1–2 MB/s** (vylepšené obousměrné režimy **EPP / ECP**).
- **Registry (podle offsetu od bázové adresy):**
  - `offset +0`: **Datový registr** (8 bitů – paralelní bajt dat),
  - `offset +1`: **Stavový registr** (čtení stavů tiskárny – chyba, konec papíru, zaneprázdněno, výběr tiskárny),
  - `offset +2`: **Řídicí registr** (start/impulz `STROBE`, reset tiskárny, volba režimu).

### 3. Game Port (Joystick) a MIDI port
- Dříve součást zvukové karty nebo základní desky; **konektor Cannon 15 pinů** (DA-15), I/O adresa registru **`201h`**.
- Registr obsahuje **4 digitální bity** (např. tlačítka *Fire* na joysticku) a **4 kvazianalogové bity** (poloha potenciometrů joysticku se měří dobou nabíjení RC článku přes komparátor proti napětí $U_{cc}$).
- Stejný konektor poskytoval rozhraní **MIDI** pro připojení hudebních elektronických nástrojů (klávesy, syntezátory – až 16 kanálů / 15 nástrojů). Dnes zcela nahrazeno rozhraním **USB**.

### 4. USB (*Universal Serial Bus*)
Univerzální sériová sběrnice zavedená v roce **1996**, která postupně nahradila PS/2, COM, LPT i Game port pro naprostou většinu periferií.
- **Vodiče (USB 1.x / 2.0):** 4 vodiče – napájení **+5 V** (standardně do **0,5 A** = 500 mA), zem **GND** a diferenciální poloduplexní datový pár **D+, D−**. (USB 3.0 přidává 5 vodičů pro plně duplexní vysokorychlostní přenos a proud až 0,9 A.)
- **Verze a rychlosti:**
  - **USB 1.0:** 1,5 Mb/s (*Low Speed*),
  - **USB 1.1:** **12 Mb/s** (*Full Speed*),
  - **USB 2.0:** **480 Mb/s** (*High Speed* – standard kolem r. 2010),
  - **USB 3.0:** **5 Gb/s** (*SuperSpeed*).
- **Vlastnosti a topologie:** Plná podpora **Plug & Play** (automatická detekce a zavedení ovladače v OS) a **Hot-Plug** (připojování za chodu). Maximální délka jednoho kabelu je **5 m**; pomocí aktivních rozbočovačů (**HUB**) ve **stupňovité hvězdicové topologii** (max. 5 úrovní) lze dosáhnout vzdálenosti až cca **30–35 m** a připojit na jeden řadič až **127 zařízení**.

### 5. Další moderní periferní rozhraní (kolem r. 2010)
- **FireWire (IEEE 1394):** Vysokorychlostní sériové rozhraní (400 / 800 Mb/s) pro digitální videokamery, externí disky a profesionální audio.
- **Bluetooth:** Bezdrátová osobní síť (PAN, 2,4 GHz, dosah běžně 10 m, BT 2.0+EDR až 3 Mb/s) pro bezdrátové myši, klávesnice, sluchátka a mobily.
- **eSATA:** Externí rozhraní pro rychlé externí pevné disky (150–600 MB/s).
