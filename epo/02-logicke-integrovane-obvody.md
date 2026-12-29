# 2. Logické integrované obvody

> **Téma:** Základní parametry logických integrovaných obvodů a princip, zapojení hradel, řady a srovnání hlavních logických rodin – TTL, DTL, ECL a CMOS.

Logické integrované obvody (LIO) představují základní stavební kameny číslicové techniky a počítačů. Podle použité polovodičové technologie se dělí do dvou hlavních skupin:

- **Bipolární logické obvody** – založené na bipolárních tranzistorech (např. RTL, DTL, **TTL**, **ECL**).
- **Unipolární logické obvody** – založené na unipolárních tranzistorech řízených polem MOSFET (PMOS, NMOS, **CMOS**).

---

## 1. Základní pojmy a parametry logických obvodů

### Kladná a záporná logika
- **Kladná logika:** Vyšší napěťové úrovni (H – *High*) je přiřazena logická `1`, nižší napěťové úrovni (L – *Low*) logická `0`.
- **Záporná logika:** Logické úrovně jsou prohozené – úrovni L odpovídá logická `1` a úrovni H logická `0`.

### Klíčové elektrické parametry
- **Napájecí napětí ($U_{CC}$ / $U_{DD}$):** Rozsah napětí, ve kterém obvod spolehlivě pracuje.
- **Logické úrovně a zakázané pásmo:** Napěťové intervaly definující spolehlivé rozpoznání logické `0` ($U_{IL}$, $U_{OL}$) a logické `1` ($U_{IH}$, $U_{OH}$). Napětí mezi $U_{IL}$ a $U_{IH}$ leží v tzv. **zakázaném pásmu**, pro které není logický stav výstupu definován.
- **Šumová imunita (odolnost proti rušení):** Maximální rušivé napětí, které ještě nezpůsobí nesprávné překlopení dalšího hradla:
  - pro úroveň L: $\Delta U_L = U_{IL\max} - U_{OL\max}$,
  - pro úroveň H: $\Delta U_H = U_{OH\min} - U_{IH\min}$.
- **Doba zpoždění ($t_{pd}$):** Průměrný čas mezi změnou signálu na vstupu a odpovídající změnou na výstupu hradla (řádově nanosekundy).
- **Ztrátový výkon (příkon $P$):** Výkon spotřebovaný jedním hradlem (statický v klidu a dynamický při přepínání). Součin $P \cdot t_{pd}$ (v pJ) vyjadřuje energetickou efektivitu technologie.
- **Logický zisk (Fan-Out / zatížitelnost):** Maximální počet vstupů hradel téže řady, které lze spolehlivě připojit na jeden výstup hradla.

---

## 2. TTL – tranzistorově-tranzistorová logika

**TTL** (*Transistor-Transistor Logic*) byla dlouhou dobu nejrozšířenější bipolární logickou technologií.

### Základní vlastnosti
- Jejím základním stavebním prvkem je **bipolární tranzistor** (vstupní i výstupní obvody jsou tvořeny tranzistory).
- Jedná se o rychlou, ale oproti CMOS energeticky náročnější technologii – nevýhodou je vyšší spotřeba elektrické energie a z toho vyplývající větší zahřívání obvodů.
- **Napájecí napětí:** stabilizovaných $+5\text{ V} \pm 5\,\%$ ($4{,}75\text{ V}$ až $5{,}25\text{ V}$).
- **Logické úrovně (kladná logika):**
  - **Vstupní log. `0`:** $0$ až $0{,}8\text{ V}$ ($U_{OL} \le 0{,}4\text{ V}$),
  - **Zakázané pásmo:** $0{,}8\text{ V}$ až $2{,}0\text{ V}$,
  - **Vstupní log. `1`:** $2{,}0$ až $5{,}0\text{ V}$ ($U_{OH} \ge 2{,}4\text{ V}$).
- **Šumová imunita:** minimálně $0{,}4\text{ V}$.
- **Základním hradlem** technologie TTL je hradlo **NAND**.

### Zapojení a princip základního hradla TTL NAND

Standardní dvouvstupové hradlo TTL NAND (např. 1/4 IO `7400`) se skládá ze tří funkčních stupňů:

