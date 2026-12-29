# Maturitní témata – Elektronické počítače (2009/2010)

> **Téma:** Aktualizované sloučené osnovy předmětu Elektronické počítače (EPO) rozpracované do 25 ústních maturitních okruhů s mapováním na studijní materiály v [`../epo/`](../epo/).

---

### 1. Základy číslicové techniky
Číselné soustavy. Převod čísla do/z desítkové soustavy. Soustava dvojková, šestnáctková, osmičková a vztah mezi nimi. Kód BCD. Logická proměnná, logická funkce, pravdivostní tabulka. Základní logické funkce NOT, AND, OR a jejich definice. Odvozené funkce. Zákony Booleovy algebry.
- **Studijní materiály:** [01. Číselné soustavy](../epo/01-ciselne-soustavy.md), [03. Kombinační logické obvody](../epo/03-kombinacni-logicke-obvody.md)

### 2. Logické obvody
Elektrická realizace logických funkcí. Logika kontaktní, DTL, TTL, CMOS. Logická úroveň na vstupu a na výstupu, šumová imunita. Vstupní, výstupní a převodní charakteristika hradla, logický zisk, zpoždění hradla, jejich praktický význam při realizaci obvodů. Základní hradla, značky, pravdivostní tabulky, příklady logických IO s hradly.
- **Studijní materiály:** [02. Logické integrované obvody](../epo/02-logicke-integrovane-obvody.md)

### 3. Návrh kombinačních logických obvodů z hradel
Zadání logické funkce slovně a tabulkou. Úplné normální formy. Minimalizace logické funkce algebraicky, pomocí Karnaughovy mapy. Převod logické funkce na hradla NAND. Dvouúrovňové schéma logického obvodu.
- **Studijní materiály:** [03. Kombinační logické obvody](../epo/03-kombinacni-logicke-obvody.md)

### 4. Kodéry a dekodéry
Binární dekodér 1 z $N$. Kodér 1 z $N$ do dvojkové soustavy, diodový kodér. Dekodér pro sedmisegmentový displej. Multiplexer a demultiplexer. Popis vstupů a výstupů, pravdivostní tabulka. Použití multiplexeru pro realizaci logické funkce.
- **Studijní materiály:** [03. Kombinační logické obvody](../epo/03-kombinacni-logicke-obvody.md)

### 5. Sekvenční logické obvody
Blokové schéma, paměť, vnitřní stavové signály, zpětná vazba. Astabilní KO (klopný obvod), překlápění obvodu. Monostabilní KO, spouštění, časová konstanta. Bistabilní KO, klopné obvody RS, RST, D. Dvojčinné klopné obvody, master-slave, náběžná a sestupná hrana impulsu, KO JK. Schmittův KO, hystereze, tvarovač signálu.
- **Studijní materiály:** [04. Sekvenční obvody](../epo/04-sekvencni-obvody.md), [Elektronika 24 – Elektronický klopný obvod](../elektronika/24-elektronicky-klopny-obvod.md)

### 6. Čítače a registry
Druhy a vlastnosti čítačů, modul čítače. Binární asynchronní čítač, postupné překlápění obvodů. Obousměrné čítače, řízení směru hradly. Zkrácení modulu čítače, dekadický čítač. Čítač s předvolbou. Synchronní čítače, současné překlápění obvodů. Posuvné registry, druhy posuvných registrů, využití posuvných registrů.
- **Studijní materiály:** [04. Sekvenční obvody](../epo/04-sekvencni-obvody.md)

### 7. Číslicové počítače
Historický vývoj, generace počítačů, použité aktivní prvky. Koncepce Von Neumannova, Harvardská koncepce. Blokové schéma číslicového počítače, sběrnice adresová, datová, řídicí. CPU, hlavní části, princip činnosti, architektura RISC a CISC. Rozdělení počítačů dle použití.
- **Studijní materiály:** [05. Rozdělení počítačů](../epo/05-rozdeleni-pocitacu.md), [06. Osmibitové mikropočítače](../epo/06-osmibitove-mikropocitace.md), [10. Sběrnice mikropočítačů](../epo/10-sbernice-mikropocitacu.md), [12. 16bitové a vícebitové procesory](../epo/12-16-a-vicebitove-procesory.md)

### 8. Jednočipový mikropočítač Atmel AT89C51
Souhrnná charakteristika. Paměťový podsystém, mapa paměti. Registry R0–R7, A, B, PSW a příznaky, DPTR, PC, SP. Strojový a instrukční cyklus. Paralelní vstup a výstup, brány P0–P3. Externí paměti a jejich připojení. Čítače a časovače, příznak přetečení. Reset, obvod resetu, počáteční stav pamětí a registrů.
- **Studijní materiály:** [13. Jednočipové mikropočítače](../epo/13-jednocipove-mikropocitace.md), [09. Přerušení v mikropočítači](../epo/09-preruseni-v-mikropocitaci.md)

