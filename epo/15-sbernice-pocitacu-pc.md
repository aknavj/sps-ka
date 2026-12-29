# 15. Sběrnice počítačů PC – typy, architektura a vlastnosti

> **Téma:** Vývoj a architektura rozšiřujících sběrnic osobních počítačů PC (ISA, MCA, EISA, VESA Local Bus, PCI, AGP, PCI Express), propojení přes čipset a přehled externích sběrnic.

**Sběrnice (bus)** je soubor vodičů, konektorů (slotů), řídicích obvodů a komunikačních protokolů, který slouží k přenosu dat, adres a řídicích signálů mezi procesorem, operační pamětí, čipsetem a přídavnými rozšiřujícími kartami či periferiemi.

Rozšiřující sběrnice PC obecně obsahují:
- **datové a adresové vodiče** (pro adresování paměti nebo vstupů/výstupů – I/O),
- **řídicí a pomocné linky** (taktování, čtení/zápis, arbitráž přístupu ke sběrnici),
- **linky přerušení (IRQ)** a kanály **přímého přístupu do paměti (DMA)**,
- **napájecí vodiče** (např. $+3{,}3\text{ V}$, $+5\text{ V}$, $+12\text{ V}$, GND).

---

## 1. Historický vývoj rozšiřujících sběrnic PC

### ISA (*Industry Standard Architecture*)
- Zavedena firmou IBM s původním IBM PC (1981 – 8bitová verze pro XT) a rozšířena v roce 1984 u IBM PC/AT na **16bitovou verzi**.
- **Adresová sběrnice:** 20 bitů (XT, adresovala 1 MB) / **24 bitů** (AT, dokáže adresovat až **16 MB** paměti).
- **Datová sběrnice:** 8 nebo 16 bitů (vstupně-výstupní paralelní sběrnice).
- **Frekvence:** standardně **8,33 MHz** (původně 4,77 MHz; některé desky umožňovaly nestandardní přetaktování až k 16 MHz), propustnost kolem **8 MB/s**.
- **Nevýhody:** Malá rychlost, nepodporovala automatickou konfiguraci (pozdější pokus *ISA Plug & Play* byl problematický – adresy I/O, IRQ a DMA se musely ručně nastavovat propojkami/jumpery na kartě). Na nových základních deskách se již nevyskytuje (výjimečně v průmyslových PC).

### MCA (*Micro Channel Architecture*)
- Vyvinula ji firma **IBM** v roce 1987 pro svou řadu počítačů PS/2 jako náhradu za ISA.
- **Parametry:** 16- a **32bitová** paralelní sběrnice, taktovací frekvence **10 MHz**, přenosová rychlost až **40 MB/s** (v režimu *burst*).
- **Přínosy:** Zavedla **Bus Mastering** (karty mohly samy řídit přenosy bez zatížení CPU) a softwarovou konfiguraci karet bez jumperů (předchůdce Plug & Play).
- **Nevýhoda:** Byla uzavřená (licencovaná IBM) a **zcela nekompatibilní se staršími kartami ISA**, proto se na trhu PC neujala.

### EISA (*Extended ISA*)
- Vytvořena v roce 1988 konsorciem devíti výrobců (Compaq, HP aj.) jako otevřená odpověď na uzavřenou MCA od IBM.
- **Parametry:** **32bitová** datová i adresová sběrnice, takt **8,33 MHz**, maximální propustnost **33 MB/s**, podpora Bus Masteringu a softwarové konfigurace.
- **Hlavní výhoda:** **Zpětná kompatibilita s kartami ISA** (dvouúrovňový konektor – karty ISA zasunuté mělce, karty EISA hlouběji). Kvůli vyšší ceně se rozšířila hlavně v serverech.

### VLB (*VESA Local Bus*)
- Lokální sběrnice standardizovaná asociací VESA (1992) primárně pro **zkvalitnění a zrychlení přenosu pro grafické karty** (a diskové řadiče), kterým už pomalá sběrnice ISA nestačila.
- **Princip:** Slot VLB byl fyzicky prodloužením 16bitového slotu ISA a byl napojen téměř přímo na lokální sběrnici procesoru Intel 80486. Nabízel přímý přístup do systémové paměti rychlostí procesorové sběrnice (**32 bitů**, takt **33–40 MHz**, teoretická propustnost **133–160 MB/s**).
- **Nevýhody:** Elektricky a časově byla **silně závislá na procesoru 80486** (pouze s ním dosahovala plného výkonu), neumožňovala spolehlivě provozovat více než 2–3 sloty (zatěžovala sběrnici CPU) a karty byly mechanicky extrémně dlouhé. Velmi rychle ji vytlačila sběrnice **PCI**.

