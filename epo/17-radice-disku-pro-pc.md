# 17. Řadiče disků pro PC

> **Téma:** Způsoby přenosu dat (PIO, DMA, Bus Mastering) a disková rozhraní PC – ST-506 (MFM/RLL), ESDI, IDE/EIDE (PATA), SATA, SCSI/SAS a řadič disketových mechanik (FDD).

**Diskový řadič (kontrolér)** je hardwarový obvod (dříve samostatná rozšiřující karta, dnes většinou integrovaný přímo v jižním můstku čipsetu základní desky nebo přídavný PCIe řadič pro servery), který zprostředkovává komunikaci mezi systémovou sběrnicí počítače a diskovými mechanikami (pevné disky, SSD, optické mechaniky CD/DVD/BD, disketové a páskové mechaniky).

---

## 1. Základní principy přenosu dat mezi řadičem a systémem

Způsob přenosu dat z diskového řadiče do operační paměti RAM prošel vývojem od nejstarších počítačů PC/XT přes PC/AT až k moderním sběrnicovým řadičům:

- **Řadiče PC/XT (8bitové):** Využívaly kanál **DMA** (*Direct Memory Access* – přímý přístup do paměti) s 8bitovým přenosem, takže samotný přenos bloků dat do paměti nezpomaloval hlavní procesor.
- **Řadiče PC/AT (16bitové – standard ATA/IDE):** Využívají přerušení **IRQ 14** (primární kanál) a **IRQ 15** (sekundární kanál – rozhraní EIDE využívá oba). Data se standardně čtou v blocích (sektorech) po **512 B** do vyrovnávací paměti (bufferu) řadiče, odkud je buď přebírá procesor (režim **PIO**), nebo se přenášejí přímo do RAM bez účasti procesoru (režim **DMA / Ultra DMA**).

### Režimy přenosu: PIO vs. DMA
1. **PIO (*Programmed Input/Output*):** Přenos každého bajtu či slova z bufferu řadiče do paměti RAM řídí přímo hlavní procesor (CPU). Při vyšších rychlostech (PIO Mode 0–4: 3,3 až 16,6 MB/s) dochází k extrémnímu zatížení procesoru (až 100 %).
2. **DMA / Bus Mastering DMA / Ultra DMA (UDMA):** Řadič dokáže zapisovat data přímo do operační paměti RAM bez přímého zapojení CPU (procesor pouze zadá příkaz a po dokončení přenosu dostane přerušení IRQ). Výrazně snižuje zatížení procesoru a umožňuje vysoké přenosové rychlosti (UDMA 33 až 133 MB/s).

---

## 2. Historická rozhraní: ST-506/412 (MFM, RLL) a ESDI

### ST-506 / ST-412 (MFM a RLL)
První standardní rozhraní pevných disků pro osobní počítače (zavedla firma Seagate v roce 1980). Elektronika pro kódování a dekódování magnetického záznamu byla umístěna **na samostatné kartě řadiče v PC**, nikoli na samotném disku. Disk se k řadiči připojoval **dvěma plochými kabely**: 34žilovým řídicím (společným pro 2 disky) a 20žilovým datovým (pro každý disk zvlášť).

Používala se dvě základní metody záznamového kódování:
- **MFM (*Modified Frequency Modulation*):** Modifikovaná kmitočtová modulace. Přenosová rychlost kolem **5 Mb/s** (~625 kB/s), typicky 17 sektorů na stopu. Stejná modulace MFM se dlouhodobě používala i u **disketových mechanik (FDD)**.
- **RLL (*Run-Length Limited*, obvykle RLL 2,7):** Efektivnější kódování omezující maximální a minimální počet nul mezi jedničkami. Zvýšilo hustotu záznamu na stejných plotnách o **50 %** (26 sektorů na stopu, přenosová rychlost **7,5 Mb/s**), vyžadovalo však kvalitnější magnetický povrch disku.

### ESDI (*Enhanced Small Device Interface*)
- Vylepšený nástupce ST-506 (1983, Maxtor), který přesunul část elektroniky (kodér/dekodér signálu) přímo na desku pevného disku a zavedl **čistě digitální přenos dat** mezi diskem a řadičem.
- Dosahovalo přenosové rychlosti **10–24 Mb/s** (až ~3 MB/s) a podporovalo vyšší kapacity disků (stovky MB). Používalo se hlavně v dražších pracovních stanicích a serverech, než jej zcela vytlačila rozhraní IDE a SCSI.

