# 18. Elektronické osciloskopy

> **Téma:** Princip a funkce elektronického osciloskopu, základní bloky analogového osciloskopu (obrazovka CRT, vertikální a horizontální zesilovač, generátor časové základny, napáječ), druhy časové základny (volnoběžná a spouštěná), pracovní režimy (Y–t a Y–X), osciloskopické sondy a princip moderních číslicových paměťových osciloskopů (DSO).

---

## 1. Definice a účel elektronického osciloskopu

**Elektronický osciloskop** je měřicí přístroj pro **sledování časového průběhu okamžitých hodnot elektrických signálů – především napětí**. Protože k záznamu používá bezhmotný elektronový paprsek (u analogových přístrojů) nebo rychlý A/D převodník (u číslicových přístrojů), **pracuje se zanedbatelnou setrvačností** a umožňuje sledovat děje s dlouhou i velmi krátkou dobou trvání (až pikosekundy), a to jak **periodické**, tak **neperiodické a jednorázové**.

---

## 2. Základní součásti a blokové schéma analogového osciloskopu

Klasický analogový (katodový) osciloskop se skládá ze čtyř základních funkčních celků:
1. **Obrazovka (katodová trubice, CRT)** – zobrazuje stopu elektronového paprsku na luminoforovém stínítku.
2. **Vertikální (`VZ`) a horizontální (`HZ`) zesilovač** – upravují a zesilují vstupní signály pro vychylovací destičky obrazovky.
3. **Generátor časové základny (`GČZ`)** – vytváří přesné lineární pilové napětí pro rovnoměrný pohyb paprsku zleva doprava.
4. **Napáječ (`NAP`)** – dodává nízká stabilizovaná napětí pro zesilovače i vysoké urychlovací napětí (jednotky kV) a žhavení pro obrazovku.

### Blokové schéma analogového osciloskopu

```mermaid
flowchart LR
    Y["Vstup Y<br/>(měřený signál)"] --> VZ["VZ<br/>(Vertikální zesilovač<br/>+ zpožďovací vedení)"]
    VZ --> YD["Y destičky<br/>(obrazovka CRT)"]
    VZ -->|"INT (interní<br/>spouštění)"| TRIG["Přepínač<br/>INT / EXT"]
    EXT["EXT.<br/>(externí spouštění)"] --> TRIG
    TRIG --> GCZ["GČZ<br/>(Generátor časové<br/>základny – pila)"]
    GCZ -->|"zatemňování<br/>zpětného běhu (Z)"| CRT["Obrazovka CRT"]
    GCZ --> SW["Přepínač<br/>Y-t / Y-X"]
    X["Vstup X<br/>(pro režim Y-X)"] --> SW
    SW --> HZ["HZ<br/>(Horizontální zesilovač)"]
    HZ --> XD["X destičky<br/>(obrazovka CRT)"]
    NAP["NAP<br/>(Síťový napáječ ~)"] -.-> CRT
    NAP -.-> VZ
    NAP -.-> HZ
```

### Stavba a funkce jednotlivých bloků (doplnění)

- **Osciloskopická obrazovka (CRT):**
  - *Elektronová tryska:* žhavená katoda (zdroj elektronů), **Wehneltův válec** (řídí jas stopy a přivedením záporného zatemňovacího impulzu z `GČZ` zhasíná paprsek během rychlého zpětného běhu), zaostřovací (Focus) a urychlovací anoda.
  - *Elektrostatický vychylovací systém:* dva kolmé páry vychylovacích destiček (**Y** pro svislé vychylování, **X** pro vodorovné). Na rozdíl od televizní obrazovky (magnetické vychylování cívkami) nemá elektrostatický systém indukčnost a umožňuje sledovat velmi vysoké kmitočty (stovky MHz).
  - *Stínítko:* pokryto luminoforem s vhodným dosvitem a opatřeno kalibrovaným rastrem (dílky `div`).
- **Vertikální kanál (`VZ`):** obsahuje přepínač vstupní vazby (`DC` – přímá, `AC` – přes kondenzátor bez ss složky, `GND` – uzemněný vstup pro nastavení nulové polohy), kalibrovaný dělič (`V/div`), předzesilovač, **zpožďovací vedení** (zpozdí signál na Y destičkách přibližně o $100\text{–}200\text{ ns}$, aby se stihla spustit časová základna a byla vidět samotná náběžná hrana impulzu!) a koncový symetrický zesilovač.
- **Vícekanálové osciloskopy:** pro současné zobrazení 2 a více průběhů se u jednopaprskové obrazovky používá elektronický přepínač kanálů:
  - režim **`ALT`** (*alternate* – střídavý): zobrazí se celý průběh 1. kanálu, při dalším běhu paprsku 2. kanál (vhodné pro vyšší kmitočty),
  - režim **`CHOP`** (*chopped* – sekaný): přepíná se vysokým kmitočtem (např. $500\text{ kHz}$) uvnitř jednoho běhu (vhodné pro pomalé průběhy, aby obraz neblikal).

---

## 3. Druhy časové základny (ČZ)

Generátor časové základny vytváří pilové napětí s lineárním nárůstem (užitečný pracovní běh paprsku zleva doprava) a velmi strmým návratem (zpětný běh, během něhož je paprsek zatemněn).

### a) Volnoběžná časová základna

- Zuby pily následují plynule jeden za druhým bez přestávky (oscilátor běží trvale).
- Je vhodná **pouze pro zkoumání periodicky se opakujících signálů**.
- Aby obraz na stínítku „neutíkal“, musí být kmitočet časové základny přesně sladěn (synchronizován) synchronizačními impulzy s kmitočtem měřeného signálu $f_y$ tak, aby na obrazovce stál celistvý počet period $n \in \mathbb{N}$:

$$
f_y = n \cdot f_{\text{ČZ}}
$$

### b) Spouštěná časová základna (*triggered sweep*)

- Slouží pro sledování **neperiodických průběhů** objevujících se nepravidelně, pro **jednorázové děje** i pro velmi stabilní zobrazení periodických signálů (včetně krátkých impulzů s velkou mezerou).
- Generátor vyrábí **jeden pilový impulz pouze na pokyn spouštěcího impulzu (triggeru)**; po skončení jednoho běhu čeká v klidu na další spouštěcí podnět.
- Spouštěcí impulzy lze odvodit:
  - **ze zobrazovaného průběhu – interní spouštění (`INT`)**,
  - **z jiného zdroje mimo osciloskop – externí spouštění (`EXT`)**,
  - případně z napájecí sítě $50\text{ Hz}$ (`LINE`).
- Uživatel nastavuje **spouštěcí úroveň** (*Level*) a **sklon hrany** (*Slope*: náběžná `+` nebo sestupná `-`).
- **V praxi se výrazně častěji používá spouštěná ČZ** (případně doplněná automatickým režimem `AUTO`, který při absenci spouštěcího signálu vykreslí alespoň referenční stopu).

---

## 4. Pracovní režimy osciloskopu

1. **Režim `Y–t` (časový režim):**
   - Na osu Y se přivádí měřené napětí $u_y(t)$, na osu X lineární pilové napětí z `GČZ` (kalibrované v `s/div`, `ms/div`, `μs/div`).
   - Slouží pro **sledování časových průběhů** signálů – odečet amplitudy, periody, kmitočtu, doby náběhu/doběhu, fázového posunu dvou kanálů aj.
2. **Režim `Y–X` (souřadnicový / X–Y režim):**
   - Časová základna se odpojí a na horizontální zesilovač `HZ` se přivede druhé vnější napětí $u_x(t)$.
   - Slouží pro **sledování vzájemné funkční závislosti jednoho průběhu na druhém** $u_y = f(u_x)$:
     - zobrazení **Lissajousových obrazců** (měření fázového posunu elipsou a poměru kmitočtů),
     - zobrazení **V/A charakteristik** součástek (charakterograf) a hysterezních smyček,
     - **lichoběžníková metoda** měření hloubky amplitudové modulace (viz otázka 20).

---

## 5. Doplnění: Osciloskopické sondy a číslicové osciloskopy (DSO)

### Pasivní dělicí sonda $10:1$ a její kompenzace

Vstup osciloskopu má typicky impedanci $R_{\text{vst}} = 1\,\text{M}\Omega$ paralelně s kapacitou $C_{\text{vst}} \approx 15\text{–}30\text{ pF}$ (plus kapacita koaxiálního kabelu $\approx 100\text{ pF}$). Abychom měřený obvod nezatěžovali a rozšířili napěťový i kmitočtový rozsah, používá se **pasivní dělicí sonda $10:1$** ($R_1 = 9\,\text{M}\Omega$ paralelně s ladicím trimrem $C_1$):
- Zvětšuje vstupní odpor na **$10\,\text{M}\Omega$** a snižuje vstupní kapacitu na **$10\text{–}15\text{ pF}$**.
- Aby dělicí poměr nezávisel na kmitočtu, musí být splněna **podmínka frekvenční kompenzace**:

$$
R_1 \cdot C_1 = R_2 \cdot C_2
$$

Kompenzace se kontroluje připojením sondy na vestavěný kalibrační obdélník osciloskopu (obvykle $1\text{ kHz}$):
- **podkompenzovaná sonda:** zaoblené hrany obdélníku,
- **překompenzovaná sonda:** ostré překmity na náběžných hranách,
- **správně kompenzovaná sonda:** ostrý pravoúhlý obdélník.

### Číslicový paměťový osciloskop (DSO – Digital Storage Oscilloscope)

Dnes zcela převažující typ osciloskopu. Analogové bloky obrazovky a časové základny jsou nahrazeny rychlým digitálním řetězcem:

```mermaid
flowchart LR
    VST["Vstup + atenuátor<br/>a předzesilovač"] --> ADC["Rychlý Flash<br/>A/D převodník"]
    ADC --> MEM["Akviziční paměť<br/>(RAM)"]
    MEM --> DSP["Mikroprocesor /<br/>DSP"]
    DSP --> LCD["LCD displej"]
    VST --> TRG["Digitální<br/>Trigger"]
    TRG --> MEM
```

- **Hlavní výhody DSO:**
  - trvalý záznam i velmi rychlých **jednorázových dějů** (*Single Shot*),
  - **Pre-trigger** – díky kruhovému záznamu do paměti lze zobrazit průběh signálu **ještě před okamžikem spuštění** (např. příčinu poruchy!),
  - automatická měření parametrů ($f, T, U_{\text{ef}}, U_{pp}, t_r$), matematické funkce a **spektrální analýza (FFT)**,
  - ukládání snímků, průběhů a ovládání z PC.
- **Klíčové parametry DSO:** analogová **šířka pásma** $B_{-3\text{ dB}}$ (pro měření obdélníků by měla být alespoň $5\times$ vyšší než kmitočet signálu), **vzorkovací rychlost** (v MS/s až GS/s – viz Nyquistova podmínka), **hloubka záznamové paměti** (počet vzorků) a vertikální rozlišení (obvykle 8–12 bitů).

---

## Původní poznámky a schémata

![Původní poznámky – Elektronické osciloskopy](obrazky/18-sken-01.jpg)
