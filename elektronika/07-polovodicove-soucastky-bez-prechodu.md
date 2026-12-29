# 7. Polovodičové součástky bez přechodu

> **Téma:** Princip, charakteristiky a praktické použití polovodičových součástek bez PN přechodu – varistorů (VDR), termistorů (NTC, PTC), magnetorezistorů a Hallových článků.

> Varistor, termistor (NTC a PTC), magnetorezistor a Hallův článek – fyzikální princip, charakteristiky, vzorce a použití.

Polovodičové součástky bez PN přechodu jsou tvořeny homogenním nebo polykrystalickým polovodičem. Využívají závislost elektrického odporu (případně generovaného napětí) na různých neelektrických či elektrických vlivech: **napětí** (varistor), **teplotě** (termistor), **magnetickém poli** (magnetorezistor, Hallův článek) nebo **světle** (fotorezistor).

---

## Varistor (VDR – Voltage Dependent Resistor)

**Varistor** je nelineární polovodičová součástka, jejíž elektrický odpor silně závisí na velikosti přiloženého napětí. Vyrábí se spékáním (sintrováním) polykrystalického polovodičového materiálu – historicky z **karbidu křemíku ($\text{SiC}$)**, v moderních výkonných varistorech především z **oxidu zinečnatého ($\text{ZnO}$)** s příměsmi oxidů kovů (tzv. MOV – *Metal Oxide Varistor*).

Na rozhraních jednotlivých krystalických zrn vzniká velké množství mikroskopických potenciálových bariér, které se v celém objemu chovají jako síť sériově a paralelně zapojených symetrických Zenerových přechodů.

### VA charakteristika a činnost varistoru
- VA charakteristika je **symetrická** pro obě polarity napětí (pracuje stejně ve stejnosměrném i střídavém obvodu).
- Při nízkém napětí ($|U| < U_N$) dochází k pomalému, téměř lineárnímu vzrůstu proudu – odpor varistoru je velmi velký a téměř konstantní (řádově $\text{M}\Omega$).
- Dosáhne-li však napětí tzv. **varistorového (prahového) napětí $U_N$** (které podle typu varistoru činí od několika voltů až po tisíce voltů), dojde k **prudkému poklesu dynamického vnitřního odporu** (až na jednotky ohmů).
- Napětí na varistoru se při dalším zatěžování zvyšuje jen nepatrně, zatímco proud prudce roste (přibližně podle mocninného vztahu $I = k \cdot U^\alpha$, kde koeficient nelinearity $\alpha$ je pro $\text{SiC}$ cca $3\text{–}7$ a pro $\text{ZnO}$ až $25\text{–}50$).
- Na rozdíl od diaku **nevykazuje varistor záporný diferenciální odpor**.

![Schematická značka a voltampérová charakteristika varistoru](obrazky/07-obr-01.png)

### Použití varistoru
- **Přepěťová ochrana** elektronických zařízení a rozvodných sítí (připojuje se paralelně k chráněnému obvodu – při přepěťové špičce rychle svede energii proudového impulzu a omezí napětí; používá se např. ve svodičích přepětí třídy T2/T3 a v přepěťových zásuvkách).
- **Ochrana spínacích kontaktů** a polovodičů proti indukčním přepěťovým špičkám (paralelně k cívkám relé a stykačů).
- Jednoduchá stabilizace stejnosměrných i střídavých napětí.

---

## Termistor

**Termistor** je tepelně citlivá polovodičová součástka, jejíž elektrický odpor se výrazně a nelineárně mění s **teplotou**. Podle znaménka teplotního součinitele odporu rozlišujeme dva druhy termistorů: **NTC** a **PTC**.

![Schematická značka termistoru NTC (−t°)](obrazky/07-obr-02.png)

### NTC termistor (negistor – Negative Temperature Coefficient)
- Má velký **záporný teplotní součinitel odporu** ($\alpha < 0$, typicky $-3\,\%$ až $-6\,\%/\text{K}$) – **se stoupající teplotou jeho odpor výrazně (exponenciálně) klesá**.
- Vyrábí se spékáním směsi oxidů kovů (manganu, niklu, kobaltu, mědi, železa).
- Protože teplotní součinitel není konstantní, klesá odpor s teplotou nelineárně:
  $$R(T) = R_0 \cdot e^{B \left(\frac{1}{T} - \frac{1}{T_0}\right)}$$
  kde $T, T_0$ jsou absolutní teploty v kelvinech a $B$ je materiálová konstanta termistoru.
