# 11. Paměti v počítačích

> **Téma:** Hierarchie a rozdělení pamětí, polovodičové paměti RAM (SRAM, DRAM, SDRAM, DDR), nevolatilní paměti ROM/PROM/EPROM/EEPROM/Flash a základní parametry a organizace pamětí.

**Paměť** je klíčová součást počítače určená k uchovávání programů (instrukcí) a zpracovávaných dat v binární formě. Protože neexistuje jediná ideální paměť, která by byla současně extrémně rychlá, levná, energeticky nezávislá a měla obrovskou kapacitu, používají počítače **paměťovou hierarchii**.

---

## 1. Hierarchie pamětí

Směrem od vrcholu pyramidy dolů **klesá rychlost i cena za 1 bit**, zatímco **roste kapacita**:

```text
                      /\
                     /  \        1. Registry CPU (desítky–stovky B, < 1 ns)
                    /----\
                   /      \      2. Cache L1 / L2 / L3 (SRAM, kB–desítky MB, 1–15 ns)
                  /--------\
                 /          \    3. Operační paměť RAM (DRAM, GB–TB, desítky ns)
                /------------\
               /              \  4. Vnější / sekundární paměti (SSD, HDD, GB–desítky TB, µs–ms)
              /----------------\
             /                  \ 5. Archivační paměti (optické disky, pásky, s–min)
            /____________________\
```

### Základní členění pamětí v počítači
- **Lokální paměti (součást mikroprocesoru):**
  - **Střadač (akumulátor)** – základní pracovní registr pro aritmetické a logické operace.
  - **Registry** – velmi malé, ale nejrychlejší paměti přímo uvnitř jádra CPU pro dočasné uložení operandů, adres a stavů.
  - **Cache (vyrovnávací paměť)** – velmi rychlá polovodičová paměť (SRAM) vložená mezi jádro CPU a pomalejší operační paměť RAM. Uchovává nejčastěji používaná data a instrukce (využívá princip lokality).
- **Operační (hlavní) paměti:** Tvořeny polovodičovými pamětmi (RAM a ROM/Flash pro BIOS/UEFI); CPU k nim přistupuje přímo po adresové sběrnici.
- **Velkokapacitní (vnější) paměti:** Energeticky nezávislé paměti pro dlouhodobé uchování dat a programů (SSD, pevné disky HDD, paměťové karty, optické disky).

---

## 2. Systematické dělení pamětí

1. **Podle energetické závislosti:**
   - **Energeticky závislé (volatilní):** Po odpojení napájení se obsah ztratí (`SRAM`, `DRAM`).
   - **Energeticky nezávislé (nevolatilní):** Uchovají obsah i bez napájení (`ROM`, `PROM`, `EPROM`, `EEPROM`, `Flash`, `HDD`, `SSD`).
2. **Podle možnosti změny obsahu:**
   - **RWM (často označované jako RAM):** Pro čtení i zápis za provozu.
   - **ROM (*Read-Only Memory*):** Určené primárně pro čtení (zápis u výrobce nebo speciálním postupem).
3. **Podle způsobu přístupu k datům:**
   - **Přímý / libovolný přístup (RAM – *Random Access Memory*):** Doba přístupu nezávisí na poloze buňky (polovodičové paměti).
   - **Sekvenční přístup (SAM):** Data se čtou postupně za sebou (magnetická páska, posuvný registr).
   - **Asociativní přístup (CAM):** Vyhledávání podle obsahu místo adresy (řadiče cache, tabulky TLB, síťové switche).
4. **Podle fyzikálního principu:** polovodičové, magnetické (HDD, pásky), optické (CD/DVD/Blu-ray).

---

## 3. Polovodičové paměti RAM (RWM)

### 1. Statická paměť – SRAM (*Static RAM*)
- Uchovává informaci po celou dobu připojení napájecího napětí bez nutnosti obnovování; po vypnutí napájení data zaniknou.
- **Princip paměťové buňky:** Každý bit je uložen v **bistabilním klopném obvodu (BKO)** tvořeném křížově zapojenými invertory. V běžné CMOS technologii má jedna buňka **6 tranzistorů (6T buňka)** – 4 tranzistory tvoří vlastní BKO (2 invertory) a 2 přístupové tranzistory slouží pro připojení buňky k bitovým vodičům při čtení a zápisu. *(Historické bipolární či víceportové buňky využívaly až 8–10 tranzistorů.)*
- **Vlastnosti:** Velmi krátká přístupová doba (**$1$ až $10\text{ ns}$**), jednoduché řízení (nepotřebuje refresh), nízká spotřeba v klidu (CMOS), ale **velká plocha buňky na čipu** $\Rightarrow$ nižší kapacita a vysoká cena za MB.
- **Použití:** Vyrovnávací paměti **L1/L2/L3 Cache** procesorů, vnitřní RAM jednočipových mikropočítačů, zálohovaná CMOS RAM (BIOS/RTC).

