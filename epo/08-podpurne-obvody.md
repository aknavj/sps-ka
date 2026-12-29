# 8. Podpůrné obvody

> **Téma:** Neprogramovatelné podpůrné obvody (generátor hodin, dekodéry, budiče sběrnic) a programovatelné podpůrné obvody (8255 PIO, 8253/8254 PIT, 8251 USART, 8259 PIC, 8237 DMA) – funkce a zapojení.

**Podpůrné obvody** jsou integrované obvody, které nejsou součástí samotného mikroprocesoru, ale poskytují klíčové funkce potřebné pro jeho činnost (generování hodin, buzení sběrnic, dekódování adres) nebo rozšiřují možnosti mikropočítačového systému o komunikaci se vstupně-výstupními zařízeními, časování, správu přerušení a přímý přístup do paměti (DMA).

Podle možnosti měnit jejich funkci programem je dělíme na **neprogramovatelné** a **programovatelné**.

---

## 1. Neprogramovatelné podpůrné obvody

- Mají **pevnou vnitřní strukturu** a neměnnou logickou funkci danou přímo výrobou a hardwarovým zapojením v mikropočítači.

### Nejdůležitější neprogramovatelné obvody (řada Intel 8080/8085/8086 a TTL 74xx)
- **`8224` – generátor hodinových impulzů (pro 8080):** Obsahuje krystalový oscilátor (až $27\text{ MHz}$), generuje dvoufázový hodinový signál $\Phi_1, \Phi_2$ pro procesor 8080 a synchronizuje vstupní řídicí signály `RESET` a `READY`. *(Pro procesor 8086 tuto roli plní obvod **`8284`**.)*
- **`8228` / `8238` – systémový řadič a budič sběrnice (pro 8080):** Kombinovaný obousměrný budič datové sběrnice a dekodér stavového slova procesoru 8080, ze kterého vytváří standardní signály řídicí sběrnice ($\overline{\text{MEMR}}$, $\overline{\text{MEMW}}$, $\overline{\text{I/OR}}$, $\overline{\text{I/OW}}$, $\overline{\text{INTA}}$).
- **Dekodéry adres (např. `74LS138` – dekodér 3 na 8, `74LS139` – 2× dekodér 2 na 4):** Vyhodnocují nejvyšší bity adresové sběrnice a generují výběrové signály $\overline{\text{CS}}$ (*Chip Select*) pro jednotlivé paměťové a periferní čipy tak, aby na sběrnici v jednom okamžiku komunikoval pouze jediný obvod.
- **Záchytné registry a budiče sběrnic:**
  - **`8282` / `74LS373` (8bitový transparentní záchytný registr – *latch*):** Slouží k oddělení (demultiplexování) adresy od dat na multiplexované sběrnici `AD0`–`AD7` / `AD0`–`AD15` (řízen signálem `ALE`).
  - **`8286` / `74LS245` (8bitový obousměrný třístavový budič – *bus transceiver*):** Zesiluje proudovou zatížitelnost datové sběrnice a elektricky odděluje segmenty sběrnice (vstup `DIR` určuje směr přenosu, $\overline{\text{OE}}$ přepíná do vysoké impedance Hi-Z).

---

## 2. Programovatelné podpůrné obvody

- Programátor může softwarově vybrat konkrétní funkci a pracovní režim obvodu z více nabízených možností. Po přivedení signálu `RESET` přejde obvod do výchozího (bezpečného) stavu (např. všechny brány jako vstupy).
- **Řídicí slova (1 až 3 bajty):** Nastavení obvodu probíhá zápisem řídicích slov do jeho vnitřního **řídicího registru**. Po nastavení pracuje obvod ve zvoleném režimu trvale až do přepsání nebo resetu. Je nutné přísně dodržet **předepsaný počet a pořadí** inicializačních příkazů – jinak obvod nepracuje správně.
- **Výhoda:** Jeden univerzální čip lze přizpůsobit mnoha různým aplikacím pouhou změnou programu.

---

### 1. `8255` (PPI / PIO) – programovatelný paralelní vstupně-výstupní obvod

Zprostředkovává paralelní styk mikropočítače s periferními zařízeními (klávesnice, tiskárna, LED, relé, A/D převodníky).

- Obsahuje **3 osmibitové brány** (celkem 24 I/O linek):
  - **`PA`** (8 bitů),
  - **`PB`** (8 bitů),
  - **`PC`** (8 bitů – lze rozdělit na dvě 4bitové půlbrány: horní **`PC_H`** a dolní **`PC_L`**).
- K procesoru se připojuje přes 8bitovou datovou sběrnici `D0`–`D7` a dvě adresové linky `A0`, `A1` (výběr: `00` = PA, `01` = PB, `10` = PC, `11` = řídicí registr).

