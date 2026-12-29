# 21. Zpětná vazba zesilovače

> **Téma:** Definice a rovnice zpětné vazby (Blackův vztah), kladná a záporná zpětná vazba, čtyři základní druhy záporné zpětné vazby (napěťová/proudová, sériová/paralelní) a jejich vliv na parametry zesilovače.

## 1. Definice a princip zpětné vazby

**Zpětná vazba** vzniká, převede-li se část výstupního signálu zpět na vstup zesilovače, kde se skládá se vstupním signálem a výsledný signál opět prochází zesilovačem.

Obvod se zpětnou vazbou se skládá ze dvou základních částí:
- **vlastní (přímý) zesilovač** s napěťovým zesílením bez zpětné vazby:
  $$A = \frac{u_2}{u_1}$$
- **zpětnovazební člen (čtyřpól)** s přenosem $\beta$ (tzv. **činitel zpětné vazby**), který přivádí zpět na vstup napětí $u_{\text{zv}} = \beta \cdot u_2$.

![Blokové schéma zesilovače se zpětnou vazbou](obrazky/21-obr-01.png)

Po zavedení zpětné vazby označujeme výsledné zesílení jako $A'$ (nebo $A_z$):

$$A' = A_z = \frac{u_2}{u_1'}$$

kde:
- $u_1'$ je vstupní napětí zesilovače se zpětnou vazbou potřebné k tomu, aby výstupní napětí $u_2$ bylo stejné jako v případě, kdy zpětná vazba nepůsobila,
- $u_1$ je skutečné napětí na vstupu vlastního zesilovače,
- $\beta$ je přenos zpětnovazebního členu (**činitel zpětné vazby**),
- $\beta \cdot A$ je tzv. **smyčkový přenos** (zesílení rozpojené smyčky).

---

## 2. Základní rovnice zpětné vazby (Blackův vztah)

Použitím II. Kirchhoffova zákona ve vstupní smyčce (pro sériové přivádění zpětnovazebního napětí) platí:

$$u_1 = u_1' \pm \beta u_2 \quad \Rightarrow \quad u_1' = u_1 \mp \beta u_2$$

Dosazením $u_2 = A \cdot u_1$ získáme obecný **Blackův vztah** pro zesílení se zpětnou vazbou:

$$A' = \frac{u_2}{u_1'} = \frac{u_2}{u_1 (1 \mp \beta A)} = \frac{A}{1 \mp \beta A}$$

Znaménko ve jmenovateli závisí na fázi zpětnovazebního signálu vůči vstupnímu signálu:
- **kladná zpětná vazba** (signály se sčítají, jsou ve fázi):
  $$A_z = \frac{A}{1 - \beta A}$$
- **záporná zpětná vazba** (signály se odečítají, jsou v protifázi):
  $$A_z = \frac{A}{1 + \beta A}$$

Výraz $(1 + \beta A)$ se u záporné zpětné vazby nazývá **hloubka zpětné vazby** (činitel zlepšení). Je-li $\beta A \gg 1$ (silná záporná zpětná vazba, typicky u operačních zesilovačů), zjednoduší se vztah na:

$$A_z \approx \frac{1}{\beta}$$

Celkové zesílení pak prakticky nezávisí na parametrech vlastního zesilovače $A$ (např. na teplotě či stárnutí tranzistorů), ale pouze na přesných pasivních prvcích ve zpětnovazební síti $\beta$.

---

## 3. Kladná a záporná zpětná vazba

### Kladná zpětná vazba (KZV)

Pokud zvýšení hodnoty přiváděné z výstupu na vstup způsobí další zvýšení hodnoty na výstupu (zpětnovazební signál je **ve fázi** se vstupním signálem), jedná se o **kladnou zpětnou vazbu**.

![Blokové schéma kladné zpětné vazby](obrazky/21-obr-03.png)

Matematicky je přenos systému s kladnou zpětnou vazbou popsán operátorovými rovnicemi (kde $U(s)$ je vstup, $Y(s)$ je výstup, $A$ je přenos přímé větve a $B \equiv \beta$ je přenos zpětné větve):

$$Y(s) = A \cdot U(s) + B \cdot A \cdot Y(s)$$

$$\frac{Y(s)}{U(s)} = \frac{A}{1 - B \cdot A}$$

