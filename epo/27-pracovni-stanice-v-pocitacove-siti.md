# 27. Pracovní stanice v počítačové síti – vlastnosti, disková/bezdisková stanice, start

> **Téma:** Úloha a vlastnosti pracovní stanice v síti, rozdělení na diskové a bezdiskové stanice (tenký klient), postup startu bezdiskové stanice (Boot ROM, PXE) a přihlášení do sítě.

## 1. Úloha a vlastnosti pracovní stanice v síti

**Pracovní stanice** (angl. *workstation*, v síťovém pojetí též **klient**) je koncový počítač v počítačové síti, u kterého přímo pracuje uživatel. Zprostředkovává uživatelské rozhraní pro spouštění aplikací, zpracování dat a přístup ke sdíleným síťovým službám (souborovým, tiskovým, databázovým, poštovním či webovým serverům).

V širším technickém významu se pojmem *workstation* označují také vysoce výkonné specializované počítače určené pro technické výpočty, CAD/CAM a grafiku (s ECC pamětí a profesionálními grafickými kartami). V kontextu počítačových sítí je pracovní stanicí každý klientský počítač připojený do sítě.

### Hardwarové a softwarové požadavky

- **Hardwarové vybavení:**
  - Procesor (CPU) a operační paměť (RAM) dimenzované podle určení stanice (kancelářská práce vs. CAD/multimedia).
  - **Síťové rozhraní (NIC)** – integrovaná nebo přídavná síťová karta (Ethernet 100 Mbit/s / 1 Gbit/s, případně Wi-Fi); u bezdiskových stanic s podporou síťového startu (**Boot ROM / PXE**).
  - Lokální úložiště (HDD/SSD, optická mechanika) – pouze u diskových stanic; u bezdiskových chybí.
  - Periferie pro interakci s uživatelem (monitor, klávesnice, myš, zvukové rozhraní).
- **Softwarové vybavení:**
  - Klientský operační systém (např. Windows XP/7/10/11, Linux, macOS, historicky MS-DOS).
  - Síťové ovladače a komunikační protokoly (dnes především **TCP/IP**, historicky **IPX/SPX** či NetBEUI).
  - Síťový klient pro přihlášení do domény / pracovní skupiny a připojení síťových disků a tiskáren (SMB/CIFS, NFS, Active Directory, dříve Novell Client).
  - Aplikační software a bezpečnostní prvky (antivirus, lokální firewall, šifrování).

---

## 2. Rozdělení pracovních stanic

Podle toho, odkud stanice zavádí operační systém a kde probíhá hlavní část výpočtů, dělíme pracovní stanice na **diskové (tlusté klienty)** a **bezdiskové (tenké klienty)**.

### 2.1 Disková stanice (tlustý klient / *Fat Client*)

Disková stanice je plnohodnotný osobní počítač vybavený vlastním pevným diskem (HDD/SSD), případně dalšími lokálními mechanikami (dříve disketová mechanika FD, CD/DVD).

- **Start systému:** Po zapnutí provede BIOS/UEFI test hardwaru (**POST**), přečte zavaděč z lokálního disku (MBR/GPT) a zavede operační systém do paměti RAM. Teprve poté se inicializuje síťová karta a uživatel se přihlásí do sítě (např. k doménovému řadiči).
- **Zpracování dat:** Aplikace běží lokálně na procesoru a v paměti pracovní stanice; síť slouží hlavně k přenosu souborů, tisku a komunikaci se servery.
- **Výhody:** vysoký lokální výpočetní a grafický výkon, schopnost pracovat i při dočasném výpadku sítě (offline režim), menší zátěž na server a síťovou propustnost.
- **Nevýhody:** vyšší pořizovací cena a spotřeba energie, nutnost instalace a aktualizací OS/aplikací na každém stroji, větší riziko zavirování nebo odcizení dat uložených na lokálním disku, vyšší poruchovost mechanických částí (HDD, ventilátory).

### 2.2 Bezdisková stanice a tenký klient (*Diskless Workstation / Thin Client*)

