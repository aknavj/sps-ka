# 29. Základní desky

> **Téma:** Formáty základních desek (AT, ATX, microATX, Mini-ITX), patice procesorů, čipová sada, paměťové a rozšiřující sloty, BIOS/UEFI a napájecí zdroje PC (AT/ATX, napěťové větve).

## 1. Základní charakteristika a historie

**Základní deska** (angl. *motherboard*, *mainboard*, *system board*, u počítačů Apple *logic board*, slangově *mobo*) je hlavní deska plošných spojů v osobních počítačích a dalších složitějších elektronických systémech. Fyzicky i elektricky propojuje všechny klíčové součásti počítače – procesor, operační paměť, čipovou sadu, rozšiřující karty, diskové jednotky a vnější rozhraní – a zajišťuje jejich vzájemnou komunikaci i distribuci napájení.

Z konstrukčního hlediska jde o **vícevrstvý plošný spoj** (obvykle 4 až 8, u serverů i 12 vodivých vrstev mědi oddělených izolantem FR-4), který umožňuje vést stovky hustých vysokofrekvenčních signálových sběrnic a samostatné napájecí a zemní roviny potlačující rušení.

**Historický vývoj:** V prvních počítačích IBM PC (počátek 80. let) obsahovala základní deska jen minimum obvodů – řadiče disků, sériové a paralelní porty, grafika i zvuk se přidávaly formou samostatných ISA karet. V průběhu 80. a 90. let se stupeň integrace prudce zvýšil: nejprve přibyly integrované řadiče disků a I/O porty, později i integrovaná zvuková a síťová karta a v 21. století dokonce přenos paměťového a grafického řadiče přímo do samotného procesoru.

---

## 2. Formáty (Form Factors) základních desek

Formát základní desky normalizuje její **fyzické rozměry**, rozmístění montážních otvorů, polohu zadního panelu konektorů (I/O) a typ napájecího konektoru, aby byla zajištěna kompatibilita se skříní a zdrojem.

| Formát | Rozměry (mm) | Charakteristika a použití |
| :--- | :---: | :--- |
| **AT / Baby AT** | $305 \times 350$ / $216 \times 330$ | Historický formát (IBM PC/AT až Pentium). Velký 5pinový DIN konektor pro klávesnici, dvoudílný napájecí konektor P8/P9 (riziko přepólování), mechanický síťový vypínač. |
| **ATX** | $305 \times 244$ | Nejpoužívanější standard pro stolní PC (Intel, 1995). Sdružený zadní I/O panel, 20/24pinový napájecí konektor se softwarovým zapínáním/vypínáním, lepší chlazení, až 7 rozšiřujících slotů. |
| **microATX (mATX)** | $244 \times 244$ | Zkrácená a levnější verze ATX, zpětně kompatibilní s ATX skříněmi, maximálně 4 rozšiřující sloty. Velmi oblíbený v běžných a kancelářských PC. |
| **mini-ITX** | $170 \times 170$ | Kompaktní formát (VIA, 2001) s jediným rozšiřujícím slotem (PCI/PCIe) – určený pro malá tichá PC, multimediální centra (HTPC) a vestavěné systémy. |
| **BTX** | $325 \times 267$ | *Balanced Technology eXtended* (Intel, 2004) – navržen pro lineární proudění chladicího vzduchu přes CPU a čipset u vysoce hřejivých Pentium 4. Nepodařilo se mu nahradit ATX (používal se jen u vybraných značkových PC, např. Dell). |

---

## 3. Patice procesorů (CPU Sockets)

Procesor se na základní desku připojuje prostřednictvím **patice (socketu)**, která musí mechanicky i elektricky odpovídat typu procesoru.

