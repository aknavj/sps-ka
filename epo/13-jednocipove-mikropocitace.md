# 13. Jednočipové mikropočítače

> **Téma:** Jednočipové mikropočítače – Intel 8051, Atmel (AT89C51, AVR), PIC apod.

**Jednočipový mikropočítač** (také anglicky *Microcontroller*, **mikrokontrolér**, zkratka **MCU** nebo **$\mu$C**) je monolitický integrovaný obvod obsahující **kompletní mikropočítač na jediném křemíkovém čipu**. Jednočipové počítače se vyznačují velkou spolehlivostí, nízkou cenou, malou spotřebou a kompaktností, proto jsou určeny především pro jednoúčelové aplikace, jako je řízení, regulace, měření a sběr dat. Často tvoří základ tzv. **vestavěných systémů (*embedded systems*)**.

---

## 1. Architektura jednočipových mikropočítačů

Jednočipový počítač je integrovaný obvod, který v sobě zahrnuje **jádro mikroprocesoru (CPU)** společně s **nevolatilní pamětí programu** (ROM, EPROM, EEPROM, FLASH), **operační pamětí dat (RAM)** a **periferními obvody** (digitální vstupy/výstupy I/O, sériové komunikační linky UART/SPI/I²C, PWM generátory, A/D a D/A převodníky, čítače, časovače, komparátory, *watchdog* časovač apod.), takže může obsáhnout celou řídicí aplikaci, aniž by potřeboval složité externí podpůrné obvody.

Existují dvě základní koncepce paměťové architektury mikroprocesorů – **Von Neumannova** a **Harvardská** – každá má své výhody i nevýhody:

### Von Neumannova architektura
Pro Von Neumannovu architekturu je typická **společná paměť pro data i program** připojená jednou společnou sběrnicí.
- **Výhody:** Není třeba rozlišovat instrukce pro přístup k paměti dat a paměti programu, což zjednodušuje vlastní čip i návrh instrukční sady. Stačí jedna datová sběrnice, po které se přenášejí oba typy informací – to je výhodné při použití externích pamětí, protože se redukuje počet nutných vývodů pouzdra.
- **Nevýhody:** Přenos instrukcí i dat po jedné sběrnici je pomalejší než při oddělených sběrnicích (*Von Neumannovo úzké hrdlo* – v jednom okamžiku nelze číst zároveň instrukci a operand z paměti).

### Harvardská architektura
Pro Harvardskou architekturu je typické **fyzické oddělení paměti programu a paměti dat** se samostatnými adresovými i datovými sběrnicemi.
- **Výhody:**
  - **Vyšší rychlost vykonávání instrukcí**, protože instrukci i potřebná data lze číst souběžně v jeden okamžik (snadné zřetězené zpracování – *pipelining*).
  - **Možnost různé bitové šířky programové a datové sběrnice:** této možnosti se u mikrokontrolérů široce využívá, takže existují 8bitové mikrokontroléry (8bitová datová sběrnice) s programovou sběrnicí širokou **12, 14 i 16 bitů** (např. Microchip PIC nebo Atmel AVR), díky čemuž se celá instrukce včetně přímého operandu vejde do jediného programového slova.
  - Program v nevolatilní paměti (ROM/Flash) je oddělen od dat v RAM, takže jej nemůže přepsat chyba programu.
- **Nevýhody:** Vyšší technologická náročnost uvnitř čipu (nutnost dvou nezávislých sběrnic) a složitější čtení konstant uložených v paměti programu (vyžaduje speciální instrukce, např. `MOVC` u 8051 nebo `LPM` u AVR).

> [!NOTE]
> Při dnešním vysokém stupni integrace se v mikrokontrolérech nejčastěji uplatňuje **Harvardská architektura** (případně **modifikovaná Harvardská architektura**). U moderních 32bitových čipů se adresový prostor uživateli navenek často jeví jako jednotný lineární (Von Neumannovský), zatímco fyzicky jsou paměti k jádru připojeny pomocí několika nezávislých sběrnic (zvlášť pro Flash/ROM, zvlášť pro interní RAM a zásobník, zvlášť pro paměťově mapované periferie a případně pro externí RAM).

