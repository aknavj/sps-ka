# 14. Stejnosměrné elektronické analogové voltmetry

> **Téma:** Princip a výhody stejnosměrných elektronických analogových voltmetrů, nesymetrické jednotranzistorové zapojení s kompenzací klidového proudu, symetrický můstkový (diferenční) voltmetr se dvěma tranzistory, problém společné země, zesilovače s přerušovačem (chopper) a vstupní děliče rozsahů.

---

## 1. Charakteristika a výhody elektronických ss voltmetrů

Název **analogové** vychází z charakteru **výstupního údaje** – měřenou hodnotu zobrazuje ručkové (magnetoelektrické) měřicí ústrojí spojitou výchylkou na stupnici. Na rozdíl od klasického pasivního magnetoelektrického voltmetru je před měřicí ústrojí zařazen **elektronický stejnosměrný zesilovač**.

### Hlavní výhody oproti pasivním (elektromechanickým) voltmetrům

- **Velmi vysoký vstupní odpor** ($R_{\text{vst}}$ typicky $10\,\text{M}\Omega$, u přístrojů se vstupními tranzistory JFET/MOSFET až $10^{11}\text{–}10^{14}\,\Omega$) $\Rightarrow$ minimální proudové zatížení měřeného obvodu.
- **Vysoká citlivost** – umožňují měřit i velmi malá napětí (jednotky mV až $\mu\text{V}$).
- **Vysoká odolnost proti přetížení** – zesilovač se při přetížení dostane do saturace a omezí proud protékající citlivým ručkovým měřidlem, takže nedojde k jeho mechanickému ani tepelnému poškození.

### Obecné blokové schéma

```mermaid
flowchart LR
    UX["Měřené napětí U_x"] --> DEL["Vstupní dělič rozsahů<br/>+ ochrana"]
    DEL --> ZES["Stejnosměrný<br/>měřicí zesilovač"]
    ZES --> MER["Magnetoelektrické<br/>měřidlo (μA)"]
    NAP["Stabilizovaný<br/>napájecí zdroj"] -.-> ZES
```

---

## 2. Jednotranzistorový (nesymetrický) ss voltmetr s kompenzací

Nejjednodušší zapojení elektronického ss voltmetru používá jediný tranzistor v zapojení se společným emitorem (na skenu PNP tranzistor). Protože při nulovém vstupním napětí ($U_x = 0$) teče kolektorem tranzistoru klidový pracovní proud $I_{C0}$, ručkové měřidlo by ukazovalo nenulovou výchylku. Tento klidový proud se musí potlačit **kompenzační větví** s pomocným zdrojem a nastavitelným rezistorem $R_{\text{komp.}}$, která do měřidla dodává stejně velký proud opačného směru.

```text
  (-) o───[ R_v1 ]───┬───[ R_v2 ]───┐     ┌─────────────┬───────┐
                     │              │ B   │ C           │       │
                    ═▼═ D          ╭┴─────┴╮           (M)     ┌┴┐
                     │             │  PNP  │        měřidlo    │ │◄─┐ R_komp
  (+) o──────────────┴─────────────╰┬─────┬╯            │      └┬┘  │
                                    │ E   │   ─| |─     │   ─| |─   │
                                    └─────┴────┤ ├──────┴────┤ ├────┘
                                              zdroj 1       zdroj 2
```

- Rezistory na vstupu a antiparalelní/ochranná dioda chrání přechod B–E tranzistoru před přepětím nebo přepólováním.
- **Zásadní nevýhoda:** před každým měřením (a při změně teploty či poklesu napětí baterie) je **nutné pokaždé provést kompenzaci** (vynulování pomocí $R_{\text{komp.}}$). Jednotranzistorový zesilovač trpí výrazným **teplotním driftem** (posunem nuly) a nelinearitou vstupní charakteristiky tranzistoru.

---

## 3. Symetrický můstkový (diferenční) ss voltmetr

Nedostatky jednoduchého zapojení výrazně potlačuje **symetrické můstkové (diferenční) zapojení** se dvěma co nejshodnějšími (teplotně spárovanými) tranzistory $TR_1$ a $TR_2$:

```text
                  ┌───────┬───────────┬───────┬──────o (+)
                  │       │           │       │
                 ┌┴┐     ┌┴┐         ┌┴┐     ┌┴┐
                 │R1     │R3         │R7     │R5
                 └┬┘     └┬┘  ┌───┐  └┬┘     └┬┘
                  │       ├───┤ M ├───┤       │
        ┌─────────┤     C │   └───┘   │ C     ├─────────┐
        │         │     ╭─┴─╮       ╭─┴─╮     │         │
       o┘         │  B  │TR1│       │TR2│  B  │         │
                  ├────►┤NPN│       │NPN│◄────┤         │
     U_x          │     ╰─┬─╯       ╰─┬─╯     │         │
                  │     E │           │ E     │         │
                  │      ┌┴┐         ┌┴┐      │         │
                 ┌┴┐     │R4         │R8     ┌┴┐        │
                 │R2     └┬┘         └┬┘     │R6        │
                 └┬┘      │    P_0    │      └┬┘        │
       o──────────┼───────┼───[───]───┼───────┼─────────┘
        │         │       │     ▲     │       │
        │         └───────┴─────┴─────┴───────┴──────o (-)
        └─────────────────────────────────────┘
```

### Funkce jednotlivých součástek

