# 10. Měření na elektronických zesilovačích

> **Téma:** Měřicí pracoviště, logaritmická amplitudová frekvenční a fázová charakteristika (LAFFCH), měření fázového posunu (Lissajousovy obrazce), měření harmonického zkreslení (BM 543), výkonu a účinnosti, vstupního a výstupního odporu, převodní a přechodové charakteristiky a odstupu signálu od šumu.

---

## Zapojení měřicího pracoviště *(doplnění)*

Pro komplexní proměření nízkofrekvenčního (nf) elektronického zesilovače se sestavuje standardní měřicí řetězec:

```text
  +-----------+     +-----------+     +---------------+     +------+
  | Sinusový  |---->|   mV-1    |---->|   Měřený      |---->| mV-2 |
  | generátor |  |  | (vstup U1)|     |   zesilovač   |  |  | (U2) |
  +-----------+  |  +-----------+     +---------------+  |  +------+
        |        |                         ^             +---> [ R_z ] (umělá zátěž)
        v        |                    +----+----+        +---> [ Osciloskop ]
  +-----------+  |                    | Stabil. |        +---> [ Měřič zkreslení BM 543 ]
  |  Čítač f  |  +------------------->|  zdroj  |
  +-----------+  (kanál X / CH1)      | (U0, I0)|
                                      +---------+
```

- **Sinusový generátor** (s malým vlastním zkreslením) a **čítač kmitočtu** pro přesné nastavení $f$,
- **stabilizovaný stejnosměrný zdroj** s ampérmetrem (měření napájecího napětí $U_0$ a odebíraného proudu $I_0$),
- **vstupní a výstupní nf milivoltmetr** (měření efektivních hodnot $U_1$ a $U_2$),
- **zatěžovací rezistor $R_z$** (umělá bezindukční zátěž odpovídající jmenovité impedanci, např. $4\,\Omega, 8\,\Omega$),
- **dvoukanálový osciloskop** (kontrola nezkresleného průběhu, limitace, měření fázového posunu),
- **měřič nelineárního zkreslení** (např. Tesla BM 543).

---

## 1. LAFFCH – Logaritmická Amplitudová Frekvenční a Fázová Charakteristika

Udává závislost napěťového zesílení $A\,[\text{dB}]$ a fázového posunu $\varphi\,[^\circ]$ na kmitočtu $f\,[\text{Hz}]$ (tzv. **Bodeho diagram**):

- **svislá osa (horní část):** napěťové zesílení v decibelech $A\,[\text{dB}]$,
- **svislá osa (dolní část):** fázový posun $\varphi\,[^\circ]$ (např. od $-180^\circ$ do $+180^\circ$),
- **vodorovná osa:** kmitočet $f\,[\text{Hz}]$ v **logaritmické stupnici** (dekády $10, 100, 1000, 10^4, 10^5\,\text{Hz}$).

```text
  A [dB]
    ^
 40 |          _______________________  A_max
    |        /:<------- -3 dB ------->:\
 30 |       / :                       : \
    |      /  :                       :  \
 20 |     /   :                       :   \
 10 |    /    :                       :    \
    +---+-----+------+------+------+--+-----+---> f [Hz] (log)
  180°       f_D    100   1000   10^4 f_H  10^5
   90° |
    0° |  (spodní graf: fázová charakteristika φ(f) [°])
  -90° |
 -180° v
   φ [°]
```

### Základní vztahy

- **Napěťové zesílení** (lineární poměr a v decibelech):
  $$A_u = \frac{U_2}{U_1}, \qquad A\,[\text{dB}] = 20 \cdot \log_{10} \frac{U_2}{U_1}$$
- **Dolní ($f_D$) a horní ($f_H$) mezní kmitočet:** kmitočty, při nichž napěťové zesílení klesne oproti střednímu pásmu o **$-3\,\text{dB}$** (tj. na $\dfrac{1}{\sqrt{2}} \approx 0{,}707$ maximálního napěťového zesílení, tedy poloviční výstupní výkon).
- **Šířka přenášeného pásma $B$:**
  $$B = f_H - f_D$$

*Pozn.: Při měření LAFFCH udržujeme vstupní napětí $U_1$ konstantní a natolik malé, aby zesilovač pracoval spolehlivě v lineární oblasti (bez ořezávání špiček).*

---

## 2. Měření fázového posunu (Lissajousovy obrazce)

