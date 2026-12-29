# 10. Obvody RC a RL

> **Téma:** Sériové a paralelní obvody RC a RL ve střídavém obvodu, fázorové diagramy, časová konstanta a přechodové děje, integrační a derivační články a jejich frekvenční charakteristiky.

> Sériový a paralelní obvod RC a RL, časová konstanta a přechodové děje, integrační a derivační článek, mezní kmitočet a frekvenční charakteristiky.

Obvody **RC** (rezistor + kondenzátor) a **RL** (rezistor + cívka) jsou základní lineární kmitočtově závislé obvody 1. řádu. Využívají se jako jednoduché frekvenční filtry, fázovací, integrační a derivační články nebo časovací obvody.

Připomenutí reaktancí pro harmonický (sinusový) signál o kmitočtu $f$ ($\omega = 2\pi f$):

$$X_C = \frac{1}{\omega C} = \frac{1}{2\pi f C}, \qquad X_L = \omega L = 2\pi f L$$

---

## Sériové obvody RC a RL

### Sériový obvod RC

Sériové spojení činného odporu $R$ a kapacitní reaktance $X_C$ (kondenzátoru). Oběma prvky prochází stejný sinusový proud $I$.
- Napětí na rezistoru $U_R = R \cdot I$ je **ve fázi** s proudem $I$.
- Napětí na kondenzátoru $U_C = X_C \cdot I = \dfrac{I}{2\pi f C}$ je **fázově zpožděno o $90^\circ$** za proudem (a tedy i za napětím $U_R$).

![Sériový obvod RC a fázorový diagram napětí při kritickém kmitočtu](obrazky/10-obr-03.png)

*Fázorový diagram napětí sériového obvodu RC: celkové napětí $U$ tvoří přeponu pravoúhlého trojúhelníku s odvěsnami $U_R$ a $U_C$. Při mezním (kritickém) kmitočtu $f_m$ platí $R = X_C$, tedy $U_R = U_C$ a fázový posun $\varphi = -45^\circ$.*

**Základní vztahy pro sériový RC obvod:**
- Celkové napětí:
  $$U = \sqrt{U_R^2 + U_C^2}$$
- Impedance obvodu (komplexně $\hat{Z} = R - \mathrm{j} X_C$):
  $$Z = \sqrt{R^2 + X_C^2} = \sqrt{R^2 + \left(\frac{1}{\omega C}\right)^2}$$
- Fázový posun (napětí se zpožďuje za proudem $\Rightarrow \varphi < 0$):
  $$\tan\varphi = -\frac{X_C}{R} = -\frac{1}{\omega R C}$$

### Sériový obvod RL

Sériové spojení činného odporu $R$ a induktivní reaktance $X_L$ (cívky). Obvodem prochází společný sinusový proud $I$.
- Napětí na rezistoru $U_R = R \cdot I$ je **ve fázi** s proudem $I$.
- Napětí na cívce $U_L = X_L \cdot I = 2\pi f L \cdot I$ **předbíhá o $90^\circ$** napětí na rezistoru i proud $I$.

**Základní vztahy pro sériový RL obvod:**
- Celkové napětí:
  $$U = \sqrt{U_R^2 + U_L^2}$$
- Impedance obvodu (komplexně $\hat{Z} = R + \mathrm{j} X_L$):
  $$Z = \sqrt{R^2 + X_L^2} = \sqrt{R^2 + (\omega L)^2}$$
- Fázový posun (napětí předbíhá proud $\Rightarrow \varphi > 0$):
  $$\tan\varphi = \frac{X_L}{R} = \frac{\omega L}{R}$$

---

## Paralelní obvody RC a RL

U paralelních obvodů je na obou větvích společné sinusové napětí $U$ a sčítají se fázory proudů (pracujeme často s admitancí $Y = 1/Z$, vodivostí $G = 1/R$ a susceptancemi $B_C = \omega C$, $B_L = \frac{1}{\omega L}$).

### Paralelní obvod RC
Při paralelním spojení odporu $R$ a kondenzátoru $C$ na společném napětí $U$:
- Proud rezistorem $I_R = \dfrac{U}{R} = G \cdot U$ je **ve fázi** s napětím $U$.
- Proud kondenzátorem $I_C = \dfrac{U}{X_C} = \omega C \cdot U$ **předbíhá napětí $U$ o $90^\circ$** (a tím i proud $I_R$).
- Celkový proud, admitance a fázový posun:
  $$I = \sqrt{I_R^2 + I_C^2}, \qquad Y = \frac{1}{Z} = \sqrt{\left(\frac{1}{R}\right)^2 + (\omega C)^2}, \qquad \tan\varphi = -\frac{I_C}{I_R} = -\omega R C$$

