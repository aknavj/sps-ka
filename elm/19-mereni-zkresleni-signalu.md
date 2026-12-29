# 19. Měření zkreslení signálů

> **Téma:** Definice a rozdělení zkreslení signálů (lineární, nelineární harmonické a intermodulační), příčiny vzniku jednotlivých druhů zkreslení, definice činitele harmonického zkreslení $d_h$ (THD) a činitele intermodulačního zkreslení $d_i$ (IMD), metody jejich měření (LAFCH, metoda potlačení základní harmonické, spektrální analýza, dvoutónová demodulační metoda).

---

## 1. Definice a druhy zkreslení

**Zkreslení signálu** je nežádoucí **změna vlastností (parametrů nebo tvaru) výstupního signálu oproti vstupnímu signálu** při jeho průchodu elektronickým obvodem (zesilovačem, filtrem, přenosovým kanálem). *(Výjimkou je prosté konstantní zesílení/zeslabení nebo konstantní časové zpoždění všech kmitočtových složek, které tvar signálu nemění.)*

### Základní rozdělení zkreslení

1. **Lineární zkreslení** (amplitudové / kmitočtové a fázové),
2. **Nelineární zkreslení** (harmonické zkreslení – vznik nových vyšších harmonických složek),
3. **Intermodulační zkreslení** (zvláštní projev nelinearity při průchodu více kmitočtů současně).

---

## 2. a) Lineární zkreslení

**Lineární zkreslení** vzniká v obvodech s reaktančními (kmitočtově závislými) prvky ($C, L$ – vazební a parazitní kapacity, transformátory). **Nevytváří nové kmitočtové složky** (čistý sinusový signál zůstává na výstupu stále sinusový), ale mění vzájemné poměry amplitud a fází u složených (nesinusových) signálů.

### Projevy lineárního zkreslení

- **Amplitudové (kmitočtové) zkreslení:** zesílení obvodu závisí na kmitočtu ($A_u(f) \neq \text{konst.}$), projevuje se útlumem nízkých nebo vysokých kmitočtů a omezením šířky pásma $B_{-3\text{ dB}}$.
- **Fázové zkreslení:** fázový posun $\varphi(f)$ není přímo úměrný kmitočtu $\Rightarrow$ jednotlivé harmonické složky mají různé skupinové zpoždění $\tau_g = -\frac{\mathrm{d}\varphi}{\mathrm{d}\omega}$.
- **Přechodové zkreslení (deformace impulzů):** při přivedení ideálního obdélníkového signálu se na výstupu objeví **překmit a tlumené zakmitávání** na náběžné hraně (nebo zaoblení hran při omezení VF pásma, příp. pokles střechy impulzu při omezení NF pásma):

```text
  Vstup (ideální obdélník):        Výstup (zkreslený s překmitem):
        ┌────────┐                     /\
        │        │                    /  \/\─────┐
  ──────┘        └──────        ─────┘           └──────
```

### Měření lineárního zkreslení

- Měří se především pomocí **LAFCH (logaritmické amplitudové frekvenční charakteristiky)** – závislosti zesílení v decibelech $A_u\,[\text{dB}] = 20\log\frac{U_2}{U_1}$ na logaritmu kmitočtu $f$ (bodově pomocí NF generátoru a střídavého voltmetru, nebo plynule rozmítaným generátorem – wobblerem a osciloskopem).
- Fázové zkreslení se měří pomocí fázové frekvenční charakteristiky (FFCH) nebo analýzou odezvy na obdélníkový signál osciloskopem.

---

## 3. b) Nelineární (harmonické) zkreslení

**Nelineární zkreslení** (často označované jako *běžné* nebo *harmonické zkreslení*) vzniká působením **nelineární převodní charakteristiky** aktivních součástek (tranzistorů, elektronek, diod), jejich přebuzením (oříznutím špiček) nebo přechodovým zkreslením u koncových stupňů třídy B.

- Na rozdíl od lineárního zkreslení způsobuje **deformaci i čistě sinusového signálu**, což se ve spektru projevuje **výskytem vyšších harmonických kmitočtů** ($2f_1, 3f_1, 4f_1, \dots$).

