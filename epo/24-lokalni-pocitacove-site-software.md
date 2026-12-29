# 24. Lokální počítačové sítě – software

> **Téma:** Architektury síťových služeb, síťové operační systémy (Novell NetWare, Windows Server, Linux/Unix), modely ISO/OSI a TCP/IP, síťové protokoly a správa uživatelů a přístupových práv.

Aby mohly počítače propojené síťovým hardwarem vzájemně komunikovat, sdílet data, tiskárny a síťové služby, je nezbytné **síťové programové vybavení** – tedy síťové operační systémy (NOS), komunikační protokoly, adresářové služby a bezpečnostní software.

---

## 1. Architektury síťových služeb

1. **Klient–Server (*Client–Server*):**
   - Vyhrazený výkonný počítač (**server**) poskytuje centralizované síťové služby (**souborové, tiskové, komunikační, aplikační, databázové**), řídí autentizaci uživatelů a bezpečnostní politiky.
   - Pracovní stanice (**klienti**) tyto služby využívají.
   - *Výhody:* Centralizovaná správa, vysoká bezpečnost, snadné zálohování a škálovatelnost pro střední a velké sítě.
2. **Peer-to-Peer (P2P – rovný s rovným):**
   - Neexistuje dedikovaný centrální server – role klienta i serveru je nainstalována přímo na každém počítači (každý uživatel sdílí své složky či tiskárnu ostatním).
   - *Výhody:* Jednoduchost, nulové náklady na server; vhodné jen pro malé domácí či kancelářské sítě (do cca 10 PC).

---

## 2. Síťové operační systémy (NOS)

### Novell NetWare
Historicky mimořádně úspěšný síťový operační systém (verze **3.x, 4.x, 5.x, 6.x**; později nástupce *Open Enterprise Server* nad Linuxem), proslulý vysokou stabilitou, rychlostí souborových služeb a **nenáročností na hardware**.

- **Souborový systém a svazky (Volumes):**
  - Používá vlastní kořenový souborový systém (NetWare File System / NSS), kořenové adresáře leží v rámci logických **svazků**:
    1. Základní systémový svazek **`SYS:`** – musí obsahovat systémové soubory NetWare a vyčlenit se na něj dostatek místa podle velikosti operační paměti a potřeb systému.
    2. Další datové svazky (**až 64 svazků**): **`VOL1:` až `VOL63:`** (lze je libovolně přejmenovat, např. `DATA:`, `USERS:`), mezi které se rozdělí zbývající kapacita disků.
- **Adresářová služba NDS (*Novell Directory Services*, později *eDirectory*):**
  - Od verze **NetWare 4.x** se se všemi prostředky sítě (uživatelé, skupiny, počítače, servery, svazky disků, tiskárny) pracuje jako s **objekty** uloženými v hierarchické stromové databázi **NDS**.
  - Jednotlivé větve stromu se nazývají **kontexty**. Některé objekty vznikají automaticky při instalaci (jsou neodstranitelné), další vytváří správce při konfiguraci sítě.
  - **Tři základní typy objektů v NDS:**
    1. **`Root` (kořen):** Nejvyšší objekt celé hierarchie NDS; v síti je právě jeden.
    2. **Kontejnerové / uzlové objekty (*Container objects*):** Logické objekty, které větví strom NDS a obsahují další objekty (např. *Country* `C`, *Organization* `O`, *Organizational Unit* `OU`).
    3. **Koncové / listové objekty (*Leaf objects*):** Představují konkrétní fyzické či logické entity sítě (uživatel, skupina, server, tiskárna, svazek) – nemohou již obsahovat podřízené objekty.
