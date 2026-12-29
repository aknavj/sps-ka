# 15. Střídavé elektronické analogové voltmetry

> **Téma:** Rozdělení střídavých elektronických analogových voltmetrů (NF/VF, širokopásmové/selektivní), koncepce zapojení (Z–U–M vs. U–Z–M s VF sondou), principy detekce (střední usměrněná, špičková a skutečná efektivní hodnota True RMS), činitel tvaru a výkyvu, vliv nesinusových průběhů, vstupní impedance a VF selektivní heterodynní voltmetr.

---

## 1. Základní charakteristika a rozdělení

**Střídavé elektronické analogové voltmetry** slouží k měření střídavých napětí v širokém rozsahu amplitud (od $\mu\text{V}$ do stovek voltů) i kmitočtů (od jednotek Hz až po GHz). **Výstupní údaj je analogový** – zobrazuje se na ručkovém magnetoelektrickém měřidle, před kterým musí být zařazen **měřicí usměrňovač (detektor)** a **elektronický zesilovač**.

### Rozdělení střídavých elektronických voltmetrů

1. **Podle kmitočtového rozsahu:**
   - **nízkofrekvenční (NF)** – typicky od $10\text{ Hz}$ do jednotek MHz,
   - **vysokofrekvenční (VF)** – od desítek kHz až do jednotek GHz.
2. **Podle šířky přenášeného pásma:**
   - **širokopásmové** – měří celkové napětí všech kmitočtových složek v celém kmitočtovém pásmu přístroje,
   - **selektivní** – laditelné, měří pouze jednu vybranou kmitočtovou složku (úzké pásmo).
3. **Podle detekované veličiny (typu usměrňovače):**
   - s detektorem **střední usměrněné hodnoty**,
   - s detektorem **špičkové (vrcholové) hodnoty**,
   - s detektorem **skutečné efektivní hodnoty (True RMS)**.

---

## 2. Koncepce zapojení: NF vs. VF voltmetry

Pořadí bloků zesilovače a usměrňovače zásadně určuje citlivost a maximální měřitelný kmitočet přístroje.

### Nízkofrekvenční (NF) voltmetry – koncepce Z–U–M (zesilovač – usměrňovač – měřidlo)

```mermaid
flowchart LR
    UX["U_x (NF)"] --> DEL["Vstupní kompenzovaný<br/>dělič rozsahů"]
    DEL --> ACZ["Širokopásmový<br/>NF zesilovač"]
    ACZ --> USM["Měřicí usměrňovač<br/>(střední / True RMS)"]
    USM --> MER["Magnetoelektrické<br/>měřidlo"]
```

- Měřené napětí se nejprve zesílí širokopásmovým střídavým zesilovačem a teprve poté usměrní (často v zapojení aktivního usměrňovače ve zpětné vazbě zesilovače, čímž se odstraní prahové napětí diod).
- **Výhody:** velmi vysoká citlivost (plná výchylka již při $1\text{ mV}$ či $100\,\mu\text{V}$), lineární stupnice i na nejnižších rozsazích.
- **Nevýhoda:** horní mezní kmitočet je omezen šířkou pásma střídavého zesilovače (obvykle jednotky až desítky MHz).

### Vysokofrekvenční (VF) voltmetry – koncepce U–Z–M (usměrňovač – ss zesilovač – měřidlo)

```mermaid
flowchart LR
    subgraph SONDA["Měřicí VF sonda (přímo v měřeném bodě)"]
        UX["U_x (VF)"] --> DET["Špičkový VF<br/>diodový detektor"]
    end
    DET -->|"stejnosměrné napětí"| SCZ["Stejnosměrný<br/>zesilovač + dělič"]
    SCZ --> MER["Magnetoelektrické<br/>měřidlo"]
```

- Pro velmi vysoké kmitočty by přívodní kabel svou kapacitou a indukčností obvod zcela rozladil a signál utlumil. Proto je **VF diodový detektor umístěn přímo ve špičce měřicí VF sondy** (v bezprostřední blízkosti měřeného bodu).
- V sondě se VF signál ihned usměrní (obvykle špičkovým paralelním detektorem se Schottkyho nebo rychlou Ge diodou a kondenzátorem) a po stíněném kabelu již do přístroje putuje pouze **stejnosměrné napětí**, které zesílí ss zesilovač.
- **Výhody:** obrovský kmitočtový rozsah (desítky kHz až přes $1\text{ GHz}$), malá vstupní kapacita sondy ($1\text{–}3\text{ pF}$).
- **Nevýhody:** nižší citlivost (desítky mV), v oblasti malých napětí (pod $0{,}5\text{ V}$) je stupnice nelineární (přechod diody z kvadratické do lineární oblasti charakteristiky).

