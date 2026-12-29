# Manuál jazyka PASCAL

> **Téma:** Referenční příručka jazyka Turbo Pascal – struktura programu, datové typy, operátory, vstup/výstup, řízení toku, knihovna `CRT` a matematické funkce.

---

## 1. Základní struktura programu

```pascal
program jmeno;

uses
  crt;                                  { použité knihovny }

var                                     { deklarace globálních proměnných }
  i, j, k : Integer;
  Maximum : Real;
  barva   : array[1..80, 1..50] of Byte; { proměnná typu pole }

const
  BA = $378;                            { konstanta typu číslo (hex) }

procedure maluj;                        { definice procedury }
var
  i : Integer;                          { deklarace lokálních proměnných }
begin
  for i := 1 to 10 do
  begin
    write('Nazdar');
  end;
end;

function mocnina(exponent : Byte; zakladna : Integer) : Integer;
var
  n, vysledek : Integer;
begin
  vysledek := 1;
  for n := 1 to exponent do
    vysledek := vysledek * zakladna;
  mocnina := vysledek;
end;

begin                                   { začátek hlavního programu }
  ClrScr;
  maluj;                                { volání procedury maluj }
  write(mocnina(5, 3));                 { volání funkce mocnina }
end.
```

---

## 2. Typy proměnných

| Název | Rozsah / velikost | Poznámka |
| :--- | :--- | :--- |
| `Byte` | `0 .. 255` (1 B) | Celé číslo bez znaménka |
| `Integer` | `-32768 .. 32767` (2 B) | Celé číslo se znaménkem |
| `Word` | `0 .. 65535` (2 B) | Celé číslo bez znaménka |
| `Real` | 6 B | Reálné číslo (Turbo Pascal) |
| `Single` | 4 B | Reálné číslo s jednoduchou přesností |
| `Double` | 8 B | Reálné číslo s dvojitou přesností |
| `Extended` | 10 B | Reálné číslo s rozšířenou přesností |
| `Char` | 1 znak (1 B) | Znak z ASCII tabulky |
| `String[20]` | 20 znaků | Řetězec určené délky (max. 255 znaků) |

### Proměnná typu pole

```pascal
pole   : array[0..10] of Integer;       { jednorozměrné pole }
matice : array[0..1, 0..1] of Real;     { dvourozměrná matice }
```

**Pravidla pro názvy proměnných:** název musí začínat písmenem abecedy, může obsahovat i číslice (a podtržítko), maximálně 63 znaků; Pascal nerozlišuje malá a velká písmena.

### Komentář

```pascal
{ libovolný text ve složených závorkách }
```

### Čísla

```pascal
1.25   { = 1,25 — nutná desetinná tečka }
15E-2  { = 15 * 10^-2 = 0,15 }
$7A3   { = 1955 — hexadecimální číslo }
```

---

## 3. Základní matematické a logické operace

### Matematické operace

| Operátor / funkce | Význam | Příklad |
| :--- | :--- | :--- |
| `*` | Násobení | `a * b` |
| `/` | Reálné dělení | `a / b` |
| `div` | Celočíselné dělení | `a div b` |
| `mod` | Zbytek po celočíselném dělení | `a mod b` |
| `+` | Součet | `a + b` |
| `-` | Rozdíl | `a - b` |
| `sin(x)` | Sinus (úhel v radiánech) | `sin(Pi / 2)` |
| `cos(x)` | Kosinus (úhel v radiánech) | `cos(0)` |

### Relační a logické operace

| Operátor | Význam | Příklad |
| :--- | :--- | :--- |
| `=` | Rovný | `a = b` |
| `<>` | Nerovný | `a <> b` |
| `>` | Větší než | `a > b` |
| `<` | Menší než | `a < b` |
| `<=` | Menší nebo rovný | `a <= b` |
| `>=` | Větší nebo rovný | `a >= b` |
| `or` | Logické NEBO | `(a = b) or (c = b)` |
| `and` | Logické A | `(a > 1) and (a < 10)` |

---

## 4. Příkazy pro vstup a výstup na obrazovku

### Výpis na obrazovku (`write`, `writeln`)

| Příkaz | Význam / výstup |
| :--- | :--- |
| `write('text');` | Vypíše zadaný text na obrazovku |
| `writeln('text');` | Vypíše zadaný text a přejde na další řádek |
| `write(b);` | Vypíše hodnotu proměnné `b` |
| `write(b:8:2);` | Vypíše hodnotu reálné proměnné `b` na 8 míst, 2 desetinná |
| `write('hodnota a=', a:6:2, ' cm');` | `hodnota a=125.35 cm` |
| `write(10/3 :7:4);` | ` 3.3333` |
| `write(a:10, b:10);` | Zarovnání dvou hodnot na šířku 10 znaků |

