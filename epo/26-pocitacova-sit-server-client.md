# 26. Počítačová síť Server–Client – LAN, WAN, MAN, Internet, VoIP

> **Téma:** Architektura Klient–Server, rozdělení počítačových sítí podle rozlohy (PAN, LAN, MAN, WAN), architektura a služby internetu (TCP/IP, DNS, HTTP) a internetová telefonie VoIP.

## 1. Architektura Klient–Server

Architektura **klient–server** (*Server–Client*) je centralizovaný model počítačové sítě, ve kterém jsou role připojených zařízení jasně odděleny:

- **Server** – výkonný, obvykle vyhrazený (dedikovaný) počítač s nepřetržitým provozem (24/7), který poskytuje sdílené zdroje a služby (souborové úložiště, tisk, databáze, webové stránky, ověřování uživatelů, přidělování IP adres).
- **Klient (pracovní stanice)** – počítač nebo aplikace, která se připojuje k serveru, zasílá mu požadavky a zobrazuje nebo dále zpracovává vrácené výsledky.

### Princip komunikace (požadavek – odpověď)

Komunikace probíhá v režimu **request–response** (požadavek–odpověď):

1. Server naslouchá na určeném síťovém portu a čeká na spojení.
2. Klient iniciuje spojení a odešle konkrétní požadavek (např. HTTP `GET` pro načtení webové stránky nebo SQL dotaz do databáze).
3. Server požadavek ověří (autentizace a autorizace), zpracuje jej a odešle klientovi odpověď.

```text
  [Klient]  ---- 1. Požadavek (Request) ---->  [Server]
  [Klient]  <--- 2. Odpověď (Response)  -----  [Server]
```

### Výhody, nevýhody a srovnání s P2P

- **Výhody:** centrální správa uživatelů a přístupových práv (např. doména Active Directory), vysoká úroveň bezpečnosti, snadné centrální zálohování dat, vysoká dostupnost služeb (24/7) a dobrá škálovatelnost pro desítky až tisíce klientů.
- **Nevýhody:** vyšší pořizovací a provozní náklady (serverový HW, licence serverového OS, odborný správce), závislost sítě na funkčnosti serveru (při výpadku serveru jsou služby nedostupné – řeší se zálohováním a redundancí), omezená šířka pásma serveru při velkém počtu souběžných klientů.
- **Rozdíl oproti P2P:** V P2P síti jsou všechny stanice rovnocenné a sdílejí si data přímo bez centrálního uzlu (vhodné do ~10–20 PC); architektura klient–server soustřeďuje data a řízení na dedikovaný server a tvoří základ firemních sítí i celého internetu.

---

## 2. Rozdělení počítačových sítí podle rozlohy

Počítačové sítě se tradičně rozdělují podle geografického rozsahu na **PAN**, **LAN**, **MAN** a **WAN**.

### Přehledová srovnávací tabulka

| Typ sítě | Celý název | Geografický dosah | Typické přenosové rychlosti | Hlavní technologie a média | Příklady použití |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **PAN** | Personal Area Network (osobní síť) | do 10 m (okolí jedné osoby) | stovky kbit/s až stovky Mbit/s | Bluetooth, IrDA, USB, ZigBee | Propojení mobilu, sluchátek, chytrých hodinek a notebooku |
| **LAN** | Local Area Network (místní síť) | do 1–2 km (byt, budova, areál školy/firmy) | 100 Mbit/s až 10+ Gbit/s | Ethernet (UTP/STP, optika), Wi-Fi (IEEE 802.11) | Domácí síť, firemní kanceláře, školní učebny |
| **MAN** | Metropolitan Area Network (metropolitní síť) | cca 5–100 km (město, aglomerace) | desítky Mbit/s až desítky Gbit/s | Optické vlákno (Metro Ethernet, SONET/SDH), bezdrátové spoje (Wi-Fi, WiMAX, mikrovlnné spoje) | Propojení poboček ve městě, městské kabelové a bezdrátové sítě, páteře operátorů |
| **WAN** | Wide Area Network (rozlehlá síť) | nad 100 km (státy, kontinenty, celý svět) | desítky kbit/s až Tbit/s (páteře) | Optické podmořské a dálkové kabely, MPLS, xDSL, mobilní sítě, satelity | **Internet**, mezinárodní korporátní sítě (VPN), bankovní sítě |

