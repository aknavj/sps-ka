# Metodická příručka: Řízení přípravků pomocí paralelního portu LPT

> **Téma:** Práce s paralelním portem LPT (registry, bitové váhy, zpoždění), ovládání výukových přípravků (displeje 7seg / 16seg / matice 5×7 a 8×10, klávesnice, 8bit D/A převodník, krokové motory, světelná křižovatka), paralelní kabely, měřicí systém ETC Žilina a vzorové příklady v Pascalu.

---

## Obsah

1. [Práce s paralelním portem LPT](#1-práce-s-paralelním-portem-lpt)
2. [Hlavní modul](#2-hlavní-modul)
3. [Využití jednotlivých registrů](#3-využití-jednotlivých-registrů)
4. [Světelný přípravek](#4-světelný-přípravek)
5. [Klávesnice](#5-klávesnice)
6. [Zobrazovač v matici 5×7](#6-zobrazovač-v-matici-57)
7. [Osmimístný šestnáctisegmentový displej](#7-osmimístný-šestnáctisegmentový-displej)
8. [Světelná křižovatka](#8-světelná-křižovatka)
9. [Paralelní kabel standardní](#9-paralelní-kabel-standardní)
10. [Paralelní kabel nestandardní](#10-paralelní-kabel-nestandardní)
11. [Měřicí systém ETC Žilina (Slovensko)](#11-měřicí-systém-etc-žilina-slovensko)
12. [Příklady PASCAL](#12-příklady-pascal)
13. [Literatura](#13-literatura)

---

## 1. Práce s paralelním portem LPT

Paralelní port poskytuje celkem **17 rychlých digitálních linek TTL** ($U_L = 0\text{ V}$, $U_H = +5\text{ V}$, $I_{\max} = 10\text{ mA}$). Bohužel nejsou odolné proti zkratu ani proti přiloženému cizímu napětí. Komunikační rychlost může dosahovat až $1\text{ MB/s}$ při délce kabelu do $2\text{ m}$; při větší délce je nutné kvůli přechodným jevům (nabíjení a vybíjení parazitních kapacit kabelu) rychlost snížit tak, aby časové průběhy zůstaly přibližně obdélníkové a nikoli exponenciální.

V Pascalu se ke všem linkám přistupuje pomocí registrů umístěných na následujících adresách s tzv. **offsetem** (posunutím vůči základní adrese):

1. **Základní (bázová) adresa (`BA`)**:
   - **LPT1:** `BA = $378` (hexadecimálně) = `888` (dekadicky)
   - **LPT2:** `BA = $278` (hexadecimálně) = `632` (dekadicky)
2. **Datový registr (`OFF = 0`)** — výstup dat `D0` až `D7` ve standardním režimu SPP; v jiných režimech (BPP, ECP, EPP) lze použít i jako vstup.
3. **Stavový registr (`OFF = 1`)** — načtení 5 linek o stavu tiskárny (pouze čtení).
4. **Řídicí registr (`OFF = 2`)** — výstup i načtení 4 linek řízení funkcí.

Na začátku programu je vhodné deklarovat základní adresu jako konstantu (hexadecimální čísla v Pascalu se zapisují s prefixem `$`):

```pascal
const
  BA = $378;   { LPT1 — hexadecimálně }
  { nebo: const BA = 632; pro LPT2 }
```

### Zápis do registru (datový a řídicí registr)

Zapsané číslo zůstává na výstupu zapamatováno až do dalšího zápisu na port:

```pascal
Port[BA + OFF] := X;
Port[$37A]     := X;
Port[888 + 2]  := X;
```

### Načtení z registru (stavový a řídicí registr)

```pascal
X := Port[BA + OFF];
X := Port[$279];
X := Port[632 + 2];
```

> **Upozornění:** Při práci s řídicím registrem jako se vstupem je nutné před příkazem čtení zapsat do registru hodnoty tak, aby se na příslušných linkách buzených otevřenými kolektory objevila **log. 1**, kterou pak může vnější obvod (tlačítko, spínací tranzistor) stáhnout na **log. 0** — jinak budou výstupy trvale v log. 0 a jinou hodnotu nebude možné přečíst.

### Datový typ a bitové váhy

Proměnnou `X` je nutné deklarovat jako `Byte` (8 bitů, rozsah `0..255` dekadicky, resp. `$00..$FF` hexadecimálně):

```pascal
var
  X : Byte;
```

Při použití jiných typů (`Word`, `Integer`, `Real`) může dojít k chybám při vysílání na port. Zapsání log. 1 do příslušného bitu rozsvítí příslušnou LED diodu:

| Datové bity | `D7` | `D6` | `D5` | `D4` | `D3` | `D2` | `D1` | `D0` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Binární řády** | $2^7$ | $2^6$ | $2^5$ | $2^4$ | $2^3$ | $2^2$ | $2^1$ | $2^0$ |
| **Dekadická hodnota** | 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |

**Příklad:** Chceme rozsvítit 2 krajní LED (bity `D7` a `D0`):
$$X = 2^7 + 2^0 = 128 + 1 = 129\text{ (dek)} = \text{\texttt{\$81}}\text{ (hex)}$$
Každá čtveřice bitů představuje jednu šestnáctkovou číslici `0`–`9`, `A`–`F`. Vysílaná čísla lze získat přímým zápisem konstanty, čtením z tabulky, aritmetickými a logickými funkcemi nebo generátorem náhodných čísel.

### Zpoždění v programu

Přístup na port je velmi rychlý a LED by blikaly neviditelně; proto se vkládá časové zpoždění:

```pascal
Delay(n);           { celé číslo n udává čas v milisekundách }
```

nebo prázdnou čekací smyčkou:

```pascal
for n := 0 to z do
begin
end;
```

Maximální hodnota `z` závisí na datovém typu `n` (pro `Byte` je `255`, pro `Word` je `65535`). Na rychlém procesoru lze vnořit druhou smyčku s další řídicí proměnnou.

---

## 2. Hlavní modul

Přípravek obsahuje následující části:

1. Sedmisegmentový displej
2. Dvojitá sedmisegmentovka
3. Osmibitový D/A převodník
4. Budič krokových motorů

### 2.1 Sedmisegmentový displej

Ovládání probíhá datovými bity `D0`–`D7`, které přímo odpovídají segmentům:

| Bit | `D0` | `D1` | `D2` | `D3` | `D4` | `D5` | `D6` | `D7` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Segment** | `A` | `B` | `C` | `D` | `E` | `F` | `G` | `H` (tečka) |

```text
    ── A ──
   │       │
   F       B
   │       │
    ── G ──
   │       │
   E       C
   │       │
    ── D ──  · H
```

**Příklad:** Písmeno `P` s desetinnou tečkou používá segmenty `H, G, F, E, B, A`:
$$X = 2^7 + 2^6 + 2^5 + 2^4 + 2^1 + 2^0 = 243\text{ (dek)} = \text{\texttt{\$F3}}\text{ (hex)}$$

![Alfanumerické znaky na 7segmentovém displeji](obrazky/lpt-obr-01-sedmisegmentovy-displej-znaky.png)

### 2.2 Dvojitá sedmisegmentovka

Modul je řízen hexadecimálním dekodérem, který každou čtveřici datových bitů (`D7`–`D4` a `D3`–`D0`) převede přímo na znaky `0`–`9`, `A`–`F`.

### 2.3 Osmibitový D/A převodník

Převodník s výstupními operačními zesilovači je řízen přímo datovým registrem (`0..255`). Vyslanému číslu odpovídá napětí na bipolárních výstupech:

- **Osciloskopový výstup:** $-5\text{ V}$ až $+5\text{ V}$ (krok cca $40\text{ mV}$) s pasivní RC dolní propustí ($R = 1\text{ k}\Omega$, $C = 1\text{ nF}$, mezní kmitočet $f_k \approx 160\text{ kHz}$). Lze připojit jen zátěž s velkým vstupním odporem ($> 1\text{ M}\Omega$ — voltmetr, osciloskop, zesilovač).
- **Výkonový výstup:** $-8\text{ V}$ až $+8\text{ V}$ (krok cca $62\text{ mV}$). Lze zatěžovat proudem až do $0{,}3\text{ A}$ (malý stejnosměrný motor, reproduktor, žárovka apod.).

### 2.4 Budič krokových motorů

Modul ovládá 2 čtyřfázové krokové motory:

- **1. motor (dolní 4 bity):** `D0 = F1`, `D1 = F2`, `D2 = F3`, `D3 = F4`
- **2. motor (horní 4 bity):** `D4 = F1`, `D5 = F2`, `D6 = F3`, `D7 = F4`

Motory se řídí postupným spínáním fází dvěma způsoby:

- **Čtyřtaktní řízení (plný úhel kroku):** `F1+F2` → `F2+F3` → `F3+F4` → `F4+F1` (hodnoty `3, 6, 12, 9`)
- **Osmitaktní řízení (poloviční úhel kroku):** `F1+F2` → `F2` → `F2+F3` → `F3` → `F3+F4` → `F4` → `F4+F1` → `F1` (hodnoty `3, 2, 6, 4, 12, 8, 9, 1`)

Opačného směru otáčení se dosáhne obráceným pořadím buzení fází (doporučuje se uložit kroky do tabulky a vysílat je ve smyčce). Počet kroků na otáčku bývá několik desítek až několik set.

> **Upozornění:** Minimální doba mezi kroky činí **2 ms** (500 kroků/s), jinak se motor nerozběhne (nemá dostatečný záběrný mechanický moment).

---

## 3. Využití jednotlivých registrů

Přípravky pro složitější funkce využívají kromě datového registru také stavový a řídicí registr:

| Registr / řád | Bit 7 | Bit 6 | Bit 5 | Bit 4 | Bit 3 | Bit 2 | Bit 1 | Bit 0 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Stavový registr (`BA + 1`)** | `/S7` | `S6` | `S5` | `S4` | `S3` | `—` | `—` | `—` |
| **Řídicí registr (`BA + 2`)** | `—` | `—` | `—` | `—` | `/Ř3` | `Ř2` | `/Ř1` | `/Ř0` |
| **Binární váha** | $2^7$ | $2^6$ | $2^5$ | $2^4$ | $2^3$ | $2^2$ | $2^1$ | $2^0$ |
| **Dekadická hodnota** | 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |

- Bity označené lomítkem (`/`) jsou **hardwarově negovány**. Většina školních přípravků má vlastní HW negátor; pokud ne, použije se operace `XOR $80` (`XOR 128`) pro stavový registr a `XOR $0B` (`XOR 11`) pro řídicí registr.
- Bity označené pomlčkou (`—`) jsou nevýznamné a mohou nabývat libovolné hodnoty — před testováním je nutné je **zamaskovat** pomocí operací `AND` (nulování bitů) nebo `OR` (nastavení bitů).
- Stavový registr lze pouze číst (`X := Port[BA + 1]`). Řídicí registr umožňuje zápis i čtení; před čtením je nutné nastavit linky na log. 1, např. `Port[BA + 2] := 4` nebo `Port[BA + 2] := X XOR 11`.

### Označení signálů pro tiskárnu

| Stavový registr (`BA + 1`) | Signál tiskárny | Řídicí registr (`BA + 2`) | Signál tiskárny |
| :--- | :--- | :--- | :--- |
| `/S7` | `BUSY` | `/Ř3` | `SLCT IN` |
| `S6` | `ACK` | `Ř2` | `INIT` |
| `S5` | `PE` | `/Ř1` | `AUTOFEED` |
| `S4` | `SELECT` | `/Ř0` | `STROBE` |
| `S3` | `ERROR` | — | — |

---

## 4. Světelný přípravek

Přípravek obsahuje tři zobrazovací moduly:

1. Čtyřnásobná sedmisegmentovka
2. Šestnáctisegmentovka
3. Maticový displej 8×10 bodů

### 4.1 Čtyřnásobná sedmisegmentovka

Pracuje podobně jako dvojitá sedmisegmentovka, ale data je nutné posílat dvakrát a zápis do vyrovnávacích registrů (bufferů) řídit strobovacími impulsy přes řídicí registr:

1. Vynulování řídicího registru: `Port[BA + 2] := 0;`
2. Zápis dat na datový port: `Port[BA] := X;`
3. Strobovací impuls:
   - bit `Ř0` (`1`) zapíše data do **nižších řádů**,
   - bit `Ř1` (`2`) zapíše data do **vyšších řádů**,
   - oba bity (`3`) zapíší data do **obou částí současně**.

```pascal
Port[BA + 2] := 1;  { strobovací impuls pro nižší řády }
Port[BA + 2] := 0;  { nulování řídicího registru }
```

Před opětovným zápisem je nutné vložit krátké zpoždění (několik $\mu\text{s}$ čekací smyčkou), aby monostabilní klopné obvody dokončily zápis do registrů. Lze zobrazovat např. čas (`hhmm`, `mmss`) nebo datum (`ddmm`).

### 4.2 Šestnáctisegmentovka

Šestnáctisegmentovka („anglická vlajka“) se ovládá shodně jako čtyřnásobná sedmisegmentovka: **nižší řád** (strob `1`) zapisuje **vnější segmenty `A`–`H`**, **vyšší řád** (strob `2`) zapisuje **vnitřní segmenty `K`–`U`** (segment `V` — desetinná tečka — není v přípravku zapojen):

```text
    ── A ── ── B ──
   │ \     │     / │
   H  K    M    N  C
   │    \  │  /    │
    ── U ── ── P ──
   │    /  │  \    │
   G  T    S    R  D
   │ /     │     \ │
    ── F ── ── E ──  · V (nezapojen)
```

| Datový bit | Vnější segment (strob `1`) | Vnitřní segment (strob `2`) |
| :---: | :---: | :---: |
| `D0` | `A` | `K` |
| `D1` | `B` | `M` |
| `D2` | `C` | `N` |
| `D3` | `D` | `P` |
| `D4` | `E` | `R` |
| `D5` | `F` | `S` |
| `D6` | `G` | `T` |
| `D7` | `H` | `U` |

![Standardní alfanumerické znaky na 16segmentovém displeji](obrazky/lpt-obr-02-sestnactisegmentovy-displej-znaky.png)

### 4.3 Maticový displej 8×10 bodů

- **Sloupce (8 bodů v řádku):** řízeny 8 bity datového registru (`D7` u konektoru, shodně s modulem 8 LED).
- **Výběr řádku:** 4 bity řídicího registru (`0` = horní řádek, `9` = dolní řádek; kombinace `10`–`15` displej zhasnou).

Doporučený postup multiplexování řádků:
1. Zhasnout (vynulovat) datový registr,
2. vybrat číslo řádku v řídicím registru (`0..9`),
3. vyslat datový vzorek řádku,
4. vyčkat (např. `Delay(1)` = $1\text{ ms}$),
5. zhasnout řádek a přejít na další.

Aby obraz neblikal, musí se celý displej obnovovat alespoň $25\times$ za sekundu. Při $1\text{ ms}$ na řádek trvá vykreslení všech 10 řádků $10\text{ ms}$ ($0{,}01\text{ s}$); zopakováním téhož snímku $100\times$ vznikne zobrazení dlouhé přesně $1\text{ s}$.

---

## 5. Klávesnice

Šestnáctitlačítková klávesnice se čte ze **stavového registru (`BA + 1`)**:

- **`S7`** — indikace stisku libovolné klávesy,
- **`S6, S5, S4, S3`** — 4bitový kód klávesy (`0..15`),
- **`S2, S1, S0`** — nevýznamné bity.

Při nestisknutém tlačítku svítí na displeji klávesnice desetinná tečka, při stisku hexadecimální kód klávesy. Kodér si kód poslední stisknuté klávesy pamatuje na výstupu, proto je v programu nutné testovat stisk i uvolnění tlačítka. Pro získání správné dekadické hodnoty kódu klávesy je potřeba zamaskovat nejvyšší bit (`AND 127` / `AND $7F`) a výsledek posunout o 3 bity vpravo (`DIV 8`):

```pascal
X := (Port[BA + 1] and 127) div 8;
```

---

## 6. Zobrazovač v matici 5×7

Přípravek se řídí pouze dolními 6 bity datového registru (`D0`–`D5`), což umožňuje zobrazit **64 napevno uložených znaků** z interního kodéru (horní 2 bity `D6`, `D7` jsou libovolné).

Jas znaků lze plynule regulovat (stmívat) rychlým střídáním kódu znaku a prázdného znaku (`0`) — PWM regulace jasu (doporučená minimální doba svícení je $1\text{ ms}$):

```pascal
Port[BA] := 60;  { rozsvítí znak dle kódu }
Delay(2);
Port[BA] := 0;   { zhasne znak (prázdný znak) }
Delay(8);
```

### Alfanumerické znaky zobrazitelné na maticovém displeji 5×7

![Matice 5x7 – řada 1](obrazky/lpt-obr-03-matice-5x7-rada-1.gif)

![Matice 5x7 – řada 2](obrazky/lpt-obr-04-matice-5x7-rada-2.gif)

![Matice 5x7 – řada 3](obrazky/lpt-obr-05-matice-5x7-rada-3.gif)

![Matice 5x7 – řada 4](obrazky/lpt-obr-06-matice-5x7-rada-4.gif)

![Matice 5x7 – řada 5](obrazky/lpt-obr-07-matice-5x7-rada-5.gif)

![Matice 5x7 – řada 6](obrazky/lpt-obr-08-matice-5x7-rada-6.gif)

---

## 7. Osmimístný šestnáctisegmentový displej

Přípravek umožňuje zobrazovat 8 pozic textu (včetně běžícího nápisu). Kódy segmentů jsou shodné se 16segmentovkou v kapitole 4.2, navíc se však vybírá pozice znaku jedničkou v příslušném datovém bitu (`D7` úplně vlevo až `D0` úplně vpravo) se strobovacím impulsem přes **třetí bit řídicího registru (`4`)**.

Typický postup multiplexování:
1. Vybrat pozici znaku (strob `4`),
2. rozsvítit vnitřní segmenty (strob `2`),
3. rozsvítit vnější segmenty (strob `1`),
4. vyčkat (např. `Delay(1)`),
5. zhasnout vnitřní a poté vnější segmenty (ve stejném pořadí jako rozsvícení, aby měly stejnou dobu svitu a tedy shodný jas),
6. přejít na další pozici.

Pro neblikající zobrazení je nutná obnovovací frekvence alespoň $25\text{ Hz}$. Posun běžícího textu (např. po $0{,}5\text{ s}$) nelze odměřovat prostým `Delay`, ale počtem průchodů vykreslovací smyčky celého displeje.

---

## 8. Světelná křižovatka

Přípravek řídí 4 semafory pro auta (`S1`–`S4`: červená `R`, žlutá `Y`, zelená `G` a zelená šipka `G>`) a 4 semafory pro chodce (`S5`–`S8`: červená `R`, zelená `G`). Kódy se zapisují přes datový registr a do příslušných registrů se přepisují strobovacími impulsy v řídicím registru:

### Semafory pro auta (`S1`–`S4`)

| Datové bity | `D7` | `D6` | `D5` | `D4` | `D3` | `D2` | `D1` | `D0` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Barva světla** | `R` | `Y` | `G` | `G>` | `R` | `Y` | `G` | `G>` |
| **Semafory aut** | `S4` / `S2` | `S4` / `S2` | `S4` / `S2` | `S4` / `S2` | `S3` / `S1` | `S3` / `S1` | `S3` / `S1` | `S3` / `S1` |

### Semafory pro chodce (`S5`–`S8`)

| Datové bity | `D7` | `D6` | `D5` | `D4` | `D3` | `D2` | `D1` | `D0` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Barva světla** | `R` | `G` | `R` | `G` | `R` | `G` | `R` | `G` |
| **Semafory chodců** | `S8` | `S8` | `S7` | `S7` | `S6` | `S6` | `S5` | `S5` |

### Strobovací impulsy v řídicím registru (`BA + 2`)

- **Bit `Ř0` (`1`)** — nastaví současně semafory aut **`S1` a `S2`** (`D3..D0` = `S1`, `D7..D4` = `S2`).
- **Bit `Ř1` (`2`)** — nastaví současně semafory aut **`S3` a `S4`** (`D3..D0` = `S3`, `D7..D4` = `S4`).
- **Bit `Ř2` (`4`)** — nastaví všechny semafory chodců **`S5`–`S8`**.

### Uspořádání semaforů na křižovatce

- **Sever (horní rameno):** vlevo auta `S4`, přechod `S8`–`S8`, vpravo auta `S1`
- **Východ (pravé rameno, přívod KABEL):** přechod `S5`–`S5`
- **Jih (dolní rameno):** vlevo auta `S3`, přechod `S6`–`S6`, vpravo auta `S2`
- **Západ (levé rameno):** přechod `S7`–`S7`

![Uspořádání semaforů aut a chodců na křižovatce](obrazky/lpt-obr-09-krizovatka-semafory.gif)

---

## 9. Paralelní kabel standardní

Doporučený v knize *HW učebnice pro pokročilé* (LapLink / 4bitový přenos). Umožňuje současný obousměrný přenos 4 datových bitů (`D0`–`D3`) a 1 kontrolního bitu (`D4`) mezi dvěma PC (vysílání datovým registrem, příjem stavovým registrem).

| PC1 registr | PC1 linka | PC1 pin | ↔ | PC2 pin | PC2 linka | PC2 registr |
| :---: | :--- | :---: | :-: | :---: | :--- | :---: |
| `D0` | `DATA0` | 2 | → | 15 | `ERROR` | `S3` |
| `D1` | `DATA1` | 3 | → | 13 | `SELECT` | `S4` |
| `D2` | `DATA2` | 4 | → | 12 | `PE` | `S5` |
| `D3` | `DATA3` | 5 | → | 10 | `ACK` | `S6` |
| `D4` | `DATA4` | 6 | → | 11 | `/BUSY` | `/S7` |
| `S3` | `ERROR` | 15 | ← | 2 | `DATA0` | `D0` |
| `S4` | `SELECT` | 13 | ← | 3 | `DATA1` | `D1` |
| `S5` | `PE` | 12 | ← | 4 | `DATA2` | `D2` |
| `S6` | `ACK` | 10 | ← | 5 | `DATA3` | `D3` |
| `/S7` | `/BUSY` | 11 | ← | 6 | `DATA4` | `D4` |
| `—` | `GND` | 18–25 | ↔ | 18–25 | `GND` | `—` |

Při načtení ze stavového registru je nutné invertovat `/S7` (`XOR 128`) a posunout výsledek o 3 bity vpravo (`DIV 8`). Přenášená čísla mají rozsah `0..15` (`$0..$F`) při 4 datových + 1 řídicím bitu, nebo `0..31` (`$0..$1F`) při 5 datových bitech.

**Příklad přenosu z PC1 do PC2:**

```pascal
{ PC1 — vysílání }
Port[BA] := X;

{ PC2 — příjem }
X := (Port[BA + 1] xor 128) div 8;
```

---

## 10. Paralelní kabel nestandardní

Kabel s rozšířeným obousměrným přenosem **8 datových bitů (`D0`–`D7`) + 1 kontrolního bitu (`/Ř3`)**. Do datových linek `D0`–`D2` je **nutné vložit ochranné rezistory $R > 470\ \Omega$**, aby nedošlo ke zničení portu při rozdílných logických úrovních mezi datovým a řídicím registrem.

| Ochrana | PC1 registr | PC1 linka | PC1 pin | ↔ | PC2 pin | PC2 linka | PC2 registr | Ochrana |
| :---: | :---: | :--- | :---: | :-: | :---: | :--- | :---: | :---: |
| $R > 470\ \Omega$ | `D0` | `DATA0` | 2 | → | 1 | `/STROBE` | `/Ř0` | — |
| $R > 470\ \Omega$ | `D1` | `DATA1` | 3 | → | 14 | `/AUTOFEED` | `/Ř1` | — |
| $R > 470\ \Omega$ | `D2` | `DATA2` | 4 | → | 16 | `INIT` | `Ř2` | — |
| — | `D3` | `DATA3` | 5 | → | 15 | `ERROR` | `S3` | — |
| — | `D4` | `DATA4` | 6 | → | 13 | `SELECT` | `S4` | — |
| — | `D5` | `DATA5` | 7 | → | 12 | `PE` | `S5` | — |
| — | `D6` | `DATA6` | 8 | → | 10 | `ACK` | `S6` | — |
| — | `D7` | `DATA7` | 9 | → | 11 | `/BUSY` | `/S7` | — |
| — | `/Ř3` | `/SLCTIN` | 17 | ↔ | 17 | `/SLCTIN` | `/Ř3` | — |
| — | `/Ř0` | `/STROBE` | 1 | ← | 2 | `DATA0` | `D0` | $R > 470\ \Omega$ |
| — | `/Ř1` | `/AUTOFEED` | 14 | ← | 3 | `DATA1` | `D1` | $R > 470\ \Omega$ |
| — | `Ř2` | `INIT` | 16 | ← | 4 | `DATA2` | `D2` | $R > 470\ \Omega$ |
| — | `S3` | `ERROR` | 15 | ← | 5 | `DATA3` | `D3` | — |
| — | `S4` | `SELECT` | 13 | ← | 6 | `DATA4` | `D4` | — |
| — | `S5` | `PE` | 12 | ← | 7 | `DATA5` | `D5` | — |
| — | `S6` | `ACK` | 10 | ← | 8 | `DATA6` | `D6` | — |
| — | `/S7` | `/BUSY` | 11 | ← | 9 | `DATA7` | `D7` | — |
| — | `—` | `GND` | 18–25 | ↔ | 18–25 | `GND` | `—` | — |

Čtení se provádí složením horních 5 bitů ze stavového registru (`(Port[BA + 1] xor 128) and 248`) a dolních 3 bitů z řídicího registru (`(Port[BA + 2] xor 3) and 7`). Před čtením z řídicího registru se jeho výstupy s otevřeným kolektorem musí nastavit na log. 1 (`15 xor 11 = 4`).

**Příklad přenosu z PC2 do PC1:**

```pascal
{ PC2 — vysílání dat s potvrzovacím impulsem na /Ř3 }
Port[BA]     := X;
Port[BA + 2] := 12;
Delay(n);
Port[BA + 2] := 4;

{ PC1 — příjem dat }
Port[BA + 2] := 15 xor 11;
if (Port[BA + 2] and 8) = 8 then
  X := ((Port[BA + 1] xor 128) and 248) + ((Port[BA + 2] xor 3) and 7);
```

---

## 11. Měřicí systém ETC Žilina (Slovensko)

Systém se dodává ve volitelné sestavě tří typů přístrojů (lze je kombinovat i řetězit s rozdílnými adresami modulů):

- **Generátor libovolných průběhů signálů M 631**
- **Dvoukanálový osciloskop M 621**
- **Logický analyzátor číslicových dějů M 611**

Moduly se vyrábějí jako interní zásuvné karty (kromě logického analyzátoru) nebo externí jednotky připojitelné přes **LPT port v režimu EPP** (nastavuje se v BIOSu; průchozí konektor v modulu s adresou 0 umožňuje zachovat tiskárnu) či přes USB převodník. Pracují již od PC 486 / 16 MB RAM s Windows 98 a vyššími (ověřeno zejména s Pentium MMX 233 MHz; vlastní měření rychlost PC neovlivňuje, protože moduly mají vlastní časování a vyrovnávací paměti).

### 11.1 Generátor M 631

Dvoukanálový zdroj signálů s 8bitovými D/A převodníky, nezávislým nastavením amplitudy, stejnosměrného posuvu a volitelným výstupním odporem $50\ \Omega$. Průběhy lze volit předdefinované (sinus, obdélník, pila), definovat matematickým vzorcem nebo nakreslit kurzorem. Kmitočtový rozsah je pro NF aplikace do $1\text{ MHz}$ (při vyšších kmitočtech se projevuje digitální zkreslení). Drobnými omezeními je pevná celočíselná vazba kmitočtu kanálu B na kanál A ($1$–$99\times$) a absence externího rozmítání.

### 11.2 Osciloskop M 621

Dvoukanálový digitální osciloskop se vzorkováním do $50\text{ MSa/s}$ (měřené signály do $1\text{ MHz}$), citlivostí $10\text{ mV/d}$ až $5\text{ V/d}$, DC/AC vazbou a napěťovým posuvem. Synchronizace (spouštění) je možná z kanálu A, B i externího vstupu s volbou úrovně a náběžné/sestupné hrany. Pokročilé funkce zahrnují ukládání průběhů na disk, režim **X–Y** (Lissajousovy obrazce), kurzorová měření ($U_{\max}, T, f$) a **rychlou Fourierovu transformaci (FFT)** pro zobrazení amplitudového i fázového spektra.

### 11.3 Logický analyzátor M 611

Zobrazuje současně časové průběhy až ve **32 digitálních kanálech** (úrovně log. 0 / log. 1). Spouštění lze nastavit libovolnou kombinací podmínek (`0`, `1`, `X` – nezáleží) na jednotlivých kanálech, přičemž průběžný zápis do paměti umožňuje sledovat i děje **před splněním spouštěcí podmínky** (pre-trigger). Nezbytný pro analýzu kombinačních a sekvenčních obvodů, sběrnic, pamětí a jednočipových mikropočítačů (např. ATMEL 89C52).

Ve školních laboratořích se systém používá pro měření derivačních a integračních RC článků, výkonového zesilovače TBA 810 (5 W), práce SOČ a praktickou výuku předmětů EPO, ELM a ELT.

---

## 12. Příklady PASCAL

### 12.1 Vysílání čísel `0`–`255` na LPT port

```pascal
program LPT; { vyslání čísel 0-255 na LPT port }

uses
  CRT;

const
  BA = $378; { LPT1 }

var
  Ch : Char;

procedure vystup;
var
  n, k : Byte;
  m    : Word;
begin
  repeat
    { Inline($FA); }               { zákaz přerušení }
    for n := 0 to 255 do
    begin
      Port[BA] := n;               { 8bitový výstup }
      for m := 0 to 65535 do
      begin
        for k := 0 to 5 do ;       { zpomalovací smyčka }
      end;
    end;
    { Inline($FB); }               { povolení přerušení }
  until KeyPressed;
  Ch := ReadKey;
  Port[BA] := $99;
end;

begin
  ClrScr;
  repeat
    writeln('Konec = Esc');
    vystup;
  until Ch = Chr(27);
end.
```

### 12.2 Zobrazení znaků na šestnáctisegmentovce s využitím dvourozměrného pole

```pascal
program sestnactsegmentovka;

uses
  CRT;

const
  BA = $378; { LPT1 }

var
  Ch : Char;
  zn : array[0..127, 0..1] of Byte;

procedure data;
begin
  { standardní znaky (index 0..63): [i,0] = vnější segmenty, [i,1] = vnitřní segmenty }
  zn[0,0]  := $00; zn[0,1]  := $00; { prázdný znak }
  zn[1,0]  := $21; zn[1,1]  := $03; { vykřičník }
  zn[2,0]  := $80; zn[2,1]  := $02; { uvozovky }
  zn[3,0]  := $3C; zn[3,1]  := $AA; { # }
  zn[4,0]  := $BB; zn[4,1]  := $AA; { $ }
  zn[5,0]  := $99; zn[5,1]  := $EE; { procenta }
  zn[6,0]  := $79; zn[6,1]  := $93; { ampersand }
  zn[7,0]  := $00; zn[7,1]  := $04; { horní čárka }
  zn[8,0]  := $00; zn[8,1]  := $14; { levá kulatá závorka }
  zn[9,0]  := $00; zn[9,1]  := $41; { pravá kulatá závorka }
  zn[10,0] := $00; zn[10,1] := $FF; { hvězdička }
  zn[11,0] := $00; zn[11,1] := $AA; { plus }
  zn[12,0] := $00; zn[12,1] := $40; { dolní čárka }
  zn[13,0] := $00; zn[13,1] := $88; { minus }
  zn[14,0] := $20; zn[14,1] := $00; { tečka }
  zn[15,0] := $00; zn[15,1] := $44; { lomítko }
  zn[16,0] := $E1; zn[16,1] := $22; { 0 }
  zn[17,0] := $00; zn[17,1] := $22; { 1 }
  zn[18,0] := $61; zn[18,1] := $82; { 2 }
  zn[19,0] := $21; zn[19,1] := $A2; { 3 }
  zn[20,0] := $80; zn[20,1] := $A2; { 4 }
  zn[21,0] := $A1; zn[21,1] := $A0; { 5 }
  zn[22,0] := $E1; zn[22,1] := $A0; { 6 }
  zn[23,0] := $01; zn[23,1] := $22; { 7 }
  zn[24,0] := $E1; zn[24,1] := $A2; { 8 }
  zn[25,0] := $A1; zn[25,1] := $A2; { 9 }
  zn[26,0] := $21; zn[26,1] := $00; { dvojtečka }
  zn[27,0] := $01; zn[27,1] := $40; { středník }
  zn[28,0] := $30; zn[28,1] := $44; { levá šipka, menší }
  zn[29,0] := $30; zn[29,1] := $88; { rovnítko }
  zn[30,0] := $30; zn[30,1] := $11; { pravá šipka, větší }
  zn[31,0] := $07; zn[31,1] := $28; { otazník }
  zn[32,0] := $7F; zn[32,1] := $A0; { zavináč }
  zn[33,0] := $CF; zn[33,1] := $88; { A }
  zn[34,0] := $3F; zn[34,1] := $2A; { B }
  zn[35,0] := $F3; zn[35,1] := $00; { C }
  zn[36,0] := $3F; zn[36,1] := $22; { D }
  zn[37,0] := $F3; zn[37,1] := $80; { E }
  zn[38,0] := $C3; zn[38,1] := $80; { F }
  zn[39,0] := $FB; zn[39,1] := $08; { G }
  zn[40,0] := $CC; zn[40,1] := $88; { H }
  zn[41,0] := $33; zn[41,1] := $22; { I }
  zn[42,0] := $63; zn[42,1] := $22; { J }
  zn[43,0] := $C0; zn[43,1] := $94; { K }
  zn[44,0] := $F0; zn[44,1] := $00; { L }
  zn[45,0] := $CC; zn[45,1] := $05; { M }
  zn[46,0] := $CC; zn[46,1] := $11; { N }
  zn[47,0] := $FF; zn[47,1] := $00; { O }
  zn[48,0] := $C7; zn[48,1] := $88; { P }
  zn[49,0] := $FF; zn[49,1] := $10; { Q }
  zn[50,0] := $C7; zn[50,1] := $98; { R }
  zn[51,0] := $BB; zn[51,1] := $88; { S }
  zn[52,0] := $03; zn[52,1] := $22; { T }
  zn[53,0] := $FC; zn[53,1] := $00; { U }
  zn[54,0] := $C0; zn[54,1] := $44; { V }
  zn[55,0] := $CC; zn[55,1] := $50; { W }
  zn[56,0] := $00; zn[56,1] := $55; { X }
  zn[57,0] := $00; zn[57,1] := $25; { Y }
  zn[58,0] := $33; zn[58,1] := $44; { Z }
  zn[59,0] := $E1; zn[59,1] := $00; { levá hranatá závorka }
  zn[60,0] := $00; zn[60,1] := $11; { zpětné lomítko }
  zn[61,0] := $1E; zn[61,1] := $00; { pravá hranatá závorka }
  zn[62,0] := $00; zn[62,1] := $50; { stříška }
  zn[63,0] := $30; zn[63,1] := $00; { podtržítko }

  { inverzní znaky (index 64..127) }
  zn[64,0]  := $FF; zn[64,1]  := $FF;
  zn[65,0]  := $DE; zn[65,1]  := $FC;
  zn[66,0]  := $7F; zn[66,1]  := $FD;
  zn[67,0]  := $C3; zn[67,1]  := $55;
  zn[68,0]  := $44; zn[68,1]  := $55;
  zn[69,0]  := $66; zn[69,1]  := $11;
  zn[70,0]  := $86; zn[70,1]  := $6C;
  zn[71,0]  := $FF; zn[71,1]  := $FB;
  zn[72,0]  := $FF; zn[72,1]  := $EB;
  zn[73,0]  := $FF; zn[73,1]  := $BE;
  zn[74,0]  := $FF; zn[74,1]  := $00;
  zn[75,0]  := $FF; zn[75,1]  := $55;
  zn[76,0]  := $FF; zn[76,1]  := $BF;
  zn[77,0]  := $FF; zn[77,1]  := $77;
  zn[78,0]  := $DF; zn[78,1]  := $FF;
  zn[79,0]  := $FF; zn[79,1]  := $BB;
  zn[80,0]  := $1E; zn[80,1]  := $DD;
  zn[81,0]  := $FF; zn[81,1]  := $DD;
  zn[82,0]  := $9E; zn[82,1]  := $7D;
  zn[83,0]  := $DE; zn[83,1]  := $5D;
  zn[84,0]  := $7F; zn[84,1]  := $5D;
  zn[85,0]  := $5E; zn[85,1]  := $5F;
  zn[86,0]  := $1E; zn[86,1]  := $5F;
  zn[87,0]  := $FE; zn[87,1]  := $DD;
  zn[88,0]  := $1E; zn[88,1]  := $5D;
  zn[89,0]  := $5E; zn[89,1]  := $5D;
  zn[90,0]  := $DE; zn[90,1]  := $FF;
  zn[91,0]  := $FE; zn[91,1]  := $BF;
  zn[92,0]  := $CF; zn[92,1]  := $BB;
  zn[93,0]  := $CF; zn[93,1]  := $77;
  zn[94,0]  := $CF; zn[94,1]  := $EE;
  zn[95,0]  := $F8; zn[95,1]  := $D7;
  zn[96,0]  := $80; zn[96,1]  := $5F;
  zn[97,0]  := $30; zn[97,1]  := $77;
  zn[98,0]  := $C0; zn[98,1]  := $D5;
  zn[99,0]  := $0C; zn[99,1]  := $FF;
  zn[100,0] := $C0; zn[100,1] := $DD;
  zn[101,0] := $0C; zn[101,1] := $7F;
  zn[102,0] := $3C; zn[102,1] := $7F;
  zn[103,0] := $04; zn[103,1] := $F7;
  zn[104,0] := $33; zn[104,1] := $77;
  zn[105,0] := $CC; zn[105,1] := $DD;
  zn[106,0] := $9C; zn[106,1] := $DD;
  zn[107,0] := $3F; zn[107,1] := $6B;
  zn[108,0] := $0F; zn[108,1] := $FF;
  zn[109,0] := $33; zn[109,1] := $FA;
  zn[110,0] := $33; zn[110,1] := $EE;
  zn[111,0] := $00; zn[111,1] := $FF;
  zn[112,0] := $38; zn[112,1] := $77;
  zn[113,0] := $00; zn[113,1] := $EF;
  zn[114,0] := $38; zn[114,1] := $67;
  zn[115,0] := $44; zn[115,1] := $77;
  zn[116,0] := $FC; zn[116,1] := $DD;
  zn[117,0] := $03; zn[117,1] := $FF;
  zn[118,0] := $3F; zn[118,1] := $BB;
  zn[119,0] := $33; zn[119,1] := $AF;
  zn[120,0] := $FF; zn[120,1] := $AA;
  zn[121,0] := $FF; zn[121,1] := $DA;
  zn[122,0] := $CC; zn[122,1] := $BB;
  zn[123,0] := $1E; zn[123,1] := $FF;
  zn[124,0] := $FF; zn[124,1] := $EE;
  zn[125,0] := $E1; zn[125,1] := $FF;
  zn[126,0] := $FF; zn[126,1] := $AF;
  zn[127,0] := $CF; zn[127,1] := $FF;
end;

procedure vystup;
var
  n, k : Byte;
  m    : Word;
begin
  repeat
    { Inline($FA); }               { zákaz přerušení }
    for n := 0 to 127 do
    begin
      Port[BA]     := zn[n, 0];    { vnější segmenty }
      Port[BA + 2] := 1;           { strobovací impuls pro zápis segmentů }
      Port[BA + 2] := 0;
      Port[BA]     := zn[n, 1];    { vnitřní segmenty }
      Port[BA + 2] := 2;           { strobovací impuls pro zápis segmentů }
      Port[BA + 2] := 0;
      for m := 0 to 65535 do
      begin
        for k := 0 to 100 do
        begin
        end;
      end;
    end;
    { Inline($FB); }               { povolení přerušení }
  until KeyPressed;
  Ch := ReadKey;
  Port[BA]     := 192;
  Port[BA + 2] := 1;
  Port[BA + 2] := 0;
  Port[BA]     := 148;
  Port[BA + 2] := 2;
  Port[BA + 2] := 0;
end;

begin
  ClrScr;
  data;
  writeln('Zacatek = stisk libovolne klavesy');
  Port[BA]     := 51;              { data vnějšího znaku (Z) }
  Port[BA + 2] := 0;               { vynulování řídicího registru }
  Port[BA + 2] := 1;               { strobovací impuls pro vnější segmenty }
  Port[BA + 2] := 0;
  Port[BA]     := 68;              { data vnitřního znaku (Z) }
  Port[BA + 2] := 2;               { strobovací impuls pro vnitřní segmenty }
  Port[BA + 2] := 0;
  repeat
  until KeyPressed;
  ClrScr;
  repeat
    writeln('Konec = Esc');
    vystup;
  until Ch = Chr(27);
end.
```

### 12.3 Generování průběhů na osciloskopu

```pascal
program Prepinane_prubehy;

uses
  CRT;

const
  BA = $378;

var
  Ch      : Char;
  Tabulka : array[0..255] of Byte;

procedure SinusTabulka;
var
  n : Byte;
begin
  for n := 0 to 255 do
    Tabulka[n] := Round(127.5 + 127.5 * Sin(n / 128 * Pi));
end;

procedure Vystup;
var
  n    : Byte;
  m, k : Word;
begin
  repeat
    Inline($FA);                   { zákaz přerušení }

    GotoXY(1, 13);
    writeln('Generuji 1. pilu       ');
    for m := 0 to 12000 do         { pila* — 256 vzorků, cca 5 s }
      for n := 255 downto 0 do
        Port[BA] := n;

    GotoXY(1, 13);
    writeln('Generuji obdelnik      ');
    for m := 0 to 15000 do         { obdélník — cca 3 s }
    begin
      Port[BA] := 0;
      for k := 0 to 2000 do ;
      Port[BA] := 255;
      for k := 0 to 2000 do ;
    end;

    GotoXY(1, 13);
    writeln('Generuji 2. pilu       ');
    for m := 0 to 30000 do         { pila** — 128 vzorků, cca 6 s }
      for n := 0 to 127 do
        Port[BA] := 2 * n;

    GotoXY(1, 13);
    writeln('Generuji sinusoidu     ');
    for m := 0 to 16000 do         { sinus — 256 vzorků, cca 4 s }
      for n := 0 to 255 do
        Port[BA] := Tabulka[n];

    GotoXY(1, 13);
    writeln('Generuji trojuhelnik   ');
    for m := 0 to 6000 do          { trojúhelník — 256 vzorků, cca 5 s }
    begin
      for n := 0 to 255 do
        Port[BA] := n;
      for n := 255 downto 0 do
        Port[BA] := n;
    end;

    GotoXY(1, 13);
    writeln('Generuji obdelnik s mezerou');
    for m := 0 to 20000 do
    begin
      Port[BA] := 0;
      for k := 0 to 2000 do ;
      Port[BA] := 128;
      for k := 0 to 1000 do ;
      Port[BA] := 255;
      for k := 0 to 2000 do ;
      Port[BA] := 127;
      for k := 0 to 1000 do ;
    end;

    GotoXY(1, 13);
    writeln('Generuji lichobeznik   ');
    for m := 0 to 12000 do         { lichoběžník — 85 vzorků, cca 6 s }
    begin
      for n := 0 to 85 do
        Port[BA] := 3 * n;
      for k := 0 to 2500 do ;
      for n := 85 downto 0 do
        Port[BA] := 3 * n;
      for k := 0 to 2500 do ;
    end;

    Inline($FB);                   { povolení přerušení }
  until KeyPressed;
  Ch := ReadKey;
end;

begin
  ClrScr;
  SinusTabulka;
  repeat
    GotoXY(1, 1);
    writeln('Generator elektronickych prubehu');
    writeln('Konec = Esc');
    Vystup;
  until Ch = Chr(27);
end.
```

### 12.4 Řízení krokových motorů

```pascal
program Dvojity_krokovy_motor;

uses
  CRT;

const
  BA = $378; { LPT1 }

var
  Ch     : Char;
  motora : array[0..7] of Byte;
  motorb : array[0..3] of Byte;

procedure kroky;
begin
  { osmitakt (motor A — dolní 4 bity) }
  motora[0] := 1;   { F1 }
  motora[1] := 3;   { F1, F2 }
  motora[2] := 2;   { F2 }
  motora[3] := 6;   { F2, F3 }
  motora[4] := 4;   { F3 }
  motora[5] := 12;  { F3, F4 }
  motora[6] := 8;   { F4 }
  motora[7] := 9;   { F4, F1 }

  { čtyřtakt (motor B — horní 4 bity) }
  motorb[0] := 3;   { F1, F2 }
  motorb[1] := 6;   { F2, F3 }
  motorb[2] := 12;  { F3, F4 }
  motorb[3] := 9;   { F4, F1 }
end;

procedure vystup;
var
  n, krok : Byte;
begin
  repeat
    for n := 0 to 7 do
    begin
      krok := 16 * motorb[3 - n div 2] + motora[n];
      Port[BA] := krok;            { 8bitový výstup pro oba motory současně }
      Delay(200);
    end;
  until KeyPressed;
  Ch := ReadKey;
end;

begin
  ClrScr;
  kroky;
  repeat
    writeln('Konec = Esc');
    vystup;
  until Ch = Chr(27);
end.
```

### 12.5 Zobrazení znaků na matici 8×10

```pascal
program MATICE_8x10bodu_po_radcich;

uses
  CRT;

const
  BA = $378; { LPT1 }

var
  i  : Byte;
  ch : Char;

procedure matice;
label
  1;
begin
1:
  repeat
    Port[BA] := $FF;
    for i := 0 to 9 do
    begin
      Port[BA + 2] := i;
      Delay(5);
    end;
  until KeyPressed;
  ch := ReadKey;
  if ch <> Chr(27) then
    goto 1;
end;

begin
  ClrScr;
  writeln('Rozsvecovani po radcich matice LED 8*10. Konec = Esc!');
  matice;
  writeln;
  writeln('Ukoncil jsem program.');
  Delay(100);
end.
```

---

## 13. Literatura

- **[1]** Horák, J.: *HW učebnice pro pokročilé*. Computer Press, 2001, s. 299–306.
- **[2]** Kainka, B.: *Využití rozhraní PC*. HEL Ostrava, 1997, s. 71–83.
- **[3]** Kainka, B. – Berndt, H. J.: *Využití rozhraní PC pod Windows*. HEL Ostrava, 2000, s. 73–85.
- **[4]** Vlach, J.: *Počítačová rozhraní (Přenos dat a řídicí systémy)*. BEN Praha, 1995, s. 34–38.
- **[5]** Haasz, V. – Sedláček, M.: *Elektrická měření – přístroje a metody*. Vydavatelství ČVUT, Praha 2003 *(uvedeno v kapitole 11.3)*.
