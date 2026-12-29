# 19. Síťové karty pro PC

> **Téma:** Blokové schéma síťové karty (NIC), fyzická MAC adresa, standardy kabelového Ethernetu (IEEE 802.3), bezdrátové karty Wi-Fi (IEEE 802.11), ovladače a komunikační protokoly.

**Síťová karta** (NIC – *Network Interface Card*, *netcard*, síťový adaptér) je hardwarové rozhraní, které umožňuje připojení počítače k počítačové síti (LAN, případně bezdrátové WLAN) a zprostředkovává fyzickou i linkovou komunikaci (1. a 2. vrstva referenčního modelu ISO/OSI).

---

## 1. Blokové schéma a hlavní části síťové karty

```text
+-------------------+      +---------------------+      +-------------------+      +-------------------+
| Sběrnice počítače |      |   MAC řadič / čip   |      |  PHY / Transceiver|      |   Konektor média  |
| (PCI / PCIe /     |<---->|  (Řízení přístupu,  |<---->|  (Kódování, převod|<---->|  (RJ-45 / optika  |
|  integrovaná)     |      |   rámce, CRC, DMA)  |      |   paralel. <->    |      |   / BNC / anténa) |
+-------------------+      +----+-----------+----+      |   sériový, budiče)|      +-------------------+
                                |           |           +-------------------+
                        +-------+           +-----------+
                        v                               v
               +-----------------+             +-----------------+
               |  Vyrovnávací    |             |  EEPROM / Flash |
               |  paměť (SRAM /  |             |  (MAC adresa,   |
               |  FIFO buffer)   |             |   konfigurace,  |
               +-----------------+             |   Boot ROM/PXE) |
               +-----------------+             +-----------------+
```

### Části síťové karty (historický i moderní pohled)
- **Řídicí obvod (MAC řadič / specializovaný mikroprocesor):** Neprovádí obecné výpočty jako CPU, ale řídí komunikaci mezi síťovou kartou a sběrnicí PC, sestavuje a rozbaluje ethernetové rámce, počítá kontrolní součty (CRC), kontroluje cílovou MAC adresu a využívá DMA pro přímý přenos do RAM (známí výrobci čipů: *Realtek, Intel, Broadcom, 3Com*).
- **Transceiver / PHY (*Physical Layer* + budiče):** Zajišťuje fyzickou vrstvu přenosu – obsahuje vysílač a přijímač (*transmitter/receiver*) a **budicí obvody** (zesilovače a oddělovací transformátory), které převádějí digitální signály na elektrické (příp. optické či rádiové) impulzy vhodné pro přenosové médium.
- **Vyrovnávací paměť (SRAM / FIFO buffer):** Rychlá statická paměť (u starších 10Mb/s karet např. velikosti $8\text{ k} \times 8\text{ b}$ = 8 kB, u moderních gigabitových karet desítky až stovky kB), která vyrovnává rozdíl mezi rychlostí sítě a okamžitou propustností sběrnice PC.
- **Paměť EEPROM (dříve EPROM):** Energeticky nezávislá paměť obsahující jedinečnou fyzickou **MAC adresu** síťové karty a základní konfigurační parametry (u starších ISA karet zde či na propojkách bývalo uloženo přerušení např. **IRQ 3** a bázové I/O adresy portů – např. pro ISA `280h–360h`, u PCI `E800h`).
- **Boot ROM (dříve patice pro EPROM, dnes součást Flash/BIOSu):** Umožňuje **startování bezdiskových stanic** po síti ze serveru – historicky v sítích Novell NetWare hledala Boot ROM na serveru zaváděcí obraz `NET$DOS.SYS`, u moderních karet využívá standard **PXE** (*Preboot Execution Environment*) nad protokoly DHCP a TFTP.
- **Propojky (JM – jumpery):** Používaly se výhradně u starších karet ISA pro ruční nastavení IRQ, I/O adresy a výběr konektoru; u moderních karet PCI/PCIe vše řeší automaticky **Plug & Play**.
- **Konektory (závislé na médiu a topologii):**
  - **RJ-45** (8P8C) – standardní konektor pro kroucenou dvojlinku (TP),
  - **BNC** – historický bajonetový konektor pro tenký koaxiální kabel (10BASE-2),
  - **AUI** (15pinový D-Sub) – historický konektor pro externí transceiver na tlustý koaxiální kabel (10BASE-5),
  - **SC / LC / SFP** – optické konektory pro vysokorychlostní optické sítě,
  - **SMA / RP-SMA** – konektor pro anténu u bezdrátových Wi-Fi karet.
