# 3. Pasivní elektrické součástky

> **Téma:** Konstrukce, parametry, vlastnosti, dělení a použití základních pasivních součástek – rezistorů, kondenzátorů a cívek (induktorů).

> Rezistor, kondenzátor, cívka – konstrukce, druhy, základní vzorce, značení (řady E, barevný kód) a použití.

**Pasivní elektrické součástky** jsou prvky, které nemohou samy o sobě zesilovat výkon signálu (nemají vlastní zdroj energie; dodanou energii pouze spotřebovávají, nebo ji dočasně akumulují v elektrickém či magnetickém poli). Základními pasivními součástkami jsou **rezistor**, **kondenzátor** a **cívka**.

---

## Rezistor

**Rezistor** je pasivní, lineární a v ideálním případě kmitočtově nezávislá elektronická součástka, jejíž základní požadovanou vlastností je elektrický odpor $R$ ($\Omega$) žádané velikosti.

Odpor vodiče (odporového materiálu) o délce $l$, průřezu $S$ a měrném odporu $\rho$ je dán vztahem:

$$R = \rho \cdot \frac{l}{S}$$

### Rozdělení rezistorů

#### Podle konstrukčního provedení (počtu vývodů)
1. **Rezistory se dvěma vývody** – **pevné** a **nastavitelné** (proměnné, tzv. reostaty).
2. **Rezistory s více než dvěma vývody** – rezistory s pevnými odbočkami, **potenciometry** (pro častou regulaci uživatelem, např. hlasitosti) a **odporové trimry** (pro jednorázové dolaďování při výrobě či servisu). Jako nastavitelné rezistory (reostaty) lze zapojit potenciometry nebo trimry spojením běžce s jedním z krajních vývodů.

![Schematické značky rezistoru, odporového trimru a potenciometru](obrazky/03-obr-01.png)

*Schematické značky: a) pevný rezistor, b) odporový trimr, c) potenciometr (nastavitelný rezistor).*

#### Z technologického hlediska (podle odporového materiálu)
1. **Vrstvové rezistory** – tenká odporová vrstva (uhlíková, metalizovaná / kovová, metaloxidová) nanesená na keramickém tělísku. Pracují obvykle do teploty kolem $100\text{–}155\,^\circ\text{C}$. Mají minimální parazitní indukčnost, jsou vhodné i pro vysoké kmitočty. Kovové (metalizované) vynikají malou tolerancí a nízkým šumem.
2. **Drátové rezistory** – odporový drát (např. konstantan, manganin, kanthal) navinutý na keramické kostře. Vydrží vysoké teploty (až do $350\,^\circ\text{C}$) a velké zatížitelnosti (desítky až stovky wattů). **Nevýhoda:** vinutí vytváří velkou parazitní indukčnost, proto jsou vhodné jen pro stejnosměrný proud ($I_{\text{SS}}$) nebo nízké frekvence (pro VF lze použít tzv. bifilární vinutí).
3. **Hmotové (kompozitní) a SMD rezistory** – hmotové mají odporovou hmotu v celém objemu; **SMD rezistory** (čipové, pro povrchovou montáž) dnes tvoří většinu rezistorů v moderní elektronice.

### Základní parametry a značení rezistorů

Mezi nejdůležitější parametry rezistoru patří:
- **Jmenovitý odpor $R_N$** ($\Omega$, $\text{k}\Omega$, $\text{M}\Omega$) a **tolerance** (dovolená odchylka v $\%$, např. $\pm 1\,\%$, $\pm 5\,\%$).
- **Jmenovité zatížení (výkonová zatížitelnost) $P_N$** ($\text{W}$) – maximální výkon, který může rezistor trvale přeměnit na teplo bez poškození (např. $0{,}125\,\text{W}$, $0{,}25\,\text{W}$, $0{,}5\,\text{W}$, $1\,\text{W}$, $5\,\text{W}$).
- **Maximální provozní napětí $U_{\max}$** a **teplotní součinitel odporu $\alpha_R$**.

