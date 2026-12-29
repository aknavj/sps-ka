# 4. Sekvenční obvody

> **Téma:** Analogově-impulzní a logické klopné obvody (RS, RST, D, JK, T, Master-Slave), asynchronní a synchronní čítače, registry a posuvné registry.

**Sekvenční logické obvody** jsou číslicové obvody, jejichž výstupní hodnota není určena pouze okamžitými hodnotami vstupních signálů, ale také **předchozími stavy obvodu** (obsahují paměťové prvky / zpětnou vazbu) a u některých typů rovněž **časem** (časovými konstantami RC).

Podle způsobu řízení přechodů rozlišujeme sekvenční obvody:
- **Asynchronní** – změna výstupního stavu nastává okamžitě po změně vstupního signálu.
- **Synchronní** – změna stavu je řízena společným hodinovým signálem (**CLK** – *Clock*), buď jeho úrovní (hladinové / *latch*), nebo hranou (hranové / *flip-flop*).

---

## 1. Analogově-impulzní klopné obvody

### Astabilní klopný obvod (AKO)

- Nemá **ani jeden stabilní stav**, neustále se sám překlápí mezi dvěma stavy (log. `1` a log. `0`).
- Používá se jako **generátor obdélníkových impulzů** (hodinový generátor, blikač).
- Lze jej sestavit z diskrétních součástek (2× tranzistor, 4× rezistor, 2× kondenzátor), z logických hradel (např. NOT nebo NAND), případně pomocí integrovaného časovače `NE555`.
- Periodu a střídu obdélníkového průběhu lze regulovat změnou hodnot časových konstant $\tau_1 = R_{B1}C_1$ a $\tau_2 = R_{B2}C_2$:

$$T \approx 0{,}693 \cdot (R_{B1}C_1 + R_{B2}C_2), \qquad f = \frac{1}{T}$$

#### Princip činnosti
Po připojení napájení $+5\text{ V}$ se vlivem výrobních tolerancí jeden z tranzistorů (např. $T_1$) otevře rychleji. Na jeho bázi je napětí $+0{,}7\text{ V}$ a na kolektoru téměř $0\text{ V}$. Nabitý vazební kondenzátor $C_1$ přenese prudký pokles napětí jako záporný impulz na bázi druhého tranzistoru $T_2$, čímž se $T_2$ spolehlivě uzavře a na jeho kolektoru (výstupu $Q$) je $+5\text{ V}$. Tento stav je však pouze dočasný – kondenzátor $C_1$ se začne přebíjet přes bázový rezistor $R_{B2}$ směrem k $+5\text{ V}$. Jakmile napětí na bázi $T_2$ dosáhne $+0{,}7\text{ V}$, tranzistor $T_2$ se otevře a přes druhý kondenzátor $C_2$ uzavře tranzistor $T_1$. Celý děj se periodicky opakuje.

#### Zapojení a časový průběh

```text
               +5 V
    +-------+-------+-------+
    |       |       |       |
  [Rc1]   [Rb1]   [Rb2]   [Rc2]
    |       |       |       |
    +---||--+   +---||------+---> Q (výstup)
    |   C1  \   /   C2      |
    |        \ /            |
    |         X             |
    |        / \            |
    |       /   \           |
    |  B1  /     \  B2      |
    C1----+       +----C2 (křížová RC vazba)
    T1                  T2
    E1                  E2
    |                   |
   GND                 GND

  Q:  +5 V  +-----+     +-----+     +-----+
            |     |     |     |     |     |
      0 V --+     +-----+     +-----+     +--
            |< T1 >|< T2 >|
            |<---- T ---->|
```

---

### Monostabilní klopný obvod (MKO)

- Má **pouze jeden stabilní stav**. Spouštěcím impulzem se dočasně překlopí do kvazistabilního (nestabilního) stavu a po uplynutí definované doby $t_p$ se sám vrátí zpět a čeká na další spouštěcí impulz.
- Výstupní impulz má konstantní šířku danou časovou konstantou RC ($t_p \approx 0{,}693 \cdot R_2 C$) a v době nestabilního stavu není klasický MKO citlivý na další spuštění (u *retriggerovatelných* MKO se časování prodlužuje).
- Použití: zpožďování impulzů, tvarování impulzů definované délky, potlačení zákmitů tlačítek.
- Tranzistorové zapojení je podobné AKO, avšak jeden vazební kondenzátor je nahrazen rezistorem (stejnosměrná vazba). Hradlové zapojení se sestavuje z hradel NOT, NAND nebo NOR (případně IO `74121`, `74123`, `NE555`).