- **Start serveru Novell NetWare:**
  - Server tradičně startoval z malého diskového oddílu **MS-DOS** (`config.sys`, `autoexec.bat`), odkud se spustil jádrový zavaděč **`server.exe`**.
  - Ten následně zpracoval dva klíčové konfigurační skripty:
    - **`startup.ncf`** – zavedení ovladačů diskových řadičů a souborového systému (ještě před připojením svazku `SYS:`),
    - **`autoexec.ncf`** – nastavení názvu serveru, síťových karet, protokolů (IPX/SPX, od verze 5 nativně TCP/IP) a spuštění síťových služeb (NLM moduly).

### Další hlavní síťové operační systémy (kolem r. 2010)
- **Microsoft Windows Server (Windows NT / 2000 / 2003 / 2008 / 2008 R2):** Dominantní podnikový serverový systém pro sítě PC. Centralizovanou správu domény, uživatelů, stanic a bezpečnostních politik (GPO) zajišťuje adresářová služba **Active Directory (AD)** založená na protokolech LDAP, DNS a Kerberos.
- **Linux / Unix (Debian, Ubuntu Server, Red Hat Enterprise Linux, SUSE, FreeBSD):** Otevřené, vysoce stabilní a bezpečné serverové systémy s nízkými nároky na hardware a bez licenčních poplatků na klienta. Dominantní v oblasti webových, poštovních, DNS a proxy serverů (služby Apache, Postfix, BIND, **Samba** pro sdílení souborů s Windows, **OpenLDAP**).

---

## 3. Referenční model ISO/OSI a model TCP/IP

Pro standardizaci síťové komunikace různých výrobců slouží vrstvové modely – teoretický **7vrstvý referenční model ISO/OSI** a praktický **4vrstvý model TCP/IP**. Každá vrstva poskytuje služby vrstvě nad sebou a při vysílání přidává k datům vlastní hlavičku (**zapouzdření / enkapsulace**).

| Vrstva ISO/OSI | Název vrstvy | Jednotka dat (PDU) | Vrstva TCP/IP | Příklady protokolů a prvků |
| :---: | :--- | :---: | :---: | :--- |
| **7** | **Aplikační** (*Application*) | Data | **Aplikační** | HTTP, HTTPS, FTP, SMTP, DNS, DHCP, SMB, SSH |
| **6** | **Prezentační** (*Presentation*) | Data | *(součást Aplikační)* | Kódování znaků (UTF-8), komprese, šifrování (SSL/TLS) |
| **5** | **Relační** (*Session*) | Data | *(součást Aplikační)* | Navazování, správa a ukončování relací (NetBIOS, RPC) |
| **4** | **Transportní** (*Transport*) | Segment / Datagram | **Transportní** | **TCP** (spolehlivý), **UDP** (rychlý nespojovaný), porty |
| **3** | **Síťová** (*Network*) | Paket | **Síťová (Internet)** | **IP** (IPv4/IPv6), ICMP, ARP, směrování (Router) |
| **2** | **Linková** (*Data Link*) | Rámec (*Frame*) | **Vrstva síťového rozhraní** | Ethernet (IEEE 802.3), Wi-Fi (802.11), MAC, Switch |
| **1** | **Fyzická** (*Physical*) | Bity / Signál | *(součást rozhraní)* | Kabely (TP, optika), konektory, signály, Hub, Repeater |

---

## 4. Síťové protokoly

### Historické a lokální protokoly
- **IPX/SPX (*Internetwork Packet Exchange / Sequenced Packet Exchange*):** Nativní protokolový zásobník starších sítí **Novell NetWare** (verze 3.x–4.x). Jednoduchá automatická konfigurace v LAN, ale nevhodný pro globální internet $\rightarrow$ nahrazen TCP/IP.
- **NetBEUI (*NetBIOS Extended User Interface*):** Jednoduchý, velmi rychlý protokol pro malé lokální sítě Windows (95/98/NT). **Není směrovatelný** (neumí projít přes router do jiné sítě) $\rightarrow$ zcela nahrazen TCP/IP.

