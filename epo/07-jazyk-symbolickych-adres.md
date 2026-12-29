# 7. Jazyk symbolických adres (JSA)

> **Téma:** Struktura a formát programu v jazyku symbolických adres (JSA / Assembly), způsoby adresování, instrukční soubor a speciální registry (SFR) rodiny Intel 8051, příklad programu a výhody/nevýhody JSA.

**Jazyk symbolických adres (JSA)** je nízkoúrovňový programovací jazyk (jazyk 2. generace), který představuje symbolickou (člověku čitelnou) reprezentaci jednotlivých strojových instrukcí, registrů a konstant konkrétního procesoru.

JSA je přímo závislý na architektuře a strojovém kódu daného procesoru – každá rodina procesorů (např. Intel 8051, Atmel AVR, x86, ARM) má svůj vlastní JSA, protože se liší instrukční sadou, registry i způsobem adresování paměti.

> **Terminologická poznámka:** Jazyk symbolických adres lidé v praxi často označují jako *„Assembler“*. Přesněji je však **assembler** samotný **překladač**, tedy program, který zdrojový kód v JSA překládá (sestavuje) do binárního strojového kódu.

---

## 1. Struktura a formát programu v JSA

### Složky programu v JSA
1. **Překladové direktivy (pseudoinstrukce):** Nepřekládají se přímo do strojových instrukcí, ale řídí činnost překladače (např. umístění kódu na konkrétní adresu, definice symbolických konstant, konec zdroje) – např. `ORG`, `EQU`, `END`, `BIT`, `DATA`.
2. **Instrukce:** Symbolické mnemotechnické zkratky strojových instrukcí, které assembler nahradí odpovídajícím binárním operačním kódem – např. `MOV`, `ADD`, `INC`, `DJNZ`, `SJMP`.
3. **Definice obsahu paměti:** Slouží k inicializaci konstantních tabulek v paměti programu nebo vyhrazení místa v datové paměti – např. `DB` (*Define Byte*), `DW` (*Define Word*), `DS` (*Define Storage*).
4. **Návěští (Labels):** Symbolická pojmenování adres v paměti. Návěští před instrukcí slouží jako cíl skoků a volání podprogramů (`START:`, `SMYCKA:`), návěští před definicí dat slouží pro odkaz na tabulku či proměnnou (`TABULKA:`).

### Formát řádku zdrojového kódu
Program v JSA se zapisuje po řádcích (na jednom řádku nejvýše jedna instrukce). Každý řádek může mít až **4 pole**:

| 1. Návěští | 2. Instrukce (direktiva) | 3. Operandy | 4. Komentář |
| :--- | :--- | :--- | :--- |
| `START:` | `MOV` | `A, P0` | `; načti stav brány P0 do střadače A` |

- **1 – Návěští / symbolické jméno** (volitelné, obvykle zakončené dvojtečkou `:`).
- **2 – Mnemotechnický kód instrukce nebo direktiva** (určuje operaci).
- **3 – Operandy** (0 až 3 parametry oddělené čárkou – u 8051 zpravidla ve tvaru `cíl, zdroj`).
- **4 – Komentář** (volitelný, začíná středníkem `;` a překladač jej ignoruje).

---

## 2. Způsoby adresování (na příkladu rodiny 8051)

Způsob adresování určuje, jakým způsobem instrukce získává své operandy:

| Způsob adresování | Příklad (8051) | Význam |
| :--- | :--- | :--- |
| **Bezprostřední (přímá konstanta)** | `MOV A, #25h` | Do `A` se zapíše přímo číselná konstanta `25h` (označena znakem `#`). |
| **Registrové** | `MOV A, R1` | Operand je v pracovním registru `R0`–`R7` aktivní banky. |
| **Přímé** | `MOV A, 30h` / `MOV A, P0` | Operand je na konkrétní adrese vnitřní RAM (`00h`–`7Fh`) nebo SFR (`80h`–`FFh`). |
| **Nepřímé registrové** | `MOV A, @R0` | Adresa operandu v RAM je uložena v registru `R0` nebo `R1` (označeno `@`). |
| **Indexové (kódová paměť)** | `MOVC A, @A+DPTR` | Čtení z tabulky v paměti programu na adrese `DPTR + A`. |
| **Bitové** | `SETB P1.0` / `JB P3.7, NAVESTI` | Operace s jediným adresovatelným bitem v RAM (`20h`–`2Fh`) nebo SFR. |

---