---

## 3. Rozhraní IDE / EIDE (PATA – Parallel ATA)

### IDE (*Integrated Drive Electronics*, ATA-1)
- Zásadní změna koncepce (od r. 1986): **vlastní řadič disku byl integrován přímo do elektroniky pevného disku**. „Řadič“ na základní desce (tzv. *host adapter*) jen zjednodušeně propojuje elektroniku disku se sběrnicí počítače.
- **Konfigurace Master / Slave:** Na jeden IDE kanál (jeden konektor na základní desce) lze připojit až **dvě zařízení** pomocí jednoho společného **40žilového plochého kabelu**. Protože sdílejí jednu sběrnici, musí být jedno zařízení nastaveno jako **Master (hlavní)** a druhé jako **Slave (podřízené)** – role se nastavuje malou zkratovací propojkou (**jumperem**) na zadní straně disku (případně polohou na kabelu v režimu *Cable Select*).
- Původní IDE (ATA-1) dosahovalo teoretické rychlosti až **8,3 MB/s** (prakticky u raných disků kolem 0,7–4 MB/s) a mělo limit kapacity 504 MB (limit BIOS/CHS).

### EIDE (*Enhanced IDE*, ATA-2 a novější) a standardy PATA (ATA-1 až ATA-7)
Rozšíření **EIDE** (představeno firmou Western Digital) přineslo:
- **Dva nezávislé kanály** na základní desce: **Primární IDE** (IRQ 14) a **Sekundární IDE** (IRQ 15) $\rightarrow$ připojení až **4 zařízení** (2× Master + 2× Slave).
- Rozšíření **ATAPI** (*ATA Packet Interface*), které umožnilo připojovat kromě pevných disků i další zařízení – mechaniky **CD-ROM, DVD, páskové mechaniky (streamery)** či ZIP mechaniky.
- Překonání kapacitních limitů díky adresaci **LBA** (*Logical Block Addressing* – nejprve 28bitové LBA do 128 GiB / 137 GB, od ATA-6 **48bitové LBA** až do 144 PB).
- **40žilový vs. 80žilový kabel:** Od režimu **Ultra DMA/66 (ATA-5)** se místo 40žilového kabelu povinně používá **80žilový kabel** (konektor má stále 40 pinů, ale 40 přidaných žil tvoří **uzemněné stínění** mezi každým datovým vodičem pro potlačení přeslechů při vysokých frekvencích; délka kabelu max. 46 cm).

| Standard ATA | Režim přenosu | Max. přenosová rychlost | Kabel | Klíčová novinka |
| :--- | :---: | :---: | :---: | :--- |
| **ATA-1 (IDE)** | PIO 0–2, DMA | 8,3 MB/s | 40 žil | Integrace řadiče na disk, 1 kanál |
| **ATA-2 (EIDE)** | PIO 3–4, DMA | 16,6 MB/s | 40 žil | 2 kanály (4 zařízení), LBA, DMA |
| **ATA-3** | PIO 4, DMA | 16,6 MB/s | 40 žil | S.M.A.R.T. diagnostika stavu disku |
| **ATA-4 (Ultra ATA/33)** | UDMA 2 | 33,3 MB/s | 40 žil | ATAPI standardizováno, CRC kontrola |
| **ATA-5 (Ultra ATA/66)** | UDMA 4 | 66,7 MB/s | **80 žil** | Povinný 80žilový stíněný kabel |
| **ATA-6 (Ultra ATA/100)** | UDMA 5 | 100 MB/s | 80 žil | 48bitové LBA (disky nad 137 GB) |
| **ATA-7 (Ultra ATA/133)** | UDMA 6 | 133 MB/s | 80 žil | Poslední paralelní ATA, nástup SATA |

---

## 4. Rozhraní SATA (*Serial ATA*)

Paralelní PATA dosáhlo limitu (široké neforemné kabely bránící proudění vzduchu ve skříni, přeslechy, sdílení kanálu Master/Slave). Od roku 2003 je postupně plně nahradilo moderní sériové rozhraní **SATA**.