### 2. Dynamická paměť – DRAM (*Dynamic RAM*)
- **Princip paměťové buňky (1T1C):** Každý bit je uložen jako **elektrický náboj na miniaturním kondenzátoru** (kapacita v řádu desítek $\text{fF}$ až $0{,}1\text{ pF}$), který se připojuje na bitovou linku přes jediný unipolární tranzistor **MOSFET**.
- **Problém vybíjení a Refresh:** Kapacita kondenzátoru je extrémně malá a polovodič není dokonalý izolant (dochází ke svodovým proudům přes přechod tranzistoru do substrátu), takže se náboj postupně vybíjí i při připojeném napájení. Proto je nutné periodicky provádět tzv. **refresh (obnovování/oživování)** – každých několik milisekund (typicky v intervalu $1$ až $64\text{ ms}$ pro celou paměť) se postupně přečtou všechny řádky a náboj se znovu dobije. Také samotné čtení buňky DRAM je **destruktivní** a řadič musí přečtenou hodnotu ihned zapsat zpět.
- **Vlastnosti:** Značně menší buňka (1 tranzistor + 1 kondenzátor) $\Rightarrow$ **vysoká hustota integrace, velká kapacita a nízká cena za GB**. Přístupová doba je pomalejší než u SRAM (typicky **$10$ až $100\text{ ns}$**), vyžaduje složitější řadič pro refresh a multiplexované adresování řádků/sloupců (`RAS`/`CAS`).
- **Použití:** Hlavní **operační paměti** počítačů a grafických karet.

#### Vývojové typy pamětí DRAM
- Asynchronní (historické): **FPM DRAM**, **EDO DRAM**.
- **SDRAM (*Synchronous DRAM*):** Pracuje synchronně s hodinovým signálem sběrnice.
- **DDR SDRAM (*Double Data Rate* – `DDR`, `DDR2`, `DDR3`, `DDR4`, `DDR5`):** Přenáší data na **obou hranách** hodinového signálu (vzestupné i sestupné), čímž zdvojnásobuje datovou propustnost; každá generace dále zvyšuje vnitřní přednačítání (*prefetch*), frekvenci a snižuje napájecí napětí (od $2{,}5\text{ V}$ u DDR až po $1{,}1\text{ V}$ u DDR5).

### Srovnání SRAM a DRAM

| Parametr | SRAM | DRAM |
| :--- | :--- | :--- |
| **Paměťový prvek** | Bistabilní klopný obvod (typicky 6T) | Kondenzátor + 1 MOSFET (1T1C) |
| **Refresh (obnovování)** | Není nutný | Nutný periodicky (řádově ms) |
| **Destruktivní čtení** | Ne | Ano (vyžaduje zpětný zápis) |
| **Přístupová doba** | $1$–$10\text{ ns}$ (velmi rychlá) | $10$–$100\text{ ns}$ (pomalejší) |
| **Hustota a kapacita** | Nízká (kB – desítky MB) | Velmi vysoká (GB – stovky GB) |
| **Cena za GB** | Vysoká | Nízká |
| **Typické použití** | Cache CPU, interní RAM MCU | Operační paměť PC (DIMM/SO-DIMM) |

---

## 4. Energeticky nezávislé polovodičové paměti (ROM a Flash)

### 1. MROM / ROM (*Mask Read-Only Memory*)
- Určená výhradně pro čtení; obsah je pevně vypálen litografickou maskou **přímo při výrobě u výrobce** a nelze jej změnit.
- Výhodná jen pro masové série (stovky tisíc kusů). Použití: pevný firmware spotřební elektroniky, historicky BIOS, generátory znaků.

