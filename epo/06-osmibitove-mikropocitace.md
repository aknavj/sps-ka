# 6. Osmibitové mikropočítače

> **Téma:** Struktura osmibitových mikropočítačů, výrobní technologie, vnitřní bloky 8bitového mikroprocesoru (ALU, registry, řadič, instrukční cyklus) a přehled klasických architektur (8080, Z80, 8051).

## 1. Základní pojmy

- **Mikroprocesor ($\mu\text{P}$, CPU)** – je programovatelný synchronně pracující sekvenční logický obvod realizovaný jako integrovaný obvod na jediném čipu. Je řídicím a výpočetním obvodem mikropočítače, který zpracovává vstupní data na základě uloženého programu.
- **Mikropočítač ($\mu\text{C}$)** – je počítač pracující s uloženým programem, který vznikne z mikroprocesoru přidáním dalších nezbytných obvodů. Představuje **minimální konfiguraci schopnou samostatně pracovat**.

Mezi přidané obvody (často dodávané jedním výrobcem jako ucelený mikropočítačový systém) patří především:
- **paměti** (ROM/EPROM/Flash pro program, RAM pro data),
- **vstupně-výstupní obvody (I/O)**,
- **generátor hodinových impulzů**,
- **řadič přerušení** (*interrupt controller*),
- **čítače / časovače** (*timer/counter*).

Pokud jsou všechny tyto obvody integrovány společně s jádrem procesoru v **jediném pouzdru**, hovoříme o **jednočipovém mikropočítači (mikrokontroléru, MCU)**. Jednočipové počítače (často právě osmibitové) najdeme v obrovském množství běžných přístrojů: tiskárny, kopírky, telefonní ústředny, rádia, televize, domácí spotřebiče, řídicí elektronika v automobilech či průmyslová čidla.

> Označení **8bitový** znamená, že šířka základního zpracovávaného datového slova (šířka ALU, akumulátoru a zpravidla i datové sběrnice) je **8 bitů (1 bajt)**, tedy hodnoty `0` až `255` (bez znaménka) nebo `-128` až `+127` (v doplňkovém kódu). Adresová sběrnice však bývá obvykle **16bitová**, což umožňuje adresovat až $2^{16} = 65\,536\text{ B} = 64\text{ KiB}$ paměti.

---

## 2. Struktura osmibitových počítačů

![Von Neumannova koncepce osmibitového počítače](obrazky/06-obr-01.jpg)

### Základní funkční bloky
1. **Vstup:** Skrze vstupy počítač komunikuje s okolím (logické obvody, tlačítka, čidla, další procesory). Například v jednočipovém procesoru **8051** probíhá komunikace paralelně přes **4 osmibitové vstupně-výstupní brány `P0` až `P3`** (lze nastavit i sériovou komunikaci).
   - *Poznámka k 8051:* Pro čtení ze vstupních pinů bran `P0`–`P3` musíme na příslušné bity nejprve zapsat **log. `1`** (tím se rozepne vnitřní výstupní tranzistor proti zemi a pin přejde do vstupního režimu).
2. **Operační paměť:** Jsou v ní uloženy programy a data. Podle architektury procesoru je paměť programu a dat buď společná (**Von Neumannova**), nebo oddělená (**Harvardská**).
3. **ALU (Aritmeticko-logická jednotka):** Provádí aritmetické operace ($+, -, \cdot, /$), logické operace (`AND`, `OR`, `NOT`, `XOR`), porovnávání a bitové posuvy.
4. **Řadič:** Řídicí jednotka, která koordinuje všechny operace procesoru – výběr instrukcí, dekódování, ukládání dat do registrů, čtení z paměti i komunikaci s periferiemi.
5. **Výstup:** Zprostředkovává předání výsledků do okolí (LED, displeje, akční členy, komunikační linky – u 8051 tytéž obousměrné brány `P0`–`P3`).

### Blokové schéma osmibitového mikropočítače se sběrnicemi

Jednotlivé bloky klasického 8bitového mikropočítače jsou propojeny **systémovou sběrnicí** tvořenou třemi částmi: **adresovou (A-BUS)**, **datovou (D-BUS)** a **řídicí (C-BUS)**:

```mermaid
flowchart TB
    CLK["Generátor hodin (CLK)"] --> CPU
    CPU["8bitové CPU\n(Řadič + ALU + Registry)"]

    subgraph BUS["Systémová sběrnice"]
        ABUS["A-BUS (16 bitů, jednosměrná – adresy)"]
        DBUS["D-BUS (8 bitů, obousměrná – data)"]
        CBUS["C-BUS (řídicí signály: RD, WR, INT, RESET...)"]
    end

    CPU -->|Adresy| ABUS
    CPU <-->|Data| DBUS
    CPU <-->|Řízení| CBUS

    ABUS --> ROM["Paměť programu\n(ROM / EPROM / Flash)"]
    ABUS --> RAM["Operační paměť\n(RAM)"]
    ABUS --> IO["Vstupně-výstupní obvody\n(PIO 8255, USART 8251)"]
    ABUS --> PER["Časovače / Řadič přerušení\n(PIT 8253, PIC 8259)"]

    DBUS <--> ROM
    DBUS <--> RAM
    DBUS <--> IO
    DBUS <--> PER

    CBUS --> ROM
    CBUS --> RAM
    CBUS <--> IO
    CBUS <--> PER
```

---

## 3. Výrobní technologie mikroprocesorů

- **Bipolární** – založené na bipolárních tranzistorech (většinou NPN), kompatibilní s technologiemi TTL a ECL (historicky rychlé bit-slice procesory, vyšší spotřeba).
- **Unipolární (MOS)** – technologie PMOS, NMOS, HMOS (např. původní Intel 8080, Z80, 8051) a dnes naprosto převažující **CMOS** (minimální spotřeba, vysoká hustota integrace – např. 80C51, AVR).

---

## 4. Vnitřní části osmibitového mikroprocesoru

### 1. Řadič (CU – Control Unit)
Koordinuje všechny funkce mikropočítače:
- řídí pořadí, v němž jsou vykonávány instrukce programu,
- dekóduje strojové instrukce,
- vysílá do všech částí procesoru i po řídicí sběrnici potřebné řídicí signály.

**Hlavní registry řadiče:**
- **Registr adresy (MAR)** – 16bitový registr držící právě vysílanou adresu paměti (adresový prostor $64\text{ KiB}$).
- **Registr instrukcí (IR)** – uchovává operační kód právě načtené instrukce pro **dekodér instrukcí**.
- **Čítač instrukcí (PC – *Program Counter*, příp. IP – *Instruction Pointer*)** – 16bitový registr obsahující adresu **následující instrukce** v paměti programu. Po resetu se vynuluje (nebo nastaví na resetovací vektor) a při běhu programu se automaticky inkrementuje (při skocích a voláních podprogramů se do něj zapíše nová cílová adresa).

#### Vykonávání instrukcí (instrukční cyklus)
Procesor zpracovává program v opakujícím se cyklu:
1. **Výběr instrukce (*Fetch*)** – z paměti na adrese určené registrem `PC` se načte operační kód do registru `IR` a `PC` se posune na další bajt.
2. **Dekódování instrukce (*Decode*)** – dekodér rozpozná typ operace a případně dočte další bajty operandů.
3. **Vykonání instrukce (*Execute*)** – řadič aktivuje příslušné signály pro ALU, registry, paměť nebo I/O porty a uloží výsledek (příp. nastaví příznaky).

Rozdíl u architektur paměti:
- **Harvardská architektura:** Paměť programu a paměť dat jsou oddělené. U procesorů s instrukcemi pevné šířky (např. AVR, PIC) se `PC` zvětšuje vždy o 1 instrukční slovo; u 8051 mají instrukce délku 1 až 3 bajty a `PC` se posouvá podle délky instrukce.
- **Von Neumannova architektura:** Program i data sdílejí jednu paměť a sběrnici; `PC` se mění podle délky právě načtené instrukce (1 až 3 bajty u 8080/Z80).

### 2. Aritmeticko-logická jednotka (ALU)
Vykonává základní operace nad 8bitovými operandy:
- **Aritmetické operace:** sčítání (`ADD`, `ADDC`), odčítání (`SUB`, `SUBB`), inkrementace/dekrementace (`INC`, `DEC`), u pokročilejších 8bitových MCU (např. 8051, AVR) také hardwarové násobení (`MUL`) a dělení (`DIV` u 8051).
- **Logické operace:** bitový součin (`AND`), součet (`OR`), negace (`NOT`/`CPL`), výlučný součet (`XOR`).
- **Komparace (porovnání):** $<, >, =, \le, \ge$ (zpravidla odečtením bez uložení výsledku, s nastavením příznaků).
- **Posuvy a rotace:** posuv/rotace vlevo a vpravo o 1 bit (přímo nebo přes příznak přenosu `C`), a operace **`SWAP`** – záměna horní a dolní čtveřice bitů (tetrád / nibblů) v akumulátoru.