---

## 2. Standardní paralelní sběrnice: PCI a AGP

### PCI (*Peripheral Component Interconnect*)
- Vyvinuta firmou Intel (1992) jako univerzální sběrnice pro připojení periferií k základní desce **nezávislá na konkrétním typu procesoru** (používala se nejen v PC, ale i v Apple Mac či serverech SPARC).
- **Architektura:** Sdílená **paralelní** sběrnice (všechna zařízení na sběrnici se dělí o celkovou propustnost), od zbytku systému oddělená pomocí **PCI mostů** (*PCI Bridge*). Adresové a datové linky jsou časově **multiplexovány** (šetří počet pinů konektoru).
- **Parametry:**
  - Standardní PC varianta: šířka **32 bitů**, takt **33 MHz**, propustnost **133 MB/s** (často uváděno 132 MB/s).
  - Serverové varianty (PCI 64-bit / PCI-X): šířka **64 bitů**, takt 33 / 66 / 133 MHz, propustnost **266 MB/s** (33 MHz) až **1064 MB/s** (PCI-X 133 MHz).
- **Klíčové vlastnosti:** Plná podpora **Plug & Play** (automatické přidělování IRQ a adres při startu OS), podpora **Bus Masteringu**, sdílení přerušení a nízké napájecí napětí (5 V, později 3,3 V).

### AGP (*Accelerated Graphics Port*)
- Speciální **dedikovaná sběrnice** vyvinutá firmou Intel (1997) výhradně pro připojení **grafické karty** přímo k severnímu můstku (*Northbridge*) čipsetu, aby se grafický provoz nemusel dělit o sdílenou sběrnici PCI s ostatními kartami.
- **Princip a vlastnosti:**
  - Šířka sběrnice **32 bitů**, základní taktovací frekvence **66 MHz**.
  - **DIME** (*Direct Memory Execution*) – grafická karta mohla využívat část hlavní operační paměti RAM pro ukládání textur (AGP Aperture).
  - **SBA** (*Sideband Addressing*) – samostatné adresové vodiče umožňovaly posílat další požadavky během přenosu dat.
  - **Pipelining** – řazení více požadavků za sebou bez čekání na dokončení předchozího.
- **Verze AGP:**
  - **AGP 1×:** 1 přenos za takt $\rightarrow$ **266 MB/s** (3,3 V),
  - **AGP 2×:** 2 přenosy za takt $\rightarrow$ **533 MB/s** (3,3 V),
  - **AGP 4×:** 4 přenosy za takt $\rightarrow$ **1066 MB/s** (1,5 V),
  - **AGP 8×:** 8 přenosů za takt $\rightarrow$ **2133 MB/s** (0,8 V).
- Některé základní desky umožňovaly osadit specializované verze (AGP Pro s přídavným napájením). Po roce 2004 bylo AGP postupně nahrazeno univerzální sériovou sběrnicí **PCI Express**.

---

## 3. Moderní sériová sběrnice: PCI Express (PCIe)

Paralelní sběrnice (PCI, AGP) narazily při zvyšování frekvencí na fyzikální limity: **přeslechy** mezi sousedními vodiči a **časový posun signálu (*clock skew*)** – všechny paralelní vodiče musí mít téměř identickou délku. Řešením je přechod na vysokorychlostní **sériovou sběrnici PCI Express (PCIe)** uvedenou v roce 2004.

