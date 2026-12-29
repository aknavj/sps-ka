# 1. Elektrický obvod

> **Téma:** Definice a části elektrického obvodu, základní elektrické veličiny, Ohmův a Kirchhoffovy zákony, ideální a reálné zdroje, pasivní součástky, schematické značky a jejich sériové/paralelní řazení.

> Schéma, základní součástky, elektrické veličiny, Ohmův a Kirchhoffovy zákony, zdroje, výkon a řazení prvků.

## Definice a části elektrického obvodu

**Elektrický obvod** je vodivé spojení elektrických prvků (součástek), například rezistorů, kondenzátorů, cívek, diod, tranzistorů a spínačů. Tyto prvky vytvářejí uzavřenou vodivou cestu pro průchod elektrického proudu a plní požadovanou funkci (např. napájení spotřebiče, zesilování signálu, filtraci, vytváření oscilací apod.).

Běžný elektrický obvod se obvykle skládá ze čtyř základních částí:

1. **Elektrický zdroj** – dodává obvodu elektrickou energii a udržuje napětí mezi svorkami (např. baterie, síťový zdroj, generátor).
2. **Vypínač (spínač)** – slouží k uzavírání a rozpojování obvodu (ovládací prvek).
3. **Elektrický spotřebič (zátěž)** – přeměňuje elektrickou energii na jiný druh energie (světelnou, tepelnou, mechanickou apod.).
4. **Spojovací vodiče** – propojují jednotlivé prvky obvodu.

Elektrický obvod se graficky znázorňuje pomocí **elektrického schématu**, ve kterém jsou součástky zakresleny normalizovanými schematickými značkami a jejich propojení čarami.

![Schéma elektrického obvodu pro měření odporu Ohmovou metodou](obrazky/01-obr-01.png)

*Příklad jednoduchého stejnosměrného obvodu: měření neznámého odporu $R_x$ pomocí ampérmetru (A) a voltmetru (V) s vnitřním odporem $R_V$.*

### Topologické pojmy v obvodu

- **Uzel** – místo obvodu, kde se stýkají alespoň tři vodiče (větve).
- **Větev** – část obvodu mezi dvěma sousedními uzly, kterou prochází stejný proud.
- **Smyčka** – jakákoli uzavřená cesta obvodem složená z větví, v níž se žádný uzel neopakuje.

---

## Základní elektrické veličiny

| Veličina | Značka | Jednotka | Vztah | Charakteristika |
| :--- | :---: | :---: | :---: | :--- |
| **Elektrický náboj** | $Q$ | $\text{C}$ (coulomb) | $Q = I \cdot t$ | Základní vlastnost částic hmoty; elementární náboj $e \approx 1{,}602 \cdot 10^{-19}\,\text{C}$. |
| **Elektrické napětí** | $U$ | $\text{V}$ (volt) | $U = \dfrac{W}{Q}$ | Rozdíl elektrických potenciálů mezi dvěma body ($U = \varphi_1 - \varphi_2$); práce na přenesení jednotkového náboje. |
| **Elektrický proud** | $I$ | $\text{A}$ (ampér) | $I = \dfrac{Q}{t}$ | Uspořádaný pohyb nosičů náboje; dohodnutý (technický) směr proudu je od kladného pólu k zápornému (opačně než pohyb elektronů v kovech). |
| **Elektrický odpor** | $R$ | $\Omega$ (ohm) | $R = \dfrac{U}{I}$ | Schopnost vodiče nebo součástky bránit průchodu elektrického proudu. |
| **Elektrická vodivost** | $G$ | $\text{S}$ (siemens) | $G = \dfrac{1}{R} = \dfrac{I}{U}$ | Převrácená hodnota elektrického odporu; udává, jak dobře prvek vede proud. |

### Elektrická práce a výkon

Při průchodu stejnosměrného proudu spotřebičem vykonává elektrické pole **elektrickou práci** $W$ (jednotka joule, $\text{J}$, v praxi také $\text{kWh}$):

$$W = U \cdot I \cdot t = R \cdot I^2 \cdot t = \frac{U^2}{R} \cdot t$$

**Elektrický výkon** $P$ (jednotka watt, $\text{W}$) vyjadřuje práci vykonanou za jednotku času:

$$P = \frac{W}{t} = U \cdot I = R \cdot I^2 = \frac{U^2}{R}$$

