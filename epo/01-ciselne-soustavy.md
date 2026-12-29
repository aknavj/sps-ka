# 1. Číselné soustavy

> **Téma:** Poziční číselné soustavy (BIN, OCT, DEC, HEX), převody mezi soustavami, binární aritmetika, zobrazení záporných a reálných čísel (doplňkový kód, IEEE 754) a speciální kódy (BCD, Grayův, ASCII).

Existuje mnoho typů číselných soustav, které mají svá pravidla zápisu i specifické využití v různých odvětvích vědy a techniky. Jednotlivé soustavy lze mezi sebou převádět a lze v nich provádět základní aritmetické operace ($+, -, \cdot, /$). V číslicové technice se navíc pro reprezentaci znaménkových, reálných i znakových dat používají speciální kódy (přímý, inverzní, doplňkový, kód s posunutou nulou, BCD, Grayův kód, ASCII a další).

---

## 1. Poziční číselné soustavy

V **pozičních číselných soustavách** závisí hodnota každé číslice na jejím symbolu a na jejím umístění (pozici, řádu) v čísle. Každé číslo $N$ v soustavě o základu $z$ (kde $z \in \mathbb{N}, z \ge 2$) lze vyjádřit polynomickým rozvojem:

$$N_z = \sum_{i=-k}^{n-1} c_i \cdot z^i = c_{n-1}z^{n-1} + \dots + c_1 z^1 + c_0 z^0 + c_{-1}z^{-1} + \dots + c_{-k}z^{-k}$$

kde $c_i \in \{0, 1, \dots, z-1\}$ jsou číslice dané soustavy a $z^i$ je **váha** $i$-té pozice.

### Základní soustavy ve výpočetní technice

- **BIN (binární / dvojková soustava, $z = 2$)** – používá pouze dva znaky: `0` a `1` (jeden **bit**). Má zásadní využití ve výpočetní a číslicové technice, protože dva logické stavy lze snadno a spolehlivě realizovat fyzikálně (např. dvě napěťové úrovně, sepnutý/rozepnutý tranzistor, směr magnetizace).
- **OCT (oktalová / osmičková soustava, $z = 8$)** – používá číslice `0` až `7`. Každá oktalová číslice odpovídá přesně 3 bitům ($2^3 = 8$). Používala se u starších počítačů a dodnes např. pro zápis oprávnění souborů v Unixu/Linuxu (`chmod 755`).
- **DEC (dekadická / desítková soustava, $z = 10$)** – používá číslice `0` až `9`. Běžně nejpoužívanější číselná soustava pro komunikaci s člověkem.
- **HEX (hexadecimální / šestnáctková soustava, $z = 16$)** – používá číslice `0` až `9` a písmena `A` (10), `B` (11), `C` (12), `D` (13), `E` (14), `F` (15). Každá hexadecimální číslice odpovídá přesně 4 bitům ($2^4 = 16$, tzv. *nibble* / tetráda) a 1 bajt (8 bitů) lze zapsat přesně dvěma hexadecimálními znaky (`00` až `FF`). Hojně se používá k přehlednému zápisu adres paměti, strojového kódu, barev (RGB) či MAC adres.

### Převodní tabulka (0–15)

| DEC ($z=10$) | BIN ($z=2$) | OCT ($z=8$) | HEX ($z=16$) |
| :---: | :---: | :---: | :---: |
| 0 | `0000` | 0 | `0` |
| 1 | `0001` | 1 | `1` |
| 2 | `0010` | 2 | `2` |
| 3 | `0011` | 3 | `3` |
| 4 | `0100` | 4 | `4` |
| 5 | `0101` | 5 | `5` |
| 6 | `0110` | 6 | `6` |
| 7 | `0111` | 7 | `7` |
| 8 | `1000` | 10 | `8` |
| 9 | `1001` | 11 | `9` |
| 10 | `1010` | 12 | `A` |
| 11 | `1011` | 13 | `B` |
| 12 | `1100` | 14 | `C` |
| 13 | `1101` | 15 | `D` |
| 14 | `1110` | 16 | `E` |
| 15 | `1111` | 17 | `F` |

---

