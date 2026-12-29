# 12. 16bitové počítače

První 16bitové mikroprocesory se začaly objevovat v polovině 70. let 20. století (např. National Semiconductor PACE, Texas Instruments TMS9900 v roce 1975–1976). Zásadní historický průlom přinesla řada **Intel 8086** (1978), **Intel 8088** (1979 – programově plně kompatibilní s 8086, vnitřně 16bitový, ale s 8bitovou vnější datovou sběrnicí, použitý v prvním IBM PC) a **Intel 80286** (1982). Mezi další významné 16bitové procesory patří **Motorola 68000** (16/32bitová architektura – Apple Macintosh, Amiga, Atari ST) či **WDC 65C816** (Apple IIGS, SNES).

Hlavním důvodem přechodu z 8bitové na 16bitovou architekturu bylo překonání omezení při aritmetických operacích a velikosti adresovatelné paměti:
- Zatímco 8bitový procesor pracuje v jednom kroku s čísly $0$ až $255$, **16bitové slovo** pojme $2^{16} = 65\,536$ hodnot (bez znaménka **$0$ až $65\,535$**, se znaménkem v doplňkovém kódu **$-32\,768$ až $+32\,767$**).
- Jediný 16bitový registr dokáže přímo adresovat **$64\text{ KiB}$** paměti; díky segmentaci paměti však procesor 8086 adresoval až **$1\text{ MiB}$** (20bitová adresová sběrnice) a 80286 dokonce **$16\text{ MiB}$** (24bitová adresová sběrnice).

---

## 1. Základní funkční bloky 16bitového počítače

- **Vstup a výstup (I/O):** Rozhraní pro komunikaci počítače s okolím (klávesnice, displej, disky, porty, logické obvody). Přenos dat probíhá přes vstupně-výstupní porty (u 8086 samostatný 16bitový I/O adresový prostor 64 KiB instrukcemi `IN` a `OUT`) nebo pomocí paměťově mapovaných registrů.
- **Operační paměť:** Uchovává běžící programy i data. U 16bitové řady x86 je použita Von Neumannova koncepce (společná paměť organizovaná po bajtech, slova se ukládají v pořadí *Little-Endian* – nižší bajt na nižší adrese).
- **ALU (Aritmeticko-logická jednotka):** 16bitová jednotka vykonávající celočíselné aritmetické operace (včetně hardwarového násobení `MUL`/`IMUL` a dělení `DIV`/`IDIV`), logické operace (`AND`, `OR`, `XOR`, `NOT`), porovnávání a bitové posuvy.
- **Řadič:** Řídí dekódování instrukcí, přesuny dat mezi registry a pamětí a generuje řídicí signály sběrnice.
- **Matematický koprocesor (FPU – např. Intel `8087`, `80287`):** Specializovaný koprocesor určený pro rychlé výpočty v **pohyblivé řádové čárce** (IEEE 754) a goniometrické či logaritmické funkce ($\sin, \cos, \sqrt{x}, x^y$). Jednoduché celočíselné operace zůstávají hlavnímu procesoru. U 16bitových počítačů byl koprocesor samostatným čipem v patici na základní desce; od procesoru 80486DX je integrován přímo v hlavním CPU.
- **Vyrovnávací paměť (Cache):** Velmi rychlá paměť typu **SRAM** umístěná v těsné blízkosti procesoru, která překlenuje rychlostní rozdíl mezi procesorem a pomalejší operační pamětí DRAM. Začala se šířit na přelomu 16/32bitové éry (od jednotek kB tehdy až po desítky MB dnes).

---

## 2. Vnitřní architektura procesoru Intel 8086 (BIU a EU)

Významnou novinkou procesoru Intel 8086 bylo rozdělení na **dvě paralelně pracující vnitřní jednotky**, což umožnilo první stupeň **zřetězeného zpracování instrukcí (*pipelining*)**:

```mermaid
flowchart LR
    subgraph CPU["Mikroprocesor Intel 8086"]
        subgraph EU["EU – Execution Unit (Výkonná jednotka)"]
            ALU["16bitová ALU + FLAGS"]
            REGS["Univerzální registry\n(AX, BX, CX, DX, SP, BP, SI, DI)"]
            CU["Dekodér a řadič EU"]
        end

        QUEUE["6bajtová instrukční fronta\n(Prefetch Queue)"]

        subgraph BIU["BIU – Bus Interface Unit (Sběrnicová jednotka)"]
            SEG["Segmentové registry\n(CS, DS, SS, ES) + IP"]
            ADDR["20bitová sčítačka adres\n(Segment × 16 + Offset)"]
            BUSCTL["Řadič sběrnice"]
        end

        BIU -->|Přednačítání instrukcí| QUEUE
        QUEUE --> CU
        EU <-->|Vnitřní 16b datová sběrnice| BIU
    end

    BUSCTL <--> EXT["Systémová sběrnice\n(20b A-BUS, 16b D-BUS, C-BUS)"]
```