---

## 2. Instrukční soubory mikrokontrolérů

Další důležité rozdělení jednočipových počítačů je podle použitého instrukčního souboru – běžně se používají **CISC**, **RISC** a specializované **DSP** (digitální signálové procesory / řadiče):

### CISC (*Complex Instruction Set Computer*)
Procesor se „složitým instrukčním souborem“ (např. rodina **Intel 8051** nebo **Motorola 68HC11**).
- Podporuje mnoho formátů, délek a druhů instrukcí (včetně komplexních operací přímo nad pamětí a bitových operací).
- **Výhody:** Úspora místa v paměti programu (**vyšší hustota kódu**), pohodlnější programování v jazyce symbolických adres (JSA).
- **Nevýhody:** Komplikovanější dekodér instrukcí uvnitř čipu a pomalejší zpracování (instrukce trvají rozdílný, často vyšší počet hodinových taktů).

### RISC (*Reduced Instruction Set Computer*)
Procesor s „redukovaným instrukčním souborem“ (např. **Atmel AVR**, **Microchip PIC**, **ARM Cortex-M**).
- Základní myšlenkou je omezení počtu instrukcí a zjednodušení jejich kódování (pevná délka instrukce, architektura *Load/Store*), což výrazně zjednodušuje instrukční dekodér a uvolňuje plochu čipu pro registry a periferie.
- **Výhody:** **Vysoká rychlost** (většina instrukcí se vykoná v jediném taktu hodin) a vysoká efektivita – na stejné ploše křemíku může být místo 16bitového CISC procesoru plnohodnotný 32bitový procesor RISC.
- **Nevýhody:** Nižší hustota kódu – pro zakódování složitější operace je někdy potřeba více jednoduchých instrukcí za sebou.

---

## 3. Rodina Intel 8051 a Atmel AT89C51 (MCS-51)

Klasická rodina **Intel 8051** (představena v roce 1980) a její modernější verze s interní Flash pamětí **Atmel AT89C51 / AT89S51 / AT89C52** představují nejznámější a ve výuce nejrozšířenější 8bitové jednočipové mikropočítače.

### Souhrnná charakteristika AT89C51
- **8bitové jádro CISC** s **Harvardskou architekturou** (oddělená paměť programu a dat).
- **4 KiB interní paměti programu Flash** (elektricky mazatelné a programovatelné; u AT89C52 je 8 KiB) + možnost připojení externí paměti programu až do **$64\text{ KiB}$**.
- **128 B interní paměti RAM** (u 8052/AT89C52 256 B) + možnost externí datové RAM až do **$64\text{ KiB}$**.
- **32 obousměrných I/O vývodů** organizovaných do **4 osmibitových bran (`P0`, `P1`, `P2`, `P3`)**.
- **2× 16bitový čítač/časovač** (`T0`, `T1`; u 8052 navíc `T2`).
- **Plně duplexní sériový port (UART)**.
- **5 zdrojů přerušení** se 2 úrovněmi priority.
- Interní oscilátor a hodinový obvod (pouzdro nejčastěji **DIP-40**, napájení $5\text{ V}$).

### Blokové schéma mikropočítače Intel 8051 / AT89C51

```mermaid
flowchart TB
    OSC["Oscilátor a časování<br/>(XTAL1, XTAL2, RST)"] --> CPU
    INT["Řadič přerušení<br/>(5 zdrojů: INT0, INT1,<br/>T0, T1, UART)"] <--> CPU

    CPU["8bitové jádro CPU<br/>(ALU, A, B, PSW, SP, PC, DPTR)"] <--> BUS["Vnitřní 8bitová sběrnice"]

    BUS <--> FLASH["Paměť programu<br/>4 KiB Flash / ROM<br/>(externě až 64 KiB)"]
    BUS <--> RAM["Interní RAM 128 B<br/>(4 banky R0–R7, bit. oblast)<br/>+ SFR registry"]
    BUS <--> TIM["2× 16b čítač/časovač<br/>(T0, T1)"]
    BUS <--> UART["Sériový port UART<br/>(TXD, RXD)"]
    BUS <--> PORTS["4× 8b paralelní brány<br/>P0, P1, P2, P3"]
```