### Hlavní vlastnosti a výhody SATA
- **Sériový diferenciální přenos (point-to-point):** Každý disk je připojen vlastním tenkým **7žilovým datovým kabelem** (dva stíněné páry TX/RX + 3 zemnicí vodiče, délka až **1 m**) přímo k samostatnému portu řadiče $\rightarrow$ odpadá nastavování **Master/Slave** a disky se nedělí o propustnost.
- **Kódování 8b/10b:** Na každých 8 bitů dat připadají 2 řídicí/synchronizační bity (např. 3 Gb/s = 300 MB/s užitečných dat).
- **AHCI (*Advanced Host Controller Interface*):** Moderní nativní režim řadiče SATA odemykající pokročilé funkce:
  - **NCQ (*Native Command Queuing*):** Disk si dokáže sám přeřadit až 32 čekajících požadavků na čtení/zápis tak, aby minimalizoval pohyb čtecích hlav po plotnách (vyšší výkon při náhodném přístupu).
  - **Hot-Swap (Hot-Plug):** Možnost připojit a odpojit disk za chodu počítače (využívá 15pinový napájecí konektor SATA s předsazenými zemnicími kontakty).
- **Externí varianta eSATA:** Odolnější konektor a stíněný kabel do 2 m pro rychlé externí disky.

### Generace rozhraní SATA

| Generace | Rok | Bitová rychlost | Max. propustnost dat | Poznámka |
| :--- | :---: | :---: | :---: | :--- |
| **SATA I (1.0)** | 2003 | 1,5 Gb/s | **150 MB/s** | Náhrada PATA, tenký kabel |
| **SATA II (2.0)** | 2004 | 3,0 Gb/s | **300 MB/s** | Standard kolem r. 2010, podpora NCQ, Port Multiplier |
| **SATA III (3.0)** | 2009 | 6,0 Gb/s | **600 MB/s** | Potřebné zejména pro výkonné SSD |

---

## 5. Rozhraní SCSI a SAS (*Serial Attached SCSI*)

### Paralelní SCSI (*Small Computer System Interface*)
- Výkonné, inteligentní rozhraní vyvinuté pro připojení rychlých disků a dalších periferií k **výkonným pracovním stanicím a serverům**.
- **Univerzálnost:** K jediné SCSI sběrnici lze připojit nejen pevné disky, ale i **CD-ROM/DVD mechaniky, páskové jednotky (streamery), skenery, magnetooptické (MO) a Bernoulliho disky**.
- **Zapojení a adresace (SCSI ID):** Zařízení se zapojují sériově za sebou na společnou paralelní sběrnici (50 vodičů u 8bitového *Narrow* SCSI, 68 nebo 80 vodičů u 16bitového *Wide* SCSI). Délka kabelu může dosahovat až několika metrů (u LVD až 12 m).
  - Každé zařízení (včetně samotného řadiče) musí mít nastaveno unikátní identifikační číslo **SCSI ID**: u 8bitové sběrnice **0–7** (celkem až **8 zařízení**, tedy řadič + 7 periferií), u 16bitového Wide SCSI **0–15** (až **16 zařízení**).
- **Terminátory:** Paralelní SCSI sběrnice musí být na obou koncích (na posledních zařízeních) zakončena **terminátory** (zakončovacími odpory – pasivními či aktivními), které ji impedančně přizpůsobují a zabraňují tak odrazům signálu od konce vedení.
- **Výhody SCSI v serverech:** Podpora **TCQ** (*Tagged Command Queuing* – řazení příkazů), možnost souběžného odpojení/připojení zařízení na sběrnici (minimální zatížení CPU) a vysoká spolehlivost.
- **Vývoj rychlostí paralelního SCSI:**
  - **SCSI-1** (8 bitů, 5 MHz): **5 MB/s**,
  - **SCSI-2 Fast / Wide:** **10–20 MB/s**,
  - **SCSI-3 Ultra / Ultra2 / Ultra160 (UW):** **40 / 80 / 160 MB/s**,
  - **Ultra320 SCSI:** **320 MB/s** (16 bitů, LVD signalizace).

### SAS (*Serial Attached SCSI*)
- Moderní **sériový nástupce paralelního SCSI** (od r. 2004), který přinesl stejný posun jako SATA vůči PATA.
- Využívá komunikaci **point-to-point** (žádné terminátory, žádné ruční ID), **plně duplexní** přenos (SAS-1: **3 Gb/s**, SAS-2: **6 Gb/s**), podporu expandérů (připojení tisíců disků), dvouportové redundantní připojení pro kritické servery a **zpětnou kompatibilitu se SATA disky** (na SAS řadič lze připojit levnější SATA disky, naopak nikoli).

---

## 6. Řadič disketových mechanik (FDD řadič)

