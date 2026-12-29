# 3. Kombinační logické obvody

> **Téma:** Logické funkce dvou proměnných, Booleova algebra a De Morganovy zákony, minimalizace logických funkcí pomocí Karnaughovy mapy, schematické značky a úpravy logických hradel, základní integrované obvody řady 74xx a standardní kombinační obvody (sčítačky, dekodéry, kodéry, multiplexory, demultiplexory, komparátory).

**Kombinační logické obvody** jsou takové číslicové obvody, jejichž výstupní hodnoty v daném okamžiku závisí **pouze na okamžitých hodnotách vstupních proměnných** (nemají paměť ani vnitřní stav, na rozdíl od sekvenčních obvodů). V číslicové technice existuje mnoho typů logických funkcí, které se uplatňují v různých logických hradlech. Hradla jsou součástí větších celků, jako jsou různé integrované obvody, které slouží k sestavení složitějších kombinačních i sekvenčních obvodů.

---

## 1. Logické funkce dvou proměnných

Pro dvě vstupní binární proměnné $x, y$ existují $2^2 = 4$ vstupní kombinace a celkem $2^{2^2} = 16$ různých logických funkcí $f_0$ až $f_{15}$:

| č. ř. | $x$ | $y$ | $f_0$ | $f_1$ | $f_2$ | $f_3$ | $f_4$ | $f_5$ | $f_6$ | $f_7$ | $f_8$ | $f_9$ | $f_{10}$ | $f_{11}$ | $f_{12}$ | $f_{13}$ | $f_{14}$ | $f_{15}$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| 1 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 |
| 2 | 1 | 0 | 0 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 0 | 0 | 1 | 1 |
| 3 | 1 | 1 | 0 | 1 | 0 | 1 | 0 | 1 | 0 | 1 | 0 | 1 | 0 | 1 | 0 | 1 | 0 | 1 |

### Rozdělení 16 logických funkcí

1. **Funkce jedné proměnné ($x$ nebo $y$) a konstanty:**
   - $f_0 = 0$, $f_{15} = 1$ – **konstanty** (logická nula a logická jednička)
   - $f_3 = x$, $f_5 = y$ – **samy proměnné** (identita)
   - $f_{12} = \bar{x}$, $f_{10} = \bar{y}$ – **negace proměnné** (NOT)
2. **Dvě základní logické funkce dvou proměnných $x$ a $y$:**
   - $f_7 = x + y$ – **logický součet (disjunkce, OR)**
   - $f_1 = x \cdot y$ – **logický součin (konjunkce, AND)**
3. **Osm dalších funkcí dvou proměnných:**
   - $f_6 = \bar{x} \cdot y + x \cdot \bar{y}$ – **výlučný součet (nonekvivalence, XOR, $x \neq y$)**
   - $f_9 = \overline{f_6} = x \cdot y + \bar{x} \cdot \bar{y}$ – **ekvivalence (XNOR / NXOR, $x \equiv y$)**
   - $f_8 = \bar{x} \cdot \bar{y} = \overline{x + y}$ – **negace logického součtu (Peirceova funkce, NOR)**
   - $f_{14} = \bar{x} + \bar{y} = \overline{x \cdot y}$ – **negace logického součinu (Shefferova funkce, NAND)**
   - $f_2 = x \cdot \bar{y}$ – **inhibice**
   - $f_4 = \bar{x} \cdot y$ – **zpětná inhibice**
   - $f_{13} = \bar{x} + y$ – **implikace** ($x \Rightarrow y$)
   - $f_{11} = x + \bar{y}$ – **zpětná implikace** ($y \Rightarrow x$)

---

## 2. Booleova algebra a De Morganovy zákony

Pro algebraické úpravy a zjednodušování logických funkcí se využívá **Booleova algebra**:

| Zákon | Součtový tvar (OR) | Součinový tvar (AND) |
| :--- | :--- | :--- |
| **Komutativní** | $x + y = y + x$ | $x \cdot y = y \cdot x$ |
| **Asociativní** | $(x + y) + z = x + (y + z)$ | $(x \cdot y) \cdot z = x \cdot (y \cdot z)$ |
| **Distributivní** | $x + (y \cdot z) = (x + y) \cdot (x + z)$ | $x \cdot (y + z) = x \cdot y + x \cdot z$ |
| **Idempotence** | $x + x = x$ | $x \cdot x = x$ |
| **Absorpce** | $x + x \cdot y = x$ | $x \cdot (x + y) = x$ |
| **Neutrální a nulový prvek** | $x + 0 = x$, $x + 1 = 1$ | $x \cdot 1 = x$, $x \cdot 0 = 0$ |
| **Komplementarita** | $x + \bar{x} = 1$ | $x \cdot \bar{x} = 0$ |
| **Dvojitá negace** | $\overline{\bar{x}} = x$ | $\overline{\bar{x}} = x$ |

