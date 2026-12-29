# 10. Sběrnice mikropočítačů

> **Téma:** Struktura systémové sběrnice mikropočítače (adresová A-BUS, datová D-BUS a řídicí C-BUS), třístavová logika (Tri-State) a buzení sběrnic, multiplexování adresy/dat a časování sběrnicového cyklu.

**Sběrnice (*Bus*)** je společný soubor elektrických vodičů (a k nim příslušných komunikačních a časovacích pravidel), který zajišťuje **přenos adres, dat a řídicích signálů v binárním kódu** mezi procesorem (CPU), pamětmi a vstupně-výstupními (periferními) obvody.

Celá hlavní sběrnice mikropočítače se nazývá **systémová sběrnice** a skládá se ze tří funkčních částí: **adresové (A-BUS)**, **datové (D-BUS)** a **řídicí (C-BUS)**. Zapojení rozšiřujících systémových sběrnic bývá normalizováno (např. `ISA`, `PCI`, `PCIe`, `VME`, `S-100`). Kromě systémové sběrnice se používá také rychlá **lokální sběrnice** (přímá sběrnice spojující procesor s nejbližší pamětí či grafickým/periferním obvodem), která pracuje na vyšším kmitočtu než obecná systémová sběrnice.

---

## 1. Tři složky systémové sběrnice

### 1. Adresová sběrnice (`A-BUS` – Address Bus)
- Přenáší binární adresy paměťových buněk nebo vstupně-výstupních portů z procesoru (případně z řadiče DMA) do pamětí a periferních obvodů.
- Přenos je **jednosměrný** (vždy od aktivního řídicího prvku – *Master*, obvykle CPU – směrem k adresovaným obvodům – *Slave*).
- **Šířka adresové sběrnice ($n$ vodičů)** přímo určuje maximální velikost přímo adresovatelného paměťového prostoru:

$$\text{Adresový prostor} = 2^n \text{ adres (zpravidla bajtů)}$$

| Počet adresových vodičů ($n$) | Adresovatelný prostor ($2^n$) | Typický příklad procesoru |
| :---: | :---: | :--- |
| 16 bitů (`A0`–`A15`) | $65\,536\text{ B} = 64\text{ KiB}$ | Intel 8080, 8085, Z80, 8051 |
| 20 bitů (`A0`–`A19`) | $1\,048\,576\text{ B} = 1\text{ MiB}$ | Intel 8086 / 8088 |
| 24 bitů (`A0`–`A23`) | $16\text{ MiB}$ | Intel 80286, Motorola 68000 |
| 32 bitů (`A0`–`A31`) | $4\text{ GiB}$ | Intel 80386, Pentium |
| 64 bitů (fyzicky 40–52 b) | až $16\text{ EiB}$ (fyzicky TB–PB) | Moderní 64bitové CPU (x86-64, ARM64) |

### 2. Datová sběrnice (`D-BUS` – Data Bus)
- Přenáší vlastní data a strojové instrukce mezi procesorem, operační pamětí a periferními obvody.
- Přenos je **obousměrný** (při čtení směrem do CPU, při zápisu směrem z CPU).
- Šířka datové sběrnice se zpravidla rovná **šířce datového slova procesoru** (8, 16, 32 nebo 64 bitů) – výjimkou jsou např. Intel 8088 (16b CPU s 8b vnější D-BUS) nebo moderní 64b sběrnice u pamětí. Čím širší je datová sběrnice, tím více dat lze přenést v jediném sběrnicovém cyklu.

### 3. Řídicí sběrnice (`C-BUS` – Control Bus)
- Přenáší jednobitové, převážně jednosměrné řídicí a stavové signály, které synchronizují a řídí činnost všech obvodů připojených ke sběrnici.
- Přesná sada řídicích signálů se u různých rodin procesorů mírně liší, nicméně klíčové funkce jsou společné:

| Signál | Směr (vůči CPU) | Funkce |
| :--- | :---: | :--- |
| **`CLK`** | Vstup / Výstup | Systémový hodinový signál synchronizující časování sběrnice |
| **`RESET`** | Vstup | Uvedení procesoru a všech periferií do výchozího počátečního stavu |
| **`RD` ($\overline{\text{RD}}$)** | Výstup | Čtení dat z adresovaného obvodu (aktivní obvykle v log. `0`) |
| **`WR` ($\overline{\text{WR}}$)** | Výstup | Zápis dat z D-BUS do adresovaného obvodu |
| **`MREQ` ($\overline{\text{MREQ}}$)** | Výstup | Výběr adresového prostoru paměti (příp. společný signál `IO/M̄`) |
| **`IORQ` ($\overline{\text{IORQ}}$)** | Výstup | Výběr adresového prostoru vstupně-výstupních (I/O) portů |
| **`INT` / `NMI`** | Vstup | Žádost periferie o maskovatelné / nemaskovatelné přerušení |
| **`INTA` ($\overline{\text{INTA}}$)** | Výstup | Potvrzení přijetí žádosti o přerušení řadiči přerušení |
| **`READY` / `WAIT`** | Vstup | Zpomalení sběrnicového cyklu pomalejší pamětí (vložení čekacích taktů) |
| **`HOLD` / `HLDA`** | Vstup / Výstup | Řízení přímého přístupu do paměti (**DMA**) – žádost o uvolnění sběrnice (`HOLD`) a potvrzení uvolnění (`HLDA`) |
| **`ALE`** | Výstup | *Address Latch Enable* – záznam adresy při multiplexované sběrnici |

> **Přímý přístup do paměti (DMA – *Direct Memory Access*):** Umožňuje rychlý přenos velkých bloků dat mezi periferními zařízeními (např. pevným diskem) a operační pamětí RAM bez účasti procesoru. Řadič DMA požádá procesor signálem `HOLD`, procesor odpojí své výstupy sběrnic do vysoké impedance (Hi-Z) a potvrdí `HLDA`; po dobu přenosu řídí sběrnici řadič DMA.

---

## 2. Buzení sběrnic a třístavová logika (Tri-State)

**Buzení sběrnice** znamená přivádění definovaných logických úrovní (`0` nebo `1`) s dostatečnou proudovou zatížitelností na vodiče sběrnice.

### Proč nelze spojit běžné TTL výstupy přímo na společnou sběrnici
Běžné hradlo TTL má dvojčinný výstup s tzv. **aktivním zdvihem (*totem-pole*)** – v log. `1` spojuje výstup tvrdě k $+5\text{ V}$, v log. `0` tvrdě k zemi. Pokud by na jednu datovou linku vysílaly dva obvody současně opačné úrovně (`0` a `1`), vznikl by mezi $+5\text{ V}$ a `GND` **přímý zkrat** vedoucí ke zničení obvodů a neplatné logické úrovni.

### Řešení: třístavová logika (Tri-State – TS)
Všechny obvody připojené na společnou sběrnici (CPU, RAM, ROM, periferie) musí používat **třístavové výstupy**, které umí přejít do tří stavů:
1. **Logická `0`** (nízká úroveň, spojeno k `GND`),
2. **Logická `1`** (vysoká úroveň, spojeno k $+U_{CC}$),
3. **Třetí stav – vysoká impedance (`Hi-Z`, odpojeno):** oba výstupní tranzistory jsou uzavřeny, obvod elektricky „zmizí“ ze sběrnice a nijak ji neovlivňuje.

V daném okamžiku smí na datovou sběrnici vysílat **vždy nejvýše jeden obvod** (vybraný dekodérem adres signálem $\overline{\text{CS}}$ a řídicím signálem $\overline{\text{RD}}$); všechny ostatní obvody mají výstupy ve stavu `Hi-Z`.

*(Pro sdílené řídicí linky typu `INT` nebo `WAIT`, které může aktivovat více periferií současně, se používají výstupy s **otevřeným kolektorem / drenem** a společným pull-up rezistorem – funkce drátového OR/AND.)*

### Budiče sběrnic (Bus Drivers / Transceivers)
Procesor má omezený výstupní proud (*fan-out*) a nemůže přímo budit velký počet paměťových čipů ani dlouhé spoje základní desky s velkou parazitní kapacitou. Proto se na sběrnice zařazují **výkonové třístavové budiče**:
- **Jednosměrné budiče** pro A-BUS a C-BUS (např. 8bitový `74LS244`),
- **Obousměrné budiče (*transceivers*)** pro D-BUS (např. `74LS245` nebo Intel `8286`, se signálem směru `DIR` a povolením $\overline{\text{OE}}$).

