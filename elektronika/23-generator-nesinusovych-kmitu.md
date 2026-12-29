# 23. Elektronický generátor nesinusových kmitů

> **Téma:** Generátory obdélníkového, pilového a trojúhelníkového napětí, tvarovače, integrátory a funkční generátory nesinusových průběhů.

Generátory nesinusových kmitů vytvářejí periodické signály jiného než harmonického tvaru – nejčastěji **obdélníkové (impulsní)**, **pilové** a **trojúhelníkové**. Na rozdíl od harmonických oscilátorů nevyužívají rezonanční LC obvod, ale periodické **nabíjení a vybíjení kondenzátoru** (případně cívky) ve spojení se spínacím prvkem (tranzistor, operační zesilovač, doutnavka, UJT, časovač NE555). Proto se často nazývají **relaxační oscilátory**.

---

## 1. Generátory obdélníkového napětí

### 1.1 Astabilní multivibrátor (tranzistorový AKO)

Astabilní multivibrátor je dvoustupňový spínací obvod se dvěma RC kapacitními vazbami, který nemá žádný stabilní stav a samovolně se periodicky překlápí mezi dvěma kvazistabilními stavy.

![Schéma tranzistorového astabilního multivibrátoru](obrazky/23-obr-01.png)

**Princip činnosti:**
- Po připojení napájecího napětí $U_{CC}$ (např. $+5\text{ V}$) se vlivem nevyhnutelné drobné nesymetrie součástek rychleji otevře jeden z tranzistorů, např. $T_1$.
- Na bázi otevřeného $T_1$ je napětí $+0{,}7\text{ V}$ a na jeho kolektoru klesne napětí k $0\text{ V}$ (nasycený stav).
- Skoková změna napětí na kolektoru $T_1$ se přes nabitý kondenzátor $C_1$ přenese jako záporné napětí na bázi druhého tranzistoru $T_2$. Tranzistor $T_2$ se okamžitě uzavře a na jeho kolektoru (výstupu) je napětí $+5\text{ V}$.
- Tento stav je pouze dočasný: kondenzátor $C_1$ se přebíjí přes bázový rezistor $R_{B1}$ směrem k $+U_{CC}$. Jakmile napětí na bázi $T_2$ dosáhne prahové hodnoty $+0{,}7\text{ V}$, tranzistor $T_2$ se otevře a přes kondenzátor $C_2$ okamžitě uzavře tranzistor $T_1$.
- Celý děj se periodicky opakuje.

**Doby jednotlivých poloperiod a kmitočet:**
$$t_1 \approx 0{,}69 \cdot R_{B1} \cdot C_1 \approx 0{,}7 \cdot R_{B1} \cdot C_1$$
$$t_2 \approx 0{,}69 \cdot R_{B2} \cdot C_2 \approx 0{,}7 \cdot R_{B2} \cdot C_2$$

Pro symetrický multivibrátor ($R_{B1} = R_{B2} = R_B$, $C_1 = C_2 = C$) je perioda $T$ a kmitočet $f$:
$$T = t_1 + t_2 \approx 1{,}4 \cdot R_B \cdot C, \qquad f = \frac{1}{T} \approx \frac{1}{1{,}4 \cdot R_B \cdot C}$$

*(Konstanta $\ln 2 \approx 0{,}693 \approx 0{,}7$ vychází z exponenciálního přebíjení kondenzátoru od $-U_{CC}$ k $+U_{CC}$ až k průchodu nulou / $+0{,}7\text{ V}$.)*

### 1.2 Relaxační oscilátor s operačním zesilovačem

Velmi jednoduchý generátor obdélníkového napětí tvoří **komparátor s hysterezí (Schmittův klopný obvod)** realizovaný operačním zesilovačem, u něhož je z výstupu zavedena záporná zpětná vazba přes článek $R, C$ na invertující vstup:
- Kladná zpětná vazba (odporový dělič $R_1, R_2$ na neinvertující vstup) určuje dvě prahové úrovně $\pm \beta U_{\text{sat}}$, kde $\beta = \frac{R_1}{R_1 + R_2}$.
- Kondenzátor $C$ se přes odpor $R$ střídavě nabíjí k $+U_{\text{sat}}$ a vybíjí k $-U_{\text{sat}}$. Při každém dosažení prahového napětí se výstup OZ skokově překlopí na opačnou polaritu.
- Perioda kmitů:
  $$T = 2 R C \ln\left(\frac{1 + \beta}{1 - \beta}\right)$$
  Pro $R_1 = R_2$ ($\beta = 0{,}5$) platí $T \approx 2{,}2 \cdot R C$.

### 1.3 Integrovaný časovač NE555

