# Instrukční soubor mikropočítače Intel 8048 (MCS-48)

> **Téma:** Stručný přehled architektury a kompletní tabulka instrukčního souboru jednočipového mikropočítače Intel 8048 (MHB 8048 / MHB 8035) včetně binárních operačních kódů, příznaků a počtu strojových cyklů.

---

## Stručný přehled architektury Intel 8048

- **Typ:** 8bitový jednočipový mikropočítač rodiny MCS-48 (Harvardská architektura – oddělená paměť programu a dat).
- **Registry:** 8bitový střadač `A`, stavové slovo `PSW` (příznaky `CY` – přenos, `AC` – pomocný přenos pro BCD, `F0` – uživatelský příznak, `BS` – volba banky registrů a 3bitový ukazatel zásobníku `SP`), dvě banky po 8 pracovních registrech `R0–R7` v interní RWM (z toho `R0` a `R1` slouží také pro nepřímé adresování `@Ri`), interní uživatelský příznak `F1`.
- **Paměť:** 1 KB interní ROM (rozšiřitelná na 4 KB – 2 banky `MB0`/`MB1` po 2 KB, stránky po 256 B), 64 B interní RWM, možnost externí RWM 256 B (`MOVX`).
- **Vstup/výstup:** Obousměrná 8bitová sběrnice `BUS` (`P0`), dvě 8bitové kvaziobousměrné brány `P1`, `P2`, možnost připojení expandéru **8243** (4× 4bitové brány `P4–P7` přes `MOVD`, `ANLD`, `ORLD`), testovací vstupy `T0`, `T1` a vstup přerušení $\overline{\text{INT}}$.
- **Čítač/časovač:** 8bitový čítač/časovač `T` s příznakem přetečení `TF`.

### Vysvětlivky sloupců v tabulkách

- **Indikátory `CY`, `AC`:** `+` znamená, že instrukce ovlivňuje příznak přenosu (`CY`) nebo pomocného přenosu (`AC`).
- **Operační znak:** Binární tvar operačního kódu (`rrr` = číslo registru `R0–R7`, `r` = `0`/`1` pro `@R0`/`@R1`, `pp` = brána, `bbb` = bit `0–7`, `aaa` = horní 3 bity 11bitové adresy).
- **`B/T`:** Počet bajtů instrukce / počet strojových cyklů.

---

## 1. Operace střadače

| Instrukce | Operace | CY | AC | Operační znak | B/T | Poznámky |
| :--- | :--- | :-: | :-: | :--- | :-: | :--- |
| `ADD A,Rn` | Přičtení k A registru `Rn` | `+` | `+` | `0110 1rrr` | 1/1 | `n = 0 až 7` |
| `ADD A,@Ri` | Přičtení k A buňky RWM | `+` | `+` | `0110 000r` | 1/1 | nepřímé adresování, `i = 0` nebo `1` |
| `ADD A,#data` | Přičtení k A konstanty | `+` | `+` | `0000 0011` | 2/2 | přímá data |
| `ADDC A,Rn` | Přičtení s přenosem | `+` | `+` | `0111 1rrr` | 1/1 | |
| `ADDC A,@Ri` | Přičtení s přenosem | `+` | `+` | `0111 000r` | 1/1 | |
| `ADDC A,#data` | Přičtení s přenosem | `+` | `+` | `0001 0011` | 2/2 | |
| `ANL A,Rn` | Logický součin s registrem R | | | `0101 1rrr` | 1/1 | |
| `ANL A,@Ri` | Logický součin s buňkou RWM | | | `0101 000r` | 1/1 | interní RWM |
| `ANL A,#data` | Logický součin s konstantou | | | `0101 0011` | 2/2 | |
| `ORL A,Rn` | Logický součet s registrem R | | | `0100 1rrr` | 1/1 | |
| `ORL A,@Ri` | Logický součet s buňkou RWM | | | `0100 000r` | 1/1 | |
| `ORL A,#data` | Logický součet s konstantou | | | `0100 0011` | 2/2 | |
| `XRL A,Rn` | Vylučovací součet s registrem R | | | `1101 1rrr` | 1/1 | |
| `XRL A,@Ri` | Vylučovací součet s buňkou RWM | | | `1101 000r` | 1/1 | |
| `XRL A,#data` | Vylučovací součet s konstantou | | | `1101 0011` | 2/2 | |
| `INC A` | Inkrementace A | | | `0001 0111` | 1/1 | |
| `DEC A` | Dekrementace A | | | `0000 0111` | 1/1 | |
| `CLR A` | Nulování A | | | `0010 0111` | 1/1 | |
| `CPL A` | Komplementace A | | | `0011 0111` | 1/1 | |
| `DA A` | Dekadická korekce A | `+` | | `0101 0111` | 1/1 | |
| `SWAP A` | Výměna půlslabik v A | | | `0100 0111` | 1/1 | |
| `RL A` | Rotace A vlevo | | | `1110 0111` | 1/1 | |
| `RLC A` | Rotace A vlevo přes CY | `+` | | `1111 0111` | 1/1 | |
| `RR A` | Rotace A vpravo | | | `0111 0111` | 1/1 | |
| `RRC A` | Rotace A vpravo přes CY | `+` | | `0110 0111` | 1/1 | |