---

## 3. Multiplexování adresy a dat

Aby procesor nepotřeboval příliš rozměrné pouzdro s velkým počtem vývodů, používá se často **časové multiplexování** – stejné fyzické piny slouží v první části sběrnicového cyklu jako **adresová sběrnice** a ve druhé části téhož cyklu jako **datová sběrnice**:
- **Intel 8085 / Intel 8051 (vnější sběrnice):** 8 pinů **`AD0`–`AD7`** sdílí dolní bajt adresy (`A0`–`A7`) a data (`D0`–`D7`), zatímco `A8`–`A15` jsou samostatné.
- **Intel 8086:** 16 pinů **`AD0`–`AD15`** sdílí dolních 16 bitů adresy a 16bitová data (a horní 4 bity adresy `A16`–`A19` jsou multiplexovány se stavovými signály `S3`–`S6`).

### Demultiplexování pomocí signálu `ALE`
K oddělení adresy od dat se používá externí 8bitový **transparentní záchytný registr (*latch*)** (např. `74LS373` nebo `8282`), řízený signálem **`ALE`** (*Address Latch Enable*):
1. Na začátku cyklu (takt `T1`) vystaví CPU na piny `AD0`–`AD7` dolní bajt adresy a současně vyšle impulz **`ALE = 1`**.
2. Na sestupné hraně `ALE` registr `74LS373` adresu **zafixuje (uzamkne)** na svých výstupech `A0`–`A7` po zbytek celého cyklu.
3. V dalších taktech (`T2`–`T3`) přepne CPU piny `AD0`–`AD7` do režimu **datové sběrnice `D0`–`D7`** pro čtení nebo zápis dat.

```text
  CPU [AD0..AD7] --+---> [ 74LS373 Latch ] ---> A0..A7 (stabilní adresa)
                   |            ^
  CPU [ALE] -------|------------+
                   +--------------------------> D0..D7 (datová sběrnice)
```

---

## 4. Časování sběrnicového cyklu (čtení a zápis)

Jeden sběrnicový (strojový) cyklus paměti se typicky skládá ze 3 až 4 hodinových taktů (`T1`, `T2`, `T3`, příp. čekací takty `Tw`):

### Časový diagram cyklu ČTENÍ z paměti (multiplexovaná sběrnice)

```text
  Takt:     |    T1     |    T2     |    T3     |
  CLK:      __|¯¯¯|_____|¯¯¯|_____|¯¯¯|_____|¯¯¯|__

  ALE:      __|¯¯¯|________________________________   (zápis adresy do latche)

  A8..A15:  ===<======== Horní bajt adresy =======>===

  AD0..AD7: ===< Dolní  >< Hi-Z >< Platná data  >===
               < adresa >        (vysílá paměť)

  RD (neg): ¯¯¯¯¯¯¯¯¯¯¯¯|___________________|¯¯¯¯¯¯   (aktivní v log. 0)
                                          ^
                                    CPU načte data
```

1. **`T1`:** CPU vystaví celou adresu (`A8`–`A15` a na `AD0`–`AD7` dolní bajt), aktivuje `ALE` a vybere paměť (`MREQ` / `IO/M̄`). Na konci `T1` je adresa zafixována v záchytném registru.
2. **`T2`:** CPU přepne `AD0`–`AD7` do vstupního stavu (`Hi-Z`) a aktivuje signál čtení $\overline{\text{RD}} = 0$. Adresovaná paměť po uplynutí své vybavovací doby vystaví data na sběrnici. *(Nestíhá-li paměť, stáhne vstup `READY` do `0` a CPU vloží čekací takty `Tw`.)*
3. **`T3`:** CPU vzorkuje (přečte) stabilní data ze sběrnice do svého vnitřního registru a deaktivuje $\overline{\text{RD}} = 1$; paměť přepne výstup zpět do `Hi-Z`.

### Cyklus ZÁPISU do paměti
Průběh v `T1` je shodný (vystavení a zachycení adresy). V `T2` však procesor místo přechodu do `Hi-Z` vystaví na `AD0`–`AD7` **zapisovaná data** a aktivuje signál zápisu $\overline{\text{WR}} = 0$. Na vzestupné hraně $\overline{\text{WR}}$ v taktu `T3` paměť data převezme a zapíše do adresované buňky.
