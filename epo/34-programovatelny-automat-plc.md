# 34. Programovatelný automat PLC

> **Téma:** Princip, hardwarová struktura a konstrukční typy programovatelných automatů (PLC), pracovní cyklus (Scan Cycle) a Watchdog, programovací jazyky normy IEC 61131-3 a průmyslové sběrnice.

## 1. Princip a význam PLC

**PLC** (*Programmable Logic Controller* – programovatelný logický automat) je specializovaný, průmyslově odolný, uživatelsky programovatelný **řídicí počítač orientovaný na řízení technologických procesů v reálném čase**. Slouží ke sběru signálů ze snímačů a tlačítek, jejich vyhodnocení podle uloženého uživatelského programu a k řízení akčních členů (stykačů, motorů, ventilů, topných těles, signalizace).

### Srovnání s klasickou reléovou logikou
PLC vznikla na konci 60. let 20. století (pro automobilový průmysl v USA) jako náhrada rozsáhlých, složitých a poruchových reléových rozvaděčů:
- **Flexibilita bez přepojování drátů:** Při změně technologie na výrobní lince není nutné pracně předrátovávat desítky relé – stačí upravit a nahrát nový řídicí program v PC.
- **Rychlost a deterministická odezva:** Reakční čas PLC se pohybuje typicky v rozmezí **$1\text{ až }100\text{ ms}$** (podle délky cyklu a složitosti programu), zatímco jednotlivé elektromechanické relé spíná zhruba $10\text{–}20\text{ ms}$ a v kaskádách se časy sčítají.
- **Výhody PLC:** Rychlá realizace bez vlastního návrhu hardwaru, stavebnicová rozšiřitelnost, vysoká provozní spolehlivost a odolnost proti elektromagnetickému rušení, prachu a vibracím, integrovaná autodiagnostika, podpora čítačů, časovačů, PID regulátorů a síťové komunikace.
- **Nevýhody / rizika:** Vyšší pořizovací cena pro zcela triviální úlohy (2–3 relé), nutnost odborné znalosti programování a riziko chyb při neuvážených zásazích do běžícího programu; cyklický způsob běhu vnáší definované časové zpoždění odezvy.

---

## 2. Hardwarová struktura PLC

Současné automaty PLC bývají konstruovány jako stavebnice modulů propojených **systémovou sběrnicí** (datová, adresová, řídicí + napájení).

```text
                                 +-------------------------+
                                 |    Napájecí zdroj       |
                                 | (230 V AC -> 24 V DC /  |
                                 |   interní 5 V, 3,3 V)   |
                                 +------------+------------+
                                              |
+-------------------+      +------------------+------------------+      +-------------------+
|  Vstupní moduly   |      |       Centrální jednotka (CPU)      |      |  Výstupní moduly  |
| - Digitální (DI)  |      |  +-------------------------------+  |      | - Digitální (DO)  |
|   (optočleny)     |=====>|  | Mikroprocesor + Watchdog      |  |=====>|   (relé, tranz.,  |
| - Analogové (AI)  |      |  | Paměť programu (Flash/EEPROM) |  |      |    triak + opto)  |
|   (MUX + ADC)     |      |  | Datová RAM + obrazy PII / PIQ |  |      | - Analogové (AO)  |
+-------------------+      |  +---------------+---------------+  |      |   (DAC + odděl.)  |
                           +------------------|------------------+      +-------------------+
                                              |
                           +------------------+------------------+
                           | Komunikační a speciální moduly      |
                           | (Ethernet, Profibus, Modbus, RS-485,|
                           |  rychlé čítače, polohování, HMI)    |
                           +-------------------------------------+
```

### Přehled hlavních funkčních bloků a modulů

1. **Centrální jednotka (CPU) a paměti:**
   - Obsahuje průmyslový mikroprocesor (nebo specializovaný integrovaný obvod), realizuje instrukce programu, systémové služby (datum/čas RTC, diagnostika, chybové kódy, přerušení) a komunikuje s moduly a nadřízeným systémem (SCADA/HMI).
   - **Paměť programu** (energeticky nezávislá Flash/EEPROM) a **datová paměť** (RAM se zálohou baterií či superkondenzátorem – obsahuje proměnné, časovače, čítače a procesní obrazy vstupů **PII** a výstupů **PIQ**).
2. **Napájecí zdroj:** Napájí interní elektroniku sběrnice i připojené moduly (v průmyslu standardně **$24\text{ V DC}$**, případně $230\text{ V AC}$).
3. **Digitální (binární) vstupní a výstupní moduly (DI / DO):**
   - Zpracovávají dvoustavové signály (typicky po 8, 16 nebo 32 kanálech): pro stejnosměrné napětí $5, 12, \mathbf{24}, 48\text{ V DC}$ a střídavé $24, 48, 60, 115, \mathbf{230\text{ V AC}}$.
   - **Galvanické oddělení** vstupů i výstupů pomocí **optočlenů (optronů)** nebo elektromagnetických **relé** chrání citlivou elektroniku CPU před rušením a přepětím z technologie.
   - Výstupní spínací prvky: **relé** (univerzální pro AC i DC, omezená životnost a rychlost), **tranzistory** (rychlé, bezkontaktní, pro DC zátěže), **triaky / tyristory** (bezkontaktní spínání AC zátěží).
