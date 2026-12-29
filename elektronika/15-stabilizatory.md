# 15. Stabilizátory

> **Téma:** Základní parametry napěťových stabilizátorů, parametrický stabilizátor se Zenerovou diodou, zpětnovazební lineární stabilizátory s tranzistory a OZ, integrované stabilizátory (78xx/LM317) a spínané stabilizátory.

**Stabilizátor** je elektronický obvod, který udržuje konstantní výstupní napětí (napěťový stabilizátor) nebo proud (proudový stabilizátor) na zátěži i při kolísání vstupního napětí zdroje, při změnách zatěžovacího proudu (velikosti zátěže) a při změnách okolní teploty.

Kromě stabilizační funkce každý napěťový stabilizátor zároveň výrazně potlačuje střídavou složku vstupního napětí (zvlnění za usměrňovačem), a pracuje tak současně jako velmi účinný **aktivní filtr**.

### Rozdělení stabilizátorů
- **Podle principu stabilizace:**
  - **parametrické** (využívají strmou VA charakteristiku nelineárních součástek, např. Zenerovy diody),
  - **zpětnovazební (regulační)** – obsahují regulační prvek řízený odchylkou výstupního napětí od reference; dělí se na:
    - **lineární (spojité)** – sériové a paralelní,
    - **spínané (impulzní)** – regulační prvek pracuje ve spínacím režimu (PWM).
- **Podle konstrukčního provedení:** diskrétní (tranzistory, OZ) a integrované (pevné 78xx/79xx, nastavitelné LM317, LDO).

---

## 1. Základní parametry napěťových stabilizátorů

1. **Činitel napěťové stabilizace $S_u$ (značeno také $K$ nebo $S_r$):**
   Vyjadřuje, kolikrát stabilizátor zmenší poměrné (relativní) kolísání výstupního napětí oproti poměrnému kolísání vstupního napětí při konstantní zátěži ($R_z = \text{konst.}$):
   $$
   K = S_u = \left.\frac{\dfrac{\Delta U_1}{U_1}}{\dfrac{\Delta U_2}{U_2}}\right|_{R_z = \text{konst.}} = \frac{\Delta U_1}{\Delta U_2}\cdot\frac{U_2}{U_1}
   $$
   kde $\Delta U_1$ a $\Delta U_2$ představují změny stejnosměrného napětí na vstupu a výstupu stabilizátoru. (Někdy se uvádí i **absolutní činitel stabilizace** $S_a = \frac{\Delta U_1}{\Delta U_2}$). Čím vyšší je $S_u$, tím kvalitnější je stabilizace.

2. **Vnitřní (výstupní) dynamický odpor $R_i$:**
   Vyjadřuje „tvrdost“ stabilizátoru – jak málo klesne výstupní napětí při nárůstu zatěžovacího proudu (při konstantním $U_1$):
   $$
   R_i = -\left.\frac{\Delta U_2}{\Delta I_2}\right|_{U_1 = \text{konst.}}
   $$
   U dobrých zpětnovazebních stabilizátorů se $R_i$ pohybuje v řádu miliohmů ($\text{m}\Omega$).

3. **Činitel potlačení zvlnění (PSRR / činitel filtrace):**
   Udává schopnost stabilizátoru potlačit střídavé zvlnění vstupního napětí (často v decibelech, běžně $60$ až $80\text{ dB}$).

4. **Teplotní součinitel výstupního napětí $\alpha_U$:**
   Udává změnu výstupního napětí při změně teploty o $1\text{ K}$ (v $\text{mV/K}$ nebo $\text{ppm/K}$).

---

## 2. Parametrický stabilizátor se Zenerovou diodou

Parametrické stabilizátory využívají průběh voltampérové (VA) charakteristiky nelineárních prvků v oblasti, kde při velké změně proudu nastává jen nepatrná změna napětí (dříve doutnavky, dnes především **Zenerova dioda – ZD** zapojená v závěrném směru v oblasti Zenerova/lavinového průrazu).

