# 13. Usměrňovače

> **Téma:** Jednofázové a trojfázové neřízené usměrňovače (jednocestný, dvoucestný, Graetzův můstek), řízené tyristorové usměrňovače a kaskádní zdvojovače a násobiče napětí.

**Usměrňovač** je elektrické zařízení, které slouží k přeměně střídavého elektrického proudu (napětí) na proud (napětí) stejnosměrný. Výstupní napětí usměrňovače není dokonale hladké – má **pulzující (zvlněný) průběh**, proto je za usměrňovač nutné zařadit vyhlazovací filtr (obvykle alespoň filtrační kondenzátor) a případně stabilizátor.

### Rozdělení usměrňovačů
- **Podle počtu fází:**
  - **jednofázové** – jednocestný (1-pulsní), dvoucestný s vyvedeným středem (2-pulsní), můstkový (Graetzův můstek, 2-pulsní),
  - **trojfázové** – jednocestný / třícestný (3-pulsní, M3), můstkový (6-pulsní, B6).
- **Podle možnosti regulace výstupního napětí:**
  - **neřízené** (osazené polovodičovými diodami),
  - **řízené** a **polořízené** (osazené tyristory, případně kombinací tyristorů a diod).

---

## 1. Jednofázové neřízené usměrňovače

### Jednocestný usměrňovač (1-pulsní, M1)
Jde o nejjednodušší zapojení usměrňovače, které vyžaduje pouze jednu diodu. Dioda propouští jen jednu (kladnou) půlvlnu vstupního napětí, zápornou půlvlnu blokuje. Má proto nízkou účinnost, velké zvlnění výstupního napětí a stejnosměrná složka proudu přesycuje jádro transformátoru. Používá se pouze u zařízení s velmi nízkým odběrem proudu.

![Jednofázový jednocestný usměrňovač a časový průběh vstupního a výstupního napětí](obrazky/13-obr-01.png)

- Střední hodnota výstupního napětí bez filtrace: $U_{ss} = \frac{U_m}{\pi} \approx 0{,}318\,U_m \approx 0{,}45\,U_{\text{ef}}$
- Frekvence zvlnění: $f_z = f_s = 50\text{ Hz}$
- Maximální závěrné napětí na diodě: bez kondenzátoru $U_{R\max} = U_m = \sqrt{2}\,U_{\text{ef}}$, **s vyhlazovacím kondenzátorem** až $U_{R\max} = 2 U_m = 2\sqrt{2}\,U_{\text{ef}}$ (napětí kondenzátoru se sečte se zápornou špičkou transformátoru!).

### Dvoucestný usměrňovač s vyvedeným středem (2-pulsní, M2)
Propouští obě půlvlny vstupního napětí. Vyžaduje transformátor se zdvojeným sekundárním vinutím (vyvedený střed) a dvě diody. V kladné půlvlně vede dioda D1, v záporné půlvlně vede dioda D2 – proud zátěží $R_z$ teče vždy stejným směrem.

- Výhodou je úbytek napětí pouze na **jedné diodě** ($U_D \approx 0{,}7\text{ V}$), což se hodí pro nízká napětí a větší proudy.
- Nevýhodou je složitější (dražší) transformátor a **dvojnásobné závěrné napětí** na nevodící diodě: $U_{R\max} = 2 U_m = 2\sqrt{2}\,U_{\text{ef}}$.

### Můstkový usměrňovač – Graetzův můstek (2-pulsní, B2)
Nejpoužívanější typ dvoucestného usměrňovače. Využívá čtyři diody zapojené do můstku a vystačí s jednoduchým sekundárním vinutím transformátoru. V kladné půlvlně vede dvojice protilehlých diod (D1, D4), v záporné půlvlně druhá dvojice (D2, D3).

![Dvoucestný usměrňovač s vyvedeným středem a můstkové zapojení (Graetzův můstek)](obrazky/13-obr-02.png)

- Střední hodnota výstupního napětí bez filtrace: $U_{ss} = \frac{2U_m}{\pi} \approx 0{,}637\,U_m \approx 0{,}90\,U_{\text{ef}}$
- Frekvence zvlnění: $f_z = 2 f_s = 100\text{ Hz}$ (snazší filtrace)
- Maximální závěrné napětí na diodě: $U_{R\max} = U_m = \sqrt{2}\,U_{\text{ef}}$
- Nevýhodou při velmi nízkých napětích je úbytek na **dvou diodách v sérii** ($2 U_D \approx 1{,}4\text{ V}$).

---

## 2. Trojfázové neřízené usměrňovače

Používají se pro napájení zařízení s většími výkony. Díky fázovému posunu jednotlivých fází o $120^\circ$ mají podstatně menší zvlnění a vyšší frekvenci zvlnění než usměrňovače jednofázové.