### Zadání hodnot proměnných (`read`, `readln`)

| Příkaz | Význam |
| :--- | :--- |
| `read(x);` | Čeká na zadání hodnoty proměnné `x` a stisknutí klávesy `Enter` |
| `readln(x);` | Totéž, navíc přesune kurzor na začátek dalšího řádku |
| `readln(a, b);` | Načte dvě hodnoty oddělené mezerou nebo klávesou `Enter` |
| `readln;` | Pozastaví program a čeká na stisknutí klávesy `Enter` |

---

## 5. Příkazy pro řízení toku programu

### Podmínka `if`

Je-li splněna podmínka, provede se příkaz za `then`; není-li splněna, provede se příkaz za `else`. Více příkazů se sdružuje do složeného příkazu `begin ... end`.

```pascal
if a = 0 then
  write('nelze delit');

if a = 0 then
  write('nelze')
else
  write('lze');
```

### Větvení `case`

Provádění různých větví podle hodnoty ordinální proměnné (celé číslo, znak). Více příkazů v jedné větvi se uzavírá do `begin ... end`.

```pascal
case nazev of
  1:    write('jedna');           { provede se, je-li nazev = 1 }
  2:    write('dve');             { provede se, je-li nazev = 2 }
  3, 4: write('tri nebo ctyri');  { provede se, je-li nazev = 3 nebo 4 }
  else  write('jine cislo');
end;
```

### Cyklus `repeat ... until`

Cyklus s podmínkou na konci — opakuje příkazy, **dokud není** splněna podmínka za `until` (tělo cyklu se provede vždy alespoň jednou).

```pascal
repeat
  write('Zadej cislo: ');         { opakuje zadávání čísla, dokud není nula }
  readln(x);
  writeln('Zadal jsi cislo ', x);
until x = 0;
```

### Cyklus `while ... do`

Cyklus s podmínkou na začátku — opakuje příkaz, **dokud je** splněna podmínka.

```pascal
while x <= 0 do
begin                             { opakuje zadávání, dokud není kladná hodnota }
  write('Zadej kladne cislo: ');
  readln(x);
end;
```

### Cyklus `for`

Cyklus s pevným počtem opakování. Řídicí proměnná (např. `i`, `pismeno`) musí být ordinálního typu (celé číslo, znak); v každém kroku se automaticky mění o `1` (`to`) nebo o `-1` (`downto`).

```pascal
for i := 1 to 5 do
  writeln(i);                     { vypíše pod sebou čísla 1 až 5 }

for pismeno := 'a' to 'h' do
  write(pismeno);                 { vypíše písmena a..h }

for i := 10 downto 5 do
begin
  writeln('hodnota i = ', i);     { vypíše pod sebou čísla 10 až 5 }
end;
```

---

## 6. Knihovna `CRT`

Pro použití těchto příkazů je nutné na začátku programu uvést `uses crt;`.

### `KeyPressed`

Funkce vrací logickou hodnotu `True`, je-li stisknuta klávesa.

```pascal
repeat
  writeln('Ahoj');
until KeyPressed;
```

### `ReadKey`

Čeká na stisknutí klávesy a vrací její znak dle tabulky ASCII (proměnná je typu `Char`).

```pascal
klavesa := ReadKey;
```

### `ClrScr`

Vymaže celou obrazovku (podle aktuální barvy pozadí).

### `Delay(ms)`

Pozastaví běh programu na dobu zadanou v milisekundách.

### `GotoXY(x, y)`

Přesune kurzor na souřadnice `(x, y)`:
- levý horní roh obrazovky má souřadnice `(1, 1)`,
- pravý dolní roh standardní textové obrazovky má souřadnice `(80, 25)` (rozměr lze měnit příkazem `TextMode`).

### `Sound(Hz)` a `NoSound`

Příkaz `Sound` zapne tón na PC speakeru s frekvencí zadanou jako celé číslo v Hz. Zvuk je nutné vypnout příkazem `NoSound`.

```pascal
Sound(800);
Delay(500);                       { 500 ms bude PC pískat s frekvencí 800 Hz }
NoSound;
```

#### Tóny – základní oktáva

Poměr frekvencí mezi sousedními půltóny je $\sqrt[12]{2} \approx 1{,}05946$. Pro příkaz `Sound` je nutné hodnoty zaokrouhlit na celé číslo.

