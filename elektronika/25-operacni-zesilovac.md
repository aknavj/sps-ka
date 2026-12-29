# 25. Operační zesilovač (OZ)

> **Téma:** Princip a vlastnosti ideálního i reálného operačního zesilovače (OZ), značení vývodů a základní lineární i nelineární zapojení (invertující, neinvertující, sledovač, sčítač, diferenční zesilovač, integrátor, derivátor, komparátor).

## 1. Úvod a význam operačního zesilovače

**Operační zesilovač (OZ)** je stejnosměrně vázaný rozdílový zesilovač s velmi velkým napěťovým zesílením, původně určený k vykonávání matematických operací (sčítání, odečítání, násobení konstantou, integrace, derivace) v analogových počítačích. Původní realizace byla pomocí elektronek, dnes se vyrábí výhradně jako **integrované obvody** (např. klasický bipolární **µA741 / LM741**, nízkošumový **NE5532** nebo BIFET **TL071 / TL081**).

![Symbolická značka rozdílového operačního zesilovače](obrazky/25-obr-01.jpg)

V nečíslicových (analogových) elektronických systémech má OZ stejně významnou roli jako mikroprocesor v systémech číslicových. Běžně se používá v:
- signálních zesilovačích a nízkofrekvenčních korekčních předzesilovačích,
- aktivních kmitočtových filtrech,
- generátorech kmitů a zdrojích konstantního proudu,
- stabilizovaných a řiditelných zdrojích napětí (např. ve funkci regulátoru či elektronické pojistky),
- měřicí a regulační technice.

---

## 2. Základní vlastnosti operačního zesilovače

1. **Vysoké otevřené zesílení a práce se zpětnou vazbou:**
   Operační zesilovač pracuje téměř výhradně se zpětnou vazbou vedenou z výstupu zpět na vstup. Obvykle jde o **zápornou zpětnou vazbu**, která zmenšuje zesílení tak, že o celkovém zesílení nerozhoduje vlastní OZ, ale nastavení pasivních prvků zpětné vazby (např. poměr dvou rezistorů). Aby toto platilo beze zbytku, musel by mít ideální OZ zesílení $A_0 \to \infty$. Reálné OZ mají otevřené zesílení řádově $10^4$ až $10^8$ (např. u typu **741** uvádějí výrobci $50\,000$ až $150\,000$, tedy $5 \cdot 10^4$ až $1{,}5 \cdot 10^5$, což odpovídá cca $94\text{–}104\text{ dB}$).
2. **Malý výstupní odpor ($R_{\text{výst}}$):**
   Požaduje se, aby zesílení bylo nezávislé na zatížení výstupu (velikosti impedance zátěže), čehož u jednoduchého tranzistorového zesilovače nelze dosáhnout. Ideální OZ má výstupní odpor $R_{\text{výst}} = 0\,\Omega$; reálné OZ mají řádově desítky ohmů (u 741 cca $75\,\Omega$) a se zápornou zpětnou vazbou klesá efektivní výstupní odpor ke zlomkům ohmu.
3. **Velký vstupní odpor ($R_{\text{vst}}$):**
   Ideální OZ má vstupní odpor $R_{\text{vst}} \to \infty$ (odebírá nulový vstupní proud). Reálný bipolární OZ má vstupní odpor zhruba $50\text{ k}\Omega$ až $2\text{ M}\Omega$ (záleží na zapojení vstupů) a mírně zatěžuje připojené obvody i síť zpětné vazby. Moderní OZ typu **BIFET** a **BIMOS** se vstupními tranzistory FET/MOSFET mají vstupní odpor o mnoho řádů vyšší ($10^{12}\,\Omega$), takže připojené obvody prakticky nezatěžují.