Fázový posun $\varphi$ mezi vstupním signálem $u_1$ (přivedeným na vodorovný vstup **X** osciloskopu) a výstupním signálem $u_2$ (přivedeným na svislý vstup **Y** osciloskopu) určíme v režimu **X–Y** pomocí **Lissajousových obrazců** (obecně elipsa, pro $\varphi = 0^\circ$ nebo $180^\circ$ úsečka, pro $\varphi = \pm 90^\circ$ a stejné amplitudy kružnice):

```text
                y
                ^
           +----|----+  <- y_m (celková výška elipsy)
           |   /|   /|
           |  / |y / |
        ---+----+----+---> x
           | /  |  / |
           |/   | /  |
           +----+----+
           <---x_m--->  (celková šířka elipsy)
```

Elipsa musí být přesně vycentrována do počátku souřadnic $(0, 0)$. Z celkového rozměru $y_m$ (resp. $x_m$) a vzdálenosti průsečíků elipsy na ose $y$ (označeno $y$, resp. $x$ na ose $x$) určíme fázový posun:

$$\varphi = \arcsin \frac{x}{x_m} = \arcsin \frac{y}{y_m}$$

- **Sklon hlavní osy elipsy** rozhoduje o kvadrantu:
  - elipsa nakloněná z 3. do 1. kvadrantu (`/`): $\varphi \in \langle 0^\circ; 90^\circ \rangle$ (nebo $\langle -90^\circ; 0^\circ \rangle$),
  - elipsa nakloněná ze 2. do 4. kvadrantu (`\`): $\varphi \in \langle 90^\circ; 180^\circ \rangle$ (např. invertující zesilovač se společným emitorem má ve středním pásmu $\varphi = 180^\circ$ – šikmá úsečka `\`).
- **Alternativní metoda (dvoukanálový osciloskop v časové základně):** změříme časový posun $\Delta t$ mezi průchody nulou obou signálů a periodu $T$:
  $$\varphi = \frac{\Delta t}{T} \cdot 360^\circ$$

---

## 3. Měření harmonického zkreslení

**Nelineární (harmonické) zkreslení** vzniká zakřivením převodních charakteristik aktivních prvků (tranzistorů, OZ), čímž se ve výstupním signálu objevují **vyšší harmonické složky** ($2f, 3f, \dots$), které na vstupu nebyly.

Vyjadřuje se **činitelem harmonického zkreslení $k$** (*THD – Total Harmonic Distortion*):

$$k = \frac{\sqrt{U_2^2 + U_3^2 + U_4^2 + \dots}}{U_1} \cdot 100\,\% \qquad \text{resp. v praxi:} \quad k = \frac{\sqrt{U_2^2 + U_3^2 + \dots}}{\sqrt{U_1^2 + U_2^2 + U_3^2 + \dots}} \cdot 100\,\%$$

kde $U_1$ je efektivní hodnota základní harmonické a $U_2, U_3, \dots$ efektivní hodnoty vyšších harmonických.

### Měření měřičem zkreslení (Tesla BM 543)

Měřič zkreslení obsahuje přeladitelnou **pásmovou zádrž** (Wienův můstek nebo dvojitý T-článek), která potlačí základní harmonickou $f_1$ a propustí pouze vyšší harmonické a šum.

**Postup měření na BM 543:**
1. Přepínač funkcí přepneme do polohy **`"úroveň"`** (měří se celkový výstupní signál $U_{\text{celk}}$).
2. Vstupním děličem (a jemným potenciometrem citlivosti) **nastavíme výchylku ručky přesně na $100\,\%$**.
3. Přepínač přepneme do polohy **`"zkreslení"`**, naladíme pásmovou zádrž přesně na kmitočet základní harmonické (na minimální výchylku ručky) a na stupnici (s případným přepnutím na citlivější rozsah) **přímo odečteme činitel zkreslení $k$ v procentech**.

*(Dnes se zkreslení měří také spektrálním analyzátorem nebo funkcí FFT na digitálním osciloskopu.)*

---

## 4. Měření výkonu a účinnosti

Měří se při referenčním kmitočtu $f = 1\,\text{kHz}$ na jmenovité umělé zátěži $R_z$ (přičemž nesmí být překročeno dovolené zkreslení, např. $k \le 1\,\%$ nebo $10\,\%$).

### Postup měření (laboratorní příklad)

1. Na stabilizovaném zdroji nastavíme jmenovité napájecí napětí (např. **$U_0 = 15\,\text{V}$**).
2. Na sinusovém generátoru nastavíme kmitočet **$f = 1\,\text{kHz}$** (přesněji zkontrolujeme podle čítače).
3. Podle výstupního milivoltmetru nastavíme výstupní napětí $U_2$ na zatěžovacím rezistoru $R_z$ na hodnotu odpovídající požadovanému výstupnímu výkonu $P_2$ (současně na osciloskopu kontrolujeme, že nedochází k limitaci).
4. Na multimetru (ampérmetru v napájecím přívodu) odečteme odebíraný stejnosměrný proud **$I_0$**.

### Výpočtové vztahy

- **Výstupní (užitečný) výkon $P_2$** a požadované výstupní napětí $U_2$:
  $$P_2 = U_2 \cdot I_2 = R_z \cdot I_2^2 = \frac{U_2^2}{R_z} \qquad \Longrightarrow \qquad U_2 = \sqrt{P_2 \cdot R_z}$$
- **Příkon ze zdroje $P_0$:**
  $$P_0 = U_0 \cdot I_0$$
- **Ztrátový výkon $\Delta P$** (přeměněný v teplo na koncových tranzistorech):
  $$\Delta P = P_0 - P_2$$
- **Účinnost zesilovače $\eta$:**
  $$\eta = \frac{P_2}{P_0} \cdot 100\,\%$$

*(Pro třídu A je teoretická maximální účinnost $25\,\%$ s odporovou zátěží / $50\,\%$ s transformátorem, pro třídu B $78{,}5\,\%$, pro spínané zesilovače třídy D přes $90\,\%$.)*

---

## 5. Další důležitá měření na zesilovačích *(doplnění)*

### Měření vstupního odporu $R_{\text{vst}}$

Používá se **metoda přídavného sériového rezistoru** (zapojeného mezi generátor a vstup zesilovače s přemosťovacím spínačem):
1. Při přemostěném $R_p$ změříme výstupní napětí $U_2$ (při stálém $U_g$ z generátoru).
2. Rozepneme spínač (zařadíme známý odpor $R_p$) a změříme pokleslé výstupní napětí $U_2'$:
   $$R_{\text{vst}} = R_p \cdot \frac{U_2'}{U_2 - U_2'}$$
   *(Použijeme-li odporovou dekádu a nastavíme $R_p$ tak, aby $U_2' = \frac{1}{2} U_2$, platí přímo $R_{\text{vst}} = R_p$.)*

### Měření výstupního odporu $R_{\text{výst}}$

Používá se **metoda naprázdno a se zátěží** (při stálém malém vstupním signálu):
1. Bez připojené zátěže (naprázdno) změříme výstupní napětí $U_{20}$.
2. Připojíme známou zátěž $R_z$ a změříme zatížené výstupní napětí $U_{2z}$:
   $$R_{\text{výst}} = R_z \cdot \frac{U_{20} - U_{2z}}{U_{2z}}$$

### Převodní (amplitudová) charakteristika $U_2 = f(U_1)$

Měří se při pevném kmitočtu ($1\,\text{kHz}$) postupným zvyšováním $U_1$. Určí se **lineární pracovní oblast** a **maximální nezkreslené výstupní napětí** (příp. bod komprese $1\,\text{dB}$ – místo, kde skutečný zisk poklesne o $1\,\text{dB}$ oproti lineárnímu průběhu).

### Odstup signálu od šumu (SNR)

Změří se jmenovité výstupní napětí signálu $U_s$ a poté výstupní napětí šumu a brumu $U_{\check{s}}$ při **vstupu uzavřeném jmenovitou impedancí** (bez signálu):

$$\text{SNR} = 20 \cdot \log_{10} \frac{U_s}{U_{\check{s}}} \quad [\text{dB}]$$

### Přechodová (impulzní) charakteristika a rychlost přeběhu

Na vstup přivedeme **obdélníkový signál** a na osciloskopu sledujeme deformaci výstupu:
- **sklon střechy impulzu** (pokles) při nízkých kmitočtech ($50\text{–}100\,\text{Hz}$) vypovídá o omezení dolního mezního kmitočtu $f_D$,
- **doba náběhu $t_r$** (od $10\,\%$ do $90\,\%$) a případné **překmity** při vyšších kmitočtech ($10\,\text{kHz}$) vypovídají o horním mezním kmitočtu ($f_H \approx \dfrac{0{,}35}{t_r}$) a stabilitě zpětné vazby,
- **rychlost přeběhu (*slew rate*)** pro velké rozkmity: $SR = \left.\dfrac{\Delta U_2}{\Delta t}\right|_{\max}$ $[\text{V}/\mu\text{s}]$.

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/10-sken-01.jpg)