### LAN – místní síť (*Local Area Network*)

Místní síť pokrývá omezenou oblast (domácnost, kancelář, budovu nebo areál firmy/školy do cca 1–2 km) a obvykle je ve vlastnictví a správě jedné organizace. Vyznačuje se vysokými přenosovými rychlostmi (řádově stovky Mbit/s až jednotky Gbit/s) a nízkou latencí. Dnes dominují technologie **Ethernet** (kabelová) a **Wi-Fi** (bezdrátová). LAN bývá přes směrovač (*router*) připojena k síti MAN nebo WAN (Internetu) a může obsahovat lokální servery (souborový, tiskový, DHCP, DNS, proxy).

Fyzická infrastruktura sítě LAN se dělí na dvě skupiny prvků:

- **Pasivní prvky** – nemění ani nezesilují elektrický či optický signál a nevyžadují elektrické napájení. Patří sem metalické kabely (**UTP/STP** – kroucená dvojlinka), optické kabely, konektory (**RJ-45**), zásuvky, propojovací pole (*patch panely*) a rozvaděče (*racky*).
- **Aktivní prvky** – vyžadují napájení a aktivně pracují se signálem či síťovými rámci/pakety. Patří sem síťové karty (**NIC**), opakovače (*repeater*), rozbočovače (*hub*), přepínače (**switch**), směrovače (**router**) a bezdrátové přístupové body (**AP**).

**Metalická kabeláž (přímý vs. křížený kabel):**
- **Přímý (nekřížený) kabel (*straight-through*)** – má na obou koncích stejné zapojení vodičů (např. T568B – T568B). Používá se pro propojení odlišných typů zařízení (např. PC ↔ switch, switch ↔ router).
- **Křížený kabel (*crossover*)** – vysílací páry jednoho konce jsou spojeny s přijímacími páry druhého konce (T568A – T568B). Tradičně sloužil pro propojení dvou stejných zařízení (PC ↔ PC, switch ↔ switch). Moderní síťové karty a přepínače (zejména Gigabit Ethernet) podporují funkci **Auto-MDI/MDI-X**, která křížení provádí automaticky.

### MAN – metropolitní síť (*Metropolitan Area Network*)

Metropolitní síť pokrývá území města nebo městské aglomerace (řádově desítky až cca 100 km). Technicky propojuje několik lokálních sítí LAN (například jednotlivé budovy univerzity, městských úřadů nebo firemních poboček) vysokorychlostními spoji. Jako přenosové médium se využívají především **optická vlákna** (vysoká kapacita a odolnost proti rušení) a směrové bezdrátové spoje (Wi-Fi v pásmech 5/10/60 GHz, WiMAX, mikrovlnné pojítka).

### WAN – rozlehlá síť (*Wide Area Network*)

Rozlehlá síť spojuje lokální a metropolitní sítě na velké geografické vzdálenosti (regiony, státy, kontinenty). Přenosové rychlosti se značně liší podle použité technologie – od historických desítek kbit/s (vytáčené linky) přes desítky a stovky Mbit/s (xDSL, LTE/5G, kabelové připojení) až po desítky Gbit/s a Tbit/s na páteřních optických trasách. Sítě WAN mohou být **veřejné** (největším příkladem je **Internet**) nebo **soukromé** (pronajaté okruhy, MPLS sítě, šifrované **VPN** tunely mezi pobočkami firem).

---

## 3. Internet

**Internet** je celosvětová počítačová „supersíť“ (síť sítí), která propojuje statisíce dílčích akademických, komerčních, vládních a soukromých sítí pomocí jednotné rodiny komunikačních protokolů **TCP/IP**.

### Struktura a směrování

Internet nemá jediný centrální řídicí počítač – tvoří jej hierarchie autonomních systémů a poskytovatelů připojení (**ISP** – *Internet Service Provider*):
- **Páteřní sítě (Tier 1)** – nadnárodní operátoři propojení vysokokapacitními optickými linkami a výměnnými uzly (**IXP**, v ČR např. **NIX.CZ**).
- **Regionální a lokální ISP (Tier 2, Tier 3)** – zprostředkovávají připojení firmám a domácnostem.
- **Směrování (Routing)** – přenos paketů mezi sítěmi zajišťují směrovače (*routery*) na základě směrovacích tabulek a dynamických směrovacích protokolů (vnitřní protokoly např. **OSPF**, mezi autonomními systémy páteřní protokol **BGP**).