### Trojfázový jednocestný (třícestný) usměrňovač (3-pulsní, M3)
Každá ze tří fází ($L_1, L_2, L_3$) je připojena přes jednu diodu ke společnému výstupu, zátěž je zapojena proti nulovému vodiči $N$. V každém okamžiku vede vždy ta dioda, jejíž fáze má nejvyšší kladné okamžité napětí.

Příliš se v praxi nepoužívá, protože nevyužívá záporné půlvlny, proud má stejnosměrnou složku přesycující transformátor, součástky se více zahřívají a při velkých výkonech dochází k velkým ztrátám.

![Trojfázový jednocestný (třícestný, 3-pulsní) usměrňovač](obrazky/13-obr-03.png)

- Střední hodnota napětí (z fázového napětí $U_f$): $U_{ss} \approx 1{,}17\,U_f$
- Frekvence zvlnění: $f_z = 3 f_s = 150\text{ Hz}$
- Závěrné napětí na diodách: $U_{R\max} = \sqrt{6}\,U_f = \sqrt{2}\,U_{\text{sdružené}}$

### Trojfázový můstkový usměrňovač (6-pulsní, B6)
Nejpoužívanější usměrňovač pro velké výkony (např. průmyslové zdroje, alternátory v automobilech). Používá **šest diod** – pro každou fázi dvě (jedna v horní kladné skupině, druhá v dolní záporné skupině). V každém okamžiku vedou vždy dvě diody: jedna z fáze s nejvyšším kladným potenciálem a druhá z fáze s nejnižším (nejvíce záporným) potenciálem. Využívá obě půlvlny všech tří fází (sdružená napětí).

Usměrnění je velmi dokonalé – již bez vyhlazovacího kondenzátoru má výstupní napětí malé zvlnění (kolem $4\,\%$) a blíží se hladkému stejnosměrnému napětí.

![Trojfázový můstkový (6-pulsní) usměrňovač](obrazky/13-obr-04.png)

- Střední hodnota napětí: $U_{ss} = \frac{3\sqrt{2}}{\pi}\,U_{\text{sdružené}} \approx 1{,}35\,U_{\text{sdružené}} \approx 2{,}34\,U_f$
- Frekvence zvlnění: $f_z = 6 f_s = 300\text{ Hz}$
- Závěrné napětí na diodách: $U_{R\max} = \sqrt{2}\,U_{\text{sdružené}}$

---

## 3. Srovnávací přehled neřízených usměrňovačů (bez filtrace, odporová zátěž)

| Typ usměrňovače | Počet diod | Počet pulsů $p$ | Frekvence zvlnění $f_z$ ($f_s = 50\text{ Hz}$) | Střední napětí $U_{ss}$ | Činitel zvlnění $p_{\text{ef}}$ | Max. závěrné napětí $U_{R\max}$ |
| :--- | :---: | :---: | :---: | :--- | :---: | :--- |
| **1f jednocestný (M1)** | 1 | 1 | $50\text{ Hz}$ | $0{,}45\,U_{\text{ef}}$ | $1{,}21$ ($121\,\%$) | $\sqrt{2}\,U_{\text{ef}}$ (s $C$: $2\sqrt{2}\,U_{\text{ef}}$) |
| **1f dvoucestný se středem (M2)** | 2 | 2 | $100\text{ Hz}$ | $0{,}90\,U_{\text{ef}}$ | $0{,}48$ ($48\,\%$) | $2\sqrt{2}\,U_{\text{ef}}$ |
| **1f Graetzův můstek (B2)** | 4 | 2 | $100\text{ Hz}$ | $0{,}90\,U_{\text{ef}}$ | $0{,}48$ ($48\,\%$) | $\sqrt{2}\,U_{\text{ef}}$ |
| **3f jednocestný (M3)** | 3 | 3 | $150\text{ Hz}$ | $1{,}17\,U_f$ | $0{,}18$ ($18\,\%$) | $\sqrt{6}\,U_f$ |
| **3f můstkový (B6)** | 6 | 6 | $300\text{ Hz}$ | $2{,}34\,U_f \approx 1{,}35\,U_{sd}$ | $0{,}042$ ($4{,}2\,\%$) | $\sqrt{2}\,U_{sd}$ |

> [!NOTE]
> Při připojení vyhlazovacího kondenzátoru $C_z$ se kondenzátor u nezatíženého usměrňovače nabije na amplitudu (vrcholovou hodnotu) napětí: $U_{ss} \approx U_m = \sqrt{2}\,U_{\text{ef}}$ (zmenšenou o úbytek na diodách). Při zatížení se mezi špičkami částečně vybíjí a vzniká pilovité zvlnění.

---

## 4. Neřízený a řízený usměrňovač

### Neřízený usměrňovač
Při neřízeném usměrňování se používají polovodičové diody. Výstupní napětí proto není plynule nastavitelné, ale je pevně dáno amplitudou vstupního napětí a zapojením usměrňovače.