## 2. Převody mezi číselnými soustavami

### Převod z desítkové soustavy do jiné soustavy (metoda dělení základem)

- **Celá část:** Číslo opakovaně celočíselně dělíme základem cílové soustavy $z$ a zapisujeme zbytky po dělení, dokud není podíl nulový. Výsledek čteme **od posledního zbytku k prvnímu** (zespoda nahoru).
- **Desetinná část:** Desetinnou část opakovaně násobíme základem $z$ a oddělujeme celé části součinu. Výsledek čteme **shora dolů**.

**Příklad:** Převod $45_{10}$ do BIN ($z = 2$):

| Dělení | Podíl | Zbytek |
| :---: | :---: | :---: |
| $45 : 2$ | 22 | **1** (LSB) |
| $22 : 2$ | 11 | **0** |
| $11 : 2$ | 5 | **1** |
| $5 : 2$ | 2 | **1** |
| $2 : 2$ | 1 | **0** |
| $1 : 2$ | 0 | **1** (MSB) |

Výsledek: $45_{10} = 101101_2$.

**Příklad desetinné části:** Převod $0{,}625_{10}$ do BIN:
- $0{,}625 \cdot 2 = \mathbf{1}{,}25$
- $0{,}25 \cdot 2 = \mathbf{0}{,}50$
- $0{,}50 \cdot 2 = \mathbf{1}{,}00$

Výsledek: $0{,}625_{10} = 0{,}101_2$.

### Převod z jiné soustavy do desítkové

1. **Rozvoj podle vah:** Každou číslici vynásobíme její vahou $z^i$ a součiny sečteme.
   - Příklad: $2\text{B}_{16} = 2 \cdot 16^1 + 11 \cdot 16^0 = 32 + 11 = 43_{10}$.
   - Příklad: $101101_2 = 1\cdot 32 + 0\cdot 16 + 1\cdot 8 + 1\cdot 4 + 0\cdot 2 + 1\cdot 1 = 45_{10}$.
2. **Hornerovo schéma:** Vhodné pro ruční i strojový výpočet bez výpočtu mocnin. Postupně od nejvyšší číslice násobíme mezivýsledek základem $z$ a přičítáme další číslici:

$$N_{10} = (\dots((c_{n-1} \cdot z + c_{n-2}) \cdot z + c_{n-3})\dots) \cdot z + c_0$$

- Příklad ($101101_2 \to \text{DEC}$):
  $$(((((1 \cdot 2 + 0) \cdot 2 + 1) \cdot 2 + 1) \cdot 2 + 0) \cdot 2 + 1) = 45_{10}$$

### Přímé převody BIN $\leftrightarrow$ OCT a BIN $\leftrightarrow$ HEX

Protože $8 = 2^3$ a $16 = 2^4$, převádíme přímo seskupováním bitů od řádové čárky (chybějící krajní bity doplníme nulami):

- **BIN $\leftrightarrow$ OCT (trojice bitů):**
  $$10110110_2 = \underbrace{010}_{2}\,\underbrace{110}_{6}\,\underbrace{110}_{6} = 266_8$$
- **BIN $\leftrightarrow$ HEX (čtveřice bitů):**
  $$10110110_2 = \underbrace{1011}_{\text{B}}\,\underbrace{0110}_{6} = \text{B}6_{16}$$

---

## 3. Binární aritmetika

### Sčítání v binární soustavě

Základní pravidla pro sčítání dvou bitů (s přenosem $C$ do vyššího řádu):

| Operace | Výsledek ($S$) | Přenos ($C$) |
| :---: | :---: | :---: |
| $0 + 0$ | `0` | `0` |
| $0 + 1$ | `1` | `0` |
| $1 + 0$ | `1` | `0` |
| $1 + 1$ | `0` | `1` |
| $1 + 1 + 1$ (s přenosem) | `1` | `1` |

**Příklad:** $13_{10} + 11_{10} = 24_{10}$

```text
  přenosy:  1 1 1 1
              0 1 1 0 1   (13)
          +   0 1 0 1 1   (11)
          -------------
              1 1 0 0 0   (24)
```

### Odčítání v binární soustavě

