# 2. Analogové měřicí soustavy

> **Téma:** Princip, konstrukce, vlastnosti a použití základních elektromechanických měřicích soustav – magnetoelektrická, elektromagnetická, elektrodynamická, indukční, rezonanční, termoelektrická a doplňkové soustavy; tvorba momentů a značení na stupnici.

---

## Obecný princip ručkového měřicího ústrojí

Analogové (ručkové) měřicí přístroje převádějí elektrickou veličinu na úhlovou výchylku $\alpha$ otočného systému s ukazatelem (ručkou) nad stupnicí. Na pohyblivou část působí v průběhu měření tři mechanické momenty:

1. **Hnací (měřicí) moment $M_h$** – vyvolaný měřenou elektrickou veličinou (silou magnetického nebo elektrického pole).
2. **Direktivní (vratný) moment $M_d$** – působí proti hnacímu momentu a vrací ručku na nulu. Vytvářejí jej nejčastěji **spirálové pružinky** (z fosforového bronzu, zároveň přivádějí proud do otočné cívky) nebo **napnuté torzní pásky** (bez tření v ložiscích). Platí $M_d = D \cdot \alpha$, kde $D$ je direktivní konstanta. V ustáleném stavu nastává rovnováha $M_h = M_d$.
3. **Tlumicí moment $M_t$** – brání kmitání ručky kolem ustálené polohy a zkracuje dobu ustálení. Využívá se:
   - **tlumení vířivými proudy** (hliníkový rámeček cívky nebo kotouček v poli permanentního magnetu – magnetoelektrické, indukční soustavy),
   - **vzduchové (pneumatické) tlumení** (křidélko v uzavřené komůrce – elektromagnetické, elektrodynamické soustavy),
   - **kapalinové tlumení** (u speciálních přístrojů).

Otočný systém je uložen v **hrotových ložiscích** (ocelové hroty v safírových kamenech) nebo na **napnutých páscích**. Přesné přístroje mají **nožovou ručku a zrcátkovou stupnici** pro odstranění chyby paralaxy a mechanický šroub pro **nulování**.

---

## Přehled analogových měřicích soustav

### 1. Magnetoelektrická soustava (Deprez-d'Arsonval)

**Konstrukce a princip:**
Skládá se z **permanentního magnetu** (póly `S` a `J` s pólovými nástavci), pevného válcového **feromagnetického jádra** uprostřed a lehké **otočné cívky** navinuté na hliníkovém rámečku ve vzduchové meziře. Magnetický tok $\Phi$ ve vzduchové meziře je radiální a homogenní. Při průchodu stejnosměrného proudu $I$ otočnou cívkou působí na vodiče cívky elektrodynamická (Ampérova) síla $F = B \cdot I \cdot l$, která vytváří hnací moment $M_h$:

```text
                stupnice (lineární)
                  \   |   /
         +---+     \  |  /     +---+
         |   |      \ | /      |   |
         | S |   .---\|/---.   | J |   permanentní magnet
         |   |-->| (jádro) |-->|   |   (radiální tok Φ)
         |   |   '----+----'   |   |
         +---+   otočná cívka  +---+
                    |   |
                   (+) (-)  ss proud I
```

$$\alpha \sim M_h \sim F \sim I = \frac{U}{R} \sim U \qquad (\text{pro } R = \text{konst.})$$

- **Druh proudu:** pouze **stejnosměrný** (`—`); reaguje na polaritu (změnou směru proudu se obrátí výchylka).
- **Stupnice:** **lineární** (rovnoměrná).
- **Třída přesnosti:** velmi vysoká, až **TP 0,1** pro ss `A, V`.
- **Vlastnosti:** vysoká citlivost, velmi malá vlastní spotřeba, dobré tlumení vířivými proudy v Al rámečku, malá citlivost na cizí magnetická pole (silné vlastní pole), ale nízká proudová přetížitelnost.

#### Magnetoelektrická soustava s usměrňovačem

Pro měření **střídavých** napětí a proudů (`A, V ~`, **TP 1**) se před magnetoelektrické ústrojí zařazuje **polovodičový usměrňovač** (nejčastěji Graetzův můstek):

