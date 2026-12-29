# 11. Obvody RLC a rezonance

> **Téma:** Sériový a paralelní rezonanční obvod RLC, Thomsonův vztah, fázorové diagramy, činitel jakosti Q, šířka pásma a kmitočtové charakteristiky.

**Rezonanční obvod (RLC obvod)** vznikne spojením rezistoru s činným odporem $R$, cívky s indukčností $L$ a kondenzátoru s kapacitou $C$. Rezonance je zvláštní stav střídavého obvodu, který nastane při určité **rezonanční frekvenci** $f_r$ (značena také $f_0$), kdy se vzájemně vykompenzují reaktance (nebo susceptance) cívky a kondenzátoru. Celková impedance obvodu je v rezonanci ryze činná a fázový posun mezi celkovým napětím a celkovým proudem je nulový ($\varphi = 0^\circ$).

Podle způsobu zapojení prvků rozlišujeme **sériový** a **paralelní** rezonanční obvod.

![Jednoduché rezonanční obvody: sériový, paralelní a paralelní se ztrátovým odporem v indukční větvi](obrazky/11-obr-01.png)

---

## 1. Sériový rezonanční obvod

V sériovém obvodu RLC protéká všemi prvky stejný proud $I$, který na jednotlivých součástkách vyvolává úbytky napětí $U_R$, $U_L$ a $U_C$. V symbolicko-komplexním tvaru je vyjádříme vztahy:

$$
\mathbf{U}_R = R_s \cdot \mathbf{I}, \qquad \mathbf{U}_L = j \omega L \cdot \mathbf{I}, \qquad \mathbf{U}_C = -j \frac{1}{\omega C} \cdot \mathbf{I}
$$

kde $\omega = 2\pi f$ je úhlový kmitočet, $X_L = \omega L$ je induktance (indukční reaktance) a $X_C = \frac{1}{\omega C}$ je kapacitance (kapacitní reaktance).

Celková impedance sériového obvodu je:

$$
\mathbf{Z} = R_s + j\left(\omega L - \frac{1}{\omega C}\right) = R_s + j(X_L - X_C)
$$

Velikost impedance (modul) a fázový posun $\varphi$ mezi napětím a proudem jsou dány vztahy:

$$
|Z| = \sqrt{R_s^2 + (X_L - X_C)^2}, \qquad \operatorname{tg}\varphi = \frac{X_L - X_C}{R_s}
$$

### Podmínka rezonance a Thomsonův vzorec

Rezonance (tzv. **napěťová rezonance**) nastává v okamžiku, kdy se velikosti induktance a kapacitance rovnají, tedy $X_L = X_C$:

$$
\omega_r L = \frac{1}{\omega_r C} \implies \omega_r = \frac{1}{\sqrt{LC}}
$$

Odtud dostáváme **Thomsonův vzorec** pro rezonanční kmitočet $f_r$ (resp. $f_0$):

$$
f_r = \frac{1}{2\pi\sqrt{LC}}
$$

V rezonanci platí:
- celková impedance je **minimální** a je rovna pouze činnému odporu obvodu: $|Z|_{\min} = R_s$,
- proud v obvodu dosahuje **maxima**: $I_{\max} = \frac{U}{R_s}$,
- napětí na cívce a kondenzátoru jsou stejně velká, ale opačně fázovaná ($\mathbf{U}_L = -\mathbf{U}_C$), takže se vzájemně ruší a celkové napětí je rovno úbytku na rezistoru ($\mathbf{U} = \mathbf{U}_R$),
- fázový posun je nulový ($\varphi = 0^\circ$, účiník $\cos\varphi = 1$).

### Fázorové diagramy sériového obvodu

Podle velikosti frekvence $f$ vůči rezonanční frekvenci $f_0$ nastávají tři případy (vztažným fázorem je společný proud $\mathbf{I}$):

1. **$f < f_0$ (pod rezonancí):** $X_L < X_C$, tedy $|U_L| < |U_C|$. Celkový fázový posun je $\varphi < 0^\circ$ (napětí se zpožďuje za proudem) – obvod má **kapacitní charakter**.
2. **$f > f_0$ (nad rezonancí):** $X_L > X_C$, tedy $|U_L| > |U_C|$. Celkový fázový posun je $\varphi > 0^\circ$ (napětí předbíhá proud) – obvod má **indukční charakter**.
3. **$f = f_0$ (rezonance):** $X_L = X_C$, tedy $|U_L| = |U_C|$ a $\varphi = 0^\circ$ – obvod má **činný (rezistivní) charakter**.