4. **Analogové vstupní a výstupní moduly (AI / AO):**
   - Univerzální převodníky **A/D** a **D/A** (typicky 12–16bitové rozlišení) pro standardizované průmyslové signály: napěťové **$0\text{–}10\text{ V}$** (příp. $\pm 10\text{ V}$) a proudové **$4\text{–}20\text{ mA}$** (proudová smyčka odolná proti rušení a umožňující detekci přerušení vodiče při $0\text{ mA}$).
   - Speciální vstupy pro teplotní snímače (odporové Pt100, termočlánky), vnitřní analogové **multiplexory (MUX)** a galvanické oddělení.
5. **Speciální, inteligentní a počítačové moduly:**
   - **Rychlé čítače a polohovací moduly** (zpracování impulzů z inkrementálních enkodérů, řízení servopohonů a krokových motorů nezávisle na době cyklu CPU).
   - **Komunikační procesory**, modemy, přídavné paměti, pneumatické/hydraulické ostrovy.
   - **Počítačové (PC) moduly** – řeší výpočetně náročné úlohy netypické pro PLC (strojové vidění, databáze, vyšší programovací jazyky).

---

## 3. Konstrukční typy PLC

| Typ PLC | Charakteristika | Rozšiřitelnost a komunikace | Typické využití |
| :--- | :--- | :--- | :--- |
| **Mikro (Nano) PLC** *(programovatelná relé)* | Nejmenší provedení v jediné krabičce; omezený počet převážně binárních I/O a jednodušší funkce. | Většinou nerozšiřitelné nebo jen minimálně, jednoduché či žádné síťové rozhraní. | Domovní automatizace, osvětlení, vrata, čerpadla, jednoduché stroje (např. Siemens LOGO!). |
| **Kompaktní PLC** | Zdroj, CPU a pevně daný základ I/O v jednom těle (často montáž na DIN lištu). | Omezeně rozšiřitelné několika přídavnými moduly; běžně rozhraní RS-232/RS-485, Ethernet. | Malé a střední stroje, kotelny, vzduchotechnika, baličky (např. Simatic S7-1200, Tecomat Foxtrot). |
| **Modulární PLC** | Sestaveno ze samostatných zásuvných desek/modulů v nosném rámu (*rack*) nebo na sběrnici DIN. | Vysoká rozšiřitelnost (stovky až tisíce I/O, i vzdálené stanice na stovky metrů), průmyslové sběrnice (PROFIBUS, PROFINET, Modbus, RS-485, EPSNET). | Velké výrobní linky, elektrárny, chemický a automobilový průmysl (např. Simatic S7-300/400/1500, ControlLogix). |

---

## 4. Pracovní cyklus PLC (*Scan Cycle*) a Watchdog

Na rozdíl od běžného PC, kde program končí po provedení úlohy, vykonává PLC svůj řídicí program **nepřetržitě v nekonečné cyklické smyčce**:

```text
          +----------------------------------------+
          | 1. Diagnostika, režie a komunikace     |
          |    (autotest, obsluha HMI/sběrnic,     |
          |     reset časovače Watchdog)           |
          +-------------------+--------------------+
                              |
                              v
          +----------------------------------------+
          | 2. Čtení všech fyzických vstupů        |
          |    -> zápis do vstupního obrazu (PII)  |
          +-------------------+--------------------+
                              |
                              v
          +----------------------------------------+
          | 3. Vykonání uživatelského programu     |
          |    (sekvenčně shora dolů s PII a PIQ)  |
          +-------------------+--------------------+
                              |
                              v
          +----------------------------------------+
          | 4. Zápis výstupního obrazu (PIQ)       |
          |    -> přenos na fyzické výstupy        |
          +-------------------+--------------------+
                              |
                              +--------> (zpět na krok 1)
```

### Klíčové vlastnosti pracovního cyklu
- **Procesní obrazy (`PII` / `PIQ`):** Během běhu programu (krok 3) pracuje CPU pouze s „vyfoceným“ stavem vstupů uloženým v registrech vstupního obrazu (`PII`) a výsledky zapisuje do výstupního obrazu (`PIQ`). Tím je zaručeno, že vstup má po celý jeden cyklus konzistentní hodnotu – **eliminují se logické hazardy**.
- **Pořadí vykonávání:** Program se vykonává striktně sekvenčně v pořadí zápisu instrukcí (složitější zpětnovazební funkce vyžadují pomocné vnitřní proměnné/markery).
- **Doba cyklu (*Scan Time*):** Celkový čas jednoho průchodu smyčkou (obvykle $1\text{–}50\text{ ms}$). Krátký vstupní impulz, který nastane a zase zanikne *mezi* dvěma čteními vstupů, může být přehlédnut – u rychlých signálů se proto využívají hardwarová **přerušení** nebo specializované rychlé čítačové moduly.
- **Watchdog (hlídací časovač):** Bezpečnostní hardwarový časovač, který musí CPU na začátku každého cyklu vynulovat. Pokud se program zacyklí (např. nekonečná smyčka nebo chyba hardwaru) a překročí povolenou maximální dobu cyklu (např. $150\text{ ms}$), Watchdog automaticky zastaví CPU, ohlásí poruchu a **uvede všechny výstupy do bezpečného stavu** (vypne motory, zavře ventily).