```text
                       +5 V (Ucc)
              +------------+------------+
              |            |            |
             [R1]         [R2]         [R4]
             4 kΩ        1,6 kΩ        130 Ω
              |            |            |
              |            +----------> B  (T3 - horní výstupní)
              |            |          / C
         +----+            |         |
         |    |           [C]        |  E
         |  B |           /          +---+
   A ----+-> E1   (T1)   B (T2)          |
         |    |  C ----->|              [D]  (posuvná dioda ~0,7 V)
   B ----+-> E2          \               |
                          E              +-----> Y (výstup)
                          |              |
                          +--------+     | C
                          |        |    /
                         [R3]      +-> B  (T4 - dolní výstupní)
                         1 kΩ           \
                          |              E
                         GND            GND
```

1. **Vstupní stupeň – multiemitorový tranzistor $T_1$:**
   - Zajišťuje logickou funkci **AND**. Každý vstup hradla ($A, B$) je připojen k jednomu emitoru tranzistoru $T_1$.
2. **Fázový invertor (rozbočovač) – tranzistor $T_2$:**
   - Generuje dva protifázové řídicí signály (z kolektoru pro $T_3$ a z emitoru pro $T_4$), čímž řídí výstupní stupeň.
3. **Dvojčinný výstupní stupeň (*totem-pole*) – tranzistory $T_3, T_4$ a dioda $D$:**
   - Poskytuje nízkou výstupní impedanci v obou logických stavech (rychlé nabíjení i vybíjení parazitních kapacit zátěže).
   - **Dioda $D$** zvyšuje prahové napětí pro otevření $T_3$ o cca $0{,}7\text{ V}$ a zaručuje, že při sepnutém $T_4$ zůstane $T_3$ spolehlivě uzavřen. Rezistor $R_4$ omezuje proudovou špičku při přepínání.

**Činnost obvodu:**
- **Alespoň jeden vstup je v log. `0` ($0\text{ V}$):** Proud z $+5\text{ V}$ přes $R_1$ teče přechodem báze–emitor $T_1$ do uzemněného vstupu. Kolektor $T_1$ je stažen k nízkému napětí $\Rightarrow$ $T_2$ je uzavřen $\Rightarrow$ $T_4$ je uzavřen, zatímco báze $T_3$ dostává proud přes $R_2$, takže $T_3$ je otevřen $\Rightarrow$ na výstupu $Y$ je **log. `1`** (cca $3{,}4\text{ V}$).
- **Všechny vstupy jsou v log. `1` ($+5\text{ V}$):** Přechody báze–emitor $T_1$ jsou závěrně polarizovány. Proud přes $R_1$ teče přechodem báze–kolektor $T_1$ (v inverzním režimu) do báze $T_2$ $\Rightarrow$ $T_2$ se otevře $\Rightarrow$ otevře se $T_4$ a současně pokles kolektorového napětí $T_2$ uzavře $T_3$ $\Rightarrow$ výstup $Y$ je přes saturovaný $T_4$ spojen k zemi, tj. **log. `0`** (cca $0{,}2\text{ V}$).

> **Poznámka:** Nezapojený (volný) vstup hradla TTL se chová jako **logická `1`** (neodebírá proud z emitoru $T_1$). V praxi se však nepoužité vstupy nenechávají volné kvůli rušení – připojují se na $+5\text{ V}$ (přes rezistor cca $1\text{ k}\Omega$) nebo ke stávajícímu vstupu.

### Řady obvodů TTL a kompatibilní řady CMOS