![Schéma parametrického stabilizátoru se Zenerovou diodou](obrazky/15-obr-02.png)

### Princip činnosti
Zenerova dioda (ZD) je připojena paralelně k zátěži $R_z$ přes **předřadný (srážecí) rezistor $R$**. Vstupní napětí $U_1$ musí být vždy vyšší než stabilizované napětí $U_2 = U_Z$.
- Zvýší-li se $U_1$, vzroste proud tekoucí přes $R$ a ZD, ale napětí $U_Z$ na diodě se díky její strmé VA charakteristice téměř nezmění – přebytek napětí se „srazí“ na rezistoru $R$.
- Zvětší-li se odběr zátěže $I_2$, o stejnou hodnotu se zmenší proud $I_Z$ tekoucí diodou, takže celkový proud $I_1 = I_Z + I_2$ přes $R$ zůstane přibližně konstantní a napětí $U_2$ se nezmění.

### Výpočet předřadného rezistoru $R$
Aby dioda pracovala spolehlivě v oblasti stabilizace, musí jí vždy protékat proud v mezích $I_{Z\min} \le I_Z \le I_{Z\max}$:
- **Horní mez odporu $R_{\max}$** (nejhorší případ: nejnižší vstupní napětí $U_{1\min}$ a maximální zatěžovací proud $I_{2\max}$ – diodou musí protékat alespoň $I_{Z\min}$):
  $$
  R_{\max} = \frac{U_{1\min} - U_Z}{I_{Z\min} + I_{2\max}}
  $$
- **Dolní mez odporu $R_{\min}$** (nejhorší případ: nejvyšší vstupní napětí $U_{1\max}$ a minimální proud zátěží $I_{2\min}$, např. naprázdno $I_{2\min} = 0$ – proud diodou nesmí překročit $I_{Z\max} = P_{Z\max} / U_Z$):
  $$
  R_{\min} = \frac{U_{1\max} - U_Z}{I_{Z\max} + I_{2\min}}
  $$

Hodnotu rezistoru volíme z intervalu $R_{\min} < R < R_{\max}$ (a dimenzujeme jeho ztrátový výkon $P_R = \frac{(U_{1\max} - U_Z)^2}{R}$).

### Omezení parametrického stabilizátoru
- Vhodný pouze pro **malé zatěžovací proudy** (desítky mA) a jako **zdroj referenčního napětí** pro zpětnovazební stabilizátory.
- **Nízká účinnost** (velké ztráty na předřadném rezistoru a na Zenerově diodě, zejména naprázdno).
- Relativně **velký výstupní odpor** $R_i \approx r_Z \parallel R$ (jednotky až desítky $\Omega$) a nižší činitel stabilizace $S_u$ (typicky $10$ až $50$).

---

## 3. Zpětnovazební (regulační) lineární stabilizátory

Nevýhody parametrických stabilizátorů odstraňují zpětnovazební stabilizátory, které kombinují zdroj referenčního napětí se zesilovačem a výkonovým regulačním prvkem (tranzistorem).

### Jednoduchý sériový stabilizátor s tranzistorem (emitorový sledovač)
Nejjednodušší zlepšení parametrického stabilizátoru vznikne přidáním výkonového tranzistoru v zapojení **emitorového sledovače (SC)** mezi Zenerovu diodu a zátěž:

![Sériový stabilizátor s tranzistorem a Zenerovou diodou a VA charakteristika Zenerovy diody](obrazky/15-obr-03.png)

- Báze tranzistoru je udržována na konstantním napětí $U_{ZD}$ Zenerovou diodou (kterou teče jen malý proud $I_{ZD}$ a bázový proud $I_B = I_2 / h_{21E}$).
- Výstupní napětí je menší o úbytek na přechodu báze–emitor:
  $$
  U_2 = U_{ZD} - U_{BE} \approx U_{ZD} - 0{,}7\text{ V}
  $$
