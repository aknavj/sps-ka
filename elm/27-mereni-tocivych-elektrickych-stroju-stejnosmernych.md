# 27. Měření točivých elektrických strojů stejnosměrných

> **Téma:** Konstrukce stejnosměrných strojů (dynamo, motor), nastavení kartáčů do neutrální polohy, měření odporu vinutí, výkonu, charakteristiky naprázdno, zatěžovací a otáčkové charakteristiky a určení účinnosti.

## Stavba a rozdělení stejnosměrných strojů

Stejnosměrný točivý stroj může pracovat vratně buď jako **generátor (dynamo)** – přeměňuje mechanickou energii na stejnosměrnou elektrickou, nebo jako **stejnosměrný motor** – přeměňuje elektrickou energii na mechanickou.

### Základní části stroje

- **Stator** (pevná část): magnetický obvod (kostra) a buď **trvalý magnet** (u malých strojů), nebo **hlavní póly s budicím vinutím** (elektromagnet) a u větších strojů také **pomocné (komutační) póly** a kompenzační vinutí.
- **Rotor (kotva):** hřídel, složené dynamové plechy s drážkami, **vinutí kotvy (cívky)** a **komutátor** – mechanický usměrňovač/střídač složený z navzájem izolovaných **lamel z mědi nebo mosazi** (izolovaných slídou/mikanitem).
- **Sběrače (uhlíky / kartáče):** přitlačované pružinami v držácích na komutátor, přivádějí nebo odebírají stejnosměrný proud z rotující kotvy.

```text
           +---[ S ]---+   (severní pól statoru)
           |   _____   |
   uhlíky  |  /     \  |
   + o-----+-[  (o)  ]-+   rotor (kotva + komutátor s lamelami Cu/mosaz)
   u       |  \_____/  |
   - o-----+           |
           +---[ J ]---+   (jižní pól statoru)
```

### Rozdělení podle způsobu buzení

1. **S cizím buzením** – budicí vinutí je napájeno ze samostatného nezávislého stejnosměrného zdroje.
2. **Derivační (paralelní)** – budicí vinutí (mnoho závitů tenkého drátu, velký odpor) je připojeno paralelně ke kotvě.
3. **Sériové** – budicí vinutí (málo závitů silného drátu, malý odpor) je zapojeno v sérii s kotvou.
4. **Kompaundní (smíšené)** – kombinace derivačního i sériového budicího vinutí.

---

## Základní měření na stejnosměrných strojích (dynamo i motor)

### 1. Nastavení kartáčů do geometrické neutrální polohy

Správné nastavení kartáčů do **neutrální polohy** (osa kartáčů je kolmá na osu hlavních pólů, v níž je indukované napětí v komutované cívce nulové) je nutné pro **nejiskřivou komutaci** a maximální napětí dynama (resp. maximální moment motoru).

**Princip (induktivní metoda u stojícího stroje):**
Napětí mezi kartáči v neutrální poloze, indukované změnou magnetického toku ve vinutí kotvy stojícího stroje, se musí rovnat **nule** (protože magnetické toky procházející oběma polovinami kotvy jsou symetrické a jejich indukovaná napětí se přesně vyruší).

**Postup měření:**
1. Stroj stojí ($n = 0$). Na kartáče kotvy připojíme citlivý voltmetr (střídavý milivoltmetr nebo magnetoelektrický milivoltmetr s nulou uprostřed).
2. **Budicí vinutí připojíme na malé střídavé napětí `~ U`** (nebo k němu přes spínač připojujeme a odpojujeme stejnosměrný budicí proud – tzv. **rázová metoda**).
3. Pomalu **natáčíme brýlemi (držákem) kartáčů** tak dlouho, dokud na voltmetru nebude **nejmenší (nulová) výchylka**. V této poloze držák zajistíme.

*(Pozn.: U stejnosměrného motoru lze neutrální polohu zkontrolovat i za chodu – při správném nastavení má motor při shodném napětí a buzení **stejné otáčky** v obou směrech otáčení.)*

---

### 2. Měření odporu vinutí

- **Budicí vinutí (derivační / cizí):** má vyšší odpor (desítky až stovky $\Omega$) → měří se **Wheatstonovým můstkem** (nebo ohmmetrem / V–A metodou).
- **Vinutí kotvy a sériové budicí vinutí:** mají velmi malý odpor (zlomky $\Omega$) → měří se **Thomsonovým můstkem** nebo **V–A metodou** (stejnosměrným proudem; pozor na přechodový odpor kartáčů – odpor samotného vinutí kotvy se měří přiložením napěťových hrotů přímo na protilehlé lamely komutátoru, jinak změříme $R_k + R_{\text{kartáčů}}$).
- Změřené odpory se přepočítávají na provozní teplotu ($75\,^\circ\text{C}$).

---

### 3. Měření mechanického a elektrického výkonu

- **Mechanický výkon** (příkon u dynama, užitečný výkon na hřídeli u motoru):
  $$P_{\text{mech}} = M \cdot \omega = M \cdot \frac{2\pi n}{60} \qquad [\text{W}]$$
  kde $M$ $[\text{N}\cdot\text{m}]$ je krouticí moment a $n$ $[\text{min}^{-1}]$ jsou otáčky.
- **Elektrický výkon** (užitečný výkon $P_2$ u dynama, příkon $P_1$ u motoru):
  $$P_{\text{el}} = U_k \cdot I_k \qquad (\text{u dynama } P_2 = U_A \cdot I_A; \text{ u motoru s cizím buzením } P_1 = U_k I_k + U_b I_b)$$

---

### 4. Měření charakteristiky naprázdno dynama $U_0 = f(I_b)$

