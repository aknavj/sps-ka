# 16. Elektronické číslicové voltmetry

> **Téma:** Princip a blokové schéma elektronických číslicových voltmetrů (DVM), proces A/D převodu (vzorkování a Shannon-Kotelnikův teorém, kvantování, kódování a zápis do paměti), základní typy A/D převodníků (paralelní komparační Flash, s postupnou aproximací SAR, integrační s dvojí integrací Dual-Slope, Sigma-Delta), přesnost, rozlišení a výhody číslicových voltmetrů.

---

## 1. Princip a blokové schéma číslicového voltmetru (DVM)

**Elektronický číslicový voltmetr (DVM)** převádí měřené spojité (analogové) napětí na diskrétní číselnou hodnotu, kterou zobrazuje na číslicovém displeji (LCD, LED) a případně předává po rozhraní (RS-232, USB, GPIB, LAN) do počítače. Srdcem každého číslicového voltmetru je **analogově-číslicový (A/D) převodník**.

```mermaid
flowchart LR
    UX["Měřené napětí U_x"] --> DEL["Vstupní dělič,<br/>ochrana a AC/DC<br/>(True RMS)"]
    DEL --> SH["Vzorkovací obvod<br/>(Sample & Hold)"]
    SH --> ADC["A/D převodník"]
    ADC --> LOG["Řídicí logika /<br/>mikroprocesor<br/>+ paměť"]
    LOG --> DISP["Číslicový displej<br/>(LCD / LED)"]
```

---

## 2. Fáze A/D převodu

Převod spojitého analogového napětí na digitální číslo probíhá ve třech základních krocích:

### 1. krok – Vzorkování (diskretizace v čase)

- **Vzorkování** je snímání okamžitých hodnot průběhu v pravidelných časových okamžicích $T_v = 1 / f_v$ se zapamatováním odebrané hodnoty (analogově – obvodem **Sample & Hold**, který nabíjí paměťový kondenzátor, aby napětí během převodu zůstalo konstantní).
- Aby bylo možné původní signál bez zkreslení zpětně zrekonstruovat, musí být splněna **vzorkovací podmínka (Shannonův-Kotelnikův / Nyquistův teorém)**:

$$
f_{\text{vzorkování}} > 2 \cdot f_{\text{měření}} \qquad \left(f_v > 2\,f_{\max}\right)
$$

- V praxi se pro věrnou rekonstrukci tvaru signálu a menší nároky na vstupní antialiasingový filtr (dolní propust) volí vzorkovací kmitočet **$5\text{ až }10\times$ vyšší**, než je nejvyšší kmitočet měřeného signálu. Při nedodržení podmínky $f_v > 2\,f_{\max}$ vzniká falešný nízkofrekvenční obraz signálu – tzv. **aliasing**.

### 2. krok – Kvantování (diskretizace v amplitudě)

- **Kvantování** je přiřazení každé odebrané analogové hodnotě napětí nejbližší diskrétní kvantovací úrovně (převod napětí na binární číslo).
- Pro $n$-bitový A/D převodník s referenčním napětím $U_{\text{ref}}$ existuje $2^n$ úrovní a velikost nejmenšího kroku (váha nejnižšího bitu, **1 LSB**) je:

$$
q = \Delta U = \frac{U_{\text{ref}}}{2^n}
$$

- Platí základní pravidlo: **čím větší počet bitů $n$, tím vyšší přesnost (rozlišení)** a menší kvantizační chyba (při zaokrouhlování činí maximální kvantizační chyba $\pm \frac{1}{2}\,q = \pm \frac{1}{2}\text{ LSB}$).

### 3. krok – Kódování a zápis do paměti

- Kvantovaná úroveň je zakódována do binárního (nebo BCD) kódu, **zapsána do paměti** (registru) a zpracována pro zobrazení na displeji či další digitální zpracování.

---

## 3. Základní typy A/D převodníků

### a) Rychlý paralelní komparační A/D převodník (Flash ADC)

Nejrychlejší typ A/D převodníku – celý převod proběhne najednou v jediném okamžiku (v jednom hodinovém taktu).

