# 22. Elektronický oscilátor

> **Téma:** Princip oscilátoru, amplitudová a fázová podmínka vzniku kmitů, LC oscilátory (Meissnerův, Hartleyův, Colpittsův), RC oscilátory (Wienův, fázovací), krystalové oscilátory a kmitočtová stabilita.

## 1. Princip oscilátoru a podmínky vzniku kmitů

**Elektronický oscilátor** je elektronický obvod, který přeměňuje energii stejnosměrného napájecího zdroje na energii střídavých (nejčastěji harmonických – sinusových) kmitů o určitém kmitočtu $f_0$, a to **bez vnějšího řídicího signálu**.

Každý zpětnovazební (harmonický) oscilátor se skládá z:
1. **zesilovacího (aktivního) prvku** (tranzistor, operační zesilovač, logické hradlo) o přenosu $\hat{A}$, který kryje energetické ztráty,
2. **kmitočtově závislé kladné zpětné vazby** o přenosu $\hat{\beta}$ (obvod LC, RC nebo piezoelektrický krystal), která určuje kmitočet oscilací.

### Barkhausenova podmínka kmitání

Z rovnice zesilovače s kladnou zpětnou vazbou $A_z = \frac{A}{1 - \beta A}$ vyplývá, že obvod dokáže udržovat netlumené kmity i při nulovém vstupním signálu tehdy, platí-li tzv. **Barkhausenova podmínka oscilací**:

$$\hat{\beta} \cdot \hat{A} = 1$$

V komplexním vyjádření se tato podmínka rozpadá na dvě složky:

1. **Amplitudová podmínka:**
   $$|\hat{\beta} \cdot \hat{A}| = 1 \quad (\text{pro bezpečné rozkmitání při zapnutí } |\hat{\beta} \cdot \hat{A}| > 1)$$
   Zesílení ve smyčce musí alespoň pokrýt útlum zpětnovazebního členu. Při zapnutí obvodu (ze šumu nebo přechodového děje) musí být $|\beta A| > 1$, aby amplituda rostla; po dosažení požadované amplitudy musí nelinearita aktivního prvku (nebo automatická regulace zisku – např. termistor/žárovka) snížit zesílení přesně na $|\beta A| = 1$.
2. **Fázová podmínka:**
   $$\varphi_A + \varphi_\beta = 2k\pi \qquad (k = 0, 1, 2, \dots)$$
   Celkový fázový posuv v uzavřené smyčce musí být celočíselným násobkem $360^\circ$ (zpětná vazba musí být na pracovním kmitočtu $f_0$ přesně **kladná**). Například používá-li se invertující zesilovač ($\varphi_A = 180^\circ$), musí zpětnovazební síť otočit fázi o dalších $\varphi_\beta = 180^\circ$.

---

## 2. Oscilátory LC

Oscilátory s rezonančním obvodem LC se používají jako zdroje střídavého napětí nebo proudu s průběhem blízkým sinusovce, zejména pro **vysoké kmitočty** (řádově desítky kHz až stovky MHz). Rezonanční obvod díky svým selektivním vlastnostem potlačuje vyšší harmonické kmitočty a určuje s velmi dobrou přesností kmitočet oscilátoru, i když aktivní prvek vykazuje značnou nelinearitu.

Rezonanční kmitočet LC obvodu je dán **Thomsonovým vzorcem**:

$$f_0 = \frac{1}{2\pi\sqrt{L \cdot C}}$$

Prakticky všechny LC oscilátory jsou odvozeny ze tří základních zapojení vytvořených na začátku 20. století a pojmenovaných podle svých vynálezců:

![Principiální zapojení LC oscilátorů: a) Colpittsovo, b) Hartleyovo, c) Meissnerovo](obrazky/22-obr-01.png)