### Celkové harmonické zkreslení ($d_h$, též $k$ nebo THD)

Mírou nelineárního zkreslení je **činitel celkového harmonického zkreslení** $d_h$ (*Total Harmonic Distortion*, THD). Existují dvě definice:

1. **Definice vztažená k celkové efektivní hodnotě signálu (evropská / IEC / ČSN, tzv. THD-R):**

$$
d_h = \sqrt{\frac{U_{2\text{ef}}^2 + U_{3\text{ef}}^2 + U_{4\text{ef}}^2 + \dots}{U_{1\text{ef}}^2 + U_{2\text{ef}}^2 + U_{3\text{ef}}^2 + \dots}} \cdot 100\,\%
$$

2. **Alternativní definice vztažená k 1. (základní) harmonické (tzv. THD-F):**

$$
d_h = \frac{\sqrt{U_{2\text{ef}}^2 + U_{3\text{ef}}^2 + U_{4\text{ef}}^2 + \dots}}{U_{1\text{ef}}} \cdot 100\,\%
$$

kde $U_{1\text{ef}}$ je efektivní hodnota základní harmonické ($f_1$) a $U_{2\text{ef}}, U_{3\text{ef}}, \dots$ jsou efektivní hodnoty 2., 3. a dalších vyšších harmonických. *(Pro malá zkreslení $d_h < 10\,\%$ dávají oba vzorce prakticky shodný výsledek.)*

### Metody měření harmonického zkreslení (doplnění)

1. **Metoda potlačení základní harmonické (měřič zkreslení / distortiometr):**
   - Na vstup měřeného objektu se přivede mimořádně čistý sinusový signál ($d_h < 0{,}01\,\%$).
   - Výstupní signál se nejprve změří celkově ($U_{\text{celk}} = \sqrt{U_1^2 + U_2^2 + \dots}$ – kalibrace na $100\,\%$).
   - Poté se zařadí ostrá **pásmová zádrž** (Wienův můstek nebo dvojitý T-článek) naladěná přesně na základní kmitočet $f_1$, která složku $U_1$ potlačí. True RMS voltmetr změří efektivní hodnotu zbývajících vyšších harmonických (v praxi včetně vlastního šumu – údaj **THD+N**) a stupnice přímo ukazuje $d_h$ v $\%$.
2. **Spektrální analýza (selektivní voltmetr, spektrální analyzátor nebo FFT):**
   - Změří se zvlášť amplitudy jednotlivých harmonických $U_1, U_2, U_3, \dots$ a činitel $d_h$ (i jednotlivé dílčí činitele $d_n = U_n / U_1$) se vypočítá. Výhodou je, že známe přesné zastoupení sudých a lichých harmonických.

---

## 4. c) Intermodulační zkreslení (IMD)

**Intermodulační zkreslení** vzniká rovněž v **součástkách s nelineární charakteristikou** *(nevzniká v lineárních rezistorech)*, pokud obvodem prochází **současně dva nebo více různých kmitočtů** ($f_1, f_2$).

- Vzájemným nelineárním zpracováním více kmitočtů vznikají nejen vyšší harmonické, ale i nové **kombinační (součtové a rozdílové) kmitočty**:
  $$f_{m,n} = |m \cdot f_1 \pm n \cdot f_2| \qquad (m, n \in \mathbb{N})$$
- V elektroakustice se to projevuje jako **amplitudová modulace (AM) vysokých tónů nízkými tóny**. Protože kombinační kmitočty nejsou celistvými násobky původních tónů, zní intermodulační zkreslení lidskému uchu mnohem rušivěji (disharmonicky) než harmonické zkreslení.

### Princip měření intermodulačního zkreslení (dvoutónová metoda SMPTE/DIN)

Principem měření je **porovnání hodnoty zbytkového střídavého napětí součtových a rozdílových frekvencí se stejnosměrným napětím na výstupu demodulátoru**:

```mermaid
flowchart LR
    G1["Generátor f₁<br/>(nízký, např. 60 Hz,<br/>amplituda 4)"] --> SUM["Sčítačka"]
    G2["Generátor f₂<br/>(vysoký, např. 7 kHz,<br/>amplituda 1)"] --> SUM
    SUM --> DUT["Měřený objekt<br/>(zesilovač)"]
    DUT --> HP["Horní propust<br/>(odstraní f₁)"]
    HP -->|"f₂ AM modulované f₁"| DEM["AM demodulátor"]
    DEM --> DP1["U_ss (ss složka)<br/>→ ss V-metr"]
    DEM --> HP2["U_rz (stř. zbytkové)<br/>→ stř. V-metr"]
```

1. Na vstup měřeného objektu se současně přivedou dva čisté sinusové signály: nízký kmitočet $f_1$ (typicky $60\text{ Hz}$ nebo $70\text{ Hz}$) a vysoký kmitočet $f_2$ (typicky $7\text{ kHz}$) v poměru amplitud $U_1 : U_2 = 4 : 1$.
2. Za měřeným objektem se horní propustí odstraní nízkofrekvenční složka $f_1$. Pokud objekt zkresluje, zůstává vysoký kmitočet $f_2$ **amplitudově modulovaný** kmitočtem $f_1$ (vznikají postranní kmitočty $f_2 \pm f_1, f_2 \pm 2f_1$).
3. Tento signál projde **lineárním AM demodulátorem**. Na výstupu demodulátoru se oddělí:
   - **$U_{SS}$** – stejnosměrné napětí (úměrné amplitudě nosné složky $f_2$),
   - **$U_{RZ}$** – efektivní hodnota zbytkového střídavého napětí (úměrná obálkové modulaci ze součtových a rozdílových frekvencí).
4. **Činitel intermodulačního zkreslení $d_i$** (odpovídající hloubce vzniklé parazitní AM modulace) je dán vztahem:

$$
d_i = \frac{U_{RZ}}{U_{SS}} \cdot \sqrt{2} \cdot 100\,\%
$$

*(Součin $\sqrt{2}\cdot U_{RZ}$ převádí efektivní hodnotu střídavé obálky na její amplitudu, čímž dostáváme přímo poměr amplitudy modulační složky ku stejnosměrné složce $U_{SS}$.)*

### Osciloskopické a rozdílové vyjádření (CCIF / poznámka ze skenu)

Pokud pozorujeme výstupní signál za horní propustí osciloskopem, vidíme vysoký kmitočet $f_2$ s proměnlivou obálkou, jejíž rozkmit (zvlnění) je označen $U_3$. V původních ručních poznámkách je vedle nákresu zvlněné obálky uveden pro složky $U_1'$ a $U_2'$ na výstupu měřeného objektu vztah:

$$
d_i = \frac{U_3}{4\,(U_2' + U_1')} \cdot 100\,\% \qquad \text{(resp. při metodě CCIF: } d_i = \frac{U_{f_2 - f_1}}{U_1' + U_2'} \cdot 100\,\%\text{)}
$$

> [!NOTE]
> U **rozdílové metody CCIF (ITU-R)** se na vstup přivádějí dva blízké vysoké kmitočty stejné amplitudy (např. $f_1 = 19\text{ kHz}$ a $f_2 = 20\text{ kHz}$) a měří se vzniklý nízkofrekvenční rozdílový kmitočet $f_3 = f_2 - f_1 = 1\text{ kHz}$ s napětím $U_3$, přičemž $d_i = \frac{U_3}{U_1' + U_2'} \cdot 100\,\%$. Pro přímé odečtení z AM obálky na osciloskopu platí $d_i = \frac{U_{\max} - U_{\min}}{U_{\max} + U_{\min}} \cdot 100\,\%$.

### Přechodové intermodulační zkreslení (TIM) *(doplnění)*

V zesilovačích s hlubokou zápornou zpětnou vazbou a omezenou rychlostí přeběhu (*slew rate*) může při rychlých změnách signálu (impulzech) dojít k dočasnému přetížení vstupního stupně před příchodem zpětnovazebního signálu. Tento dynamický jev se nazývá **přechodové intermodulační zkreslení (TIM)** a měří se kombinací obdélníkového signálu (filtrovaného dolní propustí) a vysokofrekvenčního sinusu.

---

## Původní poznámky a schémata

![Původní poznámky – Měření zkreslení signálů](obrazky/19-sken-01.jpg)
