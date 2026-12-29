# 9. Přerušení v mikropočítači

> **Téma:** Zdroje a rozdělení přerušení (hardwarová, softwarová, maskovatelná, NMI), průběh obsluhy přerušení a tabulka vektorů, řadič přerušení (8259 PIC) a srovnání metod Polling, IRQ a DMA.

**Přerušení (*Interrupt*)** je mechanismus, který umožňuje procesoru na základě vnějšího nebo vnitřního signálu **okamžitě pozastavit právě vykonávaný hlavní program**, přejít na vykonání speciálního obslužného podprogramu (**ISR** – *Interrupt Service Routine*) a po jeho dokončení se plynule vrátit zpět k přerušenému programu a pokračovat v jeho běhu.

Díky přerušení nemusí procesor neustále ztrácet čas opakovaným dotazováním periferních zařízení, zda jsou připravena, ale reaguje na události až ve chvíli, kdy skutečně nastanou.

---

## 1. Zdroje a rozdělení přerušení

### Podle původu signálu
1. **Vnější signály (hardwarové přerušení – IRQ):**
   - Žádosti periferních zařízení (příjem/vysílání dat, stisk klávesy, dokončení převodu A/D převodníku, připravenost disku).
   - Zásah uživatele nebo porucha napájení.
   - Například u mikrokontroléru **8051** mohou být vnější přerušení `INT0` a `INT1` vyvolána buď **nízkou logickou úrovní (`log. 0`)**, nebo **sestupnou hranou (`1 → 0`)**.
2. **Vnitřní signály:**
   - **Vnitřní periferie MCU:** naplnění/přetečení časovacího obvodu (`TF0`, `TF1`), dokončení příjmu (`RI`) nebo vysílání (`TI`) sériového kanálu UART.
   - **Výjimky a chyby procesoru (*Exceptions / Traps*):**
     - chyba operace (neplatný operační kód instrukce),
     - chyba adresování (přístup do zakázané paměti, výpadek stránky),
     - chyba operandů nebo výsledků (dělení nulou, aritmetické přetečení – příznakové bity).

### Systematické rozdělení přerušení
- **Hardwarová přerušení (IRQ):** Vyvolána asynchronně elektrickým signálem z hardwaru. Dělí se na:
  - **Maskovatelná (`INTR` / `IRQ`):** Programátor je může softwarově zakázat (zamaskovat) nebo povolit (např. při provádění časově kritické operace instrukcemi `CLI`/`STI` u x86 nebo bitem `EA` u 8051).
  - **Nemaskovatelná (`NMI` – *Non-Maskable Interrupt*):** Mají nejvyšší prioritu a **nelze je programově zakázat**. Používají se pro havarijní stavy (výpadek napájení, chyba parity paměti RAM, *watchdog*).
- **Softwarová přerušení (`SWI` / `INT n`):** Vyvolána synchronně přímo strojovou instrukcí v programu (např. `INT 21h` v MS-DOS, systémová volání jádra operačního systému, služby BIOSu).
- **Výjimky a trapy (*Exceptions / Traps*):** Synchronní vnitřní přerušení způsobená samotným během instrukce (dělení nulou, breakpoint v debuggeru, krokování programu).

---

## 2. Kompletní průběh obsluhy přerušení

Každé přerušení má přiřazen svůj **vektor přerušení** – předem definovanou adresu v paměti (nebo záznam v tabulce vektorů přerušení **IVT**), odkud začíná příslušná obslužná rutina **ISR**.

```mermaid
flowchart TD
    A["Běh hlavního programu"] --> B["Příchod žádosti o přerušení (IRQ)"]
    B --> C{"Je přerušení povoleno a má vyšší prioritu?"}
    C -- Ne --> A
    C -- Ano --> D["1. Dokončení právě rozpracované instrukce"]
    D --> E["2. Uložení návratové adresy PC (a příznaků) na zásobník"]
    E --> F["3. Zjištění adresy obsluhy z vektoru přerušení"]
    F --> G["4. Skok na ISR – uložení pracovních registrů a obsluha události"]
    G --> H["5. Obnova registrů a návrat instrukcí RETI / IRET"]
    H --> I["6. Obnovení PC ze zásobníku a pokračování hlavního programu"]
```

### Detailní kroky obsluhy
1. **Žádost a vyhodnocení:** Periferie nebo vnitřní zdroj aktivuje příznak žádosti o přerušení. Procesor v každém strojovém cyklu testuje žádosti.
2. **Dokončení aktuální instrukce:** Procesor vždy dokončí právě rozpracovanou strojovou instrukci, aby zůstal vnitřní stav konzistentní.
3. **Uložení kontextu na zásobník (*Stack*):** Procesor automaticky uloží aktuální hodnotu čítače instrukcí **`PC`** (u x86 také registr příznaků `FLAGS` a `CS`) na zásobník. Obslužná rutina si navíc na svém začátku instrukcemi `PUSH` uloží pracovní registry (`A`, `PSW`, `R0`...), které bude měnit.
4. **Skok podle vektoru přerušení:** Do `PC` se načte adresa příslušného vektoru přerušení (příp. se vyčte adresa z tabulky vektorů IVT). Současně se zabrání tomu, aby totéž přerušení (nebo přerušení nižší priority) ihned znovu přerušilo právě spuštěnou obsluhu.
5. **Vykonání obslužné rutiny (ISR):** Program obslouží zdroj přerušení (např. přečte přijatý znak z UARTu, obslouží časovač), vynuluje příznak žádosti (pokud se nenuluje automaticky) a obnoví uložené pracovní registry instrukcemi `POP`.
6. **Návrat z přerušení (`RETI` / `IRET`):** Speciální návratová instrukce vyzvedne uloženou návratovou adresu `PC` ze zásobníku a zároveň **signalizuje řadiči přerušení konec obsluhy** (znovu povolí přerušení stejné či nižší priority). Hlavní program pokračuje přesně od místa, kde byl přerušen.