### a) Meissnerův oscilátor (s transformátorovou zpětnou vazbou)
- Zpětná vazba je realizována **indukční vazbou** (vzájemnou indukčností $M$) mezi cívkou rezonančního obvodu (v kolektoru) a zpětnovazební cívkou (v bázi).
- Otočení fáze o $180^\circ$ (potřebné pro zapojení tranzistoru SE) se snadno dosáhne správným smyslem vinutí obou cívek.
- **Výhody:** galvanické oddělení, snadné přizpůsobení činitele zpětné vazby počtem závitů.
- **Nevýhody:** výrobně složitější cívka se dvěma vinutími.

### b) Hartleyův oscilátor (indukční tříbodové zapojení)
- Rezonanční obvod tvoří kondenzátor $C$ a **cívka s odbočkou** (nebo dvě cívky $L_1, L_2$ v sérii, které tvoří indukční dělič zpětné vazby).
- Rezonanční kmitočet: $f_0 = \frac{1}{2\pi\sqrt{(L_1 + L_2 + 2M)\cdot C}}$.
- **Výhody:** snadno přeladitelný jedním otočným kondenzátorem (široký přeladitelný rozsah), spolehlivě kmitá.
- **Nevýhody:** odbočka na cívce, horší potlačení vyšších harmonických oproti Colpittsovu zapojení.

### c) Colpittsův oscilátor (kapacitní tříbodové zapojení)
- Rezonanční obvod tvoří jediná jednoduchá cívka $L$ a **dva sériově zapojené kondenzátory $C_1, C_2$**, které tvoří kapacitní dělič zpětné vazby.
- Výsledná rezonanční kapacita je $C = \frac{C_1 C_2}{C_1 + C_2}$ a kmitočet:
  $$f_0 = \frac{1}{2\pi\sqrt{L \cdot \frac{C_1 C_2}{C_1 + C_2}}}$$
- **Výhody:** jednoduchá cívka bez odbočky, čistý sinusový průběh (kapacitní dělič snižuje vyšší harmonické), výborný pro VKV/UKV a jako základ krystalových oscilátorů.
- **Nevýhody:** pro přelaďování by se musely měnit dva kondenzátory současně (nebo ladit jádrem cívky).

### d) Clappův oscilátor
- Jde o zdokonalenou variantu **Colpittsova oscilátoru**, kde je v sérii s cívkou $L$ zapojen malý ladicí kondenzátor $C_3$ ($C_3 \ll C_1, C_2$).
- Protože $C_3$ je mnohem menší než $C_1$ a $C_2$, určuje rezonanční kmitočet především $L$ a $C_3$, čímž se výrazně potlačí vliv parazitních a teplotně závislých kapacit tranzistoru připojených paralelně k $C_1$ a $C_2$.
- Výsledkem je **velmi vysoká kmitočtová stabilita** a snadné přelaďování jediným kondenzátorem $C_3$.

---

## 3. Oscilátory RC

Oscilátory LC nejsou vhodné pro vytváření nízkofrekvenčních kmitů (přibližně pro $f < 20\text{ kHz}$), protože cívky a kondenzátory pro takto nízké kmitočty bývají rozměrné, těžké a drahé. Proto se v nízkofrekvenční oblasti (od zlomků Hz do stovek kHz až jednotek MHz) používají **RC oscilátory**.

RC oscilátory obsahují zpětnovazební RC čtyřpól, který určuje kmitočet oscilací. Důležité je, aby daný čtyřpól splňoval fázovou a amplitudovou podmínku oscilací jen pro požadovaný pracovní kmitočet $f_0$, a aby jeho fázová charakteristika byla v okolí $f_0$ co nejstrmější (vyšší strmost znamená lepší stabilitu kmitočtu).