---

### Paměťový prostor a klíčové registry (8051 / AT89C51)

#### 1. Paměť programu (*Code Memory*)
- Adresována 16bitovým čítačem instrukcí `PC` (rozsah `0000h`–`FFFFh`, tj. $64\text{ KiB}$).
- Pin **$\overline{\text{EA}}$** (*External Access*) určuje, odkud se program čte: při $\overline{\text{EA}} = 1$ ($+5\text{ V}$) čte procesor adresy `0000h`–`0FFFh` z interní 4 KiB Flash a nad `0FFFh` automaticky z externí paměti; při $\overline{\text{EA}} = 0$ (GND) čte celý program pouze z externí paměti přes řídicí signál **$\overline{\text{PSEN}}$** (*Program Store Enable*).

#### 2. Paměť dat (*Data Memory*) – interní RAM a SFR
Interní datový prostor má velikost $256\text{ B}$ a dělí se na **dolních 128 B interní RAM (`00h`–`7Fh`)** a **horních 128 B registrů speciálních funkcí SFR (`80h`–`FFh`)**:

| Adresový rozsah | Oblast paměti | Popis a funkce |
| :---: | :--- | :--- |
| **`00h`–`1Fh`** | **4 banky registrů `R0`–`R7`** | 4 sady po 8 pracovních registrech (`Banka 0` až `Banka 3`). Aktivní banku určují bity `RS1`, `RS0` v registru `PSW` – umožňuje bleskové přepnutí kontextu při přerušení bez ukládání registrů na zásobník. |
| **`20h`–`2Fh`** | **Bitově adresovatelná RAM** | 16 bajtů = **128 jednotlivě adresovatelných bitů** (bitové adresy `00h`–`7Fh`), ideální pro logické příznaky a booleovský procesor 8051 (`SETB`, `CLR`, `JB`). |
| **`30h`–`7Fh`** | **Obecná uživatelská RAM** | 80 bajtů pro proměnné a **zásobník (*Stack*)**, který roste směrem k vyšším adresám (`PUSH` nejprve inkrementuje `SP`, pak zapisuje). |
| **`80h`–`FFh`** | **SFR (*Special Function Registers*)** | Registry pro ovládání CPU a všech interních periferií (brány `P0`–`P3`, `ACC`, `B`, `PSW`, `SP`, `DPL`/`DPH`, čítače, UART, přerušení). |

*(Externí datová RAM až $64\text{ KiB}$ je přístupná nepřímo instrukcemi `MOVX` pomocí ukazatele `DPTR` a řídicích signálů $\overline{\text{RD}}$ a $\overline{\text{WR}}$.)*

#### 3. Nejdůležitější registry CPU
- **`A` (`ACC`) – Akumulátor (střadač):** hlavní 8bitový registr pro většinu aritmetických, logických a přesunových operací.
- **`B`:** pomocný 8bitový registr používaný při násobení (`MUL AB`) a dělení (`DIV AB`).
- **`PSW` (*Program Status Word*):** 8bitový příznakový registr:
  - `CY` (Carry – přenos), `AC` (Auxiliary Carry – pomocný přenos pro BCD úpravu `DA A`), `F0` (uživatelský příznak), `RS1`, `RS0` (výběr banky registrů `R0`–`R7`), `OV` (Overflow – přetečení se znaménkem), `P` (parita počtu jedniček v `A`).
- **`DPTR` (*Data Pointer*):** jediný uživatelsky přístupný **16bitový datový ukazatel** (složený z `DPH` a `DPL`) pro nepřímý přístup k externí paměti dat (`MOVX`) a k tabulkám v paměti programu (`MOVC`).
- **`SP` (*Stack Pointer*):** 8bitový ukazatel vrcholu zásobníku v interní RAM (po resetu obsahuje hodnotu **`07h`**, takže první instrukce `PUSH` zapíše na adresu `08h`).
- **`PC` (*Program Counter*):** 16bitový čítač instrukcí (není mapován v SFR; po resetu má hodnotu **`0000h`**).