#### Řady vyvolených hodnot (řady E)
Aby nebylo nutné vyrábět libovolné hodnoty odporů, používají se normalizované geometrické řady **E6, E12, E24, E48, E96, E192**. Číslo za písmenem E udává počet základních hodnot v jedné dekádě (např. mezi $10\,\Omega$ a $100\,\Omega$) a odpovídá příslušné toleranci:
- **E6** ($\pm 20\,\%$): $1{,}0;\; 1{,}5;\; 2{,}2;\; 3{,}3;\; 4{,}7;\; 6{,}8$
- **E12** ($\pm 10\,\%$): $1{,}0;\; 1{,}2;\; 1{,}5;\; 1{,}8;\; 2{,}2;\; 2{,}7;\; 3{,}3;\; 3{,}9;\; 4{,}7;\; 5{,}6;\; 6{,}8;\; 8{,}2$
- **E24** ($\pm 5\,\%$), **E96** ($\pm 1\,\%$).

#### Barevný kód rezistorů (IEC 60062)
Vývodové rezistory se nejčastěji značí **4 proužky** (2 číslice + násobitel + tolerance) nebo **5 proužky** (3 číslice + násobitel + tolerance):

| Barva | Číslice | Násobitel | Tolerance |
| :--- | :---: | :---: | :---: |
| Černá | $0$ | $\times 10^0$ ($1$) | – |
| Hnědá | $1$ | $\times 10^1$ ($10$) | $\pm 1\,\%$ |
| Červená | $2$ | $\times 10^2$ ($100$) | $\pm 2\,\%$ |
| Oranžová | $3$ | $\times 10^3$ ($1\,\text{k}$) | – |
| Žlutá | $4$ | $\times 10^4$ ($10\,\text{k}$) | – |
| Zelená | $5$ | $\times 10^5$ ($100\,\text{k}$) | $\pm 0{,}5\,\%$ |
| Modrá | $6$ | $\times 10^6$ ($1\,\text{M}$) | $\pm 0{,}25\,\%$ |
| Fialová | $7$ | $\times 10^7$ ($10\,\text{M}$) | $\pm 0{,}1\,\%$ |
| Šedá | $8$ | – | $\pm 0{,}05\,\%$ |
| Bílá | $9$ | – | – |
| Zlatá | – | $\times 10^{-1}$ ($0{,}1$) | $\pm 5\,\%$ |
| Stříbrná | – | $\times 10^{-2}$ ($0{,}01$) | $\pm 10\,\%$ |

*Příklad (4 proužky):* červená – fialová – oranžová – zlatá $\Rightarrow 27 \times 10^3\,\Omega = 27\,\text{k}\Omega \pm 5\,\%$.

U **SMD rezistorů** se používá číselný kód, např. `472` $= 47 \times 10^2\,\Omega = 4{,}7\,\text{k}\Omega$, nebo písmenné značení desetinné čárky (`4K7` $= 4{,}7\,\text{k}\Omega$, `2R2` $= 2{,}2\,\Omega$).

---

## Kondenzátor

**Kondenzátor** je pasivní, lineární a **kmitočtově závislá** elektronická součástka. Základní vlastností kondenzátoru je **kapacita $C$** s jednotkou **farad ($\text{F}$)** (v praxi $\mu\text{F}$, $\text{nF}$, $\text{pF}$). Kapacita vyjadřuje schopnost kondenzátoru uchovat elektrický náboj $Q$ při daném napětí $U$:

$$C = \frac{Q}{U}$$

Kondenzátor se skládá ze dvou vodivých desek (*elektrod*) oddělených izolantem (*dielektrikem*). Na elektrody se přivádějí náboje opačné polarity, které se vzájemně přitahují elektrickou silou. Dielektrikum brání vzájemnému styku elektrod, a tím zabraňuje neutralizaci (vybití) nábojů.

Pro deskový kondenzátor s plochou elektrod $S$, vzdáleností $d$ a relativní permitivitou dielektrika $\varepsilon_r$ platí:

$$C = \varepsilon_0 \cdot \varepsilon_r \cdot \frac{S}{d}$$