### a) RC oscilátor s fázovým článkem (fázový oscilátor)
- Zpětnovazební síť tvoří **tři (nebo čtyři) kaskádně řazené RC články** (horní nebo dolní propusti), které na pracovním kmitočtu $f_0$ otočí fázi signálu přesně o **$180^\circ$** (každý ze tří článků o $60^\circ$).
- Aktivním prvkem je invertující zesilovač (tranzistor SE nebo invertující OZ), který dodá zbývajících $180^\circ$ (celkem $360^\circ$).
- Pro tři shodné články $R, C$ (bez zatížení) platí:
  - rezonanční kmitočet (pro horní propust $C$ v sérii, $R$ paralelně):
    $$f_0 = \frac{1}{2\pi R C \sqrt{6}}$$
  - útlum fázového článku je $1/29$, proto zesilovač musí mít zesílení alespoň $|A| \ge 29$.
- **Použití:** pevné nízkofrekvenční generátory; obtížněji se přelaďuje (nutno měnit 3 odpory nebo 3 kapacity najednou).

### b) RC oscilátor s Wienovým můstkem (Wienův článek)
- Zpětnovazební větev tvoří sériový článek $R_1, C_1$ a paralelní článek $R_2, C_2$ (pásmová propust). Pro symetrický článek ($R_1 = R_2 = R$, $C_1 = C_2 = C$) platí na kmitočtu:
  $$f_0 = \frac{1}{2\pi R C}$$
  že fázový posuv Wienova článku je přesně **$0^\circ$** a jeho přenos dosahuje maxima $\beta = \frac{1}{3}$.
- Aktivním prvkem je **neinvertující zesilovač** (nejčastěji s operačním zesilovačem), jehož fázový posuv je rovněž $0^\circ$ a napěťové zesílení musí být přesně:
  $$A_u = 1 + \frac{R_f}{R_g} = 3 \quad \Rightarrow \quad R_f = 2 R_g$$
- Aby byl výstupní signál čistě sinusový bez ořezání, doplňuje se záporná zpětná vazba o prvek stabilizující amplitudu (termistor NTC, miniaturní žárovka nebo tranzistor JFET pracující jako napěťově řízený odpor).
- **Použití:** laboratorní nízkofrekvenční tónové generátory (snadné plynulé přelaďování tandemovým potenciometrem nebo dvojitým otočným kondenzátorem, velmi nízké harmonické zkreslení).

---

## 4. Oscilátory řízené krystalem

Krystalový výbrus (nejčastěji z křemene $\text{SiO}_2$) má funkci řídicího prvku oscilátoru a zajišťuje mimořádně vysokou kmitočtovou stabilitu.

### Piezoelektrický jev a stavba krystalu
- Krystalový výbrus je mechanická soustava s vlastní mechanickou rezonanční frekvencí. Převod mechanických kmitů na elektrické a naopak umožňuje **piezoelektrický jev**, který roku **1880 objevil fyzik Pierre Curie** (spolu s bratrem Jacquesem).
- Z monokrystalu křemene se řežou tenké plátky (pod přesným krystalografickým úhlem, např. řez AT pro minimální teplotní závislost), které se přesně vybrousí a nanese se na ně tenká vrstva stříbra nebo zlata (elektrody), kterými se přichytí do držáků.
- Takto vyrobený krystal se umístí do hermetického kovového nebo skleněného pouzdra, ve kterém je vakuum nebo inertní plyn.
- Po přivedení střídavého napětí na vývody krystalu dochází k mechanickým deformacím (kmitům). Při mechanických deformacích vznikají opačným piezoelektrickým jevem na elektrodách elektrické náboje opačné polarity a udržují se tak elektrické kmity v obvodu oscilátoru.
- Amplituda mechanických i elektrických kmitů je maximální (a tlumení minimální), rovná-li se frekvence elektrických kmitů vlastní mechanické rezonanční frekvenci krystalu.

### Elektrické vlastnosti krystalu
Náhradní elektrické schéma krystalu tvoří sériový obvod $L_s, C_s, R_s$ (odpovídající mechanickým kmitům výbrusu) a paralelně připojená statická kapacita elektrod a pouzdra $C_0$. Krystal proto vykazuje dva velmi blízké rezonanční kmitočty:
- **sériová rezonance $f_s$** (minimální impedance, krystal se chová jako malý odpor $R_s$),
- **paralelní rezonance $f_p$** (maximální impedance, o zlomky procenta vyšší než $f_s$).

