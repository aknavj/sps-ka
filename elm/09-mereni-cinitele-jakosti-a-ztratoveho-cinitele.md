# 9. Měření činitele jakosti a ztrátového činitele

> **Téma:** Definice činitele jakosti $Q$ a ztrátového činitele $\tan\delta$, princip Q-metru, měření $Q$ metodou šířky pásma (rozladění kmitočtem i kapacitou), měření kapacity a ztrátového činitele kondenzátoru na Q-metru a můstkové metody.

---

## Definice činitele jakosti $Q$ a ztrátového činitele $\tan\delta$

Každá reálná reaktanční součástka (cívka, kondenzátor) i celý rezonanční obvod má určité ztráty (odpor vinutí, ztráty v jádře a v dielektriku). Kvalitu těchto prvků vyjadřujeme bezrozměrnými parametry $Q$ a $\tan\delta$.

### Činitel jakosti $Q$

- Vyjadřuje **měřítko ztrát** prvku nebo rezonančního obvodu (čím větší $Q$, tím menší ztráty):
  - **energetická / výkonová definice:** poměr jalového výkonu $Q_j$ a ztrátového (činného) výkonu $P_z$ (ekvivalentně $2\pi$-násobek poměru maximální nahromaděné energie $W_{\max}$ k energii ztracené za jednu periodu $W_z$):
    $$Q = \frac{Q_j}{P_z} = 2\pi \frac{W_{\max}}{W_z}$$
  - **v sériovém rezonančním obvodu:** poměr mezi napětím na kondenzátoru $U_C$ (nebo cívce $U_L$) a budicím napětím zdroje $U_0$ v rezonanci (tzv. **rezonanční převýšení napětí**):
    $$Q = \frac{U_C}{U_0} = \frac{U_L}{U_0} = \frac{\omega_r L}{R_s} = \frac{1}{\omega_r C R_s}$$
  - **pomocí rezonanční křivky (šířky pásma):**
    $$Q = \frac{f_r}{f_2 - f_1}$$

### Ztrátový činitel $\tan\delta$

- Používá se hlavně pro hodnocení kvality **kondenzátorů a dielektrik** (čím menší $\tan\delta$, tím kvalitnější kondenzátor).
- **Ztrátový úhel $\delta$** je doplněk fázového posunu $|\varphi|$ do $90^\circ$ ($\delta = 90^\circ - |\varphi|$).
- **Ztrátový činitel** je převrácenou hodnotou činitele jakosti:

$$\tan\delta = \frac{1}{Q} = \frac{P_z}{Q_j}$$

| Prvek | Sériové náhradní schéma ($R_s$) | Paralelní náhradní schéma ($R_p$) |
| :--- | :---: | :---: |
| **Cívka ($L$)** | $Q_L = \dfrac{\omega L_s}{R_s}$, $\tan\delta_L = \dfrac{R_s}{\omega L_s}$ | $Q_L = \dfrac{R_p}{\omega L_p}$, $\tan\delta_L = \dfrac{\omega L_p}{R_p}$ |
| **Kondenzátor ($C$)** | $\tan\delta_C = \omega C_s R_s$, $Q_C = \dfrac{1}{\omega C_s R_s}$ | $\tan\delta_C = \dfrac{1}{\omega C_p R_p}$, $Q_C = \omega C_p R_p$ |

---

## 1. Princip Q-metru

**Q-metr** (např. laboratorní přístroje Tesla BM 311, BM 560) je vysokofrekvenční rezonanční měřicí přístroj sloužící k měření:
- **činitele jakosti $Q$** cívek a rezonančních obvodů,
- **indukčnosti $L$** a vlastní parazitní kapacity cívek,
- **kapacity $C$** a **ztrátového činitele $\tan\delta$** kondenzátorů.

### Blokové schéma a princip činnosti

```text
  +------+     +------+       L_x
  |  LO  |---->|  VO  |--+---^^^^---+-------+
  +------+     +------+  |  (R_x)   |       |
  (laditelný   (vazební  |        ==/==  +--------+
   oscilátor)   obvod    |         C_N   | vf V-m |  (stupnice cejchovaná
                R_i≈0,02Ω)          |    | (Q)    |   přímo v Q = U_C/U_0)
                         +----------+----+--------+
```

*(Na schématu na skenu je také varianta se slabou kapacitní vazbou přes malý vazební kondenzátor $C_v$ – princip je obdobný, měřicí obvod nesmí být zatlumen zdrojem.)*

1. **Laditelný vf oscilátor (`LO`)** dodává přes **vazební obvod (`VO`)** do sériového rezonančního obvodu přesně definované malé napětí $U_0$ (typicky na velmi malém injekčním rezistoru $R_i \approx 0{,}02\,\Omega$ při udržování konstantního budicího proudu $I_0$, takže $R_i \ll R_x$ nezatlumením neovlivní měřený obvod).
2. Měřená cívka $L_x$ tvoří s přesným nízkoztrátovým ladicím kondenzátorem $C_N$ sériový rezonanční obvod.
3. **Vysokofrekvenční elektronický voltmetr (`vf V-m`)** s velmi velkým vstupním odporem a minimální vstupní kapacitou měří napětí $U_C$ na kondenzátoru $C_N$.
4. Po naladění do rezonance (maximum výchylky) je $U_C = Q \cdot U_0$. Protože $U_0$ je udržováno konstantní, může být stupnice vf voltmetru **cejchována přímo v hodnotách činitele jakosti $Q$**!

---

## 2. Měření činitele jakosti $Q$ metodou šířky pásma

