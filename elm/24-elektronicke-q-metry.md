# 24. Elektronické Q-metry

> **Téma:** Definice činitele jakosti $Q$, principy elektronických Q-metrů (napěťový, rozlaďovací, číslicový s tlumenými kmity), postup měření, chyby měření a měření kondenzátorů a parazitní kapacity cívky.

## Činitel jakosti $Q$

**Elektronické Q-metry** jsou přístroje určené k měření **činitele jakosti $Q$** cívek, kondenzátorů a rezonančních obvodů na vysokých kmitočtech (typicky desítky $\text{kHz}$ až stovky $\text{MHz}$). Všechny Q-metry **využívají principu rezonance** (sériové, paralelní nebo tlumených vlastních kmitů).

Obecná energetická definice činitele jakosti $Q$:

$$Q = 2\pi \cdot \frac{W_{\max}}{W_T}$$

kde $W_{\max}$ je maximální energie akumulovaná v rezonančním obvodu a $W_T$ je energie ztracená v obvodu během jedné periody.

Pro jednotlivé reálné součástky při úhlovém kmitočtu $\omega = 2\pi f$ platí:
- **Cívka** (sériové schéma $L_s, r_s$): $Q_L = \frac{\omega L_s}{r_s}$
- **Kondenzátor** (sériové schéma $C_s, r_s$): $Q_C = \frac{1}{\omega C_s r_s} = \frac{1}{\tan\delta}$

---

## 1. Napěťový Q-metr (sériová rezonance)

Klasický laboratorní Q-metr pracuje s **napěťovou (sériovou) rezonancí** v obvodu RLC.

```text
           R_1
   +---+   ___
   | O |--[___]--+----------+------[ r_s ]---( L_s )---+----------+
   +---+         |          |                          |          |
     |          [R_2]   [V_1 stř]                     === C    [V_2 stř]
     |           |      (měří U_1)                 (ladicí)   (měří U_2)
     +-----------+----------+--------------------------+----------+
                                                       |
                                                      GND
```

### Princip činnosti

- Laditelný vf oscilátor `O` napájí přes odporový dělič $R_1, R_2$ měřicí sériový obvod.
- Rezistor $R_2$ (tzv. injekční / vazební odpor) má **velmi malou hodnotu** ($R_2 \approx 0{,}02\text{--}0{,}04\,\Omega$), aby neovlivňoval sériový ztrátový odpor $r_s$ měřené cívky a choval se jako tvrdý napěťový zdroj $U_1$.
- Voltmetr $V_{1\,\text{stř}}$ měří (nebo nastavuje na přesnou referenční hodnotu, např. $20\,\text{mV}$) budicí napětí $U_1$ na odporu $R_2$.
- Měřená cívka (indukčnost $L_s$, ztrátový odpor $r_s$) je zapojena do série s přesným, prakticky bezztrátovým kalibrovaným ladicím kondenzátorem $C$.
- Vysokoohmový elektronický vf voltmetr $V_{2\,\text{stř}}$ měří napětí $U_2$ na kondenzátoru $C$.

Při naladění kondenzátorem $C$ do **sériové rezonance** ($\omega L_s = \frac{1}{\omega C}$, impedance obvodu je minimální a rovná $r_s$) dosáhne proud maxima $I_r = \frac{U_1}{r_s}$ a napětí na kondenzátoru je $Q$-krát větší než vstupní napětí $U_1$:

$$U_2 = I_r \cdot X_C = \frac{U_1}{r_s} \cdot \frac{1}{\omega C} = \frac{U_1}{r_s} \cdot \omega L_s = Q \cdot U_1$$

Odtud přímo vyplývá činitel jakosti:

$$Q = \frac{U_2}{U_1}$$

Pokud udržujeme $U_1 = \text{konst.}$, může být stupnice voltmetru $V_{2\,\text{stř}}$ **cejchována přímo v hodnotách $Q$**. Z rezonanční kapacity $C$ a frekvence $f$ zároveň snadno určíme indukčnost cívky: $L_s = \frac{1}{(2\pi f)^2 C}$.