#### Princip činnosti
V klidovém (stabilním) stavu teče proud bázovým rezistorem $R_2$ do báze $T_2$, takže $T_2$ je otevřen (na bázi $+0{,}7\text{ V}$, na kolektoru $0\text{ V}$). Nulové napětí z kolektoru $T_2$ přivedené přes vazební rezistor $R_1$ nestačí k otevření $T_1$, takže $T_1$ zůstává uzavřen (na kolektoru $+5\text{ V}$). Mezitím je kondenzátor $C$ nabit na napětí cca $+4{,}3\text{ V}$. Přivedením spouštěcího impulzu se $T_1$ otevře, napětí na jeho kolektoru klesne na $0\text{ V}$ a náboj z kondenzátoru $C$ přivede záporné napětí na bázi $T_2$, čímž se $T_2$ uzavře (začátek výstupního impulzu). Kondenzátor $C$ se poté vybíjí a přebíjí přes rezistor $R_2$; při dosažení $+0{,}7\text{ V}$ na bázi $T_2$ se $T_2$ opět otevře, uzavře $T_1$ a obvod se vrátí do stabilního stavu.

#### Časový průběh MKO

```text
  Spouštění:  __|¯|___________________|¯|______
                 :                     :
  Výstup Q:   ___|¯¯¯¯¯¯¯¯¯|___________|¯¯¯¯¯¯¯¯¯|___
                 |<-- tp ->|           |<-- tp ->|
```

---

### Bistabilní klopný obvod (BKO)

- Má **oba stavy stabilní** (log. `0` i log. `1`) – představuje základní **1bitovou paměťovou buňku**.
- Prvním spouštěcím impulzem se překlopí do druhého stavu a setrvá v něm libovolně dlouho (po dobu napájení), dokud jej další impulz nepřeklopí zpět.
- Tranzistorový BKO má obě zpětné vazby tvořeny rezistory (stejnosměrné vazby, bez časovacích kondenzátorů).

#### Princip činnosti
Po připojení napájení $+5\text{ V}$ se jeden z tranzistorů ($T_1$) otevře (báze $+0{,}7\text{ V}$, kolektor $0\text{ V}$). Nulové napětí na kolektoru $T_1$ nepustí přes $R_2$ proud do báze $T_2$, takže $T_2$ zůstává uzavřen (kolektor $+5\text{ V}$), což přes $R_1$ udržuje $T_1$ trvale otevřený. Spouštěcím impulzem do báze $T_2$ jej sepneme – jeho kolektor klesne na $0\text{ V}$ a přes $R_1$ uzavře $T_1$, čímž se obvod překlopí do druhého stabilního stavu. Impulzem do báze $T_1$ jej překlopíme zpět.

```text
  Vstup S (Set):   __|¯|_______________________
  Vstup R (Reset): ______________|¯|___________
  Výstup Q:        __|¯¯¯¯¯¯¯¯¯¯¯|_____________
```

---

### Schmittův klopný obvod (Schmitt Trigger)

- Zvláštní typ bistabilního (prahového) obvodu, který funguje jako **napěťový komparátor s hysterezí**.
- Má **dvě různá rozhodovací (prahová) napětí**:
  - horní prahové napětí $U_{T+}$ (pro přechod při rostoucím vstupním napětí),
  - dolní prahové napětí $U_{T-}$ (pro přechod při klesajícím vstupním napětí), přičemž $U_{T+} > U_{T-}$.
- Rozdíl $\Delta U_H = U_{T+} - U_{T-}$ nazýváme **napěťová hystereze**.
- **Použití:** Tvarování pomalu se měnících analogových nebo zašuměných signálů (např. sinusovka, mechanické spínače) na čistý obdélníkový signál se strmými hranami (např. IO `7414` – 6× invertor se Schmittovým vstupem).

