# 3. Měření napětí a proudu

> **Téma:** Zásady zapojení voltmetru a ampérmetru, vliv vlastní spotřeby měřidel (zapojení pro malé a velké odpory), výběr přístrojů podle velikosti a kmitočtu veličiny, rozšiřování měřicích rozsahů (bočník, předřadník, měřicí transformátory) a kompenzační i digitální metody.

---

## Zásady zapojení a vliv vlastní spotřeby přístrojů

- **Voltmetr (`V`)** se zapojuje **paralelně** k prvku, na němž měříme napětí. Ideální voltmetr má **nekonečně velký vnitřní odpor** ($R_V \to \infty$), aby z obvodu neodebíral žádný proud. U analogových přístrojů se udává relativní vnitřní odpor (citlivost) v $\Omega/\text{V}$, např. $20\,\text{k}\Omega/\text{V}$ ($R_V = k \cdot U_R$). Digitální multimetry mají typicky konstantní vstupní odpor $R_V = 10\,\text{M}\Omega$.
- **Ampérmetr (`A`)** se zapojuje **sériově** do větve, ve které měříme proud. Ideální ampérmetr má **nulový vnitřní odpor** ($R_A \to 0$), aby nezpůsoboval úbytek napětí a neomezoval proud v obvodu.

Při současném měření napětí a proudu na zátěži $R_x$ (např. při určování odporu Ohmovou metodou) existují dvě základní zapojení, která se liší tím, který přístroj zatěžuje měření svou vlastní spotřebou:

### a) Zapojení vhodné pro malé odpory $R_x$ (voltmetr přímo na $R_x$)

```text
         +---( A )---+-------+
         |           |       |
       ( ~ )       ( V )   [ Rx ]
         |           |       |
         +-----------+-------+
```

Voltmetr měří přesné napětí $U_x = U_V$, ale ampérmetr měří součet proudů $I_A = I_x + I_V$. Přesná hodnota $R_x$ po korekci na proud voltmetrem $I_V = \frac{U_V}{R_V}$ je:

$$R_x = \frac{U_x}{I_x} = \frac{U_V}{I_A - I_V} = \frac{U_V}{I_A - \dfrac{U_V}{R_V}}$$

Zapojení je vhodné, pokud $R_x \ll R_V$ (pak je $I_V \ll I_x$ a chyba metody je zanedbatelná).

### b) Zapojení vhodné pro velké odpory $R_x$ (ampérmetr přímo v sérii s $R_x$)

```text
         +-------+---( A )---+
         |       |           |
       ( ~ )   ( V )       [ Rx ]
         |       |           |
         +-------+-----------+
```

Ampérmetr měří přesný proud $I_x = I_A$, ale voltmetr měří součet napětí $U_V = U_x + U_A$. Přesná hodnota $R_x$ po korekci na úbytek napětí na ampérmetru $U_A = R_A \cdot I_A$ je:

$$R_x = \frac{U_x}{I_x} = \frac{U_V - U_A}{I_A} = \frac{U_V}{I_A} - \frac{U_A}{I_A} = \frac{U_V}{I_A} - R_A$$

Zapojení je vhodné, pokud $R_x \gg R_A$ (pak je $U_A \ll U_x$).

### Mezní (hraniční) odpor $R_m$

Obě zapojení mají stejnou relativní chybu metody při tzv. **mezním odporu**:

$$R_m = \sqrt{R_A \cdot R_V}$$

- Pro $R_x < R_m$ volíme zapojení **a)** (voltmetr za ampérmetrem).
- Pro $R_x > R_m$ volíme zapojení **b)** (voltmetr před ampérmetrem).

---

## Rozšiřování měřicích rozsahů

### Bočník – zvětšení rozsahu ampérmetru

K ampérmetru s vnitřním odporem $R_A$ a základním proudovým rozsahem $I_A$ připojíme **paralelně** přesný nízkoohmový rezistor – **bočník** $R_b$, který odvede přebytečný proud $I_b = I - I_A$:

```text
         I        I_A   R_A
       ---->---+----->--( A )----+---->
               |                 |
               +--->[  R_b  ]----+
                 I - I_A
```

Protože jsou oba prvky zapojeny paralelně, mají shodný úbytek napětí:

$$R_A \cdot I_A = R_b \cdot (I - I_A)$$

