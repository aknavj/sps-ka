# 21. Monitory a displeje

> **Téma:** Vývoj počítačových monitorů, princip a blokové schéma CRT obrazovek, technologie LCD-TFT, plazmových a OLED displejů, parametry monitorů, rozhraní a informační displeje.

Monitory a displeje jsou základní výstupní zobrazovací zařízení počítačů a elektronických přístrojů, která převádějí elektrické signály z grafické karty nebo řídicího obvodu na lidským okem vnímatelný optický obraz.

---

## 1. Historický vývoj počítačových monitorů

1. **Kompozitní monitory:** Technicky vylepšené televizory s analogovým kompozitním videosignálem; nízké rozlišení (používaly se u domácích 8bitových počítačů).
2. **Digitální (TTL) monitory:**
   - *Monochromatické TTL* (zelený, jantarový nebo bílý luminofor – pro karty MDA / Hercules).
   - *Barevné digitální RGB* – jednotlivé barevné složky měly pouze diskrétní logické úrovně (karty **CGA** – 4/16 barev, **EGA** – až 64 barev).
3. **Analogové RGB (a digitálně řízené) monitory:**
   - **VGA** – spojitý analogový signál RGB umožňující libovolné odstíny barev (původně $640 \times 480$, až 256 barev).
   - **SVGA a vyšší** – rozlišení $800 \times 600$ až $1600 \times 1200$ a více, barevná hloubka 16–32 bitů (2–4 B na pixel).
4. **Moderní plně digitální monitory (LCD, OLED):** Přijímají digitální videosignál přímo bez D/A a A/D převodu přes rozhraní **DVI, HDMI nebo DisplayPort**.

---

## 2. Monitory CRT (*Cathode Ray Tube* – vakuová obrazovka)

### Princip činnosti
Do evakuované skleněné baňky obrazovky je z grafické karty přiváděn zesílený signál **RGB** do **tří elektronových děl (trysek)** se žhavenými katodami. Vyzařované svazky elektronů jsou urychlovány a přitahovány vysokým kladným anodovým napětím (**VN** řádově **20–30 kV**), procházejí zaostřovací elektrodou, magnetickým polem **vychylovacích cívek (VC)** (horizontální a vertikální vychylování po řádcích zleva doprava a shora dolů) a skrz kovovou **stínicí masku** dopadají na vnitřní stínítko pokryté body **luminoforu** tří základních barev (červená R, zelená G, modrá B). Luminofor se po dopadu elektronů rozsvítí a díky jeho **době dosvitu** a setrvačnosti lidského oka vzniká dojem plynulého a stálého obrazu.

### Blokové schéma CRT monitoru

```text
                +--------------+     +---------------+     +--------------+
  R, G, B  ---->| RGB zesilovač|---->|               |     |              |
                +--------------+     | Elektronové   |     |  Vakuová     |
                                     | trysky (R,G,B)|====>|  obrazovka   |
  Sh (H-Sync)-->| Gh (pilový   |---->|               |     |  (stínítko   |
                | generátor)   |  +->| Vychylovací   |     |   luminofor) |
  Sv (V-Sync)-->| Gv (pilový   |--+  | cívky (VC)    |     |              |
                | generátor)   |     +---------------+     +------^-------+
                +--------------+                                  |
                                     +---------------+            |
                                     | Zdroj VN      |------------+
                                     | (20–30 kV)    |
                                     +---------------+
```

- **Sh, Sv:** Synchronizační impulzy pro horizontální (řádkové) a vertikální (snímkové) vychylování.
- **Gh, Gv:** Generátory pilového proudu a výkonové zesilovače pro vychylovací cívky.
- **VC:** Vychylovací cívky vytvářející proměnné magnetické pole.
- **VN:** Zdroj vysokého anodového napětí (součástí řádkového transformátoru).
- **RGB:** Videozesilovače příchozího obrazového signálu z grafické karty.