### Rodina protokolů TCP/IP (standard LAN i internetu)
- **IP (*Internet Protocol* – IPv4 / IPv6):** Síťová vrstva (L3). Zajišťuje logické adresování stanic (IPv4: 32 bitů, např. `192.168.1.10`; IPv6: 128 bitů) a směrování paketů napříč sítěmi.
- **TCP (*Transmission Control Protocol*):** Transportní vrstva (L4). **Spojovaný a spolehlivý** protokol – navazuje spojení (*three-way handshake*), kontroluje doručení a pořadí segmentů, ztracené pakety znovu posílá (používá HTTP, FTP, e-mail).
- **UDP (*User Datagram Protocol*):** Transportní vrstva (L4). **Nespojovaný a nespolehlivý**, ale s minimální režií a zpožděním – nečeká na potvrzení doručení (používá DNS, DHCP, VoIP telefonie, streamování videa, online hry).

### Klíčové aplikační a infrastrukturní protokoly

| Protokol | Výchozí port (TCP/UDP) | Účel a funkce |
| :--- | :---: | :--- |
| **DHCP** | UDP 67 / 68 | Automatické přidělování IP adresy, masky, výchozí brány a DNS serverů připojeným stanicím. |
| **DNS** | UDP/TCP 53 | Překlad čitelných doménových jmen (např. `www.seznam.cz`) na číselné IP adresy. |
| **HTTP / HTTPS** | TCP 80 / 443 | Přenos webových stránek (HTTPS přidává šifrování přes SSL/TLS). |
| **FTP / SFTP** | TCP 20, 21 / 22 | Přenos souborů mezi klientem a serverem (SFTP bezpečně šifrovaný nad SSH). |
| **SMTP / POP3 / IMAP** | TCP 25 / 110 / 143 | Elektronická pošta – odesílání (SMTP) a stahování/správa pošty na serveru (POP3, IMAP). |
| **SMB / CIFS** | TCP 445 | Sdílení souborů a tiskáren v sítích **Windows** (a v Linuxu pomocí služby **Samba**). |
| **NFS** | TCP/UDP 2049 | *Network File System* – nativní protokol pro sdílení souborových systémů v sítích **Unix / Linux**. |

---

## 5. Správa uživatelů, práv a síťová bezpečnost

### Centralizovaná správa uživatelů a práv
V podnikových a školních sítích se práva k souborům, složkám, tiskárnám a stanicím nespravují na každém PC zvlášť, ale centrálně v adresářové službě (**Active Directory** u Windows Server, **NDS / eDirectory** u Novellu, **LDAP** u Linuxu):
- **Autentizace (ověření identity):** Přihlášení uživatele jménem a heslem (příp. čipovou kartou) – zajišťují bezpečné protokoly jako **Kerberos**.
- **Autorizace (přístupová práva – ACL):** Určuje, co smí ověřený uživatel nebo **skupina uživatelů** (např. *Administrátoři, Učitelé, Žáci*) dělat s konkrétními zdroji (čtení, zápis, spuštění, mazání, změna práv). Práva se přiřazují přednostně skupinám podle zásady nejmenších nutných oprávnění.

### Základy síťové bezpečnosti
- **Firewall (síťová brána / paketový filtr):** Softwarový (na stanici/serveru) nebo hardwarový (na routeru) prvek, který kontroluje příchozí i odchozí síťový provoz a na základě bezpečnostních pravidel (IP adresy, porty, stav spojení) jej povoluje nebo blokuje.
- **VPN (*Virtual Private Network*):** Vytváří zabezpečený **šifrovaný tunel** (např. protokoly **IPsec, OpenVPN, L2TP**) přes veřejný nedůvěryhodný internet, který umožňuje vzdáleným pracovníkům nebo pobočkám bezpečně přistupovat do interní firemní sítě LAN.
- **Šifrování přenosů a ochrana koncových stanic:** Používání šifrovaných protokolů (HTTPS, SSH, WPA2 na Wi-Fi), pravidelné aktualizace operačních systémů, centrálně spravovaný antivirový a antispamový software a pravidelné zálohování serverových dat.