- **$R_1, R_2, R_5, R_6$** – odporové děliče pro nastavení stejného klidového pracovního bodu tranzistorů $TR_1$ a $TR_2$.
- **$R_3, R_7$** – pracovní (kolektorové) odpory tranzistorů; tvoří horní dvě větve vyváženého můstku, v jehož diagonále je zapojeno ručkové měřidlo `M`.
- **$R_4, R_8$** – emitorové odpory zajišťující proudovou zápornou zpětnou vazbu a teplotní **stabilizaci pracovního bodu**.
- **$P_0$** – potenciometr pro jemné **nastavení nuly na měřidle** (vyrovnání drobných nesymetrií tranzistorů a rezistorů).

### Princip činnosti a vlastnosti

1. Při $U_x = 0$ jsou oba tranzistory otevřeny stejně, potenciály jejich kolektorů jsou shodné a měřidlem neteče žádný proud (můstek je v rovnováze).
2. Při přivedení měřeného napětí $U_x$ mezi báze tranzistorů se **na každém tranzistoru uplatní pouze poloviční napětí $\dfrac{U_x}{2}$** (jeden tranzistor se více otevírá, druhý více přivírá). Z toho vyplývá **výrazně lepší linearita stupnice** (tranzistory pracují v užším, lineárnějším úseku své charakteristiky).
3. Změna teploty okolí nebo napájecího napětí ovlivní obě symetrické poloviny můstku stejným směrem – potenciály kolektorů se posunou stejně a jejich **rozdíl zůstává nulový** (vysoké potlačení teplotního a napájecího driftu).
4. **Problém společné země:** u tohoto symetrického vstupu mohou nastat **potíže při uzemněném napájecím zdroji při měření napětí s jedním uzemněným pólem** (došlo by k částečnému zkratu části vstupního děliče $R_6$). Proto se u symetrického vstupu používá buď **galvanicky oddělené (plovoucí / bateriové) napájení**, nebo se zapojení upraví jako **asymetrický diferenční zesilovač** (báze $TR_2$ je pevně na potenciálu země a $U_x$ se přivádí mezi bázi $TR_1$ a zem).

---

## 4. Doplnění: Další konstrukce ss elektronických voltmetrů

### Voltmetry s operačními zesilovači a vstupními FET

V modernějších analogových ss voltmetrech je diskrétní můstek nahrazen **integrovaným operačním zesilovačem (OZ)** s velmi malým vstupním klidovým proudem (vstup s tranzistory JFET nebo MOSFET) a hlubokou zápornou zpětnou vazbou:
- Zesílení $A_u = 1 + \frac{R_2}{R_1}$ je dáno pouze přesnými poměry rezistorů, nikoli parametry tranzistorů $\Rightarrow$ vynikající linearita a stálost kalibrace.
- Připojením měřidla přímo do smyčky záporné zpětné vazby (převodník napětí–proud) je výchylka nezávislá na odporu cívky měřidla a její teplotní změně.

### Voltmetry s přeměnou (přerušovačem – chopper zesilovač)

Pro měření extrémně malých stejnosměrných napětí (řádu **$\mu\text{V}$ až $\text{nV}$**, tzv. mikrovoltmetry a nanovoltmetry) již nestačí ani diferenční přímý zesilovač kvůli zbytkovému tepelnému driftu a $1/f$ šumu. Používá se princip **modulace a synchronní demodulace**:

```mermaid
flowchart LR
    UX["U_x (ss, μV)"] --> MOD["Modulátor<br/>(přerušovač / chopper)"]
    MOD -->|"střídavé obdélníky"| ACZ["Střídavý zesilovač<br/>(bez ss driftu)"]
    ACZ --> DEM["Fázově citlivý<br/>demodulátor"]
    DEM --> DP["Dolní propust"]
    DP --> MER["Ručkové měřidlo"]
    GEN["Řídicí generátor<br/>(např. 400 Hz)"] -.-> MOD
    GEN -.-> DEM
```

1. **Modulátor (přerušovač)** – mechanický (vibrační) nebo elektronický (MOSFET spínače) pravidelně přerušuje vstupní ss napětí $U_x$ a mění je na střídavé obdélníkové napětí s amplitudou úměrnou $U_x$.
2. **Střídavý zesilovač** s kapacitní vazbou signál silně zesílí bez jakéhokoli stejnosměrného teplotního driftu.
3. **Fázově citlivý (synchronní) demodulátor** řízený stejným generátorem převede signál zpět na stejnosměrný se zachováním původní polarity $U_x$.

### Rozšiřování měřicích rozsahů a elektrometry

- **Vstupní odporový dělič:** rozšiřuje rozsahy směrem nahoru (např. do $1000\text{ V}$) při zachování **konstantního vstupního odporu** (obvykle $10\,\text{M}\Omega$) na všech rozsazích. Nízké rozsahy (mV) se obvykle přepínají změnou zesílení (zpětné vazby) zesilovače.
- **Elektrometry:** speciální ss elektronické voltmetry s extrémně vysokým vstupním odporem ($10^{12}\text{–}10^{15}\,\Omega$, vstupní elektrometrická elektronka nebo MOSFET s ochrannou stínicí smyčkou *guard*), které umožňují měřit napětí zdrojů s obrovským vnitřním odporem, elektrický náboj a proudy až řádu femtoampérů ($\text{fA}$).

---

## Původní poznámky a schémata

![Původní poznámky – Stejnosměrné elektronické analogové voltmetry](obrazky/14-sken-01.jpg)
