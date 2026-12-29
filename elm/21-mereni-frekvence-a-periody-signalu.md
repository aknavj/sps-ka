# 21. Měření frekvence a periody signálu

> **Téma:** Základní pojmy, přehled metod měření frekvence (můstkové, analogové, osciloskopické, rezonanční, interferenční, číslicové, vlnovodné/vedením), zapojení a výpočty.

## Význam a základní vztahy

**Frekvence (kmitočet) $f$** a **perioda (doba kmitu) $T$** patří mezi **nejpřesněji měřitelné fyzikální veličiny** v elektrotechnice i metrologii vůbec (pomocí atomových cesiových hodin $\text{Cs-133}$ lze dosáhnout relativní nejistoty až řádu $10^{-15}$, v běžné laboratorní praxi s krystalovým oscilátorem $10^{-6}$ až $10^{-9}$).

Základní vztahy pro periodický signál:

$$f = \frac{1}{T} \qquad [\text{Hz} = \text{s}^{-1}], \qquad \omega = 2\pi f = \frac{2\pi}{T} \qquad [\text{rad}\cdot\text{s}^{-1}]$$

Pro elektromagnetickou vlnu v prostředí s fázovou rychlostí $v$ (ve vakuu $c \approx 3\cdot 10^8\,\text{m/s}$) souvisí frekvence s vlnovou délkou $\lambda$:

$$f = \frac{v}{\lambda}$$

---

## Přehled metod měření frekvence

Podle kmitočtového pásma a požadované přesnosti se používají tyto hlavní skupiny metod:

1. **Můstkové metody** – frekvenčně závislé můstky (nízké a akustické kmitočty, cca $20\,\text{Hz}$ až $20\,\text{kHz}$).
2. **Analogové metody** – jazýčkové, ferodynamické (poměrové) a kondenzátorové (impulzní) kmitočtoměry.
3. **Porovnávací (osciloskopické) metody** – Lissajousovy obrazce a modulovaná kruhová stopa.
4. **Interferenční (záznějové) metody** – směšování měřeného signálu s normálovým kmitočtem.
5. **Rezonanční metody** – absorpční a průchozí vlnoměry (vf a VKV pásmo).
6. **Číslicové metody** – univerzální elektronické čítače (nejběžnější a nejpřesnější současná metoda od zlomků $\text{Hz}$ až po desítky $\text{GHz}$ s předděličkou).
7. **Měření délky vlny na měřicím vedení** – stojaté vlnění na Lecherově vedení nebo štěrbinovém vlnovodu (VKV a mikrovlny).

---

## Můstkové metody

Pro měření frekvence jsou použitelné **všechny frekvenčně závislé střídavé můstky** a filtry typu pásmová zádrž (nulové obvody), jejichž podmínka rovnováhy explicitně obsahuje úhlovou frekvenci $\omega = 2\pi f$. V rovnováze (nulová výchylka nulového indikátoru `NI`) odečteme hodnotu frekvence z kalibrovaných prvků můstku. Můstkové metody vyžadují **čistý harmonický (sinusový) signál** – vyšší harmonické se totiž nevyváží a ruší dosažení ostré nuly.

### 1. Campbellův můstek

Využívá vzájemnou indukčnost $M_x$ a nastavitelný normálový kondenzátor $C_N$. Zapojení je třísvorkové (společný uzel primárního a sekundárního vinutí vzájemné indukčnosti s opačnou orientací počátků vinutí, kondenzátor $C_N$ zapojený do sériové větve se zdrojem a nulový indikátor `NI` připojený mezi sekundární vinutí a druhý pól kondenzátoru):

```text
          M_x (vzájemná indukčnost)
       o----•( L1 )    ( L2 )----o
       |                 •       |
    (~) U_x                      (NI)
       |                         |
       o----------||-------------o
                  C_N (laditelný)
```

Podmínka rovnováhy nastává tehdy, když se vzájemně vyruší indukované napětí ze vzájemné indukčnosti a úbytek napětí na kondenzátoru:

$$j\omega M_x \cdot I + \frac{1}{j\omega C_N} \cdot I = 0 \implies \omega^2 M_x C_N = 1$$