### Paralelní obvod RL
Při paralelním spojení odporu $R$ a ideální cívky $L$ na společném napětí $U$:
- Proud rezistorem $I_R = \dfrac{U}{R}$ je **ve fázi** s napětím $U$.
- Proud cívkou $I_L = \dfrac{U}{X_L} = \dfrac{U}{\omega L}$ se **zpožďuje o $90^\circ$** za napětím $U$ a proudem $I_R$.
- Celkový proud, admitance a fázový posun:
  $$I = \sqrt{I_R^2 + I_L^2}, \qquad Y = \frac{1}{Z} = \sqrt{\left(\frac{1}{R}\right)^2 + \left(\frac{1}{\omega L}\right)^2}, \qquad \tan\varphi = \frac{I_L}{I_R} = \frac{R}{\omega L}$$

---

## Časová konstanta a přechodové děje

Při skokové změně stejnosměrného napětí (např. při zapnutí nebo vypnutí spínače) se napětí na kondenzátoru ani proud cívkou nemohou změnit skokem – probíhá exponenciální **přechodový děj**, jehož rychlost určuje **časová konstanta $\tau$** (jednotka sekunda, $\text{s}$):

$$\tau_{RC} = R \cdot C \qquad \text{(obvod RC)}, \qquad \tau_{RL} = \frac{L}{R} \qquad \text{(obvod RL)}$$

### Přechodové děje v obvodu RC
- **Nabíjení kondenzátoru** ze zdroje napětí $U_0$ přes rezistor $R$:
  $$u_C(t) = U_0 \cdot \left(1 - e^{-t/\tau}\right), \qquad i(t) = \frac{U_0}{R} \cdot e^{-t/\tau}$$
  Za čas $t = \tau$ se kondenzátor nabije na **$63{,}2\,\%$** konečného napětí $U_0$ ($1 - e^{-1} \approx 0{,}632$).
- **Vybíjení kondenzátoru** (počáteční napětí $U_0$) přes rezistor $R$:
  $$u_C(t) = U_0 \cdot e^{-t/\tau}$$
  Za čas $t = \tau$ klesne napětí na **$36{,}8\,\%$** původní hodnoty ($e^{-1} \approx 0{,}368$).

Za dobu $t \approx 5\tau$ je přechodový děj prakticky ukončen (dosaženo $> 99{,}3\,\%$ ustálené hodnoty).

### Přechodové děje v obvodu RL
- **Zapnutí cívky** (nárůst proudu při připojení na $U_0$ přes odpor $R$, ustálený proud $I_0 = U_0 / R$):
  $$i(t) = I_0 \cdot \left(1 - e^{-t/\tau}\right), \qquad u_L(t) = U_0 \cdot e^{-t/\tau}$$
- **Vypnutí (zkratování) cívky** přes odpor $R$:
  $$i(t) = I_0 \cdot e^{-t/\tau}$$
  *(Při náhlém přerušení obvodu cívky s velkým odporem $R$ vzniká velmi vysoké indukované přepětí $u_L = -L \frac{\mathrm{d}i}{\mathrm{d}t}$, proto se cívky chrání nulovací diodou nebo varistorem.)*

---

## Integrační a derivační články (dvojbrany RC a RL)

Integrační a derivační články RC a RL patří mezi pasivní kmitočtově závislé **dvojbrany** (čtyřpóly) se vstupním napětím $U_1$ a výstupním napětím $U_2$. Jejich chování popisuje komplexní **napěťový přenos $\hat{A}$**:

$$\hat{A} = \frac{\hat{U}_2}{\hat{U}_1}$$

Je-li $|A| > 1$, jedná se o zesílení; je-li $|A| < 1$ (u pasivních RC/RL článků vždy $|A| \le 1$), dochází k **útlumu**. Frekvenční závislost přenosu se zobrazuje v logaritmickém měřítku a přenos se vyjadřuje v **decibelech ($\text{dB}$)**:

$$a = 20 \cdot \log \left|\frac{U_2}{U_1}\right| \quad [\text{dB}]$$

### Mezní (kritický) kmitočet $f_m$
**Mezní kmitočet $f_m$** (též $f_k$) je kmitočet, při kterém se odpor $R$ rovná reaktanci ($R = X_C$ nebo $R = X_L$):

$$f_m = \frac{1}{2\pi \tau} \quad \Longrightarrow \quad f_{m(RC)} = \frac{1}{2\pi R C}, \qquad f_{m(RL)} = \frac{R}{2\pi L}$$

Na mezním kmitočtu $f = f_m$ platí pro oba typy článků:
- velikost přenosu klesne na $|A(f_m)| = \dfrac{1}{\sqrt{2}} \approx 0{,}707$,
- v decibelech odpovídá pokles přesně **$-3\,\text{dB}$** (výkon klesne na polovinu),
- velikost fázového posunu mezi výstupem a vstupem je přesně **$45^\circ$** ($-45^\circ$ u integračního, $+45^\circ$ u derivačního).

---

### Integrační článek (dolní propust – DP)

