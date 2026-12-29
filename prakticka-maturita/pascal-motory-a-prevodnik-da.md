# PASCAL: Řízení motorů a generování průběhů přes port LPT

> **Téma:** Vzorové programy v Turbo Pascalu (knihovna `crt`) pro řízení stejnosměrného motoru, krokového motoru a generování průběhů přes paralelní port `LPT1` (`$378` = `888`). Podrobnosti o zapojení přípravků viz [Metodická příručka LPT](prirucka-paralelni-port-lpt.md).

---

## 1. Řízení stejnosměrného motoru přes D/A převodník (`Motor`)

Program ovládá stejnosměrný motor připojený k výkonovému bipolárnímu výstupu 8bitového D/A převodníku na `LPT1` (`$378`). Nulové napětí (zastavení motoru) odpovídá střední hodnotě **`128`** (`$80`). Klávesy `'0'`–`'9'` volí rychlost (`0` až `90`), klávesy `'+'` a `'-'` přepínají směr otáčení (`s = +1` / `s = -1`), klávesa `Esc` (`#27`) motor zastaví (`128`) a ukončí program.

```pascal
program Motor;

uses
  crt;

var
  r    : Word;
  klav : Char;
  s    : ShortInt;

begin
  r := 0;
  s := 1;
  WriteLn('Zadej cislo rychlosti motoru');
  repeat
    Port[$378] := 128 + s * r;
    klav := ReadKey;
    if klav = '0' then r := 0;
    if klav = '1' then r := 10;
    if klav = '2' then r := 2 * 10;
    if klav = '3' then r := 3 * 10;
    if klav = '4' then r := 4 * 10;
    if klav = '5' then r := 5 * 10;
    if klav = '6' then r := 6 * 10;
    if klav = '7' then r := 7 * 10;
    if klav = '8' then r := 8 * 10;
    if klav = '9' then r := 9 * 10;
    if klav = '+' then s := 1;
    if klav = '-' then s := -1;
  until klav = #27;
  Port[$378] := 128;
end.
```

---

## 2. Krokový motor – nejjednodušší čtyřtaktní řízení (`km01.pas`)

Jednoduché jednofázové čtyřtaktní řízení 1. krokového motoru (dolní 4 bity `D0`–`D3`, postupné spínání jedné fáze: `1 → 2 → 4 → 8`). Ukončení stiskem libovolné klávesy, po ukončení program vynuluje port (odpojí vinutí).

```pascal
{ Nejjednodussi toceni krokovym motorkem, 4-takt }

uses
  Crt;

const
  BA = $378;

begin
  WriteLn('Tocim motorkem. Ukonceni stiskem libovolne klavesy ');
  Port[BA] := 0;
  repeat
    Port[BA] := 1;
    Delay(10000);
    Port[BA] := 2;
    Delay(10000);
    Port[BA] := 4;
    Delay(10000);
    Port[BA] := 8;
    Delay(10000);
  until KeyPressed;
  Port[BA] := 0;
end.
```

> **Poznámka k hodnotám `Delay(...)`:** Hodnota `Delay(10000)` pochází z rychlých počítačů bez opravené knihovny `CRT` (tzv. „CRT bug“ v Turbo Pascalu 7 na procesorech nad 200 MHz, kde byla použita nekalibrovaná prodleva nebo upravená rutina s jednotkami v mikrosekundách). Při standardní kalibrované knihovně `CRT` (jednotka $1\text{ ms}$) odpovídá běžná rychlost krokového motoru hodnotám přibližně `Delay(5)` až `Delay(50)`.

---

## 3. Krokový motor – regulace rychlosti z klávesnice (`Motorekk`)

Ovládání 2. krokového motoru (horní 4 bity `D4`–`D7`: `$30`, `$60`, `$40`, `$C0`, `$90`) s možností plynulého zrychlování klávesou `'8'` (zkrácení prodlevy `x` o `5000`), zpomalování klávesou `'9'` (prodloužení `x` o `5000`) a ukončení klávesou `'0'`.

```pascal
program Motorekk;

uses
  crt;

var
  BA : Word;
  x  : Word;
  kl : Char;

begin
  ClrScr;
  BA := $378;
  x := 20000;
  WriteLn(x);
  repeat
    repeat
      Port[BA] := $30;
      Delay(x);
      Port[BA] := $60;
      Delay(x);
      Port[BA] := $40;
      Delay(x);
      Port[BA] := $C0;
      Delay(x);
      Port[BA] := $90;
      Delay(x);
    until KeyPressed;
    kl := ReadKey;
    if kl = '8' then
    begin
      x := x - 5000;
    end;
    if kl = '9' then
    begin
      x := x + 5000;
    end;
    WriteLn(x);
  until kl = '0';
end.
```

> **Poznámka:** Ve čtyřtaktním dvoufázovém řízení horních 4 bitů jsou standardní 4 kroky `$30` (`F1+F2`), `$60` (`F2+F3`), `$C0` (`F3+F4`), `$90` (`F4+F1`) — v kódu výše je mezi `$60` a `$C0` vložen navíc půlkrok `$40` (`F3`), což ale nebrání pootočení. Dále je vhodné hlídat podtečení proměnné `x : Word` (např. `if (kl = '8') and (x > 5000) then ...`).

---

## 4. Generování obdélníkového průběhu a test časování (`Prubehy`)

Níže jsou uvedeny dva krátké testovací programy:

1. **Generování obdélníkového signálu** na portu `$378` (střídání `255` a `0` se zpožděním `Delay(65000)` a prázdnou čekací smyčkou).
2. **Testovací smyčka pro měření doby trvání `Delay`** (výpis `START`, smyčka `20000 × Delay(50000)`, výpis `STOP`).

```pascal
{ 1. Generovani obdelnikoveho prubehu }
uses
  crt;

var
  klav : Char;
  n    : Word;
  i    : Word;

begin
  Write('Generovani prubehu');
  Write('Zadej frekvenci');
  ReadLn(n);
  repeat
    for i := 1 to 10000 do ;
    Port[$378] := 255;
    Delay(65000);
    Port[$378] := 0;
    Delay(65000);
  until KeyPressed;
end.
```

```pascal
{ 2. Testovaci program pro kalibraci Delay }
uses
  crt;

var
  i : Word;

begin
  WriteLn('START');
  for i := 1 to 20000 do
    Delay(50000);
  WriteLn('STOP');
end.
```

> **Technická poznámka:** V prvním programu je proměnná `n` načtena z klávesnice (`ReadLn(n)`), ale v samotném cyklu zatím není využita (používá se pevná konstanta `65000`). Pro komplexnější generování 7 průběhů (sinus, pila, trojúhelník, obdélník, lichoběžník) v Pascalu viz [kapitolu 12.3 příručky LPT](prirucka-paralelni-port-lpt.md#123-generování-průběhů-na-osciloskopu) a [souhrnné úlohy pro Pascal](dalsi-ulohy-a-poznamky.md#3-pascal--generování-průběhů-krokový-motor-displej-a-zvuk).