Univerzální integrovaný časovač **NE555** patří k nejrozšířenějším obvodům pro generování impulsů a časování.

**Vnitřní struktura NE555:**
- **Odporový dělič** tří shodných rezistorů ($3 \times 5\text{ k}\Omega$), který z napájecího napětí $U_{CC}$ vytváří dvě referenční úrovně: $\frac{1}{3} U_{CC}$ a $\frac{2}{3} U_{CC}$.
- **Dva komparátory:** horní (vstup *Threshold*, pin 6) porovnává s $\frac{2}{3} U_{CC}$; dolní (vstup *Trigger*, pin 2) porovnává s $\frac{1}{3} U_{CC}$.
- **Klopný obvod RS** řízený oběma komparátory (s nulovacím vstupem *Reset*, pin 4).
- **Výkonový výstupní stupeň** (pin 3, zatížitelnost až $200\text{ mA}$) a **vybíjecí tranzistor** s otevřeným kolektorem (*Discharge*, pin 7).

**Základní zapojení NE555:**
1. **Astabilní zapojení (generátor obdélníkového signálu):**
   - Kondenzátor $C$ se nabíjí přes rezistory $R_A + R_B$ z $\frac{1}{3} U_{CC}$ na $\frac{2}{3} U_{CC}$ (výstup je v log. 1).
   - Po dosažení $\frac{2}{3} U_{CC}$ se sepne vybíjecí tranzistor (pin 7) a kondenzátor se vybíjí přes $R_B$ zpět na $\frac{1}{3} U_{CC}$ (výstup je v log. 0).
   - Doby trvání stavů a kmitočet (nezávislé na $U_{CC}$!):
     $$t_H = 0{,}693 \cdot (R_A + R_B) \cdot C, \qquad t_L = 0{,}693 \cdot R_B \cdot C$$
     $$T = t_H + t_L = 0{,}693 \cdot (R_A + 2 R_B) \cdot C, \qquad f = \frac{1{,}44}{(R_A + 2 R_B) \cdot C}$$
2. **Monostabilní zapojení (časovač / tvarovač jednoho impulsu):**
   - Spouštěcí sestupná hrana na vstupu *Trigger* (pod $\frac{1}{3} U_{CC}$) přepne výstup do log. 1 a uvolní nabíjení kondenzátoru $C$ přes rezistor $R$.
   - Jakmile $u_C$ dosáhne $\frac{2}{3} U_{CC}$, výstup se vrátí do log. 0 a kondenzátor se rychle vybije.
   - Délka výstupního impulsu:
     $$t_w = 1{,}1 \cdot R \cdot C$$

---

## 2. Generátory pilového napětí

Pilové napětí se skládá ze dvou fází:
- **činný běh ($t_1$)** – pomalý, co nejvíce **lineární** nárůst (nebo pokles) napětí,
- **zpětný běh ($t_2$)** – velmi rychlý návrat napětí na výchozí hodnotu ($t_2 \ll t_1$).

Používá se zejména v časových základnách osciloskopů, v rozkladových obvodech televizních obrazovek a při generování PWM signálů.

### 2.1 Jednoduché relaxační generátory (doutnavka, UJT)

- **Oscilátor s doutnavkou:** Kondenzátor $C$ se nabíjí přes rezistor $R$ ze zdroje. Při dosažení zápalného napětí $U_z$ se doutnavka zapálí, její odpor prudce klesne a kondenzátor se rychle vybije až na zhášecí napětí $U_h$, kdy doutnavka zhasne. Nevýhodou je exponenciální (nelineární) průběh nabíjení a vysoké pracovní napětí (cca $70\text{–}100\text{ V}$).
- **Oscilátor s jednopřechodovým tranzistorem (UJT):** Funguje na stejném principu spínacího prvku se záporným diferenciálním odporem, ale při nízkých napětích ($5\text{–}30\text{ V}$). Při dosažení špičkového napětí $U_P = \eta U_{BB} + U_D$ se UJT sepne a rychle vybije kondenzátor $C$.

### 2.2 Lineární generátor pilového napětí (nabíjení konstantním proudem)

Pro získání **lineárního pilového průběhu** ($u_C(t) = \frac{I}{C} \cdot t$) musí být kondenzátor $C$ během činného běhu nabíjen **konstantním proudem $I = \text{konst.}$** a během zpětného běhu rychle vybit přes spínací prvek.

Konstantního nabíjecího proudu lze dosáhnout dvěma způsoby:
1. Zapojením **tranzistorového zdroje konstantního proudu** (nebo integrátoru s OZ).
2. Metodou **bootstrap** (pomocný sledovač napětí s zesílením $A = 1$), jak ukazuje následující schéma:

![Generátor lineárního pilového napětí a časové průběhy](obrazky/23-obr-02.png)