## 3. Důležité instrukce procesoru Intel 8051 / Atmel AT89C51

*(Uvedené časy platí pro klasický 8051 s krystalem $12\text{ MHz}$, kdy 1 strojový cyklus = 12 hodinových taktů = $1\,\mu\text{s}$.)*

| Instrukce | Příklad zápisu | Doba (12 MHz) | Popis činnosti |
| :--- | :--- | :---: | :--- |
| **`MOV`** | `MOV A, P3` | $1\,\mu\text{s}$ | Základní přesun dat mezi registry, pamětí RAM a I/O branami. |
| **`JB`** | `JB P3.7, NAVESTI` | $2\,\mu\text{s}$ | Podmíněný skok, pokud je testovaný bit roven **log. `1`**. |
| **`JNB`** | `JNB P3.7, NAVESTI` | $2\,\mu\text{s}$ | Podmíněný skok, pokud je testovaný bit roven **log. `0`**. |
| **`JC` / `JNC`** | `JC NAVESTI` | $2\,\mu\text{s}$ | Podmíněný skok podle příznaku přenosu **C** (`JC` při `C = 1`, `JNC` při `C = 0`). |
| **`CJNE`** | `CJNE A, #80h, NAVESTI` | $2\,\mu\text{s}$ | Porovná dva operandy a při nerovnosti skočí na `NAVESTI` (navíc nastaví `C`, pokud je 1. operand menší). |
| **`DJNZ`** | `DJNZ R0, NAVESTI` | $2\,\mu\text{s}$ | Dekrementuje registr (`Rn` nebo přímou adresu RAM) o 1; není-li výsledek `0`, skočí na `NAVESTI`. Základ časových smyček. |
| **`RL` / `RR`** | `RL A` / `RR A` | $1\,\mu\text{s}$ | Bitová rotace obsahu akumulátoru `A` o 1 bit vlevo (`RL`) nebo vpravo (`RR`); varianty `RLC`/`RRC` rotují přes příznak `C`. |
| **`ADD` / `ADDC`** | `ADD A, #20` | $1\,\mu\text{s}$ | Přičte operand ke střadači `A` (u `ADDC` přičte i příznak přenosu `C`), výsledek se uloží do `A`. |
| **`SUBB`** | `SUBB A, R1` | $1\,\mu\text{s}$ | Odečte operand a výpůjčku `C` od střadače `A`, výsledek uloží do `A`. |
| **`MUL`** | `MUL AB` | $4\,\mu\text{s}$ | Bezznaménkové násobení 8bitových registrů `A` a `B`. Výsledný 16bitový součin uloží: dolní bajt do `A`, horní bajt do `B`. |
| **`DIV`** | `DIV AB` | $4\,\mu\text{s}$ | Celočíselné dělení `A` registrem `B`. Celočíselný podíl uloží do `A`, zbytek po dělení do `B`. |
| **`SJMP` / `LJMP`** | `SJMP START` | $2\,\mu\text{s}$ | Nepodmíněný skok (krátký relativní $\pm 128\text{ B}$, dlouhý v celém rozsahu $64\text{ KiB}$). |
| **`ACALL` / `LCALL`** | `LCALL CEKEJ` | $2\,\mu\text{s}$ | Volání podprogramu (uloží návratovou adresu `PC` na zásobník). |
| **`RET` / `RETI`** | `RET` | $2\,\mu\text{s}$ | Návrat z podprogramu (`RET`), resp. návrat z obsluhy přerušení (`RETI`). |

---

## 4. Speciální registry (SFR) procesoru 8051

- **`A` (8 bitů – Accumulator / střadač):** Nejdůležitější pracovní registr, do něhož se ukládají výsledky aritmetických a logických operací a kterým prochází většina přesunů dat.
  - Příklad: `ADD A, R1` – sečte obsah `A` a `R1` a výsledek uloží do `A`.
- **`B` (8 bitů):** Pomocný registr používaný zejména instrukcemi násobení (`MUL AB`) a dělení (`DIV AB`); jinak jej lze použít jako běžný registr.
- **`C` (1 bit – Carry v registru `PSW.7`):** Příznak přenosu; nastaví se na `1`, pokud při sčítání dojde k překročení hodnoty `255` (přenos z 7. bitu) nebo při výpůjčce při odčítání. Slouží také jako 1bitový akumulátor pro bitové operace (`MOV C, P1.0`).
  - Příklad: při `MOV A, #200` a následném `ADDC A, #200` (za předpokladu `C=0`) je výsledek `400 > 255`, takže v `A` zůstane `144` (`90h`) a nastaví se **`C = 1`**.
