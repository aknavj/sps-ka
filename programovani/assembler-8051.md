# Programy v Assembleru (Atmel AT89C51 / Intel 8051)

> **Téma:** Katalog 12 kompletních programů v jazyce symbolických adres (Assembler) pro jednočipové mikropočítače rodiny Intel 8051 / Atmel AT89C51 (AT89C52) odpovídajících laboratorním a maturitním zadáním – 1f a 3f motory, krokové motory, maticový a 16segmentový displej, světelné noviny, 32bitový LED řetězec, světelná křižovatka, kódový zámek, blikač a generování zvuků. Pro teorii viz [EPO 07 – Jazyk symbolických adres](../epo/07-jazyk-symbolickych-adres.md), [EPO 13 – Jednočipové mikropočítače](../epo/13-jednocipove-mikropocitace.md) a [instrukce-8048.md](instrukce-8048.md).

---

## 1. Řízení 1f a 3f asynchronních motorů (měniče na bráně `P0`)

Programy generují spínací sekvence pro výkonový měnič připojený na bránu `P0` (u 1f motoru 2takt / 6takt / 10takt, u 3f motoru 6stavová tabulka spínání tří fází s rozběhovou a brzdicí frekvenční rampou).

| Soubor | Porty / časovače | Popis |
| :--- | :--- | :--- |
| [1fmotor.asm](src/asm8051/1fmotor.asm) | `P0` (měnič), `P1` (indikace), `P3` (klávesnice), `T0` | **Řízení 1f ASM** (338 řádků): výběr režimu z klávesnice (`1` = 2takt, `2` = 6takt `TAB6`, `3` = 10takt `TAB10`), plynulý rozběh, ustálený chod měřený časovačem `T0` (`TMOD = 01h`), zpomalení a kontrola zastavení přes příznak `F0`. |
| [3fmotor.asm](src/asm8051/3fmotor.asm) | `P0` (3f měnič) | **Řízení 3f ASM** (171 řádků): 6stavové tabulky pro chod vpřed i vzad, plynulý rozběh snižováním zpoždění (`R3: 150 → 13`), ustálený běh, brzdění (`R4: 0 → 20`), zastavení a reverzace směru. |

### Laboratorní zadání 3f ASM

1. Rozběh a chod počáteční frekvencí s 6stavovou tabulkou spínání tří fází na bráně `P0`.
2. Plynulé zrychlování / zpomalování změnou konstanty zpoždění mezi jednotlivými stavy.
3. Ustálený chod na cílové frekvenci.
4. Zastavení motoru (`P0 = 00h`) a následná reverzace (opakování cyklu v opačném směru ze druhé tabulky).

---

## 2. Krokové motory

| Soubor | Porty / časovače | Popis |
| :--- | :--- | :--- |
| [motorek4-casovac.asm](src/asm8051/motorek4-casovac.asm) | `P0` (motor), `T0` | 8taktní řízení krokového motoru s negovanou logikou (`1110b..0110b`) a 16bitovým časovačem `T0` (`TH0=216, TL0=17`). |
| [motorek-rychlost.asm](src/asm8051/motorek-rychlost.asm) | `P0` (motor), `P3` (klávesnice) | Výběr rychlosti krokového motoru (konstanta zpoždění `R2 = 10..110+`) podle stisknutého tlačítka na maticové klávesnici (`P3.7` + dolní nibble `P3`). |

---

## 3. Displeje a LED řetězce

| Soubor | Porty / časovače | Popis |
| :--- | :--- | :--- |
| [d8m16sv2.asm](src/asm8051/d8m16sv2.asm) | `P0–P2` (displej), `P3` (klávesnice) | **8místný 16segmentový alfanumerický displej** (290 řádků): zobrazení statického nápisu `>AHOJ<`, podprogram `Z1Z` pro multiplex jednoho znaku, běžící text z tabulky `TXT` a kompletní znaková sada ASCII v ROM. |
| [noviny.asm](src/asm8051/noviny.asm) | `P0`, `P1` (znaky), `P2` (pozice), `T0` | **Světelné noviny** s časovačem `T0` (`TH0=60, TL0=176`): plynule posouvaný text uložený jako dvojice bajtů (16 segmentů) v tabulce `TEXT` na 8 pozicích přes rotaci `P2`. |
| [displej-16x16.asm](src/asm8051/displej-16x16.asm) | `P0`, `P1` (16bit řádek), `P2`, `P3` (16 sloupců) | **Maticový displej 16×16 LED**: dynamický multiplex 16 sloupců rotací bitu přes `P3` a `P2` (`RRC A`), čtení 2 bajtů na sloupec z tabulky `tab` a plynulá animace/posuv (34 kroků). |
| [retez32-rezimy.asm](src/asm8051/retez32-rezimy.asm) | `P0–P3` | **32bitový LED řetězec** (222 řádků): výběr ze 3 režimů klávesnicí (`1` = běžící bod přes všechny 4 brány, `2` = řetěz, `3` = svícení). |
| [protokol-blikac.asm](src/asm8051/protokol-blikac.asm) | `P2` (LED), `P0.5–P0.7` (tlačítka) | **Ovládání 8 LED se 3 motivy**: výběr ze 3 motivů (komplementace, rotace, tabulkový motiv přes `MOVC A, @A+DPTR`) s okamžitým návratem při stisku tlačítka přes příznak `Carry` (`JC`). |

---

## 4. Křižovatka (semafor), kódový zámek a generování zvuků

| Soubor | Porty / časovače | Popis |
| :--- | :--- | :--- |
| [semafor.asm](src/asm8051/semafor.asm) | `P0` (chodci), `P1` (auta), `P3.7` (start) | **Řízení světelné křižovatky**: kompletní časový sled fází pro auta (`S1–S4` na `P1`) i chodce (`S5–S10` na `P0`) – zelená, oranžová, vyklizovací čas, červená, čekání na startovací tlačítko `P3.7`. |
| [zamek.asm](src/asm8051/zamek.asm) | `P0–P2` (indikace/poplach), `P3` (klávesnice) | **Kódový zámek**: načte 4místný PIN z maticové klávesnice do `R0–R3` (čtení při uvolnění `P3.7`), porovná s kódem `1-2-3-4` (`CJNE`) a podle výsledku odemkne nebo spustí 10× blikající poplach. |
| [zvuky-sinus-casovac.asm](src/asm8051/zvuky-sinus-casovac.asm) | `P0` (D/A), `P3` (klávesnice), `T0` | **Generátor tónů přes D/A převodník**: 4bitová klávesa z `P3` indexuje tabulku předvoleb 16bitového časovače `T0` (`TIME`) a přehrává 20 vzorků jedné periody sinusovky z tabulky `TAB` na 8bitový D/A převodník na `P0`. |

### Ukázka – porovnání 4místného kódu v [zamek.asm](src/asm8051/zamek.asm)

```asm
; Kód je 1 2 3 4 (načtené číslice jsou v registrech R0..R3)
cjne r0, #1, poplach   ; 1. číslice kódu
cjne r1, #2, poplach   ; 2. číslice kódu
cjne r2, #3, poplach   ; 3. číslice kódu
cjne r3, #4, poplach   ; 4. číslice kódu
; ... následuje odemknutí zámku ...
```