### Konstrukční typy patic
- **PGA / ZIF (*Pin Grid Array / Zero Insertion Force*):** Kontaktní jehličky (piny) jsou umístěny na spodní straně procesoru a zasouvají se bez použití síly do otvorů v patici; mechanicky se zajistí sklopením páčky. Používáno např. u AMD **Socket AM2 / AM2+ / AM3** a starších Intel Socket 370 / 478.
- **LGA (*Land Grid Array*):** Procesor má na spodní straně pouze ploché pozlacené plošky (*lands*), zatímco pružné kontakty jsou součástí patice na základní desce (výhodou je lepší odolnost samotného CPU, nevýhodou choulostivost pinů v patici). Zavedla firma Intel od patice **LGA 775** (Core 2 Duo/Quad), dále **LGA 1156**, **LGA 1366** (Core i3/i5/i7) a novější.
- **BGA (*Ball Grid Array*):** Procesor je připájen přímo na základní desku bez možnosti výměny (notebooky, embedded a mini-ITX desky).

---

## 4. Čipová sada (Chipset)

**Čipová sada** je „srdcem“ a komunikačním uzlem základní desky. Určuje, jaké procesory, paměti a sběrnice deska podporuje, a řídí toky dat mezi procesorem a ostatními komponentami.

### Klasická dvoudílná koncepce (Northbridge + Southbridge)

```text
                        +---------------+
                        |   Procesor    |
                        |     (CPU)     |
                        +-------+-------+
                                |  FSB (Front Side Bus)
                                v
+-----------+           +---------------+           +--------------------+
| Operační  | <=======> |  Severní most | <=======> | Grafická karta     |
| paměť RAM |           | (Northbridge) |           | (AGP / PCIe x16)   |
+-----------+           +-------+-------+           +--------------------+
                                |  interní sběrnice (DMI, HyperTransport...)
                                v
                        +---------------+
                        |  Jižní most   |---> SATA / PATA disky
                        | (Southbridge) |---> USB, Audio, LAN
                        +-------+-------+---> PCI / PCIe x1 sloty
                                |
                                +---> Super I/O (PS/2, COM, LPT) & BIOS Flash
```

- **Severní most (*Northbridge*):** Nachází se blíže k procesoru a zajišťuje nejrychlejší datové přenosy. S procesorem je propojen systémovou sběrnicí **FSB** (*Front Side Bus*) a integruje řadič operační paměti (RAM) a rychlou grafickou sběrnici (**AGP** nebo **PCIe ×16**), případně integrované grafické jádro (IGP). Kvůli vysokému tepelnému výkonu bývá opatřen chladičem.
- **Jižní most (*Southbridge*):** Je připojen k severnímu mostu a obsluhuje pomalejší vstupně-výstupní periferie – řadiče pevných disků (**SATA**, **PATA/IDE**), porty **USB**, sběrnici **PCI**, linky PCIe nižších rychlostí, integrovaný zvuk a síť, správu napájení, hodiny reálného času (RTC) a rozhraní pro **BIOS** a obvod Super I/O.

### Moderní integrace do CPU (jednočipový chipset)
U novějších architektur (poprvé u AMD Athlon 64 s rozhraním HyperTransport, u Intelu od architektury Nehalem / LGA 1156 s rozhraním QPI/DMI) se **paměťový řadič a následně i řadič PCIe ×16 (případně integrovaná grafika) přesunuly přímo do procesoru**. Tím výrazně klesla latence paměti a severní most zanikl – na základní desce zůstal jediný obvod čipové sady (u Intelu označovaný jako **PCH** – *Platform Controller Hub*).

---

## 5. Sloty pro operační paměť (RAM)

Pro stolní počítače se používají paměťové moduly **DIMM** (*Dual In-line Memory Module*), pro notebooky a některé mini-ITX desky kratší **SO-DIMM**. Každá generace pamětí má jinak umístěný **klíčovací zářez**, který mechanicky zabraňuje vložení nekompatibilního modulu:

| Typ paměti | Počet pinů (DIMM) | Napájecí napětí | Poznámka |
| :--- | :---: | :---: | :--- |
| **SDR SDRAM** | 168 (2 zářezy) | $3{,}3\text{ V}$ | Historický typ (Pentium II/III). |
| **DDR** | 184 | $2{,}5\text{ V}$ | *Double Data Rate* – přenos na obou hranách hodinového signálu. |
| **DDR2** | 240 | $1{,}8\text{ V}$ | Vyšší frekvence, nižší spotřeba, 4bitový prefetch. |
| **DDR3** | 240 (jiný zářez) | $1{,}5\text{ V}$ (L: $1{,}35\text{ V}$) | 8bitový prefetch, podpora Dual-Channel i Triple-Channel (LGA 1366). |