4. **Nulové výstupní napětí při nulovém vstupním napětí (nesymetrie a drift):**
   U ideálního OZ odpovídá nulovému rozdílovému napětí $u_d = 0$ nulové výstupní napětí $u_o = 0$. U reálného OZ se však nepříznivě projevují:
   - **a) Vstupní napěťová nesymetrie ($U_{IO}$, *offset*):** Způsobuje ji nedokonalá shoda vstupních tranzistorů rozdílového stupně. Na výstupu se objeví malé napětí i bez vstupního signálu. Tuto chybu lze dodatečně kompenzovat (trimrem na kompenzačních vývodech). Vstupní nesymetrie se navíc samovolně mění s teplotou polovodičových přechodů – tento jev se nazývá **teplotní drift**. Přesnou kompenzaci lze proto provést až po ustálení provozní teploty obvodu.
   - **b) Vstupní klidový proud ($I_B$) a proudová nesymetrie ($I_{IO}$):** Do obou vstupů tečou malé klidové bázové proudy (u bipolárních OZ řádově desítky až stovky nA, u BIFET/BIMOS pouze pA, avšak u FET výrazněji závisí na teplotním driftu). Na rezistorech připojených ke vstupům tyto proudy vytvářejí rušivé úbytky napětí. Proto se požaduje, aby oba vstupy viděly vůči zemi stejný stejnosměrný odpor (viz kompenzační rezistor níže).
5. **Kmitočtová závislost a kompenzace:**
   Při zesilování střídavého napětí zesílení směrem k vyšším kmitočtům klesá a mění se fáze signálu. Dosáhne-li fázový posuv $180^\circ$ při zesílení $\ge 1$, změní se záporná zpětná vazba v kladnou a zesilovač se stane nestabilním (zakmitává nebo se zcela rozkmitá). Proto se zavádí **kmitočtová kompenzace**:
   - *vnitřní* (zabudovaný kompenzační kondenzátor uvnitř čipu, např. $30\text{ pF}$ u 741 – zajišťuje bezpodmínečnou stabilitu i pro $A_u = 1$, ale omezuje šířku pásma),
   - *vnější* (pomocí vnějších pasivních součástek – umožňuje dosáhnout širšího přenášeného pásma pro vyšší zesílení).
6. **Rychlost přeběhu (Slew Rate – $SR$):**
   Udává maximální rychlost změny výstupního napětí za jednotku času, v $\text{V}/\mu\text{s}$:
   $$SR = \left|\frac{\mathrm{d}u_o}{\mathrm{d}t}\right|_{\max}$$
   Čím vyšší je rychlost přeběhu, tím větší je výkonová šířka pásma a menší dynamické nelineární zkreslení (např. **TIM** – přechodové intermodulační zkreslení, **SID** – zkreslení omezením rychlosti přeběhu), které u pomalých OZ (741 má jen $0{,}5\text{ V}/\mu\text{s}$) zhoršují kvalitu nízkofrekvenční reprodukce. Moderní OZ (např. TL071 s $13\text{ V}/\mu\text{s}$) jsou nejméně o řád rychlejší.

### Porovnání ideálního a reálného operačního zesilovače

| Parametr | Symbol | Ideální OZ | Reálný bipolární (µA741) | Reálný BIFET (TL071) |
| :--- | :---: | :---: | :---: | :---: |
| Otevřené zesílení | $A_0$ | $\infty$ | $10^5$ ($100\text{ dB}$) | $2 \cdot 10^5$ ($106\text{ dB}$) |
| Vstupní odpor | $R_{\text{vst}}$ | $\infty$ | $2\text{ M}\Omega$ | $10^{12}\,\Omega$ |
| Výstupní odpor | $R_{\text{výst}}$ | $0\,\Omega$ | $75\,\Omega$ | $\sim 50\,\Omega$ |
| Vstupní napěťová nesymetrie | $U_{IO}$ | $0\text{ V}$ | $1\text{–}5\text{ mV}$ | $3\text{ mV}$ |
| Vstupní klidový proud | $I_B$ | $0\text{ A}$ | $80\text{ nA}$ | $65\text{ pA}$ |
| Šířka pásma pro $A_u = 1$ | $f_T$ (GBW) | $\infty$ | $1\text{ MHz}$ | $3\text{ MHz}$ |
| Rychlost přeběhu | $SR$ | $\infty$ | $0{,}5\text{ V}/\mu\text{s}$ | $13\text{ V}/\mu\text{s}$ |
| Potlačení souhlasného signálu | $CMRR$ | $\infty$ | $90\text{ dB}$ | $86\text{ dB}$ |