---

### Paralelní vstupně-výstupní brány (`P0`–`P3`)
Každá brána je 8bitová a zároveň **bitově adresovatelná** (např. `P1.0` až `P1.7`). Vstupy/výstupy mají vnitřní záchytný registr (*latch*):

- **Brána `P0` (`80h`):** výstupy s **otevřeným kolektorem (drainem)** – při použití jako běžná výstupní I/O brána vyžaduje externí **pull-up rezistory** (typicky $10\text{ k}\Omega$ na $+5\text{ V}$). Při připojení externí paměti slouží jako **multiplexovaná sběrnice dolního bajtu adresy a dat `AD0`–`AD7`** (adresu odděluje externí záchytný registr `74HC373` řízený signálem **`ALE`**).
- **Brána `P1` (`90h`):** čistě univerzální I/O brána s vnitřními pull-up rezistory (nevyužívá se pro externí sběrnici).
- **Brána `P2` (`A0h`):** I/O brána s vnitřními pull-up rezistory; při použití externí paměti dodává **horní bajt adresy `A8`–`A15`**.
- **Brána `P3` (`B0h`):** I/O brána s vnitřními pull-up rezistory, jejíž jednotlivé piny mají důležité **alternativní funkce**:
  - `P3.0` = `RXD` (příjem UART), `P3.1` = `TXD` (vysílání UART),
  - `P3.2` = $\overline{\text{INT0}}$ (externí přerušení 0), `P3.3` = $\overline{\text{INT1}}$ (externí přerušení 1),
  - `P3.4` = `T0` (vstup čítače 0), `P3.5` = `T1` (vstup čítače 1),
  - `P3.6` = $\overline{\text{WR}}$ (zápis do externí RAM), `P3.7` = $\overline{\text{RD}}$ (čtení z externí RAM).

> [!TIP]
> **Čtení ze vstupu u 8051:** Před použitím pinu brány `P1`–`P3` jako **vstupu** je nutné do příslušného bitu registru brány zapsat logickou **`1`** (po resetu jsou všechny brány nastaveny na `FFh`), čímž se rozepne spodní výstupní tranzistor a externí signál může pin bezpečně stáhnout na `0` nebo nechat v `1`.

---

### Čítače/časovače (`T0`, `T1`), UART a přerušení

- **Čítače a časovače `T0` a `T1`:** Dva 16bitové registry (`TH0`/`TL0` a `TH1`/`TL1`). V režimu **časovače (*Timer*)** čítají interní strojové cykly ($f_{\text{osc}} / 12$), v režimu **čítače (*Counter*)** čítají sestupné hrany externích impulzů na pinech `T0`/`T1`. Řídí se registry **`TMOD`** (výběr režimu: 0 = 13b, 1 = 16b, 2 = 8b s automatickým plněním *auto-reload*, 3 = rozdělený `T0`) a **`TCON`** (spuštění `TR0`/`TR1`, příznaky přetečení **`TF0`/`TF1`**).
- **Sériový port UART:** Plně duplexní asynchronní rozhraní (piny `RXD`, `TXD`), vyrovnávací registr `SBUF` a řídicí registr `SCON`. Přenosová rychlost (*baudrate*, např. $9\,600\text{ Bd}$) se nejčastěji generuje přetečením časovače `T1` v režimu 2 (*auto-reload*).
- **Přerušovací systém (5 zdrojů):** Každý zdroj má pevnou vektorovou adresu v paměti programu; povoluje se v registru **`IE`** (globální povolení bitem **`EA`**) a prioritu (nízká / vysoká) určuje registr **`IP`**:

| Zdroj přerušení | Příznak | Vektorová adresa | Výchozí pořadí priority |
| :--- | :---: | :---: | :---: |
| Externí přerušení 0 ($\overline{\text{INT0}}$) | `IE0` | `0003h` | 1 (nejvyšší) |
| Přetečení časovače/čítače 0 (`T0`) | `TF0` | `000Bh` | 2 |
| Externí přerušení 1 ($\overline{\text{INT1}}$) | `IE1` | `0013h` | 3 |
| Přetečení časovače/čítače 1 (`T1`) | `TF1` | `001Bh` | 4 |
| Sériový port UART (příjem / vyslání) | `RI` / `TI` | `0023h` | 5 (nejnižší) |