Z toho plyne měřená frekvence (resp. naopak vzájemná indukčnost při známé frekvenci):

$$f = \frac{1}{2\pi \sqrt{M_x \cdot C_N}}, \qquad M_x = \frac{1}{\omega^2 C_N}$$

### 2. Wienův můstek (Robinsonův můstek)

Klasický RC můstek používaný pro akustické kmitočty. Levou větev tvoří pevný odporový dělič $2R'$ a $R'$ (poměr $2:1$), pravou větev tvoří **sériová kombinace $R, C$** a **paralelní kombinace $R, C$** se spřaženým laděním obou rezistorů $R$ (nebo obou kondenzátorů $C$):

```text
               o--------[ 2R' ]--------o--------[ R ]--||--o  (sériové R, C)
               |                       |                C  |
        u_1    |                       |         u_2       |
               |                       o------(NI / u_2)---o
               |                       |                   |
               |                       |        +---[ R ]--+
               o--------[  R' ]--------o--------+          +---o (paralelní R, C)
                                                +----||----+
                                                      C
```

V rovnováze je výstupní napětí $u_2 = 0$ právě při rezonančním (nulovém) kmitočtu:

$$f_0 = \frac{1}{2\pi R C}$$

Výhodou Wienova můstku je snadné přelaďování v širokém poměru frekvencí (změnou $R$ v poměru $1:10$ se frekvence změní rovněž $1:10$, na rozdíl od LC obvodů s odmocninou).

### 3. Obvod dvojité T (Twin-T)

Jde o nesymetrický třísvorkový nulový RC článek (pásmovou zádrž), který má na rozdíl od Wienova můstku **společnou zem pro vstup $u_1$ i výstup $u_2$**. Skládá se ze dvou paralelně zapojených T-článků: horního kapacitního ($C$, $C$, svislý odpor $R/2$) a dolního odporového ($R$, $R$, svislá kapacita $2C$):

```text
            +------||------+------||------+
            |       C      |       C      |
            |              |              |
   u_1  o---+             [R/2]           +---o  u_2
            |              |              |
            +-----[ R ]----+-----[ R ]----+
                           |
                          === 2C
                           |
                          GND (společná zem pro u_1 i u_2)
```

Při přesném dodržení poměrů prvků ($R, R, R/2$ a $C, C, 2C$) má obvod nulový přenos ($u_2 = 0$) na kmitočtu:

$$f_0 = \frac{1}{2\pi R C}$$

Nevýhodou pro ruční přelaďování je nutnost současně spřaženě měnit tři prvky (např. tři potenciometry $R$, $R$ a $R/2$).

---

## Osciloskopické (porovnávací) metody

Osciloskopické metody fungují na principu **srovnávání měřené frekvence $f_x$ se známou normálovou frekvencí $f_N$** (z přesného generátoru) v režimu **X–Y** (vypnutá časová základna).

### 1. Metoda Lissajousových křivek

Na jeden vstup osciloskopu (např. X) přivedeme signál o známé frekvenci $f_x$ a na druhý vstup (Y) signál o frekvenci $f_y$ (jeden z nich je měřený, druhý normálový). Pokud je poměr frekvencí racionální číslo celých čísel, vytvoří se na stínítku **stacionární (stojící) Lissajousův obrazec**.

Poměr frekvencí určíme tak, že k obrazci vedeme vodorovnou tečnu (nebo přímku neprocházející průsečíky) a svislou tečnu a spočítáme počet dotykových bodů (resp. počet průsečíků $n_x$ se svislou osou / vodorovnou přímkou a $n_y$ s vodorovnou osou / svislou přímkou):

$$\frac{f_x}{f_y} = \frac{n_y}{n_x}$$

Kde:
- $n_y$ je počet průsečíků (nebo bodů dotyku) s **vodorovnou** přímkou (tj. kolikrát signál za periodu dosáhne maxima ve směru osy $x$, tedy kolik vln se vejde v ose $x$),
- $n_x$ je počet průsečíků (nebo bodů dotyku) se **svislou** přímkou.