---

## 3. Značení a popis vývodů OZ

Ve schématech se operační zesilovač kreslí symbolem trojúhelníku, jehož hrot vyjadřuje směr signálového toku od vstupů k výstupu:

![Značka operačního zesilovače, napájení a číselné značení vývodů u 8pinového pouzdra (741)](obrazky/25-obr-02.jpg)

Standardní rozložení vývodů (pinů) 8vývodového pouzdra DIP-8 (např. **741**):
- **Pin 2:** invertující (záporný) vstup (`-`)
- **Pin 3:** neinvertující (kladný) vstup (`+`)
- **Pin 6:** výstup
- **Pin 7 a 4:** symetrické napájení (standardně $+U_{CC} = +15\text{ V}$ na pinu 7, $-U_{CC} = -15\text{ V}$ na pinu 4)
- **Pin 1 a 5:** kompenzace vstupní napěťové nesymetrie (připojuje se trimr k $-U_{CC}$)
- **Pin 8:** nezapojen (`NC`)

Ve zjednodušených schématech se nejčastěji kreslí pouze samotná značka se vstupy a výstupem (obr. 3.2a) bez napájecích a kompenzačních přívodů. V praxi se k napájecím vývodům co nejblíže pouzdru zapojují **blokovací kondenzátory $100\text{ nF}$** proti zemi, které zabraňují nežádoucímu vysokofrekvenčnímu rozkmitání (cca $500\text{ kHz}$ až $3\text{ MHz}$).

---

## 4. Základní zapojení operačního zesilovače

Při analýze lineárních zapojení se zápornou zpětnou vazbou vycházíme ze dvou základních pravidel ideálního OZ:
1. Rozdílové napětí mezi vstupy je nulové: $u_d = u_+ - u_- = 0 \implies u_+ = u_-$ (**virtuální zkrat**).
2. Do vstupů neteče žádný proud: $i_+ = i_- = 0$.

### 4.1 Neinvertující zesilovač

Výstupní napětí $u_o$ je **ve fázi** se vstupním napětím $u_i$. Zpětná vazba je napěťová sériová $\Rightarrow$ velmi velký vstupní odpor.

![Schéma neinvertujícího zapojení operačního zesilovače se zesílením +10](obrazky/25-obr-03.jpg)

Za předpokladu ideálního OZ je $u_d = 0$, takže vstupní napětí $u_i$ je rovno napětí na rezistoru $R_1$. Protože jsou vstupní proudy nulové, teče oběma rezistory stejný proud $i_2 = i_1$. Odtud odvodíme napěťové zesílení $A_u$:

$$A_u = \frac{u_o}{u_i} = \frac{(R_1 + R_2) \cdot i_2}{R_1 \cdot i_1}$$

$$A_u = \frac{R_1 + R_2}{R_1} = 1 + \frac{R_2}{R_1}$$

Pro hodnoty na obrázku ($R_1 = 10\text{ k}\Omega$, $R_2 = 90\text{ k}\Omega$) je $A_u = 1 + \frac{90}{10} = +10$. Zesílení neinvertujícího zapojení je vždy $A_u \ge 1$.

### 4.2 Napěťový sledovač (oddělovač / buffer)

Speciální případ neinvertujícího zesilovače pro $R_2 = 0\,\Omega$ (přímé propojení výstupu na invertující vstup) a $R_1 \to \infty$:

$$A_u = 1, \qquad u_o = u_i$$

Má extrémně velký vstupní odpor a velmi malý výstupní odpor – slouží k **impedančnímu oddělení** (přizpůsobení) zdroje signálu od zátěže.

### 4.3 Invertující zesilovač

Výstupní napětí $u_o$ je **v protifázi** (otočeno o $180^\circ$) vůči vstupnímu napětí $u_i$. Neinvertující vstup je na zemi, proto je na invertujícím vstupu tzv. **virtuální zem** ($u_- \approx 0\text{ V}$).

![Schéma invertujícího zapojení operačního zesilovače se zesílením -10](obrazky/25-obr-06.jpg)

