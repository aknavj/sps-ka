# Programy v jazyce Turbo Pascal

> **Téma:** Katalog 18 vypracovaných výukových programů v jazyce Borland Turbo Pascal 7.0 odpovídajících zadáním praktické maturity a předmětu PRV – krokové a stejnosměrné motory, D/A převodník, displeje přes LPT, PC Speaker, přerušení `INT 09h` a elektrotechnické výpočty. Pro přehled syntaxe a knihovny `Crt` viz [Manuál jazyka Pascal](../prakticka-maturita/manual-jazyka-pascal.md).

---

## 1. Krokové a stejnosměrné motory (LPT `$378` / `888`)

Řízení krokových motorů (KM) probíhá **4taktně** (posloupnosti `1, 2, 4, 8` nebo dvoufázově `3, 6, 12, 9`) nebo **8taktně** (`1, 3, 2, 6, 4, 12, 8, 9`) zápisem na datový registr LPT1 `Port[$378]` (dekadicky `Port[888]`).

| Soubor | Hardware / port | Popis |
| :--- | :--- | :--- |
| [km04.pas](src/pascal/km04.pas) | LPT1 `$378` | 4taktní dvoufázové buzení KM (`3, 6, 12, 9`) v interaktivní smyčce – otočení o zadaný počet kroků vlevo (`k < 0`) nebo vpravo (`k > 0`), ukončení zadáním `0`. |
| [km10.pas](src/pascal/km10.pas) | LPT1 `$378` | Parametrizované 4taktní řízení KM s plynulou volbou směru a rychlosti z klávesnice (`l`/`L`/`p`/`P`/`K`). |
| [krokovym.pas](src/pascal/krokovym.pas) | LPT1 `888` | 8taktní řízení KM (`1, 3, 2, 6, 4, 12, 8, 9`) s barevnou hlavičkou a menu pro zjištění poměru mechanických a elektrických otáček. |
| [menu-km.pas](src/pascal/menu-km.pas) | LPT1 `$378`, `Int16` | Kompletní textové menu v semigrafickém rámečku (`┌─┐│└┘`) pro volbu směru, rychlosti a 4/8taktního režimu KM. |
| [ssmot.pas](src/pascal/ssmot.pas) | LPT1 `$378` – D/A převodník | Řízení **stejnosměrného motoru** (SS motor) přes D/A převodník: střed `128` = stop, stupně rychlosti `0–3` (`40, 80, 120`), přepínání směru `+`/`-` pouze při zastaveném motoru (`r = 0`). |

---

## 2. Generování signálů přes D/A převodník (LPT `$378` / `888`)

| Soubor | Hardware / port | Popis |
| :--- | :--- | :--- |
| [gensin10.pas](src/pascal/gensin10.pas) | LPT1 `$378` – 8bit D/A | Generování sinusového signálu $f = 10\text{ Hz}$ s počtem vzorků na periodu předaným jako parametr příkazové řádky (`GENSIN10 <pocet_vzorku>`). |
| [pila.pas](src/pascal/pila.pas) | LPT1 `$378` – 8bit D/A | Generování pilovitého průběhu $f = 4\text{ Hz}$ se zadanou amplitudou `A` (`0..255`). |
| [generator-schodu.pas](src/pascal/generator-schodu.pas) | LPT1 `888` – 8bit D/A | Generátor schodovitého průběhu na D/A převodníku se zadaným počtem schodů `x` a trváním kroku `t`. |

---

## 3. Displeje, LED a laboratorní přípravky (LPT `$378` a `$37A`)

| Soubor | Hardware / port | Popis |
| :--- | :--- | :--- |
| [mat-disp.pas](src/pascal/mat-disp.pas) | LPT1 `$378` (řádky), `$37A` (sloupce) | **Maticový displej 8×10** – dynamické multiplexování s nabídkou karetních symbolů (Kára, Piky, Kříže, Srdce), testem displeje a zhasnutím. |
| [displays.pas](src/pascal/displays.pas) | LPT1 `888` – 7segment | Ovládání 7segmentového displeje přes LPT1: zadání čísla `0–15` zobrazí hexadecimální znak `0–F`. |
| [priprave.pas](src/pascal/priprave.pas) | LPT1 `888` – 7seg + KM | Víceúčelové řízení výukového přípravku: počítadlo `0–8`, přímý výpis čísla, sčítání na 7segmentovce, stopky a krokový motor. |
| [blik.pas](src/pascal/blik.pas) | LPT1 `$378` – 8× LED | Blikání 8 LED třemi motivy uloženými ve 2D poli – porovnání cyklu `repeat` a vnořeného cyklu `for`. |
| [test-krabicka.pas](src/pascal/test-krabicka.pas) | LPT1 `$378` – multifunkční přípravek | Diagnostický program pro multifunkční školní přípravek: test 8 LED (`00h`/`FFh`/`88h`), test levého a pravého budiče KM, test DAC (velké i malé schody). |

---

## 4. Generování zvuků, klávesnice a elektrotechnické výpočty

| Soubor | Hardware / port | Popis |
| :--- | :--- | :--- |
| [hrejsoub.pas](src/pascal/hrejsoub.pas) | PC Speaker (`Sound`) | Přehrávání melodie (dvojice `frekvence delka_ms`) načtené z textového souboru předaného přes `ParamStr(1)`. |
| [klav0.pas](src/pascal/klav0.pas) | Port `$60`, `INT 09h` | **Přesměrování přerušení klávesnice** (`GetIntVec`/`SetIntVec($09)`): vypisuje surové scan-kódy z portu `$60` až do `<Esc>` a poté obnoví původní vektor přerušení. |
| [vypmer.pas](src/pascal/vypmer.pas) | Konzole | Vyhodnocení měření 1f asynchronního motoru: z naměřených hodnot $U, I, P$ vypočítá $S = U \cdot I$, $Q = \sqrt{S^2 - P^2}$ a $\cos\varphi = P / S$ a vytiskne tabulku. |
| [test-ako.pas](src/pascal/test-ako.pas) | Konzole | Výpočet periody $T$ a frekvence $f$ astabilního klopného obvodu (AKO) s tranzistory ($T = 1{,}4(R_1 C_1 + R_2 C_2)$) nebo s hradly. |
| [odpory.pas](src/pascal/odpory.pas) | Konzole | Výpočet výsledného odporu dvou paralelně zapojených rezistorů $R = \frac{R_1 R_2}{R_1 + R_2}$ s ošetřením dělení nulou. |