- **VA charakteristika NTC:** Při malých proudech (bez vlastního ohřevu) je lineární (Ohmův zákon). Při větších proudech se termistor zahřívá průchodem proudu, jeho odpor klesá, a po dosažení maxima napětí přechází charakteristika do oblasti **záporného diferenciálního odporu** (napětí klesá při dalším růstu proudu).
- **Použití NTC:**
  - přesná **teplotní čidla** (teploměry, termostaty, měření teploty v bateriích a elektronice),
  - teplotní kompenzace v elektronických obvodech,
  - **omezení zapínacího proudového rázu (inrush current limiter)** – ve spínaných zdrojích má studený NTC velký odpor (tlumí nabíjecí proud filtračních kondenzátorů), po průchodu proudu se ohřeje a jeho odpor klesne na minimum.

### PTC termistor (pozistor – Positive Temperature Coefficient)
- Má v pracovní oblasti velký **kladný teplotní součinitel odporu** ($\alpha > 0$) – **při zahřátí jeho odpor prudce roste** (u keramických PTC z titaničitanu barnatého $\text{BaTiO}_3$ při překročení tzv. Curieovy teploty vzroste odpor skokově o několik řádů).
- **VA charakteristika PTC:** Do dosažení spínací teploty roste proud téměř lineárně; jakmile se součástka průchodem proudu zahřeje nad kritickou teplotu, odpor skokově naroste a proud prudce poklesne (klesající větev VA charakteristiky – samoregulační omezení proudu).
- **Použití PTC:**
  - **vratné nadproudové pojistky (PolySwitch / resettable fuse)** – při zkratu nebo přetížení se ohřeje, omezí proud na bezpečnou hodnotu a po odstranění poruchy a vychladnutí se vrátí do původního stavu,
  - ochrana vinutí elektromotorů a transformátorů proti přehřátí,
  - samoregulační topná tělesa (ohřev zrcátek, fénů, tavných pistolí),
  - odmagnetovací obvody barevných CRT obrazovek.

---

## Magnetorezistor (magnetoodpor)

**Magnetorezistor** je dvoupólová polovodičová součástka, jejíž elektrický odpor se zvětšuje působením vnějšího **magnetického pole**.

### Fyzikální princip (Gaussův jev)
Působí-li na polovodič protékající proudem magnetické pole o magnetické indukci $B$ kolmé na směr proudu, působí na pohybující se nosiče náboje **Lorentzova síla**:

$$\vec{F}_L = q \cdot (\vec{v} \times \vec{B})$$

Tato síla zakřivuje dráhy nosičů náboje – prodlužuje jejich skutečnou dráhu mezi elektrodami, čímž se **zvětšuje elektrický odpor** součástky. Změna odporu nezávisí na směru (polaritě) magnetického pole, ale přibližně na druhé mocnině magnetické indukce ($\Delta R \propto B^2$ pro slabá pole, pro silnější pole téměř lineárně).

### Konstrukce a materiály
- Pro výrazný účinek je nutný polovodič s **vysokou pohyblivostí nosičů náboje** – nejlepších vlastností dosahuje **antimonid india ($\text{InSb}$)** nebo arsenid india ($\text{InAs}$).
- Aby se potlačil vznik Hallova napětí (které by kompenzovalo Lorentzovu sílu), vkládají se do polovodiče jemné kovové zkratovací proužky (jehličky $\text{NiSb}$ – tzv. **Feldova deska**).
- V moderních senzorech (např. čtecí hlavy pevných disků, snímače polohy) se vedle polovodičových magnetorezistorů používají i tenkovrstvé kovové snímače využívající anizotropní nebo obří magnetorezistenci (**AMR, GMR, TMR**).

### Použití magnetorezistoru
Indikace a měření magnetických polí, **bezkontaktní potenciometry**, snímače otáček a úhlové polohy (např. ABS v automobilech), bezkontaktní spínače.

---

## Hallův článek (Hallova sonda)

