# 33. Integrovaný měřicí systém GPIB

> **Téma:** Integrovaný měřicí systém IMS-2 / GPIB (HP-IB, IEEE-488, IEC 625) – topologie, 16 signálových linek, třívodičový asynchronní handshake, role zařízení a programování příkazy SCPI.

## 1. Princip, standardy a základní parametry

**GPIB** (*General Purpose Interface Bus*) je mezinárodně normalizovaná **číslicová paralelní měřicí sběrnice** určená k propojování programovatelných laboratorních měřicích přístrojů (multimetrů, osciloskopů, generátorů signálů, spektrálních analyzátorů, zdrojů) a řídicího počítače do jednoho automatizovaného měřicího systému.

### Historie a ekvivalentní označení
- **HP-IB** (*Hewlett-Packard Interface Bus*) – původní firemní návrh společnosti Hewlett-Packard (1965).
- **IEEE-488** (původně IEEE-488.1, rozšířený protokol IEEE-488.2) – celosvětový standard (1975), převzatý také jako **IEC 625**.
- **IMS-2** (*Integrovaný měřicí systém 2*) – normalizované označení téže sběrnice používané v bývalém Československu a zemích RVHP (např. přístroje Tesla Metra).

### Charakteristika a elektrické parametry
V laboratorním prostředí systém umožňuje snadnou změnu zapojení měřicí sestavy (od jednoduchého automatického sběru naměřených dat do PC až po plně automatizované testovací stanice nastavující generátory a zdroje). Protože jde o paralelní sběrnici určenou pro laboratoře, má omezenou komunikační vzdálenost a nižší odolnost vůči silnému průmyslovému rušení než diferenciální průmyslové sběrnice.

| Parametr | Standardní hodnota (IEEE-488.1) |
| :--- | :--- |
| **Počet zařízení na sběrnici** | **Max. 15 zařízení** (bez sběrnicového extenderu), z toho alespoň dvě třetiny musí být zapnuté. |
| **Maximální celková délka kabelů** | **Max. $20\text{ m}$** (a nejvýše $2\text{ m} \times$ počet připojených přístrojů). |
| **Maximální délka mezi 2 sousedními přístroji** | **Max. $2\text{ m}$** (doporučený limit pro plnou rychlost). |
| **Přenosová rychlost** | Běžně až **$1\text{ MB/s}$** (u rozšíření HS488 až $8\text{ MB/s}$). |
| **Elektrická logika** | **Negativní TTL logika** (aktivní log. `1` / `TRUE`: $U \le 0{,}8\text{ V}$; neaktivní log. `0` / `FALSE`: $U \ge 2{,}0\text{ V}$). |
| **Konektor** | Standardní **24pinový konektor IEEE-488** (Centronics / Micro-Ribbon) se stohovatelnými šroubovacími paticemi (*piggyback*). |

*(Pozn.: V čs. systému IMS-2 / normě IEC 625 se u starších přístrojů vyskytoval též 25pinový konektor typu Cannon D-Sub / FRB s jedním nevyužitým nebo stínicím pinem; mezinárodní standard IEEE-488 používá 24pinový konektor s 16 signálovými a 8 zemními/stínicími vodiči.)*

---

## 2. Topologie propojení

Díky **stohovatelným (průchozím) 24pinovým konektorům** (na každém konci kabelu je současně zástrčka i zásuvka) lze přístroje na sběrnici propojovat velmi flexibilně:

- **Lineární (řetězová / *daisy-chain*) topologie** – přístroje jsou propojeny za sebou v jedné řadě.
- **Hvězdicová (*star*) topologie** – více kabelů se stohuje přímo na konektoru řídicího počítače nebo jednoho uzlového přístroje.
- **Kombinovaná topologie** – libovolná kombinace obou (kromě uzavřené smyčky).

```text
  Lineární (řetězová) topologie:                Hvězdicová topologie:

  [Řadič PC]---[Multimetr]---[Generátor]           [Multimetr]
                                 |                      |
                           [Osciloskop]    [Generátor]--[Řadič PC]--[Osciloskop]
```

---

## 3. Struktura konektoru a 16 signálových linek

Kabel GPIB obsahuje celkem **24 vodičů**: **16 aktivních signálových linek** rozdělených do tří funkčních skupin a **8 zemních a stínicích vodičů (`GND`)** (kroucené páry s řídicími signály pro omezení přeslechů).