#### Princip činnosti (tranzistorové zapojení se společným emitorovým rezistorem $R_E$)
Při nízkém vstupním napětí je první tranzistor $T_1$ uzavřen, na jeho kolektoru je napětí blízké napájecímu, proud teče odporovým děličem ($R_2, R_3, R_4$) do báze $T_2$, ten je otevřen a na jeho kolektoru (výstupu) je log. `0`. Překročí-li vstupní napětí horní prahovou hodnotu $U_{T+}$ (danou i úbytkem na společném emitorovém rezistoru $R_E$), otevře se $T_1$, napětí na jeho kolektoru poklesne, děličem $R_3, R_4$ klesne napětí na bázi $T_2$ a $T_2$ se uzavře – výstup skokově přejde do log. `1`. Protože $T_1$ a $T_2$ vedou přes společný rezistor $R_E$ různé proudy, klesne při zpětném poklesu vstupního napětí rozhodovací práh na nižší hodnotu $U_{T-}$, kdy se $T_1$ opět uzavře a $T_2$ otevře (výstup přejde do log. `0`).

```text
  U_in (zašuměný / sinus):       /\          /\
  U_T+ -----------------------/-+--+------/-+--+---
  U_T- ---------------------/---+----\--/---+----\-
                                :     :     :     :
  U_out (tvarovaný):      ______|¯¯¯¯¯|_____|¯¯¯¯¯|__
```

---

## 2. Logické klopné obvody (Flip-Flop a Latch)

### Klopný obvod RS a RST

- **RS (asynchronní):** Má dva vstupy: **S** (*Set* – nastavení výstupu $Q = 1$) a **R** (*Reset* – nulování výstupu $Q = 0$), a dva komplementární výstupy $Q$ a $\bar{Q}$.
- Lze jej sestavit ze dvou křížově zapojených hradel **NOR** (vstupy aktivní v log. `1`) nebo ze dvou hradel **NAND** (vstupy $\bar{S}, \bar{R}$ aktivní v log. `0`).

```text
  RS z hradel NOR (aktivní v 1):       RS z hradel NAND (aktivní v 0):

  R ---+----\                          S̄ ---+----\
       | NOR )o---+---> Q                   |NAND )o---+---> Q
     +-+----/     |                       +-+----/     |
     |            |                       |            |
     +----\  /----+                       +----\  /----+
           \/                                   \/
           /\                                   /\
     +----/  \----+                       +----/  \----+
     |            |                       |            |
     +-+----\     |                       +-+----\     |
       | NOR )o---+---> Q̄                   |NAND )o---+---> Q̄
  S ---+----/                          R̄ ---+----/
```

#### Pravdivostní tabulka RS (aktivní v 1, z hradel NOR)

| $S$ | $R$ | $Q_{n+1}$ | $\bar{Q}_{n+1}$ | Funkce |
| :---: | :---: | :---: | :---: | :--- |
| 0 | 0 | $Q_n$ | $\bar{Q}_n$ | **Paměť** (uchování předchozího stavu) |
| 0 | 1 | 0 | 1 | **Reset** (vynulování) |
| 1 | 0 | 1 | 0 | **Set** (nastavení) |
| 1 | 1 | 0 *(?)* | 0 *(?)* | **Zakázaný (neurčitý) stav** – narušena komplementarita $Q \neq \bar{Q}$ |

- **RST (taktovaný RS / synchronní RS):** Doplněn o třetí vstup – hodinový signál **T (CLK)** (pomocí dvou vstupních hradel AND/NAND). Při `CLK = 0` obvod drží předchozí stav bez ohledu na $R$ a $S$; při `CLK = 1` reaguje podle tabulky RS.

| CLK | $S$ | $R$ | $Q_{n+1}$ | Funkce |
| :---: | :---: | :---: | :---: | :--- |
| 0 | X | X | $Q_n$ | Paměť (blokováno) |
| 1 | 0 | 0 | $Q_n$ | Paměť |
| 1 | 0 | 1 | 0 | Reset |
| 1 | 1 | 0 | 1 | Set |
| 1 | 1 | 1 | ? | Zakázaný stav |

---

### Klopný obvod JK