![Fázorové diagramy sériového rezonančního obvodu](obrazky/11-obr-03.png)

### Činitel jakosti a napěťové přepětí

V součástkách skutečného rezonančního obvodu vznikají při průchodu proudu ztráty. Tyto ztráty můžeme vzít v úvahu zařazením ztrátových odporů $R_L$ a $R_C$ do série s cívkou a kondenzátorem, které pak považujeme za bezeztrátové. Oba odpory dohromady dávají ztrátový odpor $R_{s0} = R_L + R_C$, pomocí něhož definujeme pro rezonanční frekvenci **činitel jakosti sériového obvodu naprázdno** $Q_0$ (v zapojeném obvodu se zatížením pak **provozní činitel jakosti** $Q$ s celkovým odporem $R_s$):

$$
Q = \frac{\omega_r L}{R_s} = \frac{1}{\omega_r C R_s} = \frac{1}{R_s}\sqrt{\frac{L}{C}}
$$

Činitel jakosti je bezrozměrná veličina a udává, kolikrát je v rezonanci napětí na cívce nebo kondenzátoru větší než napájecí napětí zdroje $U$:

$$
U_L = U_C = Q \cdot U
$$

Při vysokém činiteli jakosti ($Q \gg 1$, běžně desítky až stovky) vzniká na cívce a kondenzátoru značné **přepětí**, které může mnohonásobně převyšovat napětí zdroje a poškodit izolaci součástek. Proto se sériové rezonanci říká také **napěťová rezonance**.

### Rezonanční křivka a šířka pásma

Rezonanční křivka zobrazuje závislost velikosti impedance $|Z(f)|$ nebo proudu $I(f)$ na frekvenci. Čím větší je činitel jakosti $Q$, tím je rezonanční křivka **ostřejší** (užší) a obvod je více **selektivní**.

**Šířka pásma $B_3$** (třídecibelová šířka pásma) je rozsah kmitočtů mezi dolním mezním kmitočtem $f_1$ a horním mezním kmitočtem $f_2$, při nichž proud klesne na $\frac{1}{\sqrt{2}} \approx 0{,}707$ své maximální hodnoty (výkon klesne na polovinu, tedy o $3\text{ dB}$, a impedance vzroste na $|Z| = \sqrt{2}\, Z_0$):

$$
B_3 = f_2 - f_1 = \frac{f_r}{Q}
$$

![Rezonanční křivky tří sériových obvodů s různou jakostí a znázornění šířky pásma B3](obrazky/11-obr-04.png)

---

## 2. Paralelní rezonanční obvod

V paralelním rezonančním obvodu působí mezi svorkami $1, 1'$ společné napětí $U$, které vytváří celkový proud $I$. Ten se dělí do proudů jednotlivých větví ($I_R$, $I_L$, $I_C$). Pro idealizovaný paralelní obvod (obr. 188b) platí:

$$
\mathbf{I}_R = \frac{\mathbf{U}}{R_p}, \qquad \mathbf{I}_L = -j \frac{\mathbf{U}}{\omega L}, \qquad \mathbf{I}_C = j \omega C \cdot \mathbf{U}
$$

Celková admitance (komplexní vodivost) paralelního obvodu je:

$$
\mathbf{Y} = \frac{1}{\mathbf{Z}} = \frac{1}{R_p} + j\left(\omega C - \frac{1}{\omega L}\right) = G_p + j(B_C - B_L)
$$

### Podmínka rezonance

U ideálního paralelního obvodu nastává rezonance (tzv. **proudová rezonance**), když se vyrovnají susceptance větví ($B_C = B_L$, tj. $|I_L| = |I_C|$). Rezonanční frekvence je opět dána Thomsonovým vzorcem:

$$
f_r = \frac{1}{2\pi\sqrt{LC}}
$$

> [!NOTE]
> U reálného paralelního obvodu se sériovým ztrátovým odporem cívky $R_L$ (obr. 188c) je přesná rezonanční frekvence mírně nižší:
> $$f_r = \frac{1}{2\pi}\sqrt{\frac{1}{LC} - \frac{R_L^2}{L^2}}$$
> Pro obvody s vysokým činitelem jakosti ($Q > 10$) se však odchylka zanedbává a používá se klasický Thomsonův vzorec.