### 3. Registry
1. **Speciální registry:**
   - **PC / IP** (*Program Counter / Instruction Pointer*) – čítač instrukcí (16 bitů).
   - **SP** (*Stack Pointer*) – ukazatel zásobníku (ukládání návratových adres podprogramů, přerušení a dočasných dat).
   - **F / PSW** (*Flags / Program Status Word*) – příznakový (stavový) registr, jehož jednotlivé bity indikují vlastnosti výsledku operace ALU:
     - **C (Carry)** – přenos z nejvyššího bitu (přetečení u čísel bez znaménka, 7. bit $\Rightarrow$ 8. bit),
     - **AC (Auxiliary Carry)** – pomocný přenos mezi dolní a horní tetrádou (3. bit $\Rightarrow$ 4. bit, využívá se pro BCD korekci),
     - **Z (Zero)** – výsledek operace je nulový,
     - **S (Sign)** – znaménko výsledku (kopie 7. bitu v doplňkovém kódu),
     - **OV / V (Overflow)** – aritmetické přetečení u čísel se znaménkem,
     - **P (Parity)** – parita počtu jedniček v akumulátoru (sudá nebo lichá).
2. **Univerzální (pracovní) registry:**
   - **Akumulátor (`A`, střadač)** – hlavní 8bitový registr pro aritmetické a logické operace.
   - **Pomocné pracovní registry:**
     - u rodiny **Intel 8080/8085 a Z80**: registry `B`, `C`, `D`, `E`, `H`, `L` (lze je spojovat do 16bitových párů `BC`, `DE`, `HL`),
     - u rodiny **Intel 8051**: 4 banky po osmi registrech `R0` až `R7` (a registr `B` pro `MUL`/`DIV`),
     - u rodiny **Atmel AVR**: 32 univerzálních pracovních registrů `R0` až `R31`.

---

## 5. Přehled klasických osmibitových architektur

| Architektura / typ | Typ obvodu | Architektura paměti | Typický takt | Klíčové vlastnosti a využití |
| :--- | :--- | :--- | :---: | :--- |
| **Intel 8080 / 8085** | Mikroprocesor (CPU) | Von Neumann (64 KiB) | 2–5 MHz | Základní 8bitová řada Intel; 8085 má jediné napájení $+5\text{ V}$, integrovaný oscilátor, multiplexovanou sběrnici `AD0`–`AD7` a sériové I/O. |
| **Zilog Z80** | Mikroprocesor (CPU) | Von Neumann (64 KiB) | 2,5–20 MHz | Zpětně kompatibilní s 8080, rozšířená instrukční sada, druhá sada registrů, indexové registry `IX`/`IY`, vestavěné obnovování DRAM. Domácí počítače (ZX Spectrum, Didaktik). |
| **MOS 6502** | Mikroprocesor (CPU) | Von Neumann (64 KiB) | 1–4 MHz | Jednoduchý, rychlý a levný procesor s malým počtem registrů (`A`, `X`, `Y`) a rychlou nultou stránkou paměti. Apple II, Commodore 64, Atari, NES. |
| **Intel 8051 (MCS-51)** | Jednočipový MCU | Harvardská (64 KiB prog. + 64 KiB ext. RAM + 128/256 B int. RAM) | 12–33 MHz | Klasický průmyslový a školní mikrokontrolér (např. Atmel AT89C51/AT89S52): 4× 8b porty `P0`–`P3`, 2–3 časovače, UART, bitová adresace, `MUL`/`DIV`. |
| **Atmel AVR (ATmega)** | Jednočipový MCU (RISC) | Harvardská (Flash + SRAM + EEPROM) | až 16–20 MHz | Moderní 8bitová RISC architektura (většina instrukcí za 1 hodinový takt), 32 registrů `R0`–`R31`, bohaté periferie (ADC, PWM, SPI, I²C, UART). Platforma Arduino (ATmega328P). |
