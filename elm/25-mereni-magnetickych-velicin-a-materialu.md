# 25. Měření magnetických veličin a materiálů

> **Téma:** Základní magnetické veličiny, magnetizace a hystereze feromagnetik, měření hysterezní smyčky (toroidní vzorek s elektronickým integrátorem a zapisovačem), měření magnetické indukce a ztrát v železe (Epsteinův přístroj).

## Základní magnetické veličiny

| Veličina | Značka | Jednotka | Vztah | Charakteristika |
| :--- | :---: | :---: | :---: | :--- |
| **Intenzita magnetického pole** | $H$ | $\text{A/m}$ | $H = \dfrac{N \cdot I}{l}$ | Budicí pole vytvořené proudem $I$ v cívce o $N$ závitech a střední délce siločáry $l$. |
| **Magnetický indukční tok** | $\Phi$ | $\text{Wb}$ (weber) | $\Phi = B \cdot S$ | Celkový tok procházející plochou $S$ (kolmou na siločáry); $1\,\text{Wb} = 1\,\text{V}\cdot\text{s}$. |
| **Magnetická indukce** | $B$ | $\text{T}$ (tesla) | $B = \dfrac{\Phi}{S} = \mu \cdot H$ | Hustota magnetického toku v materiálu; $\mu = \mu_0 \cdot \mu_r$, kde $\mu_0 = 4\pi \cdot 10^{-7}\,\text{H/m}$. |
| **Magnetomotorické napětí** | $F_m$ | $\text{A}$ (závitampér) | $F_m = N \cdot I$ | Příčina vzniku magnetického toku v magnetickém obvodu. |

---

## Magnetizace a hystereze feromagnetických materiálů

**Feromagnetické materiály** (železo, ocel, nikl, kobalt, permalloy, ferity) mají velmi vysokou relativní permeabilitu ($\mu_r \gg 1$) a silně nelineární magnetizační charakteristiku $B = f(H)$.

- **Hystereze** je závislost aktuálního magnetického stavu feromagnetického materiálu na předchozích stavech jeho zmagnetování (magnetická paměť materiálu).
- **Odmagnetování vzorku:** Pokud chceme měřit jinou magnetizační charakteristiku než hlavní (mezní) hysterezní smyčku – například **křivku prvotní magnetizace** – **je nutné vzorek před každým počátkem měření důkladně odmagnetovat** (obvykle střídavým magnetickým polem s amplitudou postupně klesající od nasycení až k nule).

### Klíčové body hysterezní smyčky

```text
                B ^
                  |          .-------*  (+H_max, +B_max) nasycení
                  |       .-'     .-'/
             B_r  +-----*       .'  /   <-- hysterezní smyčka
                  |    /       /   /
                  |   /       /   /     <-- křivka prvotní magnetizace
       -H_c       |  /       /   /          (vychází z počátku 0,0)
   -------+-------*-+-------+---*-----+--------> H
                  |/       /   /  +H_c
                  /       /   /
                 /|      /   /
                / |   .-'   /
               /  '--*-----' -B_r
              *-----'
```

- **$B_r$ – remanentní (zbytková) indukce:** Magnetická indukce, která zůstává v materiálu po snížení budicího pole $H$ na nulu ($H = 0$).
- **$H_c$ – koercitivní intenzita (síla):** Opačná intenzita magnetického pole, kterou musíme na materiál zapůsobit, abychom zbytkovou indukci $B_r$ snížili zpět na nulu ($B = 0$).
- **Plocha hysterezní smyčky** je přímo úměrná energii přeměněné v teplo při jednom cyklu přemagnetování v jednotkovém objemu materiálu (**hysterezní ztráty**).

### Magneticky měkké vs. magneticky tvrdé materiály

| Typ materiálu | Tvar smyčky | $H_c$ | $B_r$ | Příklady a použití |
| :--- | :--- | :--- | :--- | :--- |
| **Magneticky měkké** | Úzká, strmá, malá plocha (malé ztráty) | Velmi malé ($< 100\,\text{A/m}$) | Střední až vysoké | Transformátorové plechy (Fe-Si), permalloy, ferity – jádra transformátorů, cívek, motorů. |
| **Magneticky tvrdé** | Široká, velká plocha | Velké ($> 10^4\,\text{A/m}$) | Vysoké | AlNiCo, feritové magnety, $\text{NdFeB}$, $\text{SmCo}$ – trvalé magnety. |