```text
  U_ref o──[ R/2 ]──┬─────────►(+)
                    │         ┌───┐
                   ┌┴┐        │ K │──┐
                   │R│        └─┬─┘  │
                   └┬┘   ┌───►(-)    │
                    ├───►│(+)        │    ┌─────┐
                    │    │   ┌───┐   ├───►│     ├──► D_7 (MSB)
                   ┌┴┐   │   │ K │───┼───►│ PK  ├──►  :
                   │R│   │   └─┬─┘   │    │(ko- ├──►  :
                   └┬┘   ├──►(-)     │    │ dér)├──►  :
                    :    │           │    │     ├──► D_0 (LSB)
                    :    │    :      │    └─────┘
                    │    │           │       ▲
                    ├────┼───►(+)    │       │
                    │    │   ┌───┐   │       │
                   ┌┴┐   │   │ K │───┘       │
                  R/2│   │   └─┬─┘           │
                   └┬┘   ├──►(-)             │
                    │    │
                   ═╧═   │
                         │
  U_x o──────────────────┘
```

- **Princip:** Přesný odporový dělič (rezistory $R$, spodní rezistor $R/2$ pro půlkrokové centrování kvantizační chyby) rozděluje referenční napětí $U_{\text{ref}}$ na rovnoměrně odstupňované prahové úrovně. Měřené napětí $U_x$ se současně přivádí na všechny komparátory `K`.
- Výstupy komparátorů (tzv. teploměrový kód – všechny komparátory s prahem pod $U_x$ mají na výstupu log. `1`, nad $U_x$ log. `0`) jsou přivedeny na **kodér s prioritou (`PK`)**, který nejvyšší aktivní úroveň převede přímo na binární výstupní slovo (např. $D_0\text{–}D_7$ pro 8bitový převodník).
- **Vlastnosti:** Extrémní rychlost (stovky MS/s až GS/s), ale složitost roste exponenciálně s počtem bitů – pro $n$-bitový převodník je potřeba **$2^n - 1$ komparátorů** (pro 8 bitů již 255 komparátorů!). Proto se v praxi vyrábí obvykle jen do 8–10 bitů a používá se hlavně v digitálních osciloskopech a zpracování videa/VF signálů, nikoli v přesných pomalých DVM.

### b) A/D převodník s postupnou aproximací (SAR ADC)

Jeden z nejpoužívanějších převodníků s výborným poměrem rychlosti, rozlišení a ceny. Pracuje na principu **metody půlení intervalu** (podobně jako vážení na rovnoramenných vahách sadou závaží s binárními vahami $2^{n-1}, 2^{n-2}, \dots, 2^0$).

```mermaid
flowchart LR
    UX["U_x"] --> K["Komparátor K"]
    K --> R["Řídicí obvod Ř<br/>(SAR logika)"]
    R --> REG["Registr<br/>(výstup dat)"]
    REG --> DA["D/A převodník"]
    UREF["U_ref"] --> DA
    DA -->|"U_DA"| K
```

- **Princip činnosti:**
  1. Na začátku převodu řídicí obvod `Ř` nastaví v registru **bit s nejvyšší vahou (MSB)** na `1` a ostatní bity na `0` (odpovídá $U_{DA} = \frac{1}{2} U_{\text{ref}}$).
  2. Zpětnovazební **D/A převodník** převede obsah registru na napětí $U_{DA}$ a komparátor `K` jej porovná s měřeným napětím $U_x$.
  3. Pokud $U_x \ge U_{DA}$, bit zůstává `1`; pokud $U_x < U_{DA}$, řídicí obvod bit vynuluje na `0`.
  4. Postup se opakuje postupně pro další nižší bity až po LSB.
- **Vlastnosti:** Pro $n$-bitový převod potřebuje přesně **$n$ hodinových taktů** (rychlost řádově stovky kS/s až jednotky MS/s, rozlišení běžně 10–18 bitů). Vyžaduje kvalitní obvod Sample & Hold, aby se $U_x$ během $n$ kroků neměnilo.

### c) Integrační A/D převodník s dvojí integrací (Dual-Slope) *(doplnění – základ klasických DVM)*

Nejrozšířenější A/D převodník v ručních a laboratorních číslicových voltmetrech a multimetrech:
1. **Fáze integrace ($T_1 = \text{konst.}$):** Integrátor integruje měřené napětí $U_x$ po přesně stanovenou pevnou dobu $T_1$ (odměřenou pevným počtem $N_1$ hodinových impulzů). Výstupní napětí integrátoru dosáhne hodnoty $U_{\text{int}} = -\frac{U_x \cdot T_1}{R C}$.
2. **Fáze deintegrace ($T_2$):** Na vstup integrátoru se přepne přesné referenční napětí $-U_{\text{ref}}$ opačné polarity. Napětí integrátoru lineárně klesá zpět k nule, což trvá dobu $T_2$ (během ní čítač napočítá $N_2$ hodinových impulzů):