### Rodina protokolů TCP/IP

Architektura TCP/IP má 4 vrstvy (zjednodušení 7vrstvého modelu ISO/OSI):

1. **Vrstva síťového rozhraní** – fyzický přenos rámců (Ethernet, Wi-Fi, PPP).
2. **Síťová (internetová) vrstva** – logické adresování a směrování paketů (**IPv4**, **IPv6**, ICMP).
3. **Transportní vrstva** – doručení dat mezi procesy (pomocí čísel portů):
   - **TCP** (*Transmission Control Protocol*) – spojovaný, spolehlivý protokol (potvrzování, oprava pořadí a ztracených paketů; např. WWW, e-mail, FTP).
   - **UDP** (*User Datagram Protocol*) – nespojovaný, rychlý protokol bez garance doručení, ale s minimálním zpožděním (vhodný pro VoIP, streamování, DNS, online hry).
4. **Aplikační vrstva** – uživatelské protokoly (HTTP/HTTPS, SMTP, IMAP, POP3, FTP, DNS, SSH, SIP).

### Adresování (IPv4 a IPv6) a DNS

- **IPv4** – 32bitová adresa zapisovaná jako čtyři dekadická čísla $0\text{–}255$ oddělená tečkami (např. `192.168.1.10`). Poskytuje přibližně $2^{32} \approx 4{,}3 \times 10^9$ adres, jejichž zásoba je vyčerpána. V lokálních sítích se proto používají soukromé rozsahy (např. `10.0.0.0/8`, `192.168.0.0/16`) a překlad adres **NAT** (*Network Address Translation*). Součástí adresace je **maska podsítě**, která odděluje adresu sítě od adresy koncového zařízení.
- **IPv6** – 128bitová adresa zapisovaná v hexadecimální soustavě do 8 skupin po 16 bitech (např. `2001:0db8:85a3::8a2e:0370:7334`). Poskytuje $2^{128} \approx 3{,}4 \times 10^{38}$ unikátních adres, integruje autokonfiguraci a zabezpečení IPsec.
- **DNS** (*Domain Name System*) – distribuovaný hierarchický systém, který překládá člověku srozumitelná doménová jména (např. `www.seznam.cz`) na číselné IP adresy nutné pro směrování paketů.

### Základní služby internetu

- **WWW** (*World Wide Web*) – hypertextové webové stránky přenášené protokoly **HTTP** (port 80) a šifrovaným **HTTPS** (port 443).
- **Elektronická pošta (e-mail)** – odesílání protokolem **SMTP**, stahování a synchronizace schránky protokoly **POP3** a **IMAP**.
- **Přenos souborů** – protokoly **FTP**, bezpečnější **FTPS** a **SFTP** (nad SSH).
- **Vzdálená správa a komunikace** – **SSH** (zabezpečený terminál), instant messaging / chat, videohovory, cloudová úložiště a **VoIP**.

---

## 4. VoIP (Voice over Internet Protocol)

**VoIP** (*Voice over Internet Protocol*) je technologie umožňující přenos digitalizovaného lidského hlasu (a případně i videa) v reálném čase prostřednictvím datových sítí využívajících protokol IP (LAN, WAN, Internet). Komerční rozvoj VoIP začal v polovině 90. let (1995–1996 v USA).

### Princip přenosu hlasu přes IP

1. **Digitalizace (A/D převod)** – analogový signál z mikrofonu se vzorkuje (u klasické telefonie typicky kmitočtem $f_s = 8\text{ kHz}$ při 8bitovém logaritmickém kvantování → datový tok $64\text{ kbit/s}$).
2. **Komprese (kodek)** – digitální hlasová data se kódují a případně komprimují zvoleným hlasovým kodekem:
   - **G.711** (A-law / $\mu$-law) – nekomprimovaná PCM modulace, datový tok **$64\text{ kbit/s}$** (s hlavičkami IP/UDP/RTP cca $87\text{ kbit/s}$), výborná kvalita zvuku a minimální nároky na procesor.
   - **G.729** – ztrátová komprese hlasu, datový tok pouze **$8\text{ kbit/s}$**, vhodná pro pomalejší nebo vytížené linky.
   - Další kodeky: **G.722** (širokopásmový HD hlas, $64\text{ kbit/s}$), **GSM**, **Speex**, moderní **Opus**.