Mezi $f_s$ a $f_p$ se krystal chová jako **vysoce jakostní indukčnost** ($Q = 10^4$ až $10^6$, oproti běžné LC cívce s $Q \approx 50\text{–}200$).

### Pierceův oscilátor

Krystal může být zapojen na místě tradičního rezonančního obvodu (např. místo cívky v Colpittsově oscilátoru). Velmi častým zapojením je **Pierceův oscilátor**:

![Schéma Pierceova krystalového oscilátoru](obrazky/22-obr-02.gif)

- Krystal `X-tal` společně s kondenzátory $C_1$ a $C_2$ tvoří zpětnovazební $\pi$-článek (obdoba Colpittsova zapojení).
- Rezistory $R_1, R_2$ a $R_E$ nastavují stejnosměrný pracovní bod tranzistoru $T$, rezistor $R_Z$ omezuje výkon ztrácený v krystalu a brání jeho přetížení.
- V číslicové technice (mikroprocesory, mikrokontroléry, hodinky) se Pierceův oscilátor velmi často realizuje pomocí jediného CMOS invertoru (např. 74HCU04), krystalu a dvou zatěžovacích kondenzátorů.

---

## 5. Stabilita kmitočtu oscilátorů

**Kmitočtová stabilita** udává, jak přesně si oscilátor udržuje jmenovitý kmitočet $f_0$ v čase a při změnách vnějších podmínek. Vyjadřuje se relativní odchylkou $\frac{\Delta f}{f_0}$ (často v $\text{ppm} = 10^{-6}$).

**Hlavní příčiny nestability kmitočtu:**
- **Změny teploty** – tepelná roztažnost cívek a kondenzátorů, změny parametrů polovodičů.
- **Kolísání napájecího napětí** – mění pracovní bod a přechodové kapacity tranzistorů.
- **Změny zatížení** – kolísání impedance připojené zátěže ovlivňuje jakost $Q$ a ladění rezonančního obvodu.
- **Mechanické vlivy a stárnutí součástek** – vibrace, změny vlhkosti, dlouhodobý drift.

**Opatření ke zvýšení stability:**
- Použití rezonančního prvku s vysokou jakostí $Q$ (krystal, keramický rezonátor, teplotně kompenzované kondenzátory NP0/C0G).
- Stabilizace napájecího napětí.
- Oddělení oscilátoru od zátěže pomocí **oddělovacího stupně** (emitorový sledovač, sledovač s FET/OZ).
- Stínění a mechanická tuhost konstrukce.
- Pro nejvyšší nároky: teplotně kompenzované krystalové oscilátory (**TCXO**) nebo termostatované krystalové oscilátory (**OCXO**), kde je krystal udržován v miniaturní pecičce na konstantní teplotě.

### Přehled typů oscilátorů

| Typ oscilátoru | Typické kmitočtové pásmo | Kmitočtová stabilita | Typické použití |
| :--- | :--- | :--- | :--- |
| **RC oscilátor (Wienův, fázový)** | $0{,}1\text{ Hz} \text{ – } 1\text{ MHz}$ | $10^{-3} \text{ až } 10^{-4}$ | NF tónové generátory, měřicí technika |
| **LC oscilátor (Hartley, Colpitts, Clapp)** | $50\text{ kHz} \text{ – } 500\text{ MHz}$ | $10^{-4} \text{ až } 10^{-5}$ | Místní oscilátory přijímačů, VF generátory, VCO |
| **Krystalový oscilátor (XO / TCXO / OCXO)** | $32{,}768\text{ kHz} \text{ – } 200\text{ MHz}$ | $10^{-5} \text{ až } 10^{-9}$ | Hodinové signály CPU, vysílače, hodinky, PLL reference |
