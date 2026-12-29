# 20. Měření modulace signálu

> **Téma:** Měření parametrů amplitudové (AM) a kmitočtové (FM) modulace – osciloskopické metody (časovou základnou Y–t, lichoběžníková metoda v režimu X–Y, Lissajousova elipsa pro fázový posun / PM), výchylkové metody (měřiče hloubky modulace a kmitočtového zdvihu – deviometry) a spektrální metoda Besselových nul pro přesnou kalibraci FM.

---

## 1. Základní parametry modulovaných signálů (přehled)

- **Amplitudová modulace (AM):** okamžitá amplituda nosné vlny ($f_n$) se mění úměrně modulačnímu signálu ($f_m$):
  $$u_{\text{AM}}(t) = U_n \cdot (1 + m \cos\Omega t) \cdot \cos\omega_n t$$
  Hlavním měřeným parametrem je **hloubka (činitel) modulace $m$** (vyjadřovaná v $\%$ nebo bezrozměrně $0 \le m \le 1$; při $m > 100\,\%$ nastává nežádoucí **přemodulování**).
- **Kmitočtová modulace (FM):** okamžitý kmitočet nosné se mění úměrně okamžité hodnotě modulačního signálu. Hlavními parametry jsou **kmitočtový zdvih $\Delta f$** (maximální odchylka kmitočtu od nosné $f_n$) a **modulační index $\beta$**:
  $$\beta = \frac{\Delta f}{f_m}$$
  Přibližnou šířku pásma FM signálu udává **Carsonovo pravidlo**: $B \approx 2(\Delta f + f_{m,\max})$.
- **Fázová modulace (PM):** fázový posun nosné je přímo úměrný modulačnímu signálu; hlavním parametrem je maximální **fázový zdvih $\Delta\varphi$**.

---

## 2. a) Osciloskopické měření modulace

### 1. Měření AM pomocí časové základny (režim `Y–t`)

Modulovaný VF signál se přivede na vertikální vstup **Y** osciloskopu a časová základna se nastaví podle kmitočtu modulačního signálu $f_m$ tak, aby byla dobře patrná obálka průběhu.

```text
          ▲
         /|\   /\     /\   /|\
        / | \ /  \   /  \ / | \
     a │  │  │    │b│    │  │  │
        \ | / \  /   \  / \ | /
         \|/   \/     \/   \|/
          ▼
     a = 2·U_max     b = 2·U_min
```

- Z obrazovky odečteme maximální amplitudu $U_{\max}$ a minimální amplitudu $U_{\min}$ obálky (přesněji přímo celkové rozkmity špička–špička: maximální výšku $a = 2\,U_{\max}$ a minimální výšku v „krčku“ obálky $b = 2\,U_{\min}$).
- **Hloubka amplitudové modulace $m$:**

$$
m = \frac{U_{\max} - U_{\min}}{U_{\max} + U_{\min}} \cdot 100\,\% = \frac{a - b}{a + b} \cdot 100\,\%
$$

*(Tato metoda je jednoduchá, nevyžaduje přístup k modulačnímu signálu, ale hůře odhaluje nelineární zkreslení modulátoru.)*

### 2. Lichoběžníková metoda pro AM (osciloskop v režimu `X–Y`)

Přesnější a názornější metoda, která kromě hloubky modulace okamžitě odhalí i zkreslení či fázový posun modulátoru:
- Na vertikální vstup **Y** se přivede **AM modulovaný VF signál**.
- Na horizontální vstup **X** (při odpojené časové základně) se přivede přímo **nízkofrekvenční modulační signál** ze zdroje.

```text
               y ▲
        ┌────────┼───────┐
       B│\       │       │
        │ \      │       │
        │  \     │       ├───┐
        │   \────┼───────┼──┐│A
  ──────┼────┼───┼───────┼──┼┼───► x
        │   /────┼───────┼──┘│
        │  /     │       ├───┘
        │ /      │       │
        └/───────┼───────┘
        B = 2·U_max    A = 2·U_min
```