### De Morganovy zákony
Umožňují převádět logické součiny na součty a naopak, což je klíčové pro realizaci obvodů pouze z hradel NAND nebo NOR:

$$\overline{x \cdot y} = \bar{x} + \bar{y} \qquad \text{a} \qquad \overline{x + y} = \bar{x} \cdot \bar{y}$$

> **Funkční úplnost:** Samotná hradla **NAND** (nebo samotná hradla **NOR**) tvoří tzv. **funkčně úplný systém** – jakoukoli logickou funkci lze realizovat výhradně pomocí hradel NAND (nebo výhradně pomocí hradel NOR).

---

## 3. Minimalizace logických funkcí pomocí Karnaughovy mapy

Pro minimalizaci logických funkcí používáme tzv. **grafickou metodu Karnaughovy mapy (K-mapy)**, která je pro menší počet proměnných spolehlivější a přehlednější než algebraická metoda. Hodí se obvykle do 4 proměnných (např. $a, b, c, d$), případně do 5–6 proměnných.

### Postup minimalizace ve 4 krocích

1. **Zadání logické funkce:**
   - a) **pravdivostní tabulkou**,
   - b) **zkráceným součtovým zápisem** (indexy řádků s log. `1` – mintermy): např. $f(a,b,c,d) = \Sigma(0, 2, 5, 8, 9, 10, 11, 13)$,
   - c) **zkráceným součinovým zápisem** (indexy řádků s log. `0` – maxtermy): např. $f(a,b,c,d) = \Pi(1, 3, 4, 6, 7, 12, 14, 15)$.
2. **Zápis do Karnaughovy mapy:**
   - Existují dva nejběžnější způsoby označení mapy:
     - **a) Značení oblastí proměnných čarami po okrajích** (v každém políčku je v rohu číslo řádku tabulky $0$ až $15$).
     - **b) Značení souřadnic v Grayově kódu** (`00`, `01`, `11`, `10` pro dvojici `ab` i `cd`) – sousední políčka se vždy liší v jediné proměnné (včetně protějších okrajů mapy, která tvoří uzavřený torus).
