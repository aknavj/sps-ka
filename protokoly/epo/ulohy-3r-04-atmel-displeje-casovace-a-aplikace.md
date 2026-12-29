# Laboratorní úlohy – Atmel AT89C52: Displeje, časovače, modely a A/D převodníky (3. ročník)

> **Předmět:** EPO | **Téma:** Mikrokontrolér AT89C52 – 7seg/16seg displeje, stopky, hodiny, světelné noviny, matice 16×16, křižovatka, výtah, ČVM a záznamník

---

## Společné technické podmínky

- **Mikropočítač:** Atmel **AT89C52**, krystal $12\,\text{MHz}$, strojový cyklus $1\,\mu\text{s}$ ($1\,\text{MHz}$).
- **Klávesnice (brána `P3`):** bit `P3.7` v log. `0` = stisk klávesy; bity `P3.3`–`P3.0` = 4bitový kód naposledy stisknuté klávesy (`0h`–`Fh`). Pro čtení je nutné nastavit příslušné bity na log. `1`.
- **Výstup dokumentace:** Grafické znázornění (vývojový diagram), zdrojový program v JSA, překlad v assembleru **AS51** (`*.prn`), komentáře a popis funkce.

---

## 1. Sedmisegmentový displej

**Zadání:**
Vytvořte kódy hexadecimálních znaků pro zobrazení na vícemístném 7segmentovém displeji bez dekodéru:
- **třímístný displej** na branách `P0`, `P1`, `P2` (brána `P3` slouží pouze pro čtení z klávesnice), nebo
- **čtyřmístný** 7segmentový displej.

Po stisku klávesy se její znak objeví vpravo na displeji a předchozí znaky se posunou vlevo o jednu pozici. Při opakovaném stisku téže klávesy se znaky neposunou, ale přepne se segment `H` (rozsvítí nebo zhasne desetinná tečka). Po resetu nebo startu jsou všechny segmenty zhasnuty.

| Bit brány | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| **Segment** | A | B | C | D | E | F | G | H (des. tečka) |

---

## 2. Šestnáctisegmentový displej

**Zadání:**
Vytvořte kódy alfanumerických znaků pro zobrazení na 16segmentovém displeji. Po resetu nebo startu jsou všechny segmenty zhasnuty.

- **Jednomístný displej:** Po stisku klávesy se znak zobrazí na displeji; dalším stiskem stejné klávesy se přepne segment `V` (desetinná tečka na `P3.4`).
  - `P1.0`–`P1.7` $\to$ segmenty `A, B, C, D, E, F, G, H`
  - `P2.0`–`P2.7` $\to$ segmenty `K, M, N, P, R, S, T, U`
- **Dvoumístný displej:** Po stisku klávesy se znak objeví vlevo na displeji a předchozí znak se posune vpravo.
  - Nižší významové brány (`P0`, `P2`): bity `0`–`7` $\to$ segmenty `A, B, C, D, E, F, G, H`
  - Vyšší významové brány (`P1`, `P3`): bity `0`–`7` $\to$ segmenty `K, M, N, P, R, S, T, U`

---

## 3. Stopky

**Zadání:**
Ze tří nejnižších bran (`P0`, `P1`, `P2`) vytvořte stopky s přesností $\frac{1}{100}\,\text{s}$ s využitím časovače:
- `P2` – minuty,
- `P1` – sekundy,
- `P0` – setiny sekundy.

**Ovládání klávesnicí:**
- `F` – spuštění stopek,
- `E` – zastavení stopek,
- `0` – nulování (pouze v zastaveném stavu).

---

## 4. Hodiny

**Zadání:**
Ze tří nejnižších bran (`P0`, `P1`, `P2`) vytvořte digitální hodiny zobrazující v režimu **24 h** (`hhmmss`). K realizaci časového intervalu $1\,\text{s}$ použijte časovač.
- Před spuštěním klávesou `F` nastavte aktuální čas numerickými klávesami:
  - `C` – nastavení hodin,
  - `B` – nastavení minut,
  - `A` – nastavení sekund.
- Hodnoty zobrazte na 8místném 7segmentovém displeji s dekodérem **D345D**; údaje posílejte ve formátu **BCD** na příslušné brány.

---

## 5. Světelné noviny

**Zadání:**
Pomocí mikropočítače Atmel zobrazte na 8místném 16segmentovém displeji pohyblivý nápis (minimálně 20 znaků, posun o 1 znak vlevo každých $0{,}5\,\text{s}$) s využitím tří výstupních bran `P1`, `P2` a `P3`:

- `P1` ovládá vnější segmenty `A`–`H` (`P1.0` = `A`, …, `P1.7` = `H`),
- `P2` ovládá vnitřní segmenty `K`–`U` (`P2.0` = `K`, …, `P2.7` = `U`),
- `P3` určuje pozici znaku zprava podle významu bitů (`P3.0` vpravo až `P3.7` vlevo).

Generátor znaků uložte do paměti programu jako tabulku pro společnou anodu (**SA**) nebo společnou katodu (**SK**): na sudých adresách data segmentů `A`–`H`, na lichých data segmentů `K`–`U`.

| Typ modulu | Rozsvícení segmentu (`P1`, `P2`) | Výběr pozice (`P3`) |
| :---: | :---: | :---: |
| **SA** (společná anoda) | log. `1` | log. `0` |
| **SK** (společná katoda) | log. `0` | log. `1` |

---

## 6. Maticový displej 16 × 16 LED

**Zadání:**
Na displeji v matici $16 \times 16$ LED vytvořte pohyblivý text nebo grafický obrazec:
- **Řádky** jsou ovládány branami `P2` a `P3` v logické `1` (horní řádek `P3.7`, druhý `P3.6`, třetí `P3.5`, …, spodní řádek `P2.0`).
- **Sloupce** se řídí bity bran `P1` a `P0` (první zleva `P1.7`, druhý `P1.6`, …, poslední sloupec vpravo `P0.0`).
- Celý sloupec 16 LED může svítit najednou; zobrazení celého obrazu se realizuje rychlým multiplexním přepínáním po sloupcích (alespoň $25\times$ za sekundu, aby lidské oko blikání nepostřehlo). Kódy lze uložit jako tabulku v paměti programu nebo generovat instrukcemi mikropočítače.

---

## 7. Světelná křižovatka

**Zadání:**
Pomocí bran `P1` a `P2` proveďte řízení provozu automobilů a chodců na modelu světelné křižovatky.

### Rozmístění semaforů a přiřazení bitů

- **Auta (brána `P1`):** `S1` proti kabelu, `S2` u kabelu, `S3` vlevo od kabelu, `S4` vpravo od kabelu.
  - `P1.0` = `S1Č`, `P1.1` = `S1Ž`, `P1.2` = `S2Č`, `P1.3` = `S2Ž`, `P1.4` = `S3Č`, `P1.5` = `S3Ž`, `P1.6` = `S4Č`, `P1.7` = `S4Ž`.
  - Červená nebo žlutá se rozsvítí log. `0`; pro **zelenou** musí být oba příslušné bity v log. `1` (současně se spustí pohyb aut a generátor zvuku).
- **Chodci (brána `P2`):** `S5` vlevo od kabelu, `S6` vpravo od kabelu, `S7` levá a `S8` pravá část u kabelu, `S9` pravá a `S10` levá část proti kabelu.
  - `P2.0` = `S5Č`, `P2.1` = `S6Č`, `P2.2` = `S7Č`, `P2.3` = `S8Č`, `P2.4` = `S9Č`, `P2.5` = `S10Č` (zbývající 2 bity nevyužity).
  - Log. `0` = červená, log. `1` = zelená (současně pustí chodce a generátor zvuku).

### Časový sled řízení

Před spuštěním řízení zvolenou klávesou zablokujte křižovatku na $10\,\text{s}$ nastavením červených na všech semaforech; poté se cyklus trvale opakuje:

1. Zelená pro chodce `S8 + S10`.
2. Po $1\,\text{s}$ zapnout červenou + oranžovou na `S3 + S4`.
3. Po další $1\,\text{s}$ pustit chodce `S7 + S9` a současně auta `S3 + S4` (zelená).
4. Po $10\,\text{s}$ zastavit auta oranžovou na `S3 + S4` a chodce červenou na `S8 + S10`.
5. Po $2\,\text{s}$ nechat dojít chodce `S7 + S9`, pak je křižovatka $5\,\text{s}$ v klidu.
6. Pustit chodce `S5 + S6` a připravit auta červenou + oranžovou na `S1 + S2`.
7. Po $1\,\text{s}$ uvolnit auta na zelenou `S1 + S2` a nechat je projíždět $8\,\text{s}$ do žluté na `S1 + S2`.
8. Chodce `S5 + S6` nechat ještě $2\,\text{s}$ dojít, poté křižovatku zastavit na $5\,\text{s}$ a cyklus opakovat.

---

## 8. Osmipatrový výtah

