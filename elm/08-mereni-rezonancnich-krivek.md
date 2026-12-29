# 8. Měření rezonančních křivek

> **Téma:** Sériový a paralelní rezonanční obvod RLC, Thomsonův vztah, činitel jakosti a šířka pásma, průběh impedančních, přenosových a fázových charakteristik a praktické metody měření rezonančních křivek (bod po bodu, rozmítací generátor – wobler).

---

## Podstata elektrické rezonance

**Rezonance** nastává v obvodu obsahujícím indukčnost $L$ a kapacitu $C$ tehdy, když se induktivní reaktance rovná kapacitní reaktanci ($X_L = X_C$), takže se jejich jalové účinky navzájem vyruší. Celková impedance obvodu je v rezonanci čistě činná (reálná) a **fázový posun mezi napětím a proudem je nulový ($\varphi = 0^\circ$)**.

Z podmínky $\omega_r L = \dfrac{1}{\omega_r C}$ plyne **Thomsonův vztah** pro rezonanční kmitočet $f_r$:

$$f_r = \frac{1}{2\pi\sqrt{LC}}, \qquad \omega_r = \frac{1}{\sqrt{LC}}$$

**Rezonanční křivka** je grafická závislost impedance $Z(f)$, proudu $I(f)$, napětí $U_2(f)$ nebo přenosu $A(f)$ rezonančního obvodu na kmitočtu $f$ v okolí rezonančního kmitočtu $f_r$.

---

## 1. Sériový rezonanční obvod RLC (napěťová rezonance)

Prvky $R$, $L$, $C$ jsou zapojeny **za sebou** (sériově). Celková impedance obvodu je:

$$Z = \frac{U}{I} = \sqrt{R^2 + \left(\omega L - \frac{1}{\omega C}\right)^2}$$

```text
  Blokové zapojení (sériová větev):           Impedanční charakteristika Z(f):
                                                Z [Ω]
     o---[  RLC  ]---o                            ^
     |               |                            |\             /
   U_1               U_2                          | \           /
     |               |                            |  \         /
     o---------------o                            |   \_______/  <- Z_min = R
                                                  +-------+-------> f [Hz]
                                                  0      f_r
```

### Vlastnosti v sériové rezonanci ($f = f_r$)

- **Impedance je minimální** a čistě reálná: $Z_{\min} = R$.
- **Proud v obvodu je maximální**: $I_{\max} = \dfrac{U}{R}$ (při napájení ze zdroje konstantního napětí $U$).
- **Činitel jakosti** (kvalita sériového rezonančního obvodu):
  $$Q = \frac{\omega_0 L}{R} = \frac{1}{\omega_0 R C} = \frac{1}{\tan\delta}$$
- **Převýšení napětí:** na cívce i na kondenzátoru vznikají $Q$-krát větší napětí než je napětí zdroje ($U_L = U_C = Q \cdot U$), která mají opačnou fázi a navzájem se ruší.
- **Přenos signálu:** je-li sériový obvod RLC zapojen v podélné větvi napěťového děliče (proti zatěžovacímu odporu na výstupu $U_2$), má při minimální impedanci ($f = f_r$) **maximální přenos** (pásmová propust); při maximální impedanci (mimo rezonanci) je přenos minimální. Naopak v příčné větvi funguje jako pásmová zádrž.
- **Fázová charakteristika $\varphi(f)$:** pro $f < f_r$ převažuje kapacita ($\varphi \to -90^\circ$), při $f = f_r$ je $\varphi = 0^\circ$, pro $f > f_r$ převažuje indukčnost ($\varphi \to +90^\circ$).

---

## 2. Paralelní rezonanční obvod RLC (proudová rezonance)

Prvky $L$ a $C$ jsou zapojeny **vedle sebe** (paralelně), ztráty obvodu vyjadřuje paralelní odpor $R_p$ (nebo sériový ztrátový odpor cívky $R_s$).

```text
  Blokové zapojení (příčná větev):            Impedanční charakteristika Z(f):
                                                Z [Ω]
     o---(R_v)---+---o                            ^
     |           |   |                            |      /\  <- Z_max = R_p
   U_1         [RLC] U_2                          |     /  \
     |           |   |                            |    /    \
     o-----------+---o                            |___/      \___
                                                  +------+--------> f [Hz]
                                                  0     f_r
```

*(Pozn.: Aby se projevila rezonance na výstupním napětí $U_2$, musí být paralelní obvod buzen ze zdroje s velkým vnitřním/předřadným odporem $R_v$, tedy ze zdroje proudu.)*

### Vlastnosti v paralelní rezonanci ($f = f_r$)

- **Impedance je maximální** a čistě reálná:
  $$Z_{\max} = R_p = \frac{L}{C \cdot R_s} = Q \cdot \omega_r L$$