#### Tři pracovní režimy obvodu `8255`
- **Režim 0 – základní vstup/výstup (Basic I/O):**
  - Všechny brány pracují jako jednoduché nezávislé vstupy nebo výstupy bez potvrzovacích signálů: `PA` (8b vstup nebo výstup), `PB` (8b vstup nebo výstup), `PC_H` (4b vstup/výstup) a `PC_L` (4b vstup/výstup).
- **Režim 1 – korespondenční režim (Strobed I/O / Handshake):**
  - Brány `PA` a `PB` přenášejí 8bitová data a jednotlivé bity brány `PC` automaticky slouží jako **řídicí a stavové signály** (potvrzování přenosu – `STB`, `IBF`, `OBF`, `ACK` a žádosti o přerušení `INTR`).
  - `PA` (8b) využívá řídicí bity z `PC_H` (a část `PC`), `PB` (8b) využívá bity z `PC_L`.
- **Režim 2 – rozšířený obousměrný režim (Bidirectional Bus):**
  - Pouze brána **`PA`** pracuje jako **obousměrná 8bitová datová sběrnice** s potvrzováním přenosu; k tomu využívá **5 bitů brány `PC`** (`PC3`–`PC7`) pro řídicí signály.
  - Brána `PB` a zbývající 3 bity `PC` mohou současně pracovat v režimu 0 nebo 1.

*(Řídicí slovo má bit `D7 = 1` pro nastavení režimu bran, nebo `D7 = 0` pro individuální nastavení/vynulování libovolného bitu brány `PC` – režim BSR.)*

---

### 2. `8253` / `8254` (PIT) – programovatelný čítač / časovač

Slouží ke generování přesných časových intervalů (hodiny reálného času, čekací doby v programu bez zatěžování CPU), dělení kmitočtu, generování zvukových tónů (PC Speaker) nebo čítání vnějších událostí.

- Obsahuje **3 nezávislé 16bitové dekrementující (zpětné) čítače** (čítač 0, 1, 2):
  - `8253`: maximální vstupní kmitočet $f_{\max} = 2\text{ MHz}$ (resp. $2{,}6\text{ MHz}$ u 8253-5),
  - `8254`: vylepšená varianta až do $f_{\max} = 8\text{–}10\text{ MHz}$ s přidaným příkazem *Read-Back* pro snadné čtení stavu.
- Každý čítač lze naprogramovat pro čítání v **binárním kódu** (0–65 535) nebo v **BCD kódu** (0–9 999) a má tři vnější vývody:
  - **`CLK`** – vstup čítaných hodinových impulzů,
  - **`GATE`** – hradlovací/spouštěcí vstup (povoluje čítání nebo spouští časovač),
  - **`OUT`** – výstupní signál čítače.
- Adresové vstupy `A1, A0` vybírají čítače `0`, `1`, `2` (`00`, `01`, `10`) nebo společný řídicí registr (`11`).

#### 6 pracovních režimů čítačů `8253` / `8254`

| Režim | Název | Popis činnosti |
| :---: | :--- | :--- |
| **Mode 0** | *Interrupt on Terminal Count* (přerušení při dosažení nuly) | Výstup `OUT` je v log. `0`; po odpočítání předvolené hodnoty $N$ do nuly přejde trvale do log. `1` (může vyvolat přerušení). |
| **Mode 1** | *Hardware Retriggerable One-Shot* (monostabilní KO) | Náběžná hrana na `GATE` spustí výstupní impulz log. `0` přesné délky $N$ taktů `CLK`. |
| **Mode 2** | *Rate Generator* (dělič kmitočtu / periodický generátor) | Periodicky generuje krátký záporný impulz (šířka 1 takt `CLK`) po každých $N$ taktech – ideální pro systémové časování a přerušení (v PC timer 0). |
| **Mode 3** | *Square Wave Generator* (generátor obdélníku 1:1) | Periodicky generuje symetrický obdélníkový průběh o kmitočtu $f_{\text{CLK}} / N$ (použití pro baud-rate generátor, PC Speaker). |
| **Mode 4** | *Software Triggered Strobe* (softwarově spouštěný impulz) | Po zapsání hodnoty $N$ procesorem odpočítá $N$ taktů a na konci vygeneruje 1 krátký záporný impulz. |
| **Mode 5** | *Hardware Triggered Strobe* (hardwarově spouštěný impulz) | Stejný jako Mode 4, ale odpočet spouští náběžná hrana na vstupu `GATE`. |

---

### 3. `8251` (USART) – programovatelný sériový komunikační obvod

**USART** (*Universal Synchronous/Asynchronous Receiver-Transmitter*) zajišťuje **sériovou komunikaci** mezi mikropočítačem a periferiemi či jinými počítači (typicky přes rozhraní **RS-232** / proudovou smyčku).