1. **BIU (*Bus Interface Unit* – sběrnicová jednotka):** Zajišťuje veškerou komunikaci s pamětí a I/O sběrnicí, počítá 20bitové fyzické adresy a v době, kdy jednotka EU nevyužívá sběrnici, **dopředu načítá další bajty instrukcí** do **6bajtové instrukční fronty** (u 8088 je fronta 4bajtová).
2. **EU (*Execution Unit* – výkonná jednotka):** Odebírá připravené instrukce z fronty, dekóduje je a vykonává v 16bitové ALU nad univerzálními registry.

### Vykonávání instrukcí a zřetězené zpracování (Pipelining)
Základní Von Neumannův instrukční cyklus probíhá ve třech fázích:
1. **Výběr instrukce (*Fetch*)**,
2. **Dekódování instrukce (*Decode*)**,
3. **Vykonání instrukce (*Execute*)**.

Díky oddělení BIU a EU dochází k **překrývání těchto fází (*pipelining*)** – zatímco EU vykonává předchozí instrukci, BIU již vybírá ze sběrnice instrukci následující. *(Pozdější generace procesorů přidaly hlubší pipeline, více paralelních ALU – superskalární architekturu – a hardwarový multithreading / vícejádrové procesory.)*

---

## 3. Segmentace paměti u architektury 8086

Procesor 8086 má všechny vnitřní registry 16bitové (rozsah $64\text{ KiB}$), ale vnější adresová sběrnice je **20bitová** ($2^{20} = 1\,048\,576\text{ B} = \mathbf{1\text{ MiB}}$). Adresování celého $1\text{ MiB}$ prostoru je vyřešeno **segmentací paměti**:

- Paměť je logicky rozdělena na překrývající se **segmenty o velikosti $64\text{ KiB}$**, které mohou začínat na každé 16bajtové hranici (tzv. *paragrafu*).
- Každá logická adresa je zapsána dvojicí `Segment : Offset` (oba 16bitové).
- Jednotka BIU vypočítá **20bitovou fyzickou adresu** posunutím hodnoty segmentového registru o 4 bity vlevo (tj. vynásobením 16, v HEX přidáním jedné nuly na konec) a přičtením 16bitového offsetu:

$$\text{Fyzická adresa} = \text{Segment} \times 16 + \text{Offset}$$

**Příklad výpočtu fyzické adresy:**
Je-li v segmentovém registru `CS = 1234h` a v ukazateli instrukcí `IP = 0050h`:

$$\text{Fyzická adresa} = \texttt{12340h} + \texttt{0050h} = \texttt{12390h}$$

---

## 4. Registry 16bitového procesoru (Intel 8086)

Registry 16bitových procesorů řady x86 dělíme do tří základních skupin (celkem 14 šestnáctibitových registrů):

### 1. Univerzální (datové a ukazatelové) registry
Čtyři datové registry jsou plně přístupné jako 16bitové, nebo odděleně jako horní (**H** – *High*) a dolní (**L** – *Low*) 8bitové poloviny:

| 16b registr | 8b části | Název a hlavní určení |
| :---: | :---: | :--- |
| **`AX`** | `AH`, `AL` | **Akumulátor (střadač)** – aritmetické operace (`MUL`, `DIV`), I/O operace |
| **`BX`** | `BH`, `BL` | **Bázový registr** – nepřímé adresování dat v paměti |
| **`CX`** | `CH`, `CL` | **Čítač (*Counter*)** – počítadlo smyček (`LOOP`), počet bitových posuvů |
| **`DX`** | `DH`, `DL` | **Datový registr** – horní slovo při 16b násobení/dělení, adresa I/O portu |

Ukazatelové a indexové registry (pouze 16bitové):
- **`SP`** (*Stack Pointer*) – ukazatel vrcholu zásobníku (spolu se segmentem `SS`).
- **`BP`** (*Base Pointer*) – bázový ukazatel v zásobníku (přístup k parametrům funkcí).
- **`SI`** (*Source Index*) – zdrojový indexový registr (řetězcové operace, spolu s `DS`).
- **`DI`** (*Destination Index*) – cílový indexový registr (řetězcové operace, spolu s `ES`).

### 2. Segmentové registry (určují 64 KiB segmenty v paměti)
- **`CS`** (*Code Segment*) – segment programu (kódu), spolupracuje s `IP`.
- **`DS`** (*Data Segment*) – hlavní datový segment pro proměnné.
- **`SS`** (*Stack Segment*) – segment zásobníku, spolupracuje s `SP` a `BP`.
- **`ES`** (*Extra Segment*) – pomocný datový segment (např. cíl řetězcových přenosů).

### 3. Speciální registry
- **`IP`** (*Instruction Pointer*) – 16bitový čítač instrukcí (offset následující instrukce v segmentu `CS`; nelze do něj zapisovat přímo přes `MOV`, mění se skoky a voláním podprogramů).
- **`FLAGS`** – 16bitový příznakový registr obsahující:
  - **6 stavových příznaků:** `CF` (přenos), `PF` (parita), `AF` (pomocný přenos), `ZF` (nula), `SF` (znaménko), `OF` (přetečení),
  - **3 řídicí příznaky:** `IF` (povolení maskovatelných přerušení), `DF` (směr řetězcových operací), `TF` (krokovací režim *Trap* pro ladění).