Základní pravidla pro odčítání ($0 - 0 = 0$, $1 - 0 = 1$, $1 - 1 = 0$, $0 - 1 = 1$ s výpůjčkou `1` z vyššího řádu).

```text
  výpůjčky:   1 1
              1 0 1 0 0   (20)
          -   0 0 1 1 1   (7)
          -------------
              0 1 1 0 1   (13)
```

V počítačích se však samostatný obvod pro odčítání zpravidla nerealizuje – odčítání se převádí na **sčítání s opačným číslem v doplňkovém kódu**: $A - B = A + (-B)$.

### Násobení a dělení

- Binární násobení probíhá obdobně jako v desítkové soustavě pomocí částečných součinů a sčítání (v procesoru pomocí posuvů a sčítání).
- Posun bitů o 1 pozici **vlevo** odpovídá násobení 2; posun o 1 pozici **vpravo** odpovídá celočíselnému dělení 2.

---

## 4. Zobrazení záporných čísel (kódy celých čísel)

V $n$-bitovém registru bez znaménka (unsigned) lze uložit čísla od $0$ do $2^n - 1$ (pro 8 bitů: $0$ až $255$). Pro vyjádření záporných čísel se nejvyšší bit (MSB) vyhradí jako **znaménkový bit** (`0` = kladné číslo, `1` = záporné číslo).

Pro demonstraci všech kódů použijeme **8bitový zápis čísel $+25_{10}$ a $-25_{10}$** (přičemž $25_{10} = 0001\,1001_2$):

### 1. Přímý kód (Sign-Magnitude)
- Nejvyšší bit určuje znaménko (`0` = $+$, `1` = $-$), zbývajících $n-1$ bitů představuje absolutní hodnotu čísla.
- **Příklad:**
  - $+25_{10} = \mathbf{0}001\,1001_{\text{PK}}$
  - $-25_{10} = \mathbf{1}001\,1001_{\text{PK}}$
- **Rozsah pro $n$ bitů:** $-(2^{n-1}-1)$ až $+(2^{n-1}-1)$ (pro 8 bitů: $-127$ až $+127$).
- **Nevýhody:** Existují dvě reprezentace nuly (`0000 0000` = $+0$ a `1000 0000` = $-0$) a aritmetické operace (sčítání čísel s různým znaménkem) vyžadují složitou řídicí logiku. Používá se např. pro zápis mantisy v IEEE 754.

### 2. Inverzní kód (jedničkový doplněk, One's Complement)
- Kladná čísla jsou stejná jako v přímém kódu.
- Záporné číslo vznikne **bitovou negací** všech bitů kladného čísla (včetně znaménkového).
- **Příklad:**
  - $+25_{10} = 0001\,1001_{\text{IK}}$
  - $-25_{10} = 1110\,0110_{\text{IK}}$
- **Rozsah:** $-(2^{n-1}-1)$ až $+(2^{n-1}-1)$ (pro 8 bitů: $-127$ až $+127$).
- **Nevýhody:** Stále existují dvě nuly (`0000 0000` a `1111 1111`) a při sčítání je nutný tzv. kruhový přenos (přičtení přenosu z MSB zpět do LSB).

### 3. Doplňkový kód (dvojkový doplněk, Two's Complement)
- Nejpoužívanější kód v dnešních procesorech.
- Kladná čísla mají znaménkový bit `0`.
- Záporné číslo vznikne **přičtením jedničky k inverznímu kódu** (tj. bitová negace $+ 1$). Matematicky pro $n$ bitů platí $-X \equiv 2^n - X$.
- **Příklad:**
  - $+25_{10} = 0001\,1001_{\text{DK}}$
  - Inverzní kód: $1110\,0110$
  - Přičteme `1`: $-25_{10} = 1110\,0111_{\text{DK}}$
- **Rozsah:** $-2^{n-1}$ až $+(2^{n-1}-1)$ (pro 8 bitů: **$-128$ až $+127$**).
- **Výhody:** Existuje **jediná nula** (`0000 0000`), sčítání i odčítání se provádí jediným obvodem (sčítačkou) bez ohledu na znaménko, přenos mimo 8. bit se zahodí.

