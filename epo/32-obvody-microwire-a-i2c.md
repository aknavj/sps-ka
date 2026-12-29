# 32. Obvody MICROWIRE a I²C

> **Téma:** Princip činnosti, signálové vodiče, adresování a časování sériových sběrnic I²C (IIC) a MICROWIRE / SPI, jejich vzájemné srovnání a typické integrované obvody.

Sériové sběrnice **I²C** a **MICROWIRE** slouží ke snadnému, ekonomickému a prostorově úspornému propojení mikrokontrolérů (procesorů) s periferními integrovanými obvody na jedné desce plošných spojů nebo na krátké vzdálenosti (typicky do $1\text{ m}$). Oproti paralelním sběrnicím dramaticky snižují počet vývodů pouzder i počet vodivých cest na plošném spoji.

---

## 1. Sběrnice I²C (*Inter-Integrated Circuit*)

### 1.1 Princip a elektrická vrstva
Sběrnici **I²C** (často zapisováno `I2C` nebo `IIC`) vyvinula v roce 1982 firma **Philips** (dnes NXP Semiconductors). Jedná se o **synchronní, poloduplexní, dvouvodičovou sériovou sběrnici** s architekturou **Master–Slave** (podporuje i režim **Multi-Master**).

K propojení všech obvodů postačují pouhé **dva signálové vodiče** (+ společná zem `GND`):
- **`SDA` (*Serial Data*)** – obousměrná datová linka; přenášejí se po ní adresy, příkazy i data (v obou směrech, ale nikoli současně – jde o **poloduplex / half-duplex**). Data se v obvodech zpracovávají pomocí posuvných registrů.
- **`SCL` (*Serial Clock*)** – taktovací (hodinová) linka generovaná aktivním obvodem **Master** pro synchronizaci přenosu.

**Fyzické zapojení (otevřený kolektor / otevřený drain + pull-up rezistory):**
Všechny připojené obvody mají výstupy zapojené jako **otevřený kolektor / otevřený drain** (*open-collector / open-drain*) a obě linky jsou připojeny přes vnější **pull-up rezistory** ($R_p$, typicky $2{,}2\text{ až }10\text{ k}\Omega$) ke kladnému napájecímu napětí $V_{CC}$ ($+5\text{ V}$ nebo $+3{,}3\text{ V}$).

```text
                      +Vcc (+3,3 V / +5 V)
                        |         |
                       [Rp]      [Rp]   (pull-up rezistory, např. 4,7 kΩ)
                        |         |
  SDA ------------------+---------+-------------------+----- ...
  SCL ----------------------------+---------+---------+----- ...
                        |         |         |         |
                 +------+---+     |  +------+---+     |
                 |  MASTER  |     |  | SLAVE 1  |     |   (další SLAVE obvody:
                 |  (MCU)   |     |  | (EEPROM) |     |    RTC, čidla, ADC...)
                 +----------+     |  +----------+     |
                                  +-------------------+
```

Díky tomuto zapojení funguje sběrnice jako **drátový součin (*wired-AND*)**:
- V **klidovém stavu** mají neaktivní obvody vysokoohmové výstupy a obě linky jsou pull-up rezistory udržovány v logické úrovni **H (`1`)**.
- Kterýkoli účastník může linku stáhnout sepnutím svého tranzistoru na logickou úroveň **L (`0`)**, aniž by hrozil elektrický zkrat.
- Maximální celková parazitní kapacita sběrnice je omezena normou na **$400\text{ pF}$**, což v praxi omezuje délku vedení zhruba na **$0{,}5\text{–}1\text{ m}$**. Rychlost komunikace se vždy musí přizpůsobit nejpomalejšímu prvku na sběrnici.

### 1.2 Rychlostní režimy I²C

| Režim | Maximální přenosová rychlost | Poznámka |
| :--- | :---: | :--- |
| **Standard Mode (Sm)** | **$100\text{ kbit/s}$** | Základní režim podporovaný prakticky všemi obvody. |
| **Fast Mode (Fm)** | **$400\text{ kbit/s}$** | Běžný rychlý režim pro moderní čidla a EEPROM. |
| **Fast Mode Plus (Fm+)** | **$1\text{ Mbit/s}$** | Vyžaduje silnější proudové budiče. |
| **High-Speed Mode (Hs)** | **$3{,}4\text{ Mbit/s}$** | Speciální master kód a aktivní pull-up na SCL. |

### 1.3 Protokol a struktura komunikačního rámce

Během přenosu platí základní pravidlo: **úroveň datové linky `SDA` se smí měnit pouze tehdy, když je `SCL = 0`**. Během `SCL = 1` musí být data na `SDA` stabilní (platná). Jedinou výjimkou jsou řídicí podmínky **START** a **STOP**:

1. **Klidový stav (IDLE):** `SDA = 1` a `SCL = 1`.
2. **Podmínka START (`S`):** Vysílá Master – **sestupná hrana na `SDA` (`1 → 0`) při `SCL = 1`**. Zahajuje přenos a probudí všechny Slave obvody.
3. **Adresový bajt (7b adresa + bit R/W):**
   - **7bitová adresa** identifikuje cílový obvod Slave (teoreticky 128 adres, 16 je rezervováno → **112 použitelných adres**). Často bývají horní **4 bity pevné** od výrobce (určují typ obvodu, např. `1010` pro EEPROM 24Cxx) a dolní **3 bity hardwarově nastavitelné** vývody `A0–A2` (na jednu sběrnici tak lze připojit až 8 stejných pamětí).
   - Existuje i rozšířené **10bitové adresování** (až 1024 adres) přenášené ve dvou bajtech.
   - **8. bit (`R/W`)** určuje směr přenosu: **`0` (L) = zápis (Write)** z Mastera do Slave, **`1` (H) = čtení (Read)** ze Slave do Mastera.
4. **Potvrzení (`ACK` / `NACK`):** Jako **9. bit** po každém přeneseném bajtu vysílač uvolní linku `SDA` a přijímač potvrdí správný příjem stažením **`SDA = 0` (`ACK`)** během 9. hodinového pulzu `SCL` (ponechání `SDA = 1` znamená **`NACK`** – obvod neodpovídá nebo konec čtení).
5. **Datové bajty:** Přenášejí se po **8 bitech** (od nejvyššího bitu **MSB** po nejnižší **LSB**), vždy následovány 9. potvrzovacím bitem `ACK/NACK`.
6. **Podmínka STOP (`P`):** Vysílá Master – **vzestupná hrana na `SDA` (`0 → 1`) při `SCL = 1`**. Ukončí přenos a uvolní sběrnici (případně lze místo STOP vyslat *Repeated START* pro okamžité zahájení další transakce, např. přepnutí ze zápisu adresy na čtení dat).

```text
Struktura rámce I2C (zápis 1 bajtu):
+---+-------------------------+-----+-----+---------------+-----+---+
| S | 7bitová adresa (A6..A0) | R/W | ACK | 8bitová data  | ACK | P |
+---+-------------------------+-----+-----+---------------+-----+---+
  ^                                    ^                     ^    ^
START                             potvrdí               potvrdí  STOP
(SDA 1->0                          Slave                 Slave  (SDA 0->1
 při SCL=1)                                                      při SCL=1)
```

### 1.4 Multi-Master, arbitráž a *Clock Stretching*
- **Multi-Master a arbitráž:** Na jedné sběrnici I²C může být více řídicích obvodů Master. Pokud dva Mastery zahájí přenos současně, proběhne **bezztrátová bitová arbitráž**: každý Master při vysílání průběžně čte skutečný stav linky `SDA`. Jakmile jeden Master uvolní `SDA` (chce vyslat `1`), ale na sběrnici přečte `0` (protože druhý Master linku stáhl k zemi), okamžitě pozná kolizi, přeruší vysílání a přejde do režimu Slave. Vítězný Master pokračuje bez narušení svého přenosu.
- **Clock Stretching (natahování hodin):** Ačkoli hodiny `SCL` generuje Master, pomalejší Slave obvod může po přijetí bajtu přidržet linku `SCL` v log. `0`, čímž Mastera pozastaví, dokud nestihne zpracovat data.

---

## 2. Sběrnice MICROWIRE

### 2.1 Princip a varianty zapojení
Sběrnici **MICROWIRE** vyvinula firma **National Semiconductor** pro své mikrokontroléry COPS. Z technického hlediska jde o **synchronní sériovou sběrnici**, která je prakticky **podmnožinou sběrnice SPI** (odpovídá pevnému režimu SPI Mode 0: klidový stav hodin `0`, vzorkování na náběžné hraně).

Rozlišují se dvě varianty zapojení:

1. **4vodičové zapojení (standardní, plně duplexní – *full-duplex*):**
   - **`SK` / `CLK`** (*Serial Clock*) – taktovací hodinová linka (generuje Master).
   - **`SI` / `DI`** (*Serial Input / Data In*) – datový vstup do Slave obvodu (odpovídá `MOSI` u SPI).
   - **`SO` / `DO`** (*Serial Output / Data Out*) – datový výstup ze Slave obvodu (odpovídá `MISO` u SPI).
   - **`CS`** (*Chip Select*) – výběr konkrétního obvodu, se kterým Master komunikuje (každý připojený Slave potřebuje vlastní samostatný vodič `CS`).
2. **3vodičové zapojení (poloduplexní):**
   - **`CLK`** – hodinový signál.
   - **`DATA`** – jediný sdílený obousměrný datový vodič.
   - **`CS`** – výběr obvodu.

### 2.2 Časování a protokol přenosu dat
- Přenos je **synchronní** s hodinovým signálem `CLK` (běžná frekvence $f_{\text{CLK}} \approx 1\text{ až }2\text{ MHz}$):
  - Na **vzestupné (náběžné) hraně `CLK`** se data **vzorkují (čtou)**.
  - Na **sestupné hraně `CLK`** se data **mění (vystavují)**.