Charakteristika naprázdno udává závislost indukovaného (svorkového) napětí naprázdno $U_0$ na budicím proudu $I_b$ při **konstantních jmenovitých otáčkách $n = n_N = \text{konst.}$** a nezatížené kotvě ($I_k = 0$).

#### Zapojení pro cizí buzení vs. derivační (vlastní) buzení

**a) Cizí buzení** (nezávislý zdroj budicího proudu s regulačním reostatem $R_b$ a ampérmetrem `A`, na svorkách kotvy dynama `D` je jen voltmetr `V`):

```text
   + o----( A )----( budicí vinutí )----+       +-----(+)
                                        |       |
                                     [ R_b ]  ( D )   ( V )
                                        |       |
   - o----------------------------------+       +-----(-)
```

**b) Derivační (vlastní) buzení** (budicí větev s `A` a $R_b$ je napájena přímo ze svorek kotvy dynama `D`; pro samočinné nabuzení je nutná **remanentní indukce** v pólech a odpor budicího obvodu menší než kritický):

```text
            +----( A )----+---------o (+)
            |             |         |
       (budicí v.)      ( D )     ( V )
            |             |         |
         [ R_b ]          |         |
            +-------------+---------o (-)
```

#### Průběh charakteristiky naprázdno

- Křivka $U_0(I_b)$ má tvar **magnetizační křivky s hysterezí** (vzestupná větev při zvyšování $I_b$ od $0$ do $I_{b,\max}$ leží pod sestupnou větví při snižování $I_b$ zpět na $0$).
- Při $I_b = 0$ není napětí nulové, ale má hodnotu **remanentního napětí $U_r$** (důsledek zbytkové magnetické indukce $B_r$ v pólech).
- Při zvyšování $I_b$ se magnetický obvod postupně **nasycuje** (koleno křivky).

---

## Další charakteristiky a zkoušky ss strojů (doplnění učiva ELM)

### Charakteristiky dynama

- **Vnější (zatěžovací) charakteristika $U = f(I)$** při $n = \text{konst.}$ a $I_b = \text{konst.}$:
  - Svorkové napětí $U$ s rostoucím zatěžovacím proudem $I$ **klesá**:
    $$U = U_i - R_k \cdot I - \Delta U_{\text{kartáčů}}$$
    Kromě ohmického úbytku na kotvě $R_k I$ snižuje napětí také **reakce kotvy** (zeslabení hlavního pole příčným polem kotvy). U derivačního dynama je pokles strmější než u cizobuzeného (s poklesem $U$ navíc klesá i $I_b$), při zkratu klesne proud zpět na malou hodnotu.
- **Regulační charakteristika $I_b = f(I)$** při $n = \text{konst.}$ a $U = U_N = \text{konst.}$: Udává, o kolik je nutné zvyšovat budicí proud $I_b$ se zatížením, aby svorkové napětí zůstalo konstantní.

### Měření stejnosměrných motorů

Měří se při napájení jmenovitým napětím $U = U_N$ a postupném zatěžování hřídele **mechanickou, vířivou nebo elektrickou brzdou (kyvným dynamometrem)**, která umožňuje přesně měřit brzdný moment $M = F \cdot r$ (síla na rameni $r$).

1. **Otáčková (mechanická) charakteristika $n = f(M)$ a $n = f(I)$:**
   - **Derivační (cizobuzený) motor:** Má **tvrdou charakteristiku** – otáčky $n$ s rostoucím zatížením klesají jen nepatrně (o $3\text{--}8\,\%$), neboť tok $\Phi$ je téměř konstantní:
     $$n = \frac{U - R_k I}{c_e \Phi}$$
     *Pozor:* Nesmí se přerušit budicí obvod za chodu ($\Phi \to 0 \implies n \to \infty$, motor by se rozběhl do nebezpečných otáček!).
   - **Sériový motor:** Má **měkkou charakteristiku** – tok roste s proudem ($\Phi \propto I$), takže při rozběhu vyvine obrovský záběrný moment ($M \propto I^2$, ideální pro trakci – tramvaje, lokomotivy, startéry), ale otáčky se zátěží prudce klesají ($n \propto 1/I$). **Sériový motor nesmí běžet naprázdno** ($I \to 0 \implies n \to \infty$, nebezpečí roztržení kotvy!).
2. **Provozní charakteristiky motoru:** Závislosti $I, n, M, \eta = f(P_2)$ při $U = U_N$.

### Určení účinnosti ss stroje

- **Přímá metoda:** Měříme současně elektrický a mechanický výkon (dynamometrem / brzdou):
  - u motoru: $\eta = \frac{P_{\text{mech}}}{P_{\text{el}}} = \frac{M \cdot \omega}{U \cdot I}$,
  - u dynama: $\eta = \frac{P_{\text{el}}}{P_{\text{mech}}} = \frac{U \cdot I}{M \cdot \omega}$.
- **Nepřímá (ztrátová) metoda:** Sečtou se jednotlivé změřené a vypočtené ztráty:
  $$\sum \Delta P = \Delta P_{\text{Cu,kotvy}} + \Delta P_{\text{Cu,buzení}} + \Delta P_{\text{kartáčů}} + \Delta P_{\text{Fe}} + \Delta P_{\text{mech}} + \Delta P_{\text{dod}}$$
  kde ztráty na uhlíkových kartáčích jsou přibližně $\Delta P_{\text{kartáčů}} \approx 2\,\text{V} \cdot I_k$ a součet $\Delta P_{\text{Fe}} + \Delta P_{\text{mech}}$ se určí chodem stroje naprázdno jako motoru při jmenovitých otáčkách a napětí.

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/27-sken-01.jpg)