- **Rozhraní k základní desce (Port / Sběrnice):** Starší karty používaly **ISA** a **PCI**; moderní samostatné karty využívají **PCI Express (PCIe ×1 / ×4)** nebo USB (externí adaptéry). Většina běžných PC má dnes gigabitovou síťovou kartu **integrovanou přímo na základní desce**.

---

## 2. Příprava dat a fyzická MAC adresa

### Příprava dat (sériový přenos)
Data se uvnitř počítače a po paralelní sběrnici přenášejí po skupinách bitů najednou (paralelně), zatímco po síťovém kabelu putují jako **jediný sériový tok bitů**.
- **Při vysílání:** Karta data převezme ze sběrnice do bufferu, zapouzdří je do **rámce** (přidá preambuli, zdrojovou a cílovou MAC adresu a kontrolní součet CRC/FCS) a transceiver je převede na sériový sled elektrických, optických nebo rádiových signálů (např. Manchester nebo 4B5B/PAM-5 kódování).
- **Při příjmu:** Transceiver signál dekóduje zpět na bity, MAC řadič ověří CRC a porovná cílovou adresu (zda rámec patří této kartě, případně zda jde o *broadcast/multicast*), a platná data předá operačnímu systému.

### MAC adresa (*Media Access Control*)
- Jedinečná fyzická adresa síťové karty vypálená výrobcem do její EEPROM. Standardní Ethernet MAC adresa (**EUI-48**) je **48bitová** (64bitová varianta EUI-64 se používá jen u speciálních protokolů, např. FireWire, ZigBee nebo pro odvození identifikátoru rozhraní IPv6).
- Zapisuje se jako **6 dvojic hexadecimálních číslic** oddělených dvojtečkou nebo pomlčkou, např. `00:1A:2B:3C:4D:5E`.
- **Struktura 48bitové MAC adresy:**
  - **Prvních 24 bitů (3 bajty) – OUI (*Organizationally Unique Identifier*):** Jednoznačný identifikátor výrobce přidělovaný organizací IEEE (např. Intel, Cisco, 3Com).
  - **Druhých 24 bitů (3 bajty):** Unikátní sériové číslo konkrétní síťové karty přidělené výrobcem.
- Speciální adresa `FF:FF:FF:FF:FF:FF` označuje **broadcast** (všesměrové vysílání všem stanicím v lokálním segmentu).

---

## 3. Standardy Ethernet (IEEE 802.3)

| Standard | Rychlost | Přenosové médium a konektor | Max. délka segmentu | Poznámka |
| :--- | :---: | :--- | :---: | :--- |
| **10BASE-5** | 10 Mb/s | Tlustý koaxiální kabel (50 $\Omega$), AUI | 500 m | Historický „Thick Ethernet“ (sběrnice) |
| **10BASE-2** | 10 Mb/s | Tenký koaxiální kabel RG-58 (50 $\Omega$), BNC | 185 m | Historický „Thin Ethernet“ (T-kusy + terminátory) |
| **10BASE-T** | 10 Mb/s | Kroucená dvojlinka UTP Kat. 3/5, RJ-45 (2 páry) | 100 m | Hvězdicová topologie (hub/switch) |
| **100BASE-TX** | 100 Mb/s | Kroucená dvojlinka UTP/STP Kat. 5, RJ-45 (2 páry) | 100 m | *Fast Ethernet*, podpora Full Duplex |
| **1000BASE-T** | 1 Gb/s | Kroucená dvojlinka UTP/STP Kat. 5e/6, RJ-45 (**všechny 4 páry**) | 100 m | *Gigabit Ethernet*, standard u moderních PC (kolem r. 2010), Full Duplex |

---

## 4. Bezdrátové síťové karty Wi-Fi (IEEE 802.11)

