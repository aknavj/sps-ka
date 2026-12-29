# 25. Počítačové sítě typu Peer-to-Peer – princip malých sítí, software

> **Téma:** Princip rovnocenných sítí Peer-to-Peer (P2P), malé lokální sítě a pracovní skupiny, distribuované P2P sítě na internetu, software pro P2P a srovnání s architekturou Klient–Server.

## 1. Základní princip architektury Peer-to-Peer (P2P)

**Peer-to-Peer** (zkratka **P2P**, česky *rovný s rovným*, někdy též *klient–klient*) je architektura počítačových sítí, ve které spolu jednotlivé uzly (počítače, pracovní stanice) komunikují **přímo mezi sebou** bez nutnosti centrálního dedikovaného serveru. Každý připojený počítač je rovnocenný – může současně vystupovat jako **klient** (využívá zdroje jiných počítačů) i jako **nededikovaný server** (poskytuje vlastní soubory, tiskárny či výpočetní kapacitu ostatním).

Opakem je centralizovaná architektura **klient–server**, ve které klienti přistupují ke sdíleným zdrojům a komunikují prostřednictvím jednoho či více vyhrazených (dedikovaných) serverů.

```text
   Architektura Peer-to-Peer (P2P)          Architektura Klient–Server

      [PC 1] <----------> [PC 2]                    [Server]
        ^  \              /  ^                     /   |    \
        |    \          /    |                    /    |     \
        |      \      /      |                   v     v      v
        |        \  /        |               [PC 1]  [PC 2]  [PC 3]
        |        /  \        |
        v      /      \      v
      [PC 4] <----------> [PC 3]
```

Pojem Peer-to-Peer se v praxi používá ve dvou odlišných kontextech:

1. **Malé lokální sítě (LAN – pracovní skupiny / Workgroup)** – domácnosti, malé kanceláře a dílny (obvykle do 10–20 stanic), kde si uživatelé navzájem sdílejí soubory, složky, tiskárny nebo připojení k internetu.
2. **Distribuované P2P sítě na internetu** – globální výměnné a komunikační sítě (např. BitTorrent, Gnutella, původní Napster, DC++, starší verze Skype), ve kterých si tisíce až miliony uživatelů vyměňují data přímo mezi sebou.

---

## 2. Malé lokální sítě P2P (pracovní skupiny)

V malé lokální síti (typicky propojené přes přepínač – *switch* – nebo Wi-Fi router) jsou počítače seskupeny do logické **pracovní skupiny** (angl. *Workgroup*). Neexistuje žádný centrální řadič domény ani jednotná databáze uživatelů.

### Role stanic v malé síti

V praxi rozlišujeme u stanic tři režimy fungování:

- **Klient (pracovní stanice)** – pouze přistupuje ke sdíleným prostředkům (souborům, tiskárnám) ostatních stanic, sám nic nesdílí.
- **Nededikovaný server** – stanice pracuje v režimu sdílení (*share*): zároveň slouží svému uživateli jako běžná pracovní stanice a současně poskytuje své disky či připojenou tiskárnu ostatním počítačům v síti. Toto je typický model P2P sítí.
- **Dedikovaný (vyhrazený, „obětovaný“) server** – jedna stanice v síti je vyhrazena výhradně k poskytování služeb ostatním a nepracuje na ní běžný uživatel. Zavedením dedikovaného serveru síť fakticky přechází k architektuře klient–server.

### Sdílení souborů a tiskáren

- **Sdílení souborů** – uživatel označí na svém disku vybranou složku jako sdílenou a nastaví jí přístupová práva (jen pro čtení, nebo i pro zápis). Ve Windows a Linuxu (prostřednictvím služby **Samba**) se ke sdílení používá protokol **SMB/CIFS** (*Server Message Block*), na systémech macOS též AFP/SMB.
- **Sdílení tiskáren** – tiskárna připojená lokálně (např. přes USB) k jednomu počítači je zpřístupněna ostatním stanicím v síti. Nevýhodou je, že počítač s připojenou tiskárnou musí být zapnutý (moderní síťové tiskárny s vlastním rozhraním Ethernet/Wi-Fi tuto nevýhodu odstraňují).

### Uživatelé, bezpečnost a správa práv

Zásadní slabinou malých P2P sítí je **decentralizovaná správa a ochrana dat**:

- **Lokální účty na každém počítači** – každý počítač spravuje vlastní databázi uživatelských účtů a hesel. Pokud má 10 uživatelů přistupovat k 10 počítačům s různými oprávněními, je nutné účty a hesla udržovat na každém stroji zvlášť.
- **Úrovně uživatelských účtů:**
  - **Administrátor (Supervisor / Správce)** – plná práva k instalaci softwaru, konfiguraci systému, vytváření účtů a nastavování sdílení na daném počítači.
  - **Privilegovaný / standardní uživatel** – může pracovat s aplikacemi a vlastními daty, případně přistupovat k vybraným sdíleným složkám podle přidělených oprávnění.
  - **Neprivilegovaný uživatel (Host / Guest)** – silně omezený účet určený pro dočasný přístup (např. jen ke čtení veřejných složek).
- **Rizika bezpečnosti a zálohování** – data jsou roztříštěna na lokálních discích jednotlivých uživatelů, což ztěžuje systematické zálohování i ochranu před neoprávněným smazáním, zneužitím či šířením malwaru.

> **Praktický limit:** Sítě P2P typu pracovní skupiny se doporučují maximálně pro **10 až 20 stanic**. Při větším počtu počítačů prudce roste administrativní náročnost a klesá bezpečnost i přehlednost.

---

## 3. Distribuované P2P sítě na internetu