**Vlastnosti a použití kladné zpětné vazby:**
- Zvětšuje zesílení ($|1 - \beta A| < 1 \Rightarrow |A_z| > |A|$), ale zmenšuje šířku pásma, zvyšuje zkreslení a zhoršuje stabilitu.
- Pokud je smyčkové zesílení $\beta A \ge 1$ (a fázový posuv ve smyčce je $0^\circ$ nebo $360^\circ$), může výstupní hodnota nekontrolovatelně růst až k omezení danému napájecím napětím – obvod se rozkmitá nebo překlopí do saturace.
- Využívá se k akceleraci žádoucích dějů: v **elektronických oscilátorech** (generátorech kmitů), **klopných obvodech** (např. Schmittův klopný obvod s hysterezí) a v některých binárních spínacích obvodech.

### Záporná zpětná vazba (ZZV)

Pokud zvýšení hodnoty přiváděné z výstupu na vstup způsobí snížení hodnoty na výstupu (zpětnovazební signál je **v protifázi** se vstupním signálem, tj. posunut o $180^\circ$), jedná se o **zápornou zpětnou vazbu**.

![Blokové schéma záporné zpětné vazby](obrazky/21-obr-07.png)

V přenosu se oproti kladné zpětné vazbě změní znaménko při sčítání a tím i ve jmenovateli:

$$Y(s) = A \cdot U(s) - B \cdot A \cdot Y(s)$$

$$\frac{Y(s)}{U(s)} = \frac{A}{1 + B \cdot A}$$

**Vlastnosti a použití záporné zpětné vazby:**
- Využívá se v **zesilovačích** i v **regulační technice** pro udržení stálých parametrů soustavy, protože v případě odchylky od ustáleného stavu působí proti této odchylce a potlačuje ji.
- **Snižuje zesílení** $(1 + \beta A)$-krát, ale přináší zásadní zlepšení vlastností zesilovače:
  - **Stabilizuje zesílení** proti změnám teploty, napájecího napětí a rozptylu parametrů součástek:
    $$\frac{\Delta A_z}{A_z} \approx \frac{1}{1 + \beta A} \cdot \frac{\Delta A}{A}$$
  - **Rozšiřuje přenášené kmitočtové pásmo** – dolní mezní kmitočet klesá a horní mezní kmitočet roste $(1 + \beta A)$-krát:
    $$f_{dz} = \frac{f_d}{1 + \beta A}, \qquad f_{hz} = f_h \cdot (1 + \beta A)$$
    Součin zesílení a šířky pásma ($GBW = A \cdot B$) zůstává konstantní.
  - **Snižuje nelineární (harmonické) zkreslení** a šum vznikající uvnitř zesilovače přibližně $(1 + \beta A)$-krát:
    $$k_z = \frac{k}{1 + \beta A}$$
  - **Upravuje vstupní a výstupní odpor** podle zvoleného typu zpětné vazby.
  - **Pozor na stabilitu:** při vysokých kmitočtech se v reálných zesilovačích hromadí fázové zpoždění; dosáhne-li fázový posuv smyčky $180^\circ$ při $|\beta A| \ge 1$, změní se záporná zpětná vazba v kladnou a zesilovač se rozkmitá. Proto se u zesilovačů provádí kmitočtová kompenzace (Nyquistovo kritérium stability).

---

## 4. Čtyři základní druhy záporné zpětné vazby

Zpětnou vazbu klasifikujeme podle dvou hledisek:
1. **Podle způsobu odebírání signálu na výstupu:**
   - **Napěťová (paralelní na výstupu)** – zpětnovazební člen je připojen paralelně k zátěži a snímá výstupní napětí $u_2$. Snaží se udržet konstantní výstupní napětí nezávisle na zátěži $\Rightarrow$ **snižuje výstupní odpor** $R_{\text{výst}}$.
   - **Proudová (sériová na výstupu)** – zpětnovazební člen je zapojen do série se zátěží a snímá výstupní proud $i_2$. Snaží se udržet konstantní výstupní proud $\Rightarrow$ **zvyšuje výstupní odpor** $R_{\text{výst}}$.
2. **Podle způsobu přivádění signálu na vstup:**
   - **Sériová (na vstupu)** – zpětnovazební napětí se zapojuje do série se vstupním zdrojem (odečítá se napětí). Zmenšuje vstupní proud $\Rightarrow$ **zvyšuje vstupní odpor** $R_{\text{vst}}$.
   - **Paralelní (na vstupu)** – zpětnovazební proud se přivádí paralelně do vstupního uzlu (odečítá se proud). Zvětšuje vstupní proud zdroje $\Rightarrow$ **snižuje vstupní odpor** $R_{\text{vst}}$.