**Princip činnosti (podle schématu):**
- Činnost je založena na nabíjení kondenzátoru $C$. Aby byl průběh během činného běhu lineární, musí být nabíjecí proud $I$ konstantní.
- V době **činného běhu** je spínací tranzistor $ST$ uzavřen; jeho velký vnitřní odpor neovlivňuje nabíjení kondenzátoru proudem $I$ z pomocného zdroje $U_0$ přes rezistor $R$.
- Operační zesilovač je zapojen jako napěťový sledovač se zesílením $A = 1$, takže platí $u_{\text{výst}} = u_C$.
- Výstupní napětí $u_{\text{výst}}$ se sčítá s napětím pomocného zdroje $U_0$. Protože $u_{\text{výst}}$ roste souběžně s napětím na kondenzátoru $u_C$, zůstává úbytek napětí na rezistoru $R$ po celou dobu konstantní a rovný $U_0$:
  $$I = \frac{(U_0 + u_{\text{výst}}) - u_C}{R} = \frac{U_0}{R} = \text{konst.}$$
- Napětí na kondenzátoru (a tedy i $u_{\text{výst}}$) proto roste přesně lineárně:
  $$u_{\text{výst}}(t) = u_C(t) = \frac{I}{C} \cdot t = \frac{U_0}{R \cdot C} \cdot t$$
- Po dokončení činného běhu přijde z pomocného oscilátoru $O$ kladný impuls na bázi spínacího tranzistoru $ST$. Tranzistor $ST$ se otevře, dojde k rychlému vybití kondenzátoru $C$ a proběhne **zpětný běh** pilového napětí.

---

## 3. Generátory trojúhelníkového průběhu a funkční generátory

**Trojúhelníkové napětí** má symetrickou dobu náběhu i poklesu (lineární nárůst i lineární pokles konstantním proudem $+I$ a $-I$).

### Princip funkčního generátoru (integrátor + komparátor s hysterezí)

Základem většiny analogových funkčních generátorů (např. integrované obvody **ICL8038** nebo **XR2206**) je uzavřená smyčka dvou bloků s operačními zesilovači:

1. **Integrátor** (OZ s rezistorem $R$ na vstupu a kondenzátorem $C$ ve zpětné vazbě):
   - Převádí konstantní obdélníkové napětí ($\pm U_{\text{obd}}$) ze vstupu na přesně lineární **trojúhelníkový signál** ($u_{\text{tr}}(t) = -\frac{1}{RC}\int u_{\text{obd}}\,\mathrm{d}t$).
2. **Neinvertující komparátor s hysterezí (Schmittův klopný obvod):**
   - Sleduje výstupní trojúhelníkové napětí integrátoru.
   - Jakmile trojúhelníkový signál dosáhne horní prahové úrovně $+U_P$, komparátor skokově překlopí svůj výstup na $-U_{\text{obd}}$, čímž obrátí směr integrace (trojúhelník začne lineárně klesat).
   - Při dosažení dolní prahové úrovně $-U_P$ se komparátor překlopí zpět na $+U_{\text{obd}}$ a cyklus se opakuje.

**Výstupní signály funkčního generátoru:**
- **Obdélníkový signál** – přímo na výstupu komparátoru.
- **Trojúhelníkový signál** – na výstupu integrátoru.
- **Sinusový signál** – získá se přivedením trojúhelníkového napětí na **diodový (nebo tranzistorový) nelineární tvarovač**, který zaoblí špičky trojúhelníku na přibližnou sinusovku (s harmonickým zkreslením pod $1\,\%$).
- Změnou poměru nabíjecího a vybíjecího proudu lze z trojúhelníkového průběhu plynule vytvořit i **pilový signál** (a změnit střídu obdélníkového signálu).

### Přehled nesinusových průběhů a jejich generátorů

| Tvar signálu | Základní princip vzniku | Typická zapojení a obvody | Použití |
| :--- | :--- | :--- | :--- |
| **Obdélníkový** | Střídavé překlápění mezi dvěma stavy | Astabilní multivibrátor, NE555, relaxační OZ, hradla CMOS | Hodinové signály (CLK), spínané zdroje, PWM, číslicová technika |
| **Pilový** | Lineární nabíjení ($I = \text{konst.}$) + rychlé vybití | Bootstrap/proudový zdroj + spínací tranzistor, UJT | Časové základny osciloskopů, TV rozklady, porovnávací signál PWM |
| **Trojúhelníkový** | Lineární nabíjení i vybíjení ($\pm I = \text{konst.}$) | Integrátor + komparátor s hysterezí (ICL8038, XR2206) | Funkční generátory, měření linearity, PWM modulátory |
