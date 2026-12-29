# 6. Měření indukčností

> **Téma:** V/A metoda pro měření indukčnosti, můstkové metody (Owenův, Maxwellův-Wienův, Hayův můstek a můstek pro vzájemnou indukčnost), rezonanční metody (základní a substituční) a specifika měření cívek s feromagnetickým jádrem.

---

## Náhradní schéma reálné cívky

Reálná cívka má kromě indukčnosti $L_x$ vždy také **činný odpor vinutí $R_x$** (u cívek s jádrem i ztráty hysterezí a vířivými proudy v jádře) a při vysokých kmitočtech též **vlastní parazitní kapacitu vinutí $C_0$**. Při nízkých a středních kmitočtech se modeluje sériovým náhradním zapojením $R_x + j\omega L_x$ s činitelem jakosti $Q = \dfrac{\omega L_x}{R_x}$.

---

## 1. Metoda voltmetrem a ampérmetrem (V/A metoda)

Jednoduchá metoda pro provozní měření větších indukčností (např. při síťovém kmitočtu $50\,\text{Hz}$ nebo z tónového generátoru):

- dosahovaná **přesnost asi $5\,\%$** (s přístroji třídy přesnosti $0{,}5$),
- vhodná **pouze pro cívky bez feromagnetického jádra** (vzduchové cívky – u cívek s jádrem je indukčnost nelineární funkcí proudu a proud není harmonický).

### Zapojení pro velké a malé indukčnosti

Stejně jako u měření odporu volíme polohu voltmetru a ampérmetru podle porovnání induktivní reaktance $X_L = \omega L_x$ s vnitřními odpory přístrojů $R_A$ a $R_V$:

```text
  Velké indukčnosti (V před A):            Malé indukčnosti (V za A):
  +-------+-------+---( A )---+            +-------+---( A )---+-------+
  |       |       |           |            |       |           |       |
( ~ )   (Hz)    ( V )        L_x         ( ~ )   (Hz)        ( V )    L_x
  |       |       |           |            |       |           |       |
  +-------+--[===]+-----------+            +-------+--[===]----+-------+
           reg. odpor                               reg. odpor
```

**Hraniční (mezní) indukčnost $L_m$** (kde $\omega L_m = \sqrt{R_A \cdot R_V}$):

$$L_m \approx \frac{1}{\omega} \cdot \sqrt{R_A \cdot R_V}$$

- Pro $L_x > L_m$ (velké indukčnosti): voltmetr před ampérmetrem.
- Pro $L_x < L_m$ (malé indukčnosti): voltmetr přímo na cívce (za ampérmetrem).

### Výpočet indukčnosti se započtením odporu vinutí

Z naměřených hodnot $U$, $I$ a kmitočtu $f$ ($\omega = 2\pi f$) určíme nejprve impedanci cívky $Z = \dfrac{U}{I}$. Pokud není činný odpor vinutí $R_x$ zanedbatelný oproti $X_L$, změříme $R_x$ stejnosměrně (ohmmetrem nebo ss V/A metodou) a vypočteme:

$$X_L = \sqrt{Z^2 - R_x^2} \qquad \Longrightarrow \qquad L_x = \frac{\sqrt{Z^2 - R_x^2}}{2\pi f}$$

Pro kvalitní cívky ($R_x \ll X_L$) platí zjednodušeně $L_x \approx \dfrac{U}{2\pi f I}$.

---

## 2. Můstkové metody

Střídavé můstky pro měření indukčnosti porovnávají neznámou cívku ($L_x, R_x$) nejčastěji s **normálovým kondenzátorem** (přesné kondenzátory jsou menší, levnější, kvalitnější a méně náchylné na rušení magnetickými poli než normálové cívky).

### a) Owenův můstek

Vhodný pro měření indukčností v širokém rozsahu, včetně cívek s feromagnetickým jádrem a s možností připojení stejnosměrné předmagnetizace.

```text
                       o
                      / \
         L_x, R_x + R_1   C_2 + R_2 (↑)
                    /     \
                  (A)-(NI)-(B)
                    \     /
                   R_3    C_4
                      \ /
                       o
                       |
                    (  ~  )
```