| Řada | Význam | Typické zpoždění $t_{pd}$ | Příkon / hradlo | Poznámka |
| :--- | :--- | :---: | :---: | :--- |
| **74xx** | Standardní TTL | 10 ns | 10 mW | Původní řada (např. `7400`) |
| **74Lxx** | Low-Power TTL | 33 ns | 1 mW | Nízkopříkonová, pomalá (zastaralá) |
| **74Sxx** | Schottky TTL | 3 ns | 19 mW | Schottkyho diody brání hluboké saturaci |
| **74LSxx** | Low-Power Schottky | 9 ns | 2 mW | Nejrozšířenější bipolární řada TTL |
| **74ALS / 74F** | Advanced LS / Fast | 3–4 ns | 1–5 mW | Modernější rychlé bipolární řady |
| **74HCxx** | High-Speed CMOS | 8–10 ns | $< 0{,}01\text{ mW}$ (stat.) | CMOS s vývody dle 74xx, úrovně CMOS (2–6 V) |
| **74HCTxx** | High-Speed CMOS (TTL vstup) | 8–10 ns | $< 0{,}01\text{ mW}$ (stat.) | CMOS s přímou kompatibilitou na úrovně TTL (5 V) |

*(Komerční řada `74xx` pracuje v rozsahu $0\text{ °C}$ až $+70\text{ °C}$, vojenská řada `54xx` v rozsahu $-55\text{ °C}$ až $+125\text{ °C}$.)*

### Speciální typy výstupů TTL

1. **Výstup s otevřeným kolektorem (Open Collector – OC):**
   - Chybí horní tranzistor $T_3$, dioda $D$ a rezistor $R_4$; vyveden je pouze kolektor dolního tranzistoru $T_4$ (např. `7401`, `7403`, `7406`).
   - Vyžaduje externí zatěžovací (**pull-up**) rezistor připojený k napájecímu napětí (může být i vyšší než $5\text{ V}$, např. pro spínání relé nebo LED).
   - Umožňuje přímo spojovat výstupy více hradel k sobě – vzniká tzv. **drátový součin (wired-AND)**: stačí jediný sepnutý tranzistor a sběrnice spadne do log. `0` (princip sběrnice I²C).
2. **Třístavový výstup (Tri-State – TS):**
   - Rozšířen o řídicí vstup povolení výstupu (**OE** – *Output Enable*).
   - Kromě stavů **log. `0`** a **log. `1`** umí přejít do **třetího stavu – vysoké impedance (Hi-Z)**, kdy jsou oba výstupní tranzistory $T_3$ i $T_4$ uzavřeny a obvod je elektricky odpojen od linky.
   - Nezbytné pro připojení více obvodů (pamětí, registrů, periferií) na **společnou sběrnici** bez vzniku zkratu.

---

## 3. DTL – diodově-tranzistorová logika

**DTL** (*Diode-Transistor Logic*) je starší bipolární předchůdce technologie TTL.

- Vstupní logickou funkci **AND** tvoří diodová síť a rezistor; výstupní invertor tvoří **bipolární tranzistor** pracující jako spínač.
- **Základním hradlem** je hradlo **NAND**.
- **Napájecí napětí:** $+5\text{ V}$, doba zpoždění $10$ až $30\text{ ns}$.
- **Princip:** Mezi diodovým vstupem a bází spínacího tranzistoru jsou sériově zapojeny posuvné diody ($D_S$), které zvyšují prahové napětí báze.
- **Průmyslová varianta (HTL / LSL):** Koncepce systému skýtá možnost nahradit posuvnou diodu $D_S$ **Zenerovou diodou** (při napájení $12\text{ V}$ až $15\text{ V}$) a získat tak systém s **extrémně vysokou šumovou imunitou** (až několik voltů) vhodný pro silně zarušené průmyslové prostředí.

---

## 4. ECL – emitorově vázaná logika

**ECL** (*Emitter-Coupled Logic*) je bipolární technologie navržená pro **maximální rychlost přepínání**.

