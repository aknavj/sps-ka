# 26. Elektromagnetické pole

> **Téma:** Vznik a vlastnosti elektromagnetické vlny, kmitočtová pásma a šíření rádiových vln (přízemní, prostorová, přímá), půlvlnný a složený dipól a typy a parametry antén.

## 1. Vznik a vlastnosti elektromagnetické vlny

**Elektromagnetické pole** vzniká kolem každého vodiče, kterým protéká elektrický proud, a kolem každého elektrického náboje. Zatímco kolem stejnosměrného vodiče vzniká statické (časově neproměnné) pole, kolem vodiče napájeného **vysokofrekvenčním střídavým proudem** (otevřeného oscilačního obvodu – antény) se měnící elektrické a magnetické pole navzájem indukují, odpoutávají se od vodiče a šíří se prostorem jako **elektromagnetická (EM) vlna**.

![Vznik a orientace vektorů elektromagnetické vlny u dipólu](obrazky/26-obr-01.png)

Elektromagnetická vlna je příčné vlnění tvořené třemi navzájem kolmými vektory $(\vec{E}, \vec{H}, \vec{v})$:
- **Vektor $\vec{E}$ (intenzita elektrického pole)** $[\text{V/m}]$ – směřuje v každém bodě od místa s vyšším potenciálem k místu s potenciálem nižším (u dipólu je rovnoběžný s osou dipólu).
- **Vektor $\vec{H}$ (intenzita magnetického pole)** $[\text{A/m}]$ – má v každém bodě prostoru směr tečny k magnetické siločáře a jeho orientace je určena pravidlem pravé ruky (je kolmý na $\vec{E}$).
- **Vektor $\vec{v}$ (rychlost šíření vlny)** $[\text{m/s}]$ – směřuje od vysílacího dipólu do prostoru a je vždy kolmý na rovinu určenou vektory $\vec{E}$ a $\vec{H}$.

Tyto tři vektory tvoří **pravotočivou soustavu** a kmitají ve fázi.

### Základní vztah mezi vlnovou délkou a kmitočtem

Ve vakuu (a přibližně i ve vzduchu) se elektromagnetická vlna šíří rychlostí světla:
$$c \approx 3 \cdot 10^8\text{ m/s} \qquad (\text{přesně } 299\,792\,458\text{ m/s})$$

Mezi rychlostí šíření $c$ (obecně $v$), kmitočtem $f$ a vlnovou délkou $\lambda$ platí základní vztah:
$$c = \lambda \cdot f \qquad \Rightarrow \qquad \lambda = \frac{c}{f}$$

V prostředí s relativní permitivitou $\varepsilon_r$ a permeabilitou $\mu_r$ je rychlost šíření nižší:
$$v = \frac{c}{\sqrt{\varepsilon_r \cdot \mu_r}}$$

### Polarizace elektromagnetické vlny

**Polarizace** elektromagnetické vlny je dána směrem (rovinou), ve kterém kmitá vektor intenzity elektrického pole $\vec{E}$ (odpovídá orientaci vysílací antény):
- **Lineární polarizace:**
  - *vertikální (svislá)* – vektor $\vec{E}$ kmitá kolmo k zemskému povrchu (např. DV, SV, mobilní sítě, vysílačky),
  - *horizontální (vodorovná)* – vektor $\vec{E}$ kmitá rovnoběžně se zemským povrchem (např. analogové i digitální TV vysílání DVB-T, část VKV rozhlasu).
- **Kruhová (eliptická) polarizace:** konec vektoru $\vec{E}$ opisuje během periody šroubovici (pravotočivou nebo levotočivou) – používá se např. v satelitní a družicové komunikaci (GPS, družicová TV), protože nezávisí na pootočení přijímací antény.

Pro optimální příjem musí mít přijímací anténa **stejnou polarizaci** jako vysílaná vlna (křížová polarizace způsobí silný útlum signálu o $20\text{–}30\text{ dB}$).

---

## 2. Šíření elektromagnetických vln a rádiová pásma

Způsob šíření rádiových vln zemskou atmosférou výrazně závisí na jejich kmitočtu (vlnové délce). Rozlišujeme tři základní druhy šíření:

1. **Povrchová (přízemní) vlna:**
   - Šíří se těsně při zemském povrchu a díky velké vlnové délce se dobře ohýbá (difrakce) kolem zakřivení Země a terénních překážek.
   - Typická pro oblast **dlouhých vln (DV)** ($f < 0{,}4\text{ MHz}$, přesněji $30\text{–}300\text{ kHz}$) a **středních vln (SV)** ($0{,}3\text{–}3\text{ MHz}$, rozhlasové pásmo $526{,}5\text{–}1606{,}5\text{ kHz}$).
   - Útlum v zemském povrchu roste s kmitočtem (nad mořem je útlum menší než nad suchou pevninou).