### 2. PROM (*Programmable ROM*)
- Jednorázově elektricky programovatelná paměť (OTP – *One-Time Programmable*).
- Po výrobě je prázdná (všechny buňky ve stejném stavu) a obsah do ní zapíše uživatel v programátoru řízeným **přepálením miniaturních tavných můstků** (nebo naopak proražením dielektrika – *antifuse*) vyšším proudovým impulzem. Po naprogramování se chová jako klasická ROM a nelze ji smazat.

### 3. EPROM (*Erasable Programmable ROM*)
- Vícenásobně programovatelná paměť **mazatelná ultrafialovým (UV) zářením**.
- Pouzdro má na horní straně charakteristické **křemenné okénko** (po naprogramování se přelepuje neprůhlednou nálepkou).
- Paměťovou buňkou je speciální MOSFET tranzistor s elektricky izolovaným **plovoucím hradlem (FAMOS)**, na které se při programování vyšším napětím (např. $12{,}5\text{ V}$) dostane náboj. Před novým zápisem je nutné **celou paměť najednou smazat** osvitem UV lampou (cca 15–30 minut).

### 4. EEPROM (*Electrically Erasable Programmable ROM*)
- **Elektricky mazatelná i programovatelná** nevolatilní paměť (využívá kvantové tunelování náboje – Fowler-Nordheimův efekt).
- Lze ji mazat a přepisovat přímo v zapojení po **jednotlivých bajtech** bez UV záření; doba zápisu jednoho bajtu je v řádu **milisekund** (oproti čtení v ns) a má omezený počet přepisovacích cyklů (typicky $10^5$ až $10^6$).
- Použití: uložení konfiguračních a kalibračních parametrů v mikrokontrolérech, čipových kartách, SPD modulech RAM.

### 5. Flash paměť
- Moderní varianta EEPROM s jednodušší buňkou a mnohem vyšší hustotou integrace – na rozdíl od klasické EEPROM se však **nemaže po jednotlivých bajtech, ale po celých blocích (sektorech)**.
- Rozlišujeme dvě základní architektury Flash pamětí:
  - **NOR Flash:** Buňky zapojeny paralelně – umožňuje rychlé náhodné čtení libovolné adresy a přímé spouštění kódu z paměti (*XIP – Execute-In-Place*), ale má menší kapacitu a vyšší cenu za GB. Použití: **BIOS/UEFI**, firmware routerů a programová paměť mikrokontrolérů (AVR, ARM).
  - **NAND Flash:** Buňky zapojeny sériově v řetězcích – extrémně vysoká hustota integrace a nízká cena za GB (ukládání 1 až 4 bitů do jedné buňky: SLC, MLC, TLC, QLC), přístup pouze po stránkách a blocích. Použití: **SSD disky**, USB flash disky, paměťové karty SD, úložiště smartphonů.

---

## 5. Parametry a organizace polovodičových pamětí

- **Kapacita paměti:** Celkový počet uložitelných bitů nebo bajtů, uvádí se spolu s **organizací slova**, např. `64k × 8 bitů` (= $64\text{ KiB}$, tj. $512\text{ kibibitů}$).
- **Maticová organizace a adresování:** Aby dekodér neměl neúnosný počet výstupů, jsou paměťové buňky na čipu uspořádány do **dvourozměrné matice** (řádky × sloupce). Adresa se rozdělí na **řádkovou adresu** (vybírá celý řádek – *Word Line*) a **sloupcovou adresu** (vybírá konkrétní buňky přes *Bit Lines*). U pamětí DRAM se obě části adresy posílají po stejných adresových pinech časově za sebou a rozlišují se signály **$\overline{\text{RAS}}$** (*Row Address Strobe*) a **$\overline{\text{CAS}}$** (*Column Address Strobe*).
- **Vybavovací (přístupová) doba ($t_A$):** Čas od přivedení platné adresy (a výběrového signálu $\overline{\text{CS}}$) do okamžiku, kdy se na datové sběrnici objeví platná přečtená data.
- **Doba cyklu ($t_C$):** Minimální časový interval mezi dvěma po sobě jdoucími přístupy do paměti ($t_C \ge t_A$, u DRAM je $t_C$ znatelně delší kvůli zpětnému zápisu a přednabití řádků).
- **Datová propustnost (*Bandwidth*):** Maximální objem dat přenesený za sekundu (v MB/s nebo GB/s), daný součinem šířky sběrnice (v bajtech) a efektivní přenosové frekvence.
