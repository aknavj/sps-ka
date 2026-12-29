# 23. Měření imitancí obvodů

> **Téma:** Pojem imitance (impedance a admitance), náhradní schémata pasivních součástek, měření střídavými můstky (Scheringův, Maxwell-Wienův, Hayův), substituční rezonanční metoda, elektronické LCR metry a VKV metody.

## Základní pojmy

**Imitance** je souhrnný název pro **zdánlivé odpory (impedance)** a **zdánlivé vodivosti (admitance)** elektrických součástek a dvoupólů, včetně jejich imaginárních složek (reaktance $X$ a susceptance $B$): tedy veličin $\underline{Z}, \underline{Y}, X, B$.

### Impedance $\underline{Z}$

Komplexní impedance popisuje chování součástky v **sériovém náhradním schématu** (odpor $R$ v sérii s reaktancí $X$):

$$\underline{Z}_x = R + jX = |\underline{Z}_x| \cdot e^{j\varphi} \qquad [\Omega]$$

- **$R$** – činný (rezistivní) odpor $[\Omega]$,
- **$X$** – **reaktance** (jalový odpor) $[\Omega]$:
  $$X = X_L - X_C = \omega L - \frac{1}{\omega C}$$
  - pro induktivní charakter ($X_L > X_C$): $\underline{Z} = R + j(X_L - X_C)$ (kladný fázový posuv $\varphi > 0$),
  - pro kapacitní charakter ($X_C > X_L$): $\underline{Z} = R - j(X_C - X_L)$ (záporný fázový posuv $\varphi < 0$).
- Modul impedance: $|\underline{Z}| = \sqrt{R^2 + X^2}$, fázový úhel: $\tan\varphi = \frac{X}{R}$.

### Admitance $\underline{Y}$

Komplexní admitance je převrácená hodnota impedance a popisuje **paralelní náhradní schéma** (vodivost $G$ paralelně se susceptancí $B$):

$$\underline{Y} = \frac{1}{\underline{Z}} = G + jB = |\underline{Y}| \cdot e^{-j\varphi} \qquad [\text{S}]$$

- **$G$** – činná vodivost (konduktance) $[\text{S}]$,
- **$B$** – **susceptance** (jalová vodivost) $[\text{S}]$, kde $B = B_C - B_L = \omega C - \frac{1}{\omega L}$.

Přepočet mezi sériovými a paralelními parametry:

$$G = \frac{R}{R^2 + X^2}, \qquad B = \frac{-X}{R^2 + X^2}$$

### Jakost a ztrátový činitel

Kvalitu reálných cívek a kondenzátorů vyjadřujeme dvěma navzájem převrácenými bezrozměrnými parametry:
- **Činitel jakosti $Q$** (používá se zejména u cívek): $Q = \frac{|X_s|}{R_s} = \frac{|B_p|}{G_p}$ (pro cívku $Q_L = \frac{\omega L_s}{R_s}$).
- **Ztrátový činitel $\tan\delta$** (používá se zejména u kondenzátorů): $\tan\delta = \frac{1}{Q} = \frac{R_s}{|X_s|} = \frac{G_p}{|B_p|}$ (pro kondenzátor $\tan\delta = \omega C_s R_s = \frac{1}{\omega C_p R_p}$).

---

## Metody měření imitancí

### 1. Střídavé můstky (Wheatstonova typu)

Střídavý můstek je tvořen čtyřmi větvemi s obecnými impedancemi $\underline{Z}_1 = \underline{Z}_x$, $\underline{Z}_2$, $\underline{Z}_3$, $\underline{Z}_4$. Do jedné úhlopříčky je připojen střídavý napájecí zdroj (`~`) a do druhé citlivý střídavý nulový indikátor (`NI` – např. selektivní mikrovoltmetr nebo osciloskop).

```text
                   o
                  / \
          Z_1=Z_x/   \Z_2
                /     \
       o-------o--(NI)-o-------o
       |        \     /        |
       |      Z_3\   /Z_4      |
       |          \ /          |
       |           o           |
       +---------( ~ )---------+
```

**Obecná podmínka rovnováhy můstku** (nulové napětí na `NI`):

$$\underline{Z}_1 \cdot \underline{Z}_4 = \underline{Z}_2 \cdot \underline{Z}_3$$