---

## 3. Detekce velikosti napětí a vliv tvaru signálu

Stupnice téměř všech střídavých voltmetrů jsou **cejchovány v efektivních hodnotách $U_{\text{ef}}$ pro čistý harmonický (sinusový) průběh**, bez ohledu na to, jakou veličinu detektor fyzikálně měří!

### Činitel tvaru $k_t$ a činitel výkyvu $k_v$

Pro periodický signál $u(t)$ s periodou $T$ definujeme:
- **Efektivní hodnota (RMS):**
  $$U_{\text{ef}} = \sqrt{\frac{1}{T}\int_0^T u^2(t)\,\mathrm{d}t}$$
- **Střední usměrněná hodnota:**
  $$U_{\text{stř}} = \frac{1}{T}\int_0^T |u(t)|\,\mathrm{d}t$$
- **Činitel tvaru** (poměr efektivní a střední usměrněné hodnoty):
  $$k_t = \frac{U_{\text{ef}}}{U_{\text{stř}}} \qquad \left(\text{pro sinus: } k_{t,\sin} = \frac{\pi}{2\sqrt{2}} \approx 1{,}1107\right)$$
- **Činitel výkyvu / vrcholový činitel** (*crest factor*, poměr špičkové a efektivní hodnoty):
  $$k_v = \frac{U_m}{U_{\text{ef}}} \qquad \left(\text{pro sinus: } k_{v,\sin} = \sqrt{2} \approx 1{,}4142\right)$$

### Tři typy měřicích detektorů

1. **Voltmetr měřící střední usměrněnou hodnotu:** používá dvoucestný (můstkový) usměrňovač a měřidlo reagující na střední hodnotu. Údaj je vynásoben konstantou $1{,}1107$, takže pro **sinusový signál** ukazuje přesně $U_{\text{ef}}$. Nejrozšířenější u levných NF voltmetrů a multimetrů.
2. **Voltmetr měřící špičkovou hodnotu:** používá špičkový diodový detektor s kondenzátorem (časová konstanta $\tau = RC \gg T$), takže kondenzátor se nabije na amplitudu $U_m$. Údaj je vydělen $\sqrt{2} \approx 1{,}4142$, takže pro **sinus** ukazuje $U_{\text{ef}}$. Typický pro **VF sondy** (existují i detektory měřící špička–špička $U_{pp}$).
3. **Voltmetr měřící skutečnou efektivní hodnotu (True RMS):** určuje přímo $U_{\text{ef}}$ nezávisle na tvaru průběhu (až do určitého maximálního činitele výkyvu $k_v$, např. $k_v \le 5$). Realizace:
   - **tepelný měnič** (topný rezistor + termočlánek; vyrovnávací můstek se dvěma měniči),
   - **analogový výpočetní obvod** (kvadrátor $\rightarrow$ integrátor/průměrování $\rightarrow$ odmocňovač, realizovaný diodovým tvarovačem nebo integrovaným logaritmickým True RMS čipem).

### Chyba měření nesinusových průběhů (chyba tvaru)

Pokud voltmetrem cejchovaným na sinus měříme nesinusový signál, vzniká systematická **chyba tvaru**:

| Tvar průběhu (symetrický, amplituda $U_m$) | Skutečné $U_{\text{ef}}$ | $k_t$ | $k_v$ | Chyba voltmetru se střední detekcí ($1{,}111 \cdot U_{\text{stř}}$) | Chyba voltmetru se špičkovou detekcí ($U_m / \sqrt{2}$) | Chyba True RMS voltmetru |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Sinus** | $0{,}707\,U_m$ | $1{,}111$ | $1{,}414$ | $0\,\%$ | $0\,\%$ | $0\,\%$ |
| **Obdélník** | $1{,}000\,U_m$ | $1{,}000$ | $1{,}000$ | **$+11{,}1\,\%$** | **$-29{,}3\,\%$** | $0\,\%$ |
| **Trojúhelník / pila** | $0{,}577\,U_m$ | $1{,}155$ | $1{,}732$ | **$-3{,}8\,\%$** | **$+22{,}5\,\%$** | $0\,\%$ |

---

## 4. Širokopásmové vs. selektivní voltmetry

- **Širokopásmový voltmetr** propouští všechny kmitočty v celém svém pracovním rozsahu. Změří celkovou hodnotu signálu včetně případných vyšších harmonických, rušení a šumu (čím širší pásmo, tím vyšší vlastní šum přístroje, což omezuje minimální měřitelné napětí).
- **Selektivní voltmetr** je v podstatě velmi přesně kalibrovaný měřicí přijímač s úzkou šířkou pásma. Umožňuje změřit amplitudu **jediné kmitočtové složky** a potlačit všechny ostatní. Díky úzkému pásmu má zanedbatelný šum a dosahuje mimořádné citlivosti (až zlomky $\mu\text{V}$).