- Převádí paralelní 8bitová data z datové sběrnice procesoru na sériový tok bitů (vysílač `TxD`) a naopak sériově přijímaný tok bitů (`RxD`) skládá zpět do paralelních bajtů.
- Podporuje jak **asynchronní** přenos (se start bitem, 5–8 datovými bity, volitelnou paritou a 1/1,5/2 stop bity), tak **synchronní** přenos (se synchronizačními znaky `SYNC`).
- Obsahuje detekci chyb přenosu (chyba parity, chyba rámce, přetečení vyrovnávacího registru) a signály řízení toku modemu (`RTS`, `CTS`, `DTR`, `DSR`).

---

### 4. `8259` / `8259A` (PIC) – programovatelný řadič přerušení

**PIC** (*Programmable Interrupt Controller*) rozšiřuje omezený počet přerušovacích vstupů procesoru (např. jediný vstup `INT` u 8080/8086) na **8 prioritně řízených přerušovacích linek `IR0`–`IR7`**.

- Kaskádovým zapojením (jeden *Master* + až osm *Slave* obvodů) lze obsloužit až **64 nezávislých zdrojů přerušení** (v klasických PC/AT se používají dva kaskádované obvody `8259A` poskytující 15 IRQ linek).
- Vnitřní registry:
  - **`IRR`** (*Interrupt Request Register*) – zachytává aktivní žádosti o přerušení,
  - **`IMR`** (*Interrupt Mask Register*) – umožňuje softwarově zakázat (maskovat) jednotlivé linky `IR0`–`IR7`,
  - **`ISR`** (*In-Service Register*) – eviduje právě obsluhovaná přerušení (umožňuje vnoření přerušení vyšší priority).
- Po přijetí signálu $\overline{\text{INTA}}$ od procesoru předá na datovou sběrnici **číslo vektoru přerušení** (u 8086), příp. instrukci `CALL adresa` (u 8080/8085).

---

### 5. `8237` / `8257` (DMAC) – řadič přímého přístupu do paměti

**DMAC** (*Direct Memory Access Controller*) umožňuje **vysokorychlostní přenos velkých bloků dat** mezi periferiemi (disky, zvukové karty, rychlé převodníky) a operační pamětí RAM **bez přímé účasti procesoru**.

- Obsahuje **4 nezávislé DMA kanály** (každý má svůj 16bitový adresový registr a 16bitový čítač přenášených bajtů).
- **Princip:** Periferie požádá o přenos signálem `DREQ` $\to$ DMAC požádá procesor o uvolnění sběrnic signálem `HOLD` (`HRQ`) $\to$ procesor uvede své vývody sběrnic do stavu vysoké impedance (Hi-Z) a potvrdí `HLDA` $\to$ DMAC převezme řízení A-BUS, D-BUS a C-BUS, potvrdí periferii signálem `DACK` a přímo generuje adresy a čtecí/zápisové signály pro přenos bajtů mezi periferií a RAM $\to$ po dokončení bloku vrátí sběrnici zpět procesoru.

---

## 3. Přehledná tabulka podpůrných obvodů

| Obvod | Zkratka / Typ | Programovatelný | Hlavní funkce |
| :--- | :--- | :---: | :--- |
| **`8224` / `8284`** | Clock Generator | Ne | Generování hodinového taktu, synchronizace `RESET` a `READY` |
| **`8228` / `8238`** | System Controller | Ne | Budič datové sběrnice a generátor řídicích signálů (pro 8080) |
| **`8282` / `74LS373`** | 8-bit Latch | Ne | Záchytný registr pro demultiplexování adres a dat (`ALE`) |
| **`8286` / `74LS245`** | Bus Transceiver | Ne | Obousměrný třístavový budič datové sběrnice |
| **`74LS138` / `74LS139`** | Address Decoder | Ne | Dekódování vyšších adresových bitů na signály $\overline{\text{CS}}$ |
| **`8255`** | PPI / PIO | **Ano** | Paralelní I/O rozhraní – 3 osmibitové brány (`PA`, `PB`, `PC`), 3 režimy |
| **`8253` / `8254`** | PIT | **Ano** | 3× 16bitový čítač / časovač, 6 pracovních režimů |
| **`8251`** | USART | **Ano** | Sériové rozhraní (synchronní i asynchronní přenos, RS-232) |
| **`8259` / `8259A`** | PIC | **Ano** | Řadič přerušení – 8 prioritních vstupů (kaskádně až 64) |
| **`8237` / `8257`** | DMAC | **Ano** | 4kanálový řadič přímého přístupu do paměti bez zatížení CPU |