**Hallův článek** (čtyřpólová polovodičová součástka) využívá **Hallův jev** – vznik příčného elektrického napětí na vodiči či polovodiči protékajícím proudem v kolmém magnetickém poli.

### Konstrukce a princip činnosti
Hallův článek tvoří tenká polovodičová destička (např. z $\text{InSb}$, $\text{InAs}$, $\text{GaAs}$ nebo $\text{Si}$) obdélníkového či čtvercového tvaru se **dvěma páry kontaktů**:
1. **Proudové elektrody** – přivádějí řídicí proud $I$ podélně destičkou.
2. **Hallovy (napěťové) elektrody** – umístěné naproti sobě na bočních stranách destičky; slouží k odebírání **Hallova napětí $U_H$**.

- **Bez vnějšího magnetického pole ($B = 0$):** dráhy nosičů náboje jsou přímé a rovnoměrně rozložené po celé šířce destičky. Potenciál na obou bočních elektrodách je shodný $\Rightarrow U_H = 0$.
- **S kolmým magnetickým polem ($B > 0$):** Lorentzova síla vychyluje nosiče náboje kolmo ke směru proudu i magnetického pole a „stlačuje“ je k jednomu okraji destičky. Na jedné straně vzniká přebytek nosičů (např. záporný náboj u polovodiče typu N) a na opačné straně jejich nedostatek (kladný náboj). Mezi okraji destičky tak vzniká příčný rozdíl potenciálů – **Hallovo napětí $U_H$**.

### Vzorec pro Hallovo napětí

$$U_H = \frac{R_H \cdot I \cdot B}{d}$$

kde:
- $U_H$ – Hallovo napětí ($\text{V}$),
- $R_H$ – **Hallova konstanta** materiálu ($\text{m}^3\cdot\text{C}^{-1}$); je nepřímo úměrná koncentraci nosičů ($R_H = \frac{1}{n \cdot e}$), proto se používají polovodiče, které mají podstatně větší $R_H$ než kovy,
- $I$ – proud procházející destičkou ($\text{A}$),
- $B$ – magnetická indukce kolmá na destičku ($\text{T}$),
- $d$ – tloušťka destičky ve směru magnetického pole ($\text{m}$).

Na rozdíl od magnetorezistoru **závisí polarita Hallova napětí na směru magnetického pole** (severní vs. jižní pól) i na směru proudu $I$.

### Použití Hallova článku
- Měření magnetické indukce (**teslametry**),
- **bezkontaktní měření stejnosměrných i střídavých proudů** (klešťové ampérmetry, proudové sondy – měří magnetické pole kolem vodiče),
- bezkontaktní snímače otáček a polohy (bezkomutátorové BLDC motory, ventilátory v PC, snímače polohy klikové hřídele a ABS v automobilech),
- bezkontaktní tlačítka a analogové násobičky (využití součinu $I \cdot B$).

---

## Přehledové srovnání součástek bez přechodu

| Součástka | Řídicí veličina | Měněná výstupní veličina | Typické materiály | Hlavní použití |
| :--- | :--- | :--- | :--- | :--- |
| **Varistor** | Elektrické napětí $U$ | Odpor $R$ (prudce klesá nad $U_N$) | $\text{ZnO}$, $\text{SiC}$ | Přepěťové ochrany, omezení špiček |
| **Termistor NTC** | Teplota $T$ | Odpor $R$ (klesá s teplotou) | Oxidy Mn, Ni, Co, Fe | Teplotní čidla, omezení zapínacích proudů |
| **Termistor PTC** | Teplota $T$ | Odpor $R$ (prudce roste nad $T_C$) | $\text{BaTiO}_3$, polymery | Vratné pojistky, tepelné ochrany, topná tělesa |
| **Magnetorezistor** | Magnetická indukce $B$ | Odpor $R$ (roste s $|B|$) | $\text{InSb}$, $\text{InAs}$ | Snímače polohy/otáček, bezkontaktní potenciometry |
| **Hallův článek** | Magnetická indukce $B$ (a proud $I$) | Příčné Hallovo napětí $U_H$ | $\text{InSb}$, $\text{GaAs}$, $\text{Si}$ | Teslametry, proudové senzory, BLDC motory |