### Princip fungování PCIe
- **Architektura point-to-point (bod–bod):** Každý slot má vyhrazené přímé spojení s řadičem (čipsetem nebo přímo procesorem), zařízení se o šířku pásma nedělí jako u PCI.
- **Diferenciální sériový přenos (LVDS):** Každá **linka (lane)** se skládá ze **4 vodičů** – jednoho diferenciálního páru pro vysílání (TX+, TX−) a jednoho páru pro příjem (RX+, RX−). Přenos je tedy **plně duplexní** (obousměrný současně).
- **Škálovatelnost počtem linek:** Slot může sdružovat **×1, ×4, ×8 nebo ×16** linek (×1 pro zvukové/síťové karty a řadiče, **×16** převážně pro grafické karty). Karty s menším počtem linek lze zapojit i do delšího slotu.
- **Taktování a kódování:** Referenční hodinový signál je **100 MHz** (uvnitř čipu se násobí na přenosovou rychlost v GT/s). PCIe 1.x a 2.0 používají kódování **8b/10b** (každých 8 bitů dat se přenáší jako 10 bitů kvůli synchronizaci hodin bez samostatného hodinového vodiče $\rightarrow$ 20 % režie).
- **Další vlastnosti:** Zpětná softwarová kompatibilita s PCI, podpora **Hot-Plug** (výměna za chodu), napájení až 75 W ze slotu ×16.

### Přenosové rychlosti PCI Express (verze aktuální kolem r. 2010)

| Počet linek | PCIe 1.0 / 1.1 (2,5 GT/s) – jednosměrně / obousměrně | PCIe 2.0 (5,0 GT/s) – jednosměrně / obousměrně | Typické využití |
| :---: | :---: | :---: | :--- |
| **×1** | 250 MB/s / 500 MB/s | 500 MB/s / 1 GB/s | Síťové karty, zvukové karty, TV tunery, řadiče USB/SATA |
| **×4** | 1 GB/s / 2 GB/s | 2 GB/s / 4 GB/s | Diskové RAID řadiče, rychlá SSD, víceportové 1GbE/10GbE karty |
| **×8** | 2 GB/s / 4 GB/s | 4 GB/s / 8 GB/s | Serverové řadiče, grafické karty v režimu SLI/CrossFire |
| **×16** | 4 GB/s / 8 GB/s | 8 GB/s / 16 GB/s | Výkonné grafické karty |

---

## 4. Čipset a vnitřní propojení sběrnic v PC

Základní deska propojuje sběrnice různých rychlostí hierarchicky pomocí **čipové sady (čipsetu)**.

### Klasická architektura (Northbridge + Southbridge)

```text
                       +---------------+
                       |   Procesor    |
                       |     (CPU)     |
                       +-------+-------+
                               |  FSB (Front Side Bus)
                               v
+--------------+       +---------------+       +-----------------+
|   Paměť RAM  |<----->|  Northbridge  |<----->| Grafická karta  |
|  (DDR2/DDR3) |       | (Severní most)|       | (AGP / PCIe x16)|
+--------------+       +-------+-------+       +-----------------+
                               |  Interní sběrnice (DMI / V-Link / HyperTransport)
                               v
                       +---------------+
                       |  Southbridge  |<-----> PCI, PCIe x1/x4
                       |  (Jižní most) |<-----> SATA, PATA (IDE), USB, LAN, Audio
                       +-------+-------+
                               |  LPC sběrnice
                               v
                       +---------------+
                       |  Super I/O    |  (BIOS, klávesnice PS/2, COM, LPT, FDD)
                       +---------------+
```

- **FSB (*Front Side Bus*):** Sběrnice spojující procesor se severním můstkem (např. u Intel Core 2 – šířka 64 bitů, technika *Quad Pumped* přenášející 4 data za takt, efektivní frekvence 800–1600 MHz). U vícejádrových CPU se stala úzkým hrdlem.
- **Northbridge (severní můstek):** Řídí nejrychlejší komponenty – komunikaci s CPU, paměťový řadič RAM a grafickou sběrnici AGP/PCIe ×16.
- **Southbridge (jižní můstek):** Řídí pomalejší I/O rozhraní – sběrnici PCI, přídavné linky PCIe ×1, řadiče disků (SATA/PATA), USB, integrovanou síťovou a zvukovou kartu.