### 9. Programování jednočipového mikropočítače Atmel AT89C51
Strojový kód, JSA (jazyk symbolických adres). Operandy, přímý operand, přímá adresa, nepřímá adresa. Základní instrukce JSA, přesuny dat, nepodmíněný a podmíněný skok, aritmetické instrukce. Podprogram, jeho volání a návrat z něj. Zápis programu v JSA, překlad programu, nahrání programu do mikropočítače, ochrana programu.
- **Studijní materiály:** [07. Jazyk symbolických adres](../epo/07-jazyk-symbolickych-adres.md), [13. Jednočipové mikropočítače](../epo/13-jednocipove-mikropocitace.md)

### 10. Podpůrné obvody mikropočítačů
Obvody programovatelné a neprogramovatelné. Třístavový jednosměrný a obousměrný budič sběrnice, bloková schémata. Princip třístavové sběrnice. Dekodér adres. Záchytný registr, vnitřní blokové schéma. Stručná charakteristika obvodu 8255, řídicí slovo, pracovní režimy obvodu. Příklady použití podpůrných obvodů.
- **Studijní materiály:** [08. Podpůrné obvody](../epo/08-podpurne-obvody.md), [10. Sběrnice mikropočítačů](../epo/10-sbernice-mikropocitacu.md)

### 11. Displeje pro mikropočítače
Displeje LED, LCD, segmentové, maticové. Princip LCD displeje, technologie TN a TFT. LCD moduly. Statické a dynamické buzení LED displejů, princip, schéma zapojení, připojení k jednočipovému mikropočítači, popis algoritmů pro buzení.
- **Studijní materiály:** [21. Monitory a displeje](../epo/21-monitory-a-displeje.md), [Elektronika 09 – Optoelektronické součástky](../elektronika/09-optoelektronicke-soucastky.md), [Praktická maturita – úlohy s displeji](prakticka-maturita-2009.md)

### 12. Polovodičové paměti
Organizace paměti, šířka slova, kapacita. Paměť ROM, PROM, EPROM, EEPROM, SRAM, DRAM, aktivní součástky použité v paměťových buňkách. Blokové schéma paměti ROM/PROM, dekodér, paměťová matice, výstupní zesilovač. Vybavovací doba, cyklus paměti, časování signálů. Použití jednotlivých typů pamětí.
- **Studijní materiály:** [11. Paměti v počítačích](../epo/11-pameti-v-pocitacich.md)

### 13. Počítač PC kompatibilní
Typy skříní. Napájecí zdroj ATX. Popis základní desky PC, sloty, konektory, chipset, BIOS a jeho význam, integrované periferní obvody. Procesory a paměti současných PC. Architektura základní desky s procesorem Intel P4, FSB, NB, SB. Sběrnice PCI, PCI-X, PCI-Express. Příklady přídavných karet do PC.
- **Studijní materiály:** [29. Základní desky a napájení PC](../epo/29-zakladni-desky.md), [12. 16bitové a vícebitové procesory](../epo/12-16-a-vicebitove-procesory.md), [15. Sběrnice počítačů PC](../epo/15-sbernice-pocitacu-pc.md), [20. Speciální karty pro PC](../epo/20-specialni-karty-pro-pc.md)

### 14. Úložná zařízení PC
Pevný disk, princip záznamu, geometrie disku, kapacita, LBA, řadič disku. Připojení pevného disku, P-ATA, SATA, SCSI. Přístupová doba, přenosová rychlost. Optické disky, CD-R/RW, DVD±R/RW, pit. Páskové mechaniky DAT, LTO Ultrium.
- **Studijní materiály:** [17. Řadiče disků pro PC](../epo/17-radice-disku-pro-pc.md), [18. Disky pro počítače PC](../epo/18-disky-pro-pocitace-pc.md)

### 15. Porty počítačů PC
Paralelní port, signály, registry, SPP, EPP, ECP. USB, řadič, kořenový hub, připojovaná zařízení. Sériový port, RS232C, datový rámec. Princip klasického modemu, modulace, duplex. IrDA, Bluetooth, FireWire.
- **Studijní materiály:** [22. Periferie počítačů](../epo/22-periferie-pocitacu.md), [20. Speciální karty pro PC](../epo/20-specialni-karty-pro-pc.md)

### 16. Tiskárny
Tiskárna jehličková a její princip, tisková hlava, krokové motory. Tiskárna inkoustová černobílá a barevná, barevný model CMYK, dpi. Laserové a LED tiskárny, optický válec, princip tisku. Znakový a grafický režim tisku, generátor znaků, ovladač tiskárny. Připojení tiskárny k počítači.
- **Studijní materiály:** [22. Periferie počítačů](../epo/22-periferie-pocitacu.md)