---

## 2. Operace vstup/výstupní a operace s registry

### Operace vstup/výstupní

| Instrukce | Operace | CY | AC | Operační znak | B/T | Poznámky |
| :--- | :--- | :-: | :-: | :--- | :-: | :--- |
| `IN A,P` | Vstup z brány `P2` nebo `P1` | | | `0000 10pp` | 1/2 | |
| `OUTL P,A` | Výstup na bránu `P2` nebo `P1` | | | `0011 10pp` | 1/2 | |
| `ANL P,#data` | Logický součin dat ve výst. registru brány `P2`/`P1` s konstantou | | | `1001 10pp` | 2/2 | výsledek zůstává na bráně `P` |
| `ORL P,#data` | Logický součet dat ve výst. registru brány `P2`/`P1` s konstantou | | | `1000 10pp` | 2/2 | |
| `INS A,BUS` | Vstup z brány `P0` (`BUS`) | | | `0000 1000` | 1/2 | |
| `OUTL BUS,A` | Výstup na bránu `P0` (`BUS`) | | | `0000 0010` | 1/2 | |
| `ANL BUS,#data` | Logický součin `P0` s konstantou | | | `1001 1000` | 2/2 | výsledek na `P0` |
| `ORL BUS,#data` | Logický součet `P0` s konstantou | | | `1000 1000` | 2/2 | |
| `MOVD A,P` | Vstup z expandéru, bity `A7–A4 = 0` | | | `0000 11pp` | 1/2 | `P = P4–P7` |
| `MOVD P,A` | Výstup na expandér | | | `0011 11pp` | 1/2 | `P = P4–P7` |
| `ANLD P,A` | Logický součin dat v bráně expandéru s dolní půlslabikou v A | | | `1001 11pp` | 1/2 | `P = P4–P7` |
| `ORLD P,A` | Logický součet dat v bráně expandéru s dolní půlslabikou v A | | | `1000 11pp` | 1/2 | `P = P4–P7` |

### Operace s registry

| Instrukce | Operace | CY | AC | Operační znak | B/T | Poznámky |
| :--- | :--- | :-: | :-: | :--- | :-: | :--- |
| `INC Rn` | Inkrementace registru `Rn` | | | `0001 1rrr` | 1/1 | |
| `INC @Ri` | Inkrementace buňky RWM | | | `0001 000r` | 1/1 | interní RWM |
| `DEC Rn` | Dekrementace registru `Rn` | | | `1100 1rrr` | 1/1 | |

---

## 3. Skoky, volání, návraty a indikátory

### Skoky, volání a návraty

| Instrukce | Operace | CY | AC | Operační znak | B/T | Poznámky |
| :--- | :--- | :-: | :-: | :--- | :-: | :--- |
| `JMP adr` | Nepodmíněný skok v programu | | | `aaa0 0100` | 2/2 | 11 bitů adresy |
| `JMPP @A` | Nepodmíněný nepřímý skok | | | `1011 0011` | 1/2 | v rozsahu stránky |
| `DJNZ Rn,adr` | Dekrementace registru a skok při nenulovém výsledku | | | `1110 1rrr` | 2/2 | v rozsahu stránky |
| `JC adr` | Skok při `CY = 1` | | | `1111 0110` | 2/2 | v rozsahu stránky |
| `JNC adr` | Skok při `CY = 0` | | | `1110 0110` | 2/2 | v rozsahu stránky |
| `JZ adr` | Skok při `A = 0` | | | `1100 0110` | 2/2 | v rozsahu stránky |
| `JNZ adr` | Skok při `A ≠ 0` | | | `1001 0110` | 2/2 | v rozsahu stránky |
| `JT0 adr` | Skok při `T0 = 1` | | | `0011 0110` | 2/2 | v rozsahu stránky |
| `JNT0 adr` | Skok při `T0 = 0` | | | `0010 0110` | 2/2 | v rozsahu stránky |
| `JT1 adr` | Skok při `T1 = 1` | | | `0101 0110` | 2/2 | v rozsahu stránky |
| `JNT1 adr` | Skok při `T1 = 0` | | | `0100 0110` | 2/2 | v rozsahu stránky |
| `JF0 adr` | Skok při `F0 = 1` | | | `1011 0110` | 2/2 | v rozsahu stránky |
| `JF1 adr` | Skok při `F1 = 1` | | | `0111 0110` | 2/2 | v rozsahu stránky |
| `JTF adr` | Skok při `TF = 1` | | | `0001 0110` | 2/2 | v rozsahu stránky |
| `JNI adr` | Skok při $\overline{\text{INT}} = 0$ | | | `1000 0110` | 2/2 | v rozsahu stránky |
| `JBb adr` | Skok při `1` v `b`-tém bitu `A` | | | `bbb1 0010` | 2/2 | v rozsahu stránky |
| `CALL adr` | Volání podprogramu | | | `aaa1 0100` | 2/2 | 11 bitů adresy |
| `RET` | Návrat bez obnovení PSW | | | `1000 0011` | 1/2 | |
| `RETR` | Návrat s obnovou PSW | `+` | `+` | `1001 0011` | 1/2 | vyšší půlslabika PSW |