### Typy stínicích masek u CRT a klíčové parametry
Stínicí maska zaručuje, že elektronový paprsek z příslušného děla zasáhne vždy jen luminofor správné barvy:
- **Bodová (delta / *Shadow Mask*):** Kovový plech s kruhovými otvory uspořádanými do trojúhelníků. Ostrý text, ale nižší propustnost elektronů (nižší jas).
- **Štěrbinová (*Slot Mask*, např. Cromaclear):** Obdélníkové štěrbiny – kompromis mezi jasem a ostrostí.
- **Štěrbinová mřížka (*Aperture Grille*, Sony Trinitron / Mitsubishi Diamondtron):** Svislé napnuté kovové drátky bez vodorovných přepážek (pouze 1–2 tenké stabilizační vodorovné drátky). Nejvyšší jas a sytost barev, válcově zakřivená či zcela plochá obrazovka.
- **Rozteč bodů (*Dot Pitch*):** Vzdálenost dvou sousedních bodů téže barvy (typicky **0,24–0,28 mm**; menší hodnota = ostřejší obraz).
- **Obnovovací frekvence:** Pro šetrnost k očím (bez viditelného blikání) je u CRT nutná minimálně **85 Hz** (75 Hz jako minimum).

---

## 3. Monitory LCD (*Liquid Crystal Display*)

Kolem roku 2010 LCD monitory již zcela vytlačily těžké, rozměrné a energeticky náročné CRT obrazovky.

### Princip činnosti (TFT LCD)
- Funkce je založena na vlastnostech **tekutých krystalů**, které mění orientaci svých molekul (a tím i schopnost stáčet rovinu polarizace procházejícího světla) podle přiloženého elektrického napětí.
- Každý pixel obrazu je rozdělen na **3 subpixely** (1/3 pixelu – červený, zelený, modrý). Každý subpixel tvoří buňka tekutých krystalů uzavřená mezi dvěma průhlednými elektrodami a dvěma zkříženými polarizačními filtry.
- Aktivní matice **TFT (*Thin-Film Transistor*)** přiřazuje každému subpixelu vlastní miniaturní unipolární tranzistor (**FET**), který přesně reguluje napětí na buňce.
- Podle velikosti napětí se krystaly pootočí (u běžného typu TN se narovnají) a propustí menší či větší podíl světla ze zadního podsvícení; průchodem přes **barevný filtr RGB** vzniká požadovaná barva a jas pixelu.

### Struktura vrstvení LCD panelu

```text
[ Podsvícení ] -> [ Difuzor ] -> [ 1. Polarizátor ] -> [ TFT elektrody ] -> [ Tekuté krystaly ] -> [ RGB filtr ] -> [ 2. Polarizátor ] -> Oko diváka
(CCFL / LED)
```

### Technologie LCD panelů (TN, VA, IPS)

| Typ LCD panelu | Doba odezvy | Pozorovací úhly | Barevné podání a kontrast | Výrobní cena a použití |
| :--- | :---: | :---: | :--- | :--- |
| **TN** (*Twisted Nematic*) | Velmi rychlá (2–5 ms) | Slabé (zvl. vertikálně – inverze barev) | Slabší (často 6bitové barvy + dithering), průměrná černá | Nejlevnější; běžné kancelářské a herní monitory |
| **VA** (MVA / PVA / S-PVA) | Střední (6–8 ms) | Velmi dobré (~178°) | **Vynikající kontrast a hluboká černá**, velmi dobré barvy | Střední až vyšší; univerzální, multimédia, TV |
| **IPS / S-IPS / E-IPS** | Střední (5–12 ms) | **Nejlepší** (178°/178° bez posunu barev) | **Nejvěrnější podání barev** (8–10 bitů), o něco nižší statický kontrast než VA | Vyšší; grafická studia, DTP, fotografie, kvalitní monitory |