- Nejuniverzálnější klopný obvod – **odstraňuje zakázaný stav** z obvodu RS díky zpětným vazbám z výstupů $Q$ a $\bar{Q}$ na vstupní hradla. Při $J = 1$ a $K = 1$ dochází k **překlopení (negaci) výstupu** (*toggle*).
- Klasické provedení **Master-Slave (MS)** se skládá ze dvou kaskádně zapojených obvodů RST:
  - **MASTER (hlavní)** – přebírá data ze vstupů $J, K$ při `CLK = 1` (vzestupná hrana / vysoká úroveň),
  - **SLAVE (pomocný)** – řízený negovaným hodinovým signálem $\overline{\text{CLK}}$ (přes hradlo NOT), přenáší stav z Masteru na výstupy $Q, \bar{Q}$ při `CLK = 0` (sestupná hrana). Tím se zamezí nekontrolovanému kmitání (hazardu *race-around*). Moderní IO (např. `74LS76`, `74HC109`) bývají přímo **hranově řízené**.

#### Pravdivostní tabulka JK (při aktivní hraně CLK)

| $J$ | $K$ | $Q_{n+1}$ | Funkce |
| :---: | :---: | :---: | :--- |
| 0 | 0 | $Q_n$ | **Paměť** (beze změny) |
| 0 | 1 | 0 | **Reset** (vynulování) |
| 1 | 0 | 1 | **Set** (nastavení) |
| 1 | 1 | $\bar{Q}_n$ | **Negace / překlopení (Toggle)** |

---

### Klopný obvod D (Data / Delay)

- Má **pouze jeden datový vstup $D$** a hodinový vstup **CLK**.
- Lze jej sestavit z obvodu RST (nebo JK) přidáním jednoho invertoru NOT mezi vstupy ($S = D$, $R = \bar{D}$), takže zakázaný stav nikdy nenastane.
- Při aktivní (typicky vzestupné ↑) hraně hodinového signálu přenese hodnotu ze vstupu $D$ na výstup $Q$ a uchová ji až do další hodinové hrany (IO např. `7474` – dvojitý D-KO).
- Použití: paměťové registry, posuvné registry, synchronizace signálů.

#### Pravdivostní tabulka D (hranově řízený ↑)

| CLK | $D$ | $Q_{n+1}$ | $\bar{Q}_{n+1}$ | Funkce |
| :---: | :---: | :---: | :---: | :--- |
| ↑ | 0 | 0 | 1 | Zápis `0` |
| ↑ | 1 | 1 | 0 | Zápis `1` |
| 0 / 1 / ↓ | X | $Q_n$ | $\bar{Q}_n$ | Paměť |

---

### Klopný obvod T (Toggle)

- Má jediný vstup $T$ a hodinový vstup **CLK**.
- Vznikne z **JK klopného obvodu** spojením vstupů $J = K = T$ (nebo pro trvalé dělení $J = K = 1$), případně z **D klopného obvodu** připojením zpětné vazby $\bar{Q} \to D$.
- Při $T = 1$ změní svůj výstupní stav při každé aktivní hraně hodinového signálu – slouží jako **dělič kmitočtu dvěma** ($f_{\text{out}} = f_{\text{in}} / 2$).

#### Pravdivostní tabulka T (hranově řízený ↑)

| $T$ | $Q_{n+1}$ | Funkce |
| :---: | :---: | :--- |
| 0 | $Q_n$ | Paměť |
| 1 | $\bar{Q}_n$ | Překlopení (dělení 2) |

---

## 3. Čítače

**Čítače** jsou sekvenční obvody sloužící k počítání vstupních impulzů a k dělení kmitočtu. Skládají se z části **sekvenční** (soustava klopných obvodů – paměť aktuálního stavu) a části **kombinační** (dekódování stavů, řízení směru, zkracování modulu, řízení přenosů).

### Rozdělení čítačů
- **Podle způsobu taktování:** asynchronní (postupné překlápění) a synchronní (současné překlápění).
- **Podle směru čítání:** dopředné ($+1$, nahoru), zpětné ($-1$, dolů) a obousměrné ($\pm 1$, reverzní).
- **Podle kódu a modulu:** binární (plný modul $M = 2^n$), dekadické (BCD, $M = 10$), se zkráceným modulem ($M < 2^n$).
- **Podle technologie a rychlosti:** např. CMOS (desítky MHz), TTL (desítky až stovky MHz), ECL (až jednotky GHz).
- **Typické integrované obvody:** `7490` (dekadický asynchronní čítač), `7493` (4bitový binární asynchronní čítač), `74161`/`74163` (4bitový synchronní binární čítač), `74190`/`74192` (obousměrné čítače). Často se doplňují o dekodéry pro 7segmentové displeje (`7447`).