```text
CS  ____/------------------------------------------------\____  (aktivní = H u 93Cxx)
CLK ______/-\_/-\_/-\_/-\_/-\_/-\_/-\_/-\_/-\_/-\_/-\_/-\_____
DI  ------[SB][OP1][OP0][A5][A4][A3][A2][A1][A0]--------------  (vstup do EEPROM)
DO  ---------------------------------------------[0][D7]...[D0] (čtená data)
```

Existují dva způsoby práce s daty:
1. **Jednoduchý přenos (bez protokolu):** Pouze přímé nasouvání osmice bitů do posuvných registrů nebo budičů displejů taktovaných signálem `CLK`.
2. **Protokolový přenos (typicky sériové paměti EEPROM řady `93C46`, `93C56`, `93C66`):**
   - **Start bit (`SB`):** 1 bit logické `1`, který synchronizuje začátek příkazu po aktivaci `CS`.
   - **Kód režimu (opkód – 2 bity):** Rozhoduje o operaci – např. `10` čtení (*READ*), `01` zápis (*WRITE*), `11` mazání (*ERASE*), `00` povolení/zákaz zápisu (*EWEN/EWDS*).
   - **Adresa paměťové buňky:** Obvykle 6 až 11 bitů podle kapacity paměti (u složitějších obvodů 8–16 bitů).
   - **Data:** Zapisovaná data na lince `DI` nebo čtená data na lince `DO` (8bitová nebo 16bitová organizace).

### 2.3 Napájení a řízení obvodů
- Běžné obvody TTL/CMOS se napájejí **$+5\text{ V}$**, moderní nízkonapěťové paměti EEPROM pracují na **$+3{,}3\text{ V}$** (rozsah $2{,}7\text{–}3{,}6\text{ V}$), speciální bateriové obvody pak již od **$+1{,}8\text{ V}$**.
- V aplikacích obvody MICROWIRE a I²C přímo řídí **mikrokontroléry** (pomocí hardwarových rozhraní SPI/I²C nebo softwarově). Historicky se pro jednoduché PC programátory pamětí EEPROM využíval paralelní port **LPT** (přes oddělovací budiče/rezistory kvůli ochraně portu) nebo sériový port **COM (RS-232)** (délka kabelu do cca $1\text{ m}$); dnes slouží specializované USB převodníky.

---

## 3. Srovnání sběrnic I²C a MICROWIRE / SPI

| Parametr | I²C | MICROWIRE / SPI |
| :--- | :--- | :--- |
| **Původní výrobce** | Philips (NXP) | National Semiconductor (MICROWIRE) / Motorola (SPI) |
| **Počet signálových vodičů** | **2** (`SDA`, `SCL`) bez ohledu na počet obvodů. | **4** (`CLK`, `DI`, `DO`, `CS`) + 1 další `CS` pro každý další Slave (u 3vodičové varianty 3 + další `CS`). |
| **Směr přenosu** | **Poloduplexní** (*half-duplex*). | **Plně duplexní** (*full-duplex* u 4vodičové verze). |
| **Výběr obvodu (adresování)** | Softwarová **7bitová / 10bitová adresa** přenášená po sběrnici. | Hardwarový signál **`CS` (Chip Select)** bez adresy v rámci (u EEPROM je v rámci jen adresa buňky). |
| **Typ výstupů** | Otevřený kolektor / drain + **pull-up rezistory**. | Aktivní dvojčinné (push-pull) výstupy (rychlejší hrany, menší citlivost na kapacitu). |
| **Potvrzení příjmu (ACK)** | Ano (hardwarově po každém bajtu). | Ne (protokol neposkytuje automatické potvrzení na vrstvě sběrnice). |
| **Podpora Multi-Master** | Ano (vestavěná arbitráž). | Ne (jeden pevný Master). |
| **Typická rychlost** | $100\text{ kbit/s}$, $400\text{ kbit/s}$ (až $3{,}4\text{ Mbit/s}$). | $1\text{–}2\text{ MHz}$ (u moderního SPI až desítky MHz). |

---

## 4. Typické aplikace a obvody

- **Sériové paměti EEPROM:** Ukládání konfigurací, kalibračních dat, počítadel (I²C: řada **`24C02`–`24C512`**; MICROWIRE: řada **`93C46`–`93C86`**).
- **Obvody reálného času (RTC):** Uchovávání data a času se záložní baterií (např. I²C obvody **`DS1307`**, **`PCF8563`**, **`PCF8583`**).
- **Digitální senzory:** Čidla teploty (**`LM75`**, `TMP102`), tlaku, vlhkosti, akcelerometry a gyroskopy.
- **A/D a D/A převodníky:** Např. 8bitový I²C převodník **`PCF8591`**, rychlé SPI/MICROWIRE převodníky.
- **Expandéry vstupů/výstupů a budiče displejů:** Rozšíření počtu pinů mikrokontroléru (**`PCF8574`**), posuvné registry, řadiče LCD a LED displejů, ladicí obvody (PLL) v televizorech a radiopřijímačích.
