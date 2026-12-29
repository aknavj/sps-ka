# 18. Disky pro počítače PC – FD, HD, optické disky, SSD a organizace dat

> **Téma:** Konstrukce, princip záznamu, vlastnosti a připojení disket (FD), pevných disků (HDD), optických médií (CD, DVD, Blu-ray), polovodičových disků (SSD) a organizace dat (oddíly, souborové systémy).

Diskové paměti patří mezi **vnější (sekundární) energeticky nezávislé paměti** počítače. Slouží k dlouhodobému uchovávání operačního systému, programů a uživatelských dat i po vypnutí napájení. Podle fyzikálního principu záznamu je dělíme na **magnetické** (diskety, pevné disky), **optické** (CD, DVD, Blu-ray) a moderní **polovodičové** (SSD).

---

## 1. Disketové mechaniky a diskety (FD – *Floppy Disk*)

Disketa je výměnné magnetické médium tvořené pružným plastovým (mylarovým) kotoučem potaženým tenkou feromagnetickou vrstvou, uloženým v ochranném obalu. Vzhledem k malé kapacitě a nízké spolehlivosti se kolem roku 2010 již prakticky přestaly používat (nahradily je USB flash disky a optická média).

### Konstrukce a typy disket
- **5,25" disketa:** Měkký papírovo-plastový obal s odkrytým čtecím okénkem, středicím otvorem a indexovým otvorem pro synchronizaci začátku stopy. Ochrana proti zápisu přelepením výřezu na okraji. Kapacita: 360 kB (DD) nebo **1,2 MB** (HD).
- **3,5" disketa:** Pevné plastové pouzdro s pružinou ovládanými kovovými dvířky chránícími magnetický kotouč, kovový unášecí střed a posuvný jazýček ochrany proti zápisu.
  - Kapacita standardní 3,5" HD (*High Density*) diskety: **1,44 MB** (přesně $2\text{ strany} \times 80\text{ stop} \times 18\text{ sektorů} \times 512\text{ B} = 1\,474\,560\text{ B} = 1440\text{ KiB}$).
