# 30. Logický analyzátor

> **Téma:** Princip a blokové schéma logického analyzátoru, režimy časové (LTA) a stavové (LSA) analýzy, spouštění (triggering), dekódování protokolů a omezení měření.

## 1. Princip logického analyzátoru

**Logický analyzátor (LA)** je číslicový měřicí přístroj určený ke **současnému sledování, záznamu a vyhodnocování velkého počtu digitálních signálů** (např. adresových, datových a řídicích sběrnic mikropočítačů nebo komunikačních linek).

Na rozdíl od osciloskopu, který má obvykle jen 2–4 kanály a měří přesný analogový průběh napětí, sleduje logický analyzátor typicky **8 až 192 (i více) kanálů najednou** při vzorkovacích kmitočtech od desítek MHz až po stovky MHz či jednotky GHz. U digitálních obvodů většinou není nutné znát přesnou analogovou velikost napětí – stačí vyhodnocovat **logické úrovně (`0` / `1`) v čase** (šířky impulzů, časové posuvy mezi signály) nebo **posloupnosti logických stavů** (přenosy dat, strojové instrukce programu).

- **Jednoduché logické analyzátory** pouze zaznamenávají logické úrovně na vstupech ve zvolených okamžicích a zobrazují je v čase.
- **Složitější (pokročilé) analyzátory** navíc umožňují složité podmínky spouštění, softwarové dekódování sběrnic, výpis strojového kódu v binární/hexadecimální podobě i automatický zpětný překlad do jazyka symbolických adres (**disassembler**).

---

## 2. Blokové schéma logického analyzátoru

```text
Měřené signály                 Nastavení prahové
(8 až 192 kanálů)              úrovně (NPÚ: TTL/CMOS/ECL)
      |                                   |
      v                                   v
+-----------+      +-------------+      +---------------+      +------------------+
|  Vstupní  |----->|  Napěťové   |----->|  Vzorkovací   |----->| Akviziční paměť  |
|   sondy   |      | komparátory |      |  registr /    |      |      (FIFO)      |
+-----------+      | (NK/Schmitt)|      |    záchyt     |      +--------+---------+
                   +------+------+      +-------+-------+               |
                          |                     ^                       v
                          |                     |              +------------------+
                          v                     |              |  Řídicí jednotka |
                   +-------------+      +-------+-------+      |  a zpracování    |
                   |  Číslicový  |----->|  LSO + TRIG   |      | (dekodér, JSA)   |
                   |  komparátor |      | (INT / EXT)   |      +--------+---------+
                   |    (ČK)     |      +-------+-------+               |
                   +-------------+              ^                       v
                                                |              +------------------+
                                    +-----------+-----------+  | Zobrazovací část |
                                    |  IH (vnitřní hodiny)  |  | (displej / PC)   |
                                    |  nebo EXT CLOCK       |  +------------------+
                                    +-----------------------+
```

### Popis hlavních bloků
- **NK (napěťový komparátor – Schmittův klopný obvod):** Převádí vstupní napětí na každém kanálu na jednoznačnou logickou úroveň `0` nebo `1` porovnáním s nastaveným prahem. Hystereze Schmittova obvodu omezuje zakmitávání na pomalých či rušených hranách.
- **NPÚ (nastavení prahové úrovně):** Umožňuje přizpůsobit rozhodovací úroveň měřené logické rodině (**TTL** cca $1{,}4\text{ V}$, **CMOS** polovina napájení $V_{CC}/2$, **ECL** záporné úrovně, nebo uživatelsky nastavitelný práh).
- **Paměť FIFO (kruhová akviziční paměť):** Nepřetržitě ukládá navzorkovaná data a po zaplnění přepisuje nejstarší záznamy, dokud nenastane spouštěcí událost (*trigger*). Poté zaznamená požadovaný počet vzorků a záznam zastaví pro následnou analýzu a zobrazení.
- **ČK (číslicový komparátor):** Porovnává aktuální logickou kombinaci na vybraných vstupech s přednastavenou hodnotou (např. hledaná adresa na sběrnici či konkrétní bajt – logická funkce AND s možností `0`, `1` nebo `X` = nezáleží).
- **TRIG a LSO (logické a spouštěcí obvody):** Řídí okamžik spuštění záznamu (interní `INT` z měřených dat nebo externí `EXT` signál) a přepínají režimy analýzy (LTA / LSA).
- **IH (vnitřní hodiny):** Přesný krystalový generátor (např. $10\text{–}500\text{ MHz}$ a více) využívaný pro asynchronní časovou analýzu (LTA).
- **EXT CLOCK (vnější hodiny):** Vstup pro hodinový signál přímo ze zkoumaného obvodu (využíván při synchronní stavové analýze LSA).