### 1. Datové linky (8 vodičů: `DIO1` až `DIO8`)
- Paralelní **8bitová obousměrná poloduplexní** (*half-duplex*) sběrnice.
- Přenášejí se po ní jak **data** (naměřené hodnoty, textové příkazy přístrojům v kódu ASCII), tak **adresy a příkazy rozhraní** (rozlišuje linka `ATN`). V jeden okamžik vysílá vždy jen jedno zařízení.

### 2. Linky řízení asynchronního přenosu – Handshake (3 vodiče)
Zajišťují spolehlivý bezchybný přenos každého bajtu nezávisle na rychlosti zúčastněných přístrojů:
- **`DAV` (*Data Valid*)** – řídí **Mluvčí (Talker)**; aktivací oznamuje, že na linkách `DIO1–DIO8` jsou platná a ustálená data.
- **`NRFD` (*Not Ready For Data*)** – řídí **Posluchači (Listeners)**; neaktivní stav signalizuje, že *všichni* adresovaní posluchači jsou připraveni přijmout další bajt.
- **`NDAC` (*Not Data Accepted*)** – řídí **Posluchači (Listeners)**; neaktivní stav signalizuje, že *všichni* adresovaní posluchači již daný bajt úspěšně přečetli.

### 3. Řídicí linky rozhraní (5 vodičů)
- **`ATN` (*Attention*)** – řídí pouze **Řadič**. Je-li aktivní (`TRUE` / $\le 0{,}8\text{ V}$), představují bajty na `DIO` **adresy a příkazy rozhraní** (režim příkazů); je-li neaktivní (`FALSE` / $\ge 2{,}0\text{ V}$), přenášejí se **přístrojová data a textové zprávy** (datový režim).
- **`IFC` (*Interface Clear*)** – řídí systémový **Řadič**. Krátkým impulzem uvede rozhraní všech přístrojů na sběrnici do definovaného výchozího (klidového) stavu.
- **`REN` (*Remote Enable*)** – řídí systémový **Řadič**. Přepíná přístroje z místního (ručního) ovládání čelním panelem na **dálkové ovládání** po sběrnici.
- **`SRQ` (*Service Request*)** – může aktivovat libovolný přístroj jako **žádost o přednostní obsluhu** (obdoba přerušení `IRQ`, např. „měření dokončeno“ nebo „chyba přístroje“).
- **`EOI` (*End or Identify*)** – má dvě funkce:
  1. Při neaktivním `ATN` (datový režim) jej aktivuje Mluvčí společně s posledním bajtem jako označení **konce bloku dat**.
  2. Při aktivním `ATN` jej aktivuje Řadič pro spuštění **paralelního dotazování (*Parallel Poll*)** na stav přístrojů (odpověď na `SRQ`).

---

## 4. Třívodičový asynchronní Handshake (princip přenosu bajtu)

Unikátní vlastností GPIB je **patentovaný třívodičový asynchronní handshake** (`DAV`, `NRFD`, `NDAC`). Linky `NRFD` a `NDAC` používají výstupy s otevřeným kolektorem v negativní logice (drátový součet), takže **rychlost přenosu se automaticky přizpůsobí nejpomalejšímu ze všech současně naslouchajících přístrojů**.

```text
DIO1-8   =====[        Platný bajt dat na sběrnici        ]=====

NRFD     -----\___________________/----------------------------  (aktivní = nízká úroveň)
          (1) Posluchači připraveni (uvolní NRFD -> H)
                                  (3) Přijali DAV -> stáhnou NRFD -> L

DAV      --------------\_______________________/---------------
                       (2) Talker vystaví data  (5) Talker ukončí DAV -> H
                           a aktivuje DAV -> L

NDAC     _________________________/----------------\-----------
                                  (4) Všichni přečetli  (6) Konec cyklu,
                                      -> uvolní NDAC -> H   NDAC zpět -> L
```

### Průběh jednoho cyklu krok za krokem
1. **Příprava:** Všichni naadresovaní posluchači (Listeners) dokončí předchozí operaci a uvolní linku **`NRFD`** do neaktivního stavu (`FALSE` / H) – tím oznámí, že jsou všichni připraveni na příjem. (Dokud je byť jediný pomalý posluchač zaneprázdněn, drží `NRFD` aktivní v L.)
2. **Vystavení dat:** Mluvčí (Talker) vloží bajt na datové linky `DIO1–DIO8`, počká na ustálení signálů a aktivuje **`DAV`** (`TRUE` / L).
3. **Potvrzení příjmu startu:** Posluchači zaznamenají aktivní `DAV`, okamžitě aktivují **`NRFD`** (`TRUE` / L – „nejsme připraveni na další bajt“) a začnou číst data ze sběrnice.
4. **Potvrzení přečtení dat:** Každý posluchač po načtení bajtu uvolní linku **`NDAC`**. Teprve ve chvíli, kdy data přečetl i **nejpomalejší** posluchač, přejde `NDAC` do neaktivního stavu (`FALSE` / H – „všichni přijali data“).
5. **Ukončení přenosu:** Mluvčí zaregistruje uvolnění `NDAC`, deaktivuje **`DAV`** (`FALSE` / H) a může odebrat data z `DIO`.
6. **Návrat do výchozího stavu:** Posluchači na deaktivaci `DAV` zareagují stažením **`NDAC`** zpět na aktivní L a celý cyklus se může opakovat pro další bajt.

