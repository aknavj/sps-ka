# 5. Měření kapacit

> **Téma:** Můstkové metody měření kapacity a ztrátového odporu (de Sautyho můstek, Scheringův můstek a jeho úprava pro elektrolytické kondenzátory), metoda voltmetrem a ampérmetrem (V/A), rezonanční metody (základní a substituční) a moderní přístroje.

---

## Náhradní schéma reálného kondenzátoru

Reálný kondenzátor kromě kapacity $C_x$ vykazuje i ztráty v dielektriku a vývodech. Při pevném kmitočtu se modeluje:

- **sériovým náhradním schématem** ($C_x$ v sérii se ztrátovým odporem $R_x$ – ESR):
  $$Z_x = R_x + \frac{1}{j\omega C_x}, \qquad \tan\delta = \omega C_x R_x$$
- **paralelním náhradním schématem** ($C_p$ paralelně se svodovým odporem $R_p$):
  $$\tan\delta = \frac{1}{\omega C_p R_p}$$

Při měření kapacity je tedy často nutné současně určit i **ztrátový odpor $R_x$** nebo **ztrátový činitel $\tan\delta$**.

---

## 1. Můstkové metody

Střídavé můstky vycházejí z obecné podmínky rovnováhy $Z_1 \cdot Z_4 = Z_2 \cdot Z_3$. Protože jde o komplexní veličiny, musí se vyvážit **amplitudová i fázová podmínka** (reálná i imaginární část), k čemuž jsou zapotřebí **dva nastavitelné prvky**. Jako nulový indikátor `NI` slouží sluchátka, elektronický milivoltmetr nebo osciloskop.

### a) de Sautyho můstek

Nejjednodušší můstek pro měření kapacit **bezztrátových (velmi kvalitních) kondenzátorů**.

```text
                       o
                      / \
             C_x, R_x     C_N (laditelný / normál)
                    /     \
                  (A)-(NI)-(B)
                    \     /
                   R_3   R_4
                      \ /
                       o
                       |
                    (  ~  )
```

- Podmínka rovnováhy (pro ideální kondenzátory):
  $$\frac{1}{j\omega C_x} \cdot R_4 = \frac{1}{j\omega C_N} \cdot R_3 \qquad \Longrightarrow \qquad C_x = C_N \cdot \frac{R_4}{R_3}$$
- **Omezení:** má-li měřený kondenzátor nenulové ztráty ($R_x > 0$), nelze můstek vyvážit přesně na nulu – vyvažuje se pouze na **minimální výchylku** nulového indikátoru a ztrátový odpor **$R_x$ nelze určit**.
- *(Pozn.: Přidáním nastavitelného rezistoru $R_2$ do série s $C_N$ vzniká **Wienův (upravený de Sautyho) můstek**, který již vyváží i ztráty: $R_x = R_2 \frac{R_3}{R_4}$.)*

### b) Scheringův můstek

Nejpoužívanější přesný můstek pro měření **kapacity, ztrátového činitele $\tan\delta$ a permitivity izolantů** (často i při vysokém zkušebním napětí, kde $C_N$ je vysokonapěťový vzduchový nebo tlakový plynový normálový kondenzátor).

```text
                       o
                      / \
             C_x, R_x     C_N (bezztrátový normál)
                    /     \
                  (A)-(NI)-(B)
                    \     /
              R_3 (↑)     R_4 || C_4 (↑)
                      \ /
                       o
                       |
                    (  ~  )
```

- Větev 1: měřený kondenzátor ($C_x, R_x$ v sérii),
- Větev 2: normálový bezztrátový kondenzátor $C_N$,
- Větev 3: nastavitelný rezistor $R_3$,
- Větev 4: paralelní kombinace rezistoru $R_4$ a nastavitelného kondenzátoru $C_4$.