---

### Taktování, strojový cyklus a obvod resetu

- **Taktování a strojový cyklus:** Mezi vývody `XTAL1` a `XTAL2` se připojuje krystal (s dvojicí kondenzátorů typicky $22$–$33\text{ pF}$ proti GND). Klasické jádro 8051 dělí kmitočet oscilátoru dvanácti:
  $$
  1\text{ strojový cyklus} = 12\text{ taktů oscilátoru} \implies T_{\text{cyklu}} = \frac{12}{f_{\text{osc}}}
  $$
  - Při krystalu **$12\text{ MHz}$** trvá 1 strojový cyklus přesně **$1\,\mu\text{s}$** (velmi snadné časování smyček).
  - Při krystalu **$11{,}0592\text{ MHz}$** lze přesně (bez chyby) nastavit standardní přenosové rychlosti UARTu ($9\,600$, $19\,200\text{ Bd}$).
  - Většina instrukcí 8051 trvá 1 nebo 2 strojové cykly (pouze `MUL` a `DIV` trvají 4 strojové cykly).
- **Obvod resetu:** Reset je u 8051 aktivní v **logické `1`** na vývodu **`RST`** po dobu nejméně **2 strojových cyklů** (24 taktů). Běžně se realizuje jednoduchým RC článkem: kondenzátor ($10\,\mu\text{F}$) zapojený mezi $+5\text{ V}$ a pin `RST` (s paralelním tlačítkem pro ruční reset) a rezistor ($8{,}2$–$10\text{ k}\Omega$) z pinu `RST` na zem (`GND`). Po zapnutí napájení drží nenabitý kondenzátor na `RST` krátce $+5\text{ V}$ (reset) a po nabití napětí klesne na $0\text{ V}$ (běh programu).
- **Počáteční stav po resetu:** `PC = 0000h`, `SP = 07h`, brány `P0`–`P3 = FFh`, všechny ostatní SFR (`ACC`, `B`, `PSW`, `DPTR`, `IE`, `TCON`, …) = `00h`; obsah interní uživatelské RAM zůstává nedefinovaný / zachovaný z předchozího chodu.

---

## 4. Další významné rodiny mikrokontrolérů

### A. Atmel AVR (ATtiny, ATmega, ATxmega)
Moderní 8bitové mikrokontroléry vyvinuté firmou Atmel (dnes součást Microchip), extrémně populární v amatérské, školní (platforma **Arduino** – např. **ATmega328P**, **ATmega16/32**) i průmyslové elektronice:
- **Architektura:** **RISC**, **Harvardská** (16bitová paměť programu Flash, 8bitová paměť dat SRAM + integrovaná nevolatilní paměť **EEPROM**).
- **Výkon:** Téměř všechny instrukce se vykonají v **1 hodinovém taktu** (při stejném taktu je AVR zhruba $10\times$ rychlejší než klasická 8051!).
- **Registry:** **32 univerzálních 8bitových pracovních registrů (`R0`–`R31`)** přímo napojených na ALU (odstraňuje úzké hrdlo jediného akumulátoru), z nichž poslední tři dvojice tvoří 16bitové ukazatele `X`, `Y`, `Z`.
- **Integrované periferie:** vícekanálový 10bitový **A/D převodník**, hardwarové **PWM** kanály, sběrnice **SPI**, **TWI (I²C)**, **USART**, analogový komparátor, interní RC oscilátor (není nutný externí krystal), hlídací časovač (*Watchdog*) a režimy nízké spotřeby (*Sleep*).
- **ISP programování (*In-System Programming*):** Mikrokontrolér se programuje přímo zapájený v cílové desce přes jednoduché 6pinové rozhraní SPI bez nutnosti jej vyjímat z patice a vkládat do externího programátoru.

