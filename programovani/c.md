# Programy v jazyce C (Turbo C / DOS)

> **Téma:** Katalog 10 vypracovaných výukových programů v jazyce Borland Turbo C pod MS-DOS (`stdio.h`, `conio.h`, `dos.h`, `math.h`) – vstup/výstup, bitové operace, semigrafické okno, uživatelské menu, pole a řízení hardwaru přes paralelní port LPT1.

---

## 1. Základy jazyka, konzolové rozhraní a pole

| Soubor | Popis | Klíčové prvky / knihovny |
| :--- | :--- | :--- |
| [vst_vyst.c](src/c/vst_vyst.c) | Neformátovaný (`putchar`, `puts`) a formátovaný (`scanf`, `printf`) vstup/výstup s komentovaným vysvětlením formátovacích parametrů. | `stdio.h`, `conio.h` |
| [bitopr.c](src/c/bitopr.c) | Výpočet bitového součinu (`&`), bitového součtu (`\|`) a jedničkového doplňku (`~`) dvou `unsigned char` čísel. | Bitové operátory `&`, `\|`, `~` |
| [obdelnik.c](src/c/obdelnik.c) | Výpočet obsahu, obvodu a zaokrouhlené úhlopříčky obdélníku ze stran `a`, `b`. | `math.h` (`sqrt`, `pow`, `floor`) |
| [okno.c](src/c/okno.c) | Vykreslení obrazovky s titulkem v 1. řádku, šrafovanou plochou znakem `░` (kód 176), nápovědou na 25. řádku a modrým orámovaným oknem (`┌─┐│└┘`) uprostřed plochy, ukončení klávesou `<Esc>`. | Semigrafika, `conio.h`, `wherey()` |
| [menu.c](src/c/menu.c) | Uživatelské menu **„Řízení krokového motorku“** s volbami směru a rychlosti (`switch`) a zvukovou signalizací chybné volby (`sound(200)`). | `switch`, `sound`/`nosound` (PC Speaker) |
| [zaci.c](src/c/zaci.c) | Načtení výšek zadaného počtu žáků do pole a výpočet nejmenší, průměrné a největší výšky. | Pole, cyklus `for`, `conio.h` |

### Zadání k programu `okno.c`

> **Zadání příkladu** *(Procvičení cyklů a práce s obrazovkou, příprava na programování uživatelské nabídky):*
> Napište program, který:
> 1. Na řádek 1 obrazovky vypíše název programu.
> 2. Pracovní plochu tvořenou řádky 2 až 24 vyplní znakem `░` (kód `176`).
> 3. Do řádku 25 zobrazí nápovědu k obsluze programu.
> 4. Do pracovní plochy zobrazí orámované okno (semigrafické znaky: `176 ░`, `177 ▒`, `178 ▓`, `179 │`, `191 ┐`, `192 └`, `196 ─`, `217 ┘`, `218 ┌`), pozice a rozměry jsou pevně zadány v programu.

---

## 2. Řízení hardwaru přes paralelní port LPT (`0x378` / `888`)

Následující programy zapisují osmibitová data přímo na datový registr paralelního portu **LPT1** na adrese `888` (`0x378`) pomocí funkcí `outportb()` / `outp()` z knihovny `dos.h`.

| Soubor | Hardware / port | Popis |
| :--- | :--- | :--- |
| [blikej2.c](src/c/blikej2.c) | LPT1 `0x378` (`888`) – 8× LED | Světelný efekt (postupné rozsvěcení a zhasínání 8 LED: `1, 3, 7, 15, 31, 63, 127, 255, 127, ...`) v samostatné funkci `blikej(pole, pocet, cas)` až do stisku klávesy (`kbhit()`). |
| [krokmot1.c](src/c/krokmot1.c) | LPT1 `0x378` (`888`) – krokový motor | Čtyřtaktní řízení krokového motoru posloupností fází `1 → 2 → 4 → 8` (`0001b` až `1000b`) se zpožděním a nulováním výstupu po stisku klávesy. |
| [obd.c](src/c/obd.c) | LPT1 `0x378` (`888`) – D/A převodník | Generování obdélníkového signálu o zadané periodě `t` střídáním hodnot `0` a `255` na 8bitovém D/A převodníku. |
| [pila.c](src/c/pila.c) | LPT1 `0x378` (`888`) – D/A převodník | Generování pilovitého průběhu plynulou inkrementací `unsigned char i` (`0..255` s automatickým přetečením zpět na `0`) na D/A převodníku. |

### Ukázka – čtyřtaktní řízení krokového motoru ([krokmot1.c](src/c/krokmot1.c))

```c
hodnota[1] = 1;  /* 0001b - fáze A */
hodnota[2] = 2;  /* 0010b - fáze B */
hodnota[3] = 4;  /* 0100b - fáze C */
hodnota[4] = 8;  /* 1000b - fáze D */
pocet = 4;

i = 1;
do {
  outportb(888, hodnota[i]);  /* zápis na LPT1 (0x378) */
  printf("%d", hodnota[i]);
  i++;
  if (i > pocet) i = 1;
  delay(10000);
} while (kbhit() == 0);
outportb(888, 0);             /* vypnutí cívek motoru */
```
