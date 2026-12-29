# 22. Měření fázového posuvu signálů

> **Téma:** Podmínky měření fázového posuvu, osciloskopické metody (časová metoda Y–t a metoda Lissajousovy elipsy X–Y), číslicové, poměrové a nepřímé metody měření fáze a účiníku.

## Podstata fázového posuvu

**Fázový posuv $\varphi$** vyjadřuje časové (úhlové) zpoždění nebo předbíhání jednoho harmonického (periodického) signálu vzhledem k druhému.

- Fázový posuv má smysl měřit **pouze mezi periodickými signály stejné frekvence** (nejčastěji harmonickými).
- Vyjadřuje se ve stupních ($0^\circ$ až $360^\circ$, resp. $-180^\circ$ až $+180^\circ$) nebo v radiánech ($0$ až $2\pi$).
- Pro dva harmonické signály $u_1(t) = U_{1m}\sin(\omega t)$ a $u_2(t) = U_{2m}\sin(\omega t + \varphi)$ odpovídá fázovému posuvu časový posun $\Delta t$:

$$\varphi = \omega \cdot \Delta t = 2\pi f \cdot \Delta t = 360^\circ \cdot \frac{\Delta t}{T}$$

- Pokud $\varphi > 0$, signál $u_2$ **předbíhá** signál $u_1$ (jeho průchod nulou a maximum nastává dříve).
- Pokud $\varphi < 0$, signál $u_2$ se za signálem $u_1$ **zpožďuje**.
- V silnoproudé elektrotechnice se často místo samotného úhlu $\varphi$ měří **účiník $\cos\varphi$** (kosínus fázového posuvu mezi napětím a proudem).

---

## Osciloskopické metody měření fázového posuvu

### 1. Časová metoda (dvoukanálový osciloskop v režimu Y–t)

Oba signály přivedeme na kanály CH1 a CH2 dvoukanálového (dvoupaprskového) osciloskopu. Časovou základnu synchronizujeme (spouštíme) vždy **pouze od jednoho (referenčního) kanálu** (např. CH1), nikoli v režimu *alternate trigger*!

Na stínítku osciloskopu odečteme (v dílcích stupnice nebo přímo kurzory):
- **$l_p$** – délku jedné celé periody $T$ (odpovídá $360^\circ$),
- **$l_\varphi$** – vodorovnou vzdálenost mezi stejnojmennými průchody nulou obou signálů (např. vzestupné průchody nulou, kde je strmost největší a odečet nejpřesnější).

```text
      u ^      u_1        u_2
        |    .---.      .---.
        |   /    :\    /     \
        +--/--+--:-\--/-------\------+---> t
        | |<-l_φ->| \/         \    /
        | |       | /\          '--'
        | |       |   '--'
        | |<-------- l_p --------->|
```

Z přímé úměry vyplývá:

$$\frac{\varphi}{360^\circ} = \frac{l_\varphi}{l_p} \implies \varphi = 360^\circ \cdot \frac{l_\varphi}{l_p}$$

**Praktický postup pro rychlý přímý odečet:**
Nastavíme proměnnou časovou základnu tak, aby jedna perioda $l_p$ zabírala přesně např. $9$ dílků ($1\ \text{dílek} = 40^\circ$) nebo $6$ dílků ($1\ \text{dílek} = 60^\circ$), případně půlperioda $180^\circ$ zabírala $9$ dílků ($1\ \text{dílek} = 20^\circ$).

**Výhody časové metody:**
- Ihned vidíme **smysl fázového posuvu** (který signál předbíhá – je na obrazovce vlevo – a který se zpožďuje).
- Použitelná i pro **neharmonické (obdélníkové, pilové) periodické signály**.
- Rozsah $0^\circ$ až $360^\circ$ bez nejednoznačnosti.

---

### 2. Metoda Lissajousova obrazce (režim X–Y)

Osciloskop přepneme do režimu **X–Y** (vypnutá časová základna). Referenční harmonický signál $u_1$ přivedeme na vodorovný vstup **X** a měřený signál $u_2$ (stejné frekvence) na svislý vstup **Y**. Oba signály mají společnou zem (pozor na uzemnění měřeného obvodu!).