Protože jde o rovnici v komplexních číslech, rozpadá se na **dvě reálné podmínky**, které musí být splněny současně (proto musí mít střídavý můstek **dva nezávislé nastavitelné prvky**):

1. **Podmínka pro moduly:** $|\underline{Z}_1| \cdot |\underline{Z}_4| = |\underline{Z}_2| \cdot |\underline{Z}_3|$
2. **Podmínka pro fáze:** $\varphi_1 + \varphi_4 = \varphi_2 + \varphi_3$

(Ekvivalentně: rovnost reálných částí a rovnost imaginárních částí.)

#### Přehled nejdůležitějších střídavých můstků

| Můstek | Měřená veličina | Vhodné použití | Podmínky rovnováhy |
| :--- | :--- | :--- | :--- |
| **Scheringův** | $C_x$, $\tan\delta$ | Kondenzátory (i na vysokém napětí – izolace kabelů, transformátorů) | $C_x = C_N \frac{R_4}{R_3}$, $\tan\delta = \omega C_4 R_4$ |
| **Maxwell-Wienův** | $L_x$, $R_x$ ($Q_x$) | Cívky s nižším činitelem jakosti ($Q < 10$), nezávislý na frekvenci | $L_x = R_2 R_3 C_4$, $R_x = \frac{R_2 R_3}{R_4}$ |
| **Hayův** | $L_x$, $R_x$ ($Q_x$) | Cívky s vysokým činitelem jakosti ($Q > 10$) | $L_x = \frac{R_2 R_3 C_4}{1 + (\omega C_4 R_4)^2}$, $Q_x = \frac{1}{\omega C_4 R_4}$ |
| **Wienův (sériový/paralelní)** | $C_x$, $R_x$ | Kondenzátory se ztrátami při akustických kmitočtech | $C_x = C_N \frac{R_4}{R_3}$, $R_x = R_N \frac{R_3}{R_4}$ |
| **Owenův** | $L_x$, $R_x$ | Cívky s feromagnetickým jádrem (lze přivést ss předmagnetizaci) | $L_x = R_2 R_4 C_3$, $R_x = \frac{C_3}{C_4} R_2$ |

*Poznámka k vysokofrekvenčním můstkům:* Na vyšších kmitočtech vadí parazitní kapacity větví proti zemi – ty se odstraňují **stíněním** a **Wagnerovým zemnicím pomocným děličem**, který udržuje oba body nulového indikátoru na potenciálu země.

---

### 2. Substituční rezonanční metoda

Pro vyšší kmitočty (od cca **$100\,\text{kHz}$ do $100\,\text{MHz}$**), kde klasické můstky ztrácejí přesnost vlivem parazitních vazeb, se používá měření pomocí **paralelního rezonančního obvodu** (admitanční substituce).

```text
                C_v
   +---+        ||
   | O |--------||----+--------+---------+---------+---------+-----+
   +---+              |        |         |         |         |     |
     |                )      [ R ]      === C     [ ] Y_x    |   [V_stř]
     |               L)      (var.)    (kalib.)   [ ] (nezn.)|     |
     |                )        | (odpoj.)|         |         |     |
     +----------------+--------+---------+---------+---------+-----+
```

- **`O`** – laditelný vf oscilátor se slabou kapacitní vazbou přes malý kondenzátor $C_v$ (působí jako zdroj konstantního proudu).
- **`L`** – pomocná cívka s vysokou jakostí, **`C`** – přesný kalibrovaný ladicí kondenzátor, **`R`** – kalibrovaný odpojitelný odpor (vodivost $G = 1/R$).
- **`V_stř`** – vysokoohmový elektronický vf voltmetr.

#### Postup měření (dvoukroková substituce)

1. **První měření (s připojenou neznámou admitancí $\underline{Y}_x$):**
   - **Odpojíme** kalibrovaný odpor $R$.
   - K obvodu připojíme neznámou admitanci $\underline{Y}_x = G_x + j B_x$.
   - Kondenzátorem $C$ **naladíme obvod do rezonance** (maximum výchylky na voltmetru $V_{\text{stř}}$). Odečteme hodnotu kapacity $C_1$ a rezonančního napětí $U_1$.