---

## 2. Rozlaďovací Q-metr (měření z šířky rezonanční křivky)

Tato metoda nevyžaduje přesný nízkoohmový vazební odpor $R_2$ ani přesnou kalibraci poměru dvou voltmetrů – využívá **tvar rezonanční křivky obvodu RLC** (paralelního nebo sériového).

```text
   +---+   +----+        +--------+--------+--------+
   | O |---| VO |---//---| [ r_x ]|       === C_n   |---[ vf V-m ]
   +---+   +----+        | ( L_x )|    (kalibrov.)  |
                         +--------+--------+--------+
```

*(Vazební člen `VO` zajišťuje velmi slabou vazbu mezi oscilátorem `O` a rezonančním obvodem $L_x, C_n$, aby oscilátor obvod netlumil.)*

### Rezonanční křivka a vztah pro $Q$

Závislost napětí $U$ na paralelním rezonančním obvodu na frekvenci $f$ má zvonovitý tvar s maximem $U_{Cr}$ při rezonanční frekvenci $f_r$. Při poklesu napětí na hodnotu $\frac{U_{Cr}}{\sqrt{2}} \approx 0{,}707\,U_{Cr}$ (tj. pokles výkonu na polovinu, o $-3\,\text{dB}$) odečteme dolní a horní mezní frekvenci $f_1$ a $f_2$:

```text
    U ^
 U_Cr + - - - - - - - - - .*.
      |                  / | \
U_Cr  |                 /  |  \
----  + - - - - - - - -*- -|- -*-       (úroveň -3 dB ≈ 0,707·U_Cr)
 √2   |               /|   |   |\
      |             /  |   |   |  \
      |           /    |   |   |    \
    0 +----------+-----+---+---+-----+----> f
                      f_1 f_r f_2
```

Činitel jakosti je dán poměrem rezonanční frekvence a šířky pásma $\Delta f = f_2 - f_1$:

$$Q = \frac{f_r}{f_2 - f_1} = \frac{f_r}{\Delta f}$$

### Postup měření rozlaďováním frekvence

1. **Obvod se naladí do rezonance** (dosáhneme maximální výchylky na `vf V-m` při frekvenci $f_r$).
2. **Vazebním odporem (citlivostí) nastavíme výchylku na maximum** – rezonanční napětí $U_{Cr}$ se normuje na $1$ (např. na konec stupnice $100\,\%$).
3. **Rozladíme frekvenci oscilátoru** nahoru na $f_2$ a poté dolů na $f_1$, až dosáhneme požadovaného poklesu napětí na $\frac{U_{Cr}}{\sqrt{2}} \approx 0{,}707\,U_{Cr}$.
4. **Výpočet činitele jakosti:** $Q = \frac{f_r}{f_2 - f_1}$.

### Varianta: Rozlaďování kapacitou (při $f = \text{konst.}$)

Často je přesnější (a technicky snadnější) ponechat frekvenci generátoru pevnou a rozlaďovat **kalibrovaným kondenzátorem $C_n$** z rezonanční hodnoty $C_r$ na hodnoty $C_1$ a $C_2$, při kterých napětí klesne na $U_{Cr}/\sqrt{2}$:

$$Q = \frac{2 C_r}{C_2 - C_1}$$

---

## 3. Číslicový Q-metr (s tlumenými kmity)

Moderní digitální metoda měření $Q$ pracuje v časové oblasti s **vlastními tlumenými kmity** paralelního rezonančního obvodu.

### Princip

Po připojení bezztrátového kondenzátoru $C$, nabitého na napětí $U$, paralelně k měřené cívce $L$ s činitelem jakosti $Q$ vzniknou v obvodu **tlumené harmonické kmity** o vlastním kmitočtu $f$:

$$u(t) = U \cdot e^{-\frac{\pi f t}{Q}} \cdot \cos(2\pi f t)$$

Amplituda kmitů exponenciálně klesá. Po uplynutí času $t$, během kterého proběhne právě **$N = f \cdot t = Q$ celých kmitů**, klesne obálka napětí přesně na hodnotu:

$$u_{\text{obálka}} = U \cdot e^{-\frac{\pi Q}{Q}} = U \cdot e^{-\pi} \approx 0{,}0432 \cdot U$$

**Počet kmitů**, které proběhnou, než amplituda klesne z počáteční hodnoty $U$ na hodnotu $U \cdot e^{-\pi}$ (tj. asi na $4{,}32\,\%$), je tedy **přímo roven činiteli jakosti $Q$**!

### Blokové schéma

```mermaid
flowchart LR
    IG["Impulzní generátor IG"] -->|"přes diodu (nabití C)"| LC["Paralelní obvod L_x, C (tlumené kmity)"]
    LC --> Z["Vysokoohmový zesilovač Z"]
    Z --> TO["Tvarovací obvod TO (komparátor s prahem U·e^(-π))"]
    TO -->|"N impulzů"| C["Čítač Č (zobrazí přímo Q)"]
```

- **Impulzní generátor `IG`** přes oddělovací diodu krátkým impulzem nabije kondenzátor $C$ na definované napětí $U$; po skončení impulzu se dioda zavře a obvod volně dokmitává.
- **Zesilovač `Z`** má vysoký vstupní odpor (aby obvod netlumil) a zesiluje tlumené kmity.
- **Tvarovací obvod `TO`** (komparátor s rozhodovací úrovní nastavenou na $U \cdot e^{-\pi}$) převádí každý kmit, jehož amplituda je ještě nad prahem, na obdélníkový impulz.
- **Čítač `Č`** spočítá tyto impulzy – výsledek přímo udává hledanou hodnotu $Q$.

---

## Doplnění učiva: Další měření na Q-metru a chyby měření

### Měření kondenzátorů a odporů na napěťovém Q-metru (rozdílová metoda)

Na Q-metr lze připojit i neznámý kondenzátor $C_x$ (nebo vysoký vf odpor $R_x$) **paralelně k ladicímu kondenzátoru $C$** za použití pomocné cívky $L$:

1. Nejprve naladíme samotnou pomocnou cívku do rezonance při $C_1$ a odečteme jakost $Q_1$.
2. Připojíme neznámý $C_x$ paralelně k $C$, znovu naladíme do rezonance na $C_2$ a odečteme jakost $Q_2$.
3. Výpočet kapacity a ztrátového činitele:
   $$C_x = C_1 - C_2, \qquad \tan\delta_x = \frac{C_1}{C_1 - C_2} \cdot \left(\frac{1}{Q_2} - \frac{1}{Q_1}\right)$$

### Měření vlastní (parazitní) kapacity cívky $C_0$

Každá reálná cívka má mezi závity vlastní rozloženou kapacitu $C_0$. Určíme ji měřením rezonanční kapacity na dvou kmitočtech v poměru $1:2$ ($f_1$ a $f_2 = 2f_1$):
- Při $f_1$: rezonanční kapacita $C_1$ (celková $C_1 + C_0$).
- Při $f_2 = 2f_1$: rezonanční kapacita $C_2$ (celková $C_2 + C_0 = \frac{C_1 + C_0}{4}$).
- Odtud:
  $$C_0 = \frac{C_1 - 4 C_2}{3}$$

### Hlavní zdroje chyb Q-metru

1. **Vliv parazitní kapacity cívky $C_0$:** Q-metr měří tzv. **zdánlivou jakost $Q'$**, která je nižší než skutečná jakost cívky $Q$:
   $$Q = Q' \cdot \left(1 + \frac{C_0}{C}\right)$$
2. **Nenulový injekční odpor $R_2$:** Sčítá se se ztrátovým odporem cívky $r_s$, čímž snižuje naměřené $Q$ (významné u cívek s malým $r_s$).
3. **Konečná vstupní impedance voltmetru $V_2$ a ztráty kondenzátoru $C$:** Přidávají paralelní tlumení (zejména při velmi vysokých kmitočtech a velkých $Q$).
4. **Sériová parazitní indukčnost přívodů** (zejména při $f > 30\,\text{MHz}$).

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/24-sken-01.jpg)