**Zadání:**
Pomocí všech 4 bran realizujte pohyb klece elektronického modelu osmipatrového výtahu:

| Brána | Funkce |
| :---: | :--- |
| `P0` | V log. `1` potvrzuje pomocí LED přijetí stisku tlačítka v daném patře |
| `P1` | Snímá polohu klece výtahu v patrech |
| `P2` | Zjišťuje stisk přivolávacích tlačítek v patrech |
| `P3` | Řídí pohyb výtahu dolními dvěma bity: `00` = STOP, `01` = NAHORU, `10` = DOLŮ, `11` = PŘEDVOLBA přízemí |

Před vlastním řízením proveďte předvolbu přízemí; zastavení v patře trvá $5\,\text{s}$. Pomocí kláves `7`, `B`, `F` vyberte jeden ze tří režimů:
1. prosté přivolání,
2. sběr osob směrem dolů,
3. sběr osob v obou směrech pohybu klece.

---

## 9. Číslicový voltmetr (10bitový A/D převodník)

**Zadání:**
Na modulu 10bitového A/D převodníku proveďte měření napětí rychlostí cca 3 převody za $1\,\text{s}$:

- **Zobrazení výsledku:**
  - `P0` – desetiny a setiny V v kódu BCD,
  - `P1` (dolní bity) – jednotky V, bit 4 zobrazí číslici `1` v desítkách V, bit 7 znaménko mínus.
- **Řízení a čtení A/D převodníku:**
  - `P2` – dolních 8 bitů převodu,
  - `P3.0`, `P3.1` – horní 2 bity převodu,
  - `P3.3` – signál `STATUS` (`1` = probíhá převod cca $40\,\mu\text{s}$, `0` = konec převodu, data platná),
  - `P3.4` – přepínání režimu (`1` = unipolární $0\text{ až }10\,\text{V}$ s indikací LED, `0` = bipolární $-5\text{ až }+5\,\text{V}$),
  - `P3.7` – sestupnou hranou spustí převodník a aktivuje `STATUS`.
- **Ovládání:** Klávesa `1` volí unipolární režim, klávesa `2` bipolární režim, klávesa `F` zahájí měření (změna režimu až po resetu).
- **Kódování a převod do BCD:** Pro převod 10bitového slova do BCD lze použít podprogram `ČVM` (vstup ve dvojici registrů `R5` horní + `R4` dolní v doplňkovém kódu `2P`, výsledek v `R7` horní + `R6` dolní v BCD, 7. bit `R7` = znaménko mínus v bipolárním režimu).
  - *Unipolární režim:* `000h` $= 0{,}00\,\text{V}$, `3FFh` $= 10{,}23\,\text{V}$.
  - *Bipolární režim (posunutý kód):* `000h` $= -5{,}12\,\text{V}$, `1FFh` $= -0{,}01\,\text{V}$, `200h` $= 0{,}00\,\text{V}$, `3FFh` $= +5{,}11\,\text{V}$.

---

## 10. Číslicový záznamník mluveného slova

**Zadání:**
Pomocí modulu paměti **64 KB SRAM** a kombinovaného 8bitového A/D a D/A převodníku vytvořte číslicový záznamník mluveného slova se vzorkovací frekvencí $5\,\text{kHz}$ (doba záznamu cca $13\,\text{s}$ v externí RAM) a možností přehrávání na téže frekvenci.

| Signál / brána | Funkce |
| :--- | :--- |
| `P1` | Načtení nebo vyslání 8bitových dat převodníků |
| `P0` | Multiplexovaný přenos dolních 8 bitů adresy nebo 8 bitů dat z/do externí paměti SRAM |
| `P2` | Horních 8 bitů adresy externí paměti SRAM |
| `P3.2` | Při záznamu rozsvítí červenou LED a **umlčuje D/A převodník** (zabránění akustické zpětné vazbě – pískání) |
| `P3.4` | Sestupnou hranou spouští A/D převod (cca $40\,\mu\text{s}$), současně blikne žlutá LED |
| `P3.5` | Příjem signálu `STATUS` (`1` = převod probíhá, `0` = konec převodu, data platná) |
| `P3.6` (`/WR`), `P3.7` (`/RD`) | Řízení zápisu a čtení externí paměti SRAM |

**Ovládání:** Klávesa `1` zvolí záznam (červená LED), klávesa `2` zvolí přehrávání (zelená LED), klávesa `F` spustí činnost. K odměření vzorkovacího intervalu ($200\,\mu\text{s}$) použijte časovač, případně přerušení.