```text
   Zapojení X–Y:                          Lissajousova elipsa na stínítku:

   u_2 o---------[ Y ]                                y ^
                 [OSC]---[ X ]---o u_1            y_m --+-------.
       o----+----[GND]----+------o                      |     /   \
            |             |                       y ----+----/     |
           GND           GND                            |   |      |
                                                 -------+---+------+---> x
                                                        |   |  x  x_m
                                                        |    \   /
                                                        +-----'-'
```

Na stínítku vznikne **Lissajousova elipsa** vystředěná do počátku souřadného systému $(0,0)$. Z rovnic $x(t) = x_m \sin(\omega t)$ a $y(t) = y_m \sin(\omega t + \varphi)$ plyne pro okamžik $t = 0$ (kdy $x = 0$), že $y(0) = y_m \sin\varphi$.

Z elipsy odečteme:
- **$y$** – poloviční úsek vyťatý elipsou na ose $y$ (vzdálenost průsečíku s osou $y$ od počátku), a **$y_m$** – maximální svislou výchylku elipsy (amplitudu v ose $y$),
- nebo analogicky **$x$** – úsek vyťatý na ose $x$, a **$x_m$** – maximální vodorovnou výchylku elipsy.

Fázový posuv se vypočítá podle vztahu:

$$\sin\varphi = \frac{x}{x_m} = \frac{y}{y_m} \implies \varphi = \arcsin\frac{x}{x_m} = \arcsin\frac{y}{y_m}$$

> **Praktický tip pro minimalizaci chyby vystředění:** V praxi měříme raději **celkovou vzdálenost** obou průsečíků na ose $y$ ($A = 2y$) a **celkovou výšku** elipsy ($B = 2y_m$). Tím se zcela eliminuje chyba z nepřesného nastavení počátku souřadnic:
> $$\varphi = \arcsin\frac{A}{B}$$

#### Tvar elipsy a určení kvadrantu

Funkce $\arcsin$ vrací hodnotu pouze z intervalu $\langle 0^\circ; 90^\circ \rangle$. Skutečný fázový posuv musíme určit podle **sklonu hlavní osy elipsy**:

| Fázový posuv $\varphi$ | Tvar obrazce na stínítku X–Y | Sklon hlavní osy |
| :---: | :--- | :--- |
| $0^\circ$ (nebo $360^\circ$) | Šikmá úsečka | 1. a 3. kvadrant ($/$) |
| $0^\circ < \varphi < 90^\circ$ (příp. $270^\circ < \varphi < 360^\circ$) | Šikmá elipsa ($\varphi = \arcsin\frac{y}{y_m}$) | 1. a 3. kvadrant ($/$) |
| $90^\circ$ (nebo $270^\circ$) | Svislá/vodorovná elipsa (při $x_m = y_m$ kružnice) | Osy rovnoběžné s X, Y |
| $90^\circ < \varphi < 180^\circ$ (příp. $180^\circ < \varphi < 270^\circ$) | Šikmá elipsa ($\varphi = 180^\circ - \arcsin\frac{y}{y_m}$) | 2. a 4. kvadrant ($\backslash$) |
| $180^\circ$ | Šikmá úsečka | 2. a 4. kvadrant ($\backslash$) |

**Nevýhody a omezení metody Lissajousovy elipsy:**
- Vyžaduje **čistě harmonické (sinusové) signály** – zkreslení deformuje elipsu.
- Z pouhého statického obrazce **nelze určit znaménko fázového posuvu** (zda jde o $+\varphi$ nebo $-\varphi$, tedy smysl obíhání paprsku po elipse). Smysl lze určit přidáním malého známého fázového posuvu (např. pomocným RC článkem) nebo krátkými jasovými impulzy na vstup Z.
- V okolí $\varphi \approx 90^\circ$ je $\sin\varphi$ velmi plochý a přesnost odečtu prudce klesá (nejlepší přesnost je v rozsahu $10^\circ$ až $70^\circ$).
- Vnitřní fázová chyba mezi X a Y zesilovačem osciloskopu se uplatňuje při vyšších kmitočtech (ověřuje se připojením stejného signálu na oba vstupy – musí vzniknout čistá úsečka).