### Podsvícení LCD: CCFL vs. LED
- **CCFL (*Cold Cathode Fluorescent Lamp*):** Tenké zářivkové trubice se studenou katodou na zadní straně nebo na okrajích panelu. Obsahují stopové množství rtuti, vyžadují vysokonapěťový invertor a časem žloutnou.
- **LED podsvícení (novější standard kolem r. 2010):** Nahrazuje zářivky světelnými diodami (buď po obvodu – *Edge-LED*, nebo plošně za panelem – *Direct-LED*). Přináší **nižší spotřebu**, tenčí profil, okamžitý plný jas, delší životnost a ekologickou výrobu bez rtuti.

---

## 4. Další zobrazovací technologie

- **Plazmové displeje (PDP):** Každý subpixel je miniaturní komůrka naplněná vzácným plynem (xenon/neon). Vysokým napětím (stovky voltů) vznikne v plynu elektrický výboj (plazma), který vyzáří UV záření a to rozsvítí barevný luminofor.
  - *Vlastnosti:* Velmi vysoký kontrast, dokonalá černá, blesková odezva a velké úhlopříčky (42"–65" televizory). Nevýhodou je **vysoká spotřeba**, hmotnost, zahřívání a riziko vypálení statického obrazu.
- **OLED (*Organic Light-Emitting Diode*):** Každý pixel je tvořen organickou elektroluminiscenční diodou, která **sama vyzařuje světlo** (nepotřebuje podsvícení!).
  - *Vlastnosti:* Extrémně tenké a případně ohebné displeje, dokonalá černá (vypnutý pixel nesvítí $\rightarrow$ nekonečný kontrast), mikrosekundová odezva, široké pozorovací úhly, nízká spotřeba u tmavých scén. Kolem r. 2010 hlavně v mobilních telefonech a malých panelech (u velkých úhlopříček vysoká cena a kratší životnost modrého subpixelu).
- **Elektronický papír (E-Ink):** Elektroforetický displej s mikrokapslemi obsahujícími černé a bílé nabité částice. Nesvítí (čte se v odraženém okolním světle jako papír), má nulovou spotřebu při zobrazení statické stránky (energii spotřebovává jen při překreslení). Ideální pro čtečky e-knih; nevhodný pro video (pomalé překreslování).
- **Dataprojektory:** Promítají obraz na plátno pomocí výkonné lampy (nebo LED):
  - **3LCD:** Světlo rozložené na R, G, B prochází třemi malými průhlednými LCD panely a optikou se skládá zpět. Syté barvy, tichý chod.
  - **DLP (*Digital Light Processing*):** Čip DMD s miliony mikroskopických naklápěcích zrcátek + rotující barevné kolečko. Vysoký kontrast, kompaktní rozměry (u citlivých osob možný „duhový efekt“).

---

## 5. Důležité parametry monitorů a zobrazovacích rozhraní

| Parametr | Jednotka / Hodnota | Význam |
| :--- | :---: | :--- |
| **Úhlopříčka** | palce (`"`, $1'' = 2{,}54\text{ cm}$) | Velikost aktivní obrazové plochy (běžně 19"–27" pro PC). |
| **Poměr stran** | 4:3, 5:4, 16:10, 16:9 | Starší monitory 4:3 / 5:4; moderní širokoúhlé 16:10 ($1680 \times 1050$, $1920 \times 1200$) a 16:9 (**Full HD $1920 \times 1080$**). |
| **Nativní rozlišení** | pixely ($X \times Y$) | Fyzický počet pixelů LCD panelu. Obraz je nejostřejší právě v nativním rozlišení (při jiném dochází k interpolaci a rozmazání). |
| **Doba odezvy** | ms (milisekundy) | Čas potřebný ke změně stavu pixelu (černá–bílá–černá nebo šedá–šedá GTG). Kratší odezva omezuje rozmazání rychlého pohybu (duchy). |
| **Kontrastní poměr** | např. 1000 : 1 (statický) | Poměr jasu nejjasnější bílé k nejtmavší černé (rozhodující je **statický**, nikoli marketingový dynamický kontrast). |
| **Jas** | $\text{cd/m}^2$ (nit) | Maximální svítivost bílé obrazovky (běžně 250–350 $\text{cd/m}^2$). |
| **Pozorovací úhly** | stupně (H / V) | Úhel pohledu ze strany/shora, při němž kontrast neklesne pod stanovenou mez a nedochází k degradaci barev. |
| **Vstupní rozhraní** | D-Sub, DVI, HDMI, DP | **D-Sub (VGA)** = analogový; **DVI-D, HDMI, DisplayPort** = čistě digitální (bez ztráty ostrosti). |