- ústrojí reaguje na **střední hodnotu** usměrněného proudu $I_{\text{stř}}$,
- stupnice je ale **cejchována v efektivních hodnotách** přepočtem pomocí tvarového činitele harmonického průběhu:
  $$k_t = \frac{U_{\text{ef}}}{U_{\text{stř}}} = \frac{\pi}{2\sqrt{2}} \approx 1{,}11$$
- **cejchování platí pouze pro čistě sinusový (harmonický) průběh**; u nesinusových průběhů vzniká značná tvarová chyba.

---

### 2. Elektromagnetická (feromagnetická) soustava

**Konstrukce a princip:**
Tvoří ji pevná měřicí cívka protékána proudem $I$, která magnetuje **feromagnetické plíšky** (nebo vtahuje feromagnetické jádro do cívky). V nejčastějším provedení odpudivého typu jsou uvnitř cívky dva plíšky – jeden pevný a druhý pohyblivý na hřídeli s ručkou. Oba se zmagnetují souhlasně a odpuzují se. Protože magnetická indukce je úměrná $I$ a magnetizace plíšků také $I$, je odpudivá síla úměrná $I^2$:

```text
               \  ručka (kvadratická stupnice)
             .--\----.
            /  pevná  \
           |  cívka (I)|   [pevný plíšek] <-> [pohyblivý plíšek na hřídeli]
            \   (o)   /
             '---+---'
                | |
                o o  ss / stř proud I
```

$$\alpha \sim M_h \sim I^2$$

- **Druh proudu:** **stejnosměrný i střídavý** (`≂`), nezávisí na polaritě proudu.
- **Měřená veličina:** u ss velikost proudu/napětí, u střídavých veličin přímo **efektivní hodnoty** $I, U$ (i pro nesinusové průběhy!).
- **Stupnice:** **kvadratická (nelineární)** – na začátku stlačená (tvarováním plíšků ji lze v pracovní části částečně linearizovat).
- **Třída přesnosti:** běžně **TP 0,5** až 2,5 (pro `A, V ≂`).
- **Vlastnosti:** jednoduchá, levná, mechanicky robustní, **vysoká přetížitelnost** (přívod proudu nejde přes pružinky); nevýhodou je větší vlastní spotřeba, citlivost na cizí magnetická pole, u ss chyba hysterezí a omezený kmitočtový rozsah (do cca $100\text{–}500\,\text{Hz}$).

---

### 3. Elektrodynamická soustava

**Konstrukce a princip:**
Obsahuje **pevnou cívku** (rozdělenou na dvě poloviny, protékána proudem $I_1$) a uprostřed ní **otočnou cívku** (protékána proudem $I_2$), obě bez feromagnetického jádra (vzduchové cívky). Hnací moment vzniká vzájemným silovým působením magnetických polí obou cívek:

```text
               stupnice
            \     |     /
          +----+  |  +----+
          |PC1 | / \ |PC2 |   pevná cívka (proud I_1)
          |    |(OC )|    |   otočná cívka uprostřed (proud I_2)
          +----+ \ / +----+
            |  |  | |  |  |
            o  o  o o  o  o
             I_1  I_2   I_1
```

- **Při měření proudu a napětí** (cívky zapojeny sériově nebo paralelně, $I_1 \sim I_2 \sim I$):
  $$\alpha \sim I_1 \cdot I_2 \sim I^2 \sim U^2$$
  Stupnice je **kvadratická**, výchylka odpovídá **efektivní hodnotě** (ss i stř).
- **Při měření činného výkonu (wattmetr)** – hlavní použití! Pevná cívka je **proudová** ($I_1 = I$), otočná cívka s předřadným odporem je **napěťová** ($I_2 \sim U$):
  $$\alpha \sim U \cdot I \cdot \cos\varphi = P$$
  Stupnice je **lineární**, měří střední hodnotu **činného výkonu** $P$.

- **Druh proudu:** **stejnosměrný i střídavý** (`≂`).
- **Třída přesnosti:** velmi přesná, až **TP 0,1 – 0,2** pro `A, V, W ≂`.
- **Vlastnosti:** bez feromagnetického jádra netrpí hysterezí, vhodná jako přesný přenosový etalon mezi ss a stř měřením; nevýhodou je větší vlastní spotřeba a citlivost na vnější magnetická pole (nutno magneticky stínit nebo použít astatické provedení).