- Slouží pro připojení disketových mechanik 5,25" a 3,5" (nejčastěji integrován v obvodu **Super I/O** na základní desce, komunikuje přes sběrnici LPC/ISA, IRQ 6, DMA kanál 2).
- Přenosová rychlost u standardní 3,5" HD diskety (1,44 MB) je **500 kb/s** (používá magnetické kódování **MFM**).
- Připojení probíhá **34žilovým plochým kabelem**, který umožňuje připojit až 2 mechaniky (`A:` a `B:`); k rozlišení mechaniky `A:` a `B:` slouží překřížení vodičů (č. 10–16) na konci kabelu, nikoli jumpery.

---

## 7. Řadiče RAID (*Redundant Array of Independent Disks*)

Technologie **RAID** spojuje více fyzických disků do jednoho logického celku za účelem **zvýšení výkonu**, **zabezpečení dat proti selhání disku (redundance)**, nebo kombinace obojího.

### Typy realizace RAID
1. **Hardwarový RAID:** Samostatná přídavná karta (PCIe / PCI-X) s vlastním specializovaným procesorem (XOR čipem pro výpočet parity) a vlastní vyrovnávací pamětí RAM (často zálohovanou baterií – BBU). Nezatěžuje hlavní CPU a operační systém vidí celé pole jako jediný disk.
2. **Softwarový RAID:** Pole spravuje přímo operační systém (např. Windows Disk Management, Linux `mdadm`). Nevyžaduje speciální řadič, ale výpočet parity zatěžuje hlavní procesor.
3. **FakeRAID (integrovaný na základní desce):** Řadič v čipsetu základní desky (např. Intel Matrix Storage) nabízí konfiguraci v BIOSu, ale samotné výpočty provádí ovladač na hlavním CPU.

### Základní úrovně RAID

| Úroveň | Název / Princip | Min. počet disků | Využitelná kapacita ($N$ disků o vel. $C$) | Odolnost proti výpadku | Charakteristika |
| :---: | :--- | :---: | :---: | :---: | :--- |
| **RAID 0** | *Striping* (prokládání) | 2 | $N \cdot C$ | 0 disků (selhání 1 = ztráta všech dat!) | Maximální rychlost čtení i zápisu, žádná redundance |
| **RAID 1** | *Mirroring* (zrcadlení) | 2 | $C$ (50 %) | 1 disk (u páru) | Přesná kopie dat na obou discích, vysoká bezpečnost, rychlé čtení |
| **RAID 5** | *Striping* s distribuovanou paritou | 3 | $(N - 1) \cdot C$ | 1 libovolný disk | Výborný poměr kapacity, rychlosti čtení a bezpečnosti; pomalejší zápis kvůli výpočtu parity |
| **RAID 10 (1+0)** | Zrcadlené prokládané pole | 4 | $\dfrac{N}{2} \cdot C$ (50 %) | Až 1 disk v každém zrcadleném páru | Kombinuje vysoký výkon RAID 0 a vysokou spolehlivost RAID 1 (databázové servery) |

---

## 8. Souhrnné srovnání diskových rozhraní a řadičů

| Rozhraní | Typ přenosu | Max. zařízení na kanál/port | Kabeláž | Max. rychlost | Typické využití |
| :--- | :---: | :---: | :--- | :---: | :--- |
| **FDD (MFM)** | Sériový | 2 | 34žilový plochý | 500 kb/s | Disketové mechaniky 3,5" / 5,25" |
| **ST-506 (MFM/RLL)** | Sériový (analog.) | 2 | 34 + 20 žil | 5 / 7,5 Mb/s | Historická PC XT/AT (80. léta) |
| **IDE / EIDE (PATA)** | Paralelní (16b) | 2 (Master/Slave) | 40 / 80 žil (max. 46 cm) | 8,3 až 133 MB/s | Běžná PC 90. let až cca 2006 |
| **SATA (I / II / III)** | Sériový (point-to-point) | 1 na port | 7 žil (max. 1 m) | 150 / 300 / 600 MB/s | Standardní disky HDD, SSD, optické mechaniky v PC |
| **Paralelní SCSI** | Paralelní (8b / 16b) | 8 / 16 (vč. řadiče) | 50 / 68 žil + terminátory | 5 až 320 MB/s | Starší servery a pracovní stanice |
| **SAS (1 / 2)** | Sériový (point-to-point) | 1 na port (expandéry: tisíce) | Tenký sériový kabel | 300 / 600 MB/s (duplex) | Moderní podnikové servery a disková pole |