- Větev 1: měřená cívka ($L_x, R_x$) v sérii s nastavitelným rezistorem $R_1$,
- Větev 2: kondenzátor $C_2$ v sérii s nastavitelným rezistorem $R_2$,
- Větev 3: pevný rezistor $R_3$,
- Větev 4: normálový kondenzátor $C_4$.

**Podmínka rovnováhy:**
$$\left(R_x + R_1 + j\omega L_x\right) \cdot \frac{1}{j\omega C_4} = R_3 \cdot \left(R_2 + \frac{1}{j\omega C_2}\right)$$

Porovnáním reálných a imaginárních částí dostaneme (nezávisle na kmitočtu!):

$$L_x = C_4 \cdot R_2 \cdot R_3, \qquad R_x = R_3 \cdot \frac{C_4}{C_2} - R_1$$

*(Pozn.: V rukopisu na straně 1 je u Owenova můstku drobný přepis $R_4$ místo $C_4$ ve vzorci pro $L_x$; rozměrově i z odvození musí být $L_x = C_4 \cdot R_2 \cdot R_3$, protože $\text{F}\cdot\Omega^2 = \text{H}$.)*

### b) Maxwellův-Wienův můstek

Nejpoužívanější můstek pro cívky se **středním činitelem jakosti** ($1 < Q < 10$).

```text
                       o
                      / \
             L_x, R_x     R_2 (↑)
                    /     \
                  (A)-(NI)-(B)
                    \     /
              R_3 (↑)     R_4 (↑) || C_4 (↑)
                      \ /
                       o
                       |
                    (  ~  )
```

- Větev 1: měřená cívka ($L_x, R_x$),
- Větev 2 a 3: bezindukční rezistory $R_2, R_3$,
- Větev 4: paralelní kombinace nastavitelného rezistoru $R_4$ a normálového kondenzátoru $C_4$.

**Podmínka rovnováhy:**
$$\left(R_x + j\omega L_x\right) \cdot \frac{1}{\dfrac{1}{R_4} + j\omega C_4} = R_2 \cdot R_3$$

Z toho po rozdělení na reálnou a imaginární část (nezávisle na kmitočtu!):

$$L_x = C_4 \cdot R_2 \cdot R_3, \qquad R_x = \frac{R_2 \cdot R_3}{R_4}$$

Činitel jakosti cívky je přímo:

$$Q = \frac{\omega L_x}{R_x} = \omega \cdot C_4 \cdot R_4$$

*Omezení:* pro cívky s velkým $Q > 10$ vychází příliš velký odpor $R_4$ – tehdy se používá **Hayův můstek**.

### c) Hayův můstek *(doplnění pro cívky s vysokým $Q > 10$)*

Je obdobou Maxwellova-Wienova můstku, ale rezistor $R_4$ a kondenzátor $C_4$ ve 4. větvi jsou zapojeny **sériově** (nikoli paralelně). Podmínka rovnováhy pak závisí na kmitočtu:

$$L_x = \frac{C_4 \cdot R_2 \cdot R_3}{1 + (\omega C_4 R_4)^2} = \frac{C_4 \cdot R_2 \cdot R_3}{1 + \dfrac{1}{Q^2}}, \qquad R_x = \frac{\omega^2 C_4^2 R_2 R_3 R_4}{1 + (\omega C_4 R_4)^2}, \qquad Q = \frac{1}{\omega C_4 R_4}$$

Pro $Q > 10$ je $\frac{1}{Q^2} < 0{,}01$, takže výraz pro $L_x$ přechází na $L_x \approx C_4 R_2 R_3$.

### d) Maxwellův můstek pro měření vzájemné indukčnosti $M_x$

Slouží k měření vzájemné indukčnosti $M_x$ dvou magneticky vázaných cívek (např. transformátoru). Jedna cívka (s indukčností $L_1$) je zapojena v **napájecím přívodu** před můstkem (protéká jí celkový proud $I = I_1 + I_2$), druhá cívka ($L_2, R_1$) tvoří 1. větev můstku s opačným smyslem magnetické vazby; zbývající větve jsou odporové ($R_2, R_3, R_4$).

- Z podmínek rovnováhy nulového indikátoru ($I_1 R_2 = I_2 R_4$ a $I_1(R_1 + j\omega L_2) - j\omega M_x (I_1 + I_2) = I_2 R_3$) vyplývá:

$$M_x = L_2 \cdot \frac{R_4}{R_2 + R_4}, \qquad R_1 = \frac{R_2 \cdot R_3}{R_4}$$

*(Pozn.: V rukopisu jsou indexy cívek označeny $L_1$ ve vzorci a $L_2, R_1$ v nákresu – důležité je, že ve vzorci pro $M_x$ figuruje známá vlastní indukčnost cívky zařazené v 1. větvi můstku, přičemž musí platit $M_x < L_2$.)*

---

## 3. Rezonanční metody

Používají se pro měření **malých vysokofrekvenčních indukčností** ($\text{nH}$ až $\text{mH}$) na jejich skutečném pracovním kmitočtu.

### a) Základní rezonanční metoda

```text
  +------+     +---+      L_x
  |  LO  |---o-|   |-o--^^^^--+------+
  +------+   | +---+ |        |      |
             |      [R]     ==/==  +----+
             |       |       C_N   | IR |
             +-------+--------+----+----+
```

- `LO` – laditelný oscilátor, $L_x$ – měřená cívka, $C_N$ – kalibrovaný ladicí kondenzátor, `IR` – indikátor rezonance.
- Po naladění do rezonance ($\omega_r = 2\pi f_r$) vypočteme $L_x$ z Thomsonova vztahu:

$$L_x = \frac{1}{\omega_r^2 \cdot C_N} = \frac{1}{4\pi^2 f_r^2 C_N}$$

### b) Substituční rezonanční metoda

Oscilátor `O` pracuje na **pevném známém kmitočtu** $\omega = 2\pi f$ a je indukčně vázán na pomocnou cívku $L_h$ (v sérii s měřenou cívkou $L_x$, kterou lze přemostit/zkratovat) a kalibrovaný kondenzátor $C_N$ s indikátorem rezonance `IR`:

```text
  +------+        L_h
  |  O   |--o  ||  o--------+-----+----+
  +------+  }  ||  {        |     |    |
            o  ||  o--^^^^--+   ==/== +----+
                       L_x       C_N  | IR |
                   (sériově)      |    |
                   +--------------+----+
```

**Postup měření:**
1. **Bez $L_x$** (svorky pro $L_x$ jsou zkratovány) naladíme kondenzátorem $C_N$ rezonanci → odečteme $C_{N1}$ ($\omega^2 L_h C_{N1} = 1$).
2. **Připojíme $L_x$ do série** k $L_h$ a opět naladíme rezonanci zmenšením $C_N$ → odečteme $C_{N2}$ ($\omega^2 (L_h + L_x) C_{N2} = 1$).

Odečtením obou rovnic získáme neznámou indukčnost (nezávisí na hodnotě pomocné indukčnosti $L_h$):

$$L_x = \frac{1}{\omega^2} \left(\frac{1}{C_{N2}} - \frac{1}{C_{N1}}\right) = \frac{C_{N1} - C_{N2}}{\omega^2 \cdot C_{N1} \cdot C_{N2}}$$

---

## 4. Specifika měření cívek s feromagnetickým jádrem a moderní metody *(doplnění)*

- **Nelinearita feromagnetického jádra:** permeabilita $\mu_r$ závisí na velikosti magnetického pole $H$ (tedy na střídavém proudu i na **stejnosměrné předmagnetizaci** $I_{\text{ss}}$). Indukčnost tlumivek a transformátorů se proto musí měřit za definovaného střídavého i stejnosměrného proudu.
- **Vlastní kapacita cívky $C_0$:** u vf cívek s mnoha závity se $C_0$ projevuje poklesem zdánlivé indukčnosti (či dokonce vlastní rezonancí). Určuje se měřením rezonance na dvou různých kmitočtech (např. $f_1$ a $f_2 = 2 f_1$).
- **Digitální LCR metry a Q-metry:** umožňují rychlé přímé měření $L_x$, sériového/paralelního odporu $R_s/R_p$ i činitele jakosti $Q$ na volitelném testovacím kmitočtu.

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/06-sken-01.jpg)

![Původní poznámky – strana 2](obrazky/06-sken-02.jpg)