### 17. Videokarty a monitory
Princip videokarty, VIDEO-RAM, generátor znaků, DAC, signály VGA rozhraní. DVI rozhraní. Sloty v PC pro videokarty – AGP, PCI-E ×16. 2D–3D akcelerátor. Monitory CRT. Monitory LCD, TFT panel, nativní rozlišení. Dataprojektory LCD, DLP.
- **Studijní materiály:** [16. Videokarty, grafika počítačů](../epo/16-videokarty-grafika-pc.md), [21. Monitory a displeje](../epo/21-monitory-a-displeje.md)

### 18. Periferní zařízení počítačů PC
Klávesnice, matice kláves, kodér, scan kód. Myš mechanická, trackball, princip snímání pohybu. Myš optická. Touchpad, dotyková obrazovka, tablet, interaktivní tabule. Skener, typy skenerů, princip snímání, rozlišení.
- **Studijní materiály:** [22. Periferie počítačů](../epo/22-periferie-pocitacu.md)

### 19. Prvky počítačových sítí
Kabely metalické, koax, TP, kategorie, provedení. Kabely optické, multimode, singlemode. Ethernet, rámec, MAC, kolize, duplex, přenosová rychlost. Síťová karta, repeater, media convertor, hub, switch. Druhy topologie sítě a základní pravidla pro návrh sítě. Virtuální sítě, princip funkce, význam.
- **Studijní materiály:** [19. Síťové karty pro PC](../epo/19-sitove-karty-pro-pc.md), [23. Lokální počítačové sítě – hardware](../epo/23-lokalni-pocitacove-site-hardware.md)

### 20. Protokol TCP/IP
Historie vzniku TCP/IP. Adresace v síti, třída sítě, maska, vyhrazené adresy, privátní adresy. Datagram, čísla portů. Základní síťové služby ARP, RARP, BOOTP, DHCP. Směrování v síti, router, routovací tabulka. Aplikace telnet, ssh, FTP, TFTP.
- **Studijní materiály:** [26. Počítačová síť Server–Client](../epo/26-pocitacova-sit-server-client.md), [25. Počítačové sítě Peer to Peer](../epo/25-pocitacove-site-peer-to-peer.md)

### 21. Síť Internet
Způsoby připojení k Internetu a potřebný hardware, ADSL. Zajištění bezpečnosti, NAT, firewall, proxy server. Služba DNS, doménová jména, jmenné servery. WWW, www stránky statické a dynamické, www server, www klient. Elektronická pošta, POP3, SMTP, www rozhraní.
- **Studijní materiály:** [26. Počítačová síť Server–Client](../epo/26-pocitacova-sit-server-client.md)

### 22. Server Novell NetWare
Jádro OS, struktura ovladačů. Instalace serveru, start serveru, povelové soubory `startup.ncf`, `autoexec.ncf`. Souborový systém, svazek, montování svazku. Ochrana dat na disku, zrcadlení, RAID. Síťové služby, karta, ovladač, protokol.
- **Studijní materiály:** [24. Lokální počítačové sítě – software](../epo/24-lokalni-pocitacove-site-software.md), [28. File server v počítačové síti](../epo/28-file-server-v-pocitacove-siti.md)

### 23. Klient Novell NetWare
Klient VLM pro DOS, soubory klienta, diskový start klienta. Bezdiskový start klienta, BOOT-ROM, `bootconf.sys`, `net$dos.sys`. Klienti pro Windows/XP. Správa objektů v NDS – `netadmin`, kontext, přístupová práva, login script, mapování.
- **Studijní materiály:** [24. Lokální počítačové sítě – software](../epo/24-lokalni-pocitacove-site-software.md), [27. Pracovní stanice v počítačové síti](../epo/27-pracovni-stanice-v-pocitacove-siti.md)

### 24. Počítačová měřicí technika
Logický analyzátor, blokové schéma, princip, vlastnosti, spouštění, časový diagram, chyby logické analýzy. Digitální signálový osciloskop, blokové schéma, princip, interpolace signálu, výpočtové možnosti digitálních signálových osciloskopů.
- **Studijní materiály:** [30. Logický analyzátor](../epo/30-logicky-analyzator.md), [31. Digitální signální osciloskopy](../epo/31-digitalni-signalni-osciloskopy.md)

### 25. D/A a A/D převodníky
Vlastnosti převodníků, počet úrovní, rozlišení, nelinearita, rychlost převodu. Převodník D/A váhový a příčkový, referenční zdroj. Převodník A/D mžikový, inkrementující, s postupnou aproximací. Průmyslové měřicí systémy, čidla, převodníky, přenos, zpracování a prezentace dat.
- **Studijní materiály:** [14. D/A a A/D převodníky](../epo/14-prevodniky-da-ad.md), [33. Integrovaný měřicí systém GPIB](../epo/33-integrovany-merici-system-gpib.md)