3. **Paketizace a přenos** – zakódovaný hlas se rozseká na krátké úseky (např. po $20\text{ ms}$), zabalí do paketů **RTP nad UDP/IP** a odešle sítí. Protokol **UDP** se volí proto, že u hovoru v reálném čase nemá smysl ztracený paket zpětně opakovat (jako u TCP) – přišel by pozdě.
4. **Přijetí a rekonstrukce (D/A převod)** – příjemce pakety seřadí ve vyrovnávací paměti (*jitter buffer*), dekóduje kodekem a převede D/A převodníkem zpět na zvuk v reproduktoru.

### Protokoly VoIP

- **Signalizační protokoly** (navázání, vyzvánění, přepojení a ukončení hovoru):
  - **SIP** (*Session Initiation Protocol*) – dnes nejrozšířenější otevřený textový protokol (podobný HTTP), využívá adresy typu `sip:uzivatel@domena.cz`.
  - **H.323** – starší komplexní standard organizace ITU-T, dříve hojně využívaný ve firemní telefonii a videokonferencích.
  - **IAX / IAX2** – protokol používaný zejména v ústřednách Asterisk.
- **Přenosové protokoly médií:**
  - **RTP** (*Real-time Transport Protocol*) – přenáší samotná hlasová/video data nad UDP (obsahuje časové značky a pořadová čísla).
  - **RTCP** (*RTP Control Protocol*) – monitoruje kvalitu přenosu (ztrátovost, zpoždění).

### Kvalita služby (QoS) a VoIP brány

Pro srozumitelný a plynulý hovor je nezbytné zajistit **QoS** (*Quality of Service* – řízení kvality služby), tedy upřednostnění hlasových paketů na směrovačích před běžným datovým provozem (např. stahováním souborů). Kritické parametry QoS jsou:

- **Zpoždění (latence)** – jednosměrné zpoždění by nemělo překročit **$150\text{ ms}$** (jinak si volající skáčou do řeči).
- **Kolísání zpoždění (jitter)** – rozdíly v časech doručení po sobě jdoucích paketů (vyhlazuje se *jitter bufferem*, měl by být pod $30\text{ ms}$).
- **Ztrátovost paketů (*packet loss*)** – ztráta nad $1\text{–}3\,\%$ vede k výpadkům slabik a robotickému zvuku.

**VoIP konvertor / brána (VoIP Gateway, ATA adaptér)** řeší propojení klasické veřejné telefonní sítě (**PSTN**) nebo běžného analogového telefonu s IP sítí – převádí analogový hlas i telefonní signalizaci (vyzvánění, tónovou volbu DTMF) na VoIP protokoly (SIP/RTP) a naopak. Koncovým zařízením může být hardwarový **IP telefon**, analogový telefon přes **ATA adaptér**, nebo softwarový klient (**softphone**) v PC či smartphonu.

### Výhody a omezení VoIP

| Výhody VoIP | Omezení a nevýhody VoIP |
| :--- | :--- |
| Výrazně nižší ceny hovorů (zejména meziměstských a mezinárodních; v rámci jedné sítě zdarma). | Závislost na elektrickém napájení (při výpadku proudu bez UPS telefon nefunguje). |
| Jednotná datová i hlasová infrastruktura (odpadá samostatná telefonní kabeláž). | Závislost kvality hovoru na stabilitě, zatížení a správném nastavení QoS internetového připojení. |
| Snadná přenositelnost čísla (nomádské použití – své číslo máte kdekoli s internetem). | Omezení u tísňových volání (112, 155) – obtížnější automatická lokalizace volajícího. |
| Pokročilé funkce (konference, hlasová schránka do e-mailu, videohovory, snadná integrace s PC/CRM). | Bezpečnostní rizika (možnost odposlechu nešifrovaných hovorů bez TLS/SRTP, zneužití účtů). |