kde $\varepsilon_0 \approx 8{,}854 \cdot 10^{-12}\,\text{F}\cdot\text{m}^{-1}$ je permitivita vakua.

### Chování v obvodu (kapacitní reaktance)

Stejnosměrný proud ideální kondenzátor po nabití nepropouští (chová se jako rozpojený obvod). Střídavému proudu o kmitočtu $f$ (úhlovém kmitočtu $\omega = 2\pi f$) klade **kapacitní reaktanci $X_C$**:

$$X_C = \frac{1}{\omega C} = \frac{1}{2\pi f C} \quad [\Omega]$$

S rostoucím kmitočtem reaktance kondenzátoru klesá. Energie uložená v elektrickém poli kondenzátoru je $W_E = \frac{1}{2} C U^2$. Kvalitu dielektrika vyjadřuje **ztrátový činitel $\tan\delta$** (čím menší, tím lepší kondenzátor).

![Schematická značka pevného a otočného (proměnného) kondenzátoru](obrazky/03-obr-02.jpg)

### Druhy kondenzátorů

#### 1. Pevné kondenzátory
- **Keramické** – velmi kvalitní (malé dielektrické ztráty, dobré VF vlastnosti), dnes nejvíce používané (včetně vícevrstvých SMD MLCC). Kapacity řádově $\text{pF}$ až desítky $\mu\text{F}$.
- **Fóliové (plastové – polyesterové, polypropylenové, polystyrenové)** – svitkové, velmi stabilní, malé ztráty, vhodné pro filtry, časovací obvody a audio techniku.
- **S papírovým dielektrikem** – svitkové (historicky běžné, dnes nahrazené fóliovými).
- **Z metalizovaného papíru (MP)** – elektrody tvoří tenká napařená kovová vrstva; jsou **samoregenerační** (odolné proti průrazu – při lokálním průrazu se tenká vrstva kovu v místě zkratu odpaří a izolace se obnoví).
- **Slídové** – vynikající teplotní stabilita a minimální ztráty; používají se v přesných obvodech s vysokým kmitočtem (VF oscilátory, filtry).
- **Elektrolytické (hliníkové, tantalové)** – jednou elektrodou je kov s velmi tenkou izolační vrstvou oxidu (dielektrikum), druhou je elektrolyt. Výhodou je **velká kapacita při malých rozměrech** ($\mu\text{F}$ až $\text{mF}$). **Nevýhoda:** jsou polarizované (nutno přísně dodržet polaritu $+ / -$, jinak hrozí zničení až exploze), mají větší svodový proud a omezenou životnost (vysychání elektrolytu).
- **Superkondenzátory** – extrémní kapacity (jednotky až tisíce faradů) při nízkém napětí; slouží pro zálohování pamětí a rekuperaci energie.

#### 2. Kondenzátory s proměnnou kapacitou
- **Otočné (ladicí)** – soustava pevných (stator) a otočných (rotor) desek se vzduchovým nebo fóliovým dielektrikem; mění se účinná překryvná plocha $S$ (ladění rozhlasových přijímačů).
- **Kapacitní trimry** – malé dolaďovací kondenzátory pro přesné nastavení rezonančních a VF obvodů.

### Použití kondenzátorů
Filtrace a vyhlazování napájecích napětí, blokování a oddělování stejnosměrné složky (vazební kondenzátory), frekvenční filtry a rezonanční obvody, časovací obvody (RC články), kompenzace účiníku v energetice.

---

## Cívka (induktor)

**Cívka** je dvoupólová pasivní součástka zhotovená vinutím závitů izolovaného vodiče v jedné nebo více vrstvách. Je lineární (bez feromagnetického jádra) a **kmitočtově závislá**. Cívkami získáváme potřebnou **indukčnost $L$**, jejíž jednotkou je **henry ($\text{H}$)** (v praxi $\text{mH}$, $\mu\text{H}$, $\text{nH}$). Čím více závitů $N$ cívka obsahuje, tím větší má indukčnost (u dlouhé válcové cívky roste indukčnost s druhou mocninou počtu závitů):