*Příklad:* Křivka má 3 vlny ve vodorovném směru (protíná svislou osu/přímku $n_y = 2\times$, vodorovnou osu $n_x = 6\times$, tj. 3 vrcholy nahoře a 3 dole):

```text
  Lissajousova křivka (f_x : f_y = 1 : 3):       Modulovaná kruhová stopa (n = 3):

                 y ^                                          y ^
           .--.   .|.   .--.                                 .===.
          /    \ / | \ /    \                               /  |  \
       --+------+--+--+------+--> x                              |
          \    / \ | / \    /                            ---'----+----'---> x
           '--'   '|'   '--'                                \  |  /
                   |                                         '==='
       f_x : f_y = n_y : n_x = 2 : 6 = 1 : 3               f_M = f_N / 3
```

$$f_x : f_y = n_y : n_x = 2 : 6 = 1 : 3$$

Metoda je prakticky použitelná zhruba do poměru $1:10$ (u složitějších obrazců už nelze spolehlivě spočítat vrcholy). Pokud je obrazec mírně rozladěný, pomalu se otáčí – rychlost otáčení udává rozdíl frekvencí.

### 2. Modulovaná kruhová stopa (Z-modulace jasu)

Pro větší poměry kmitočtů (až $1:50$) se používá **kruhová časová základna s jasovou modulací (vstup Z)**:

- Signál nižší frekvence se pomocí fázovacího RC článku ($R = X_C$, posuv $90^\circ$) přivede na vstupy X a Y osciloskopu → na stínítku vznikne **kružnice**.
- Signál vyšší frekvence se přivede na **vstup jasové modulace Z** (Wehneltův válec) → kružnice se rozpadne na $n$ viditelných oblouků (teček/čárek) oddělených zatemněnými mezerami.

Pokud tvoří kružnici měřený signál $f_M$ (nižší) a vstup Z je modulován normálem $f_N$ (vyšší), platí při $n$ stojících segmentech (např. pro $n = 3$):

$$f_M = \frac{f_N}{n} = \frac{f_N}{3}$$

(V opačném zapojení, kdy normál $f_N$ tvoří kružnici a vyšší měřený kmitočet $f_x$ moduluje jas Z, platí $f_x = n \cdot f_N$.)

---

## Další metody měření frekvence

### Analogové kmitočtoměry

- **Jazýčkový (vibrační) kmitočtoměr:** Řada ocelových jazýčků s odstupňovaným vlastním mechanickým kmitočtem (např. po $0{,}5\,\text{Hz}$ v rozsahu $45\text{--}55\,\text{Hz}$) buzených elektromagnetem. Jazýček v rezonanci s měřenou frekvencí kmitá s největší amplitudou. Používá se jako rozváděčový přístroj pro kontrolu síťové frekvence $50\,\text{Hz}$.
- **Ferodynamický (poměrový) kmitočtoměr:** Poměrové měřicí ústrojí se dvěma cívkami (jedna v sérii s rezistorem, druhá s rezonančním LC obvodem); výchylka závisí na fázovém posuvu a tedy na frekvenci (nezávisí na velikosti napětí).
- **Kondenzátorový (impulzní / ručkový) kmitočtoměr:** Měřený signál se vytvaruje na obdélníkové impulzy konstantní amplitudy $U$, které v každé periodě nabíjejí a přes usměrňovač vybíjejí přesný kondenzátor $C$ do magnetoelektrického mikroampérmetru. Střední hodnota proudu je přímo úměrná frekvenci:
  $$I_{\text{stř}} = C \cdot U \cdot f$$

### Rezonanční metody (vlnoměry)

Používají se v pásmu vf a VKV ($100\,\text{kHz}$ až jednotky $\text{GHz}$). Základem je přesný přeladitelný LC rezonanční obvod (na mikrovlnách dutinový rezonátor) s kalibrovanou stupnicí kmitočtu a indikátorem rezonance (diodový detektor + mikroampérmetr).
- **Průchozí vlnoměr:** Indikuje maximum napětí na rezonančním obvodu při $f_x = f_r = \frac{1}{2\pi\sqrt{LC}}$.
- **Absorpční vlnoměr (grid-dip metr):** Indukčně se naváže na měřený oscilátor; při naladění na $f_x$ odebere vlnoměr energii a způsobí ostrý pokles (dip) proudu oscilátoru.