V rezonanci u paralelního obvodu platí:
- celková impedance dosahuje **maxima** a je ryze činná: $|Z|_{\max} = R_p$ (pro reálný obvod s odporem cívky $R_L$ je rezonanční odpor $R_{p0} \approx \frac{L}{C R_L} = Q_0^2 R_L$),
- celkový proud ze zdroje je **minimální**: $I_{\min} = \frac{U}{R_p}$,
- proudy cívkou a kondenzátorem jsou stejně velké a opačně fázované ($\mathbf{I}_L = -\mathbf{I}_C$), takže energie se přelévá mezi magnetickým polem cívky a elektrickým polem kondenzátoru a zdroj dodává pouze proud kryjící ztráty ($I = I_R$),
- fázový posun je nulový ($\varphi = 0^\circ$).

### Fázorové diagramy paralelního obvodu

Vztažným fázorem je společné napětí $\mathbf{U}$:

1. **$f < f_0$ (pod rezonancí):** $|I_L| > |I_C|$, celkový proud se zpožďuje za napětím ($\varphi > 0^\circ$) – obvod má **indukční charakter**.
2. **$f > f_0$ (nad rezonancí):** $|I_C| > |I_L|$, celkový proud předbíhá napětí ($\varphi < 0^\circ$) – obvod má **kapacitní charakter**.
3. **$f = f_0$ (rezonance):** $|I_L| = |I_C|$ a $\varphi = 0^\circ$ – obvod má **činný charakter** ($\mathbf{I} = \mathbf{I}_R$).

![Fázorové diagramy paralelního rezonančního obvodu](obrazky/11-obr-08.png)

### Činitel jakosti, nadproud a rezonanční křivky

Ztráty v součástkách paralelního obvodu vyjádříme paralelními ztrátovými odpory cívky $R_{pL}$ a kondenzátoru $R_{pC}$ (jejich paralelní kombinací vzniká výsledný odpor $R_p$). **Činitel jakosti paralelního rezonančního obvodu** je dán vztahem:

$$
Q = \frac{R_p}{\omega_r L} = \omega_r C R_p = R_p \sqrt{\frac{C}{L}}
$$

V rezonanci protéká vnitřní smyčkou $L$–$C$ tzv. **rezonanční nadproud**, který je $Q$-krát větší než napájecí proud ze zdroje:

$$
I_L = I_C = Q \cdot I
$$

Proto se paralelní rezonanci říká **proudová rezonance**. Pro šířku pásma (pokles impedance na $\frac{Z_0}{\sqrt{2}}$, tj. o $3\text{ dB}$) platí stejný vztah jako u sériového obvodu:

$$
B_3 = f_2 - f_1 = \frac{f_r}{Q}
$$

![Rezonanční křivky tří paralelních rezonančních obvodů](obrazky/11-obr-09.png)

---

## 3. Srovnání sériového a paralelního rezonančního obvodu

| Vlastnost | Sériový RLC obvod | Paralelní RLC obvod |
| :--- | :--- | :--- |
| **Typ rezonance** | Napěťová rezonance | Proudová rezonance |
| **Rezonanční kmitočet** | $f_r = \frac{1}{2\pi\sqrt{LC}}$ | $f_r = \frac{1}{2\pi\sqrt{LC}}$ (pro $Q > 10$) |
| **Impedance při $f = f_r$** | Minimální ($|Z|_{\min} = R_s$) | Maximální ($|Z|_{\max} = R_p$) |
| **Celkový proud při $f = f_r$** | Maximální ($I_{\max} = U / R_s$) | Minimální ($I_{\min} = U / R_p$) |
| **Charakter při $f < f_r$** | Kapacitní ($\varphi < 0^\circ$) | Indukční ($\varphi > 0^\circ$) |
| **Charakter při $f > f_r$** | Indukční ($\varphi > 0^\circ$) | Kapacitní ($\varphi < 0^\circ$) |
| **Činitel jakosti $Q$** | $Q = \frac{1}{R_s}\sqrt{\frac{L}{C}} = \frac{\omega_r L}{R_s}$ | $Q = R_p\sqrt{\frac{C}{L}} = \frac{R_p}{\omega_r L}$ |
| **Jev v rezonanci** | Přepětí: $U_L = U_C = Q \cdot U$ | Nadproud: $I_L = I_C = Q \cdot I$ |
| **Šířka pásma $B_3$** | $B_3 = f_r / Q$ | $B_3 = f_r / Q$ |

### Praktické využití rezonančních obvodů
- **Laděné VF a MF zesilovače** (paralelní obvod v kolektoru jako selektivní zátěž),
- **pásmové propusti a pásmové zádrže** (odrušovací filtry, přijímače rozhlasu a televize),
- **oscilátory** (LC oscilátory pro generování harmonického signálu),
- **kompenzace jalového výkonu** v silnoproudé elektrotechnice (paralelní kondenzátorová kompenzace indukční zátěže).