---

## 5. Programovací jazyky podle normy IEC 61131-3

Dříve měl každý výrobce PLC vlastní nekompatibilní jazyk. Mezinárodní norma **IEC 61131-3** sjednotila programování PLC do **5 standardizovaných jazyků** (3 grafických a 2 textových), které lze v rámci jednoho projektu kombinovat:

| Zkratka | Název jazyka | Typ | Charakteristika |
| :--- | :--- | :--- | :--- |
| **LD** | *Ladder Diagram* (žebříčkové / kontaktní schéma) | Grafický | Napodobuje klasická reléová elektrická schémata se spínacími/rozpínacími kontakty a cívkami. Velmi přehledné pro elektrikáře a údržbu. |
| **FBD** | *Function Block Diagram* (funkční bloková schémata) | Grafický | Propojování logických hradel (`AND`, `OR`, `NOT`), časovačů, čítačů a regulátorů podobné číslicovým schématům. |
| **SFC** | *Sequential Function Chart* (sekvenční funkční diagram) | Grafický | Stavový automat složený z kroků (*Steps*) a přechodových podmínek (*Transitions*), vychází z jazyka GRAFCET. Ideální pro krokové výrobní cykly. |
| **IL** | *Instruction List* (seznam instrukcí / mnemokód) | Textový | Nízkoúrovňový jazyk obdobný assembleru (`LD`, `AND`, `ST`). Kompaktní a blízký hardwaru (v novějších revizích normy postupně ustupuje jazyku ST). |
| **ST** | *Structured Text* (strukturovaný text) | Textový | Vyšší procedurální jazyk inspirovaný jazykem **Pascal** (`IF...THEN...ELSE`, `FOR`, `WHILE`, `CASE`). Vhodný pro složitější výpočty, regulaci a práci s poli. |

### Ukázka téže logické funkce ($Y = (A \land \overline{B}) \lor C$) v různých jazycích

- **Žebříčkové schéma (LD):**
```text
    |     A         B             Y     |
    |----| |-------|/|-----+-----( )----|
    |                      |            |
    |     C                |            |
    |----| |---------------+            |
```

- **Seznam instrukcí (IL):**
```text
LD    A
ANDN  B
OR    C
ST    Y
```

- **Strukturovaný text (ST):**
```pascal
Y := (A AND NOT B) OR C;
```

---

## 6. Průmyslové sběrnice a významní výrobci

### Komunikační rozhraní a průmyslové sběrnice (*Fieldbus*)
Moderní PLC komunikují s podřízenými snímači, frekvenčními měniči, operátorskými panely (**HMI**), jinými PLC i nadřízenými vizualizačními systémy (**SCADA**):
- **Sériové linky:** `RS-232` (krátká vzdálenost, programování), diferenciální **`RS-485`** (velká odolnost proti rušení, dosah až $1200\text{ m}$).
- **Modbus (RTU / TCP):** Jednoduchý, velmi rozšířený otevřený protokol (Master–Slave nad RS-485 nebo Ethernetem).
- **PROFIBUS (DP / PA):** Významná průmyslová sběrnice prosazená firmou Siemens (vysoká rychlost až $12\text{ Mbit/s}$ pro decentralizované I/O).
- **Industrial Ethernet a PROFINET / EtherCAT / EtherNet/IP:** Moderní real-time průmyslové sítě postavené na Ethernetu.
- **Další sběrnice:** **AS-Interface** (jednoduchá dvouvodičová sběrnice pro snímače), **CANopen**, v českých systémech Tecomat též **EPSNET**.

### Významní výrobci PLC
- **Siemens (Německo):** Nejrozšířenější řada v Evropě – **SIMATIC** (`S7-200`, `S7-300`, `S7-400`, novější `S7-1200`, `S7-1500`) a mikroautomaty **LOGO!**.
- **Allen-Bradley / Rockwell Automation (USA):** Dominantní v Americe – řady **ControlLogix**, **CompactLogix**, **MicroLogix**.
- **Teco (Česká republika, Kolín):** Tradiční český výrobce PLC řady **Tecomat** (`NS950`, `TC700`, velmi oblíbený **Foxtrot**).
- **Další významní výrobci:** **Schneider Electric** (Modicon), **Mitsubishi Electric** (MELSEC), **Omron**, **Beckhoff** (TwinCAT), **B&R**, **ABB**.
