# Úloha č. 1 – Statická charakteristika převodníku polohy a clony

> **Předmět:** AUT | **Téma:** Statická charakteristika odporového převodníku polohy na napětí a měřicí clony průtokoměru

## Zadání

1. Pro odporový převodník polohy na napětí změřte statickou charakteristiku při vstupním napětí $U_0 = 10\ \text{V}$:
   - bez zátěže ($R_z = \infty$),
   - se zatěžovacím rezistorem $R_z = 60\ \Omega$.
   Vypočtěte relativní odchylky od lineárního průběhu a výsledky vyneste do grafu.
2. Změřte statickou charakteristiku clony pro měření průtoku (průtokoměr). Pro zvolený bod charakteristiky určete statickou citlivost a navrhněte princip linearizace charakteristiky sériovým korekčním členem.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / poznámka |
| :-: | :--- | :--- |
| 1 | Zdroj stejnosměrného napětí | Tesla BK 126, rozsah $0\text{–}20\ \text{V}$ (nastaveno $U_0 = 10\ \text{V}$) |
| 2 | Odporový převodník polohy (posuvný rezistor) | Délka dráhy $L = 255\ \text{mm}$ |
| 3 | Zatěžovací rezistor | $R_z = 60\ \Omega$ |
| 4 | Voltmetr | Měření výstupního napětí $U_n$ |
| 5 | Průtokoměr s clonou a rtuťovým diferenčním manometrem | Zásobník o průměru $D = 630\ \text{mm}$ |
| 6 | Stopky | Měření času plnění/vypouštění $\Delta t$ |

## Teoretický rozbor a schéma zapojení

### Převodník polohy na napětí

Ideální (nezatížená) lineární statická charakteristika odporového převodníku polohy délky $L = 255\ \text{mm}$ napájeného napětím $U_0$:

$$U_v = U_0 \cdot \frac{X}{L} \quad [\text{V}]$$

Relativní odchylka naměřeného napětí $U_n$ od ideální lineární hodnoty $U_v$:

$$\delta = \frac{U_v - U_n}{U_v} \cdot 100 \quad [\%]$$

```text
          +---------o-----------o---------+
          |         |                     |
         (+)      +---+                   |
      (  =  ) U0  | R |<--+----o-----+    |
         (-)      |   |   |    |     |    |
          |       +---+   |   (V)  [ Rz ] |   (Rz = 60 Ω se zátěží,
          |         |     |    |     |    |    odpojeno bez zátěže)
          +---------o-----+----o-----+----+
```

### Clona pro měření průtoku

U měřicí clony se objemový průtok $Q_V$ určuje z tlakového spádu $\Delta p$ snímaného rtuťovým diferenčním manometrem ($\Delta h_{\text{Hg}}$). Statická charakteristika clony má kvadratický průběh ($\Delta p \propto Q_V^2$), který lze linearizovat zařazením sériového korekčního členu (odmocňovače):

```text
  Qv       +---------+      Δp      +------------------+       Qv
  -------->|  Clona  |------------->|  Korekční člen   |---------->
           +---------+              +------------------+
```

Použité vztahy ($\Delta h_{\text{H}_2\text{O}} = 100\ \text{mm} = 1\ \text{dm}$, $\rho_{\text{Hg}} = 13{,}6 \cdot 10^3\ \text{kg}\cdot\text{m}^{-3}$, $g = 9{,}81\ \text{m}\cdot\text{s}^{-2}$, $D = 630\ \text{mm} = 6{,}3\ \text{dm}$):

$$\Delta p = \Delta h_{\text{Hg}} \cdot \rho_{\text{Hg}} \cdot g \quad [\text{Pa}], \qquad S = \frac{\pi \cdot D^2}{4} \quad [\text{dm}^2]$$

$$\Delta V_{\text{H}_2\text{O}} = \Delta h_{\text{H}_2\text{O}} \cdot S \quad [\text{l}], \qquad Q_V = \frac{\Delta V_{\text{H}_2\text{O}}}{\Delta t} \quad [\text{l}\cdot\text{min}^{-1}]$$

## Postup měření

### Část 1 – Převodník polohy na napětí

1. Zapojíme obvod podle schématu a na zdroji nastavíme napájecí napětí $U_0 = 10\ \text{V}$.
2. Jezdce posuvného rezistoru nastavíme do výchozí polohy $X = 0\ \text{mm}$.
3. Posouváme jezdce po krocích $\Delta X = 25\ \text{mm}$ v rozsahu $25\text{–}250\ \text{mm}$ a při odpojené zátěži odečítáme napětí $U_{n1}$.
4. Připojíme zatěžovací rezistor $R_z = 60\ \Omega$ a měření zopakujeme pro napětí $U_{n2}$.
5. Vypočteme teoretické hodnoty $U_v$ a relativní odchylky $\delta_1, \delta_2$ a sestrojíme graf statických charakteristik.

### Část 2 – Clona pro měření průtoku