$$
\frac{U_x \cdot T_1}{R C} = \frac{U_{\text{ref}} \cdot T_2}{R C} \implies U_x = U_{\text{ref}} \cdot \frac{T_2}{T_1} = U_{\text{ref}} \cdot \frac{N_2}{N_1}
$$

- **Výhody:** Výsledek **vůbec nezávisí** na hodnotách $R$ a $C$ integrátoru ani na dlouhodobé stabilitě hodinového kmitočtu! Pokud se navíc doba integrace $T_1$ zvolí jako celistvý násobek periody elektrické sítě (např. $T_1 = 20\text{ ms}$ nebo $100\text{ ms}$ pro $50\text{ Hz}$), integrál sinusového síťového rušení je přesně nula $\Rightarrow$ **vynikající potlačení sériového síťového rušení (NMRR)**.
- **Nevýhoda:** Nižší rychlost měření (jednotky až desítky měření za sekundu), což však pro vizuální čtení na displeji DVM plně vyhovuje.

### d) Další typy A/D převodníků (stručný přehled)

- **Sigma-Delta ($\Sigma\Delta$) A/D převodník:** využívá silné převzorkování (1bitový kvantizér s integrátorem a digitální decimační dolní propustí) a tvarování kvantizačního šumu. Dosahuje extrémního rozlišení **16–24 bitů** a dnes dominuje přesným moderním DVM.
- **S mezipřevodem na časový interval (Single-Slope)** a **U/f převodník:** převádějí napětí na časový interval nebo kmitočet a výsledek měří elektronickým čítačem (podrobně v otázce 17).

### Srovnávací tabulka A/D převodníků

| Typ A/D převodníku | Rychlost převodu | Typické rozlišení | Potlačení rušení | Hlavní použití |
| :--- | :--- | :---: | :---: | :--- |
| **Paralelní (Flash)** | Extrémní (1 takt) | 6–10 bitů | Nízké | Digitální osciloskopy, VF/video |
| **Postupná aproximace (SAR)** | Střední až vysoká ($n$ taktů) | 10–18 bitů | Střední | Průmyslové DAQ karty, mikrokontroléry |
| **Dvojí integrace (Dual-Slope)** | Pomalá (desítky ms) | 12–20 bitů ($3\frac{1}{2}\text{–}6\frac{1}{2}$ míst) | **Vynikající** | Klasické laboratorní a ruční DVM/DMM |
| **Sigma-Delta ($\Sigma\Delta$)** | Pomalá až střední | 16–24 bitů | **Vynikající** | Moderní přesné DVM, audio, senzory |

---

## 4. Parametry, přesnost a vlastnosti číslicových voltmetrů

- **Rozlišení (počet míst displeje):** udává se např. jako **$3\frac{1}{2}$ místa** (max. údaj `1999`, 3 plné číslice 0–9 a „půlmísto“ 0 nebo 1), **$4\frac{1}{2}$ místa** (`19999`), až **$6\frac{1}{2}$ nebo $8\frac{1}{2}$ míst** u etalonových přístrojů.
- **Udávání přesnosti DVM:** na rozdíl od třídy přesnosti analogových měřidel se u DVM chyba skládá ze složky úměrné čtené hodnotě (*reading*) a ze složky dané počtem nejnižších číslic (*digits* / LSB):
  $$\Delta U_{\max} = \pm \left(a\,\% \text{ z údaje} + b\text{ digitů}\right)$$
- **Vstupní odpor:** standardně $10\,\text{M}\Omega$, u přesných stolních DVM na nižších rozsazích (do $10\text{ V}$) až $> 10\,\text{G}\Omega$.
- **Potlačení rušivých napětí:**
  - **NMRR** (*Normal Mode Rejection Ratio*) – potlačení sériového (normálového) rušení $50\text{ Hz}$ přimíchaného k měřenému signálu (typicky $> 60\text{ dB}$).
  - **CMRR** (*Common Mode Rejection Ratio*) – potlačení souhlasného rušení mezi měřicími svorkami a ochrannou zemí (typicky $> 120\text{ dB}$).
- **Výhody DVM oproti analogovým voltmetrům:** vysoká přesnost (až řádově ppm), jednoznačné čtení bez chyby paralaxy, automatické přepínání rozsahů (*autoranging*) a indikace polarity, snadná komunikace s PC a datalogging.
- **Nevýhoda:** pomalejší reakce a hůře čitelné trendy při ladění obvodů na maximum/minimum (moderní multimetry to řeší pomocným analogovým sloupcovým ukazatelem – **bargrafem**).

---

## Původní poznámky a schémata

![Původní poznámky – Elektronické číslicové voltmetry](obrazky/16-sken-01.jpg)