Desky obvykle obsahují 2 až 6 barevně rozlišených slotů pro podporu **vícekanálového přístupu** (*Dual-Channel*, *Triple-Channel*), který zdvojnásobuje či ztrojnásobuje šířku paměťové sběrnice.

---

## 6. Rozšiřující sloty základní desky

Rozšiřující sloty umožňují osazovat přídavné karty (grafické, zvukové, síťové, TV tunery, diskové řadiče).

- **ISA (*Industry Standard Architecture*):** Jeden z prvních rozšiřujících slotů (8bitový u IBM PC, později 16bitový u PC/AT, takt $8{,}33\text{ MHz}$). Později zcela nahrazen sběrnicí PCI.
- **PCI (*Peripheral Component Interconnect*):** Paralelní sdílená sběrnice (typicky 32 bitů, $33\text{ MHz}$, propustnost $133\text{ MB/s}$). Dlouhá léta univerzální slot (na deskách 3–6 kusů) pro zvukové, síťové, TV karty, modemy a dříve i grafické karty. Klíčovací zářezy rozlišují napájecí napětí ($5\text{ V}$ vs. $3{,}3\text{ V}$) a brání vložení nekompatibilní karty.
- **AGP (*Accelerated Graphics Port*):** Vyhrazený paralelní 32bitový slot určený výhradně pro grafickou kartu (připojený přímo k severnímu mostu, s přímým přístupem do RAM). Pracoval v režimech AGP 1× ($266\text{ MB/s}$) až AGP 8× ($2{,}13\text{ GB/s}$). Nahrazen slotem PCIe ×16.
- **AMR (*Audio/Modem Riser*), CNR (*Communication and Networking Riser*), ACR (*Advanced Communications Riser*):** Dnes již opuštěné krátké sloty určené pro levné přídavné karty (softwarové modemy, audio, síťové karty), které přesouvaly většinu elektroniky do čipsetu. AMR a pozdější CNR prosazoval Intel, kompatibilní ACR vznikl iniciativou AMD, VIA a 3Com.
- **PCI Express (PCIe, původně 3GIO):** Moderní vysokorychlostní **sériová sběrnice typu point-to-point** (každý slot má vlastní vyhrazené linky, nedělí se o pásmo jako paralelní PCI). Data se přenášejí po paketech plně duplexně po jedné až 16 nezávislých linkách (**×1, ×4, ×8, ×16**). Každá linka (*lane*) sestává ze dvou diferenciálních párů vodičů (jeden pro vysílání, druhý pro příjem).

| Verze PCIe | Kódování | Hrubá rychlost / 1 linka | Čistá propustnost ×1 (jedním směrem) | Čistá propustnost ×16 (jedním směrem) |
| :--- | :---: | :---: | :---: | :---: |
| **PCIe 1.0** | 8b/10b | $2{,}5\text{ GT/s}$ | $250\text{ MB/s}$ | $4{,}0\text{ GB/s}$ |
| **PCIe 2.0** | 8b/10b | $5{,}0\text{ GT/s}$ | $500\text{ MB/s}$ | $8{,}0\text{ GB/s}$ |
| **PCIe 3.0** | 128b/130b | $8{,}0\text{ GT/s}$ | $\approx 985\text{ MB/s}$ | $\approx 15{,}75\text{ GB/s}$ |

*(Pozn.: Již jediná linka PCIe 1.0 ×1 má téměř dvojnásobnou jednosměrnou – a téměř čtyřnásobnou obousměrnou – propustnost oproti klasické 32bitové sběrnici PCI.)*

---

## 7. Integrované prvky, konektory a napájení (VRM)