V internetovém měřítku se architektura P2P využívá pro distribuci velkých objemů dat, hlasovou komunikaci a decentralizované služby.

Klíčovou vlastností distribuovaných P2P sítí je **škálovatelnost přenosové kapacity**: s rostoucím počtem uživatelů **celková dostupná přenosová kapacita sítě roste**, protože každý stahující uzel (peer) zároveň odesílá již stažené části ostatním. Naproti tomu u modelu klient–server se všichni klienti dělí o pevně danou šířku pásma centrálního serveru, takže při nárůstu uživatelů průměrná rychlost pro jednotlivce klesá.

### Typy internetových P2P sítí

| Typ P2P sítě | Princip fungování | Příklady |
| :--- | :--- | :--- |
| **Hybridní (s centrálním indexem)** | Centrální server (index/tracker) uchovává pouze seznam souborů a adresy uzlů; samotný přenos dat probíhá přímo mezi klienty. | Původní **Napster**, **BitTorrent** (s trackerem), **DC++** (huby) |
| **Čistě decentralizovaná (nestrukturovaná)** | Neexistuje žádný centrální prvek; dotazy na soubory se šíří mezi sousedními uzly (záplavové vyhledávání). | **Gnutella**, Freenet |
| **Strukturovaná (DHT)** | Ukládání informací o umístění dat do distribuované hašovací tabulky (*Distributed Hash Table*) bez centrálního serveru. | **BitTorrent** (s DHT / magnet linky), **Kademlia (eMule)** |
| **Komunikační a multimediální P2P** | Využití superuzlů (*supernodes*) nebo přímých spojení pro hlas, video a distribuci aktualizací. | Původní **Skype**, distribuce aktualizací OS a her |

---

## 4. Software pro sítě Peer-to-Peer

### Software pro malé lokální sítě (LAN)

1. **Historické nadstavby operačního systému MS-DOS:**
   - **Novell NetWare Lite** (později Personal NetWare) – lehká P2P nadstavba od firmy Novell pro malé sítě pod DOSem.
   - **Artisoft LANtastic** – velmi rozšířený P2P síťový systém pro DOS a rané verze Windows.
   - **Windows for Workgroups 3.11** – první verze Windows s integrovanou podporou pracovních skupin a sdílení souborů a tiskáren.
2. **Moderní operační systémy (vestavěná podpora P2P):**
   - **Microsoft Windows** (Windows 95, 98, ME, XP, Vista, 7 a novější) – vestavěná podpora **Pracovní skupiny (Workgroup)**, protokol SMB/CIFS, sdílení souborů a tiskáren (včetně domácích skupin).
   - **Linux / UNIX** – balík **Samba** (kompatibilní se sdílením Windows přes SMB/CIFS) nebo **NFS** (*Network File System*).
   - **macOS** – nativní podpora sdílení přes SMB a AFP.

### Software pro internetové P2P sítě

- **BitTorrent klienti:** µTorrent, qBittorrent, Transmission, Vuze (Azureus).
- **Klasické výměnné sítě:** DC++ (Direct Connect), eMule (eDonkey/Kademlia), LimeWire (Gnutella).
- **Komunikace a synchronizace:** původní Skype, Syncthing (přímá synchronizace souborů mezi zařízeními bez cloudu).

---

## 5. Srovnání Peer-to-Peer vs. Klient–Server

| Kritérium | Peer-to-Peer (pracovní skupina) | Klient–Server (doména) |
| :--- | :--- | :--- |
| **Pořizovací náklady** | Nízké – není potřeba drahý dedikovaný server ani serverový OS. | Vyšší – vyžaduje serverový hardware, serverový OS a klientské licence (CAL). |
| **Instalace a správa** | Jednoduchá v malé síti, nevyžaduje specialistu. | Složitější instalace, vyžaduje správce sítě, ale při velkém počtu PC šetří práci. |
| **Počet stanic** | Vhodné přibližně do **10–20 stanic**. | Škáluje od desítek po tisíce stanic. |
| **Zabezpečení a práva** | Slabší – decentralizované lokální účty na každém PC. | Vysoké – centrální autentizace a autorizace (např. Active Directory / LDAP). |
| **Zálohování dat** | Obtížné – data jsou rozptýlena na stanicích uživatelů. | Snadné a spolehlivé – data jsou centralizována na serveru (RAID, zálohy). |
| **Výkon a dostupnost** | Vypnutí jednoho PC znemožní přístup k jeho sdíleným datům; sdílení zatěžuje práci lokálního uživatele. | Server běží nepřetržitě (24/7) a je dimenzován na vysokou souběžnou zátěž. |
| **Odolnost proti výpadku jednoho uzlu** | Výpadek jedné stanice neohrozí zbytek sítě (chybí jen její zdroje). | Výpadek centrálního serveru může ochromit celou síť (řeší se redundancí/clustery). |

## 6. Shrnutí výhod a nevýhod P2P

**Výhody:**
- Nízké pořizovací náklady a rychlé zprovoznění bez speciálního serverového hardwaru a softwaru.
- Neexistuje jediný kritický bod selhání (*Single Point of Failure*) pro celou síť.
- V internetových P2P sítích roste celková přenosová kapacita s počtem připojených uživatelů.

**Nevýhody:**
- Decentralizovaná a nepřehledná správa uživatelských účtů a přístupových práv v LAN.
- Nižší úroveň zabezpečení a obtížné zálohování rozptýlených dat.
- Nededikovaný server má snížený výkon při souběžné práci lokálního uživatele a síťových požadavcích.
- Nevhodné pro větší firemní sítě (nad ~20 počítačů).