2. **Prostorová (ionosférická) vlna:**
   - Vlna vyzařovaná šikmo vzhůru se **odráží od ionizovaných vrstev horní atmosféry (ionosféry)** ve výšce cca $60\text{–}400\text{ km}$ (vrstvy D, E, F1, F2) zpět k Zemi, čímž umožňuje mezikontinentální spojení i na tisíce kilometrů (vícenásobnými odrazy mezi Zemí a ionosférou).
   - Typická pro oblast **krátkých vln (KV)** ($3\text{–}30\text{ MHz}$; rozhlasové KV cca $6\text{–}26\text{ MHz}$) a v noci částečně i pro SV.
   - Příjem v oblasti krátkých vln je silně závislý na **denní době** (v noci mizí pohlcující vrstva D), **ročním období** a **činnosti Slunce** (11letý cyklus slunečních skvrn). Nevýhodou je únik signálu (*fading*) způsobený interferencí vln z různých drah a tzv. pásmo mlčení mezi dosahem přízemní a prvním dopadem prostorové vlny.
3. **Přímá vlna (šíření na přímou viditelnost):**
   - Oblast **velmi krátkých vln (VKV)** ($f > 30\text{ MHz}$), **ultra krátkých vln (UKV)** a **mikrovln**.
   - Vlny se téměř neohýbají a ionosférou volně procházejí do kosmického prostoru (což naopak umožňuje družicovou komunikaci).
   - Spolehlivé pozemní spojení nastává pouze na **přímou viditelnost** (případně mírně za horizont díky refrakci v troposféře). Proto se vysílací antény umisťují na vysoké kopce a stožáry.

### Přehled pásem rádiových vln

| Označení pásma | Český název | Kmitočet $f$ | Vlnová délka $\lambda$ | Hlavní způsob šíření | Typické využití |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **VLF** | Velmi dlouhé vlny | $3\text{–}30\text{ kHz}$ | $100\text{–}10\text{ km}$ | Povrchová, vlnovod Země–ionosféra | Časové normály, ponorková spojení |
| **LF (DV)** | Dlouhé vlny | $30\text{–}300\text{ kHz}$ | $10\text{–}1\text{ km}$ | Povrchová | AM rozhlas (např. ČRo 270 kHz), DCF77 ($77{,}5\text{ kHz}$) |
| **MF (SV)** | Střední vlny | $300\text{ kHz}\text{–}3\text{ MHz}$ | $1\text{ km}\text{–}100\text{ m}$ | Povrchová (v noci i prostorová) | AM rozhlas ($530\text{–}1600\text{ kHz}$), navigace |
| **HF (KV)** | Krátké vlny | $3\text{–}30\text{ MHz}$ | $100\text{–}10\text{ m}$ | Prostorová (odraz od ionosféry) | Dálkový AM/SSB rozhlas, radioamatéři, CB ($27\text{ MHz}$) |
| **VHF (VKV)** | Velmi krátké vlny | $30\text{–}300\text{ MHz}$ | $10\text{–}1\text{ m}$ | Přímá viditelnost | FM rozhlas ($87{,}5\text{–}108\text{ MHz}$), TV (I.–III. pásmo), DAB, letecká komunikace |
| **UHF (UKV)** | Ultra krátké vlny | $300\text{ MHz}\text{–}3\text{ GHz}$ | $1\text{ m}\text{–}10\text{ cm}$ | Přímá viditelnost | TV/DVB-T (IV.–V. pásmo), GSM/UMTS, GPS, Wi-Fi ($2{,}4\text{ GHz}$), Bluetooth |
| **SHF / EHF** | Mikrovlny | $3\text{–}300\text{ GHz}$ | $10\text{ cm}\text{–}1\text{ mm}$ | Přímá viditelnost | Satelitní TV (DVB-S), Wi-Fi $5\text{ GHz}$, radary, radioreléové spoje |

---

## 3. Antény

**Anténa** je pasivní měnič, který při vysílání převádí energii vysokofrekvenčního elektrického proudu na energii elektromagnetických vln a při příjmu naopak z elektromagnetického pole indukuje vysokofrekvenční napětí. Díky **principu reciprocity** má každá anténa stejné směrové vlastnosti, zisk i impedanci při vysílání i při příjmu.

### 3.1 Jednoduchý půlvlnný dipól ($\lambda/2$)

Základní referenční anténou je symetrický půlvlnný dipól tvořený dvěma souosými vodiči o celkové délce $l \approx \frac{\lambda}{2}$ (v praxi zkrácené cca o $3\text{–}5\,\%$ kvůli tzv. zkracovacímu činiteli konečné tloušťky vodiče), napájený uprostřed.

![Rozložení stojaté vlny napětí a proudu na jednoduchém půlvlnném dipólu](obrazky/26-obr-02.png)

