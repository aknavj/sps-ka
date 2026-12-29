# 28. Měření točivých elektrických strojů (synchronních)

> **Téma:** Princip a rozběh synchronních strojů (alternátor, synchronní motor, kompenzátor), měření odporu vinutí, charakteristiky naprázdno a nakrátko, synchronní reaktance, zatěžovací charakteristika (Mordeyovy V-křivky), fázování k síti a ztráty.

*(Poznámka: Rukopisný nadpis na skenu zní „Měření točivých elektrických strojů“, obsahem otázky jsou výhradně **synchronní točivé elektrické stroje** – navazující na otázku č. 27 stejnosměrné a č. 29 asynchronní stroje.)*

## Princip a vlastnosti synchronních strojů

**Synchronní stroj** je střídavý (nejčastěji třífázový) točivý stroj, jehož rotor se otáčí přesně **synchronními otáčkami $n_s$** shodnými s otáčkami točivého magnetického pole statoru (skluz $s = 0$):

$$n_s = \frac{60 \cdot f}{p} \qquad [\text{min}^{-1}]$$

kde $f$ je frekvence sítě (např. $50\,\text{Hz}$) a $p$ je počet pólových dvojic.

- **Stator (kotva):** Obsahuje **3 vzájemně prostorově posunutá vinutí** (o $120^\circ$ el.), zapojená do hvězdy ($Y$) nebo trojúhelníku ($\Delta$).
- **Rotor (induktor):** Obsahuje **1 stejnosměrné budicí vinutí** napájené přes dva sběrné kroužky (nebo bezkartáčovým budičem s rotujícími diodami), případně trvalé magnety.
- **Rozběh synchronního stroje:** Synchronní motor **nemá vlastní rozběhový moment** (točivé pole statoru probíhá kolem stojících pólů rotoru příliš rychle). Proto je pro jeho rozběh nebo pro měření alternátoru potřeba **pomocný asynchronní motor** (případně **rozběhová/tlumicí klec** vestavěná v pólových nástavcích rotoru, díky níž se stroj rozběhne asynchronně a těsně pod $n_s$ se po zapnutí buzení vtáhne do synchronismu).

---

## Základní měření na synchronních strojích

### 1. Měření odporu vinutí a kontrola spojení vinutí

- **Odpor vinutí:** Měří se stejnosměrným proudem (V–A metodou nebo můstkem) na všech **3 statorových vinutích** (kontroluje se jejich vzájemná symetrie) a na **1 rotorovém budicím vinutí**. Výsledky se přepočítávají na referenční teplotu $75\,^\circ\text{C}$.
- **Spojení statorového vinutí – $\Delta$ nebo $Y$:**
  - Poznámka z výuky uvádí známé pravidlo motorových přepínačů ($Y$ pro šetrný rozběh s nižším proudem, $\Delta$ pro trvalý chod).
  - *Odborné upřesnění pro synchronní alternátory:* U většiny třífázových synchronních generátorů se používá **spojení do hvězdy ($Y$)** s vyvedeným uzlem (umožňuje uzemnění uzlu, eliminuje oběhové proudy 3. harmonické uvnitř smyčky a izolace vinutí je namáhána jen fázovým napětím $U/\sqrt{3}$).
- Současně se měří **izolační odpor** všech vinutí proti kostře a mezi sebou (megaohmmetrem).

---

### 2. Charakteristika naprázdno $U_i = f(I_B)$

Měří se při **jmenovitých synchronních otáčkách $n = n_s = \text{konst.}$** a **rozpojeném statorovém vinutí** ($I_S = 0$). Stroj je poháněn pomocným motorem a postupně měníme budicí proud rotoru $I_B$ (od $0$ až cca po $1{,}2\text{--}1{,}3\,U_N$ a pak zpět k $0$).

```text
          U_i ^
              |               .-------  (sestupná větev)
              |            .-'  .-----  (vzestupná větev)
              |          .'   .'
              |        .'   .'
          U_r +------*'   .'  <-- remanentní napětí při I_B = 0
              |     '   .'
              +-------------------------> I_B
              0
```

- Závislost indukovaného (svorkového) napětí $U_i$ (resp. $U_0$) na budicím proudu $I_B$ má tvar **magnetizační křivky s hysterezí** (vzestupná a sestupná větev; pro výpočty se bere jejich střední křivka).
- **Bod $U_r$ (remanentní napětí):** Odpovídá **remanentní (zbytkové) indukci** – magnetický obvod stroje zůstává částečně zmagnetizován i po úplném odpojení budicího proudu ($I_B = 0$).
- Tečna k počáteční lineární části křivky se nazývá **vzduchová přímka** (charakterizuje odpor vzduchové mezery bez nasycení železa).

---

### 3. Charakteristika nakrátko $I_S = f(I_B)$

Všechny tři svorky statorového vinutí se **symetricky zkratují přes ampérmetry** ($U = 0$). Stroj se otáčí synchronními otáčkami $n = n_s$ a od nuly opatrně zvyšujeme budicí proud $I_B$ až do dosažení jmenovitého (příp. $1{,}2\,I_N$) statorového zkratového proudu $I_S = I_k$.