**Odvození podmínky rovnováhy:**
$$\left(R_x + \frac{1}{j\omega C_x}\right) \cdot \frac{R_4}{1 + j\omega C_4 R_4} = \frac{1}{j\omega C_N} \cdot R_3$$

Porovnáním reálných a imaginárních částí získáme nezávislé vztahy (vyvažování konverguje velmi dobře):

$$C_x = C_N \cdot \frac{R_4}{R_3}, \qquad R_x = R_3 \cdot \frac{C_4}{C_N}$$

**Ztrátový činitel** měřeného kondenzátoru (resp. izolantu):

$$\tan\delta = \omega C_x R_x = \omega \cdot \left(C_N \frac{R_4}{R_3}\right) \cdot \left(R_3 \frac{C_4}{C_N}\right) = \omega \cdot R_4 \cdot C_4$$

Výhodou Scheringova můstku je, že výsledky pro $C_x$ i $R_x$ **nezávisí na kmitočtu**, a při VN měření jsou všechny ovládací prvky ($R_3, R_4, C_4$) na uzemněné straně nízkého napětí (bezpečnost obsluhy).

### c) Scheringův můstek pro měření elektrolytických kondenzátorů

Elektrolytické kondenzátory jsou polarizované – pro správnou funkci musí být přiloženo **stejnosměrné polarizační napětí** správné polarity, na které je superponováno jen malé střídavé měřicí napětí.

```text
                                 o
                                / \
       o---+       +------- C_x,R_x C_N (normál)
           ) || (  |          /       \
       ~   ) || ( -+        (A)-||-(NI)-(B)
           ) || (  |          \ C_b   /
       o---+  |    |      R_3 (↑)   R_4 || C_4 (↑)
              |    |            \   /
            [ R ] === C_b         o
              |    |              |
           + [===] |              |
             U_ss  |              |
           -  +----+--------------+
```

- Do obvodu se připojuje **stejnosměrný zdroj** (baterie) přes ochranný/oddělovací rezistor a blokovací kondenzátor $C_b$ (s velkou kapacitou, který zkratuje střídavou složku kolem zdroje).
- Střídavý zdroj je připojen přes **oddělovací transformátor** (aby ss zdroj nebyl zkratován).
- Před nulový indikátor `NI` je zařazen **vazební kondenzátor $C_b$**, který zablokuje stejnosměrný proud do indikátoru.
- Rovnice rovnováhy zůstávají stejné:

$$C_x = C_N \cdot \frac{R_4}{R_3}, \qquad R_x = R_3 \cdot \frac{C_4}{C_N}$$

---

## 2. Metoda voltmetrem a ampérmetrem (V/A metoda)

Jednoduchá provozní metoda pro větší kapacity (např. od jednotek $\text{nF}$ do $\text{mF}$) při síťovém kmitočtu $f = 50\,\text{Hz}$ (příp. ze sinusového generátoru se známým kmitočtem $f$). Předpokládá se malý ztrátový odpor ($R_x \ll X_C$).

```text
         +---( mA )---+-------+
         |            |       |
       ( ~ )        =====   ( V )
         |           C_x      |
         +------------+-------+
```

Z naměřeného efektivního napětí $U_C$ a proudu $I_C$ vypočteme kapacitní reaktanci $X_C$ a z ní kapacitu $C$:

$$X_C = \frac{U_C}{I_C}, \qquad X_C = \frac{1}{2\pi f C} \qquad \Longrightarrow \qquad C = \frac{1}{2\pi f X_C} = \frac{I_C}{2\pi f U_C}$$

*(Pozn.: Pro přesné měření musí být zdroj čistě harmonický, protože vyšší harmonické procházejí kondenzátorem snadněji – $X_{C,n} = X_C / n$ – a zkreslují proud $I_C$.)*

---

## 3. Rezonanční metody

Vhodné především pro **malé kapacity** (řádově $\text{pF}$ až $\text{nF}$) při vysokých kmitočtech (stovky $\text{kHz}$ až desítky $\text{MHz}$).