---

## 3. Režimy analýzy: časová (LTA) vs. stavová (LSA)

| Vlastnost | Časová analýza (LTA – *Logic Timing Analysis*) | Stavová analýza (LSA – *Logic State Analysis*) |
| :--- | :--- | :--- |
| **Typ vzorkování** | **Asynchronní** vůči měřenému obvodu. | **Synchronní** s měřeným obvodem. |
| **Zdroj hodin** | **Vnitřní hodiny (IH)** s vysokým kmitočtem (mnohonásobně vyšší než takt měřeného obvodu). | **Externí hodiny (EXT CLOCK)** přivedené přímo z měřeného zařízení (např. CLK procesoru nebo strobovací signál RD/WR). |
| **Co se sleduje** | Přesné časové vztahy mezi signály, šířky impulzů, zpoždění, posuvy hran, krátké rušivé špičky (**glitch**). | Platné logické stavy sběrnice v okamžicích hodinových hran (tok dat, adresy, vykonávané instrukce). |
| **Typický výstup** | Časové průběhy (*waveforms*). | Tabulka stavů (BIN/HEX), výpis programu přes **disassembler (JSA)**, dekódované pakety. |
| **Využití paměti** | Rychle se zaplní (ukládají se i neměnící se stavy). | Velmi efektivní (uloží se jen 1 vzorek na každý takt měřeného obvodu). |
| **Zachycení glitche** | Ano (při dostatečně vysoké $f_s$ nebo s obvodem *glitch capture*). | Ne – změny a rušivé impulzy mezi hodinovými hranami zůstávají neviditelné. |
| **Typické použití** | Ladění řídicích signálů, hazardy v kombinační logice, časování sběrnic. | Ladění firmwaru mikropočítačů, sledování komunikace a průběhu programu. |

---

## 4. Spouštění (Triggering) a hloubka paměti

### Poloha spouštěcího bodu (Trigger Position)
Díky kruhové paměti FIFO si uživatel může přesně zvolit, kterou část děje vzhledem ke spouštěcímu bodu (**SB**) chce uchovat a zobrazit:

- **Pre-trigger (předspouštění):** V paměti zůstane uchován děj, který nastal **před** spouštěcím bodem (klíčové při hledání příčiny poruchy nebo pádu programu).
- **Post-trigger (spouštění po SB):** Záznam zachycuje především děj probíhající **po** spouštěcím bodu.
- **Delay trigger (zpožděné spouštění):** Záznam je uložen až po uplynutí nastaveného časového zpoždění nebo určitého počtu hodinových impulzů po nastání SB.

### Podmínky spouštění
Spouštěcí bod lze definovat různými podmínkami:
- **Hrana signálu** – náběžná ($\uparrow$), sestupná ($\downarrow$) nebo libovolná změna na vybraném kanálu.
- **Logická kombinace (slovo / pattern)** – shoda více kanálů se zadanou binární/hexadecimální hodnotou v číslicovém komparátoru ČK (např. adresa `0x0400` a současně `WR = 0`).
- **Sekvence událostí (víceúrovňové spouštění)** – např. „spusť záznam, pokud nastane stav A a do $10\text{ }\mu\text{s}$ po něm nenastane stav B“.
- **Časové a poruchové podmínky** – šířka impulzu kratší/delší než mez, výskyt glitche.