- **Celkový odebíraný proud ze zdroje je minimální** ($I_{\min} = U / R_p$), naopak uvnitř smyčky $L\text{–}C$ koluje $Q$-krát větší rezonanční proud ($I_L = I_C = Q \cdot I$ – proudové převýšení).
- **Činitel jakosti** paralelního obvodu:
  $$Q = \frac{R_p}{\omega_0 L} = \omega_0 R_p C$$
- **Přenos signálu:** v příčné větvi (buzen přes sériový odpor $R_v$) má v rezonanci při maximální impedanci **maximální napětí $U_2$** (pásmová propust); naopak v podélné větvi má při maximální impedanci **minimální přenos** (odlaďovač / pásmová zádrž).
- **Fázová charakteristika $\varphi(f)$:** pro $f < f_r$ převažuje indukčnost ($\varphi \to +90^\circ$), při $f = f_r$ je $\varphi = 0^\circ$, pro $f > f_r$ převažuje kapacita ($\varphi \to -90^\circ$).

---

## Šířka pásma a selektivita rezonančního obvodu *(doplnění)*

Ostrost rezonanční křivky určuje **šířka pásma $B$** (též $\Delta f$), definovaná jako rozdíl horního a dolního mezního kmitočtu $f_2$ a $f_1$, při nichž amplituda proudu (u sériového obvodu) resp. napětí (u paralelního obvodu) klesne na $\dfrac{1}{\sqrt{2}} \approx 0{,}707$ své maximální hodnoty (pokles o **$-3\,\text{dB}$**, tj. poloviční výkon):

$$B = f_2 - f_1 = \frac{f_r}{Q}$$

Čím **vyšší je činitel jakosti $Q$**, tím je rezonanční křivka **užší a strmější** (vyšší selektivita obvodu).

---

## Metody měření rezonančních křivek

### 1. Měření bod po bodu (generátor + V-metr + A-metr / měřič impedance)

Základní laboratorní zapojení z poznámek:

```text
         +-------+---( A )---+
         |       |           |
       ( G )   ( V )       [RLC]
         |       |           |
         +-------+-----------+
```

- `G` – laditelný sinusový generátor (příp. generátor s měřičem impedance nebo s čítačem kmitočtu),
- `V` – vysokofrekvenční voltmetr (s vysokou vstupní impedancí a malou vstupní kapacitou),
- `A` – vysokofrekvenční ampérmetr (nebo měření úbytku napětí na malém snímacím rezistoru $R_s$ pro určení proudu $I = U_{R_s} / R_s$).

**Postup:**
1. Postupně měníme kmitočet $f$ generátoru (při udržování konstantního vstupního napětí nebo proudu), nejhustěji v okolí rezonančního kmitočtu $f_r$.
2. Pro každý kmitočet odečteme $U$ a $I$ a vypočteme impedanci $Z(f) = \dfrac{U}{I}$ (příp. přenos $U_2 / U_1$).
3. Naměřené body vyneseme do grafu $Z = f(f)$ nebo $U_2 = f(f)$. Z křivky určíme $f_r$, $Z_{\min}$ (resp. $Z_{\max}$), mezní kmitočty $f_1, f_2$ a činitel jakosti $Q = \dfrac{f_r}{f_2 - f_1}$.

### 2. Rozmítací metoda – wobler a osciloskop *(doplnění)*

Pro rychlé zobrazení a slaďování rezonančních obvodů (např. mezifrekvenčních filtrů v přijímačích) se používá **rozmítací generátor (wobler / sweep generátor)**:

- Kmitočet generátoru se periodicky lineárně mění (rozmítá) v nastaveném intervalu $\langle f_{\min}; f_{\max} \rangle$ řízený pilovým napětím.
- Totéž pilové napětí řídí **vodorovné vychylování (osu X) osciloskopu**.
- Výstupní signál z měřeného obvodu prochází **amplitudovým detektorem** (obálkovým usměrňovačem) na **svislý vstup (osu Y) osciloskopu**.
- Na stínítku se přímo vykreslí celá rezonanční křivka v reálném čase. Pro přesné odečtení kmitočtu se do signálu přimíchávají přesné **kmitočtové značky** (*markers*).

### 3. Moderní metody *(doplnění)*

- **Spektrální analyzátor se sledovacím generátorem** (*tracking generator*) – zobrazuje přímo amplitudovou charakteristiku v $\text{dB}$.
- **Vektorový obvodový analyzátor (VNA)** – měří současně amplitudovou i fázovou charakteristiku ($S$-parametry, komplexní impedanci ve Smithově diagramu).

### Zdroje chyb při měření rezonančních křivek

- **Zatlumení obvodu** vnitřním odporem generátoru a konečným vstupním odporem voltmetru (snižuje měřenou jakost na tzv. *zatížený činitel jakosti* $Q_z < Q_0$, rozšiřuje křivku).
- **Vstupní kapacita sondy a přívodů** (posouvá naměřený rezonanční kmitočet $f_r$ směrem dolů).

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/08-sken-01.jpg)
