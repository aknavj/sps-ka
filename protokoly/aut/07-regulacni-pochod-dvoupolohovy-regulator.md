# Úloha č. 7 – Regulační pochod s dvoupolohovým regulátorem

> **Předmět:** AUT | **Téma:** Měření regulačního pochodu dvoupolohového regulátoru s jednokapacitní a čtyřkapacitní regulovanou soustavou

## Zadání

Změřte regulační pochod **dvoupolohového (nespojitého) regulátoru** ve spojení se statickou regulovanou soustavou:
1. **jednokapacitní**,
2. **čtyřkapacitní**.

Nastavte žádanou hodnotu regulované veličiny $W = 5\ \text{V}$ se souměrnou hysterezí regulátoru $h = 1\ \text{V}$ (dolní přepínací mez $4{,}5\ \text{V}$, horní přepínací mez $5{,}5\ \text{V}$). Určete rozkmit regulované veličiny $\Delta y$, dobu regulace $T_r$ a periodu kmitů $T$ a porovnejte chování obou soustav.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / poznámka |
| :-: | :--- | :--- |
| 1 | Zdroj stejnosměrného napětí | $+10\ \text{V}$ |
| 2 | Dvoupolohový regulátor (R) | Žádaná hodnota $W = 5\ \text{V}$, souměrná hystereze $h = 1\ \text{V}$ |
| 3 | Model regulované soustavy (RS) | Jednokapacitní (RC) a čtyřkapacitní (4× RC) |
| 4 | Zapisovač s termopapírem | Posuv papíru $v = 1200\ \text{mm}\cdot\text{h}^{-1}$ ($1\ \text{mm} \equiv 3\ \text{s}$), rozsah $10\ \text{V}$ |
| 5 | Propojovací vodiče | — |

## Teoretický rozbor a schéma zapojení

U dvoupolohového regulátoru nabývá akční veličina pouze dvou hodnot (zapnuto / vypnuto), takže regulovaná veličina $y(t)$ trvale kmitá kolem žádané hodnoty $W$. Pro požadovanou hodnotu $W = 5\ \text{V}$ a souměrnou hysterezi (pásmo necitlivosti) $h = 1\ \text{V}$ leží přepínací meze regulátoru v bodech:

$$W_{\min} = W - \frac{h}{2} = 4{,}5\ \text{V}, \qquad W_{\max} = W + \frac{h}{2} = 5{,}5\ \text{V}$$

- **Jednokapacitní soustava:** Nemá dobu průtahu, takže rozkmit regulované veličiny odpovídá přibližně nastavené hysterezi regulátoru ($\Delta y \approx h$).
- **Čtyřkapacitní soustava:** Vlivem setrvačnosti (doby průtahu $T_u$) dochází k překmitům regulované veličiny za přepínací meze regulátoru, takže celkový rozkmit je větší než nastavená hystereze ($\Delta y = U_{\max} - U_{\min} > h$).

### Blokové schéma regulačního obvodu

![Blokové schéma regulačního obvodu s dvoupolohovým regulátorem](obrazky/07-schema-regulacniho-obvodu.png)

### Modely regulovaných soustav

![Model jednokapacitní soustavy RC](obrazky/06-model-jednokapacitni-soustavy.png)

![Model čtyřkapacitní soustavy 4× RC](obrazky/06-model-ctyrkapacitni-soustavy.png)

## Postup měření

1. Zapojíme regulační obvod podle schématu nejprve s jednokapacitní regulovanou soustavou.
2. Nastavíme napájecí napětí $+10\ \text{V}$ a na dvoupolohovém regulátoru nastavíme žádanou hodnotu $W = 5\ \text{V}$ a souměrnou hysterezi $h = 1\ \text{V}$ (přepínací meze $4{,}5\ \text{V}$ a $5{,}5\ \text{V}$).
3. Na zapisovači nastavíme napěťový rozsah $10\ \text{V}$, rychlost posuvu papíru $v = 1200\ \text{mm}\cdot\text{h}^{-1}$ ($1\ \text{mm} \equiv 3\ \text{s}$) a zapneme ohřev termopísače.
4. Spustíme posuv zapisovače a zaznamenáme regulační pochod včetně několika period ustálených kmitů.
5. Přepojíme model na čtyřkapacitní soustavu a postup zopakujeme.
6. Ze záznamů vyhodnotíme rozkmit regulované veličiny $\Delta y$, dobu regulace $T_r$ a periodu kmitů $T$.

## Naměřené hodnoty a výpočty

Převodní konstanta časové osy zapisovače při posuvu $v = 1200\ \text{mm}\cdot\text{h}^{-1}$ je $1\ \text{mm} \equiv 3\ \text{s}$.

### Jednokapacitní soustava

![Záznam regulačního pochodu dvoupolohového regulátoru s jednokapacitní soustavou](obrazky/07-graf-jednokapacitni-soustava.png)

$$\Delta y = U_{\text{h}} - U_{\text{d}} = 5{,}65 - 4{,}80 = 0{,}85\ \text{V}$$

$$T_r = 30\ \text{s}, \qquad T = 24\ \text{s}$$

### Čtyřkapacitní soustava

![Záznam regulačního pochodu dvoupolohového regulátoru se čtyřkapacitní soustavou](obrazky/07-graf-ctyrkapacitni-soustava.png)

$$\Delta y = U_{\max} - U_{\min} = 5{,}95 - 4{,}40 = 1{,}55\ \text{V}$$

$$T_r = 18\ \text{s}, \qquad T = 24\ \text{s}$$

## Závěr

Ve spojení s jednokapacitní soustavou má regulovaná veličina pilovitý průběh a výsledný rozkmit ($\Delta y = 0{,}85\ \text{V}$) se blíží nastavené hysterezi regulátoru $h = 1\ \text{V}$ bez výrazných překmitů. Ve spojení se čtyřkapacitní soustavou dochází vlivem její setrvačnosti a doby průtahu ke značným překmitům za nastavené přepínací meze ($\Delta y = 1{,}55\ \text{V} > h$), takže dvoupolohový regulátor u soustav vyššího řádu nedokáže udržet regulovanou veličinu v úzkém pásmu hystereze.