---

## Měření hysterezní smyčky (ferograf s elektronickým integrátorem)

Pro přesné měření magnetických vlastností materiálu bez vlivu vzduchové mezery se vzorek zhotovuje ve tvaru **uzavřeného prstence (toroidu / Rowlandova prstence)** se středním průměrem $d_s$ (střední délka siločáry $l_s = \pi d_s$) a průřezem jádra $S_{\text{Fe}}$. Na toroid jsou navinuta dvě vinutí:
- **budicí (primární) vinutí $N_1$**,
- **měřicí (sekundární) vinutí $N_2$**.

### Schéma měření

```text
                       +---( A )---+
                       |           |
   +---+    přepínač   |       (((( )))) toroid (N_1, N_2)     +---------------+
   | I |---[ X-pól ]---+       (  Fe   )---------------------->| Elektronický  |
   +---+               |       (((( ))))                       |  integrátor   |---+
     |                 |           |                           |  (G / int.)   |   |
     +-----------------+---[ R_B ]-+                           +---------------+   |
                            |   |                                                  v (Y)
                            v   v  u_RB                                      +-----------+
                            +----------------------------------------------->| Zapisovač |
                                              (osa X ~ H)                    |  (X - Y)  |
                                                                             +-----------+
```

1. **Osa X (úměrná intenzitě $H$):** Proměnný zdroj proudu `I` s přepínačem polarity (komutátorem) dodává budicí proud $I_M$ přes ampérmetr `A`, budicí vinutí $N_1$ a přesný **bočník $R_B$**. Úbytek napětí na bočníku $u_{RB} = R_B \cdot I_M$ se přivádí na vstup X zapisovače (nebo osciloskopu).
2. **Osa Y (úměrná indukci $B$):** Při změně proudu (přemagnetování z $-I_{M,\max}$ na $+I_{M,\max}$) se v sekundárním vinutí $N_2$ indukuje napětí podle Faradayova zákona:
   $$u_2(t) = -N_2 \frac{d\Phi}{dt} = -N_2 S_{\text{Fe}} \frac{dB}{dt}$$
   Toto napětí integruje **elektronický integrátor** (s integrační konstantou $k_{\text{int}} = R \cdot C$), čímž na jeho výstupu získáme napětí přímo úměrné změně indukce $\Delta B$:
   $$u_{\text{int}} = \frac{1}{k_{\text{int}}} \int u_2(t)\,dt \implies \Delta B = \frac{k_{\text{int}} \cdot \Delta U_{\text{int}}}{S_{\text{Fe}} \cdot N_2}$$

### Výpočtové vztahy ze záznamu X–Y zapisovače

Označme citlivost zapisovače v ose X jako $k_x$ $[\text{V/cm}]$, v ose Y jako $k_y$ $[\text{V/cm}]$ a odečtené maximální výchylky $l_{H\max}$, $l_{B\max}$ $[\text{cm}]$:

1. **Maximální intenzita magnetického pole $H_{\max}$:**
   $$H_{\max} = \frac{N_1 \cdot I_{M,\max}}{\pi d_s} = \frac{N_1 \cdot l_{H\max} \cdot k_x}{R_B \cdot \pi d_s}$$

2. **Dvojnásobek maximální indukce $2 B_{\max}$** (rozpětí smyčky od $-B_{\max}$ do $+B_{\max}$):
   $$2 B_{\max} = \frac{k_{\text{int}} \cdot \Delta U_{2\max}}{S_{\text{Fe}} \cdot N_2} = \frac{k_{\text{int}} \cdot 2 l_{B\max} \cdot k_y}{S_{\text{Fe}} \cdot N_2}$$

---

## Další metody měření magnetických veličin a materiálů (doplnění učiva ELM)

### 1. Měření magnetické indukce $B$ a magnetického toku $\Phi$