- Na obrazovce vznikne hustě vyplněný **lichoběžník**, jehož delší základna má délku $B$ ($= 2\,U_{\max}$) a kratší základna délku $A$ ($= 2\,U_{\min}$).
- **Hloubka modulace:**

$$
m_{\text{AM}} = \frac{B - A}{B + A} \cdot 100\,\%
$$

#### Diagnostika závad ze tvaru lichoběžníku (doplnění)

| Zobrazený tvar v režimu X–Y | Význam / stav modulátoru |
| :--- | :--- |
| **Pravidelný lichoběžník s rovnými rameny** | Lineární, nezkreslená modulace ($0 < m < 100\,\%$) |
| **Trojúhelník** ($A = 0$) | Přesně $100\,\%$ modulace ($m = 100\,\%$) |
| **Dva trojúhelníky spojené vodorovnou úsečkou** | **Přemodulování** ($m > 100\,\%$) – nosná se vypíná, silné zkreslení |
| **Prohnutá (zakřivená) ramena lichoběžníku** | **Nelineární zkreslení** modulační charakteristiky |
| **Eliptické zaoblení okrajů lichoběžníku** | Fázový posun mezi signálem na X a obálkou na Y (odstraní se fázovým posouvačem) |

### 3. Měření fázového posunu / fázové modulace elipsou (Lissajousova metoda)

V původních ručních poznámkách je pod označením `FM` nakreslena **Lissajousova elipsa** v režimu `X–Y` (vzniká přivedením dvou harmonických signálů stejného kmitočtu fázově posunutých o úhel $\varphi$):

```text
               y ▲
                 │   ___
         Y_max ──┼─ /   \
            Y  ──┼─●     │
                 │/      │
  ───────────────┼───────●───► x
                /│      /│
               │ │     ● │
                \│___ /  │
                 │  X   X_max
```

Z průsečíku elipsy s osou $y$ (úsek $Y$) a maximální výchylky $Y_{\max}$ (nebo obdobně z $X$ a $X_{\max}$ na ose $x$) platí:

$$
\varphi = \arcsin\frac{Y}{Y_{\max}} = \arcsin\frac{X}{X_{\max}}
$$

> [!IMPORTANT]
> **Odborné upřesnění k ručním poznámkám:** Vzorec $\arcsin\frac{Y}{Y_{\max}} = \arcsin\frac{X}{X_{\max}}$ udává přesně **fázový posun $\varphi$** (případně maximální fázový zdvih $\Delta\varphi$ u fázové modulace **PM** porovnáním modulovaného signálu s nemodulovanou nosnou). U **kmitočtové modulace (FM)** se okamžitý kmitočet neustále mění, takže stabilní elipsa nevzniká; kmitočtový zdvih $\Delta f$ u FM se proto osciloskopicky měří až **za kalibrovaným FM demodulátorem (diskriminátorem)** nebo pomocí **spektrálního analyzátoru (metodou Besselových nul)**.

---

## 3. b) Výchylkové měření modulace (modulační měřiče)

Pro přímé, rychlé a přesné provozní měření hloubky AM modulace a kmitočtového zdvihu FM se používají speciální **výchylkové přístroje** – měřiče hloubky modulace a měřiče kmitočtového zdvihu (**deviometry**).

### Společný postup a rozdíly mezi AM a FM (podle poznámek)