### Integrované prvky
Na moderních základních deskách jsou standardně integrovány obvody, které dříve vyžadovaly samostatné karty:
- **Zvukový kodek** (AC'97, nověji Intel HD Audio – vícekanálový zvuk 5.1/7.1).
- **Síťový řadič (LAN)** – Fast Ethernet (100 Mbit/s) nebo Gigabit Ethernet (1 Gbit/s).
- Dříve integrované modemy; u levnějších a kancelářských desek též **integrovaná grafická karta** (součást severního mostu nebo nověji přímo procesoru).

### Interní a externí konektory
- **Napájecí konektory:** Hlavní **24pinový ATX konektor** (dříve 20pinový) dodávající $+3{,}3\text{ V}$, $+5\text{ V}$, $+12\text{ V}$ a pohotovostní $+5\text{ V}_{\text{SB}}$; samostatný **4pinový (ATX12V)** nebo **8pinový (EPS12V)** konektor v blízkosti CPU pro napájení procesoru.
- **Diskové konektory:** Moderní sériové porty **SATA** (Serial ATA – 1,5 / 3 / 6 Gbit/s), na starších deskách paralelní 40pinové konektory **PATA / IDE** a 34pinový konektor pro disketovou mechaniku (FDD).
- **Interní vývody (headery):** Připojení tlačítek a LED předního panelu skříně, čelní USB a audio porty, 3pinové/4pinové (PWM) konektory ventilátorů.
- **Zadní I/O panel:** Konektory **PS/2** (klávesnice, myš), porty **USB**, síťový **RJ-45**, analogové a optické audio výstupy, obrazové výstupy u integrované grafiky (**VGA, DVI, HDMI**), u starších či průmyslových desek sériový (**RS-232 / COM**) a paralelní (**LPT**) port nebo **FireWire (IEEE 1394)** a **eSATA**.

### Napájecí kaskáda VRM (*Voltage Regulator Module*)
Procesor vyžaduje velmi nízké, přesně stabilizované napětí (obvykle $1{,}0\text{–}1{,}4\text{ V}$) při vysokých proudech (desítky až přes $100\text{ A}$). Na základní desce vedle patice CPU je proto umístěna **vícefázová napájecí kaskáda VRM** (spínaný snižující DC/DC měnič z větve $+12\text{ V}$):
- Tvoří ji řídicí PWM kontrolér, výkonové **MOSFET tranzistory** (často chlazené pasivem), **tlumivky** (cívky) a filtrační **kondenzátory** (kvalitnější desky používají kondenzátory s pevným polymerovým dielektrikem).
- Více napájecích fází (např. 4+1, 8+2) rozděluje tepelnou zátěž, snižuje zvlnění napětí a zvyšuje stabilitu i životnost desky (zejména při přetaktování).

---

## 8. BIOS / UEFI a paměť CMOS

- **BIOS (*Basic Input/Output System*):** Základní **firmware** uložený v energeticky nezávislé paměti **Flash ROM** (dříve EPROM) na základní desce. Ihned po zapnutí počítače provede diagnostický test **POST** (*Power-On Self-Test*), inicializuje čipset, paměť a základní periferie (klávesnice, grafika, disky) a předá řízení zavaděči operačního systému.
- **UEFI (*Unified Extensible Firmware Interface*):** Moderní nástupce klasického 16bitového BIOSu – nabízí 32/64bitové prostředí, grafické rozhraní s ovládáním myší, podporu disků nad $2\text{ TB}$ (tabulka oddílů GPT), rychlejší start a bezpečnostní funkce (Secure Boot).
- **Paměť CMOS a záložní baterie:** Konfigurační nastavení BIOSu (pořadí bootování, časování pamětí, povolené porty) a obvod hodin reálného času (**RTC**) jsou uloženy v nízkoenergetické paměti CMOS SRAM zálohované lithiovou knoflíkovou baterií **CR2032** ($3\text{ V}$). Při jejím vybití se ztrácí čas a nastavení se vrací na výchozí hodnoty (toho se záměrně využívá i při resetu BIOSu pomocí jumperu *Clear CMOS*).

---

## 9. Využití

Základní desky tvoří základ každého stolního počítače, notebooku, serveru i průmyslového řídicího počítače. Výběr konkrétní desky rozhoduje o možnostech budoucího rozšíření (počet RAM slotů, PCIe, SATA), stabilitě napájení i kompatibilitě celého systému.