---

## 5. VF selektivní voltmetr (heterodynní princip)

Vysokofrekvenční selektivní voltmetr používá **heterodynní (superheterodynní) princip** – přeložení libovolného měřeného kmitočtu $f_x$ na jeden pevný **mezifrekvenční kmitočet** $f_{\text{mf}}$, kde lze snadno dosáhnout ostré a stabilní selektivity i vysokého zesílení.

### Blokové schéma VF selektivního voltmetru

```mermaid
flowchart LR
    UX["u_x (f_x)"] --> VD["VD<br/>(Vstupní dělič /<br/>atenuátor)"]
    VD --> SM["SM<br/>(Směšovač)"]
    O["O<br/>(Laditelný místní<br/>oscilátor f_o)"] --> SM
    SM -->|"f_mf = |f_o - f_x|"| MFZ["MFZ<br/>(Mezifrekvenční<br/>zesilovač + filtr)"]
    MFZ --> MU["MU<br/>(Měřicí usměrňovač /<br/>detektor)"]
    MU --> MER["Ručkové měřidlo<br/>(V / dB)"]
```

### Funkce jednotlivých bloků

1. **`VD` – Vstupní dělič (atenuátor):** přizpůsobuje úroveň vstupního napětí $u_x$ lineárnímu pracovnímu rozsahu směšovače (zabraňuje jeho přebuzení a vzniku intermodulačních produktů). Před směšovačem bývá též laděný vstupní filtr pro potlačení zrcadlového kmitočtu.
2. **`SM` – Směšovač** a **`O` – Laditelný místní oscilátor:** směšují měřený kmitočet $f_x$ s kmitočtem místního oscilátoru $f_o$. Vznikají kombinační kmitočty, z nichž rozdílový (mezifrekvenční) kmitočet $f_{\text{mf}} = |f_o - f_x|$ je pevně dán konstrukcí přístroje. Přelaďováním oscilátoru $O$ se vybírá měřený kmitočet $f_x$.
3. **`MFZ` – Mezifrekvenční zesilovač s úzkopásmovým filtrem:** obsahuje krystalové nebo elektromechanické filtry s volitelnou šířkou pásma (např. $10\text{ Hz}, 100\text{ Hz}, 1\text{ kHz}, 10\text{ kHz}$), které propustí výhradně kmitočet $f_{\text{mf}}$ a potlačí sousední složky a šum.
4. **`MU` – Měřicí usměrňovač (detektor):** usměrňuje zesílený MF signál na stejnosměrný proud pro ručkové měřidlo (často se stupnicí ve voltech i v decibelech $\text{dB}$ / $\text{dBm}$).

### Praktické využití selektivního voltmetru

- Měření jednotlivých vyšších harmonických (harmonická analýza a určování činitele zkreslení $d_h$),
- měření kmitočtových charakteristik filtrů a zesilovačů s velkou dynamikou (útlum i přes $100\text{ dB}$),
- měření přeslechů, intermodulačních produktů a intenzity rušivých VF signálů (EMC).

---

## 6. Vstupní impedance střídavých voltmetrů

Vstup střídavého voltmetru se modeluje jako paralelní kombinace vstupního odporu $R_{\text{vst}}$ a vstupní (parazitní) kapacity $C_{\text{vst}}$:

$$
\mathbf{Y}_{\text{vst}} = \frac{1}{R_{\text{vst}}} + j\omega C_{\text{vst}} \implies |Z_{\text{vst}}| = \frac{R_{\text{vst}}}{\sqrt{1 + (\omega C_{\text{vst}} R_{\text{vst}})^2}}
$$

- **NF voltmetry:** typicky $R_{\text{vst}} = 1\text{–}10\,\text{M}\Omega$, $C_{\text{vst}} = 15\text{–}40\text{ pF}$.
- **VF sondy:** typicky $R_{\text{vst}} = 100\text{ k}\Omega\text{–}1\,\text{M}\Omega$, ale minimální kapacita $C_{\text{vst}} = 1\text{–}3\text{ pF}$ (při $f = 100\text{ MHz}$ má už $C_{\text{vst}} = 2\text{ pF}$ reaktanci pouhých $X_C \approx 800\,\Omega$, což jasně ukazuje, proč je minimalizace vstupní kapacity při VF zcela klíčová).

---

## Původní poznámky a schémata

![Původní poznámky – Střídavé elektronické analogové voltmetry](obrazky/15-sken-01.jpg)