*(Pozn.: Pro provozní a rozvaděčové wattmetry se používá **ferodynamická soustava**, která doplňuje elektrodynamickou soustavu o feromagnetické jádro – tím dosáhne většího hnacího momentu a odolnosti proti cizím polím za cenu menší přesnosti, TP 1–1,5.)*

---

### 4. Indukční soustava (elektroměr)

**Konstrukce a princip:**
Používá se téměř výhradně jako **elektroměr** k měření spotřebované elektrické energie v **$\text{kWh}$** (pouze pro střídavý proud).

```text
           [počítadlo]
                |
        šnekový převod
                |
   NC [E-jádro] |       +-----+
   =============+=======|  S  | perm. brzdný
      hliníkový kotouček|  J  | magnet
   =============+=======+-----+
   PC [U-jádro] |
             ložisko
```

- **Napěťová cívka (`NC`)** (mnoho závitů tenkého drátu, převážně induktivní charakter) vytváří magnetický tok $\Phi_U$ úměrný napětí $U$ a fázově zpožděný za $U$ téměř o $90^\circ$.
- **Proudová cívka (`PC`)** (málo závitů silného drátu, v sérii se zátěží) vytváří magnetický tok $\Phi_I$ úměrný proudu $I$ a ve fázi s $I$.
- Oba střídavé toky pronikají **hliníkovým kotoučkem** na svislé hřídeli a indukují v něm vířivé proudy. Interakcí toku jedné cívky s vířivými proudy druhé cívky vzniká **hnací točivý moment**:
  $$M_h \sim \Phi_U \cdot \Phi_I \cdot \sin\psi$$
  Protože úhel mezi toky je $\psi = 90^\circ - \varphi$, platí $\sin(90^\circ - \varphi) = \cos\varphi$, a tedy:
  $$M_h \sim \Phi_U \cdot \Phi_I \cdot \cos\varphi \sim U \cdot I \cdot \cos\varphi = P \quad (\text{činný výkon})$$
- **Brzdný moment $M_b$** vytváří **permanentní magnet** (vířivé proudy v rotujícím kotoučku): $M_b \sim n$ (úměrný otáčkám).
- V rovnováze $M_h = M_b$ jsou **otáčky kotoučku $n$ přímo úměrné činnému výkonu $P$** ($n \sim P$). Celkový počet otáček $N = \int n\,\mathrm{d}t$ přenášený **šnekovým převodem** na mechanické počítadlo je přímo úměrný **elektrické práci $W = \int P\,\mathrm{d}t$** (v $\text{kWh}$).

---

### 5. Rezonanční (vibrační) soustava

```text
   pevný   ||=== jazýček 1 (f_1)    o---+
   držák   ||===== jazýček 2 (f_2)      [M] elektromagnet (budicí napětí u)
           ||======= jazýček 3 (f_3) o--+
```

- Používá se pro **jazýčkové kmitočtoměry** (přesnost $\delta \approx 0{,}2\,\%$).
- Využívá řadu pružných ocelových jazýčků různé délky (příp. s různými závažíčky), z nichž každý má jiný vlastní mechanický rezonanční kmitočet (např. od $45\,\text{Hz}$ do $55\,\text{Hz}$ s krokem $0{,}5\,\text{Hz}$).
- Společný **elektromagnet `M`** napájený měřeným střídavým napětím $U$ budí mechanické kmitání; největší amplitudou kmitá ten jazýček, jehož vlastní kmitočet se rovná dvojnásobku (bez předmagnetizace) nebo přesně hodnotě (s permanentní předmagnetizací) měřeného kmitočtu.

---

### 6. Termoelektrická soustava

```text
                  +---( mV )---+   magnetoelektrický milivoltmetr
                  |            |
                 (A)          (B)  termočlánek (spoj 2 různých kovů)
                   \          /
                    +---*----+     teplotní kontakt s topným drátkem
                        |
        I ---> o----[=======]----o topný odporový vodič
```