---

## Další metody měření fázového posuvu

### 1. Číslicové fázoměry

Nejmodernější a nejpřesnější metoda (přesnost až $0{,}01^\circ$). Oba vstupní signály projdou zesilovači a **komparátory průchodu nulou** (tvarovači), čímž se odstraní vliv jejich rozdílných amplitud a převedou se na obdélníkové impulzy.

```mermaid
flowchart LR
    U1["Signál u_1"] --> K1["Komparátor 1 (průchod nulou)"]
    U2["Signál u_2"] --> K2["Komparátor 2 (průchod nulou)"]
    K1 --> RS["Klopný obvod RS / hradlo XOR"]
    K2 --> RS
    RS --> AND["Hradlo AND"]
    CLK["Generátor hodinových impulzů f_0"] --> AND
    AND --> CIT["Čítač + výpočet φ"]
```

- **Princip s klopným obvodem RS (rozsah $0^\circ\text{--}360^\circ$):** Vzestupná hrana signálu $u_1$ nastaví klopný obvod (`S = 1`), vzestupná hrana signálu $u_2$ jej vynuluje (`R = 1`). Šířka výstupního impulzu je rovna časovému posunu $\Delta t$.
- Čítač čítá rychlé hodinové impulzy $f_0$ během $\Delta t$ (počet $N_\varphi$) a během celé periody $T$ (počet $N_T$), případně po dobu $k$ period (průměrování):
  $$\varphi = 360^\circ \cdot \frac{N_\varphi}{N_T}$$
- **Analogová varianta (střídový fázoměr):** Impulzy z klopného obvodu RS (nebo hradla XOR pro rozsah $0^\circ\text{--}180^\circ$) o konstantní amplitudě se přivedou přes dolní propust na magnetoelektrický měřicí přístroj. Střední hodnota napětí je přímo úměrná fázovému posuvu $\varphi$.

### 2. Elektrodynamický / ferodynamický poměrový fázoměr ($\cos\varphi$-metr)

Používá se v silnoproudých sítích ($50\,\text{Hz}$) pro přímé měření účiníku $\cos\varphi$. Má pevnou proudovou cívku a dvě pevně zkřížené otočné napěťové cívky (bez direktivních pružin):
- jedna napěťová cívka je v sérii s **rezistorem $R$** (proud ve fázi s napětím),
- druhá napěťová cívka je v sérii s **tlumivkou $L$** (proud opožděný o $90^\circ$ za napětím).

Rovnovážná poloha otočného systému závisí pouze na fázovém posuvu $\varphi$ mezi proudem a napětím (nikoli na jejich velikostech). Stupnice je cejchována přímo v hodnotách $\cos\varphi$ (od $0{,}5\ \text{ind.}$ přes $1$ do $0{,}5\ \text{kap.}$).

### 3. Nepřímá metoda (voltmetr, ampérmetr, wattmetr)

V jednofázovém harmonickém obvodu změříme efektivní napětí $U$, efektivní proud $I$ a činný výkon $P$:

$$\cos\varphi = \frac{P}{U \cdot I} \implies \varphi = \arccos\frac{P}{U \cdot I}$$

Ve třífázové souměrné soustavě platí $\cos\varphi = \frac{P}{\sqrt{3} \cdot U \cdot I}$. Metoda neurčí znaménko posuvu (induktivní vs. kapacitní charakter zátěže) a u neharmonických signálů poskytuje pouze celkový účiník $\lambda$, nikoli fázový posuv základní harmonické.

### 4. Třívoltmetrová metoda (metoda součtu a rozdílu napětí)

Umožňuje změřit fázový posuv mezi dvěma napětími $U_1$ a $U_2$ (např. na dvou sériově zapojených prvcích) pomocí pouhých tří měření efektivního napětí: $U_1$, $U_2$ a jejich vektorového součtu $U$ (resp. rozdílu). Z kosinové věty pro fázorový trojúhelník platí:

$$U^2 = U_1^2 + U_2^2 + 2 U_1 U_2 \cos\varphi \implies \cos\varphi = \frac{U^2 - U_1^2 - U_2^2}{2 U_1 U_2}$$