### Hloubka paměti
**Hloubka paměti** ($N$, počet uložených vzorků na kanál) spolu se vzorkovacím kmitočtem ($f_s$) přímo určuje maximální dobu souvislého záznamu $T_{\text{záznamu}}$:

$$T_{\text{záznamu}} = \frac{N}{f_s}$$

Při dvojnásobném vzorkovacím kmitočtu (vyšší časové rozlišení) se při stejné paměti zkrátí délka zaznamenaného časového úseku na polovinu. Moderní analyzátory proto často ukládají data **komprimovaně** (zaznamenávají jen okamžiky změn a délku trvání stavu – *RLE / transition storage*).

---

## 5. Zobrazování a dekódování protokolů

- **Indikace LED (historické jednoduché analyzátory):** Zobrazení po jednom bajtu společně s adresou v paměti.
- **Časové průběhy na displeji (8 / 16 / 32 kanálů):** Grafické zobrazení signálů pod sebou; při vyšším počtu kanálů se skupiny přepínají nebo seskupují do sběrnic (na displejích s nízkým rozlišením bývá mnoho kanálů nepřehledných).
- **LIST (tabulkový výpis):** Seznam zaznamenaných slov v **BIN**, **HEX**, **OCT** nebo **ASCII** formátu s časovými značkami.
- **JSA (disassembler):** Automatický zpětný překlad zachyceného strojového kódu na sběrnici procesoru do instrukcí jazyka symbolických adres.
- **Dekódování sériových a paralelních protokolů:** Moderní logické analyzátory (včetně USB analyzátorů připojených k PC) obsahují softwarové dekodéry pro **I²C**, **SPI**, **UART (RS-232)**, **CAN**, **1-Wire** nebo **USB** – přímo nad časovými průběhy vypisují přenesené adresy, příkazy, bajty a potvrzení ACK/NACK.

---

## 6. Chyby měření a omezení

1. **Časová kvantizace (posuvy hran):** V asynchronním režimu LTA může být poloha hrany určena jen s přesností na jednu vzorkovací periodu $T_s = \frac{1}{f_s}$ (chyba polohy hrany až $\pm T_s$).
2. **Glitch (krátké rušivé impulzy):** Velmi úzký impulz kratší než vzorkovací perioda $T_s$ může nastat mezi dvěma vzorky a analyzátor jej nezachytí (pokud nemá speciální záchytný obvod *glitch detector*).
3. **Zkreslení při nevhodné prahové úrovni nebo výběru části průběhu:** Špatně zvolený práh NPÚ posune okamžik překlopení pomalých hran, případně zkreslí vyhodnocení zarušeného signálu; kapacita sond může ovlivnit rychlý obvod.

---

## 7. Srovnání logického analyzátoru a osciloskopu

| Kritérium | Logický analyzátor (LA) | Digitální osciloskop (DSO) |
| :--- | :--- | :--- |
| **Počet kanálů** | Velký (8, 16, 32 až 192+ kanálů). | Malý (obvykle 2 nebo 4 kanály). |
| **Měřená veličina** | Pouze digitální logické úrovně (`0` / `1` – 1bitové rozlišení na kanál). | Přesný analogový tvar napětí (8–12bitový A/D převodník). |
| **Odhalení analogových chyb** | Nevidí překmity, pomalou strmost hran, přeslechy ani šum pod prahem. | Výborný pro analýzu integrity signálu, překmitů, rušení a analogových obvodů. |
| **Spouštění (Trigger)** | Komplexní logické kombinace slov, sekvence stavů, adresy sběrnice. | Primárně hrany, napěťové úrovně, šířka impulzu (u MSO i jednodušší sběrnicové triggery). |
| **Typické využití** | Ladění mikroprocesorových sběrnic, digitálních automatů a protokolů (I²C, SPI, UART). | Měření analogových obvodů, spínaných zdrojů, kvality signálu a vf techniky. |

*(Pozn.: Existují i kombinované přístroje **MSO** – Mixed Signal Oscilloscope – spojující např. 4 analogové kanály osciloskopu a 16 digitálních kanálů logického analyzátoru na společné časové základně.)*