---

### Asynchronní čítač (Ripple Counter)

- Pouze první klopný obvod je taktován vstupním hodinovým signálem `CLK`. Každý další stupeň je taktován z výstupu předchozího stupně.
- **Výhody:** Velmi jednoduchý návrh a zapojení.
- **Nevýhody:** **Kumulace zpoždění** (každý stupeň přidá zpoždění $t_{pd}$, celkové zpoždění pro $n$ bitů je $n \cdot t_{pd}$), což omezuje maximální pracovní kmitočet a při přechodech vytváří krátké falešné mezistavy (hazardy). Reaguje i na parazitní impulzy na vstupu.
- **Směr čítání:** U JK klopných obvodů reagujících na sestupnou hranu vznikne při propojení výstupu $Q \to \text{CLK}$ dalšího stupně **čítač nahoru** ($+1$) a při propojení $\bar{Q} \to \text{CLK}$ **čítač dolů** ($-1$). U D-KO reagujících na vzestupnou hranu je to naopak ($\bar{Q} \to \text{CLK}$ čítá nahoru, $Q \to \text{CLK}$ čítá dolů).

#### Blokové schéma 3bitového asynchronního čítače (dělič 8, modul $M = 8$)

```text
  CLK ---->[> CLK  Q0 ]----+---->[> CLK  Q1 ]----+---->[> CLK  Q2 ]---> Q2 (f/8)
           [  JK0     ]    |     [  JK1     ]    |     [  JK2     ]
  "1" ---->[J,K       ]    | "1">[J,K       ]    | "1">[J,K       ]
                           |                     |
                           +---> Q0 (f/2)        +---> Q1 (f/4)
```

#### Děliče kmitočtu a zkracování modulu čítače
- Každý stupeň binárního čítače dělí kmitočet dvěma; $n$-bitový čítač má přirozený modul $M = 2^n$ (dělí kmitočet $2^n$-krát).
- **Zkrácení modulu** na libovolnou hodnotu $M < 2^n$ (např. dekadický čítač $M = 10$ ze 4bitového čítače s $2^4 = 16$ stavy) se provede přidáním dekódovacího hradla (**NAND** / **AND**), které rozpozná první nežádoucí stav (pro $M = 10$ je to binárně `1010`, tedy $Q_3 = 1$ a $Q_1 = 1$) a okamžitě aktivuje asynchronní nulovací vstupy $\overline{R}$ všech klopných obvodů. Čítač tak projde stavy `0000` až `1001` (0–9) a při 10. impulzu se ihned vynuluje zpět na `0000`.

---

### Synchronní čítač

- **Všechny klopné obvody jsou taktovány současně** ze společného hodinového signálu `CLK`.
- Obvykle se realizuje pomocí JK (nebo D/T) klopných obvodů a kombinační logiky (hradla AND), která v předstihu připravuje vstupy $J, K$ pro další krok tak, aby se $i$-tý stupeň překlopil pouze tehdy, jsou-li všechny nižší stupně ve stavu `1`.
- **Výhody:** Všechny výstupy se mění **současně** (minimální zpoždění rovné zpoždění jediného stupně, nezávisí na počtu bitů), vysoká pracovní frekvence, nevznikají falešné přechodové stavy mezi hodinovými hranami.
- **Nevýhody:** Složitější kombinační zapojení a větší zatížení hodinového vstupu.
- Existuje provedení se **sériovým přenosem** (řetězec dvouvstupových hradel AND – jednodušší, ale mírně pomalejší při více bitech) a s **paralelním přenosem** (vícevstupová hradla AND přímo z výstupů všech nižších stupňů – nejrychlejší).

#### Blokové schéma 3bitového synchronního čítače (paralelní přenos)

```text
  "1" ----+---------------------->[J0,K0  Q0 ]---+-------+---> Q0
          |                       [          ]   |       |
          |  +------------------->[> CLK     ]   |       |
          |  |                                   |       |
          |  |                    [J1,K1  Q1 ]<--+       |
          |  |                    [          ]---+---+   |---> Q1
          |  +------------------->[> CLK     ]   |   |   |
          |  |                                   |   v   v
          |  |                    [J2,K2  Q2 ]<---[ AND  ]
          |  |                    [          ]---------------> Q2
  CLK ----+--+------------------->[> CLK     ]
```