- **Indukční metoda (měřicí cívka + fluxmetr / balistický galvanometr):**
  - Měřicí cívku známé plochy závitů $N \cdot S$ vložíme do měřeného pole a rychle ji **vytáhneme** (změna toku $\Delta\Phi = B \cdot S$) nebo **otočíme o $180^\circ$** ($\Delta\Phi = 2 B \cdot S$).
  - Vzniklý napěťový impulz $\int u\,dt = N \cdot \Delta\Phi$ se měří **balistickým galvanometrem**, **fluxmetrem** (magnetoelektrický přístroj s minimálním direktivním momentem) nebo **elektronickým integrátorem**.
  - Pro střídavé pole stačí cívku nechat v klidu a změřit efektivní indukované napětí: $U = 4{,}44 \cdot f \cdot N \cdot S \cdot B_m$.
- **Hallova sonda (Hallův jev):**
  - Polovodičovou destičkou (např. $\text{InSb}$, $\text{InAs}$, $\text{GaAs}$) o tloušťce $d$ prochází konstantní řídicí proud $I$. Působením kolmého magnetického pole $B$ se Lorentzovou silou vychylují nosiče náboje a na příčných elektrodách vzniká **Hallovo napětí**:
    $$U_H = R_H \cdot \frac{I \cdot B}{d}$$
  - **Výhody:** Měří **stejnosměrné i střídavé** magnetické pole, bodové měření ve velmi úzkých vzduchových mezerách (např. ve strojích), přímý elektrický výstup (teslametry).
- **Magnetorezistivní sondy (AMR, GMR):** Využívají změnu elektrického odporu feromagnetické tenké vrstvy vlivem magnetického pole (vysoká citlivost pro slabá pole, elektronické kompasy).
- **Fluxgate (saturabilní) magnetometry:** Pro velmi slabá magnetická pole (např. zemské pole, rozlišení v řádu $\text{nT}$).
- **Jaderná magnetická rezonance (NMR):** Nejpřesnější absolutní metoda měření homogenních silných magnetických polí (převádí měření $B$ na měření rezonanční frekvence precese protonů).

### 2. Statická a dynamická metoda měření hysterezní smyčky

- **Statická (bodová / balistická) metoda:** Budicí proud se skokově mění nebo komutuje a pro každý bod se čte výchylka balistického galvanometru (nebo integrátoru). Vylučuje vliv vířivých proudů – dává čistou statickou smyčku.
- **Dynamická metoda (střídavý ferograf):** Toroid je buzen střídavým proudem (např. $50\,\text{Hz}$). Měřená smyčka je širší než statická o složku odpovídající vířivým proudům; smyčku lze sledovat v reálném čase na osciloskopu v režimu X–Y.

### 3. Měření měrných ztrát v železe – Epsteinův přístroj

Pro normalizované zkoušení transformátorových a dynamových plechů se používá **Epsteinův přístroj**:
- Pásy zkoušených plechů normalizovaných rozměrů ($280 \times 30\,\text{mm}$ nebo $305 \times 30\,\text{mm}$) se skládají s přeplátovanými rohy do **čtvercového magnetického rámce** (25 cm Epsteinův rámec), na jehož čtyřech stranách jsou navinuty primární (budicí) a sekundární (měřicí) cívky.
- Měří se **wattmetrem** celkové ztráty v železe $\Delta P_{\text{Fe}}$ při přesně definované maximální indukci (obvykle $B_m = 1{,}0\,\text{T}$ nebo $1{,}5\,\text{T}$ při $50\,\text{Hz}$) a zaručeném sinusovém průběhu magnetického toku (kontroluje se usměrňovačovým voltmetrem střední hodnoty $U_{\text{stř}}$ připojeným na sekundární vinutí, protože $U_{\text{stř}} = 4 f N_2 S_{\text{Fe}} B_m$ nezávisí na tvaru napětí).
- Celkové ztráty v železe se skládají ze dvou složek:
  $$\Delta P_{\text{Fe}} = \Delta P_h + \Delta P_v = k_h \cdot f \cdot B_m^2 + k_v \cdot f^2 \cdot d^2 \cdot B_m^2$$
  kde $\Delta P_h$ jsou **hysterezní ztráty** (úměrné $f$) a $\Delta P_v$ jsou **ztráty vířivými proudy** (úměrné $f^2$ a čtverci tloušťky plechu $d^2$). Měřením při dvou různých frekvencích lze obě složky oddělit. Výsledek se udává jako **měrné ztráty** ve $\text{W/kg}$ (např. $p_{1{,}5/50}$).

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/25-sken-01.jpg)
