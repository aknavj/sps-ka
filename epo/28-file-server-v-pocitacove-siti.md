# 28. File server v počítačové síti – úloha serveru v síti, typy serverů

> **Téma:** Úloha serveru v počítačové síti, specifika serverového hardwaru (ECC, RAID, redundantní napájení), funkce souborového serveru (file server) a přehled dalších typů síťových serverů.

## 1. Úloha serveru v počítačové síti

**Server** je výkonný počítač (případně specializovaný programový systém běžící na tomto počítači), který tvoří logické centrum počítačové sítě architektury klient–server. Jeho úkolem je **nepřetržitě poskytovat síťové služby, sdílené zdroje a centrální řízení** připojeným pracovním stanicím (klientům).

Základní požadavky kladené na každý síťový server jsou:
- **Vysoká spolehlivost a dostupnost** – nepřetržitý provoz 24 hodin denně, 7 dní v týdnu (24/7), minimalizace prostojů.
- **Vysoký výpočetní a I/O výkon** – schopnost obsluhovat desítky až tisíce souběžných požadavků klientů.
- **Velká kapacita a rychlost pamětí** – dostatek operační paměti RAM (pro mezipaměť/cache a běžící služby) i rychlá a rozšiřitelná disková pole.
- **Bezpečnost a snadná spravovatelnost** – ochrana dat před ztrátou i neoprávněným přístupem, možnost vzdáleného dohledu.

### Rozdělení serverů podle vyhrazení

1. **Dedikovaný (vyhrazený) server** – slouží **výhradně** jako server; nepracuje u něj běžný uživatel. Běží na něm specializovaný síťový operační systém (např. Linux/UNIX, Windows Server, historicky Novell NetWare). Používá se ve všech středních a větších sítích.
2. **Nededikovaný server** – slouží současně jako server poskytující sdílené prostředky i jako běžná pracovní stanice uživatele. Typický je pouze pro velmi malé sítě typu **Peer-to-Peer**.

---

## 2. Specifika serverového hardwaru

Serverový hardware se od běžného stolního PC zásadně liší konstrukcí zaměřenou na dlouhodobou zátěž, toleranci chyb a snadnou údržbu bez přerušení provozu:

- **Víceprocesorové základní desky a serverové CPU:** Desky se 2, 4 i více paticemi pro serverové procesory (např. Intel Xeon, AMD Opteron/EPYC) s velkou vyrovnávací pamětí cache a vysokým počtem jader i PCIe linek.
- **Paměti ECC RAM (*Error-Correcting Code*):** Speciální operační paměti s přidanými paritními/kontrolními bity, které dokážou za chodu **detekovat a automaticky opravit jednobitové chyby** a detekovat dvoubitové chyby. Zabraňují tichému poškození dat i pádům systému.
- **Disková pole RAID (*Redundant Array of Independent Disks*):** Spojení více fyzických disků (často s průmyslovým rozhraním **SAS** nebo dříve **SCSI**) do jednoho logického svazku pro zvýšení rychlosti a/nebo odolnosti proti selhání disku.
- **Redundantní napájecí zdroje a chlazení:** Server obsahuje dva a více napájecích zdrojů (zapojení $1+1$ nebo $N+1$) zapojených ideálně na nezávislé napájecí větve. Při poruše jednoho zdroje převezme zátěž druhý bez výpadku. Obdobně jsou zdvojeny i ventilátory.
- **Komponenty Hot-Swap (výměna za chodu):** Pevné disky, napájecí zdroje a ventilátory lze v případě poruchy vyjmout a nahradit novým kusem **bez vypnutí serveru**.
- **Záložní zdroj UPS (*Uninterruptible Power Supply*):** Akumulátorový zdroj chránící server před výpadky a přepětím v elektrické síti; překlene krátké výpadky a při delším výpadku zajistí řízené bezpečné vypnutí serveru.
- **Konstrukční provedení skříní:**
  - **Rackové servery (19")** – montují se do standardizovaných stojanových rozvaděčů (*racků*). Výška se udává v jednotkách **U** ($1\text{ U} = 1{,}75\text{ palce} = 44{,}45\text{ mm}$), nejčastěji **1U až 4U**.
  - **Blade servery** – extrémně husté zásuvné moduly ve společném šasi se sdíleným napájením, chlazením a síťovým přepínačem.
  - **Tower servery** – samostatně stojící skříně pro menší firmy bez rozvaděče.
- **Vzdálená hardwarová správa (Out-of-Band):** Samostatný řídicí čip na desce (standard **IPMI**, např. HP **iLO**, Dell **iDRAC**), který umožňuje správci server zapnout, restartovat nebo sledovat obrazovku a teploty na dálku i při zamrzlém OS.

### Přehled nejčastějších úrovní RAID

| Úroveň RAID | Min. disků | Princip | Využitelná kapacita ($N$ disků kapacity $C$) | Odolnost proti výpadku | Typické použití |
| :--- | :---: | :--- | :---: | :--- | :--- |
| **RAID 0** | 2 | Prokládání (*striping*) bez redundance | $N \cdot C$ | 0 disků (výpadek 1 disku zničí vše) | Dočasná data, maximální rychlost |
| **RAID 1** | 2 | Zrcadlení (*mirroring*) | $C$ (50 %) | 1 disk (u 2 disků) | Operační systém serveru, malá kritická data |
| **RAID 5** | 3 | Prokládání s distribuovanou paritou | $(N - 1) \cdot C$ | 1 disk | Souborové servery (dobrý poměr cena/bezpečnost) |
| **RAID 6** | 4 | Prokládání s dvojitou paritou | $(N - 2) \cdot C$ | 2 disky | Velká disková pole s vysokou spolehlivostí |
| **RAID 10 (1+0)** | 4 | Prokládání zrcadlených dvojic | $\frac{N}{2} \cdot C$ (50 %) | 1 disk v každé dvojici | Databázové a vysoce zatížené servery |

---

## 3. Funkce file serveru (souborového serveru)

**File server (FS)** je specializovaný server sloužící k **centralizovanému ukládání, správě a sdílení souborů** uživatelů v počítačové síti. V klasických firemních sítích (např. Novell NetWare, Windows Server) bývá základním a nejvýznamnějším prvkem sítě.

### Hlavní úkoly file serveru

1. **Centralizované úložiště a sdílení dat:** Uživatelé ukládají pracovní dokumenty, projekty i domovské složky na síťové disky serveru, nikoli na lokální disky pracovních stanic. To umožňuje týmovou spolupráci a přístup k vlastním datům z libovolné stanice v síti.
2. **Řízení přístupových práv (autorizace):** Pomocí seznamů řízení přístupu (**ACL** – *Access Control Lists*) správce přesně definuje, který uživatel nebo skupina smí danou složku či soubor číst, zapisovat, upravovat nebo mazat.
3. **Správa diskových kvót:** Omezení maximálního prostoru, který smí jednotlivý uživatel nebo oddělení na serveru obsadit.
4. **Centralizované zálohování:** Protože jsou všechna důležitá data na jednom místě, lze snadno automatizovat pravidelné zálohování (plné, inkrementální, diferenciální zálohy na pásky, externí pole či vzdálenou lokalitu; v praxi pravidlo **3–2–1**). Pozor: **RAID nenahrazuje zálohování** (nechrání před omylem smazanými soubory ani ransomwarem).
5. **Zamykání souborů (*file locking*):** Zabraňuje tomu, aby si dva uživatelé současným zápisem přepsali a poškodili tentýž dokument.

### Síťové souborové protokoly a specializovaná úložiště

- **SMB / CIFS** (*Server Message Block / Common Internet File System*) – hlavní protokol pro sdílení souborů a tiskáren v prostředí Microsoft Windows (a přes službu **Samba** i na Linuxu a macOS).
- **NFS** (*Network File System*) – standardní protokol pro sdílení souborových systémů v prostředí UNIX a Linux.
- **FTP / FTPS / SFTP** – protokoly pro přenos souborů především přes WAN a Internet (FTPS a SFTP přidávají šifrování).
- **NAS (*Network Attached Storage*)** – jednoúčelový souborový server (často kompaktní síťové zařízení s RAID polem), který poskytuje úložiště na **souborové úrovni** přes běžnou síť Ethernet (SMB, NFS).
- **SAN (*Storage Area Network*)** – vyhrazená vysokorychlostní úložná síť (přes **Fibre Channel** nebo **iSCSI**), která serverům zpřístupňuje disky na **blokové úrovni** (server vidí vzdálené pole jako vlastní lokální disk).

---

## 4. Přehled dalších typů serverů v síti

V menších sítích může jeden fyzický počítač (často pomocí virtualizace) zastávat více rolí současně; ve velkých sítích bývají role odděleny na samostatné servery:

| Typ serveru | Zkratka / název | Hlavní funkce v síti |
| :--- | :--- | :--- |
| **Souborový server** | **FS** (*File Server*) | Centrální ukládání, sdílení a zálohování souborů, řízení přístupových práv (SMB, NFS). |
| **Tiskový server** | **PS** (*Print Server*) | Správa sdílených tiskáren, tvorba tiskových front (*spooling*), správa ovladačů a oprávnění k tisku. |
| **Startovací server** | **BS** (*Boot Server*) | Poskytuje obraz operačního systému a zavaděč pro start bezdiskových stanic (dříve Novell Boot ROM, dnes **PXE + TFTP**). |
| **Přístupový server** | **AS** (*Access Server*) | Zajišťuje zabezpečené připojení vzdálených uživatelů do lokální sítě (dříve telefonní modemy / RAS, dnes **VPN** koncentrátory). |
| **Databázový server** | **DB Server** | Provoz databázového systému (RDBMS – např. PostgreSQL, MySQL, MS SQL, Oracle), zpracování SQL dotazů a transakcí. |
| **Webový server** | **HTTP(S) Server** | Poskytování webových stránek a aplikací přes protokoly HTTP/HTTPS (Apache, Nginx, Microsoft IIS). |
| **Poštovní server** | **Mail Server** | Přijímání, ukládání a odesílání elektronické pošty (protokoly SMTP, IMAP, POP3; např. Microsoft Exchange, Postfix). |
| **Aplikační / terminálový server** | **App / Terminal Server** | Běh podnikových aplikací (ERP, účetnictví) nebo vzdálených ploch pro tenké klienty (RDP, Citrix). |
| **Autentizační server / řadič domény** | **DC** (*Domain Controller*) | Centrální správa uživatelských účtů, hesel, politik a ověřování identity (**Active Directory**, **LDAP**, **Kerberos**, RADIUS). |
| **DHCP a DNS server** | **DHCP / DNS** | **DHCP** automaticky přiděluje síťovou konfiguraci (IP, masku, bránu); **DNS** překládá doménová jména na IP adresy. |
| **Proxy server** | **Proxy** | Prostředník mezi klienty a internetem – ukládá často navštěvovaný obsah do mezipaměti (*cache*), filtruje provoz a skrývá vnitřní adresy. |
| **Komunikační brána** | **Gateway** | Propojuje sítě používající rozdílné protokoly nebo architektury (např. e-mailová brána, VoIP brána mezi IP sítí a klasickou telefonní sítí). |
