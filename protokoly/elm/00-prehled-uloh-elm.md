# Přehled laboratorních úloh a návodů k měření – ELM

> **Předmět:** ELM | **Téma:** Stručný metodický přehled 14 laboratorních měřicích úloh (přístroje, postupy, vzorce a požadované grafy)

## Obsah úloh

1. [Odpory (Wheatstoneův můstek, nepřímá a srovnávací metoda, vnitřní odpor zdroje)](#1-odpory)
2. [Kondenzátory (VA metoda, nulová metoda)](#2-kondenzátory)
3. [Cívky (výchylková metoda, vzájemná indukčnost, nulová metoda)](#3-cívky)
4. [Jednofázový transformátor (převod, naprázdno, nakrátko, zatěžovací zkouška)](#4-jednofázový-transformátor)
5. [Měření výkonu střídavého proudu a spotřeby elektrické energie](#5-měření-výkonu-střídavého-proudu-a-spotřeby-elektrické-energie)
6. [Polovodiče – V-A charakteristika diody](#6-polovodiče--v-a-charakteristika-diody)
7. [Měření na trojfázovém asynchronním motoru (3f ASM)](#7-měření-na-trojfázovém-asynchronním-motoru-3f-asm)
8. [Výkonový zesilovač MBA 810 DS](#8-výkonový-zesilovač-mba-810-ds)
9. [Synchronní generátor (3f synchronní stroj)](#9-synchronní-generátor-3f-synchronní-stroj)
10. [Trojfázový transformátor (3f trafo)](#10-trojfázový-transformátor-3f-trafo)
11. [Integrační a derivační RC články](#11-integrační-a-derivační-rc-články)
12. [Rezonanční obvody (sériový a paralelní RLC)](#12-rezonanční-obvody-sériový-a-paralelní-rlc)
13. [Nízkofrekvenční RC oscilátor](#13-nízkofrekvenční-rc-oscilátor)
14. [Měření modulace (AM modulátor a FM demodulátor)](#14-měření-modulace-am-modulátor-a-fm-demodulátor)

---

## 1. Odpory

### 1.1 Měření odporů Wheatstoneovým můstkem

**Přístroje:**
- odporový můstek IP COMET ($0{,}1\,\Omega\text{–}10\,\text{M}\Omega$)
- stabilizovaný zdroj $10\,\text{V}=$
- přípravek s rezistory ($R_1\text{–}R_5$)

**Rozbor:**
Můstek tvoří 4 rezistory spojené do uzavřeného čtverce. Při měření se vyvažuje změnou známých odporů $R_2\text{–}R_4$ – hrubě změnou $R_3$ a jemně změnou poměru $R_3/R_4$.

**Postup:**
1. Změřit jednotlivé odpory $R_1, R_2, R_3, R_4, R_5$.
2. Změřit výsledný odpor $R_{SN}$ sériového zapojení rezistorů $R_1$ až $R_5$ a porovnat s výpočtem.
3. Změřit výsledný odpor $R_{PN}$ paralelního zapojení rezistorů $R_1$ až $R_5$ a porovnat s výpočtem.
4. Změřit výsledný odpor $R_{SPN}$ sérioparalelního zapojení rezistorů $R_1$ až $R_5$ a porovnat s výpočtem.
5. Uvést transfiguraci trojúhelník–hvězda ($\Delta \to \text{Y}$) sérioparalelního zapojení rezistorů $R_1$ až $R_5$.

### 1.2 Měření odporu a příkonu nepřímou metodou

**Přístroje:**
- usměrňovač $100\,\text{V}\sim/=$
- posuvný rezistor $250\,\Omega$, $1{,}6\,\text{A}$
- voltmetr $10\text{–}100\,\text{V}=$
- ampérmetr $0{,}1\text{–}1{,}2\,\text{A}=$
- měřený rezistor $105\,\Omega$, $1{,}6\,\text{A}$

**Postup:**
1. Posuvným rezistorem nastavovat napětí $U$ na voltmetru od $10\,\text{V}$ do $110\,\text{V}$ po $10\,\text{V}$.
2. Odečítat proud $I_A$ z ampérmetru.
3. Určit vnitřní odpor voltmetru $R_V$.
4. Vypočíst proud voltmetrem, proud rezistorem, odpor a příkon měřeného rezistoru:
   $$I_V = \frac{U}{R_V}, \qquad I = I_A - I_V, \qquad R_X = \frac{U}{I}, \qquad P_X = U \cdot I$$
5. Nakreslit do jednoho grafu závislosti $I = f(U)$, $R_X = f(U)$ a $P_X = f(U)$.

### 1.3 Měření odporu srovnávací metodou

**Přístroje:**
- sada drátů $l = 1\,\text{m}$, $d = 0{,}25\text{–}0{,}85\,\text{mm}$
- odporový normál $R_N = 0{,}1\,\Omega$, $1\,\text{A}$
- dvoupólový přepínač
- voltmetr $50\text{–}3000\,\text{mV}$
- ampérmetr $1\,\text{A}=$
- reostat $250\,\Omega$, $1\,\text{A}$
- stabilizovaný zdroj $1\,\text{A}=$
- 2 krokosvorky

**Rozbor:**
$R_N$ – normálový odpor, $U_X$ – napětí na měřeném vodiči $R_X$, $U_N$ – napětí na normálovém odporu $R_N$.

**Postup:**
1. Stabilizovaným zdrojem a reostatem nastavit proud $I = 1\,\text{A}$.
2. Na voltmetru odečíst napětí $U_X$ na rezistoru $R_X$ a napětí $U_N$ na normálovém odporu $R_N$.
3. Zjistit délku vodičů $l$ a jejich průměr $d$ a vypočíst odpor, průřez a měrný odpor vodiče:
   $$R_X = R_N \cdot \frac{U_X}{U_N}, \qquad S = \frac{\pi d^2}{4}\;[\text{mm}^2], \qquad \rho_X = R_X \cdot \frac{S}{l}\;[\Omega\cdot\text{mm}^2\cdot\text{m}^{-1}]$$
4. V MFCH tabulkách vyhledat příslušné hodnoty rezistivit a určit materiál vodičů.

### 1.4 Určení vnitřního odporu zdroje

*(Vypracovaný protokol: [protokol-elmc-03-vnitrni-odpor-zdroje.md](protokol-elmc-03-vnitrni-odpor-zdroje.md))*

**Přístroje:**
- měřený zdroj $220\,\text{V}/6\,\text{V}$, $0{,}6\,\text{A}$
- posuvný rezistor $34\,\Omega$, $1{,}6\,\text{A}$
- ampérmetr $0{,}1\text{–}0{,}6\,\text{A}\sim$
- voltmetr $6\text{–}10\,\text{V}\sim$

**Postup:**
1. Rezistorem $R$ nastavovat proud $I$ ampérmetrem od $0{,}15\,\text{A}$ do $0{,}60\,\text{A}$ po $0{,}05\,\text{A}$ a odečítat napětí na voltmetru $U_V$.
2. Zjistit odpor ampérmetru $R_A$ a vypočíst úbytek napětí na ampérmetru $U_A = R_A \cdot I$ a svorkové napětí zdroje $U = U_A + U_V$.
3. Nakreslit graf závislosti $U = f(I)$; prodloužením přímky k $I = 0$ určit napětí naprázdno $U_i$.
4. Vypočíst vnitřní odpory $R_i$ pro jednotlivé proudy ($0{,}15\text{–}0{,}60\,\text{A}$), jejich střední hodnotu $R_{i\,\text{stř}}$ a zkratový proud $I_K$:
   $$R_i = \frac{U_i - U}{I}, \qquad I_K = \frac{U_i}{R_{i\,\text{stř}}}$$

---

## 2. Kondenzátory

### 2.1 Měření kapacity VA metodou

**Přístroje:**
- RC generátor s voltmetrem BM 344 ($2\,\text{kHz}\text{–}1\,\text{MHz}$)
- sada kondenzátorů $100\,\text{pF}\text{–}100\,\text{nF}$
- VF milivoltmetr $10\,\text{mV}\text{–}10\,\text{V}$
- odporová dekáda ($R = 100\,\Omega$ pro $f = 20, 100\,\text{kHz}$; $R = 1\,\text{k}\Omega$ pro $f = 2, 10\,\text{kHz}$)

**Postup:**
1. Na RC generátoru nastavit $U_Z = 7\,\text{V}$ a kmitočty $f = 2,\; 10,\; 20,\; 100\,\text{kHz}$.
2. Odečíst napětí $U_R$ na sériovém rezistoru $R$.
3. Vypočíst napětí na kondenzátoru $U$, proud kondenzátorem $I$ a neznámou kapacitu $C_X$:
   $$U = \sqrt{U_Z^2 - U_R^2}, \qquad I = \frac{U_R}{R}, \qquad C_X = \frac{I}{2\pi f U}$$
4. Porovnat vypočtenou hodnotu $C_X$ se jmenovitým údajem na součástce.

### 2.2 Měření kapacity nulovou metodou

**Přístroje:**
- měřič RLC ($0{,}1\text{–}500\,\text{nF}$)
- sada kondenzátorů

**Rozbor:**
Nulová metoda se používá pro kontrolu hodnoty kapacit; na přípravku jsou kapacity s tolerancí $\pm 20\,\%$.

**Postup:**
1. Odečíst jmenovitou kapacitu $C$ z kondenzátoru.
2. Vyvážit můstek do rovnováhy a odečíst změřenou kapacitu $C_X$.
3. Vypočítat procentní odchylku údaje kapacity:
   $$\delta = \frac{C_X - C}{C} \cdot 100\,\%$$

---

## 3. Cívky

### 3.1 Měření indukčnosti cívky výchylkovou metodou

**Přístroje:**
- cívky $300\,\text{z}$, $600\,\text{z}$, $1\,200\,\text{z}$, $12\,000\,\text{z}$, $40\,000\,\text{z}$
- ampérmetr $0{,}5\text{–}2\,000\,\text{mA}$
- voltmetr $1\text{–}30\,\text{V}\sim$
- ohmmetr $1\text{–}30\,000\,\Omega$
- posuvný rezistor $15\,\Omega$, $4\,\text{A}$

**Rozbor:**
$I$ – proud tekoucí cívkou, $f$ – kmitočet napětí $U$ na měřené cívce, $R_X$ – stejnosměrný odpor vinutí cívky $L_X$.

**Postup:**
1. Připojit jednu z měřených cívek $L_X$ a posuvným rezistorem nastavit vhodný proud $I$.
2. Zjistit počet závitů $N$; ampérmetrem změřit proud $I$, voltmetrem napětí $U$ na cívce a ohmmetrem stejnosměrný odpor vinutí $R_X$.
3. Vypočíst absolutní chyby měření ($\Delta_I, \Delta_U, \Delta_{R_X} = \dfrac{\text{MR}\cdot\text{TP}}{100}$), indukčnost cívky $L_X$ a její absolutní chybu $\Delta L_X$:
   $$L_X = \frac{1}{2\pi f}\sqrt{\left(\frac{U}{I}\right)^2 - R_X^2}$$
4. Zjistit délku jádra $l\;[\text{mm}]$, průřez $S\;[\text{mm}^2]$ a relativní permeabilitu jádra $\mu_r$, a z rozměrů jádra vypočíst teoretickou indukčnost:
   $$L_{X\,\text{vyp}} = \mu_0 \cdot \mu_r \cdot \frac{S}{l} \cdot N^2$$

### 3.2 Měření vzájemné indukčnosti

*(Vypracovaný protokol: [protokol-elmc-11-vzajemna-indukcnost.md](protokol-elmc-11-vzajemna-indukcnost.md))*

**Přístroje:**
- regulační autotransformátor $0\text{–}220\,\text{V}\sim$
- měřený transformátor $220\,\text{V}/20\,\text{V}$, $100\,\text{VA}$
- ampérmetr $10\text{–}60\,\text{mA}\sim$
- voltmetr $10\text{–}220\,\text{V}\sim$

**Metoda transformátoru naprázdno:**
1. Regulačním autotransformátorem nastavovat proud $I_{10}$ od $10\,\text{mA}$ do $60\,\text{mA}$ po $10\,\text{mA}$ a odečítat sekundární napětí naprázdno $U_{20}$.
2. Vypočíst absolutní chyby $\Delta_{I_{10}}, \Delta_{U_{20}}$, vzájemnou indukčnost $M$ a její absolutní chybu $\Delta_M$:
   $$M = \frac{U_{20}}{2\pi f I_{10}}$$

**Metoda sériového zapojení:**
1. Zapojit začátky vinutí souhlasně ($L_A$), nastavovat proud $I$ od $10\,\text{mA}$ do $60\,\text{mA}$ po $10\,\text{mA}$ a odečítat napětí $U_A$.
2. Zapojit začátky vinutí nesouhlasně – proti sobě ($L_B$), opakovat pro stejné proudy $I$ a odečítat napětí $U_B$.
3. Vypočíst absolutní chyby $\Delta_I, \Delta_{U_A}, \Delta_{U_B}$, vlastní indukčnosti $L_A, L_B$, jejich chyby $\Delta_{L_A}, \Delta_{L_B}$ a vzájemnou indukčnost $M$ s chybou $\Delta_M$:
   $$L_A = \frac{U_A}{2\pi f I}\;[\text{H}], \qquad L_B = \frac{U_B}{2\pi f I}\;[\text{H}], \qquad M = \frac{|L_A - L_B|}{4}$$

### 3.3 Měření indukčnosti nulovou metodou

**Přístroje:**
- měřič RLC ($1\text{–}100\,\text{mH}$)
- přípravek s cívkou $15\,\text{mH}$ (více sekcí vinutí 1–4 a 5–8)

**Rozbor:**
Maxwellův–Wienův můstek pro měření vlastní indukčnosti.

**Postup:**
1. Pomocí můstku TM 393 změřit stejnosměrný odpor jednotlivých vinutí ($R_{12}, R_{23}, R_{34}, R_{56}, R_{67}, R_{78}$) a vinutí spojených do série ($R_{1\text{–}4}, R_{5\text{–}8}$).
2. Změřit indukčnost sériového náhradního zapojení ($L_{S12}\dots L_{S78}$, $L_{S1\text{–}4}, L_{S5\text{–}8}$) i paralelního náhradního zapojení ($L_{P12}\dots L_{P78}$, $L_{P1\text{–}4}, L_{P5\text{–}8}$).
3. Vypočíst celkový odpor a sériovou i paralelní indukčnost vinutí na společném jádru ($L \propto N^2$):
   $$R_{1\text{–}4\,\text{vyp}} = R_{12} + R_{23} + R_{34}, \qquad R_{5\text{–}8\,\text{vyp}} = R_{56} + R_{67} + R_{78}$$
   $$L_{S1\text{–}4\,\text{vyp}} = \left(\sqrt{L_{S12}} + \sqrt{L_{S23}} + \sqrt{L_{S34}}\right)^2, \qquad L_{S5\text{–}8\,\text{vyp}} = \left(\sqrt{L_{S56}} + \sqrt{L_{S67}} + \sqrt{L_{S78}}\right)^2$$
   $$L_{P1\text{–}4\,\text{vyp}} = \left(\sqrt{L_{P12}} + \sqrt{L_{P23}} + \sqrt{L_{P34}}\right)^2, \qquad L_{P5\text{–}8\,\text{vyp}} = \left(\sqrt{L_{P56}} + \sqrt{L_{P67}} + \sqrt{L_{P78}}\right)^2$$

---

## 4. Jednofázový transformátor

*(Vypracovaný protokol: [protokol-2-16-mereni-na-jednofazovem-transformatoru.md](protokol-2-16-mereni-na-jednofazovem-transformatoru.md))*

### 4.1 Převod, měření naprázdno a nakrátko

**Přístroje:**
- regulační autotransformátor $0\text{–}220\,\text{V}$
- transformátor $220/20\,\text{V}$, $100\,\text{VA}$
- ampérmetr $0{,}1\text{–}1\,\text{A}$
- voltmetry $10\text{–}220\,\text{V}$ a $10\text{–}20\,\text{V}$
- wattmetr $60\text{–}240\,\text{V}$, $0{,}5\text{–}1\,\text{A}$

**Převod napětí:**
- Regulačním autotransformátorem nastavit polovinu jmenovitého napětí $U_1 = 110\,\text{V}$ na V1, změřit sekundární napětí $U_2$ na V2 a vypočíst převod:
  $$p = \frac{U_2}{U_1}$$

**Měření naprázdno:**
- Odpojit V2, nastavit $U_1 = 220\,\text{V}$, změřit proud naprázdno $I_0$ a příkon $P_0$.
- Určit odpor napěťové cívky wattmetru $R_{NC}$ a vypočíst spotřebu cívky, ztráty magnetického obvodu a účiník naprázdno:
  $$P_{NC} = \frac{U_1^2}{R_{NC}}, \qquad \Delta P_0 = P_0 - P_{NC}, \qquad \cos\varphi_0 = \frac{\Delta P_0}{U_1 \cdot I_0}$$

**Měření nakrátko:**
- Připojit regulační autotransformátor RAT na svorky $24\,\text{V}\sim$ a zkratovat sekundární vinutí transformátoru TR.
- Ze štítku určit jmenovitý zdánlivý příkon $S_N\;[\text{VA}]$ a jmenovité napětí $U_N\;[\text{V}]$.
- Nastavit jmenovitý primární proud $I_N = S_N / U_N$, změřit napětí nakrátko $U_{1K}$ a příkon nakrátko $P_K$ a vypočíst:
  $$P_{NC} = \frac{U_{1K}^2}{R_{NC}}, \qquad \Delta P_K = P_K - P_{NC}, \qquad \cos\varphi_K = \frac{\Delta P_K}{U_{1K} \cdot I_N}$$
  $$u_K = \frac{U_{1K}}{U_N} \cdot 100\,\%, \qquad I_{KU} = I_N \cdot \frac{100}{u_K}$$

### 4.2 Zatěžovací zkouška jednofázového transformátoru

**Přístroje:**
- regulační autotransformátor $0\text{–}220\,\text{V}\sim$, transformátor $220\,\text{V}\sim / 20\,\text{V}\sim$
- ampérmetry $0{,}1\text{–}1\,\text{A}\sim$ a $1{,}1\text{–}5\,\text{A}\sim$
- voltmetry $220\,\text{V}\sim$ a $10\text{–}30\,\text{V}\sim$
- wattmetr $60\text{–}240\,\text{V}\sim$, $0{,}5\text{–}1\,\text{A}\sim$
- posuvné rezistory $13\,\Omega / 6{,}3\,\text{A}$ ($R_1$) a $44\,\Omega / 4\,\text{A}$ ($R_2$)

**Postup:**
1. Nastavit na V1 jmenovité napětí $U_1 = 220\,\text{V}$.
2. Rezistorem $R_1$ nastavovat sekundární proud $I_2 = 5;\; 4{,}5;\; 4;\; 3{,}5;\; 3;\; 2{,}5;\; 2\,\text{A}$, rezistorem $R_2$ proudy $I_2 = 1{,}5;\; 1;\; 0{,}5\,\text{A}$, odpojením zátěže nastavit $I_2 = 0\,\text{A}$.
3. Měřit $U_2$, primární proud $I_1$ a příkon $P$; vypočíst:
   $$P_{NC} = \frac{U_1^2}{R_{NC}}, \qquad P_1 = P - P_{NC}, \qquad P_2 = U_2 \cdot I_2, \qquad \cos\varphi = \frac{P_1}{U_1 \cdot I_1}, \qquad \eta = \frac{P_2}{P_1} \cdot 100\,\%$$
4. Nakreslit grafy závislostí $\cos\varphi = f(P_2)$ a $\eta = f(P_2)$.

---

## 5. Měření výkonu střídavého proudu a spotřeby elektrické energie

### 5.1 Měření výkonu střídavého proudu – jednofázový indukční motor

*(Vypracovaný protokol: [protokol-2-14-mereni-vykonu-stridaveho-proudu.md](protokol-2-14-mereni-vykonu-stridaveho-proudu.md))*

**Přístroje:**
- jednofázový indukční motor $220\,\text{V}$, $3{,}3\,\text{A}$, $250\,\text{W}$, $1\,450\,\text{ot/min}$
- voltmetr $55\text{–}220\,\text{V}$, ampérmetr $0{,}5\text{–}4\,\text{A}$, wattmetr $55\text{–}220\,\text{V} / 0{,}5\text{–}4\,\text{A}$
- regulační autotransformátor $0\text{–}220\,\text{V}$

**Rozbor:**
Při zapnutí obvodu musí být autotransformátor na nule – indukční asynchronní motor má záběrový proud $5\text{–}8\times$ větší než jmenovitý.

**Postup:**
1. Nastavit napětí $U = 220,\; 165,\; 110,\; 55\,\text{V}$, odečíst proud $I$ a činný výkon $P$.
2. Vypočíst účiník, fázový posun, jalový a zdánlivý příkon, činný a jalový proud:
   $$\cos\varphi = \frac{P}{U \cdot I}, \qquad Q = U \cdot I \cdot \sin\varphi, \qquad S = U \cdot I, \qquad I_{\check{c}} = I\cos\varphi, \qquad I_j = I\sin\varphi$$
3. Pro $U = 220\,\text{V}$ nakreslit fázorový diagram $U$ a $I$ a fázorový diagram $U$ a výkonů ($P, Q, S$).

### 5.2 Měření spotřeby elektrické energie (elektroměr)

*(Vypracovaný protokol: [protokol-elmc-18-spotreba-el-energie.md](protokol-elmc-18-spotreba-el-energie.md))*

**Přístroje:**
- přípravek s elektroměrem a žárovkami $100,\; 60,\; 40\,\text{W}$
- wattmetr $60\text{–}240\,\text{V}$, $0{,}5\text{–}1\,\text{A}$
- stopky $60\text{–}200\,\text{s}$

**Rozbor:**
Podle ČSN smí být maximální chyba elektroměru $\pm 2\,\%$.

**Postup:**
1. Přepínači $P_1, P_2, P_3$ nastavit zatížení $40,\; 60,\; 100,\; 140,\; 160,\; 200\,\text{W}$ a odečíst výkon $P$.
2. Zvolit počet otáček kotouče $n$ a stopkami 3× změřit dobu otáčení ($t_1, t_2, t_3$); vypočíst aritmetický průměr $t$.
3. Určit konstantu elektroměru $K$ (z údaje $x$ otáček na $1\,\text{kWh}$), skutečnou spotřebovanou energii $E$, registrovanou práci $A$ a procentní chybu $\delta$:
   $$K = \frac{3\,600}{x}\;[\text{kW}\cdot\text{s}\cdot\text{ot}^{-1}], \qquad E = \frac{P \cdot t}{1\,000}\;[\text{kW}\cdot\text{s}], \qquad A = n \cdot K\;[\text{kW}\cdot\text{s}], \qquad \delta = \frac{A - E}{E} \cdot 100\,\%$$
4. Zkontrolovat, zda elektroměr vyhovuje ČSN.

---

## 6. Polovodiče – V-A charakteristika diody

*(Vypracovaný protokol: [protokol-2-19-mereni-va-charakteristiky-diody.md](protokol-2-19-mereni-va-charakteristiky-diody.md))*

**Přístroje:**
- stabilizovaný zdroj $0\text{–}20\,\text{V}=$, $0\text{–}1\,\text{A}=$
- posuvný rezistor $250\,\Omega$
- voltmetr $0{,}1\text{–}12\,\text{V}$, ampérmetr $0{,}1\text{–}500\,\text{mA}$
- usměrňovací dioda (propustný směr), LED dioda LQ 112 (propustný směr), Zenerova dioda KZ 707 (propustný i závěrný směr)

**Rozbor:**
- **Propustný směr:** anoda na `+`, katoda na `-`, přechod PN se zúží (zaniká bariéra) a prochází proud.
- **Závěrný směr:** anoda na `-`, katoda na `+`, odpor diody se zvětší a přechod PN se rozšíří.

**Postup:**
1. Stabilizovaným zdrojem a posuvným rezistorem nastavovat proud $I$ a zvolit pracovní bod (usměrňovací a Zenerova dioda: $I = 200\,\text{mA}$, LQ 112: $I = 12\,\text{mA}$); odečíst napětí $U$ na voltmetru.
2. Vypočíst statický odpor v pracovním bodě $R_S = U / I$.
3. Nakreslit graf $I = f(U)$, vyznačit pracovní bod $P$, sestrojit v něm tečnu, odečíst $\Delta U$ a $\Delta I$ a vypočíst dynamický odpor:
   $$r_D = \frac{\Delta U}{\Delta I}$$

---

## 7. Měření na trojfázovém asynchronním motoru (3f ASM)

*(Vypracovaný protokol: [protokol-3f-asm.md](protokol-3f-asm.md))*

**Přístroje:**
- 3f asynchronní motor s kotvou nakrátko ($P_{\text{jm}} = 2{,}2\,\text{kW}$, $n_{\text{jm}} = 1\,400\,\text{ot/min}$)
- 3f komutátorový dynamometr (DM)
- 3f měřicí soustava QN 10
- 3f indukční regulátor
- mechanický otáčkoměr, stroboskopická výbojka, stopky

**Postup:**
1. Kontrola fází – kontrola směru otáčení při malých otáčkách a kontrola upevnění vodičů.
2. Nastavit $400\,\text{V}$ (motor je vypnutý).
3. Zapnout ventilátor dynamometru DM a nastavit jmenovité otáčky $1\,500\,\text{min}^{-1}$.
4. Připojit motor (zapnout přepínač $3 \times 400\,\text{V}\sim$).
5. Na DM nastavovat násobky jmenovitého mechanického momentu $M$ a měřit proudy ve fázích ($I_1, I_2, I_3$), elektrický výkon $P_E$, otáčky $n$ a při menších skluzech stroboskopicky počet otáček značky $z$ za čas $t$.
6. **Vypínání motoru:** mechanický moment nastavit na nulu → odpojit motor → snížit otáčky DM na nulu → vypnout DM a ventilátor.
7. Pro měření v **nadsynchronním režimu** se zamění vstupy a výstupy proudových obvodů v měřicí soustavě QN 10.

**Vzorce** ($1\,\text{kp}\cdot\text{m} = 9{,}81\,\text{N}\cdot\text{m}$, $n_s = 1\,500\,\text{min}^{-1}$):
$$I_F = \frac{I_1 + I_2 + I_3}{3}, \qquad M_{\text{jm}} = \frac{P_{\text{jm}}}{\omega_{\text{jm}}}, \qquad \omega_{\text{jm}} = \frac{2\pi n_{\text{jm}}}{60}$$
$$P_M = M \cdot \omega \approx M\;[\text{kp}\cdot\text{m}] \cdot n\;[\text{min}^{-1}], \qquad \eta = \frac{P_M}{P_E} \cdot 100\,\%, \qquad \cos\varphi = \frac{P_E}{\sqrt{3} \cdot U \cdot I_F}$$
$$s = \frac{n_s - n}{n_s}, \qquad s_S = \frac{60 \cdot z / t}{n_s}$$

**Graf:** svislá osa – $P_E\;[+,-]$, $I_F\;[+]$, $M\;[+,-]$, $n\;[+]$, $\eta\;[+]$, $\cos\varphi\;[+,-]$, $s\;[+,-]$; vodorovná osa – $P_M\;[+,-]$ (nula uprostřed).

---

## 8. Výkonový zesilovač MBA 810 DS

**Přístroje:**
- nf generátor BM 534
- stabilizovaný zdroj BS 554
- osciloskop BM 556
- multimetr VDM-1, milivoltmetr BK 128
- měřič zkreslení – voltmetr BM 543
- čítač BK 130
- modul zesilovače MBA 810 DS
- zatěžovací rezistor $R_Z = 4\,\Omega / 25\,\text{W}$

**Postup:**
1. **Závislost napájecího proudu $I_0$, příkonu $P_0$, ztrát $\Delta P$, účinnosti $\eta$ a zkreslení $k$ na výstupním výkonu $P_2 = 0\text{–}5\,\text{W}$:**
   - Na zdroji nastavit $U_0 = 15\,\text{V}$, na generátoru $f = 1\,\text{kHz}$.
   - Podle milivoltmetru nastavit $U_2$ na $R_Z$ odpovídající požadovanému výkonu $P_2$, na multimetru odečíst proud $I_0$ a na zkresloměru změřit zkreslení $k$.
   - Vypočíst $P_0$, $\Delta P$, $\eta$.
2. **Závislost zesílení $A$ a fázového posuvu $\varphi$ na kmitočtu $f = 10\,\text{Hz}\text{–}200\,\text{kHz}$:**
   - Nastavovat kmitočet $f$, udržovat $U_1 = 20\,\text{mV}$ a odečítat výstupní napětí $U_2$.
   - Fázový posuv měřit osciloskopem v režimu X–Y (kanál A – vstup, kanál B – výstup; odečíst $X, X_M, Y, Y_M$ z elipsy).
3. **Závislost výstupního výkonu $P_2$ na napájecím napětí $U_0 = 4\text{–}15\,\text{V}$.**

**Vzorce:**
$$P_2 = \frac{U_2^2}{R_Z}, \qquad U_2 = \sqrt{P_2 \cdot R_Z}, \qquad P_0 = I_0 \cdot U_0, \qquad \Delta P = P_0 - P_2, \qquad \eta = \frac{P_2}{P_0}\cdot 100\,\%$$
$$A_V = \frac{U_2}{U_1}, \qquad A_N = 20\log A_V\;[\text{dB}]$$

**Graf (LAFFCH):** svislá osa – přenos $A\;[\text{dB}]$ a fázový posuv $\varphi\;[^\circ]$; vodorovná osa – $f\;[\text{Hz}]$ v logaritmické stupnici. Z grafu určit dolní mezní kmitočet $f_D$ a horní mezní kmitočet $f_H$ pro pokles $-3\,\text{dB}$ a šířku pásma $B = f_H - f_D$.

---

## 9. Synchronní generátor (3f synchronní stroj)

**Přístroje:**
- 3f synchronní stroj ($P_{\text{jm}} = 5\,200\,\text{W}$)
- 3f komutátorový motor
- 3f měřicí kufr METRA
- 2 ks posuvného odporu (reostatu)
- multimetr VDM-1, kmitoměr, usměrňovač $48\,\text{V}$

**Postup:**
1. Nastavovat budicí proud $I_B$ do rotoru.
2. Zapnout hnací motor, zvyšovat otáčky a nastavit $f = 50\,\text{Hz}$.
3. Regulací budicího proudu $I_B$ nastavit napětí $U = 400\,\text{V}$.
4. Zkontrolovat sled fází (fázovací žárovky musí blikat současně – shodně) a ve vhodný okamžik (**na tmu**) přifázovat stroj k síti.
5. Změnou otáček motoru nastavovat zadaný výkon $P_M$ ($0$, $\frac{1}{4}$, $\frac{1}{2}$, $\frac{3}{4}$, $\frac{1}{1}\,P_{\text{jm}}$, tj. $0;\; 1\,300;\; 2\,600;\; 3\,900;\; 5\,200\,\text{W}$) a měřit $I_1, I_2, I_3$ a $P_{\text{el}}$.

**Vzorce:**
$$I_F = \frac{I_1 + I_2 + I_3}{3}, \qquad \cos\varphi = \frac{P_M}{\sqrt{3} \cdot U \cdot I_F}$$

**Graf (V-křivky):** svislá osa – fázový proud $I_F$; vodorovná osa – budicí proud $I_B$.

---

## 10. Trojfázový transformátor (3f trafo)

**Přístroje:**
- trojfázový transformátor
- magnetoelektrický stejnosměrný voltmetr
- multimetr VDM-1
- stabilizovaný zdroj BK 127
- 3f indukční regulátor napětí

**Rozbor:**
- $1\;\text{hodina} = 30^\circ$ fázového posunu.
- Zapojení Yy / Dd → sudé hodinové úhly ($0, 2, 4, 6, 8, 10$ hod.); zapojení Yd / Dy → liché hodinové úhly ($1, 5, 7, 11$ hod.).

**Postup:**
1. Rozpojit vinutí transformátoru a pomocí ohmmetru určit začátky a konce jednotlivých cívek.
2. Zapojit transformátor a změřit sdružená/křížová napětí mezi svorkami (např. $U_{A2K}\text{–}U_{B2K}$, $U_{A2K}\text{–}U_{C2K}$, $U_{B2K}\text{–}U_{C2K}$ – hodnoty musí být přibližně shodné).

---

## 11. Integrační a derivační RC články

*(Vypracovaný protokol: [protokol-integracni-derivacni-rc.md](protokol-integracni-derivacni-rc.md))*

**Přístroje:**
- nf generátor BM 534 (sinus) a nf generátor NG 1.81 (tvarové signály)
- osciloskop BM 556
- RLC most BM 559
- čítač BM 641
- milivoltmetr BM 512
- derivační RC článek a integrační RC článek

**Postup:**
1. Na nf generátoru BM 534 nastavit kmitočet v rozsahu $10\,\text{Hz}\text{–}1\,\text{MHz}$ (kontrolovat čítačem), na mV-metru 1 nastavit $U_1 = 1\,\text{V}_{\text{ef}}$, na mV-metru 2 odečíst výstupní napětí $U_2$.
2. Osciloskop přepnout do režimu X–Y: kanál A – vstup měřeného článku, kanál B – výstup měřeného článku. Stopu nastavit doprostřed stínítka; zobrazí se úsečka, elipsa nebo kruh.
3. Pomocí posuvů X a Y vystředit obrazec a odečíst $X, X_M, Y, Y_M$ pro výpočet fázového posuvu ($\sin\varphi = X/X_M = Y/Y_M$).
4. Pomocí RLC mostu změřit hodnoty součástek $R$ a $C$ při $f = 1\,\text{kHz}$.
5. K článku připojit generátor NG 1.81 a osciloskop (kanály A a B), nastavit podkritický kmitočet $f < 0{,}1 f_k$ (např. $50\,\text{Hz}$), zvolit obdélníkový průběh a $U_1 = 5\,\text{V}$; na kanálu B sledovat integrovaný nebo derivovaný průběh.
6. Opakovat krok 5 pro nadkritický kmitočet $f > 10 f_k$ (např. $50\,\text{kHz}$).

**Graf a vyhodnocení:**
- Svislá osa – přenos $A\;[\text{dB}]$ a fázový posuv $\varphi\;[^\circ]$; vodorovná osa – $f\;[\text{Hz}]$ v logaritmické stupnici.
- Z grafu určit kritický (mezní) kmitočet $f_k$ při poklesu přenosu o $-3\,\text{dB}$ a fázovém posuvu $\pm 45^\circ$.
- Článek dobře **integruje** ($f \gg f_k$), když z obdélníkového signálu vytvoří trojúhelníkový průběh.
- Článek dobře **derivuje** ($f \ll f_k$), když z obdélníkového signálu vzniknou úzké jehlové impulsy.

---

## 12. Rezonanční obvody (sériový a paralelní RLC)

*(Vypracovaný protokol: [protokol-rezonancni-krivky-rlc.md](protokol-rezonancni-krivky-rlc.md))*

**Přístroje:**
- vf měřič impedance a fáze BM 538 se sondou
- čítač BK 130
- sériový RLC obvod, paralelní RLC obvod

**Postup:**
1. Připojit vf sondu k měřiči impedance ve vypnutém stavu.
2. Přepnout měřič do režimu $Z$, zapnout přístroj a připojit měřicí hroty na svorky měřeného obvodu.
3. Najít rezonanční kmitočet obvodu – výchylku fáze $\varphi$ nastavit na $0^\circ$ (extrém impedance).
4. Zkalibrovat přístroj na rozsahu $Z = 100\,\Omega$ (výchylku $Z$ na poslední dílek stupnice, fázi $\varphi = 0^\circ$) a odečíst rezonanční kmitočet $f_0$ a impedanci $Z_0$.
5. V rozsahu $0\text{–}20\,\text{dB}$ nastavovat změny impedance $Z$ a měřit příslušné kmitočty $f$ (podrezonanční i nadrezonanční) a fázové posuvy $\varphi$.

**Grafy:**
- **Impedanční rezonanční křivka:** svislá osa $Z$, vodorovná osa poměrné rozladění $F$.
- **Fázová rezonanční křivka:** svislá osa $\varphi$, vodorovná osa $F$.

**Vzorce:**
$$Z = Z_0 \cdot 10^{\pm \text{dB}/20}\;[\Omega], \qquad F = \frac{f}{f_0} - \frac{f_0}{f}\;[-]$$
$$B_3 = f_{3\,\text{nadr}} - f_{3\,\text{podr}}, \qquad Q_3 = \frac{f_0}{B_3}$$
$$B_6 = f_{6\,\text{nadr}} - f_{6\,\text{podr}}, \qquad Q_6 = \frac{f_0}{B_6}\sqrt{3}$$
$$B_{10} = f_{10\,\text{nadr}} - f_{10\,\text{podr}}, \qquad Q_{10} = \frac{f_0}{B_{10}}\sqrt{9}$$
$$B_{20} = f_{20\,\text{nadr}} - f_{20\,\text{podr}}, \qquad Q_{20} = \frac{f_0}{B_{20}}\sqrt{99}$$
$$Q = \frac{Q_3 + Q_6 + Q_{10} + Q_{20}}{4}, \qquad \tan\delta = \frac{1}{Q}, \qquad Z_0 = R_P = R_S$$
$$L_p = \frac{R_P}{\omega_0 Q}\;[\text{H}], \quad C_p = \frac{Q}{\omega_0 R_P}\;[\text{F}], \qquad L_s = \frac{Q R_S}{\omega_0}\;[\text{H}], \quad C_s = \frac{1}{\omega_0 R_S Q}\;[\text{F}]$$

---

## 13. Nízkofrekvenční RC oscilátor

**Přístroje:**
- přesný nf generátor BM 524
- měřič zkreslení – voltmetr BM 543
- čítač BM 641
- přesný krystalový generátor impulsů TR 0310
- měřený RC oscilátor
- stabilizovaný zdroj BK 127

**Postup:**
1. **Měření periody střídavého průběhu osciloskopem (ČZ):**
   - **a) Přímé odečtení:** nastavit $U_0$ v rozsahu $6\text{–}20\,\text{V}$, kanál A – výstup `SIN` měřeného oscilátoru; posuvem osy X najít dva stejné body posunuté o 1 periodu, odečíst počet dílků a vynásobit rozsahem časové základny → $T_M$, vypočíst $f_M = 1 / T_M$.
   - **b) Srovnání s časovými značkami:** na kanál B přivést z generátoru impulsů TR 0310 signál z výstupu `P/D1` (příp. použít externí synchronizaci `EXT` z pulzního generátoru), přímo odečíst $T_M$ a vypočíst $f_M = 1 / T_M$.
   - **c) Jasová modulace (vstup Z):** osciloskop pouze kanál A, na vstup Z přivést obdélníkové impulsy z TR 0310; nastavit kmitočet generátoru impulsů tak, aby byla polovina sinusovky světlá a polovina tmavá a obraz stál → $T_M$ je rovna dvojnásobku nastavené periody generátoru impulsů.
2. **Lissajousovy obrazce:**
   - Režim X–Y: kanál A (osa Y) – sinusové napětí měřeného oscilátoru, kanál B (osa X) – signál z přesného nf generátoru.
   - Pro neznámý kmitočet platí:
     $$\frac{f_x}{f_y} = \frac{n_y}{n_x}$$
     kde $n_x, n_y$ jsou počty průsečíků obrazce s vodorovnou a svislou pomocnou přímkou.
3. **Jasově modulovaná kruhová stopa:**
   - Režim X–Y: kanál A (osa Y) – sinus měřeného oscilátoru, kanál B (osa X) – výstup integračního článku (fázový posun $90^\circ$ → kružnice).
   - Na vstup Z přivést signál z přesného nf generátoru ($f_N$); kružnice se rozdělí na $n$ světlých a tmavých úseků:
     $$f_M = \frac{f_N}{n}$$
4. **Měření periody univerzálním čítačem:**
   - **a)** Přivést výstup `OBD` měřeného oscilátoru do vstupu A čítače; změřit $f_M$, délku periody $T_M$ a průměrnou délku periody $n \cdot T_M$.
   - **b)** Režim poměru dvou kmitočtů: do vstupu B přivést signál z pulzního generátoru (výstup `PULSE`, perioda $0{,}1\,\mu\text{s}$).
5. **Závislost výstupního napětí a zkreslení na napájecím napětí $U_0$ (`SIN` a `OBD`):**
   - Na vstup zkresloměru BM 543 přivést výstup `SIN` (resp. `OBD`); v režimu voltmetru odečíst $U_V$ a změřit činitel harmonického zkreslení $k$.
   - **Graf:** svislá osa – $U_V, k, f$ jako funkce napájecího napětí $U_0$; vodorovná osa – $U_0 \in \langle 0; 20\,\text{V}\rangle$ (pracovní bod $U_0 = 12\,\text{V}$).

---

## 14. Měření modulace (AM modulátor a FM demodulátor)

**Přístroje:**
- AM-FM generátor BK 1335
- stabilizovaný zdroj BS 554
- osciloskop BM 566
- zvukový mezifrekvenční zesilovač ZMF
- milivoltmetr BM 512
- nf generátor BM 534

**Postup:**
1. **Závislost hloubky AM modulace na natočení potenciometru:**
   - Na AM-FM generátoru nastavit $U_{\text{výst}} = 200\,\text{mV}$, nosný kmitočet $f_N = 5\,\text{MHz}$, vnitřní modulaci `INT`, zvolit 5 poloh potenciometru.
   - Na osciloskopu v režimu ČZ odečíst minimální a maximální rozkmit obálky $A$ a $B$ a vypočíst hloubku modulace:
     $$m_{\text{AM}} = \frac{B - A}{B + A} \cdot 100\,\%$$
   - Pro kontrolu zobrazit modulační lichoběžník (režim X–Y, externí modulace `EXT`).
2. **Amplitudová charakteristika AM modulátoru ($m_{\text{AM}}$ pro externí modulaci $0\text{–}2{,}2\,\text{V}$):**
   - Režim ČZ, externí modulace `EXT`, potenciometr uprostřed; na nf generátoru nastavovat $U_M = 0\text{–}2{,}2\,\text{V}$ při $f_M = 1\,\text{kHz}$.
   - **Graf:** svislá osa $m_{\text{AM}}$, vodorovná osa $U_M\;(0\text{–}2{,}2\,\text{V})$.
3. **Frekvenční charakteristika AM modulátoru ($f_M = 20\,\text{Hz}\text{–}200\,\text{kHz}$):**
   - Modulační napětí $U_M = 1\,\text{V}$, `EXT` modulace, potenciometr uprostřed, režim ČZ + lichoběžník.
   - **Graf:** svislá osa $m_{\text{AM}}$, vodorovná osa $f_M$.
4. **Závislost nf výstupního napětí FM demodulátoru pro vnitřní modulaci (`INT`):**
   - Stabilizovaný zdroj $U = 12\,\text{V}$, `INT` modulace, nosný kmitočet $f_N = 5{,}5\,\text{MHz}$, zvolit 5 poloh potenciometru.
5. **Amplitudová charakteristika FM demodulátoru pro externí modulaci (`EXT`):**
   - Potenciometr uprostřed, na nf generátoru nastavovat $U_M = 0\text{–}2{,}2\,\text{V}$ po $0{,}2\,\text{V}$ při $f_M = 1\,\text{kHz}$.
   - **Graf:** svislá osa $U_{\text{DM}}\;(0\text{–}1\,\text{V})$, vodorovná osa $U_M\;(0\text{–}2{,}2\,\text{V})$.