### a) Základní (přímá) rezonanční metoda

```text
  +------+     +---+     L_N
  |  LO  |---o-|   |-o--^^^^--+---+
  +------+   | +---+ |        |   |
             |      [R]     ===== +----+
             |       |       C_x  | IR |
             +-------+--------+---+----+
```

- `LO` – laditelný oscilátor (generátor známého kmitočtu $f$),
- vazební obvod (odporový dělič nebo slabá indukční vazba, aby generátor nezatlumením nedeformoval rezonanci),
- normálová cívka o známé indukčnosti $L_N$ a měřený kondenzátor $C_x$,
- `IR` – indikátor rezonance (vysokofrekvenční voltmetr s velkou vstupní impedancí).

Laděním kmitočtu oscilátoru najdeme rezonanční kmitočet $f_r$ ($\omega_r = 2\pi f_r$, maximum výchylky na `IR`) a z Thomsonova vztahu určíme $C_x$:

$$C_x = \frac{1}{\omega_r^2 \cdot L_N} = \frac{1}{4\pi^2 f_r^2 L_N}$$

*Nevýhoda:* do výsledku se započítávají i parazitní kapacity cívky $L_N$, přívodů a indikátoru `IR`.

### b) Substituční rezonanční metoda

Velmi přesná metoda, protože **vylučuje vliv parazitních kapacit** cívky, přívodů a indikátoru a nevyžaduje ani přesnou znalost indukčnosti cívky ani přesného kmitočtu!

```text
  +------+     +---+      L
  |  O   |---o-|   |-o--^^^^--+-----+----+
  +------+   | +---+ |        |     |    |
             |      [R]     ==/== ==o== +----+
             |       |       C_N   C_x  | IR |
             +-------+--------+-----+---+----+
```

**Postup měření:**
1. **Odpojíme $C_x$**, kalibrovaný ladicí kondenzátor $C_N$ nastavíme na velkou hodnotu (poblíž maxima, hodnota $C_{N1}$) a naladíme obvod do rezonance (kmitočtem oscilátoru `O` nebo pomocnou cívkou).
2. **Připojíme paralelně $C_x$** (kmitočet oscilátoru již neměníme!).
3. **Zmenšením $C_N$ opět naladíme rezonanci** a odečteme novou hodnotu $C_{N2}$.

Protože celková kapacita obvodu v rezonanci musí být v obou krocích stejná ($C_{N1} + C_{\text{par}} = C_{N2} + C_x + C_{\text{par}}$), je neznámá kapacita rovna přímo **rozdílu hodnot $C_N$**:

$$C_x = C_{N1} - C_{N2}$$

*(Vhodné pro $C_x < C_{N,\max}$. Pro větší kapacity lze použít sériovou substituci.)*

---

## 4. Další a moderní metody měření kapacit

- **Časová (nabíjecí/vybíjecí) metoda v digitálních multimetrech:** kondenzátor $C_x$ se nabíjí **konstantním proudem $I_0$** z napětí $U_1$ na $U_2$ a měří se doba nabíjení $\Delta t$:
  $$C_x = \frac{I_0 \cdot \Delta t}{U_2 - U_1}$$
  Případně se měří perioda RC relaxačního oscilátoru, v němž je $C_x$ zapojen.
- **Digitální automatické LCR metry:** napájejí $C_x$ definovaným sinusovým napětím (obvykle $100\,\text{Hz}, 1\,\text{kHz}, 10\,\text{kHz}, 100\,\text{kHz}$), měří vektorově napětí a proud (včetně fázového posunu $\varphi$) a přímo zobrazují $C_x$, ESR, $\tan\delta$ i $Q$.
- **Q-metr:** měření malých kapacit a jejich ztrátového činitele $\tan\delta$ na vysokých kmitočtech (viz otázka č. 9).