Zavedeme-li **násobek zvětšení měřicího rozsahu** $n = \dfrac{I}{I_A}$ ($n > 1$), dostaneme pro odpor bočníku:

$$R_b = \frac{R_A \cdot I_A}{I - I_A} = \frac{R_A}{n - 1}$$

Bočníky se vyrábějí z odporových slitin s malým teplotním součinitelem odporu (např. **manganin**). Pro velké proudy mají čtyřsvorkové provedení (zvlášť proudové a napěťové svorky, standardizovaný úbytek napětí např. $60\,\text{mV}$ nebo $75\,\text{mV}$). Pro vícerozsahové ampérmetry se používá **Ayrtonův (univerzální) bočník**, který zabraňuje rozpojení paralelní větve při přepínání rozsahu.

### Předřadník – zvětšení rozsahu voltmetru

K voltmetru s vnitřním odporem $R_V$ a základním napěťovým rozsahem $U_V$ připojíme **sériově** přesný rezistor – **předřadník** $R_p$, na kterém vznikne úbytek napětí $U_{R_p} = U - U_V$:

```text
              U_Rp          U_V
           --------->    --------->
       -----[  R_p  ]------( V )-----
       ----------------------------->
                     U
```

V sériovém zapojení protéká oběma prvky stejný proud, takže úbytky napětí jsou v poměru odporů:

$$\frac{U - U_V}{U_V} = \frac{R_p}{R_V}$$

Pro **násobek zvětšení měřicího rozsahu** $n = \dfrac{U}{U_V}$ ($n > 1$) platí:

$$R_p = R_V \cdot (n - 1)$$

*(Pozn.: V rukopisu je ve vzorci drobná záměna písmene $R_n$ místo $R_V$.)*

### Rozšiřování rozsahů pro střídavé veličiny

U střídavých velkých proudů a vysokých napětí se místo bočníků a předřadníků (které by měly velké tepelné ztráty a neoddělovaly by měřidlo galvanicky) používají **měřicí transformátory**:

- **Měřicí transformátor proudu (MTP):** převádí velký primární proud na normalizovaný sekundární proud **$5\,\text{A}$** (nebo $1\,\text{A}$). Převod $p_I = \frac{I_1}{I_2}$.
  > **Bezpečnostní zásada:** Sekundární vinutí MTP **se nesmí za provozu nikdy rozpojit** (pracuje téměř nakrátko)! Při rozpojení by se jádro přesytilo a na sekundárních svorkách by se naindukovalo život ohrožující vysoké napětí.
- **Měřicí transformátor napětí (MTN):** převádí vysoké primární napětí na normalizované sekundární napětí **$100\,\text{V}$** (příp. $100/\sqrt{3}\,\text{V}$). Převod $p_U = \frac{U_1}{U_2}$.
  > **Bezpečnostní zásada:** Sekundární vinutí MTN **se nesmí zkratovat** (pracuje téměř naprázdno; proti zkratu se jistí pojistkou).
- **Klešťové ampérmetry:** měření proudu bez rozpojení obvodu – buď s děleným magnetickým jádrem jako MTP (jen pro AC), nebo s **Hallovou sondou** ve vzduchové meziře (měří AC i DC). Pro velmi velké střídavé proudy se používá též **Rogowského cívka**.
- **Odporové a kapacitní děliče napětí:** používají se u elektronických voltmetrů, osciloskopů (kompenzovaná sonda 10:1) a pro velmi vysoká napětí.

---

## Metody a přístroje pro měření napětí