---

## 3. Řadič přerušení a prioritizace

**Řadič přerušení** eviduje aktivní žádosti o přerušení, umožňuje jejich povolování/zakazování (maskování) a rozhoduje o **prioritě** – tedy které přerušení je důležitější a bude obslouženo dříve, případně může přerušit právě probíhající obsluhu přerušení nižší priority (tzv. **vnořené přerušení**).

### Přerušovací systém mikrokontroléru Intel 8051
Řízení přerušení zajišťují speciální funkční registry (**SFR** – *Special Function Registers*):
- **`IE` (*Interrupt Enable*, `A8h`):** Globální povolení přerušení (bit `EA`) a individuální povolení/zákaz jednotlivých zdrojů (`EX0`, `ET0`, `EX1`, `ET1`, `ES`).
- **`IP` (*Interrupt Priority*, `B8h`):** Nastavení dvou úrovní priority (nízká `0` / vysoká `1`) pro každý zdroj.
- **`TCON` (spodní polovina `IT0`, `IE0`, `IT1`, `IE1`):** Nastavení způsobu spouštění vnějších přerušení `INT0`/`INT1` (úrovní vs. sestupnou hranou) a jejich příznaky.

#### Podmínky pro zahájení obsluhy přerušení u 8051
Procesor vyhodnocuje žádosti v každém strojovém cyklu. Aby v následujícím cyklu zahájil obsluhu přerušení, musí být současně splněny tyto podmínky:
1. Přerušení musí být **povoleno** (globálně `EA = 1` i individuálně pro daný zdroj).
2. Právě zpracovávaná instrukce musí být ve svém **posledním strojovém cyklu**.
3. Právě zpracovávaná instrukce **není `RET`, `RETI`** ani instrukce zapisující do registrů **`IE` nebo `IP`** (po těchto instrukcích se vždy vykoná ještě alespoň jedna další instrukce).
4. Nesmí právě probíhat obsluha přerušení **vyšší nebo stejné úrovně priority**.

#### Tabulka vektorů přerušení u 8051 (seřazeno podle výchozí priority)

| Zdroj přerušení | Význam | Adresa vektoru |
| :--- | :--- | :---: |
| **`INT0`** | Vnější přerušení 0 (`P3.2`) | `0003h` |
| **`TF0`** | Přetečení časovače/čítače 0 | `000Bh` |
| **`INT1`** | Vnější přerušení 1 (`P3.3`) | `0013h` |
| **`TF1`** | Přetečení časovače/čítače 1 | `001Bh` |
| **`RI` / `TI`** | Sériový kanál UART (příjem / vysílání) | `0023h` |

### Programovatelný řadič přerušení Intel `8259A` (PIC)
U mikroprocesorů s jediným maskovatelným vstupem přerušení (`INTR`, např. 8080, 8085, 8086/PC) se používá externí obvod **`8259A`**:
- Sdružuje **8 přerušovacích vstupů `IR0`–`IR7`** (v kaskádě Master + Slave až 64 vstupů; v PC/AT dva čipy `8259A` = 15 IRQ).
- Obsahuje 3 klíčové registry: **`IRR`** (čekající žádosti), **`IMR`** (maska zákazu) a **`ISR`** (právě obsluhovaná přerušení).
- Podporuje pevnou i rotující prioritu. Po potvrzení ze strany CPU ($\overline{\text{INTA}}$) vloží `8259A` na datovou sběrnici **číslo vektoru**, podle něhož CPU vyhledá adresu ISR v tabulce vektorů přerušení (IVT). Na konci rutiny ISR mu CPU pošle příkaz **EOI** (*End of Interrupt*).

---

## 4. Porovnání: dotazování (Polling) vs. přerušení vs. DMA

| Kritérium | Dotazování (*Polling*) | Přerušení (*Interrupt*) | Přímý přístup do paměti (*DMA*) |
| :--- | :--- | :--- | :--- |
| **Princip** | CPU v cyklu opakovaně testuje stavový bit periferie | Periferie sama upozorní CPU signálem IRQ; CPU provede ISR | Řadič DMAC přenáší bloky dat přímo mezi periferií a RAM bez CPU |
| **Vytížení CPU** | Velmi vysoké (CPU aktivně čeká) | Nízké (CPU pracuje jen při události) | Minimální (CPU jen nastaví přenos a obslouží IRQ na konci) |
| **Doba odezvy (latence)** | Závisí na délce hlavní smyčky (horší) | Velmi rychlá a předvídatelná | Nejvyšší datová propustnost pro bloky |
| **Hardwarová složitost** | Minimální | Střední (řadič přerušení, zásobník) | Vyšší (DMA řadič, arbitráž sběrnice) |
| **Typické použití** | Jednoduché MCU aplikace, velmi rychlé krátké operace | Klávesnice, myš, časovače, UART, tlačítka | Pevné disky, SSD, síťové karty, grafika, zvuk |