- **Princip záporné zpětné vazby:** klesne-li $U_2$ (např. při větším zatížení), zvětší se napětí $U_{BE} = U_{ZD} - U_2$, tranzistor se více otevře a pokles $U_2$ vykompenzuje.
- Výhodou je schopnost dodávat mnohonásobně větší výstupní proud (řádově ampéry) a zmenšení výstupního odporu přibližně $h_{21E}$-krát.

### Sériový zpětnovazební stabilizátor s tranzistory nebo operačním zesilovačem (OZ)
Pro dosažení vysokého činitele stabilizace ($S_u \sim 10^3$ až $10^4$) a velmi malého výstupního odporu ($R_i \sim \text{m}\Omega$) se zařazuje do zpětnovazební smyčky **rozdílový (chybový) zesilovač**, dnes nejčastěji **operační zesilovač (OZ)**:

```
                ┌───────────────┐
  U1 ───────────┤ Regulační T   ├───────────┬───────── U2
                └───────▲───────┘           │
                        │                   │
                 ┌──────┴──────┐           ┌┴┐
                 │  Chybový    │           │ │ R1
        U_ref ──►│  zesilovač  │◄──────────┤ │ (dělič)
        (ZD)     │    (OZ)     │           │ │ R2
                 └─────────────┘           └┬┘
                                            │
  GND ──────────────────────────────────────┴───────── GND
```

**Činnost smyčky:**
1. Odporový dělič $R_1, R_2$ odebírá poměrnou část výstupního napětí: $U_{\text{vz}} = U_2 \cdot \frac{R_2}{R_1 + R_2}$.
2. Chybový zesilovač (OZ) porovnává $U_{\text{vz}}$ se stabilním referenčním napětím $U_{\text{ref}}$ (ze Zenerovy diody nebo bandgap reference).
3. Rozdíl těchto napětí je mnohonásobně zesílen a řídí bázi sériového regulačního tranzistoru (u větších proudů v Darlingtonově zapojení).
4. Při poklesu $U_2$ se tranzistor více otevře (zmenší se úbytek $U_{CE}$), při nárůstu $U_2$ se přivře.
5. Výstupní napětí lze plynule nastavit volbou poměru rezistorů děliče:
   $$
   U_2 = U_{\text{ref}} \cdot \left(1 + \frac{R_1}{R_2}\right)
   $$

### Paralelní zpětnovazební stabilizátor
Regulační tranzistor je zapojen **paralelně k zátěži** (stejně jako Zenerova dioda v parametrickém stabilizátoru) a v sérii se vstupem je předřadný rezistor $R$. Regulační tranzistor odvádí přebytečný proud, který nespotřebuje zátěž.
- **Výhoda:** je přirozeně odolný vůči zkratu na výstupu (při zkratu přestane tranzistor vést a proud je omezen rezistorem $R$).
- **Nevýhoda:** velmi nízká účinnost (při malém odběru nebo naprázdno prochází celý proud regulačním tranzistorem a mění se v teplo). Používá se jen zřídka (např. integrovaná přesná programovatelná „Zenerova dioda“ **TL431**).

---

## 4. Integrované lineární stabilizátory

V moderní elektronice se téměř výhradně používají monolitické integrované stabilizátory v třívývodových pouzdrech (např. TO-220), které obsahují kompletní regulační smyčku, teplotně kompenzovanou napěťovou referenci (*bandgap*), proudovou pojistku proti zkratu i tepelnou ochranu.

### Pevné stabilizátory – řady 78xx a 79xx
- **Řada 78xx:** stabilizátory kladného napětí (`7805` = $+5\text{ V}$, `7812` = $+12\text{ V}$, `7815` = $+15\text{ V}$); výstupní proud obvykle do $1\text{ A}$ (varianty `78Lxx` do $100\text{ mA}$, `78Sxx` do $2\text{ A}$).
- **Řada 79xx:** stabilizátory záporného napětí (`7905` = $-5\text{ V}$, `7912` = $-12\text{ V}$, `7915` = $-15\text{ V}$).
- Vyžadují vstupní napětí o minimálně $2$ až $3\text{ V}$ vyšší než výstupní (**úbytek napětí – dropout voltage**) a malé blokovací kondenzátory (např. $100\text{ nF}$ až $330\text{ nF}$) co nejblíže vývodům proti rozkmitání.
- **LDO stabilizátory (*Low-Dropout*):** moderní lineární stabilizátory (používají PNP nebo P-MOSFET prvek), kterým stačí rozdíl $U_1 - U_2$ pouze $0{,}1$ až $0{,}5\text{ V}$.