U rezistorů se elektrická energie mění na teplo (Jouleův zákon). Účinnost přenosu či přeměny energie se vyjadřuje poměrem výkonu užitečného a příkonu:

$$\eta = \frac{P_{\text{výst}}}{P_{\text{vst}}} \cdot 100\,\%$$

---

## Základní zákony elektrických obvodů

### Ohmův zákon

Proud procházející lineárním vodičem (rezistorem) je přímo úměrný napětí na jeho svorkách a nepřímo úměrný jeho odporu:

$$I = \frac{U}{R} \qquad \Longleftrightarrow \qquad U = R \cdot I \qquad \Longleftrightarrow \qquad R = \frac{U}{I}$$

Pro uzavřený obvod se zdrojem o elektromotorickém napětí $U_0$ a vnitřním odporu $R_i$ připojeným k zátěži $R_z$ platí:

$$I = \frac{U_0}{R_i + R_z}$$

### 1. Kirchhoffův zákon (zákon proudový / pro uzly)

Algebraický součet všech proudů vstupujících do uzlu a vystupujících z uzlu se rovná nule (vyjadřuje zákon zachování elektrického náboje):

$$\sum_{k=1}^{n} I_k = 0 \qquad \text{nebo} \qquad \sum I_{\text{vstupující}} = \sum I_{\text{vystupující}}$$

### 2. Kirchhoffův zákon (zákon napěťový / pro smyčky)

Algebraický součet napětí všech zdrojů v uzavřené smyčce se rovná algebraickému součtu úbytků napětí na všech prvcích této smyčky (vyjadřuje zákon zachování energie):

$$\sum U_{\text{zdrojů}} = \sum R_k \cdot I_k \qquad \text{resp.} \qquad \sum_{k=1}^{n} U_k = 0$$

---

## Elektrické zdroje (ideální a reálné)

Elektrický zdroj vytváří v obvodu napětí nebo proud. Podle chování při zatížení rozlišujeme zdroje napětí a zdroje proudu.

### Zdroj napětí

- **Ideální zdroj napětí** udržuje na svých svorkách konstantní napětí $U_0$ bez ohledu na odebíraný proud. Jeho vnitřní odpor je nulový ($R_i = 0$). Nelze jej zkratovat (proud by rostl nade všechny meze).
- **Reálný (skutečný) zdroj napětí** se modeluje jako sériové spojení ideálního zdroje napětí $U_0$ (napětí naprázdno) a vnitřního odporu $R_i$. Při zatížení klesá svorkové napětí $U$ v důsledku úbytku na vnitřním odporu:

$$U = U_0 - R_i \cdot I$$

- **Zkratový proud** (při $R_z = 0$): $I_k = \dfrac{U_0}{R_i}$.
- **Výkonové přizpůsobení** (maximální přenesený výkon do zátěže) nastává při $R_z = R_i$ (účinnost je tehdy $\eta = 50\,\%$).

### Zdroj proudu

- **Ideální zdroj proudu** dodává do obvodu konstantní proud $I_0$ bez ohledu na připojenou zátěž. Jeho vnitřní odpor je nekonečně velký ($R_i \to \infty$, vnitřní vodivost $G_i = 0$). Nesmí pracovat naprázdno (napětí by rostlo nade všechny meze).
- **Reálný zdroj proudu** se modeluje jako paralelní spojení ideálního zdroje proudu $I_0$ a vnitřního odporu $R_i$ (vodivosti $G_i$). Proud do zátěže je:

$$I = I_0 - \frac{U}{R_i}$$

Reálný zdroj napětí a reálný zdroj proudu jsou vzájemně ekvivalentní (převeditelné podle vztahů $U_0 = R_i \cdot I_0$ a $I_0 = U_0 / R_i$ při shodném $R_i$).

---

## Základní pasivní součástky a jejich schematické značky

### Rezistor

**Rezistor** je pasivní, lineární a kmitočtově nezávislá elektronická součástka, jejíž hlavní vlastností je elektrický odpor $R$ ($\Omega$). Slouží k omezování proudu, vytváření úbytků napětí (děliče napětí) a nastavování pracovních bodů aktivních prvků.

### Cívka

**Cívka** je dvoupólová pasivní součástka, zhotovená vinutím závitů vodiče v jedné či více vrstvách. Je lineární (u vzduchového jádra) a **kmitočtově závislá**. Jejím základním parametrem je **indukčnost $L$**, jejíž jednotkou je **henry ($\text{H}$)**. Čím více závitů cívka obsahuje, tím větší má indukčnost.