Usměrňovač nedodává ideální stejnosměrné napětí, ale pulzující stejnosměrné napětí složené ze stejnosměrné složky (střední hodnota naprázdno $U_{di}$, resp. $U_{ss}$) a střídavé složky – tzv. **brumového napětí** (u jednofázové sítě kmitočtu $50\text{ Hz}$ nebo $100\text{ Hz}$ a jejich vyšších harmonických).

Efektivní hodnota střídavé (brumové) složky $U_{\sim\text{ef}}$ se určí z celkové efektivní hodnoty usměrněného napětí $U_{\text{ef}}$ a jeho střední (stejnosměrné) hodnoty $U_{di}$ (resp. $U_{ss}$):

$$
U_{\sim\text{ef}} = \sqrt{U_{\text{ef}}^2 - U_{di}^2}
$$

Poměr této střídavé složky ke stejnosměrné složce udává **činitel zvlnění**:

$$
p = \frac{U_{\sim\text{ef}}}{U_{di}}
$$

### Řízený usměrňovač (fázové řízení tyristory)
Při řízeném usměrňování jsou místo diod (nebo části diod u polořízených můstků) použity řízené polovodičové prvky – nejčastěji **tyristory** (příp. IGBT/MOSFET). U tyristoru lze pomocí řídicího impulzu přivedeného na řídicí elektrodu (gate, $G$) přesně nastavit okamžik přechodu z blokujícího (uzavřeného) stavu do propustného (otevřeného) stavu. Tyristor se sám uzavře až při poklesu proudu pod přídržný proud (přirozená komutace při průchodu napětí nulou).

Klíčovou veličinou je **úhel řízení (otevření) $\alpha$** ($0^\circ \le \alpha \le 180^\circ$), tedy fázové zpoždění řídicího impulzu od okamžiku, kdy by začala vést běžná dioda:
- při $\alpha = 0^\circ$ pracuje řízený usměrňovač stejně jako neřízený (maximální výstupní napětí $U_{di0}$),
- zvětšováním úhlu $\alpha$ se „odřezává“ začátek každé půlvlny, a tím klesá střední hodnota výstupního napětí.

Pro dvoucestný řízený usměrňovač s odporovou zátěží platí:

$$
U_{ss}(\alpha) = U_{di0} \cdot \frac{1 + \cos\alpha}{2} = \frac{U_m}{\pi}(1 + \cos\alpha)
$$

Pro plně řízený usměrňovač s dostatečně velkou indukční zátěží (nepřerušovaný proud) platí:

$$
U_{ss}(\alpha) = U_{di0} \cdot \cos\alpha
$$

V tomto případě může pro $\alpha > 90^\circ$ nabývat střední napětí záporné hodnoty – obvod pak pracuje ve **střídačovém (invertorovém) režimu** a vrací energii ze zátěže (např. při brzdění stejnosměrného motoru) zpět do sítě.

---

## 5. Zdvojovač a násobič napětí

V některých aplikacích (např. napájení obrazovek, ionizátorů, laserů, vysokonapěťových měřicích přístrojů) potřebujeme získat stejnosměrné napětí několikanásobně vyšší, než je amplituda zdroje, a to při malém odběru proudu bez nutnosti používat rozměrný vysokonapěťový transformátor. K tomu slouží diodovo-kondenzátorové násobiče.

### Zdvojovač napětí (Villardův / Greinacherův)
V první záporné půlperiodě se přes diodu D1 nabije kondenzátor C1 na amplitudu napětí zdroje $U_m$. V následující kladné půlperiodě je dioda D1 v závěrném směru a napětí zdroje spolu s napětím na nabitém kondenzátoru C1 jsou vůči kondenzátoru C2 zapojeny **v sérii**. Přes otevřenou diodu D2 se tak kondenzátor C2 nabije na součet obou napětí – tedy na dvojnásobek amplitudy vstupního napětí ($U_{\text{výstup}} \approx 2 U_m$).

![Zdvojovač napětí – schéma zapojení a popis činnosti](obrazky/13-obr-07.png)

### Kaskádní násobič napětí (Villardova–Cockcroftova–Waltonova kaskáda)
Obvod je zapojen tak, aby jedna půlperioda střídavého napětí nabíjela kondenzátory a druhá (opačná) půlperioda se k nim sčítala v sériovém zapojení. Pro každou základní dvojici dioda–kondenzátor vznikne na výstupu přírůstek $2 U_m$ (na schématu $2 U_s$). Tento základní stupeň lze kaskádovitě opakovat za sebou a získat tak na výstupu mnohonásobně vyšší stejnosměrné napětí (např. na obrázku trojstupňová kaskáda poskytuje naprázdno $6 U_s$).

![Kaskádní násobič napětí – schéma zapojení a popis činnosti](obrazky/13-obr-08.png)

> [!WARNING]
> Výstupní napětí kaskádních násobičů je „měkké“ – se vzrůstajícím zatěžovacím proudem prudce klesá a roste zvlnění. Proto jsou vhodné pouze pro malé výstupní proudy.