### Nastavitelné stabilizátory – LM317 / LM337
- **LM317** (kladný, $1{,}25\text{ V}$ až $37\text{ V}$, proud až $1{,}5\text{ A}$) a jeho záporný protějšek **LM337**.
- Stabilizátor udržuje mezi výstupem (`OUT`) a nastavovacím vývodem (`ADJ`) konstantní referenční napětí $U_{\text{ref}} = 1{,}25\text{ V}$. Výstupní napětí se nastavuje dvěma rezistory $R_1$ (mezi OUT a ADJ, typicky $240\,\Omega$) a $R_2$ (mezi ADJ a GND):
  $$
  U_{\text{out}} = 1{,}25\text{ V} \cdot \left(1 + \frac{R_2}{R_1}\right) + I_{\text{adj}} \cdot R_2
  $$
  kde proud $I_{\text{adj}}$ je velmi malý (kolem $50\,\mu\text{A}$) a druhý člen se často zanedbává.

---

## 5. Spínané stabilizátory

U lineárních stabilizátorů pracuje regulační tranzistor v aktivní (lineární) oblasti jako proměnný rezistor – přebytečné napětí $U_1 - U_2$ se při proudu $I_2$ celé přeměňuje v teplo ($P_z = (U_1 - U_2)\cdot I_2$). Jejich účinnost bývá nízká (často $30$ až $60\,\%$) a vyžadují rozměrné chladiče.

**Spínané stabilizátory** tento problém řeší tím, že výkonový tranzistor (MOSFET) pracuje pouze ve **dvou stavech** – buď je plně **sepnutý** (téměř nulový úbytek napětí $\implies$ malá ztráta), nebo plně **rozepnutý** (nulový proud $\implies$ nulová ztráta).

### Princip činnosti (PWM)
1. Spínací tranzistor přerušuje vstupní stejnosměrné napětí vysokou frekvencí (desítky kHz až jednotky MHz) na obdélníkové impulzy.
2. Za spínačem je zapojen **LC dolnopropustný filtr** (tlumivka + kondenzátor + volnoběžná dioda), který pulzující napětí vyhladí na střední hodnotu.
3. Řídicí obvod měří výstupní napětí a mění **střídu** (šířku sepnutí $t_{\text{on}}$ vůči periodě $T$) pomocí **pulsně šířkové modulace (PWM)**. Pro snižující stabilizátor (*buck*) platí:
   $$
   U_2 = U_1 \cdot \frac{t_{\text{on}}}{T} = U_1 \cdot D
   $$
   kde $D \in (0, 1)$ je činitel plnění (střída).

### Srovnání lineárních a spínaných stabilizátorů

| Vlastnost | Lineární stabilizátor | Spínaný stabilizátor |
| :--- | :--- | :--- |
| **Účinnost** | Nízká ($30$–$65\,\%$), závisí na $U_2/U_1$ | Vysoká ($80$–$95\,\%$) |
| **Výstupní zvlnění a VF rušení** | Minimální, velmi „čisté“ napětí | Vyšší zvlnění, vyžaduje odrušení (EMC) |
| **Složitost a cena** | Jednoduchý, levný, málo součástek | Složitější zapojení (cívky, řízení PWM) |
| **Chlazení a rozměry** | Při větším výkonu velké chladiče | Malé ztráty, kompaktní rozměry |
| **Možnost zvýšit napětí ($U_2 > U_1$)** | Ne (pouze snižuje) | Ano (*boost*, *buck-boost*, invertující) |
