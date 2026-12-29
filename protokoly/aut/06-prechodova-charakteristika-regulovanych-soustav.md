# Úloha č. 6 – Přechodová charakteristika regulovaných soustav

> **Předmět:** AUT | **Téma:** Měření přechodové charakteristiky jednokapacitní a čtyřkapacitní statické regulované soustavy

## Zadání

Pomocí zapisovače změřte přechodové charakteristiky na modelu statických regulovaných soustav:
1. **jednokapacitní soustavy** (1. řádu),
2. **čtyřkapacitní soustavy** (4. řádu).

Z naměřených přechodových charakteristik určete charakteristické časové konstanty soustav (dobu průtahu $T_u$ a dobu náběhu $T_n$) a ohodnoťte jejich regulovatelnost.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / poznámka |
| :-: | :--- | :--- |
| 1 | Zdroj stejnosměrného napětí | Rozsah $0\text{–}10\ \text{V}$, nastaveno skokové napětí $+5\ \text{V}$ |
| 2 | Model regulované soustavy | Sestavitelný jako jednokapacitní (RC) a čtyřkapacitní (4× RC) |
| 3 | Zapisovač s termopapírem | Posuv papíru $v = 1200\ \text{mm}\cdot\text{h}^{-1}$ ($1\ \text{mm} \equiv 3\ \text{s}$), rozsah $10\ \text{V}$ |
| 4 | Propojovací vodiče a termopapír | — |

## Teoretický rozbor a schéma zapojení

Přechodová charakteristika je časová odezva výstupní (regulované) veličiny $y(t)$ na skokový vstupní signál při nulových počátečních podmínkách.

Při rychlosti posuvu papíru zapisovače $v = 1200\ \text{mm}\cdot\text{h}^{-1} = \frac{1200\ \text{mm}}{3600\ \text{s}} = \frac{1}{3}\ \text{mm}\cdot\text{s}^{-1}$ odpovídá $1\ \text{mm}$ délky záznamu času $k = 3\ \text{s}$ (tj. $1\ \text{cm} \equiv 30\ \text{s}$). Časová konstanta se ze záznamu vypočte jako:

$$T = l \cdot k \quad [\text{s}]$$

kde $l$ je naměřená vzdálenost na časové ose záznamu v $\text{mm}$ a $k = 3\ \text{s}\cdot\text{mm}^{-1}$.

Regulovatelnost soustavy se posuzuje poměrem doby průtahu $T_u$ a doby náběhu $T_n$, určených pomocí tečny v inflexním bodě přechodové charakteristiky:
- $\dfrac{T_u}{T_n} < 0{,}1$: soustava je **velmi snadno regulovatelná**,
- $0{,}1 \le \dfrac{T_u}{T_n} < 0{,}3$: soustava je **dobře regulovatelná**,
- $\dfrac{T_u}{T_n} < 1$: soustava je **regulovatelná** (s rostoucím poměrem obtížněji).

### Celkové schéma měření

![Schéma zapojení měření přechodové charakteristiky](obrazky/06-zapojeni-mereni-prechodove-charakteristiky.png)

### Modely regulovaných soustav

![Model jednokapacitní soustavy RC](obrazky/06-model-jednokapacitni-soustavy.png)

![Model čtyřkapacitní soustavy 4× RC](obrazky/06-model-ctyrkapacitni-soustavy.png)

## Postup měření

1. Zapojíme obvod podle schématu nejprve s modelem jednokapacitní soustavy (článek RC).
2. Na zdroji stejnosměrného napětí nastavíme skokové napětí $+5\ \text{V}$.
3. Na zapisovači nastavíme napěťový rozsah $10\ \text{V}$, rychlost posuvu papíru $v = 1200\ \text{mm}\cdot\text{h}^{-1}$ ($1\ \text{mm} \equiv 3\ \text{s}$) a zapneme ohřev termopísače.
4. Současně sepneme spínač (připojíme vstup soustavy na $+5\ \text{V}$) a spustíme posuv papíru zapisovače.
5. Po ustálení výstupního napětí záznam ukončíme, přepojíme model na čtyřkapacitní soustavu (4× RC) a postup zopakujeme.
6. Do záznamů sestrojíme tečny (v počátku u soustavy 1. řádu, v inflexním bodě u soustavy 4. řádu), odečteme vzdálenosti $l_u, l_n$ a vypočítáme časové konstanty i poměr regulovatelnosti.

## Naměřené hodnoty a výpočty

### Jednokapacitní soustava (1. řádu)

![Naměřená přechodová charakteristika jednokapacitní soustavy](obrazky/06-graf-jednokapacitni-soustava.jpg)

- Odečtená délka doby náběhu (časové konstanty): $l_n = 20\ \text{mm}$ ($2{,}0\ \text{cm}$)
- Doba průtahu: $T_u = 0\ \text{s}$
- Časová konstanta (doba náběhu):

$$T_n = l_n \cdot k = 20 \cdot 3 = 60\ \text{s} = 1\ \text{min}$$

- Přibližná doba ustálení ($t_u \approx 3 \cdot T_n$):

$$t_{\text{ust}} \approx 3 \cdot T_n = 3 \cdot 60 = 180\ \text{s} = 3\ \text{min}$$

### Čtyřkapacitní soustava (4. řádu)

![Naměřená přechodová charakteristika čtyřkapacitní soustavy s tečnou a vyznačením Tu a Tn](obrazky/06-graf-ctyrkapacitni-soustava.png)

- Odečtená délka doby průtahu: $l_u = 15\ \text{mm}$ ($1{,}5\ \text{cm}$)
- Odečtená délka doby náběhu: $l_n = 30{,}5\ \text{mm}$ ($3{,}05\ \text{cm}$)
- Časové konstanty soustavy:

$$T_u = l_u \cdot k = 15 \cdot 3 = 45\ \text{s}$$

$$T_n = l_n \cdot k = 30{,}5 \cdot 3 = 91{,}5\ \text{s}$$

- Poměr regulovatelnosti:

$$\frac{T_u}{T_n} = \frac{45}{91{,}5} = 0{,}49 < 1$$

## Závěr

Z naměřených přechodových charakteristik vyplývá, že obě soustavy mají statický (proporcionální) charakter přechodu. Jednokapacitní soustava je soustavou 1. řádu bez doby průtahu ($T_u = 0\ \text{s}$, $T_n = 60\ \text{s}$), jejíž odezva exponenciálně roste ihned od počátku a ustálí se za kratší dobu. Čtyřkapacitní soustava je soustavou 4. řádu s charakteristickým esovitým průběhem a inflexním bodem ($T_u = 45\ \text{s}$, $T_n = 91{,}5\ \text{s}$). Vzhledem k poměru $\frac{T_u}{T_n} = 0{,}49 < 1$ je čtyřkapacitní soustava regulovatelná, avšak hůře než soustava jednokapacitní.