Bezdrátové síťové karty (PCI, PCIe, Mini PCIe v noteboocích, USB) přenášejí data pomocí rádiových vln v bezlicenčních pásmech ISM (**2,4 GHz** a **5 GHz**). Namísto kolizní detekce CSMA/CD používají metodu předcházení kolizím **CSMA/CA** (*Collision Avoidance*).

| Standard | Rok | Frekvenční pásmo | Max. teoretická rychlost | Poznámka |
| :--- | :---: | :---: | :---: | :--- |
| **802.11b** | 1999 | 2,4 GHz | 11 Mb/s | Starší standard, náchylný na rušení (Bluetooth, mikrovlnky) |
| **802.11a** | 1999 | 5 GHz | 54 Mb/s | Méně zarušené pásmo, menší dosah přes zdi |
| **802.11g** | 2003 | 2,4 GHz | 54 Mb/s | Zpětně kompatibilní s 802.11b, velmi rozšířený |
| **802.11n** | 2009 | 2,4 GHz i 5 GHz | **150–600 Mb/s** (běžně 300 Mb/s) | Technologie **MIMO** (více antén), šířka kanálu 40 MHz |

Pro zabezpečení bezdrátového přenosu podporují karty šifrování **WPA / WPA2 (AES)** (zastaralý protokol WEP je snadno prolomitelný).

---

## 5. Funkce, ovladače a komunikační protokoly

### Pokročilé funkce síťových karet
- **CSMA/CD (*Carrier Sense Multiple Access with Collision Detection*):** Přístupová metoda sdíleného poloduplexního Ethernetu (koaxiální sítě a huby) – karta před vysíláním poslouchá, zda je médium volné; pokud dvě stanice vyšlou současně, nastane kolize, obě přestanou vysílat a zkusí to znovu po náhodné době. V moderních přepínaných sítích se **switchem v plně duplexním režimu (Full Duplex)** kolize nevznikají.
- **Wake-on-LAN (WoL):** Umožňuje zapnout vypnutý nebo uspaný počítač na dálku po síti zasláním speciálního paketu (*Magic Packet* obsahujícího 16× opakovanou MAC adresu karty). Karta zůstává napájena ze zdroje ATX větví $+5\text{ V}_{\text{SB}}$.
- **Hardwarový offload (Checksum / TCP Segmentation Offload – TSO):** Moderní karty samy počítají kontrolní součty IP/TCP paketů a dělí velké bloky dat na pakety, čímž výrazně snižují zatížení hlavního procesoru při gigabitových přenosech.
- **Auto-Negotiation a Auto-MDI/MDI-X:** Automatické vyjednání nejvyšší společné rychlosti (10/100/1000 Mb/s) a duplexu + automatické překřížení vysílacích a přijímacích párů (odpadá nutnost kříženého kabelu pro přímé propojení dvou PC).

### Ovladač síťové karty (Driver)
- Softwarová vrstva v operačním systému, která zajišťuje komunikaci mezi jádrem OS (síťovým zásobníkem) a konkrétním čipem síťové karty.
- Závisí na typu čipu karty a operačním systému (historicky proslulé standardní ovladače např. **NE2000** od Novellu nebo **3c5x9** pro karty 3Com EtherLink III; moderně ovladače Realtek, Intel PRO/1000 aj.).

### Komunikační protokoly a síťová konfigurace
- Komunikační protokol definuje pravidla a formát výměny dat mezi počítači v síti:
  - **TCP/IP:** Univerzální standard současných sítí a internetu (Windows, Linux, macOS i novější verze Novell NetWare).
  - **IPX/SPX:** Historický proprietární protokol dřívějších verzí systému **Novell NetWare** (později nahrazen TCP/IP).
- V softwarové konfiguraci síťového adaptéru (ručně nebo automaticky pomocí serveru **DHCP**) se pro protokol TCP/IP nastavují klíčové parametry:
  - **IP adresa** (jedinečná logická adresa stanice v síti, např. `192.168.1.10`),
  - **Maska podsítě** (určuje síťovou a uzlovou část adresy, např. `255.255.255.0`),
  - **Výchozí brána (*Default Gateway*)** (IP adresa routeru pro komunikaci do jiných sítí a internetu),
  - **DNS servery** (primární a sekundární server pro překlad doménových jmen na IP adresy).