Protože proud $i_1$ vstupující přes $R_1$ nemůže téct do vstupu OZ, musí se rovnat proudu $i_2$ protékajícímu zpětnovazebním rezistorem $R_2$ ($i_1 = i_2$). Vzhledem k tomu, že pravý konec $R_1$ leží na virtuální zemi, platí $u_i = R_1 i_1$ a $u_o = -R_2 i_2$. Napěťové zesílení je proto:

$$A_u = \frac{u_o}{u_i} = -\frac{R_2 \cdot i_2}{R_1 \cdot i_1} = -\frac{R_2}{R_1}$$

Pro hodnoty na obrázku ($R_1 = 10\text{ k}\Omega$, $R_2 = 100\text{ k}\Omega$) je $A_u = -\frac{100}{10} = -10$. Vstupní odpor tohoto zapojení je dán přímo rezistorem $R_1$ ($R_{\text{vst}} = R_1$).

#### Kompenzace vstupních klidových proudů na neinvertujícím vstupu
Přímé uzemnění neinvertujícího vstupu nevyrovnává vstupní klidové proudy $I_B$. K omezení chyby způsobené klidovým proudem se mezi neinvertující vstup a zem zapojuje **kompenzační rezistor $R_k$** rovný paralelní kombinaci odporů připojených k invertujícímu vstupu ($R_1$ a $R_{\text{zp}}$):

$$R_k = R_1 \parallel R_{\text{zp}} = \frac{R_1 \cdot R_{\text{zp}}}{R_1 + R_{\text{zp}}}$$

Výsledný kompenzační odpor je vždy o něco menší než menší z obou rezistorů (obvykle $R_1$) a na samotné zesílení signálu nemá vliv. Je-li ve zpětné vazbě složitější síť (např. T-článek), je třeba spočítat ekvivalentní odpor této sítě vůči zemi (při zkratovaném vstupu a výstupu).

### 4.4 Invertující sčítač (sumační zesilovač)

K invertujícímu vstupu (virtuální zemi) je připojeno více vstupních větví $u_1, u_2, \dots, u_n$ přes rezistory $R_1, R_2, \dots, R_n$ a ve zpětné vazbě je rezistor $R_{\text{zp}}$. Proud zpětnou vazbou je součtem všech vstupních proudů:

$$u_o = -R_{\text{zp}} \left(\frac{u_1}{R_1} + \frac{u_2}{R_2} + \dots + \frac{u_n}{R_n}\right)$$

Pro stejné rezistory ($R_1 = R_2 = \dots = R_{\text{zp}}$) dostaneme prostý invertovaný součet $u_o = -(u_1 + u_2 + \dots + u_n)$. Používá se ve směšovacích pultech a v D/A převodnících.

### 4.5 Rozdílový zesilovač (odečítač)

Kombinuje invertující a neinvertující zapojení: na invertující vstup vede signál $u_1$ přes $R_1$ (zpětná vazba $R_2$), na neinvertující vstup vede signál $u_2$ přes dělič $R_3, R_4$. Při splnění podmínky symetrie $\frac{R_2}{R_1} = \frac{R_4}{R_3}$ platí:

$$u_o = \frac{R_2}{R_1} (u_2 - u_1)$$

Pro $R_1 = R_2 = R_3 = R_4$ funguje jako přesný odečítač $u_o = u_2 - u_1$. Zesiluje pouze rozdíl obou napětí a potlačuje souhlasné rušení.

### 4.6 Integrátor

Vznikne z invertujícího zesilovače nahrazením zpětnovazebního rezistoru kondenzátorem $C$ (na vstupu zůstává rezistor $R$):

$$u_o(t) = -\frac{1}{R \cdot C} \int u_i(t)\,\mathrm{d}t + u_o(0)$$

- Z obdélníkového signálu vytváří **trojúhelníkový signál**, z konstantního stejnosměrného napětí lineární rampu (pilu).
- V praxi se paralelně ke kondenzátoru $C$ připojuje velký rezistor $R_p$ ($R_p \gg R$), který omezuje stejnosměrné zesílení a brání zahlcení (saturaci) integrátoru vlivem vstupní napěťové nesymetrie.