| Rozsah / charakter napětí | Používané přístroje a metody | Poznámka |
| :--- | :--- | :--- |
| **Běžná ss a nf napětí** (do přesnosti $0{,}2\,\%$) | Laboratorní analogové voltmetry (magnetoelektrické, elektromagnetické, elektrodynamické), digitální multimetry (DMM) | DMM běžně dosahují přesnosti $0{,}01\text{–}0{,}5\,\%$ a $R_{\text{vst}} = 10\,\text{M}\Omega$. |
| **Nejvyšší přesnost** ($< 0{,}1\,\%$) | **Kompenzátory** (Poggendorffův ss kompenzátor, střídavé kompenzátory), přesné laboratorní DVM ($6{,}5\text{–}8{,}5$ míst) | Kompenzátor v rovnováze neodebírá z měřeného zdroje žádný proud ($R_{\text{vst}} \to \infty$). |
| **Velmi malá napětí** (do $10^{-3}\,\text{V}$ i níže) | **Galvanometry**, speciální měřicí zesilovače / nanovoltmetry (od $10^{-4}\,\text{V}$ až k $\text{nV}$) | Nutno potlačit parazitní termonapětí a šum (stínění, synchronní detekce). |
| **Vysokofrekvenční (vf) napětí** | **Elektronické vf voltmetry** (s diodovou sondou, širokopásmové zesilovače), osciloskopy; do $100\,\text{kHz}$ (u termočlánků až MHz) též magnetoelektrické V-metry s usměrňovačem nebo termočlánky | Malá vstupní kapacita sondy (pF), nízké zatížení měřeného obvodu. |
| **Vysoká napětí (VN)** | Elektrostatické voltmetry, MTN, vysokonapěťové odporové/kapacitní děliče, jiskřiště | Zvýšené nároky na izolaci a bezpečnost práce. |

---

## Metody a přístroje pro měření proudu

| Rozsah / charakter proudu | Používané přístroje a metody | Poznámka |
| :--- | :--- | :--- |
| **Běžné proudy** (do přesnosti $0{,}2\,\%$) | Analogové ampérmetry (magnetoelektrické, elektromagnetické, elektrodynamické), digitální multimetry | Zvětšení rozsahu bočníkem (ss, stř) nebo MTP (stř). |
| **Velké proudy** | Pro **ss do $3\,\text{kA}$**: ampérmetry s bočníkem; **nad $3\,\text{kA}$**: ss měniče proudu s **transduktory** (magnetické zesilovače) nebo **zařízení s Hallovými články**; pro **stř**: MTP, klešťové A-metry, Rogowského cívky | Bez zbytečných ztrát výkonu na bočníku, galvanické oddělení. |
| **Velmi malé proudy** ($\mu\text{A}, \text{nA}, \text{pA}$) | **Galvanometry**, speciální měřicí zesilovače (pikoampérmetry, elektrometry s OZ / MOSFET vstupem) | Nutné stínění a ochrana proti svodovým proudům (technika *guard*). |
| **Vysokofrekvenční (vf) proudy** | Ampérmetry s polovodičovým usměrňovačem, **termoelektrické ampérmetry**, vf proudové sondy (transformátorky) | Klasické cívkové soustavy mají při vf velkou indukčnost a skin-efekt. |
| **Nesinusové (deformované) proudy a napětí** | Přístroje měřící **pravou efektivní hodnotu (True RMS)**: elektromagnetické, elektrodynamické, termoelektrické soustavy a **digitální True RMS multimetry** (s tepelným převodníkem nebo digitálním vzorkováním $I_{\text{ef}} = \sqrt{\frac{1}{T}\int_0^T i^2(t)\,\mathrm{d}t}$) | Běžné usměrňovací přístroje měří střední hodnotu a u obdélníkových, trojúhelníkových či spínaných (pulzních) signálů vykazují velkou chybu. Důležitým parametrem je **činitel výkyvu** (*crest factor*, $CF = I_{\max}/I_{\text{ef}}$). |

---

## Princip digitálního voltmetru (doplnění)

Základem moderních měřidel napětí a proudu je **digitální voltmetr (DVM)** (měření proudu se převádí na měření úbytku napětí na přesném snímacím rezistoru – bočníku $U = R_b \cdot I$).

```text
  U_x ---> [ Vstupní dělič / zesilovač ] ---> [ A/D převodník ] ---> [ Řízení / CPU ] ---> [ Displej ]
                                                 (dvojí integrace)
```

- U přesných laboratorních multimetrů se nejčastěji používá **A/D převodník s dvojí integrací** (vysoká přesnost a výborné potlačení síťového rušení $50\,\text{Hz}$, protože integrační doba se volí jako násobek periody sítě $20\,\text{ms}$) nebo $\Sigma\text{-}\Delta$ převodník.
- Pro střídavé veličiny je před A/D převodník zařazen **AC/DC převodník** (nejlépe True RMS).

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/03-sken-01.jpg)

![Původní poznámky – strana 2](obrazky/03-sken-02.jpg)