1. Vstupní VF signály se nejprve **zdemodulují** (AM v lineárním obálkovém demodulátoru; FM v kmitočtovém diskriminátoru po předchozím omezení amplitudy).
2. Zdemodulovaný signál se **rozdělí na nosnou (stejnosměrnou) a modulační (střídavou NF) složku**.
3. **U AM** se zdemodulované složky propustí přes **horní a dolní propust**; za horní propustí následuje **špičkový usměrňovač** (usměrnění špička–špička, případně přepínatelně pro kladnou $+m$ a zápornou $-m$ půlvlnu pro zjištění asymetrie modulace).
4. Napětí nosného (za dolní propustí) i modulačního signálu (za špičkovým usměrňovačem) se **měří stejnosměrným voltmetrem**: nejprve se zesílením nastaví ss složka nosné na referenční značku $100\,\%$, poté ukazuje druhý ss voltmetr (nebo přepnuté měřidlo) přímo hloubku modulace $m$ v $\%$.
5. **U FM** se zdemodulovaný signál z kmitočtového diskriminátoru rovněž pustí přes **horní a dolní propust**.
6. **Za dolní propustí** se měří napětí **stejnosměrným voltmetrem** (s nulou uprostřed – indikuje přesné naladění oscilátoru na střední nosný kmitočet $f_n$, při přesném naladění ukazuje nulu). **Za horní propustí** se měří **střídavým (obvykle špičkovým) voltmetrem** přímo kmitočtový zdvih $\Delta f$ v $\text{kHz}$ (přepínatelně $+\Delta f$ a $-\Delta f$).

### Blokové schéma výchylkového měřiče AM / FM

```mermaid
flowchart LR
    VST["VF vstup<br/>(AM / FM)"] --> SM["Směšovač + MFZ<br/>(přeložení na f_mf)"]
    SM --> AM_D["AM obálkový<br/>demodulátor"]
    SM --> OM["Omezovač<br/>amplitudy"] --> FM_D["FM diskriminátor"]

    AM_D --> DP_A["Dolní propust<br/>(ss složka nosné)"] --> V1["ss V-metr<br/>(kalibrace 100 %)"]
    AM_D --> HP_A["Horní propust<br/>(NF modulace)"] --> SP["Špičkový<br/>usměrňovač"] --> V2["ss V-metr<br/>(údaj m v %)"]

    FM_D --> DP_F["Dolní propust"] --> V3["ss V-metr<br/>(indikace naladění)"]
    FM_D --> HP_F["Horní propust"] --> V4["stř./špičkový V-metr<br/>(údaj Δf v kHz)"]
```

---

## 4. Doplnění: Přesná kalibrace FM zdvihu – metoda Besselových nul

Nejpřesnější laboratorní metodou pro určení kmitočtového zdvihu $\Delta f$ (a kalibraci FM deviometrů) je **spektrální metoda Besselových nul**:

- Spektrum FM signálu modulovaného čistým harmonickým tónem o kmitočtu $f_m$ tvoří nosná složka $f_n$ a nekonečně mnoho postranních čar $f_n \pm k \cdot f_m$.
- Amplituda nosné vlny je úměrná hodnotě Besselovy funkce prvního druhu nultého řádu $J_0(\beta)$, kde $\beta = \frac{\Delta f}{f_m}$.
- Při určitých přesných hodnotách modulačního indexu $\beta$ projde funkce $J_0(\beta)$ nulou a **nosná složka ve spektru zcela zmizí** (na spektrálním analyzátoru nebo selektivním voltmetru naladěném na $f_n$ klesne výchylka na nulu):

| Pořadí vymizení nosné | Modulační index $\beta = \Delta f / f_m$ | Kmitočtový zdvih $\Delta f$ |
| :---: | :---: | :--- |
| **1. nula** | $\beta_1 = 2{,}405$ | $\Delta f = 2{,}405 \cdot f_m$ |
| **2. nula** | $\beta_2 = 5{,}520$ | $\Delta f = 5{,}520 \cdot f_m$ |
| **3. nula** | $\beta_3 = 8{,}654$ | $\Delta f = 8{,}654 \cdot f_m$ |

*(Příklad: Chceme-li přesně nastavit zdvih $\Delta f = 75\text{ kHz}$ u VKV FM rozhlasu, zvolíme modulační tón $f_m = \frac{75\text{ kHz}}{2{,}405} \approx 31{,}185\text{ kHz}$ a zvyšujeme modulační napětí od nuly až do prvního úplného vymizení nosné.)*

---

## Původní poznámky a schémata

![Původní poznámky – Měření modulace signálu](obrazky/20-sken-01.jpg)