---

## 5. Reálný a chráněný režim (Intel 80286)

Procesor **Intel 80286** (1982) rozšířil 16bitovou architekturu 8086 o dva pracovní režimy:

| Vlastnost | Reálný režim (*Real Mode*) | Chráněný režim (*Protected Mode*) |
| :--- | :--- | :--- |
| **Kompatibilita** | Plně kompatibilní s Intel 8086 / MS-DOS | Vyžaduje OS s podporou chráněného režimu (OS/2, Windows 3.x, Unix) |
| **Adresovatelná fyzická paměť** | $1\text{ MiB}$ (20 bitů) | **$16\text{ MiB}$** (24 bitů), virtuální paměť až $1\text{ GiB}$ |
| **Význam segmentových registrů** | Přímá horní část fyzické adresy ($\times 16$) | **Selektory** – indexy do tabulek deskriptorů (`GDT` / `LDT`) |
| **Ochrana paměti a multitasking** | Žádná (každý program může přepsat celý systém) | **4 úrovně oprávnění (Ring 0–3)**, hardwarová izolace procesů |

---

## 6. Shrnutí: výhody, nevýhody, využití a historie

### ![Výhody](obrazky/12-obr-01.gif) Výhody oproti 8bitovým počítačům
- **Násobně vyšší výpočetní výkon** – 16bitová ALU zpracuje v jediném kroku dvojnásobek dat (rozsah až $65\,535$) a disponuje hardwarovým násobením i dělením.
- **Řádově větší adresovatelná paměť** ($1\text{ MiB}$ u 8086, $16\text{ MiB}$ u 80286 oproti $64\text{ KiB}$ u 8bitových CPU).
- **Nové architektonické prvky:** instrukční fronta (*pipelining*), podpora matematického koprocesoru (`8087`/`80287`), a od 80286 i chráněný režim pro multitasking.

### ![Nevýhody](obrazky/12-obr-02.png) Nevýhody oproti 8bitovým počítačům
- **Vyšší složitost a cena** samotného procesoru i okolních obvodů (širší sběrnice, složitější základní deska, demultiplexování 16bitové sběrnice).
- **Vyšší spotřeba elektrické energie** a větší pouzdra (DIP-40, PLCC-68) oproti jednoduchým 8bitovým mikrokontrolérům.
- **Složitost segmentace paměti** u řady 8086/80286 (nutnost práce se segmenty a 64 KiB limitem jednoho segmentu – tzv. paměťové modely *tiny, small, compact, large, huge*).

### ![Využití](obrazky/12-obr-03.gif) Využití
- V 80. letech tvořily 16bitové procesory základ revoluce **osobních počítačů** (IBM PC/XT s 8088, IBM PC/AT s 80286, Amiga, Atari ST) a herních konzolí (Sega Mega Drive, Super Nintendo).
- V současnosti mají 16bitové jednočipové mikrokontroléry a signálové řadiče (např. **TI MSP430**, **Microchip PIC24 / dsPIC**, **Infineon C166**) stále silné uplatnění v **průmyslové automatizaci, automobilové elektronice, měřicí technice** a ultra-nízkopříkonových bateriových zařízeních.

### ![Zajímavosti](obrazky/12-obr-04.gif) Zajímavosti
- Každý moderní 64bitový procesor PC (Intel Core / AMD Ryzen) **dodnes po zapnutí startuje v 16bitovém reálném režimu** kompatibilním s Intel 8086 z roku 1978, než jej zavaděč (BIOS/UEFI) přepne do 32bitového a 64bitového režimu!
- Procesor **Intel 80286** neměl oficiální instrukci pro návrat z chráněného režimu zpět do reálného režimu – operační systémy musely vyvolat hardwarový reset CPU (přes řadič klávesnice `8042` nebo trojitou výjimku *triple fault*), aby se vrátily do reálného režimu.

### ![Historie](obrazky/12-obr-05.gif) Historie
- **1975–1976:** První 16bitové jednočipové mikroprocesory (National PACE, TI TMS9900).
- **1978:** **Intel 8086** – zrod architektury **x86**, 29 000 tranzistorů, takt $5\text{–}10\text{ MHz}$, $1\text{ MiB}$ RAM.
- **1979:** **Intel 8088** a **Motorola 68000**; v roce **1981** si IBM vybrala levný 8088 pro přelomový **IBM PC 5150**, čímž ustanovila standard x86 na další desetiletí.
- **1982:** **Intel 80286** (134 000 tranzistorů, chráněný režim, $16\text{ MiB}$ RAM) – srdce počítačů **IBM PC/AT** (1984), které o rok později začala postupně nahrazovat 32bitová éra s procesorem Intel 80386 (1985).