3. **Vytváření smyček a vypsání minimalizované funkce:**
   - Sdružujeme sousední `1` (pro minimální disjunktní normální formu – MDNF) do obdélníkových smyček o velikosti mocniny dvou ($1, 2, 4, 8, 16$ políček).
   - Snažíme se vytvářet **co největší smyčky** (čím větší smyčka, tím jednodušší člen) a **co nejmenší počet smyček**, které pokryjí všechny `1` (jedničky se mohou překrývat).
   - U **neúplně zadaných funkcí** (obsahujících neurčité stavy `X` / *don't care*) můžeme stav `X` podle potřeby nahradit `1` pro zvětšení smyčky, nebo `0`, pokud jej nepotřebujeme.
4. **Sestavení logického obvodu** z hradel podle minimalizovaného výrazu.

### Řešený příklad minimalizace

Zadána je funkce 4 proměnných $f(a, b, c, d) = \Sigma(0, 2, 5, 8, 9, 10, 11, 13)$:

| č. ř. | $a$ | $b$ | $c$ | $d$ | $f$ | | č. ř. | $a$ | $b$ | $c$ | $d$ | $f$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **0** | 0 | 0 | 0 | 0 | **1** | | **8** | 1 | 0 | 0 | 0 | **1** |
| 1 | 0 | 0 | 0 | 1 | 0 | | **9** | 1 | 0 | 0 | 1 | **1** |
| **2** | 0 | 0 | 1 | 0 | **1** | | **10** | 1 | 0 | 1 | 0 | **1** |
| 3 | 0 | 0 | 1 | 1 | 0 | | **11** | 1 | 0 | 1 | 1 | **1** |
| 4 | 0 | 1 | 0 | 0 | 0 | | 12 | 1 | 1 | 0 | 0 | 0 |
| **5** | 0 | 1 | 0 | 1 | **1** | | **13** | 1 | 1 | 0 | 1 | **1** |
| 6 | 0 | 1 | 1 | 0 | 0 | | 14 | 1 | 1 | 1 | 0 | 0 |
| 7 | 0 | 1 | 1 | 1 | 0 | | 15 | 1 | 1 | 1 | 1 | 0 |

#### Zápis do Karnaughovy mapy (oba způsoby dávají totožný výsledek)

| $cd \setminus ab$ | `00` (0) | `01` (1) | `11` (3) | `10` (2) |
| :---: | :---: | :---: | :---: | :---: |
| **`00` (0)** | **1** *(0)* | 0 *(4)* | 0 *(12)* | **1** *(8)* |
| **`01` (1)** | 0 *(1)* | **1** *(5)* | **1** *(13)* | **1** *(9)* |
| **`11` (3)** | 0 *(3)* | 0 *(7)* | 0 *(15)* | **1** *(11)* |
| **`10` (2)** | **1** *(2)* | 0 *(6)* | 0 *(14)* | **1** *(10)* |

#### Nalezené smyčky a výsledná funkce

```text
                       a (sloupce 11, 10)
                     +-------------------+
            cd \ ab  | 00   01   11   10 |
            ---------+-------------------+
              00     |[1]   0    0  ([1])|  <-- smyčka 2: čtyři rohy {0,2,8,10} -> b̄·d̄
              01     | 0  <[1]  [1]> (1) |  <-- smyčka 3: dvojice {5,13}        -> b·c̄·d
              11     | 0    0    0   (1) |  <-- smyčka 1: sloupec {8,9,11,10}   -> a·b̄
              10     |[1]   0    0  ([1])|
            ---------+-------------------+
                           +--------+
                           b (sloupce 01, 11)
```

1. **Pravý sloupec** (políčka `8, 9, 11, 10` – čtveřice): nemění se $a=1, b=0 \Rightarrow \mathbf{a\bar{b}}$.
2. **Čtyři rohová pole** (políčka `0, 2, 8, 10` – cyklická čtveřice přes okraje): nemění se $b=0, d=0 \Rightarrow \mathbf{\bar{b}\bar{d}}$.
3. **Vnitřní dvojice** (políčka `5, 13`): nemění se $b=1, c=0, d=1 \Rightarrow \mathbf{b\bar{c}d}$.

Výsledná minimalizovaná funkce:

$$f(a, b, c, d) = a\bar{b} + \bar{b}\bar{d} + b\bar{c}d$$

---

## 4. Logická hradla, jejich úpravy a integrované obvody

### Schematické značky hradel (norma IEC / ČSN)

| Hradlo | Funkce | Značka (IEC) | Zápis |
| :--- | :--- | :---: | :--- |
| **OR** | Logický součet | `[ ≥1 ]` (zjednodušeně `1`) | $f = x + y$ |
| **AND** | Logický součin | `[ & ]` | $f = x \cdot y$ |
| **NOT** | Negace (invertor) | `[ 1 ]○` | $f = \bar{x}$ |
| **XOR** | Výlučný součet | `[ =1 ]` (nebo `≠`) | $f = x \oplus y$ |
| **NOR** | Negovaný součet | `[ ≥1 ]○` | $f = \overline{x + y}$ |
| **NAND** | Negovaný součin | `[ & ]○` | $f = \overline{x \cdot y}$ |
| **XNOR (NXOR)** | Ekvivalence | `[ =1 ]○` (nebo `=` s negací) | $f = \overline{x \oplus y}$ |

```text
    OR (+)          AND (·)          NOT (x̄)           XOR (≠)
  x --+---+       x --+---+                          x --+----+
      | ≥1|-- f       | & |-- f    x --+---+             | =1 |-- f
  y --+---+       y --+---+            | 1 |o-- x̄    y --+----+
                                       +---+

    NOR             NAND             XNOR (NXOR)
  x --+---+       x --+---+        x --+----+
      | ≥1|o-- f      | & |o-- f       | =1 |o-- f
  y --+---+       y --+---+        y --+----+
```

### Úpravy hradel

V praxi nemáme vždy k dispozici libovolný typ hradla nebo potřebný počet vstupů, proto hradla upravujeme:

```text
  1) NAND jako negátor (NOT):
       x --+--+---+               x ----+---+
           |  | & |o-- x̄                | & |o-- x̄
           +--+---+             "1" ----+---+

  2) NOR jako negátor (NOT):
       x --+--+---+               x ----+---+
           |  | ≥1|o-- x̄                | ≥1|o-- x̄
           +--+---+             "0" ----+---+

  3) Rozšíření vstupů (kaskádování – platí pro AND a OR, NEPLATÍ přímo pro NAND a NOR):
       x --+---+              x --+---+                  x --+---+              x --+---+
       y --| & |-- f   ===    y --| & |-+---+            y --| ≥1|-- f   ===    y --| ≥1|-+---+
       z --+---+                  +---+ | & |-- f        z --+---+                  +---+ | ≥1|-- f
                              z --------+---+                                   z --------+---+
```

1. **Hradlo NAND jako negátor (NOT):**
   - Spojíme oba vstupy dohromady: $\overline{x \cdot x} = \bar{x}$, **nebo**
   - přivedeme na druhý vstup trvale **log. `1`**: $\overline{x \cdot 1} = \bar{x}$.
2. **Hradlo NOR jako negátor (NOT):**
   - Spojíme oba vstupy dohromady: $\overline{x + x} = \bar{x}$, **nebo**
   - přivedeme na druhý vstup trvale **log. `0`**: $\overline{x + 0} = \bar{x}$.
3. **Rozšiřování počtu vstupů (kaskádování):**
   - **AND:** Dvě dvouvstupová hradla AND zapojená za sebou vytvoří třívstupové hradlo AND, protože platí asociativita $(x \cdot y) \cdot z = x \cdot y \cdot z$. **Neplatí přímo pro NAND!** ($\overline{(\overline{x \cdot y}) \cdot z} = x \cdot y + \bar{z} \neq \overline{x \cdot y \cdot z}$).
   - **OR:** Dvě dvouvstupová hradla OR zapojená za sebou vytvoří třívstupové hradlo OR, protože $(x + y) + z = x + y + z$. **Neplatí přímo pro NOR!**

### Základní logické integrované obvody řady 74xx

- **`7400`** – obsahuje **4× dvouvstupové hradlo NAND**, pouzdro 14 vývodů (DIP-14).
- **`7402`** – obsahuje **4× dvouvstupové hradlo NOR**, pouzdro 14 vývodů (DIP-14).
- **`7404`** – obsahuje **6× invertor NOT** (jednovstupové invertující hradlo), pouzdro 14 vývodů (DIP-14).
- *(Další běžné IO: `7408` = 4× AND, `7432` = 4× OR, `7486` = 4× XOR.)*

### Realizace obvodu pro minimalizovanou funkci z příkladu

Pro funkci $f(a,b,c,d) = a\bar{b} + \bar{b}\bar{d} + b\bar{c}d$ pomocí dvouvstupových hradel AND, OR a invertorů NOT potřebujeme:
- **3× NOT** pro vytvoření negovaných signálů $\bar{b}$, $\bar{c}$, $\bar{d}$,
- **4× dvouvstupové AND**:
  - 1. hradlo: $a \cdot \bar{b}$,
  - 2. hradlo: $\bar{b} \cdot \bar{d}$,
  - 3. a 4. hradlo v kaskádě (třívstupový AND): $(b \cdot \bar{c}) \cdot d$,
- **2× dvouvstupové OR** v kaskádě (třívstupový OR): $(a\bar{b} + \bar{b}\bar{d}) + b\bar{c}d = f$.

```text
  a   b   c   d     b̄   c̄   d̄
  |   |   |   |     |   |   |
  +---+---+---+-----+---+---+----+---+
  |   |   |   |     +-------+----| & |------+
  |   |   |   |     |   |   |    +---+      |      +---+
  |   |   |   |     |   |   |   (a·b̄)       +------|   |
  |   |   |   |     |   |   |                      | ≥1|----+
  |   |   |   |     +---+---+----+---+      +------|   |    |
  |   |   |   |     |   |   +----| & |------+      +---+    |
  |   |   |   |     |   |   |    +---+                      |      +---+
  |   |   |   |     |   |   |   (b̄·d̄)                       +------|   |
  |   |   |   |     |   |   |                                      | ≥1|--- f(a,b,c,d)
  |   +---+---+-----+---+---+----+---+                      +------|   |
  |   |   |   |     |   +---+----| & |----+---+             |      +---+
  |   |   |   |     |   |   |    +---+    | & |-------------+
  |   |   |   +-----+---+---+-------------|   |
  |   |   |   |     |   |   |    (b·c̄)    +---+
  |   |   |   |     |   |   |            (b·c̄·d)
  |   |   |   |     |   |   |
  |   +---+---+-[1]o+   |   |   (invertory NOT: b -> b̄, c -> c̄, d -> d̄)
  |       +---+---[1]o--+   |
  |           +-----[1]o----+
```

---

## 5. Standardní kombinační logické obvody

Ze základních hradel se sestavují typizované funkční bloky (MSI obvody), které tvoří základ aritmeticko-logických a řídicích jednotek počítačů.

### 1. Poloviční a úplná sčítačka (Half Adder / Full Adder)

#### Poloviční sčítačka (HA – Half Adder)
Sčítá dva jednobitové sčítance $A$ a $B$ bez vstupního přenosu. Má výstup součtu $S$ (*Sum*) a výstupního přenosu $C_{out}$ (*Carry*):

$$S = A \oplus B \qquad C_{out} = A \cdot B$$

| $A$ | $B$ | $S$ | $C_{out}$ |
| :---: | :---: | :---: | :---: |
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

#### Úplná sčítačka (FA – Full Adder)
Sčítá dva bity $A$, $B$ a navíc **vstupní přenos z nižšího řádu $C_{in}$** (lze ji sestavit ze dvou polovičních sčítaček a jednoho hradla OR):

$$S = A \oplus B \oplus C_{in} \qquad C_{out} = A \cdot B + C_{in} \cdot (A \oplus B)$$

| $A$ | $B$ | $C_{in}$ | $S$ | $C_{out}$ |
| :---: | :---: | :---: | :---: | :---: |
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

Zřetězením $n$ úplných sčítaček vznikne **$n$-bitová paralelní sčítačka** (např. 4bitová sčítačka `7483` / `74283`).

### 2. Dekodér a kodér

- **Dekodér (1 z $N$):** Převádí $n$-bitové binární číslo na vstupu na aktivaci právě jednoho z $2^n$ výstupů.
  - Příklady: dekodér 2 na 4 (`74139`), dekodér 3 na 8 (`74138`) – zásadní pro **adresování paměťových čipů** (generování signálu $\overline{\text{CS}}$).
  - Speciální dekodéry kódů: např. **BCD na 7segmentový displej** (`7447`, `7448`).
- **Kodér ($N$ na $n$):** Provádí opačnou funkci – z $2^n$ vstupů zakóduje číslo aktivního vstupu do $n$-bitového binárního slova.
  - V praxi se používá **prioritní kodér** (např. `74148` – 8 na 3), který při současné aktivaci více vstupů zakóduje vstup s nejvyšší prioritou (používá se např. v řadičích přerušení a klávesnicích).

### 3. Multiplexor (MUX) a demultiplexor (DEMUX)

- **Multiplexor (MUX – datový volič):** Funguje jako digitální přepínač. Z $2^n$ datových vstupů ($D_0 \dots D_{2^n-1}$) vybere na základě $n$ adresovacích (řídicích) vstupů ($S_0 \dots S_{n-1}$) právě **jeden vstup** a přivede jej na společný výstup $Y$.
  - Příklad pro MUX 4→1:
    $$Y = \bar{S}_1\bar{S}_0 D_0 + \bar{S}_1 S_0 D_1 + S_1\bar{S}_0 D_2 + S_1 S_0 D_3$$
  - IO: `74151` (8→1), `74153` (2× 4→1). Kromě přepínání dat lze MUX využít i k přímé realizaci libovolné logické funkce.
- **Demultiplexor (DEMUX – rozbočovač):** Opačná funkce k multiplexoru – přivádí **jeden datový vstup** na vybraný výstup z $2^n$ možných podle adresy na vstupech $S_0 \dots S_{n-1}$ (zpravidla se realizuje pomocí dekodéru s povolovacím vstupem Enable, např. `74138`, `74155`).

### 4. Komparátor (porovnávací obvod)

Porovnává dvě binární čísla $A$ a $B$ a na výstupech indikuje jejich vzájemný vztah: **$A > B$**, **$A = B$**, **$A < B$**.

- **1bitový komparátor:**
  - $A = B$: hradlo **XNOR** ($\overline{A \oplus B} = A \cdot B + \bar{A} \cdot \bar{B}$),
  - $A > B$: $A \cdot \bar{B}$,
  - $A < B$: $\bar{A} \cdot B$.
- **Vícebitové komparátory:** Např. 4bitový komparátor `7485`, který obsahuje i kaskádní vstupy pro porovnávání delších slov (8, 16 bitů).