| Tón | Frekvence [Hz] | Půltón | Frekvence [Hz] |
| :--- | :---: | :--- | :---: |
| `h` | 493,9 | — | — |
| `c` | 523,2 | `cis` | 554,4 |
| `d` | 587,3 | `dis` | 622,2 |
| `e` | 659,2 | — | — |
| `f` | 698,4 | `fis` | 740,0 |
| `g` | 784,0 | `gis` | 830,6 |
| `a` | 880,0 | `ais` | 932,3 |
| `h` | 987,8 | — | — |
| `c` | 1046,5 | `cis` | 1108,7 |
| `d` | 1174,6 | — | — |

### `TextBackground(cislo)` a `TextColor(cislo)`

Nastaví barvu pozadí a barvu textu podle číselného kódu:

| Kód | Barva písma (`TextColor`) | Barva pozadí (`TextBackground`) |
| :-: | :--- | :--- |
| 0 | Černá | Černá |
| 1 | Modrá | Modrá |
| 2 | Zelená | Zelená |
| 3 | Modrozelená (azurová) | Modrozelená (azurová) |
| 4 | Červená | Červená |
| 5 | Fialová (purpurová) | Fialová (purpurová) |
| 6 | Hnědá | Hnědá |
| 7 | Světle šedá | Světle šedá |
| 8 | Tmavě šedá | *(pozadí podporuje kódy 0–7)* |
| 9 | Výrazná modrá | — |
| 10 | Výrazná zelená | — |
| 11 | Výrazná světle modrá | — |
| 12 | Výrazná červená | — |
| 13 | Výrazná fialová | — |
| 14 | Žlutá | — |
| 15 | Bílá | — |
| `+ 128` (`Blink`) | Totéž blikající | — |

### `TextMode(cislo)`

Nastavení textového režimu (rozlišení a barevnosti obrazovky):

| Příkaz | Režim |
| :--- | :--- |
| `TextMode(1);` | 40 × 25, barevný monitor (`C40`) |
| `TextMode(3);` | 80 × 25, barevný monitor (`C80`) |
| `TextMode(259);` | 80 sloupců × 50 řádků, barevný monitor (`C80 + Font8x8`) |

---

## 7. Matematické a pomocné funkce

| Funkce / příkaz | Význam | Příklad |
| :--- | :--- | :--- |
| `Abs(x)` | Absolutní hodnota čísla `x` | `Abs(-2.3) = 2.3` |
| `ArcTan(x)` | Inverzní funkce tangens (v radiánech) | `ArcTan(1)` |
| `Chr(x)` | Vrací znak z ASCII tabulky (`x` typu `Byte`) | `Chr(65) = 'A'` |
| `Cos(x)` | Kosinus úhlu `x` v radiánech | `Cos(0) = 1.0` |
| `Exit` | Okamžitě ukončí aktuální proceduru, funkci nebo hlavní program *(pro ukončení cyklu se v TP7 používá `Break`)* | `if a = 0 then Exit;` |
| `Exp(x)` | Exponenciální funkce $e^x$ | `Exp(1)` |
| `Frac(x)` | Vrací desetinnou část čísla | `Frac(12.369) = 0.369` |
| `Int(x)` | Vrací celou část čísla (jako `Real`, odsekne desetinnou část) | `Int(12.126) = 12.0` |
| `Ln(x)` | Přirozený logaritmus $\ln(x)$ | `Ln(Exp(1)) = 1.0` |
| `Odd(x)` | Vrací `True`, je-li celé číslo `x` liché, jinak `False` | `if Odd(x) then ...` |
| `Pi` | Konstanta $\pi \approx 3{,}1415926535897932385$ | `2 * Pi * r` |
| `Random(x)` | Vrací náhodné celé číslo v rozsahu `0 .. x - 1` (bez argumentu reálné číslo `0 <= r < 1`) | `Random(10)` |
| `Randomize` | Inicializuje generátor náhodných čísel | `Randomize;` |
| `Round(x)` | Zaokrouhlí reálné číslo na celé (`LongInt`) | `Round(2.5) = 3` |
| `Sin(x)` | Sinus úhlu `x` v radiánech | `Sin(Pi / 2) = 1.0` |
| `Sqr(x)` | Druhá mocnina $x^2$ | `Sqr(4) = 16` |
| `Sqrt(x)` | Druhá odmocnina $\sqrt{x}$ | `Sqrt(16) = 4.0` |
| `Trunc(x)` | Vrací celé číslo (odsekne desetinnou část) | `Trunc(12.9) = 12` |
| `Val(S, v, code)` | Převede řetězec `S` na číslo `v`; `code` (`Integer`) je `0` při úspěchu, jinak pozice chyby | `Val('123', v, code);` |