---

## 6. Informační a segmentové displeje v elektronice

Kromě monitorů se v elektronických přístrojích, kalkulačkách, pokladnách a řídicích systémech používají specializované displeje (sedmisegmentové, alfanumerické a bodové matice $5 \times 7$, $6 \times 8$, $7 \times 9$).

### Součástková základna displejů
1. **LED displeje (světelné diody):** Vysoký jas, dobrá čitelnost i ve tmě, dlouhá životnost, různé barvy (červená, zelená, žlutá, modrá, bílá). Vyšší proudová spotřeba.
2. **Segmentové a znakové LCD:** Velmi nízká spotřeba energie (ideální pro bateriové přístroje – hodinky, kalkulačky, multimetry), pasivní (reflexní / transflektivní) nebo s podsvícením.
3. **Katodoluminiscenční displeje (VFD – *Vacuum Fluorescent Display*, tzv. ITRON):**
   - Vakuová plochá elektronka složená ze **tří funkčních vrstev**:
     1. **Žhavená katoda** tvořená jemnými wolframovými drátky emitujícími elektrony,
     2. **Řídicí mřížka (síťka G)** sloužící k výběru pozice znaku a plynulé **regulaci jasu**,
     3. **Anoda pokrytá luminoforem**, vytvarovaná do podoby jednotlivých segmentů (typický jasný modrozelený svit – videorekordéry, pokladny, autorádia).
4. **Elektroluminiscenční displeje (EL):** Založeny na vrstvě krystalického sulfidu zinečnatého ($\text{ZnS}$, často zelená nebo žlutooranžová barva), která v silném střídavém elektrickém poli vyzařuje světlo. Odolné vůči teplotám a vibracím (průmysl, letectví), nevýhodou jsou menší rozměry a vyšší cena.
5. **Plazmové segmentové / bodové displeje:** Využívají doutnavý výboj v plynu (vysoké napětí, vyšší spotřeba, výborná čitelnost na velkou vzdálenost).

### Způsoby řízení displejů
1. **Statické řízení:**
   - Každý jednotlivý segment každé číslice je připojen vlastním vodičem na samostatný výstup **dekodéru / budiče** (např. BCD na 7-segment).
   - *Výhody:* Maximální jas, bez blikání, jednoduchý software.
   - *Nevýhody:* Obrovský počet vývodů a vodičů u vícemístných displejů (pro 4 číslice je třeba $4 \times 7 + 1 = 29$ vodičů).
2. **Dynamické (multiplexní) řízení:**
   - Všechny shodné segmenty ($a$–$g$) všech číslic jsou spojeny **paralelně** k jedinému společnému dekodéru a jednotlivé číslice (nebo řádky/sloupce matic $5 \times 7$, $6 \times 8$, $7 \times 9$) se postupně velmi rychle přepínají spínacími **tranzistory** (tzv. časový multiplex).
   - Opakovací frekvence musí být **větší než 25 Hz** (v praxi alespoň **60–100 Hz**), aby lidské oko díky své setrvačnosti vnímalo obraz jako plynulý a neblikající.
   - *Výhody:* Stačí jediný dekodér a dramaticky klesá počet vodičů (pro 4 číslice jen $7 + 4 = 11$ vývodů).