Bezdisková stanice nemá vlastní pevný disk ani jiná lokální záznamová média – k síti je připojena přes síťovou kartu vybavenou čipem **Boot ROM** (nebo firmwarem s podporou **PXE**).

V praxi rozlišujeme dva provozní režimy:

1. **Síťový start lokálně běžícího OS (bezdisková stanice):** Obraz operačního systému se při startu stáhne po síti ze startovacího (**Boot**) serveru do paměti RAM stanice (případně se kořenový souborový systém připojí přes síť, např. NFS nebo iSCSI). Výpočty pak probíhají na procesoru stanice.
2. **Tenký klient (*Thin Client*) s terminálovými službami:** Stanice má jen minimální hardware (úsporný procesor bez ventilátoru, malá flash paměť se základním firmwarem/mini-OS). Veškeré aplikace běží na centrálním **terminálovém serveru**; po síti se přenáší pouze obrazovka k uživateli a vstupy z klávesnice/myši zpět na server.

#### Terminálové protokoly pro tenké klienty
- **RDP** (*Remote Desktop Protocol*) – protokol společnosti Microsoft (Windows Terminal Services / Remote Desktop Services).
- **VNC** (*Virtual Network Computing*, protokol RFB) – multiplatformní přenos vzdálené plochy.
- **X11 / XDMCP** – síťový grafický systém v prostředí UNIX/Linux (X-terminály).
- **Citrix ICA / HDX** a **SPICE** – optimalizované protokoly pro firemní virtualizaci desktopů (**VDI**).

---

## 3. Start bezdiskové stanice a přihlášení do sítě

### 3.1 Moderní síťový start pomocí PXE (*Preboot Execution Environment*)

Standard **PXE** (součást moderních síťových karet a BIOS/UEFI) zajišťuje bezdiskový start v sítích **TCP/IP** v následujících krocích:

```text
[Bezdisková stanice (PXE)]               [DHCP Server]        [TFTP / Boot Server]
       |                                       |                        |
       |--- 1. DHCPDISCOVER (s volbou PXE) --->|                        |
       |<-- 2. DHCPOFFER (IP + adresa TFTP +   |                        |
       |       název boot souboru) ------------|                        |
       |                                                                |
       |--- 3. Stažení zavaděče (NBP) přes protokol TFTP -------------->|
       |<-- 4. Zavaděč + jádro OS / obraz (TFTP, HTTP, NFS, iSCSI) -----|
       |                                                                |
       v
  [Spuštění OS v RAM a přihlášení uživatele]
```

1. **POST a inicializace PXE:** Firmware síťové karty převezme řízení bootování.
2. **Získání síťové konfigurace (DHCP):** Stanice vyšle všesměrový dotaz `DHCPDISCOVER`. DHCP server jí přidělí IP adresu, masku, bránu a navíc **IP adresu bootovacího (TFTP) serveru** a **název zaváděcího souboru** (např. `pxelinux.0` nebo `bootmgfw.efi`).
3. **Stažení zavaděče (TFTP):** Stanice si přes jednoduchý protokol **TFTP** (*Trivial File Transfer Protocol*, UDP port 69) stáhne síťový zavaděč do paměti RAM a spustí jej.
4. **Zavedení operačního systému:** Zavaděč stáhne jádro OS a kořenový obraz (přes TFTP, HTTP, NFS, SMB nebo iSCSI) a spustí operační systém.

### 3.2 Historický start stanice v síti Novell NetWare (DOS)

V klasických školních a firemních sítích **Novell NetWare** (90. léta) probíhal start bezdiskové stanice z čipu **Boot ROM** na síťové kartě (protokol **IPX/SPX**):