- Charakteristika nakrátko $I_k = f(I_B)$ je **přímka procházející počátkem** (protože demagnetizační reakce kotvy při čistě induktivním zkratovém proudu silně potlačuje výsledný magnetický tok, takže železo není nasyceno!).
- **Význam společného vyhodnocení měření naprázdno a nakrátko:**
  1. **Synchronní reaktance $X_d$ (resp. synchronní impedance $Z_s$):** Při shodném budicím proudu $I_B$ odečteme fázové napětí naprázdno $U_{0f}$ a zkratový proud $I_k$:
     $$Z_s \approx X_d = \frac{U_{0f}}{I_k}$$
  2. **Zkratový poměr $k_z$:** Poměr budicího proudu potřebného k dosažení $U_N$ naprázdno ($I_{B0}$) ku budicímu proudu potřebnému k dosažení $I_N$ nakrátko ($I_{Bk}$):
     $$k_z = \frac{I_{B0}}{I_{Bk}}$$

---

### 4. Zatěžovací charakteristika – V-křivky (Mordeyovy křivky)

**V-křivky** zobrazují závislost **statorového proudu $I_S$ na budicím proudu $I_B$** při konstantním napětí sítě $U = U_N = \text{konst.}$, konstantní frekvenci $f = \text{konst.}$ a **konstantním činném výkonu $P = \text{konst.}$** (např. křivky pro $P = 0$, $P = 0{,}5\,P_N$, $P = P_N$).

```text
          I_S ^
              |  cos φ = 0,8    cos φ = 1     cos φ = 0,8
              |  (podbuzený)     (minima)     (přebuzený)
              |     \               |               /
              |      \    \         |         /    /  <-- P = 0,5 P_N
              |       \    \        |        /    /
              |        \    '._     |     _.'    /    <-- P = 0 (naprázdno)
              |         \      '._  |  _.'      /
              |          '._      '.*.'      _.'
              +---------------------+---------------------> I_B
                                  I_BM
```

**Fyzikální význam V-křivek (pro synchronní motor připojený na pevnou síť):**
- **Minimum každé V-křivky ($I_{BM}$):** Stroj pracuje s **jednotkovým účiníkem ($\cos\varphi = 1$)** – ze sítě odebírá minimální proud (čistě činný, nulový jalový výkon $Q = 0$).
- **Levá větev ($I_B < I_{BM}$, stroj podbuzený):** Stroj má induktivní charakter ($\cos\varphi < 1$ ind.) – odebírá ze sítě magnetizační (indukční) jalový výkon. Při přílišném snížení $I_B$ ztratí synchronní moment a vypadne ze synchronismu (hranice stability).
- **Pravá větev ($I_B > I_{BM}$, stroj přebuzený):** Stroj má kapacitní charakter ($\cos\varphi < 1$ kap.) – **dodává do sítě jalový výkon** (kompenzuje indukční zátěže v síti!).
- **Synchronní kompenzátor:** Synchronní motor běžící naprázdno ($P \approx 0$) v přebuzeném stavu – slouží v energetických sítích ke zlepšování účiníku a regulaci napětí.

---

## Další měření a provozní zkoušky synchronních strojů (doplnění učiva ELM)

### Vnější a regulační charakteristika alternátoru

- **Vnější charakteristika $U = f(I_S)$** při $n = n_s$, $I_B = \text{konst.}$, $\cos\varphi = \text{konst.}$:
  - při **indukční zátěži** napětí $U$ s proudem prudce **klesá** (reakce kotvy působí demagnetizačně),
  - při **ohmické zátěži** napětí klesá mírněji,
  - při **kapacitní zátěži** napětí s proudem dokonce **roste** (reakce kotvy působí magnetizačně).
- **Regulační charakteristika $I_B = f(I_S)$** při $U = U_N = \text{konst.}$, $n = n_s$: Udává potřebný budicí proud pro udržení konstantního napětí při měnícím se zatížení a různém $\cos\varphi$.

### Fázování (přifázování) synchronního stroje k síti

Před připojením synchronního generátoru (alternátoru) paralelně k rozvodné síti musí být současně splněny **4 fázovací podmínky**:

1. **Stejná velikost napětí** generátoru a sítě ($U_G = U_{\text{sítě}}$) – kontroluje se dvojitým voltmetrem.
2. **Stejná frekvence** ($f_G = f_{\text{sítě}}$) – kontroluje se dvojitým kmitočtoměrem.
3. **Stejný sled fází** ($L_1, L_2, L_3$) – ověřuje se při montáži sledovačem fází.
4. **Nulový fázový posuv** ($\Delta\varphi = 0^\circ$) – kontroluje se **synchronoskopem** (ručka nahoře na nule) nebo **fázovacími žárovkami** (zapojení *na tmu* – všechny žárovky zhasnou v okamžiku shody fází, nebo *na točivé světlo*).

### Ztráty a účinnost synchronního stroje

Celkové ztráty zahrnují:
- ztráty v mědi statoru $\Delta P_{\text{Cu1}} = 3 R_1 I_S^2$,
- ztráty v budicím obvodu rotoru $\Delta P_{\text{Cu,b}} = U_B \cdot I_B$ (včetně ztrát v budiči a na kroužcích),
- ztráty v železe $\Delta P_{\text{Fe}}$ a mechanické/ventilační ztráty $\Delta P_{\text{mech}}$ (oddělují se měřením chodu naprázdno v závislosti na napětí),
- dodatečné ztráty při zatížení $\Delta P_{\text{dod}}$.

Účinnost se u velkých synchronních strojů stanovuje výhradně **nepřímou (ztrátovou) metodou**:

$$\eta = \frac{P_2}{P_2 + \sum \Delta P} \cdot 100\,\%$$

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/28-sken-01.jpg)