- **Základním hradlem** je hradlo **OR/NOR** (současně poskytuje přímý i negovaný výstup).
- **Princip vysoké rychlosti:** Tranzistory jsou zapojeny jako **diferenční (rozdílový) zesilovač** (proudový přepínač) se společným emitorem. Tranzistory **nikdy nepřecházejí do saturace**, pracují pouze v aktivní lineární oblasti – odpadá tak zpoždění dané vybíjením náboje z báze saturovaného tranzistoru.
- Napájecí napětí bývá záporné ($U_{EE} = -5{,}2\text{ V}$), logické úrovně mají velmi malý napěťový zdvih (cca $0{,}8\text{ V}$: log. `0` $\approx -1{,}75\text{ V}$, log. `1` $\approx -0{,}9\text{ V}$).
- Doba zpoždění dosahuje řádu **$0{,}5$ až $2\text{ ns}$** (pracovní kmitočty v jednotkách GHz).
- Největší přínos rychlosti ECL se uplatní při vyšší integraci na jednom čipu, kde jsou délky propojení v řádu setin milimetru. Historicky se používala např. pro rychlé zápisníkové paměti ALU velkých počítačů (např. 256bitová ECL paměť s vybavovací dobou 25 ns), superpočítače Cray a vysokofrekvenční měřicí a telekomunikační techniku.
- **Nevýhody:** Vysoká a téměř konstantní spotřeba elektrické energie (vysoké zahřívání), nízká šumová imunita, nutnost impedančního přizpůsobení vedení a vyšší cena.

---

## 5. CMOS – komplementární unipolární logika

**CMOS** (*Complementary Metal-Oxide-Semiconductor*) je dnes naprosto dominantní technologií pro výrobu složitých číslicových integrovaných obvodů, mikroprocesorů i velkokapacitních pamětí.

### Základní vlastnosti
- Využívá **unipolární tranzistory MOSFET** řízené elektrickým polem, vždy v **komplementárních dvojicích** (tranzistor s kanálem P + tranzistor s kanálem N).
- **Široký rozsah napájecího napětí:** klasická řada `4000` pracuje od **$3\text{ V}$ do $15\text{ V}$** (až $18\text{ V}$), řada `74HC` od $2\text{ V}$ do $6\text{ V}$, moderní procesory $0{,}8\text{ V}$ až $3{,}3\text{ V}$.
- **Minimální klidová spotřeba:** V ustáleném (statickém) stavu je vždy jeden z tranzistorů dvojice uzavřen, takže obvodem neprotéká téměř žádný klidový proud (pouze svodový proud v řádu nA). Energie se spotřebovává prakticky **jen při přepínání** (nabíjení a vybíjení vstupních a parazitních kapacit):
  $$P_{\text{dyn}} \approx C_L \cdot U_{DD}^2 \cdot f$$
- **Vysoká šumová imunita:** Překlápěcí práh leží přibližně v polovině napájecího napětí ($\approx 0{,}5\,U_{DD}$), log. `0` je do $30\,\%\,U_{DD}$ a log. `1` nad $70\,\%\,U_{DD}$.
- **Vysoký logický zisk (Fan-Out):** Vstupy MOSFET jsou izolovány vrstvou $\text{SiO}_2$ a mají extrémně vysoký vstupní odpor ($> 10^{12}\,\Omega$). Zatížitelnost je omezena hlavně kapacitou vstupů při vyšších frekvencích.
- **Citlivost na elektrostatický výboj (ESD):** Tenká izolační vrstva hradla (Gate) může být snadno proražena statickou elektřinou – obvody proto obsahují vstupní ochranné diody a vyžadují antistatickou manipulaci. Nepoužité vstupy CMOS se **nesmí nechávat nezapojené** (mohly by se nabít do zakázaného pásma a otevřít oba tranzistory současně).
- **Kompatibilita s TTL:** Obvody řady `74HCT` a `74ACT` mají upravené vstupní prahy tak, aby byly plně kompatibilní s napěťovými úrovněmi TTL.

### Zapojení hradel CMOS

#### CMOS invertor (NOT)

```text
          +Udd
            |
           [S]
        +--|← P-MOS (T1)
        |  [D]
   X ---+---+---> Y = X̄
        |  [D]
        +--|→ N-MOS (T2)
           [S]
            |
           GND
```

- Pokud je na vstupu $X = 0$ ($0\text{ V}$): P-MOS ($T_1$) je **sepnutý**, N-MOS ($T_2$) je **rozepnutý** $\Rightarrow$ výstup $Y$ je připojen k $+U_{DD}$ (**log. `1`**).
- Pokud je na vstupu $X = 1$ ($+U_{DD}$): P-MOS ($T_1$) je **rozepnutý**, N-MOS ($T_2$) je **sepnutý** $\Rightarrow$ výstup $Y$ je spojen s GND (**log. `0`**).