**Příklad odčítání v 8bitovém doplňkovém kódu ($40 - 25 = 15$):**

```text
    +40 :   0 0 1 0 1 0 0 0
  + (-25):  1 1 1 0 0 1 1 1
  -------------------------
  (1)       0 0 0 0 1 1 1 1   = +15 (přenos z 8. bitu se ignoruje)
```

### 4. Kód s posunutou nulou (Excess-$K$ / Offset Binary)
- K hodnotě čísla se přičte pevná konstanta (posuv / *bias* $K$, typicky $2^{n-1}$ nebo $2^{n-1}-1$), takže celá stupnice se posune do nezáporných čísel.
- **Příklad (8bitový posuv $K = 128$):**
  - $-128 \to 0000\,0000$
  - $0 \to 1000\,0000$ (128)
  - $+25 \to 1001\,1001$ (153)
  - $-25 \to 0110\,0111$ (103)
- **Výhoda:** Přímé lexikografické porovnávání velikosti čísel. Používá se zejména pro uložení **exponentu** v normě IEEE 754 (posuv $127$ pro 8bitový exponent, $1023$ pro 11bitový exponent).

### Přehled 8bitové reprezentace čísel $+25$ a $-25$

| Kód | $+25_{10}$ | $-25_{10}$ | Rozsah (8 bitů) | Počet nul |
| :--- | :---: | :---: | :---: | :---: |
| Přímý kód | `0001 1001` | `1001 1001` | $-127$ až $+127$ | 2 |
| Inverzní kód | `0001 1001` | `1110 0110` | $-127$ až $+127$ | 2 |
| Doplňkový kód | `0001 1001` | `1110 0111` | $-128$ až $+127$ | 1 |
| Posunutá nula ($K=128$) | `1001 1001` | `0110 0111` | $-128$ až $+127$ | 1 |

---

## 5. Zobrazení reálných čísel

### Pevná řádová čárka (Fixed-Point)
- Poloha řádové čárky je v registru předem pevně dohodnuta (např. 16 bitů pro celou část a 16 bitů pro desetinnou část).
- **Výhody:** Rychlé a jednoduché aritmetické operace (využívá běžnou celočíselnou ALU), konstantní absolutní přesnost.
- **Nevýhody:** Malý rozsah zobrazitelných hodnot. Používá se v DSP procesorech, jednočipových mikropočítačích a finančních výpočtech.

### Pohyblivá řádová čárka (Floating-Point) – norma IEEE 754
Číslo je uloženo v semilogaritmickém (vědeckém) tvaru:

$$X = (-1)^S \cdot (1 + M) \cdot 2^{E - \text{bias}}$$

kde:
- $S$ je **znaménkový bit** (`0` = kladné, `1` = záporné),
- $E$ je **exponent** uložený v kódu s posunutou nulou (*bias*),
- $M$ je **zlomková část normalizované mantisy** (vedoucí jednička před desetinnou tečkou se neukládá – tzv. *skrytý bit*).

| Formát IEEE 754 | Celkem bitů | Znaménko ($S$) | Exponent ($E$) | Bias | Mantisa ($M$) | Přibližný rozsah |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| Jednoduchá přesnost (`float`) | 32 | 1 bit | 8 bitů | 127 | 23 bitů | $\pm 1{,}2 \cdot 10^{-38}$ až $\pm 3{,}4 \cdot 10^{38}$ |
| Dvojitá přesnost (`double`) | 64 | 1 bit | 11 bitů | 1023 | 52 bitů | $\pm 2{,}2 \cdot 10^{-308}$ až $\pm 1{,}8 \cdot 10^{308}$ |

**Příklad:** Zápis čísla $-12{,}5_{10}$ v 32bitovém formátu IEEE 754:
1. Znaménko záporné $\Rightarrow S = \mathbf{1}$.
2. Převod absolutní hodnoty do BIN: $12{,}5_{10} = 1100{,}1_2$.
3. Normalizace: $1100{,}1_2 = 1{,}1001_2 \cdot 2^3 \Rightarrow$ skutečný exponent je $3$, mantisa bez skryté jedničky je `1001000...0`.
4. Posunutý exponent: $E = 3 + 127 = 130_{10} = \mathbf{10000010}_2$.
5. Výsledný 32bitový tvar: `1 10000010 10010000000000000000000` (tj. `C1480000` v HEX).

