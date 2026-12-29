# 20. Speciální karty pro PC – zvuková karta, modem, TV a rozhlasová karta

> **Téma:** Speciální rozšiřující karty pro PC – zvuková karta, modem (analogový, ISDN, xDSL, kabelový), TV/střihová a rozhlasová karta a přídavné řadiče rozhraní.

Kromě grafických, síťových a diskových karet lze osobní počítač rozšiřovat o řadu speciálních karet (interních do slotů PCI / PCI Express, dříve ISA, případně v externím provedení přes USB či FireWire), které zajišťují zpracování multimédií, telekomunikaci nebo přidávají další rozhraní.

---

## 1. Zvuková karta

Zvuková karta je základním prvkem multimediální výbavy počítače. Dnes je běžně **integrovaná na základní desce** (standard Intel HD Audio – HDA, dříve AC'97), pro vyšší kvalitu zvuku, nahrávání nebo prostorový zvuk se používají samostatné karty do slotu **PCI / PCI Express** či externí zvukové karty **USB / FireWire**.

### Princip digitalizace zvuku
Počítač zpracovává zvuk výhradně digitálně, proto je nutné spojitou zvukovou vlnu převést na posloupnost čísel (vzorků amplitudy). Podle **Shannon-Kotelnikova vzorkovacího teorému** lze signál digitalizovat bez ztráty informace tehdy, je-li vzorkovací frekvence alespoň dvojnásobná než nejvyšší frekvence obsažená v signálu:

$$f_{\text{vz}} \ge 2 \cdot f_{\max}$$

Lidské ucho slyší rozsah zhruba $20\text{ Hz}$ až $20\text{ kHz}$, proto je standardem pro záznam v kvalitě CD vzorkovací frekvence **$44{,}1\text{ kHz}$** (pro video/DVD **$48\text{ kHz}$**, poloprofesionální a studiové karty podporují **$96\text{ kHz}$ až $192\text{ kHz}$**; dříve se pro řeč používalo i $11\text{ kHz}$ a $22\text{ kHz}$). Důležitá je také **bitová hloubka vzorku** (starší 8bitové karty $\rightarrow$ standardní **16bitové** CD stereo $\rightarrow$ studiové **24bitové**; označení „32/64/128bitová karta“ v marketingu znamenalo spíše šířku vnitřní sběrnice či počet současných polyfonních hlasů DSP).

### Vývoj a bloková struktura zvukové karty

```text
Mikrofon / Line-In ---> [ Směšovač / Předzesilovač ] ---> [ ADC ] ---+
                                                                     v
                                                            +-----------------+
                                                            |  DSP procesor   | <---> Sběrnice PC
                                                            |  (efekty, mix,  |       (PCI / PCIe /
                                                            |   syntéza, MIDI)|        HDA / USB)
                                                            +--------+--------+
                                                                     |
Reproduktory / Sluchátka <--- [ Výstupní zesilovač ] <--- [ DAC ] <--+
```

1. **PC Speaker (systémový reproduktor):**
   - Nejjednodušší zvukový výstup připojený přímo k základní desce (časovač 8253/8254). Generuje obdélníkový signál s měnitelnou frekvencí/šířkou impulzů (velmi omezené schopnosti – dnes slouží pouze pro chybové pípání BIOSu při startu PC).
2. **Zvukové karty (standard Sound Blaster a moderní karty):**
   - K plné funkci vyžadují **ovladač (driver)** v operačním systému. Obsahují:
   - **Převodníky ADC a DAC (kodek):** A/D převodník digitalizuje signál ze vstupu (mikrofon – růžový jack, Line-In – modrý jack); D/A převodník převádí digitální zvuk z PC na analogový signál pro reproduktory/sluchátka (zelený jack, u prostorového zvuku 5.1 / 7.1 více kanálů, případně digitální optický/koaxiální výstup **S/PDIF**).
   - **DSP (*Digital Signal Processor*):** Speciální signálový procesor provádějící efekty v reálném čase (ozvěna, ekvalizér, prostorový zvuk EAX/Dolby) a směšování více zvukových kanálů bez zatížení CPU.
   - **FM syntéza (frekvenční syntéza):** Historická metoda generování hudby (např. čip Yamaha OPL2/OPL3). Vychází ze základního oscilátoru řízeného krystalem (X-tal), jehož kmitočet prochází děličkami (na základní nízké tóny, např. kolem 50 Hz) a násobičkami kmitočtu (2×, 3×, 4×… harmonické složky), které se vzájemně modulují a skládají ve směšovači do výsledného tónu. Zvuk působil elektronicky a uměle.
   - **Wavetable syntéza (tabulková):** Výrazně realističtější syntéza – v paměti ROM na kartě (případně v RAM / na pevném disku jako *SoundFont*) jsou uloženy reálné nahrané zvukové vzorky skutečných hudebních nástrojů. Procesor karty pouze mění rychlost jejich přehrávání (výšku tónu) a hlasitost.
   - **Rozhraní MIDI (*Musical Instrument Digital Interface*):** Sériové komunikační rozhraní (rychlost 31,25 kb/s, kabel max. **15 metrů**, podporuje **16 logických kanálů** – v praxi až 15–16 nástrojů současně). Na rozdíl od audia se neprovádí vzorkování zvuku, ale ukládají se pouze **řídicí povely** (který nástroj hraje, jaký tón, jak dlouho, s jakou dynamikou úhozu klávesy) $\rightarrow$ soubory MIDI jsou extrémně malé.

---

## 2. Modem

**Modem** (*MOdulátor + DEModulátor*) je komunikační zařízení pro přenos digitálních dat po přenosovém médiu určeném původně pro analogové signály (telefonní linka, kabelová televize). Při vysílání **moduluje** (převádí) digitální signál na analogový; při příjmu **demoduluje** analogový signál zpět na digitální bity.

- **Provedení:**
  - **Interní modem:** Karta v rozšiřujícím slotu základní desky (ISA, PCI, AMR/CNR). Levné tzv. *Winmodemy* (softwarové modemy) neměly vlastní DSP a modulaci počítal hlavní procesor CPU.
  - **Externí modem:** Samostatná krabička s vlastním napájením a indikačními LED, připojená k PC přes sériový port (RS-232), USB nebo síťový konektor Ethernet (RJ-45).

### Typy modemů a vývoj připojení

| Typ modemu | Přenosové médium | Typická rychlost | Charakteristika |
| :--- | :--- | :---: | :--- |
| **Analogový (Dial-up)** | Klasická telefonní linka (PSTN, pásmo 300–3400 Hz) | Až **56 kb/s** (V.90 / V.92) | Vytáčené připojení blokující telefonní linku; dnes již překonané |
| **ISDN terminálový adaptér** | Digitální telefonní linka (2× B kanál + 1× D) | **64 / 128 kb/s** | Čistě digitální přenos (technicky nejde o modem), rychlé navázání spojení |
| **xDSL (ADSL / ADSL2+ / VDSL)** | Telefonní vedení (vysokofrekvenční pásmo nad hlasem) | **8–24 Mb/s** (ADSL2+), až **50+ Mb/s** (VDSL) | Stálé širokopásmové připojení, **neblokuje telefon** (odděleno *splitterem*), asymetrická rychlost (download > upload) |
| **Kabelový modem (DOCSIS)** | Koaxiální rozvody kabelové televize | **10–100+ Mb/s** | Vysoká rychlost, sdílené médium v rámci uzlu, připojuje se přes Ethernet/USB |
| **Mobilní modem (GSM/3G)** | Mobilní síť (GPRS, EDGE, UMTS/HSPA) | 56 kb/s až **7,2–21 Mb/s** | Nejčastěji USB klíčenka nebo integrovaný modul v notebooku |

---

## 3. TV karta, video (střihová) karta a rozhlasová karta

### TV karta (TV tuner)
Zařízení umožňující příjem, sledování a nahrávání televizního vysílání na počítači (interní karty **PCI / PCIe** nebo kompaktní externí **USB tunery**).

#### Základy televizního obrazového signálu (analogová TV)
Pro kompatibilitu barevné a černobílé televize se obrazový signál nepřenáší přímo jako RGB, ale rozděluje se na **jasovou** a **barvonosnou** složku:
- **Luminance ($Y$ – jas):** Obsahuje černobílou informaci o obraze v šířce pásma **0–6 MHz**. Bílá (jasová složka) vzniká váženým součtem základních barev podle citlivosti lidského oka:

$$Y = 0{,}299\,R + 0{,}587\,G + 0{,}114\,B \approx 0{,}3\,R + 0{,}6\,G + 0{,}1\,B$$

- **Chrominance ($C$ – barvonosná složka):** Nese informaci o **tónu barvy** (schopnost světla vyvolat vjem určité barvy) a **sytosti barvy**:
  - *Syté (čisté) barvy:* 100 % složek R, G, B bez příměsi bílé.
  - *Pastelové (ředěné) barvy:* Sytost pod 100 %, smíchané z více barev / s příměsí bílé.
  - *Achromatické (šedé) barvy:* Bílá, černá a odstíny šedé – bezbarvé, liší se pouze jasem.
- Chrominance se kóduje pomocí dvou **rozdílových složek** **$R - Y$** a **$B - Y$** (třetí složku $G - Y$ přijímač dopočítá z rovnice jasu).

#### Digitální televizní vysílání (DVB – *Digital Video Broadcasting*)
Kolem roku 2010 v ČR probíhal přechod z analogového vysílání na digitální (často se prodávaly **hybridní TV karty** podporující analog i DVB-T):
- **DVB-T** (*Terrestrial*) – pozemní digitální vysílání (anténa),
- **DVB-C** (*Cable*) – digitální vysílání po kabelové televizi,
- **DVB-S / DVB-S2** (*Satellite*) – satelitní digitální vysílání.
- **Komprese obrazu:** Standardní rozlišení (SD) využívá kompresi **MPEG-2**, vysílání ve vysokém rozlišení (HDTV) modernější a úspornější kompresi **MPEG-4 AVC (H.264)**.

### Video a střihové karty (*Video Capture*)
Slouží k digitalizaci a zpracování analogového nebo digitálního videa z externích zdrojů (VHS videorekordéry, analogové kamery, herní konzole). Obsahují analogové vstupy (**kompozitní Cinch, S-Video**), rychlý video A/D převodník (grabber) a často hardwarový enkodér MPEG-2 / H.264, který uleví hlavnímu procesoru při ukládání videa na disk.

### Rozhlasová karta (FM tuner)
- Přijímač rozhlasového vysílání pro PC (dnes nejčastěji integrovaný přímo jako součást TV karty do slotu PCI/PCIe nebo USB).
- Pracuje s **analogovým FM (VKV)** signálem v kmitočtovém rozsahu **87,5–108 MHz** (často s podporou dekódování textových informací **RDS** – název stanice, čas, dopravní hlášení). Digitální rozhlas (DAB / DVB-T rádio) zpracovávají digitální tunery.

---

## 4. Další speciální rozšiřující karty (řadiče rozhraní)

V praxi (zejména v průmyslu, laboratořích nebo při doplňování starších PC) se používají také přídavné karty řadičů rozhraní do slotů **PCI / PCI Express**:
- **Řadiče USB 2.0 / USB 3.0 a FireWire (IEEE 1394):** Doplňují počítač o další nebo novější generaci externích portů (např. přidání USB 3.0 na starší základní desku).
- **Řadiče sériových a paralelních portů (RS-232, RS-485, LPT):** Nové základní desky již tyto starší porty často nemají, přídavná karta je nutná pro připojení průmyslových strojů, měřicích přístrojů, pokladen či programátorů.
- **Řadiče eSATA / RAID:** Přidání vysokorychlostních diskových portů pro externí či interní disková pole.
- **Měřicí a laboratorní karty (DAQ):** Karty s přesnými vícekanálovými A/D a D/A převodníky a digitálními I/O pro sběr dat a řízení technologických procesů (např. National Instruments).
