# Programování – PRV & EPO

> **Téma:** Sbírka vypracovaných výukových programů odpovídajících laboratorním a maturitním zadáním v jazyce C (Turbo C), Turbo Pascalu 7.0 a Assembleru pro mikropočítače Intel 8051 / Atmel AT89C51, doplněná o instrukční soubor Intel 8048.

---

## Přehled jazyků a dokumentů

| Sekce | Dokument | Zdrojové soubory | Popis obsahu |
| :--- | :--- | :---: | :--- |
| **Jazyk C (Turbo C)** | [c.md](c.md) | [src/c/](src/c/) (10) | Základy vstupu/výstupu (`stdio.h`, `conio.h`), bitové operace, semigrafické okno, uživatelské menu, zpracování polí a řízení hardwaru přes paralelní port LPT1 (`0x378` – LED, krokový motor, D/A převodník). |
| **Turbo Pascal (7.0)** | [pascal.md](pascal.md) | [src/pascal/](src/pascal/) (18) | Krokové a stejnosměrné motory, generování průběhů (sinus, pila, schody) přes D/A převodník, maticový displej 8×10, sedmisegmentový displej, přehrávání melodií přes PC Speaker, přerušení klávesnice `INT 09h` a elektrotechnické výpočty. |
| **Assembler 8051 / AT89C51** | [assembler-8051.md](assembler-8051.md) | [src/asm8051/](src/asm8051/) (12) | Programy pro mikropočítače rodiny MCS-51 (Atmel AT89C51 / AT89C52): 1f a 3f asynchronní motory, krokové motory, 16segmentový displej, světelné noviny, maticový displej 16×16, 32bitový LED řetězec, křižovatka, kódový zámek, blikač a generátor zvuků přes D/A převodník. |
| **Instrukční soubor Intel 8048** | [instrukce-8048.md](instrukce-8048.md) | — | Přehled architektury a kompletní instrukční soubor jednočipového mikropočítače **Intel 8048 (MCS-48)** s operačními kódy, příznaky a počtem strojových cyklů. |

---

## Používaný výukový hardware

Programy pracují především se dvěma hardwarovými platformami:

1. **PC pod MS-DOS s paralelním portem LPT1** (jazyk C a Turbo Pascal):
   - Datový registr portu LPT1: adresa `0x378` (dekadicky `888`, v Pascalu `$378`) – řízení 8 LED, budičů krokových motorů (4takt / 8takt), 8bitového D/A převodníku (pila, obdélník, schody, sinus), sedmisegmentového displeje nebo datových řádků maticového displeje.
   - Řídicí registr portu LPT1: adresa `0x37A` (`$378 + 2`) – multiplexování sloupců maticového displeje 8×10 ([mat-disp.pas](src/pascal/mat-disp.pas)).
   - Interní **PC Speaker** (`sound()`/`nosound()`) a klávesnicový port `$60` / přerušení `INT 09h` ([klav0.pas](src/pascal/klav0.pas)).
   - Podrobný popis pinoutu a registrů LPT viz [Příručka k paralelnímu portu LPT](../prakticka-maturita/prirucka-paralelni-port-lpt.md) a [Manuál jazyka Pascal](../prakticka-maturita/manual-jazyka-pascal.md).

2. **Výukové přípravky s mikropočítačem Atmel AT89C51 / AT89C52 (architektura Intel 8051)** (Assembler):
   - Brány `P0`, `P1`, `P2`, `P3` – ovládání maticových displejů (16×16 LED, 8místný 16segmentový displej), 32 LED (4×8 bitů), křižovatky (chodci na `P0`, auta na `P1`), D/A převodníku na `P0` a měničů pro 1f/3f motory.
   - Maticová klávesnice přes `P3` (indikace stisku na `P3.7`, 4bitový kód klávesy na `P3.0–P3.3`) nebo přímá tlačítka na `P0.5–P0.7` (aktivní v log. `0`).
   - Interní 16bitové časovače `T0`/`T1` (`TMOD = 0x01` / `0x11`, příznak přetečení `TF0`/`TF1`) i softwarové zpožďovací smyčky (`DJNZ`).