1. Obvod **Boot ROM** po zapnutí vyhledá v síti server Novell NetWare a přistoupí na systémový svazek do adresáře `SYS:\LOGIN`.
2. Vyhledá univerzální startovací obraz **`NET$DOS.SYS`** (obraz startovací diskety určený pro stanice v síti), stáhne jej do operační paměti RAM a spustí z něj MS-DOS.
3. Pro připojení síťového klienta se v přesném pořadí zavedou 4 klientské soubory (**architektura ODI** – *Open Data-Link Interface*):
   1. **`LSL.COM`** (*Link Support Layer*) – podpůrná vrstva síťového rozhraní; zprostředkovává komunikaci mezi ovladačem karty a síťovými protokoly.
   2. **Ovladač síťové karty (MLID)** – např. `NE2000.COM` nebo `3C5X9.COM`; musí přesně odpovídat typu instalované síťové karty.
   3. **`IPXODI.COM`** – implementace komunikačního protokolu **IPX/SPX**.
   4. **`VLM.EXE`** (*Virtual Loadable Module*, dříve `NETX.EXE`) – modulární zavaděč síťového klienta; provede **fyzické přihlášení** (připojení k serveru) a zpřístupní první síťový logický disk (typicky `F:\LOGIN`).
4. **Logické přihlášení uživatele:** Uživatel spustí příkaz **`LOGIN`** a zadá své **uživatelské jméno a heslo**. Po úspěšném ověření se vykoná přihlašovací skript (*login script*), který uživateli namapuje jeho síťové disky a tiskárny. Po skončení práce se uživatel odhlásí příkazem **`LOGOUT`**.

---

## 4. Podrobné srovnání: Disková stanice vs. Bezdisková stanice (tenký klient)

| Kritérium | Disková stanice (tlustý klient) | Bezdisková stanice / Tenký klient |
| :--- | :--- | :--- |
| **Lokální úložiště** | Vlastní HDD/SSD (příp. mechaniky). | Žádné (jen Boot ROM / malá Flash pro firmware). |
| **Centrální správa** | Náročnější – aktualizace a konfigurace probíhají na každém stroji (vyžaduje nástroje hromadné správy). | Velmi snadná – stačí aktualizovat jediný obraz OS nebo aplikace na serveru; porouchaný kus se jen vymění za jiný. |
| **Pořizovací a provozní náklady (TCO)** | Vyšší cena stanice, vyšší spotřeba energie (desítky až stovky W), kratší životnost (3–5 let). | Nižší cena koncového zařízení, velmi nízká spotřeba (5–20 W), tichý bezventilátorový provoz, dlouhá životnost (7–10 let); ale vyšší investice do výkonného serveru a licencí. |
| **Bezpečnost dat** | Nižší – data mohou zůstat na lokálním disku (riziko krádeže, úniku na USB, zavirování). | Velmi vysoká – na stanici nejsou žádná uživatelská data; vše zůstává bezpečně na centrálním serveru. |
| **Závislost na síti a serveru** | Nízká – lze dočasně pracovat i offline. | Absolutní – při výpadku sítě nebo serveru stanice vůbec nenastartuje ani nepracuje. |
| **Výkon pro náročné aplikace** | Vysoký (lokální CPU/GPU – 3D grafika, video, CAD). | Omezený pro náročnou 3D grafiku a multimédia (závisí na propustnosti sítě a výkonu serveru). |

---

## 5. Typické příklady nasazení

- **Běžná kancelářská pracoviště:** Diskové stanice připojené do firemní domény (Active Directory) s profily a dokumenty ukládanými na centrální file server.
- **Výkonné grafické, CAD/CAM a výpočetní stanice:** Výhradně výkonné diskové pracovní stanice (vícejádrové procesory Xeon/Workstation, velká ECC RAM, profesionální grafické karty NVIDIA Quadro / AMD FirePro, rychlé NVMe/RAID úložiště).
- **Školní učebny, knihovny, veřejné kiosky:** Velmi vhodné pro **bezdiskové stanice (PXE)** nebo **tenké klienty** – každé zapnutí načte čistý, nepoškozený systém a žáci nemohou trvale rozbít instalaci OS.
- **Call centra, bankovní přepážky, nemocnice a výrobní haly:** **Tenké klienty** s terminálovými službami – maximální ochrana citlivých dat (údaje pacientů a klientů nikdy neopustí server), tichý provoz a bezprašné pasivní chlazení.