- **`DPTR` (16 bitů – Data Pointer, dvojice `DPH` + `DPL`):** 16bitový ukazatel pro nepřímý přístup do vnější datové paměti (`MOVX`) nebo do konstantních tabulek v paměti programu (`MOVC`).
  - Příklad: `MOV DPTR, #TABULKA` – nastaví `DPTR` na počáteční adresu tabulky.
- **`SP` (8 bitů – Stack Pointer, adresa `81h` v SFR):** Ukazatel vrcholu zásobníku ve vnitřní RAM. Při volání podprogramu (`CALL`), přerušení nebo instrukci `PUSH` se `SP` nejprve inkrementuje a na výslednou adresu se uloží data (návratová adresa).
  - *Upozornění:* Po resetu má `SP` výchozí hodnotu `07h` (první uložený bajt jde na `08h`). Registr `SP` **je uživatelsky přístupný** – pokud program využívá více registrových bank (`08h`–`1Fh`), programátor jej na začátku programu běžně přesune např. instrukcí `MOV SP, #30h`.

---

## 5. Příklad kompletního programu v JSA (8051)

Program čeká na stisk tlačítka na vstupu `P3.2` (aktivní v log. `0`) a poté postupně rozsvěcí běžící světlo na 8 LED připojených k bráně `P1` (aktivní v log. `0`):

```asm
; Program: Běžící světlo na portu P1 po stisku tlačítka na P3.2 (8051)
        ORG     0000h           ; začátek programu na adrese 0000h

START:  MOV     SP, #30h        ; inicializace ukazatele zásobníku
        SETB    P3.2            ; nastavení pinu P3.2 jako vstupu (log. 1)
        MOV     A, #0FEh        ; 1111 1110b -> svítí první LED (P1.0 = 0)

CEKEJ_TL:
        JB      P3.2, CEKEJ_TL  ; čekej, dokud není tlačítko stisknuto (P3.2 = 0)

SMYCKA: MOV     P1, A           ; vyslání vzorku na výstupní bránu P1
        LCALL   ZPOZDENI        ; volání zpožďovacího podprogramu
        RL      A               ; rotace bitu vlevo -> posun svítící LED
        SJMP    SMYCKA          ; nekonečná smyčka

; --- Podprogram jednoduchého softwarového zpoždění ---
ZPOZDENI:
        MOV     R1, #200        ; vnější čítač
SM1:    MOV     R2, #250        ; vnitřní čítač
SM2:    DJNZ    R2, SM2         ; 250 * 2 us = 500 us
        DJNZ    R1, SM1         ; 200 * 500 us ≈ 100 ms
        RET                     ; návrat z podprogramu

        END                     ; konec zdrojového textu
```

---

## 6. Výhody, nevýhody, využití a historie JSA

### Výhody JSA
- **Vysoká rychlost běhu programu** díky přesnému využití instrukcí a registrů konkrétního procesoru.
- **Malá velikost výsledného strojového kódu** (důležité u mikrokontrolérů s malou pamětí).
- **Přímá kontrola nad hardwarem a přesným časováním** (přesný počet strojových cyklů).

### Nevýhody JSA
- **Nepřenositelnost mezi různými architekturami** – program pro 8051 nelze bez přepsání přeložit pro ARM či x86.
- **Složitější, zdlouhavější a náchylnější vývoj** oproti vyšším programovacím jazykům (C, C++, Python), horší čitelnost a údržba rozsáhlých programů.

### Využití
Od 50. do 80. let 20. století byl JSA hlavním nástrojem systémového i aplikačního programování; postupně byl ve většině oblastí nahrazen jazykem C a dalšími vyššími jazyky. Dnes se JSA využívá tam, kde je nutný přímý přístup k hardwaru nebo extrémní optimalizace: zavaděče operačních systémů (*bootloadery*), jádra OS a ovladače zařízení, časově kritické rutiny v jednočipových mikropočítačích, DSP procesory a kritické smyčky kryptografických či multimediálních knihoven (SIMD instrukce).

### Historie
Jazyk symbolických adres vznikl počátkem **50. let 20. století** a řadí se do **2. generace programovacích jazyků**. Představoval zásadní průlom oproti jazykům 1. generace (přímý strojový kód), kdy programátoři museli ručně zapisovat binární/číselné kódy instrukcí a ručně přepočítávat všechny adresy skoků.