### 4.7 Derivátor

Vznikne z invertujícího zesilovače nahrazením vstupního rezistoru kondenzátorem $C$ (ve zpětné vazbě je rezistor $R$):

$$u_o(t) = -R \cdot C \cdot \frac{\mathrm{d}u_i(t)}{\mathrm{d}t}$$

- Z trojúhelníkového signálu vytváří **obdélníkový signál**, z obdélníkového jehlové impulsy na hranách.
- Protože zesílení derivátoru roste s kmitočtem (zesiluje šum a hrozí rozkmitání), zařazuje se v praxi malý omezovací rezistor do série se vstupním kondenzátorem $C$.

### 4.8 Komparátor (porovnávač napětí)

Operační zesilovač pracuje **bez zpětné vazby** (v otevřené smyčce). Porovnává vstupní napětí $u_i$ s referenčním napětím $U_{\text{ref}}$:
- je-li $u_+ > u_-$, výstup přejde do kladné saturace ($+U_{\text{sat}} \approx +U_{CC}$),
- je-li $u_+ < u_-$, výstup přejde do záporné saturace ($-U_{\text{sat}} \approx -U_{CC}$).

*(Pro rychlé aplikace se místo běžných OZ používají specializované integrované komparátory, např. LM311, LM339.)*

### 4.9 Schmittův klopný obvod (komparátor s hysterezí)

Získáme jej zavedením **kladné zpětné vazby** (odporový dělič $R_1, R_2$ z výstupu na neinvertující vstup). Pro symetrické výstupní napětí $\pm U_{\text{sat}}$ a invertující zapojení (signál na `-` vstupu) vznikají dvě prahové úrovně:

$$U_H = +\frac{R_1}{R_1 + R_2} U_{\text{sat}}, \qquad U_L = -\frac{R_1}{R_1 + R_2} U_{\text{sat}}$$

Šířka hystereze je $\Delta U_H = U_H - U_L = 2 \frac{R_1}{R_1 + R_2} U_{\text{sat}}$. Hystereze zabraňuje nechtěnému zakmitávání výstupu při průchodu zašuměného signálu rozhodovací úrovní.

---

### Přehled základních zapojení OZ

| Zapojení | Zpětná vazba | Vzorec přenosu / výstupu | Vstupní odpor |
| :--- | :--- | :--- | :--- |
| **Neinvertující zesilovač** | Záporná (napěťová sériová) | $A_u = 1 + \dfrac{R_2}{R_1}$ | Velmi velký ($\to \infty$) |
| **Napěťový sledovač** | Záporná ($100\,\%$) | $A_u = 1$ ($u_o = u_i$) | Extrémně velký |
| **Invertující zesilovač** | Záporná (napěťová paralelní) | $A_u = -\dfrac{R_2}{R_1}$ | $R_{\text{vst}} = R_1$ |
| **Invertující sčítač** | Záporná | $u_o = -R_{\text{zp}}\sum \dfrac{u_k}{R_k}$ | $R_k$ na jednotlivých vstupech |
| **Rozdílový zesilovač** | Záporná | $u_o = \dfrac{R_2}{R_1}(u_2 - u_1)$ | $R_1$, resp. $R_3 + R_4$ |
| **Integrátor** | Záporná (kapacitní) | $u_o = -\dfrac{1}{RC}\int u_i\,\mathrm{d}t$ | $R_{\text{vst}} = R$ |
| **Derivátor** | Záporná (odporová, $C$ na vstupu) | $u_o = -RC\dfrac{\mathrm{d}u_i}{\mathrm{d}t}$ | Klesá s kmitočtem ($X_C$) |
| **Komparátor** | Žádná (otevřená smyčka) | $u_o = \pm U_{\text{sat}}$ podle $\operatorname{sgn}(u_+ - u_-)$ | Velmi velký |
| **Schmittův KO** | Kladná | $U_{H,L} = \pm \dfrac{R_1}{R_1 + R_2} U_{\text{sat}}$ | Závisí na zapojení |