- Tvoří ji **magnetoelektrické měřidlo** (citlivý milivoltmetr `mV`) připojené k **termočlánku** (spoj dvou různých kovů), který je v tepelném kontaktu s tenkým topným drátkem.
- Měřený proud $I$ protéká topným drátkem a zahřívá jej Jouleovým teplem ($P_z = R \cdot I^2$). Termočlánek generuje stejnosměrné termoelektrické napětí úměrné rozdílu teplot ($\Delta T \sim I^2$).
- **Vlastnosti:** **nelineární (kvadratická) stupnice**, měří přesně **efektivní hodnotu** ss i stř proudů (i nesinusových) a funguje až do **vysokých kmitočtů** (desítky $\text{MHz}$). Nevýhodou je velká náchylnost ke spálení topného drátku při přetížení a pomalejší tepelná odezva.

---

### 7. Další analogové soustavy

- **Elektrostatická soustava:** využívá přitažlivou sílu mezi pevnými a otočnými elektrodami kondenzátoru nabitého měřeným napětím ($\alpha \sim U^2$). Slouží jako **voltmetry pro vysoká napětí** (od stovek voltů po desítky kV), má prakticky nulovou stejnosměrnou vlastní spotřebu a kvadratickou stupnici.
- **Poměrová soustava (logometr):** nemá vratnou pružinku; otočný systém tvoří dvě zkřížené cívky (v poli magnetu nebo pevné cívky), jejichž momenty působí proti sobě. Výsledná výchylka závisí pouze na **poměru proudů** $\alpha = f(I_1/I_2)$ a nezávisí na napájecím napětí. Používá se v analogových megaohmmetrech (měření izolačních odporů) a odporových teploměrech.

---

## Srovnávací tabulka analogových měřicích soustav

| Soustava | Druh proudu | Měřená hodnota | Tvar stupnice | Typická TP | Hlavní použití |
| :--- | :---: | :--- | :--- | :---: | :--- |
| **Magnetoelektrická** | `=` (ss) | Střední (ss) | Lineární | 0,1 – 1,5 | Přesné ss A-metry, V-metry, ohmmetry, galvanometry |
| **Magnetoelektrická s usměrňovačem** | `~` (stř) | Střední usměrněná (cejch. ef. pro sin) | Lineární | 1 – 2,5 | Univerzální ručkové multimetry (AVOMET) |
| **Elektromagnetická** | `≂` (ss, stř) | Efektivní (stř), velikost (ss) | Kvadratická | 0,5 – 2,5 | Provozní a rozvaděčové stř A-metry, V-metry |
| **Elektrodynamická** | `≂` (ss, stř) | Efektivní ($U, I$), činný výkon ($P$) | Kvadratická ($U, I$), lineární ($P$) | 0,1 – 0,5 | Přesné wattmetry, laboratorní A-metry a V-metry |
| **Indukční** | `~` (stř) | Činná práce ($\int P\,\mathrm{d}t$) | Počítadlo ($\text{kWh}$) | 1 – 2 | Jednofázové a třífázové elektroměry |
| **Rezonanční** | `~` (stř) | Kmitočet $f$ | Diskrétní jazýčky | $\approx 0{,}2\,\%$ | Rozvaděčové síťové kmitočtoměry |
| **Termoelektrická** | `≂` (ss, stř, vf) | Efektivní (i vf a nesinus.) | Kvadratická | 1 – 2,5 | Měření vf proudů a efektivních hodnot |
| **Elektrostatická** | `≂` (ss, stř) | Efektivní $U$ | Kvadratická | 0,5 – 2,5 | Voltmetry vysokých napětí bez odběru ss proudu |

### Údaje na stupnici analogového přístroje (ČSN)

Na stupnici přístroje najdeme normalizované značky:
- **Soustava** (např. podkova s cívkou = magnetoelektrická, cívka s jádrem = elektromagnetická, dvě křížící se cívky = elektrodynamická),
- **Druh proudu:** `—` (stejnosměrný), `~` (střídavý), `≂` (obojí), `3~` (třífázový),
- **Třída přesnosti:** číslo (např. `0,5`, `1,5`),
- **Pracovní poloha:** `⊥` (svislá), `⏉` / vodorovná čára (vodorovná), úhlový znak např. `∠ 60°` (šikmá),
- **Zkušební izolační napětí:** hvězda s číslem v $\text{kV}$ (např. hvězda s `2` znamená $2\,\text{kV}$; prázdná hvězda = $500\,\text{V}$).