- VF proud a napětí vytvářejí podél dipólu **stojatou vlnu**:
  - **napětí ($u$)** má maximum (**kmitnu**) na otevřených koncích a minimum (**uzel**) uprostřed dipólu,
  - **proud ($i$)** má maximum (**kmitnu**) uprostřed (v napájecím bodě) a minimum (**uzly**) na koncích dipólu.
- Vstupní (patní) impedance v rezonanci je čistě reálná: **$Z \approx 73\,\Omega$ (v praxi $75\,\Omega$)** – dobře se přizpůsobuje koaxiálnímu kabelu $75\,\Omega$ (přes symetrizační člen – balun).
- Vyzařovací charakteristika v rovině kolmé na dipól je kruhová, v rovině dipólu má tvar **osmičky** (maximum vyzařování je kolmo k ose dipólu, ve směru osy nevyzařuje).

### 3.2 Složený (smyčkový) dipól

![Složený půlvlnný dipól se vstupní impedancí 300 ohmů](obrazky/26-obr-03.png)

- Vznikne spojením konců půlvlnného dipólu druhým rovnoběžným vodičem (vzdálenost vodičů řádově $\lambda/10$ nebo menší) do uzavřené smyčky délky $\lambda/2$.
- Je schopen přenést **širší kmitočtové pásmo** než jednoduchý dipól a má vyšší mechanickou tuhost (lze jej v prostředku spojovacího ramene uzemnit na stožár bez ovlivnění VF funkce).
- Pro kmitočet odpovídající délce vlny má čtyřnásobnou vstupní impedanci: **$R_a \approx 300\,\Omega$** (při připojení ke koaxiálnímu kabelu $75\,\Omega$ se používá symetrizační transformátor $4:1$).

### 3.3 Další druhy antén

- **Čtvrtvlnná prutová anténa (monopól $\lambda/4$):** Jedna polovina dipólu umístěná kolmo nad vodivou zemí (nebo kovovou karoserií či systémem protiváh), která zrcadlením nahrazuje druhou polovinu dipólu. Patní impedance je poloviční ($Z \approx 36\,\Omega$). Používá se v autech, přenosných přijímačích, vysílačkách a Wi-Fi routerech.
- **Směrová anténa Yagi-Uda:** Nejrozšířenější směrová anténa pro pásma VKV a UKV (příjem TV, FM). Tvoří ji nosné ráhno s jedním **aktivním zářičem** (obvykle složený dipól $\lambda/2$), za ním umístěným delším pasivním prvkem – **reflektorem** (odráží vlnu dopředu), a před zářičem řadou kratších pasivních prvků – **direktorů** (usměrňují svazek). Čím více direktorů anténa má, tím vyšší je její zisk a užší směrový lalok.
- **Parabolická anténa:** Pro mikrovlnná pásma (satelitní TV DVB-S, radioreléové spoje). Kovový parabolický reflektor soustřeďuje rovnoběžný svazek EM vln do jediného **ohniska**, kde je umístěn vlastní zářič (u satelitního příjmu konvertor **LNB**). Dosahuje extrémně vysokého zisku (běžně $30\text{–}45\text{ dBi}$) a velmi úzkého směrového úhlu.
- **Feritová a rámová anténa:** Magnetická anténa (cívka navinutá na feritové tyčce) pro pásma DV a SV, kde by půlvlnný dipól měřil stovky metrů. Reaguje na magnetickou složku $\vec{H}$ a má směrovou osmičkovou charakteristiku.

### 3.4 Základní parametry antén

- **Zisk antény ($G$):** Udává, kolikrát větší výkon anténa vyzařuje (nebo přijímá) v hlavním směru oproti srovnávací anténě, vyjádřeno v decibelech:
  - $\text{dBi}$ – vztaženo k idealizovanému všesměrovému (izotropnímu) zářiči,
  - $\text{dBd}$ – vztaženo k jednoduchému půlvlnnému dipólu ($G_{\text{dBi}} = G_{\text{dBd}} + 2{,}15\text{ dB}$).
- **Vyzařovací (směrová) charakteristika:** Polární diagram znázorňující závislost vyzařované intenzity (nebo citlivosti) na směru v horizontální a vertikální rovině (hlavní lalok, vedlejší laloky, předozadní poměr $F/B$).
- **Vstupní impedance ($Z_a$):** Poměr napětí a proudu v napájecím bodě (standardně $50\,\Omega$ pro vysílače a měřicí techniku, $75\,\Omega$ pro TV/FM příjem). Pro maximální přenos výkonu musí být anténa **impedančně přizpůsobena** k napájecímu vedení, jinak vznikají odrazy (měřené pomocí činitele stojatých vln **PSV / VSWR**, ideálně $\text{PSV} = 1$).
- **Šířka pásma:** Rozsah kmitočtů, ve kterém si anténa zachovává vyhovující přizpůsobení a zisk.
- **Polarizace antény:** Určuje rovinu vektoru $\vec{E}$ (shodná s orientací zářiče).