$$L = \mu_0 \cdot \mu_r \cdot \frac{N^2 \cdot S}{l}$$

kde $\mu_0 = 4\pi \cdot 10^{-7}\,\text{H}\cdot\text{m}^{-1}$ je permeabilita vakua, $\mu_r$ relativní permeabilita jádra, $N$ počet závitů, $S$ průřez cívky a $l$ délka magnetického obvodu.

### Chování v obvodu (induktivní reaktance)

Pro stejnosměrný proud představuje ideální cívka zkrat (v praxi jen malý činný odpor vinutí $R_v$). Střídavému proudu o kmitočtu $f$ klade **induktivní reaktanci $X_L$**:

$$X_L = \omega L = 2\pi f L \quad [\Omega]$$

S rostoucím kmitočtem reaktance cívky roste. Energie uložená v magnetickém poli cívky je $W_M = \frac{1}{2} L I^2$. Kvalitu cívky vyjadřuje **činitel jakosti $Q = \dfrac{X_L}{R_v}$**.

![Schematická značka cívky bez jádra a cívky s jádrem](obrazky/03-obr-03.png)

### Druhy cívek

#### 1. Cívky bez jádra (vzduchové)
Mají malé indukčnosti ($\text{nH}$ až jednotky $\mu\text{H}$), jsou zcela lineární (nedochází k přesycení jádra) a nemají jádrové ztráty. Používají se pro velmi vysoké kmitočty.
- **Samonosné** – vinuty ze silnějšího tuhého drátu, drží tvar bez podpory.
- **Vinuté na kostře** – vodič je navinut na nevodivé kostřičce (plast, keramika).
- **Vyleptané (planární) na plošném spoji** – spirálové motivy z měděné fólie přímo na DPS pro VF aplikace (GHz).

#### 2. Cívky s jádrem
Vložením feromagnetického jádra ($\mu_r \gg 1$) dosahují podstatně větší indukčnosti (typicky od desítek $\mu\text{H}$ přes $10\text{–}100\,\text{mH}$ až po jednotky $\text{H}$) při malých rozměrech a malém počtu závitů.
- **S feritovým jádrem** – určeny pro vyšší kmitočty (spínané zdroje, VF filtry, odrušovací tlumivky), protože ferit má velký měrný odpor a tím **malé ztráty vířivými proudy i malé hysterezní ztráty**. Posouváním feritového jádra (závitového jádra) lze indukčnost plynule dolaďovat.
- **Se železným (plechovým) jádrem** – složené ze vzájemně izolovaných křemíkových transformátorových plechů (omezení vířivých proudů); slouží pro nízké kmitočty ($50\,\text{Hz}$, tlumivky, transformátory).

### Použití cívek
Frekvenční filtry a výhybky, rezonanční a laděné VF obvody, akumulace energie ve spínaných zdrojích (DC/DC měniče), odrušovací tlumivky (potlačení VF rušení), elektromagnety, relé a transformátory.

---

## Souhrnné srovnání pasivních součástek

| Vlastnost | Rezistor ($R$) | Kondenzátor ($C$) | Cívka ($L$) |
| :--- | :--- | :--- | :--- |
| **Jednotka** | ohm ($\Omega$) | farad ($\text{F}$) | henry ($\text{H}$) |
| **Reaktance / odpor** | $R = \text{konst.}$ | $X_C = \dfrac{1}{2\pi f C}$ | $X_L = 2\pi f L$ |
| **Stejnosměrný obvod ($f=0$)** | Omezuje proud ($I = U/R$) | Nevede proud (rozpojeno) | Vede proud (zkrat) |
| **Fázový posun ($u$ vůči $i$)** | $0^\circ$ (ve fázi) | Napětí se zpožďuje o $90^\circ$ | Napětí předbíhá o $90^\circ$ |
| **Akumulace energie** | Ne (mění na teplo) | Elektrické pole ($W = \frac{1}{2}CU^2$) | Magnetické pole ($W = \frac{1}{2}LI^2$) |