2. **Druhé měření (substituce – nahrazení $\underline{Y}_x$ normály):**
   - Odpojíme neznámou admitanci $\underline{Y}_x$ a připojíme kalibrovaný odpor $R$.
   - Kondenzátorem $C$ obvod **znovu naladíme do rezonance** – odečteme novou kapacitu $C_2$.
   - Nastavíme hodnotu odporu $R$ tak, aby rezonanční napětí na voltmetru dosáhlo přesně stejné hodnoty $U_1$ jako v prvním kroku.

Protože byl v obou případech rezonanční stav obvodu identický, platí pro neznámou admitanci:

$$G_x = \frac{1}{R}, \qquad B_x = \omega \cdot (C_2 - C_1)$$

- Je-li $C_2 > C_1$, má $\underline{Y}_x$ **kapacitní charakter** ($C_x = C_2 - C_1$).
- Je-li $C_2 < C_1$, má $\underline{Y}_x$ **induktivní charakter** ($L_x = \frac{1}{\omega^2 (C_1 - C_2)}$).

Velkou výhodou substituční metody je, že se automaticky vyloučí chyby způsobené vlastními ztrátami cívky $L$, vstupní kapacitou voltmetru i vazebního kondenzátoru $C_v$.

---

## Další metody měření imitancí (doplnění učiva ELM)

### 3. Přímé metody (U–I–P a třívoltmetrová metoda)

Používají se zejména pro silnoproudé prvky (tlumivky, cívky s jádrem při jmenovitém proudu na $50\,\text{Hz}$):
- **Metoda U–I–P:** Změříme napětí $U$, proud $I$ a činný výkon $P$. Pak platí:
  $$|\underline{Z}| = \frac{U}{I}, \qquad R = \frac{P}{I^2}, \qquad |X| = \sqrt{|\underline{Z}|^2 - R^2}$$
- **Třívoltmetrová metoda:** Neznámou impedanci $\underline{Z}_x$ zapojíme do série se známým bezindukčním rezistorem $R_N$ a změříme $U_x$, $U_R$ a celkové $U$.

### 4. Elektronické digitální LCR metry (autovyvažovací můstek)

Moderní laboratorní LCR metry pracují nejčastěji na principu **I–V převodníku (autovyvažovacího můstku)** s operačním zesilovačem a **fázově citlivými (vektorovými) detektory**:

1. Generátor přivede na měřenou impedanci $\underline{Z}_x$ přesné sinusové napětí $\underline{U}_x$ (např. $100\,\text{Hz}$, $1\,\text{kHz}$, $10\,\text{kHz}$, $100\,\text{kHz}$).
2. Proud $\underline{I}_x$ procházející součástkou teče do virtuální nuly operačního zesilovače se známým zpětnovazebním rezistorem $R_r$, čímž vznikne výstupní napětí $\underline{U}_r = -R_r \underline{I}_x$.
3. Dvojice fázově citlivých detektorů (řízených referenčním signálem $0^\circ$ a $90^\circ$) oddělí **reálnou složku ($R$)** a **imaginární složku ($X$)** a A/D převodník s mikrokontrolérem zobrazí $L, C, R, |\underline{Z}|, \varphi, Q$ nebo $\tan\delta$.
4. Pro potlačení odporu přívodních kabelů (u malých impedancí) a parazitních kapacit (u velkých impedancí) se používá **čtyřvodičové stíněné (Kelvinovo) připojení**.

### 5. Měření imitancí na VKV a mikrovlnách

Nad $100\,\text{MHz}$ se rozměry součástek blíží vlnové délce a přívody se chovají jako vedení. Impedance se proto měří pomocí:
- **Měřicího vedení (stojatého vlnění):** Změří se činitel stojatého vlnění ($\text{PSV} = U_{\max}/U_{\min}$) a poloha prvního minima napětí od zátěže; neznámá normovaná impedance se odečte ze **Smithova diagramu**.
- **Vektorového síťového analyzátoru (VNA):** Měří komplexní činitel odrazu $\underline{\Gamma}$ (parametr $S_{11}$), ze kterého se přímo vypočte impedance:
  $$\underline{Z}_x = Z_0 \cdot \frac{1 + \underline{\Gamma}}{1 - \underline{\Gamma}}$$

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/23-sken-01.jpg)