### Operace s indikátory

| Instrukce | Operace | CY | AC | Operační znak | B/T | Poznámky |
| :--- | :--- | :-: | :-: | :--- | :-: | :--- |
| `CLR C` | Nulování `CY` | `+` | | `1001 0111` | 1/1 | |
| `CPL C` | Komplementace `CY` | `+` | | `1010 0111` | 1/1 | |
| `CLR F0` | Nulování `F0` | | | `1000 0101` | 1/1 | |
| `CPL F0` | Komplementace `F0` | | | `1001 0101` | 1/1 | |
| `CLR F1` | Nulování `F1` | | | `1010 0101` | 1/1 | |
| `CPL F1` | Komplementace `F1` | | | `1011 0101` | 1/1 | |

---

## 4. Přesuny dat, řízení a čítač/časovač

### Operace přesunu dat

| Instrukce | Operace | CY | AC | Operační znak | B/T | Poznámky |
| :--- | :--- | :-: | :-: | :--- | :-: | :--- |
| `MOV A,Rn` | Přesun z registru do `A` | | | `1111 1rrr` | 1/1 | |
| `MOV A,@Ri` | Přesun z buňky RWM do `A` | | | `1111 000r` | 1/1 | interní RWM |
| `MOV A,#data` | Přesun konstanty do `A` | | | `0010 0011` | 2/2 | přímá data |
| `MOV Rn,A` | Přesun z `A` do registru | | | `1010 1rrr` | 1/1 | |
| `MOV @Ri,A` | Přesun z `A` do buňky RWM | | | `1010 000r` | 1/1 | |
| `MOV Rn,#data` | Dosazení konstanty do `Rn` | | | `1011 1rrr` | 2/2 | |
| `MOV @Ri,#data` | Dosazení konstanty do RWM | | | `1011 000r` | 2/2 | |
| `MOV A,PSW` | Přesun stavu do `A` | | | `1100 0111` | 1/1 | |
| `MOV PSW,A` | Přesun `A` do `PSW` | `+` | `+` | `1101 0111` | 1/1 | |
| `XCH A,Rn` | Výměna dat mezi `A` a registrem | | | `0010 1rrr` | 1/1 | |
| `XCH A,@Ri` | Výměna dat mezi `A` a RWM | | | `0010 000r` | 1/1 | |
| `XCHD A,@Ri` | Výměna dolních půlslabik mezi `A` a RWM | | | `0011 000r` | 1/1 | |
| `MOVX A,@Ri` | Přesun z externí RWM do `A` | | | `1000 000r` | 1/2 | jen pro externí RWM |
| `MOVX @Ri,A` | Přesun z `A` do externí RWM | | | `1001 000r` | 1/2 | jen pro externí RWM |
| `MOVP A,@A` | Přesun do `A` z paměti programu | | | `1010 0011` | 1/2 | z aktuální stránky |
| `MOVP3 A,@A` | Přesun do `A` z paměti programu | | | `1110 0011` | 1/2 | ze 3. stránky |

### Operace řízení a čítače

| Instrukce | Operace | CY | AC | Operační znak | B/T | Poznámky |
| :--- | :--- | :-: | :-: | :--- | :-: | :--- |
| `MOV A,T` | Čtení stavu čítače/časovače | | | `0100 0010` | 1/1 | |
| `MOV T,A` | Předvolba čítače/časovače | | | `0110 0010` | 1/1 | |
| `STRT T` | Start časovače | | | `0101 0101` | 1/1 | |
| `STRT CNT` | Start čítače | | | `0100 0101` | 1/1 | |
| `STOP TCNT` | Zastavení čítače/časovače | | | `0110 0101` | 1/1 | |
| `EN TCNTI` | Povolení přerušení od čítače/časovače | | | `0010 0101` | 1/1 | |
| `DIS TCNTI` | Zákaz přerušení od čítače/časovače | | | `0011 0101` | 1/1 | |
| `EN I` | Povolení externího přerušení | | | `0000 0101` | 1/1 | $\overline{\text{INT}}$ |
| `DIS I` | Zákaz externího přerušení | | | `0001 0101` | 1/1 | |
| `SEL RB0` | Volba 0. banky registrů | | | `1100 0101` | 1/1 | v interní RWM |
| `SEL RB1` | Volba 1. banky registrů | | | `1101 0101` | 1/1 | |
| `SEL MB0` | Volba 0. banky paměti programu | | | `1110 0101` | 1/1 | |
| `SEL MB1` | Volba 1. banky paměti programu | | | `1111 0101` | 1/1 | |
| `ENT0 CLK` | Přepnutí `CLK` na vývod `T0` | | | `0111 0101` | 1/1 | |
| `NOP` | Prázdná operace | | | `0000 0000` | 1/1 | |