Kombinací obou hledisek vznikají **4 základní typy zpětné vazby**:

| Typ záporné ZV | Odběr na výstupu | Přivedení na vstup | Vliv na $R_{\text{vst}}$ | Vliv na $R_{\text{výst}}$ | Stabilizovaný přenos | Typický příklad |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Napěťová sériová** | Paralelně ($u_2$) | Sériově ($u_{\text{zv}}$) | **Zvyšuje se** $R_{\text{vst}} \cdot (1 + \beta A)$ | **Snižuje se** $\dfrac{R_{\text{výst}}}{1 + \beta A}$ | Napěťové zesílení $A_u = \dfrac{u_2}{u_1}$ | Neinvertující OZ, emitorový sledovač |
| **Napěťová paralelní** | Paralelně ($u_2$) | Paralelně ($i_{\text{zv}}$) | **Snižuje se** $\dfrac{R_{\text{vst}}}{1 + \beta A}$ | **Snižuje se** $\dfrac{R_{\text{výst}}}{1 + \beta A}$ | Transrezistance $R_m = \dfrac{u_2}{i_1}$ | Invertující OZ, převodník $I/U$ |
| **Proudová sériová** | Sériově ($i_2$) | Sériově ($u_{\text{zv}}$) | **Zvyšuje se** $R_{\text{vst}} \cdot (1 + \beta A)$ | **Zvyšuje se** $R_{\text{výst}} \cdot (1 + \beta A)$ | Transkonduktance $G_m = \dfrac{i_2}{u_1}$ | Zesilovač SE s neblokovaným $R_E$, zdroj proudu |
| **Proudová paralelní** | Sériově ($i_2$) | Paralelně ($i_{\text{zv}}$) | **Snižuje se** $\dfrac{R_{\text{vst}}}{1 + \beta A}$ | **Zvyšuje se** $R_{\text{výst}} \cdot (1 + \beta A)$ | Proudové zesílení $A_i = \dfrac{i_2}{i_1}$ | Proudový zesilovač |

### Souhrnný vliv záporné a kladné zpětné vazby na parametry zesilovače

| Parametr zesilovače | Záporná zpětná vazba (ZZV) | Kladná zpětná vazba (KZV) |
| :--- | :--- | :--- |
| **Zesílení** | Zmenšuje se $(1 + \beta A)$-krát | Zvětšuje se (až do rozkmitání při $\beta A \ge 1$) |
| **Stabilita zesílení** | Výrazně se zlepšuje | Zhoršuje se (hrozí nestabilita / kmitání) |
| **Šířka pásma ($B$)** | Rozšiřuje se $(1 + \beta A)$-krát | Zužuje se |
| **Nelineární zkreslení ($k$)** | Snižuje se $(1 + \beta A)$-krát | Zvyšuje se |
| **Vnitřní šum a rušení** | Snižuje se (pokud vzniká uvnitř smyčky) | Zvyšuje se |
| **Vstupní odpor ($R_{\text{vst}}$)** | Sériová $\uparrow$, paralelní $\downarrow$ | Opačně než u ZZV |
| **Výstupní odpor ($R_{\text{výst}}$)** | Napěťová $\downarrow$, proudová $\uparrow$ | Opačně než u ZZV |

---

## 5. Další dělení zpětné vazby

- **Podle kmitočtového pásma:**
  - *Stejnosměrná (ss)* – stabilizuje pracovní bod tranzistoru (např. emitorový rezistor $R_E$ bez blokovacího kondenzátoru nebo napěťová vazba z kolektoru do báze).
  - *Střídavá (st)* – ovlivňuje zesílení užitečného signálu, šířku pásma, zkreslení a impedance.
- **Podle rozsahu:**
  - *Místní (lokální)* – působí v rámci jednoho zesilovacího stupně (např. rezistor $R_E$).
  - *Celková (globální)* – je vedena z výstupu posledního stupně zpět na vstup prvního stupně vícestupňového zesilovače.
- **Podle kmitočtové závislosti $\beta$:**
  - *Kmitočtově nezávislá* (čistě odporová) – vyrovnává přenos v celém pásmu.
  - *Kmitočtově závislá* (RC, RLC sítě) – slouží pro korekce kmitočtové charakteristiky (basové/výškové korekce, aktivní filtry, ekvalizéry) nebo k výběru jediného kmitočtu v oscilátorech.