#### Srovnání asynchronního a synchronního čítače

| Vlastnost | Asynchronní čítač | Synchronní čítač |
| :--- | :--- | :--- |
| **Taktování** | Postupné ($Q_{i-1} \to \text{CLK}_i$) | Společný signál `CLK` pro všechny stupně |
| **Zpoždění** | Kumuluje se ($n \cdot t_{pd}$) | Konstantní ($1 \cdot t_{pd}$) |
| **Maximální kmitočet** | Nižší (klesá s počtem bitů) | Vysoký |
| **Přechodové stavy (hazardy)** | Mohou vznikat při dekódování | Nevznikají (současná změna výstupů) |
| **Složitost zapojení** | Velmi jednoduché | Složitější (přídavná kombinační logika) |

---

## 4. Registry a posuvné registry

**Registr** je synchronní sekvenční obvod složený z $n$ klopných obvodů (nejčastěji typu **D** nebo **JK**), který slouží k uložení $n$-bitového slova a u posuvných registrů k **posouvání bitů** při každém hodinovém impulzu (vpravo, vlevo, obousměrně nebo cyklicky).

### 4 základní typy posuvných registrů

Podle způsobu zápisu (vstupu) a čtení (výstupu) dat rozlišujeme čtyři typy:

| Zkratka | Název | Popis a typické použití |
| :--- | :--- | :--- |
| **SISO** | *Serial-In, Serial-Out* | Sériový vstup, sériový výstup – zpožďovací linka pro digitální signály |
| **SIPO** | *Serial-In, Parallel-Out* | Sériový vstup, paralelní výstup – převod sériových dat na paralelní (příjem ze sériové linky, rozšiřování I/O výstupů, např. `74164`, `74595`) |
| **PISO** | *Parallel-In, Serial-Out* | Paralelní vstup, sériový výstup – převod paralelních dat na sériová (vysílání po sériové lince, čtení mnoha tlačítek, např. `74165`) |
| **PIPO** | *Parallel-In, Parallel-Out* | Paralelní vstup, paralelní výstup – záchytný (vyrovnávací) registr, dočasné uložení slova (např. `74173`, `74374`) |

*(Univerzální obousměrné posuvné registry umí kombinovat všechny režimy – např. 4bitový `74194`, 5bitový `7496`, 8bitový jednosměrný `74164` a 8bitový univerzální reverzní `74198`.)*

### Zapojení 4bitového posuvného registru vpravo (SIPO z D-KO)

```text
  Data_in ---> [ D0  Q0 ]--+--> [ D1  Q1 ]--+--> [ D2  Q2 ]--+--> [ D3  Q3 ]---> Q3 (Serial Out)
               [ > CLK  ]  |    [ > CLK  ]  |    [ > CLK  ]  |    [ > CLK  ]
                   ^       |        ^       |        ^       |        ^
  CLK -------------+-------+--------+-------+--------+-------+--------+
                           |                |                |
                           v                v                v
                           Q0               Q1               Q2
```

### Tabulka posuvů (sériový zápis slova `1011` od LSB zleva doprava)

Předpokládáme počáteční vynulovaný stav `0000` a postupný příchod bitů `1`, `1`, `0`, `1` na vstup `Data_in`:

| Hodinový impulz | `Data_in` | $Q_0$ | $Q_1$ | $Q_2$ | $Q_3$ | Poznámka |
| :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| Výchozí (Reset) | – | 0 | 0 | 0 | 0 | Vynulováno |
| 1. impulz ↑ | `1` | **1** | 0 | 0 | 0 | Zapsán 1. bit |
| 2. impulz ↑ | `1` | **1** | **1** | 0 | 0 | Posun vpravo |
| 3. impulz ↑ | `0` | **0** | **1** | **1** | 0 | Posun vpravo |
| 4. impulz ↑ | `1` | **1** | **0** | **1** | **1** | Celé slovo `1011` je uloženo paralelně na $Q_0 \dots Q_3$ |

*(Při cyklickém propojení výstupu $Q_3$ zpět na vstup $D_0$ vzniká **kruhový čítač**, při propojení $\bar{Q}_3 \to D_0$ vzniká **Johnsonův čítač** s $2n$ stavy.)*