### Moderní architektura (kolem r. 2008–2010: AMD K8/K10, Intel Nehalem)
- Paměťový řadič (a u řady Core i5/i7 Lynnfield i řadič **PCIe ×16** pro grafiku) se přesouvá **přímo do procesoru**, čímž zaniká klasický Northbridge a FSB.
- Pro propojení procesorů a čipsetu se používají rychlé sériové point-to-point sběrnice:
  - **HyperTransport (HT)** – vyvinutá konsorciem kolem AMD (používána od Athlon 64 / Phenom).
  - **QPI (*QuickPath Interconnect*)** – náhrada FSB u výkonných procesorů Intel (Core i7 Bloomfield, Xeon).
  - **DMI (*Direct Media Interface*)** – sériové propojení (technicky podobné PCIe ×4) mezi procesorem/Northbridge a jižním můstkem (u Intelu označovaným **PCH – Platform Controller Hub**).

---

## 5. Externí sběrnice v kontextu PC

Pro připojení vnějších periferií a externích úložišť se v PC používají moderní sériové externí sběrnice podporující **Plug & Play** a **Hot-Plug**:

- **USB (*Universal Serial Bus*):** Univerzální externí sběrnice pro připojení až 127 zařízení (stromová topologie přes rozbočovače). Obsahuje 4 vodiče ($+5\text{ V}$, GND, diferenciální datový pár D+, D−).
  - USB 1.1: **12 Mb/s** (*Full Speed*),
  - USB 2.0: **480 Mb/s** (*High Speed*, reálně ~35 MB/s),
  - USB 3.0 (uvedeno 2008/2010): **5 Gb/s** (*SuperSpeed*, plný duplex, 9 vodičů).
- **FireWire (IEEE 1394):** Vysokorychlostní sériová sběrnice (vyvinuta Applem jako i.LINK u Sony) určená pro digitální videokamery, profesionální zvukové karty a externí disky. Podporuje komunikaci **peer-to-peer** (zařízení si posílají data bez zatížení CPU) a izochronní přenosy (garantovaná propustnost). Verze **1394a** (400 Mb/s) a **1394b** (800 Mb/s).
- **eSATA (*External SATA*):** Externí varianta interní diskové sběrnice SATA. Nabízí plnou rychlost interního disku (**1,5 / 3 / 6 Gb/s**, tj. 150–600 MB/s) bez režie převodníku na USB, se stíněným kabelem do délky 2 m (na rozdíl od USB neposkytuje napájení, vyjma novějšího eSATAp).

---

## 6. Srovnávací tabulka rozšiřujících sběrnic PC

| Sběrnice | Typ přenosu | Šířka | Základní takt | Max. propustnost (jednosměrně) | Plug & Play | Poznámka / Použití |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **ISA (8b / 16b)** | Paralelní sdílená | 8 / 16 bitů | 4,77 / 8,33 MHz | ~8 MB/s | Ne (později omezeně) | Historická I/O sběrnice (24b adresy = 16 MB) |
| **MCA** | Paralelní sdílená | 16 / 32 bitů | 10 MHz | 40 MB/s | Ano (SW) | IBM PS/2, nekompatibilní s ISA |
| **EISA** | Paralelní sdílená | 32 bitů | 8,33 MHz | 33 MB/s | Ano (SW) | Zpětně kompatibilní s ISA, servery |
| **VESA Local Bus** | Paralelní lokální | 32 bitů | 33–40 MHz | 133–160 MB/s | Ne | Závislá na CPU 486, grafické karty |
| **PCI (32b / 64b)** | Paralelní sdílená | 32 / 64 bitů | 33 (66) MHz | 133 MB/s (266–533 MB/s) | Ano | Univerzální rozšiřující karty |
| **AGP (1× až 8×)** | Paralelní dedikovaná | 32 bitů | 66 MHz | 266 MB/s až 2,13 GB/s | Ano | Pouze grafické karty, podpora DIME |
| **PCIe 1.0 (×1 / ×16)** | Sériová point-to-point | 1–16 linek | 100 MHz ref. (2,5 GT/s) | 250 MB/s / 4 GB/s (×2 duplex) | Ano | Moderní univerzální a grafická sběrnice |
| **PCIe 2.0 (×1 / ×16)** | Sériová point-to-point | 1–16 linek | 100 MHz ref. (5,0 GT/s) | 500 MB/s / 8 GB/s (×2 duplex) | Ano | Standard kolem r. 2010, zpětně kompatibilní s 1.0 |