### B. Microchip PIC (PIC12, PIC16, PIC18, 16b PIC24 / dsPIC)
Jedna z nejrozšířenějších rodin mikrokontrolérů v průmyslu a spotřební elektronice:
- **Architektura:** **RISC**, **Harvardská** s různou šířkou instrukčního slova podle řady (**12 bitů** u základních PIC10/12, **14 bitů** u střední řady PIC16, **16 bitů** u pokročilých PIC18).
- **Vlastnosti:** Používá jediný pracovní registr `W` (*Working register*) a stránkovanou paměť RAM (*file registers*). 1 instrukční cyklus trvá **4 takty oscilátoru**.
- **Programování:** Rozhraní **ICSP** (*In-Circuit Serial Programming*). Řada **dsPIC** kombinuje 16bitový mikrokontrolér s jednotkou DSP pro řízení motorů a zpracování signálů.

### C. 32bitové mikrokontroléry (ARM Cortex-M, STM32, ESP32)
Pro náročnější moderní vestavěné aplikace (grafické displeje, síťová komunikace Ethernet/Wi-Fi/Bluetooth, zpracování zvuku, řízení 3f motorů) se prosadily 32bitové RISC mikrokontroléry založené především na jádrech **ARM Cortex-M** (např. **STM32**, NXP LPC) s vysokým výkonem (desítky až stovky MHz), bohatou pamětí a nízkou cenou.

---

## 5. Srovnání rodin mikrokontrolérů

| Vlastnost | Intel 8051 / AT89C51 | Atmel AVR (ATmega) | Microchip PIC (PIC16/18) | ARM Cortex-M (např. STM32) |
| :--- | :--- | :--- | :--- | :--- |
| **Bitová šířka** | 8 bitů | 8 bitů | 8 bitů (PIC24: 16 bitů) | 32 bitů |
| **Instrukční soubor** | CISC | RISC | RISC | RISC (Thumb / Thumb-2) |
| **Architektura paměti** | Harvardská | Harvardská | Harvardská (12/14/16b program) | Modifikovaná Harvardská |
| **Taktů na instrukci** | 12 (24/48) taktů | **1 takt** (většina instrukcí) | 4 takty | 1 takt (pipeline) |
| **Pracovní registry** | 1 akumulátor `A` + 4×8 reg. `R0`–`R7` v RAM | **32 registrů `R0`–`R31`** | 1 pracovní registr `W` + banky RAM | 16 32bitových registrů (`R0`–`R15`) |
| **Programování v desce** | Paralelní (AT89C51) / ISP (AT89S51) | **ISP (SPI)** / JTAG | **ICSP** | **SWD** / JTAG |
| **Typické periferie** | 4× I/O, 2× Timer, UART | I/O, Timery, PWM, 10b ADC, UART, SPI, I²C, EEPROM | I/O, Timery, PWM, ADC, UART, SPI, I²C, EEPROM | DMA, 12b ADC/DAC, USB, CAN, Ethernet, pokročilé PWM |

---

## 6. Typické aplikace v řídicích a vestavěných systémech

Jednočipové mikropočítače dnes řídí drtivou většinu moderních technických zařízení:
- **Domácí spotřebiče a spotřební elektronika:** automatické pračky, myčky, mikrovlnné trouby, termostaty, dálkové ovladače, televizory, nabíječky akumulátorů.
- **Automobilová elektronika:** moderní automobil obsahuje desítky mikrokontrolérů – řídicí jednotka motoru (ECU), ABS/ESP, airbagy, klimatizace, palubní přístroje, ovládání oken a centrální zamykání (propojené sběrnicemi CAN a LIN).
- **Průmyslová automatizace a měřicí technika:** regulátory teploty a tlaku, řízení krokových a asynchronních motorů (frekvenční měniče), čidla, digitální multimetry, datalogery, přístupové systémy (kódové zámky, RFID čtečky).
- **Výpočetní technika a periferie:** řadiče v klávesnicích, myších, tiskárnách, pevných discích, síťových routerech a záložních zdrojích UPS.
- **Laboratorní a praktické úlohy:** řízení krokových, 1f a 3f asynchronních motorů, generování signálů přes D/A převodník, dynamické buzení 7segmentových, 16segmentových (světelné noviny) a maticových LED displejů, elektronický zámek na kód.