- **Zapojení:**
  - **RC:** vstup na sériové spojení $R$ a $C$, výstup $U_2$ se odebírá z **kondenzátoru $C$**.
  - **RL:** vstup na sériové spojení $L$ a $R$, výstup $U_2$ se odebírá z **rezistoru $R$**.
- **Frekvenční vlastnosti:** Chová se jako **dolnofrekvenční propust (DP)** – nízké kmitočty ($f \ll f_m$) propouští téměř bez útlumu ($a \approx 0\,\text{dB}$, $\varphi \approx 0^\circ$), vysoké kmitočty ($f \gg f_m$) potlačuje se strmostí **$-20\,\text{dB/dekádu}$** (fázový posun se blíží $-90^\circ$, výstup se zpožďuje za vstupem).
- **Přenos a fáze:**
  $$|A(f)| = \frac{1}{\sqrt{1 + \left(\dfrac{f}{f_m}\right)^2}}, \qquad \varphi = -\arctan\left(\frac{f}{f_m}\right)$$
- **Časová funkce (integrace):** Pokud je časová konstanta mnohem větší než doba trvání impulzu ($\tau \gg T$, resp. $f \gg f_m$), je výstupní napětí přibližně úměrné časovému integrálu vstupního napětí ($u_2(t) \approx \frac{1}{\tau} \int u_1(t)\,\mathrm{d}t$) – např. obdélníkový signál se mění na pilovitý/trojúhelníkový.

![Integrační články RC a RL a jejich útlumová, fázová a fázorová charakteristika](obrazky/10-obr-01.png)

---

### Derivační článek (horní propust – HP)

Vzájemnou záměnou rezistoru a kondenzátoru (nebo cívky) v zapojení integračního článku vznikne **derivační článek**:
- **Zapojení:**
  - **RC:** vstup na sériové spojení $C$ a $R$, výstup $U_2$ se odebírá z **rezistoru $R$**.
  - **RL:** vstup na sériové spojení $R$ a $L$, výstup $U_2$ se odebírá z **cívky $L$**.
- **Frekvenční vlastnosti:** Chová se jako **hornofrekvenční propust (HP)** – stejnosměrnou složku blokuje, nízké kmitočty ($f \ll f_m$) tlumí se sklonem **$+20\,\text{dB/dekádu}$** (fázový posun se blíží $+90^\circ$, výstup předbíhá vstup), vysoké kmitočty ($f \gg f_m$) propouští bez útlumu ($a \approx 0\,\text{dB}$, $\varphi \approx 0^\circ$).
- **Přenos a fáze:**
  $$|A(f)| = \frac{1}{\sqrt{1 + \left(\dfrac{f_m}{f}\right)^2}} = \frac{f / f_m}{\sqrt{1 + \left(\dfrac{f}{f_m}\right)^2}}, \qquad \varphi = +\arctan\left(\frac{f_m}{f}\right)$$
- **Časová funkce (derivace):** Pokud je časová konstanta mnohem menší než perioda/délka impulzu ($\tau \ll T$, resp. $f \ll f_m$), je výstupní napětí úměrné časové derivaci vstupního napětí ($u_2(t) \approx \tau \frac{\mathrm{d}u_1(t)}{\mathrm{d}t}$) – z obdélníkového signálu vznikají krátké kladné a záporné **jehlové impulzy** v okamžicích náběžné a sestupné hrany (využití ke spouštění klopných obvodů).

![Derivační články RC a RL a jejich útlumová, fázová a fázorová charakteristika](obrazky/10-obr-02.png)

---

## Přehledové srovnání integračního a derivačního článku

| Vlastnost | Integrační článek (DP) | Derivační článek (HP) |
| :--- | :--- | :--- |
| **Zapojení RC / RL** | Výstup na $C$ / výstup na $R$ | Výstup na $R$ / výstup na $L$ |
| **Typ filtru** | Dolní propust (propouští $f < f_m$) | Horní propust (propouští $f > f_m$) |
| **Stejnosměrný signál ($f = 0$)** | Propouští ($|A| = 1$, $0\,\text{dB}$) | Blokuje ($|A| = 0$, $-\infty\,\text{dB}$) |
| **Přenos na $f = f_m$** | $0{,}707$ ($-3\,\text{dB}$) | $0{,}707$ ($-3\,\text{dB}$) |
| **Fázový posun $\varphi$** | $0^\circ \text{ až } -90^\circ$ (na $f_m$: $-45^\circ$) | $+90^\circ \text{ až } 0^\circ$ (na $f_m$: $+45^\circ$) |
| **Strmost v nepropustném pásmu** | $-20\,\text{dB/dekádu}$ ($-6\,\text{dB/oktávu}$) | $+20\,\text{dB/dekádu}$ ($+6\,\text{dB/oktávu}$) |
| **Podmínka pro časovou operaci** | $\tau \gg T$ (integrace) | $\tau \ll T$ (derivace) |
| **Odezva na obdélníkový signál** | Zkosení hran až trojúhelníkový průběh | Úzké kladné a záporné jehlové impulzy |