Cívky se dělí podle provedení na:
- **bez jádra (vzduchové)** – samonosné nebo vinuté na kostře,
- **s jádrem (feromagnetickým)** – mají podstatně větší indukčnost; vysouváním jádra se indukčnost zmenšuje (ladění).

![Schematická značka cívky bez jádra a cívky s jádrem](obrazky/01-obr-02.jpg)

### Kondenzátor

**Kondenzátor** je pasivní, lineární a **kmitočtově závislá** elektronická součástka. Jeho základní veličinou je elektrická **kapacita $C$**, jejíž jednotkou je **farad ($\text{F}$)**. Skládá se ze dvou vodivých elektrod, které nejsou vodivě spojeny a jsou odděleny izolantem (dielektrikem). Umožňuje uchovávat elektrický náboj v elektrostatickém poli.

### Přehled základních schematických značek

| Prvek | Typická schematická značka (ČSN EN 60617) | Popis |
| :--- | :--- | :--- |
| **Rezistor** | Obdélník se dvěma vývody | Pevný elektrický odpor $R$ |
| **Kondenzátor** | Dvě rovnoběžné čáry s mezerou | Pevná kapacita $C$ |
| **Cívka** | Řada obloučků (příp. s čarou nad nimi pro jádro) | Indukčnost $L$ |
| **Zdroj napětí (stejnosměrný)** | Dlouhá tenká čára ($+$) a krátká silná čára ($-$), nebo kruh se znaménky $+/-$ | Galvanický článek / zdroj $U_0$ |
| **Zdroj proudu** | Kruh se šipkou uvnitř (nebo dvěma protínajícími se kruhy) | Zdroj konstantního proudu $I_0$ |
| **Spínač** | Přerušený vodič s odklopeným pohyblivým kontaktem | Rozpojování / spínání obvodu |
| **Ampérmetr / Voltmetr** | Kruh s písmenem `A` / `V` | Ampérmetr se zapojuje **sériově**, voltmetr **paralelně** |

---

## Sériové a paralelní řazení prvků R, L, C

Při **sériovém řazení** prochází všemi prvky stejný proud ($I = I_1 = I_2 = \dots$) a celkové napětí je součtem dílčích napětí ($U = U_1 + U_2 + \dots$).

Při **paralelním řazení** je na všech prvcích stejné napětí ($U = U_1 = U_2 = \dots$) a celkový proud je součtem proudů v jednotlivých větvích ($I = I_1 + I_2 + \dots$).

| Součástka | Sériové spojení | Paralelní spojení | Dva prvky (zkrácený vzorec) |
| :--- | :--- | :--- | :--- |
| **Rezistory ($R$)** | $R = R_1 + R_2 + \dots + R_n$ | $\dfrac{1}{R} = \dfrac{1}{R_1} + \dfrac{1}{R_2} + \dots + \dfrac{1}{R_n}$ | Paralelně: $R = \dfrac{R_1 \cdot R_2}{R_1 + R_2}$ |
| **Cívky ($L$)** *(bez vzájemné indukčnosti)* | $L = L_1 + L_2 + \dots + L_n$ | $\dfrac{1}{L} = \dfrac{1}{L_1} + \dfrac{1}{L_2} + \dots + \dfrac{1}{L_n}$ | Paralelně: $L = \dfrac{L_1 \cdot L_2}{L_1 + L_2}$ |
| **Kondenzátory ($C$)** | $\dfrac{1}{C} = \dfrac{1}{C_1} + \dfrac{1}{C_2} + \dots + \dfrac{1}{C_n}$ | $C = C_1 + C_2 + \dots + C_n$ | Sériově: $C = \dfrac{C_1 \cdot C_2}{C_1 + C_2}$ |

### Napěťový a proudový dělič (pro rezistory)

- **Napěťový dělič** (sériové spojení $R_1$, $R_2$):
  $$U_2 = U \cdot \frac{R_2}{R_1 + R_2}$$
- **Proudový dělič** (paralelní spojení $R_1$, $R_2$):
  $$I_1 = I \cdot \frac{R_2}{R_1 + R_2}, \qquad I_2 = I \cdot \frac{R_1}{R_1 + R_2}$$