Pokud nemáme přímý Q-metr (nebo chceme určit $Q$ rezonančního obvodu pomocí generátoru a vf voltmetru), určíme $Q$ z tvaru rezonanční křivky:

```text
    U
    ^
U_Cr|             .---.
    |           /   |   \
U_Cr|----------*----+----*-------  (úroveň U_Cr / √2 ≈ 0,707 · U_Cr)
 /√2|         /|    |    |\
    |       /  |    |    |  \
    +------+---+----+----+---+-----> f [Hz]
    0         f_1  f_r  f_2
```

### Postup měření (metoda rozladění kmitočtem)

1. **Naladíme obvod do rezonance** (pomocí ladicího kondenzátoru $C_N$ nebo kmitočtem generátoru) a odečteme rezonanční kmitočet $f_r$ a maximální napětí $U_{Cr}$.
2. **Nalezneme mezní kmitočty $f_1$ a $f_2$** (pod a nad $f_r$), při nichž napětí na kondenzátoru klesne na požadovanou úroveň:
   $$U = \frac{U_{Cr}}{\sqrt{2}} \approx 0{,}707 \cdot U_{Cr}$$
3. **Dosadíme a vypočteme $Q$:**
   $$Q = \frac{f_r}{f_2 - f_1}$$

### Varianta rozladěním kapacitou *(doplnění)*

Při **konstantním kmitočtu $f_r$** lze obvod rozladit změnou kalibrovaného kondenzátoru $C_N$ na hodnoty $C_1$ a $C_2$, při nichž napětí klesne na $U_{Cr}/\sqrt{2}$ (oproti rezonanční hodnotě $C_r$):

$$Q = \frac{2 \cdot C_r}{C_2 - C_1}$$

---

## 3. Měření ztrátového činitele $\tan\delta$ (a kapacity $C_x$) na Q-metru

Měřený kondenzátor $C_x$ se připojuje **paralelně** k normálovému ladicímu kondenzátoru $C_N$ v pomocném rezonančním obvodu s kvalitní pomocnou cívkou ($L_0, R_0$, na skenu označeno $L_x, R_x$):

```text
  +-----+       R_0    L_0
  | VFG |---+---[ ]---^^^^---+--------+------+
  +-----+   |                |        |      |
           (V_1)           ==o==    ==/==  (V_2)
            |              C_x       C_N     |
            +----------------+--------+------+
                         (připojovaný)
```

- `VFG` – vysokofrekvenční generátor (stálý kmitočet $f$),
- `V_1` – kontrola konstantního budicího napětí $U_1$,
- `V_2` – vf voltmetr cejchovaný v hodnotách $Q$.

### Postup měření (paralelní substituční metoda)

1. **Měření bez připojeného $C_x$:** naladíme pomocný obvod kondenzátorem $C_N$ do rezonance a odečteme hodnoty **$C_{N1}$** a **$Q_1$**.
2. **Měření s připojeným $C_x$:** připojíme paralelně $C_x$, zmenšením $C_N$ obvod opět naladíme do rezonance (kmitočet zůstává stejný!) a odečteme hodnoty **$C_{N2}$** a **$Q_2$**.

### Výpočet $C_x$ a $\tan\delta$

Neznámá kapacita je rovna úbytku kapacity ladicího kondenzátoru:

$$C_x = C_{N1} - C_{N2}$$

Protože celková kapacita obvodu v rezonanci je v obou případech $C_{N1}$, změní se ztrátová vodivost obvodu z $G_1 = \dfrac{\omega C_{N1}}{Q_1}$ na $G_2 = G_1 + G_x = \dfrac{\omega C_{N1}}{Q_2}$. Ztrátový činitel $\tan\delta = \dfrac{G_x}{\omega C_x}$ pak je:

$$\tan\delta = \frac{Q_1 - Q_2}{Q_1 \cdot Q_2} \cdot \frac{C_{N1}}{C_{N1} - C_{N2}}$$

*(Pozn.: V rukopisu dole na skenu je mezi oběma zlomky drobný přepis znaménka `=` místo násobení `·`; správný vztah je součin obou zlomků, jak plyne z odvození výše.)*

---

## 4. Další metody a korekce *(doplnění)*

### Můstkové metody měření $\tan\delta$ a $Q$

- **Scheringův můstek** (pro kondenzátory a izolanty, viz otázka č. 5):
  $$\tan\delta = \omega \cdot R_4 \cdot C_4$$
- **Maxwellův-Wienův můstek** (pro cívky se středním $Q$, viz otázka č. 6):
  $$Q = \omega \cdot R_4 \cdot C_4$$
- **Hayův můstek** (pro cívky s velkým $Q > 10$):
  $$Q = \frac{1}{\omega \cdot R_4 \cdot C_4}$$

### Vliv vlastní kapacity cívky $C_0$ na měření $Q$

U vysokofrekvenčních cívek způsobuje vlastní parazitní kapacita vinutí $C_0$, že Q-metr naměří nižší (zdánlivý) činitel jakosti $Q_{\text{měř}}$. Skutečný činitel jakosti cívky po korekci je:

$$Q_{\text{skut}} = Q_{\text{měř}} \cdot \left(1 + \frac{C_0}{C_N}\right)$$

### Digitální LCR metry

Moderní digitální LCR metry určují současně reálnou a imaginární složku impedance ($Z = R + jX$) a přímo zobrazují $Q = \dfrac{|X|}{R}$ nebo $\tan\delta = D = \dfrac{R}{|X|}$ (ztrátový činitel se na zahraničních přístrojích značí písmenem **$D$** – *Dissipation Factor*).

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/09-sken-01.jpg)