- **Princip a parametry:** Při čtení/zápisu se čtecí hlavy dotýkají povrchu kotouče (na rozdíl od HDD). Rychlost otáčení v mechanice je **300 ot/min** (u 5,25" HD 360 ot/min).
- **Připojení:** Standardní FDD mechaniky se připojují k **FDD řadiči** na základní desce pomocí 34žilového plochého kabelu (kódování MFM, rychlost 500 kb/s). Novější externí FDD mechaniky využívají USB (speciální velkokapacitní diskety jako LS-120 nebo Iomega ZIP používaly i rozhraní EIDE/ATAPI nebo SCSI).

---

## 2. Pevné disky (HD / HDD – *Hard Disk Drive*)

Pevné disky jsou standardní velkokapacitní magnetická paměťová média každého osobního počítače (od historických stovek MB a desítek GB po **stovky GB až jednotky TB** kolem roku 2010).

### Konstrukce a princip činnosti
- Uvnitř hermeticky (prachotěsně) uzavřeného kovového těla je na společné hřídeli umístěno několik nad sebou uložených pevných rotujících **ploten (kotoučů)** ze slitiny hliníku nebo skla, pokrytých jemnou feromagnetickou vrstvou.
- Plotny se otáčejí nepřetržitě (pokud disk neuspí správa napájení) vysokou konstantní rychlostí:
  - historické disky: **3600–4200 ot/min**,
  - notebooky (2,5") a úsporné desktopy: **5400 ot/min**,
  - standardní desktopové disky (3,5"): **7200 ot/min**,
  - výkonné serverové disky (SCSI/SAS): **10 000 až 15 000 ot/min**.
- **Vzduchový polštář:** Rychlou rotací ploten vzniká tenká vrstva unášeného vzduchu, na které se bezdotykově vznášejí čtecí/zapisovací hlavy (u starších disků ve výšce cca $0{,}3\text{–}0{,}6\text{ }\mu\text{m}$, u moderních disků jen jednotky nanometrů!). Jakékoli zrnko prachu nebo silný náraz za chodu způsobí pád hlavy na plotnu (*head crash*) a zničení záznamu. Při vypnutí se hlavy zaparkují do bezpečnostní zóny (*landing zone* / rampa).
- **Pohyb hlav:** Všechny hlavy jsou upevněny na společném hřebenu vystavovacího raménka, kterým bleskurychle pohybuje lineární elektromagnetický motor (*voice coil actuator*).
- **Magnetický záznam:** Zapisovací hlava magnetizuje mikroskopické oblasti (domény) na plotně podle směru proudu v cívce. Moderní velkokapacitní disky přešly z podélného záznamu (**LMR**) na **kolmý magnetický záznam (PMR – *Perpendicular Magnetic Recording*)**, kde jsou magnetické domény orientovány kolmo k povrchu plotny, což výrazně zvýšilo hustotu záznamu.

### Geometrie disku: CHS vs. LBA
Povrch každé plotny je logicky organizován do:
- **Stop (*Tracks*):** Soustředné kružnice na jednom povrchu plotny (od historických 300–3000 po stovky tisíc u moderních HDD).
- **Cylindrů (*Cylinders*):** Množina všech stop o stejném poloměru ležících přesně pod sebou na všech površích ploten (hlavy je přečtou bez nutnosti přemístit raménko).
- **Sektorů (*Sectors*):** Nejmenší adresovatelná jednotka na stopě, tradičně o velikosti **512 B** (u nejnovějších velkých disků přechod na *Advanced Format* **4096 B = 4 KiB**).

Způsoby adresace sektorů:
1. **CHS (*Cylinder–Head–Sector*):** Starší fyzická adresace trojicí souřadnic (válec, hlava, sektor). Kvůli odlišné délce vnějších a vnitřních stop zavedly moderní disky proměnlivý počet sektorů na stopu (**ZBR – *Zone Bit Recording*** – vnější stopy pojmou více sektorů a mají vyšší rychlost čtení), takže fyzické CHS přestalo odpovídat realitě a naráželo na kapacitní limity (504 MB, 8,4 GB).
2. **LBA (*Logical Block Addressing*):** Moderní lineární adresování, kde má každý sektor na disku jedno unikátní pořadové číslo od `0` do $N-1$. Převod logického čísla na fyzickou polohu řeší interní elektronika disku.

### Klíčové parametry a připojení HDD
- **Formát (velikost):** **3,5"** (stolní PC), **2,5"** (notebooky, moderní servery), vzácně 1,8".
- **Vyrovnávací paměť (Cache / Buffer):** Rychlá RAM přímo na desce disku (typicky **8, 16, 32 až 64 MB**), která zrychluje čtení dopředu (*read-ahead*) a zkracuje čekání při zápisu.
- **Přístupová doba (*Access Time*):** Součet vyhledávací doby (*seek time*, přesun hlav nad stopu) a průměrného rotačního zpoždění (polovina otáčky plotny) – u 7200ot. disků typicky **8–13 ms**.
- **Přenosová rychlost:** Od historických 0,7–5 MB/s až po **80–140 MB/s** sekvenčního čtení u moderních 7200ot. SATA disků.
- **Připojení:** Datové rozhraní (**PATA/EIDE**, moderně **SATA**, v serverech **SCSI/SAS**) a napájecí konektor (4pinový Molex u PATA, 15pinový konektor u SATA).

---

## 3. Optické disky (CD, DVD, Blu-ray)

Optická média využívají k záznamu a čtení dat zaostřený **laserový paprsek**. Na rozdíl od soustředných stop pevných disků mají optické disky **jedinou souvislou spirálovitou stopu** vedenou od středu k okraji (u CD dlouhou téměř **5 km**), rozdělenou na stejně dlouhé sektory (u datových disků 2048 B).

### Konstrukce a princip záznamu
- Nosným materiálem je polykarbonátový kotouč o průměru **120 mm** (případně mini 80 mm) a tloušťce **1,2 mm**, doplněný vysoce reflexní odrazovou vrstvou (hliník, stříbro, zlato) a ochranným lakem.
- **Lisovaná média (ROM – *Read-Only Memory*):** Informace je mechanicky vylisována v podobě mikroskopických prohlubní zvaných **pity (*pits*)** a rovných plošek zvaných **landy / pole (*lands*)**. Přechod mezi pitem a landem způsobí interferenci (zeslabení) odraženého laserového paprsku, což fotodioda vyhodnotí jako logickou `1` (konstantní povrch bez přechodu = `0`).
- **Jednorázově zapisovatelná média (R – *Recordable*):** Obsahují vrstvu organického barviva, kterou silnější zapisovací laser lokálně ztmaví (vypálí tmavé body simulující pity).
- **Přepisovatelná média (RW / RE – *ReWritable*):** Využívají vrstvu slitiny kovů s fázovou změnou (*phase-change*). Podle intenzity laseru a rychlosti chladnutí mění slitina strukturu mezi **krystalickou** (vysoká odrazivost) a **amorfní** (nízká odrazivost), což umožňuje tisíce cyklů přepisu.

### Srovnání generací optických disků (CD, DVD, Blu-ray)

Vyšší kapacity u novějších generací je dosaženo použitím laseru s **kratší vlnovou délkou**, což umožňuje zaostřit menší paprsek, zmenšit velikost pitů a zhustit rozteč spirálové stopy (případně přidat více záznamových vrstev):

| Parametr | CD (*Compact Disc*) | DVD (*Digital Versatile Disc*) | Blu-ray Disc (BD) |
| :--- | :---: | :---: | :---: |
| **Vlnová délka a barva laseru** | **780 nm** (infračervený) | **650 nm** (červený) | **405 nm** (modrofialový) |
| **Rozteč stopy** | $1{,}6\text{ }\mu\text{m}$ | $0{,}74\text{ }\mu\text{m}$ | $0{,}32\text{ }\mu\text{m}$ |
| **Kapacita (1 vrstva / 2 vrstvy)** | **650–700 MB** (74–80 min audia) | **4,7 GB** (SL) / **8,5 GB** (DL) | **25 GB** (SL) / **50 GB** (DL) |
| **Základní rychlost (1×)** | 150 kB/s (čtení až 52×) | 1,385 MB/s (čtení až 16–24×) | 4,5 MB/s (čtení až 12×) |
| **Typy médií** | CD-ROM, CD-R, CD-RW | DVD-ROM, DVD±R, DVD±RW, DVD-RAM | BD-ROM, BD-R, BD-RE |
| **Typické použití** | Audio CD, starší SW | Filmy (SD/MPEG-2), data, zálohy | Filmy v rozlišení Full HD (1080p), velké zálohy |

---

## 4. Polovodičové disky – SSD (*Solid-State Drive*)

Kolem roku 2008–2010 začaly do osobních počítačů a notebooků výrazně pronikat **SSD disky**, které neobsahují žádné mechanické pohyblivé části.

### Princip a konstrukce
- Data ukládají do energeticky nezávislých polovodičových paměťových čipů **NAND Flash** (typy buněk **SLC** – 1 bit/buňku, rychlé a odolné, drahé pro servery; **MLC** – 2 bity/buňku, běžná spotřební SSD).
- Čipy ovládá výkonný vícekanálový **řadič SSD** s vyrovnávací DRAM pamětí, který řeší rovnoměrné opotřebovávání buněk (**wear leveling**), korekci chyb (ECC) a uvolňování smazaných bloků (příkaz **TRIM** v OS Windows 7 / Linux).
- Připojují se nejčastěji standardním rozhraním **SATA II / SATA III** v 2,5" provedení (případně jako karty PCIe).

### Výhody a nevýhody SSD oproti klasickému HDD

| Hledisko | Výhody SSD | Nevýhody SSD (zejména kolem r. 2010) |
| :--- | :--- | :--- |
| **Rychlost a odezva** | Přístupová doba pod **0,1 ms** (100× rychlejší než HDD), bleskový start OS a aplikací, sekvenční rychlosti 200–550 MB/s | Výkon může časem klesat bez podpory příkazu TRIM |
| **Mechanická odolnost** | Odolné proti otřesům a pádům (žádné pohyblivé hlavy ani plotny) | — |
| **Provozní vlastnosti** | Zcela **bezhlučný provoz**, velmi nízká spotřeba a zahřívání (ideální do notebooků) | — |
| **Cena a kapacita** | — | **Vysoká cena za 1 GB** a menší běžné kapacity (typicky 64–256 GB oproti 1–2 TB u HDD) |
| **Životnost zápisu** | — | Omezený počet přepisovacích cyklů Flash buněk (řeší *wear leveling* a rezervní buňky) |

---

## 5. Organizace dat na disku a souborové systémy

Aby mohl operační systém ukládat a vyhledávat soubory na surových sektorech disku, je nutná logická struktura:

### Rozdělení disku (MBR a oddíly)
- **MBR (*Master Boot Record*):** Úplně první sektor disku (LBA 0, velikost 512 B). Obsahuje:
  1. zaváděcí kód (*bootloader*, 446 B), který po testu BIOSu předá řízení aktivnímu oddílu,
  2. **tabulku oddílů (*Partition Table*, 64 B)** – umožňuje definovat maximálně **4 primární oddíly** (nebo 3 primární + 1 **rozšířený oddíl**, v němž lze vytvořit libovolný počet logických jednotek); limit MBR je **2 TB** kapacity disku (pro větší disky se začíná prosazovat moderní tabulka **GPT** s rozhraním UEFI),
  3. magický podpis `0x55AA` (2 B).
- **Formátování (vysokoúrovňové):** Vytvoření konkrétního **souborového systému** uvnitř diskového oddílu, který rozděluje sektory na alokační jednotky (**clustery** / bloky) a zakládá tabulky pro evidenci souborů a adresářů.

### Přehled hlavních souborových systémů

| Souborový systém | Platforma / Médium | Max. velikost souboru | Klíčové vlastnosti |
| :--- | :--- | :---: | :--- |
| **FAT16** | MS-DOS, starší Windows, malé karty | 2 GB (max. oddíl 2–4 GB) | Jednoduchá alokační tabulka souborů (FAT), bez práv a žurnálování |
| **FAT32** | Windows, Linux, USB flash, SD karty | **4 GB** | Vysoká univerzální kompatibilita napříč OS a elektronikou, bez oprávnění a žurnálování |
| **NTFS** | Windows NT/XP/Vista/7 | 16 TB (teor. 16 EB) | **Žurnálování** (odolnost proti poškození při výpadku proudu), přístupová práva (ACL), komprese, šifrování (EFS), kvóty |
| **ext3 / ext4** | Linux | 2 TB (ext3) / 16 TB (ext4) | Nativní žurnálovací systémy Linuxu, podpora POSIX práv, ext4 přidává *extenty* (menší fragmentace, vyšší výkon) |
| **ISO 9660 (+ Joliet)** | CD-ROM / DVD-ROM | 2–4 GB | Standardní souborový systém pro optická média (rozšíření Joliet přidává dlouhé názvy a Unicode) |
| **UDF** | DVD-Video, Blu-ray, paketový zápis | Až 16 EB | Moderní univerzální formát optických disků, podporuje soubory nad 4 GB a přepisovatelná média |