1. Ventilem průtokoměru postupně nastavujeme velikost tlakového rozdílu $\Delta h_{\text{Hg}}$ na rtuťovém diferenčním manometru.
2. Pro každé nastavení změříme stopkami čas $\Delta t$, za který se hladina v zásobníku změní o $\Delta h_{\text{H}_2\text{O}} = 100\ \text{mm}$.
3. Vypočítáme tlakový spád $\Delta p$, přetečený objem $\Delta V_{\text{H}_2\text{O}}$ a objemový průtok $Q_V$.

## Naměřené hodnoty a výpočty

### Převodník polohy na napětí

| Veličina | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| $X\ [\text{mm}]$ | 25 | 50 | 75 | 100 | 125 | 150 | 175 | 200 | 225 | 250 |
| $U_v\ [\text{V}]$ | 0,98 | 1,96 | 2,94 | 3,92 | 4,90 | 5,88 | 6,86 | 7,84 | 8,82 | 9,80 |
| $U_{n1}\ [\text{V}]$ *(bez zátěže, $R_z = \infty$)* | 0,762 | 1,793 | 2,691 | 3,701 | 4,748 | 5,697 | 6,537 | 7,525 | 8,702 | 9,686 |
| $\delta_1\ [\%]$ | 22,24 | 8,52 | 8,47 | 5,59 | 3,10 | 3,11 | 4,71 | 4,02 | 1,34 | 1,16 |
| $U_{n2}\ [\text{V}]$ *(se zátěží $R_z = 60\ \Omega$)* | 0,556 | 1,009 | 1,385 | 1,745 | 2,145 | 2,617 | 3,253 | 4,226 | 5,801 | 8,861 |
| $\delta_2\ [\%]$ | 43,27 | 48,52 | 52,89 | 55,48 | 56,22 | 55,49 | 52,58 | 46,10 | 34,23 | 9,58 |

![Statická charakteristika odporového převodníku polohy](obrazky/01-graf-prevodnik-polohy.png)

**Příklad výpočtu (pro $X = 25\ \text{mm}$):**

$$U_v = U_0 \cdot \frac{X}{L} = 10 \cdot \frac{25}{255} = 0{,}98\ \text{V}$$

$$\delta_1 = \frac{U_v - U_{n1}}{U_v} \cdot 100 = \frac{0{,}98 - 0{,}762}{0{,}98} \cdot 100 = 22{,}24\ \%$$

$$\delta_2 = \frac{U_v - U_{n2}}{U_v} \cdot 100 = \frac{0{,}98 - 0{,}556}{0{,}98} \cdot 100 = 43{,}27\ \%$$

### Clona pro měření průtoku

| Veličina | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| $\Delta h_{\text{Hg}}\ [\text{mm}]$ | 1 | 2 | 4 | 10 | 18 | 35 | 58 | 71 |
| $\Delta p\ [\text{Pa}]$ | 133,4 | 266,8 | 533,6 | 1334 | 2401 | 4670 | 7738 | 9473 |
| $\Delta V_{\text{H}_2\text{O}}\ [\text{l}]$ | 31,2 | 31,2 | 31,2 | 31,2 | 31,2 | 31,2 | 31,2 | 31,2 |
| $\Delta t\ [\text{s}]$ | 120 | 84 | 58,5 | 39 | 33 | 22 | 19 | 17 |
| $Q_V\ [\text{l}\cdot\text{min}^{-1}]$ | 15,6 | 22,3 | 32,0 | 48,0 | 56,7 | 85,1 | 98,5 | 110,1 |

**Příklad výpočtu (pro $\Delta h_{\text{Hg}} = 1\ \text{mm}$):**

$$\Delta p = \Delta h_{\text{Hg}} \cdot \rho_{\text{Hg}} \cdot g = 1 \cdot 10^{-3} \cdot 13{,}6 \cdot 10^3 \cdot 9{,}81 = 133{,}4\ \text{Pa}$$

$$S = \frac{\pi \cdot D^2}{4} = \frac{\pi \cdot 6{,}3^2}{4} = 31{,}2\ \text{dm}^2, \qquad \Delta V_{\text{H}_2\text{O}} = \Delta h_{\text{H}_2\text{O}} \cdot S = 1 \cdot 31{,}2 = 31{,}2\ \text{l}$$

$$Q_V = \frac{\Delta V_{\text{H}_2\text{O}}}{\Delta t} = \frac{31{,}2}{120 / 60} = 15{,}6\ \text{l}\cdot\text{min}^{-1}$$

## Závěr

U odporového převodníku polohy na napětí se nezatížená statická charakteristika ($U_{n1}$) velmi dobře blíží ideální přímce (ve většině rozsahu je relativní odchylka $\delta_1$ do $8{,}5\ \%$). Připojením zatěžovacího rezistoru $R_z = 60\ \Omega$ se charakteristika výrazně prohýbá pod ideální přímku a odchylka od linearity $\delta_2$ dosahuje uprostřed dráhy přes $56\ \%$.

U průtokoměru s měřicí clonou roste objemový průtok $Q_V$ s rostoucím tlakovým spádem $\Delta p$ nelineárně (odmocninová závislost $Q_V \propto \sqrt{\Delta p}$, resp. $\Delta p \propto Q_V^2$). Pro dosažení lineárního výstupního signálu úměrného průtoku je proto nutné zařadit sériový odmocňovací korekční člen.