---

## 5. Role zařízení, adresování a zprávy

### Role zařízení na sběrnici
Každý přístroj může plnit jednu či více ze tří logických rolí (přidělovaných dynamicky podle potřeb měření):
1. **Řadič (*Controller*):** Řídí tok komunikace na sběrnici (nastavuje `ATN`, přiděluje adresy Mluvčího a Posluchačů, obsluhuje `SRQ`). Obvykle je to řídicí počítač s GPIB kartou nebo USB-GPIB převodníkem. V daném okamžiku smí být **aktivní pouze jeden řadič**.
2. **Mluvčí (*Talker*):** Zařízení, které na sběrnici vysílá data (např. multimetr odesílající naměřené napětí). V jednom okamžiku smí být naadresován **maximálně jeden Mluvčí**.
3. **Posluchač (*Listener*):** Zařízení, které data ze sběrnice přijímá (např. počítač ukládající data, tiskárna/zapisovač nebo generátor přijímající nastavení frekvence). Současně může být aktivních **více Posluchačů**.

### Adresování
- Primární adresa má délku **5 bitů** ($2^5 = 32$ kódů): adresy **`0` až `30`** jsou platné primární adresy přístrojů (přičemž adresa `0` bývá tradičně vyhrazena pro řídicí počítač); kód `31` slouží pro globální odadresování **`UNT`** (*Untalk*) a **`UNL`** (*Unlisten*).
- Volitelně lze použít i 5bitovou **sekundární adresu** (pro modulární přístroje s více zásuvnými kartami).
- Před přenosem dat Řadič aktivuje `ATN`, vyšle příkazy adresování (**MTA** – *My Talk Address* pro Mluvčího a **MLA** – *My Listen Address* pro Posluchače), poté deaktivuje `ATN` a proběhne samotný přenos dat.

### Typy zpráv rozhraní
1. **Místní zprávy (*local messages*)** – interní signály uvnitř přístroje mezi jeho měřicí částí a obvodem rozhraní GPIB (uživatelsky neměnné).
2. **Příkazy rozhraní / styku (*interface messages*)** – adresování a řízení sběrnice (přenášené při aktivním `ATN`).
3. **Přístrojové (zařízením závislé) zprávy (*device messages*)** – konkrétní příkazy k nastavení přístroje a naměřená data (přenášené při neaktivním `ATN`).
4. **Dálkové zprávy (*remote messages*)** – fyzické zprávy předávané po sběrnici mezi funkčními obvody jednotlivých přístrojů.

---

## 6. Programování přístrojů – standard SCPI

Původní norma IEEE-488.1 definovala pouze fyzickou a linkovou vrstvu; každý výrobce používal vlastní formát příkazů. Až norma **IEEE-488.2** (1987) a na ni navazující standard **SCPI** (*Standard Commands for Programmable Instruments*, 1990) zavedly jednotnou čitelnou textovou (ASCII) syntaxi příkazů s hierarchickou strukturou, která se dnes používá nejen na GPIB, ale i přes USB (USBTMC) a Ethernet (LXI):

- **Povinné společné příkazy IEEE-488.2 (začínají hvězdičkou `*`):**
  - `*IDN?` – dotaz na identifikaci přístroje (výrobce, model, sériové číslo, firmware).
  - `*RST` – reset přístroje do výchozího stavu.
  - `*TST?` – spuštění vnitřního autotestu.
- **Hierarchické příkazy SCPI (příklad pro digitální multimetr a generátor):**
  - `:CONF:VOLT:DC 10,0.001` – nastavení měření stejnosměrného napětí (rozsah $10\text{ V}$, rozlišení $1\text{ mV}$).
  - `:MEAS:VOLT:DC?` – provedení měření stejnosměrného napětí a vrácení hodnoty.
  - `:FREQ 1000` – nastavení kmitočtu generátoru na $1\text{ kHz}$.
  - `:OUTP ON` – zapnutí výstupu generátoru.