### Interferenční (záznějová) metoda

Měřený signál $f_x$ se ve směšovači sloučí s laditelným normálovým signálem $f_N$. Na výstupu dolní propusti vzniká rozdílový kmitočet (zázněj) $f_r = |f_x - f_N|$. Přelaďováním $f_N$ dosáhneme **nulového zázněje** ($f_r = 0$, slyšitelné ve sluchátkách nebo viditelné na ručkovém indikátoru), kdy platí $f_x = f_N$. Lze využít i vyšší harmonické normálu ($f_x = k \cdot f_N$).

### Číslicové metody (elektronické čítače)

Nejpřesnější a nejrozšířenější metoda. Základem je vysoce stabilní **krystalový oscilátor (časová základna)**, dělička frekvence (generující přesnou hradlovací dobu $T_h = 1\,\text{ms}, 10\,\text{ms}, 100\,\text{ms}, 1\,\text{s}, 10\,\text{s}$), vstupní tvarovací obvod (Schmittův klopný obvod), hradlo AND a dekadický čítač s displejem.

```mermaid
flowchart LR
    UX["Měřený signál u_x"] --> TO["Vstupní zesilovač + tvarovač"]
    TO --> AND["Hradlo AND"]
    XO["Krystalový oscilátor"] --> DEL["Dekadická dělička (T_h)"]
    DEL --> AND
    AND --> CIT["Dekadický čítač + paměť"]
    CIT --> DISP["Displej"]
```

Rozlišujeme tři režimy:
1. **Přímé měření frekvence (vhodné pro vyšší $f_x$):** Hradlo je otevřeno po přesnou dobu $T_h$ a čítají se periody měřeného signálu $N = f_x \cdot T_h$. Relativní kvantizační chyba je $\delta_k = \pm \frac{1}{N} = \pm \frac{1}{f_x T_h}$ (pro nízké frekvence roste!).
2. **Měření periody (vhodné pro nízké $f_x$, pod cca $1\,\text{kHz}$):** Vstupy hradla se prohodí – hradlo je otevřeno po dobu jedné (nebo $n$ – **víceperiodové měření**) periody měřeného signálu $T_x$ a čítají se rychlé hodinové impulzy $f_0$ z časové základny: $N = n \cdot T_x \cdot f_0$.
3. **Reciproční čítač:** Obsahuje dva čítače a mikroprocesor; měří přesný čas celého počtu period měřeného signálu (synchronizované hradlo) a dopočítává $f_x = \frac{N_x}{N_0} \cdot f_0$. Dosahuje konstantně vysokého rozlišení v celém kmitočtovém rozsahu.

**Chyby čítače:**
- **Chyba kvantizace ($\pm 1$ impulz):** způsobena nesynchronním otevíráním hradla vzhledem k čítaným impulzům.
- **Chyba časové základny:** stárnutí a teplotní nestabilita krystalu (řeší se termostatovaným krystalem OCXO nebo synchronizací GPS/Rubidium).
- **Spouštěcí chyba (trigger error):** šum na měřeném signálu způsobuje časový rozptyl při průchodu spouštěcí úrovní (významné zejména u měření periody pomalých sinusových signálů).

### Měření délky vlny na měřicím vedení

Pro velmi vysoké kmitočty a mikrovlny ($f > 100\,\text{MHz}$) se používá **Lecherovo (dvouvodičové) vedení** nebo koaxiální/vlnovodné **měřicí vedení se štěrbinou a posuvnou sondou**. Na vedení zakončeném zkratem nebo naprázdno vzniká **stojaté vlnění**. Posuvnou sondou vyhledáme dva sousední ostré uzly (minima) napětí, jejichž vzdálenost $l$ odpovídá polovině vlnové délky:

$$l = \frac{\lambda}{2} \implies \lambda = 2l \implies f = \frac{c}{2l}$$