#### Dvouvstupové hradlo CMOS NAND

- Horní síť tvoří **dva P-MOS tranzistory zapojené paralelně** (stačí jedna `0` na vstupu a výstup se připojí k $+U_{DD} \Rightarrow Y = 1$).
- Dolní síť tvoří **dva N-MOS tranzistory zapojené sériově** (výstup spadne k GND $\Rightarrow Y = 0$ pouze tehdy, jsou-li **oba** vstupy v log. `1`).

```text
             +Udd
          +--------+
          |        |
     A --[P1]    [P2]-- B     (P-MOS paralelně)
          |        |
          +---+----+-----> Y = (A · B)̄
              |
         A --[N1]
              |               (N-MOS sériově)
         B --[N2]
              |
             GND
```

*(U hradla CMOS NOR je topologie přesně opačná: dva P-MOS tranzistory v sérii nahoře a dva N-MOS tranzistory paralelně dole.)*

---

## 6. Srovnávací tabulka logických technologií

| Parametr | DTL | TTL (`74xx`) | TTL (`74LSxx`) | ECL (`10K/100K`) | CMOS (`4000`) | CMOS (`74HC/HCT`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Typ tranzistorů** | Bipolární + diody | Bipolární | Bipolární (Schottky) | Bipolární (nesaturované) | Unipolární (MOSFET) | Unipolární (MOSFET) |
| **Základní hradlo** | NAND | NAND | NAND | OR / NOR | NAND / NOR / NOT | NAND / NOR / NOT |
| **Napájecí napětí** | $+5\text{ V}$ | $+5\text{ V} \pm 5\,\%$ | $+5\text{ V} \pm 5\,\%$ | $-5{,}2\text{ V}$ | $+3\text{ V}$ až $+15\text{ V}$ | $+2\text{ V}$ až $+6\text{ V}$ (`HCT`: $+5\text{ V}$) |
| **Log. `0` (vstup $U_{IL}$)** | $\le 0{,}8\text{ V}$ | $0$ až $0{,}8\text{ V}$ | $0$ až $0{,}8\text{ V}$ | $\approx -1{,}75\text{ V}$ | $\le 0{,}3\,U_{DD}$ | $\le 0{,}3\,U_{DD}$ (`HCT`: $\le 0{,}8\text{ V}$) |
| **Log. `1` (vstup $U_{IH}$)** | $\ge 2{,}0\text{ V}$ | $2{,}0$ až $5{,}0\text{ V}$ | $2{,}0$ až $5{,}0\text{ V}$ | $\approx -0{,}9\text{ V}$ | $\ge 0{,}7\,U_{DD}$ | $\ge 0{,}7\,U_{DD}$ (`HCT`: $\ge 2{,}0\text{ V}$) |
| **Šumová imunita** | cca $0{,}5\text{ V}$ (HTL $> 4\text{ V}$) | $0{,}4\text{ V}$ | $0{,}4\text{ V}$ | $0{,}15$–$0{,}25\text{ V}$ | vysoká ($\sim 0{,}3\,U_{DD}$) | vysoká (`HC`), $0{,}4\text{ V}$ (`HCT`) |
| **Zpoždění $t_{pd}$** | $10$–$30\text{ ns}$ | $10\text{ ns}$ | $9\text{ ns}$ | $0{,}5$–$2\text{ ns}$ | $50$–$100\text{ ns}$ (při 5 V) | $8$–$10\text{ ns}$ |
| **Příkon / hradlo (stat.)** | $8$–$12\text{ mW}$ | $10\text{ mW}$ | $2\text{ mW}$ | $25$–$60\text{ mW}$ | $< 1\,\mu\text{W}$ | $< 1\,\mu\text{W}$ |
| **Logický zisk (Fan-Out)** | 8 | 10 | 20 | 25 | $> 50$ (omezeno $f$) | $> 50$ (omezeno $f$) |
| **Hlavní využití** | Historické, průmysl (HTL) | Historická diskrétní logika | Běžná lepidlová logika | VF technika, superpočítače | Bateriové a pomalé obvody | Moderní logika, procesory, paměti |