Norma IEEE 754 definuje také speciální hodnoty: $\pm 0$, nekonečno ($\pm\infty$, když $E = 255, M = 0$), `NaN` (*Not a Number*, když $E = 255, M \neq 0$) a denormalizovaná čísla ($E = 0, M \neq 0$).

---

## 6. Speciální kódy v číslicové technice

### BCD kód (Binary Coded Decimal – 8421)
- Každá jednotlivá desítková číslice (`0`–`9`) se zakóduje samostatnou čtveřicí bitů (tetrádou) s vahami 8, 4, 2, 1.
- Kombinace `1010` až `1111` (10 až 15) jsou v BCD **neplatné (zakázané)**.
- **Příklad:** $295_{10} = \underbrace{0010}_{2}\;\underbrace{1001}_{9}\;\underbrace{0101}_{5}_{\text{BCD}}$.
- **Výhody a použití:** Snadný převod mezi DEC a BIN (zobrazování na 7segmentových displejích, hodiny reálného času RTC, kalkulačky, finanční systémy bez zaokrouhlovacích chyb desetinných zlomků).
- **Aritmetika v BCD:** Při binárním sečtení dvou BCD číslic, pokud je výsledek v tetrádě $> 9$ nebo nastal pomocný přenos (AC), provádí se **dekadická korekce přičtením 6** (`0110`) – v procesorech tomu slouží instrukce `DAA` / `DA A`.

### Grayův kód (zrcadlový cyklický kód)
- Nepoziční (resp. neváhový) binární kód, ve kterém se **každé dvě sousední hodnoty liší právě v jediném bitu** (Hammingova vzdálenost $H = 1$); platí to i cyklicky mezi poslední a první hodnotou.

| DEC | Přímý BIN | Grayův kód |
| :---: | :---: | :---: |
| 0 | `000` | `000` |
| 1 | `001` | `001` |
| 2 | `010` | `011` |
| 3 | `011` | `010` |
| 4 | `100` | `110` |
| 5 | `101` | `111` |
| 6 | `110` | `101` |
| 7 | `111` | `100` |

- **Převod BIN $\to$ Gray:** Nejvyšší bit se opíše, každý další bit vznikne operací XOR sousedních bitů binárního čísla ($G_i = B_{i+1} \oplus B_i$).
- **Použití:** Odstraňuje přechodové chyby (hazardy) při současné změně více bitů – využívá se v **optických a magnetických rotačních snímačích polohy (enkodérech)**, při přenosu čítačů mezi hodinovými doménami a pro uspořádání souřadnic v **Karnaughových mapách**.

### Kód ASCII (American Standard Code for Information Interchange)
- Základní standardní kód pro reprezentaci textových znaků v počítačích.
- **Základní ASCII je 7bitový** ($2^7 = 128$ znaků, kódy `0` až `127`, resp. `00h` až `7Fh`):
  - `0`–`31` (`00h`–`1Fh`) a `127` (`7Fh`): **řídicí znaky** (netisknutelné – např. `LF` = 10 nový řádek, `CR` = 13 návrat vozíku, `ESC` = 27, `DEL` = 127).
  - `32`–`126` (`20h`–`7Eh`): **tisknutelné znaky** – mezera (`32`), interpunkce, číslice `'0'`–`'9'` (`48`–`57`), velká písmena `'A'`–`'Z'` (`65`–`90`), malá písmena `'a'`–`'z'` (`97`–`122`, rozdíl oproti velkým je přesně $32 = 2^5$, tedy jediný bit).
- **8bitové rozšíření (128–255):** Kódové stránky pro národní abecedy včetně české diakritiky (např. `ISO-8859-2`, `Windows-1250`, `CP852`).
- **Moderní standard:** **Unicode** (nejčastěji v kódování **UTF-8**, které je pro prvních 128 znaků zpětně plně kompatibilní s ASCII).
