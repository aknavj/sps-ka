# 12. 16bitové a vícebitové procesory

> **Téma:** 16bitové a vícebitové procesory – struktura, přehled, 8086 až Pentium 4 (a 64bitové procesory)

Vývoj osobních počítačů od konce 70. let po současnost určoval postupný přechod od **8bitových** mikroprocesorů k **16bitovým** (Intel 8086, 80286), **32bitovým** (IA-32: 80386 až Pentium 4, AMD Athlon) a nakonec **64bitovým** procesorům (x86-64: AMD64 / Intel 64).

Hlavním důvodem zvětšování bitové šířky slova bylo překonání omezení při aritmetických výpočtech a především zvětšení **adresovatelné operační paměti**:
- **8bitový procesor:** zpracovává v jednom kroku čísla $0$ až $255$ ($2^8$), adresuje standardně $64\text{ KiB}$ ($2^{16}\text{ B}$).
- **16bitový procesor:** slovo pojme $2^{16} = 65\,536$ hodnot (bez znaménka **$0$ až $65\,535$**, se znaménkem v doplňkovém kódu **$-32\,768$ až $+32\,767$**). Díky segmentaci adresuje Intel 8086 až **$1\text{ MiB}$** (20b adresa) a Intel 80286 až **$16\text{ MiB}$** (24b adresa).
- **32bitový procesor:** slovo pojme přes $4{,}29 \cdot 10^9$ hodnot, lineárně adresuje až **$4\text{ GiB}$** ($2^{32}\text{ B}$) bez složité 16b segmentace.
- **64bitový procesor:** teoretický adresní prostor $2^{64}\text{ B} = \mathbf{16\text{ EiB}}$ (exabajtů), v praxi realizováno 48 bitů virtuální adresy ($256\text{ TiB}$).

---

## 1. Základní funkční bloky 16bitového a vícebitového procesoru

- **Vstup a výstup (I/O):** Rozhraní pro komunikaci počítače s okolím (klávesnice, displej, disky, porty). U řady x86 probíhá komunikace buď přes samostatný 16bitový I/O adresový prostor ($64\text{ KiB}$) instrukcemi `IN` a `OUT`, nebo přes paměťově mapované registry (*MMIO*).
- **Operační paměť:** Uchovává běžící programy i data (Von Neumannova koncepce, adresování po bajtech, ukládání slov v pořadí *Little-Endian* – nižší bajt na nižší adrese).
- **ALU (Aritmeticko-logická jednotka):** Vykonává celočíselné aritmetické operace (včetně hardwarového násobení `MUL`/`IMUL` a dělení `DIV`/`IDIV`), logické operace (`AND`, `OR`, `XOR`, `NOT`), porovnávání a bitové posuvy. Moderní superskalární procesory mají několik paralelních ALU.
- **Řadič (CU – *Control Unit*):** Dekóduje instrukce, řídí přesuny dat mezi registry a pamětí a generuje řídicí signály sběrnic.
- **Matematický koprocesor (FPU – *Floating Point Unit*):** Specializovaná jednotka pro rychlé výpočty v **pohyblivé řádové čárce** (IEEE 754) a goniometrické či logaritmické funkce ($\sin, \cos, \sqrt{x}, x^y$). U 16bitových a 386 počítačů šlo o samostatný čip v patici na základní desce (`8087`, `80287`, `80387`); od procesoru **80486DX** je integrován přímo v hlavním CPU.
- **Vyrovnávací paměť (Cache L1, L2, L3):** Velmi rychlá statická paměť **SRAM** umístěná na čipu procesoru (dříve i na základní desce), která překlenuje rychlostní propast mezi rychlým jádrem CPU a pomalejší operační pamětí DRAM.
- **Jednotka správy paměti (MMU – *Memory Management Unit*):** Od generace 80286/80386 zajišťuje překlad virtuálních adres na fyzické, stránkování a hardwarovou ochranu paměti.

---

## 2. 16bitové procesory a architektura Intel 8086

První 16bitové mikroprocesory se objevily v polovině 70. let (National Semiconductor PACE, TI TMS9900). Zásadní průlom přinesla řada **Intel 8086** (1978), **Intel 8088** (1979 – vnitřně 16bitový, ale s 8bitovou vnější datovou sběrnicí, použitý v prvním **IBM PC 5150**) a **Intel 80286** (1982). Mimo platformu PC vynikala **Motorola 68000** (16/32bitová architektura – Apple Macintosh, Amiga, Atari ST) či **WDC 65C816** (Apple IIGS, SNES).

### Vnitřní architektura Intel 8086 (BIU a EU)
Zásadní novinkou 8086 bylo rozdělení na **dvě paralelně pracující jednotky**, což zavedlo první stupeň **zřetězeného zpracování instrukcí (*pipelining*)**:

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

1. **BIU (*Bus Interface Unit* – sběrnicová jednotka):** Řídí veškerou komunikaci se sběrnicí, počítá 20bitové fyzické adresy a v době nečinnosti **přednačítá další bajty instrukcí** do **6bajtové instrukční fronty** (u 8088 je fronta 4bajtová).
2. **EU (*Execution Unit* – výkonná jednotka):** Odebírá instrukce z fronty, dekóduje je a vykonává v 16bitové ALU nad univerzálními registry.

### Segmentace paměti u architektury 8086
Všechny vnitřní registry 8086 jsou 16bitové (rozsah $64\text{ KiB}$), ale adresová sběrnice je **20bitová** ($2^{20} = \mathbf{1\text{ MiB}}$). Adresování řeší **segmentace paměti**:
- Paměť se člení na překrývající se **segmenty o velikosti $64\text{ KiB}$** začínající na každé 16bajtové hranici (*paragrafu*).
- Logická adresa se zapisuje jako dvojice `Segment : Offset` a BIU z ní vypočítá 20bitovou fyzickou adresu:
  $$
  \text{Fyzická adresa} = \text{Segment} \times 16 + \text{Offset}
  $$
- **Příklad:** Pro `CS = 1234h` a `IP = 0050h` je fyzická adresa $\texttt{12340h} + \texttt{0050h} = \texttt{12390h}$.

### Registry procesoru Intel 8086 (a jejich rozšíření v 32b a 64b)
Procesor 8086 obsahuje 14 šestnáctibitových registrů rozdělených do tří skupin:

1. **Univerzální datové a ukazatelové registry:**
   | 16b registr (8086) | 8b části | 32b rozšíření (386+) | 64b rozšíření (x86-64) | Hlavní určení |
   | :---: | :---: | :---: | :---: | :--- |
   | **`AX`** | `AH`, `AL` | `EAX` | `RAX` | **Akumulátor (střadač)** – aritmetika (`MUL`, `DIV`), I/O |
   | **`BX`** | `BH`, `BL` | `EBX` | `RBX` | **Bázový registr** – nepřímé adresování dat v paměti |
   | **`CX`** | `CH`, `CL` | `ECX` | `RCX` | **Čítač (*Counter*)** – smyčky (`LOOP`), počet bitových posuvů |
   | **`DX`** | `DH`, `DL` | `EDX` | `RDX` | **Datový registr** – horní slovo při násobení/dělení, adresa I/O portu |
   | **`SP`** | — | `ESP` | `RSP` | *Stack Pointer* – ukazatel vrcholu zásobníku (se segmentem `SS`) |
   | **`BP`** | — | `EBP` | `RBP` | *Base Pointer* – bázový ukazatel v zásobníku (parametry funkcí) |
   | **`SI`** | — | `ESI` | `RSI` | *Source Index* – zdrojový index pro řetězcové operace (`DS`) |
   | **`DI`** | — | `EDI` | `RDI` | *Destination Index* – cílový index pro řetězcové operace (`ES`) |
   *(Architektura x86-64 navíc přidala 8 nových 64bitových univerzálních registrů `R8`–`R15`.)*

2. **Segmentové registry:** `CS` (kód), `DS` (data), `SS` (zásobník), `ES` (pomocný datový; od 80386 přibyly ještě `FS` a `GS`).
3. **Speciální registry:**
   - **`IP` / `EIP` / `RIP`** (*Instruction Pointer*) – čítač instrukcí (ukazuje na následující instrukci).
   - **`FLAGS` / `EFLAGS` / `RFLAGS`** – příznakový registr: 6 stavových příznaků (`CF`, `PF`, `AF`, `ZF`, `SF`, `OF`) a řídicí příznaky (`IF` – povolení přerušení, `DF` – směr řetězců, `TF` – krokovací režim pro ladění).

---

## 3. Přehled vývoje 32bitových procesorů (IA-32: 80386 až Pentium 4)

Přechod na 32bitovou architekturu **IA-32** (*Intel Architecture 32-bit*, obecně **x86**) rozšířil univerzální registry, ALU i datovou a adresovou sběrnici na **32 bitů**, odstranil nutnost 16bitové segmentace a zpřístupnil lineární adresní prostor až **$4\text{ GiB}$**.

### Klíčové generace procesorů (8086 až Pentium 4 a konkurence AMD)

- **Intel 80286 (1982 – 16bitový přechodový stupeň):** Přinesl **chráněný režim (*Protected Mode*)**, 24bitovou adresovou sběrnici ($16\text{ MiB}$ RAM) a 4 úrovně oprávnění (Ring 0–3). Srdce počítačů **IBM PC/AT**.
- **Intel 80386 (1985):** První **32bitový** procesor x86 (verze DX s 32b externí datovou sběrnicí a levnější SX s 16b externí sběrnicí). Přinesl 32bitové registry (`EAX`–`EIP`), plochý paměťový model ($4\text{ GiB}$), hardwarovou podporu **stránkování** (virtuální paměti) a režim **Virtual 8086**.
- **Intel 80486 (1989):** Zavedl 5stupňové zřetězené zpracování instrukcí (**pipeline**), integroval vyrovnávací paměť **L1 cache** ($8\text{ KiB}$) přímo na čip a u verze **DX** integroval matematický koprocesor **FPU** (verze SX měla FPU vypnutý). Modely DX2/DX4 zavedly vnitřní násobení taktu sběrnice.
- **Intel Pentium (1993):** První **superskalární** procesor x86 (dvě paralelní celočíselné pipeline U a V – až 2 instrukce za takt), 64bitová vnější datová sběrnice, oddělená L1 cache pro instrukce a data (vnitřní Harvardská architektura) a **predikce skoků**. Verze **Pentium MMX** přidala multimediální vektorové instrukce SIMD.
- **Intel Pentium Pro (1995), Pentium II (1997) a Pentium III (1999):** Architektura **P6** zavedla přelomovou koncepci: složité vnější CISC instrukce x86 se uvnitř čipu dekódují na jednoduché RISC mikrooperace ($\mu\text{ops}$), které se vykonávají mimo pořadí (**Out-of-Order Execution**). Pentium II zavedlo pouzdro Slot 1 a L2 cache na modulu procesoru; Pentium III přidalo instrukční sadu **SSE** a plnorychlostní L2 cache přímo na křemíkovém jádru (Coppermine).
- **Intel Pentium 4 (2000–2006):** Architektura **NetBurst** zaměřená na extrémní taktovací frekvence (od $1{,}3\text{ GHz}$ až k $3{,}8\text{ GHz}$) pomocí velmi dlouhé pipeline (20, u jádra Prescott až 31 stupňů). Přinesla sběrnici **QPB** (Quad-Pumped Bus), instrukce **SSE2/SSE3**, paměť pro dekódované mikrooperace (*Trace Cache*) a technologii **Hyper-Threading** (SMT). Nevýhodou byl vysoký tepelný výkon (TDP) a nižší efektivita na takt (IPC).
- **AMD K6, Athlon (K7) a Athlon XP (1997–2004):** Plně x86 kompatibilní konkurence. **Athlon (K7)** jako první pokořil hranici $1\text{ GHz}$, nabídl silnou superskalární a FPU jednotku, instrukce **3DNow!** a rychlou sběrnici EV6.

---

## 4. Rozšíření na 64bitovou architekturu a vícejádrové procesory

Když 32bitový limit $4\text{ GiB}$ RAM přestal stačit serverům, databázím i moderním PC, vznikly dvě rozdílné cesty k 64bitovému zpracování:

1. **IA-64 (Intel Itanium, 2001):** Zcela nová, čistě 64bitová architektura **EPIC** (příbuzná VLIW) vyvinutá Intelem a HP. Nebyla nativně zpětně kompatibilní s x86 (běh 32b kódu vyžadoval pomalou emulaci), proto se neprosadila v běžných PC a zůstala jen v drahých serverech.
2. **x86-64 (AMD64 / Intel 64 / EM64T, od 2003):** Společnost **AMD** představila u procesorů **Opteron** a **Athlon 64** zpětně kompatibilní 64bitové rozšíření instrukční sady x86 (**AMD64**). Intel tuto architekturu přejal (Pentium 4 Prescott, Core 2, Core i3/i5/i7) pod názvem **EM64T / Intel 64**:
   - Rozšíření všech 8 univerzálních registrů na 64 bitů (`RAX`–`RSP`) + **8 nových 64b registrů** (`R8`–`R15`) a zdvojnásobení registrů XMM pro SSE (z 8 na 16).
   - Plná hardwarová kompatibilita s 32bitovými aplikacemi bez ztráty výkonu.
   - Hardwarová ochrana proti spuštění škodlivého kódu z datové paměti (**NX bit** u AMD / **XD bit** u Intelu).

### Přechod k vícejádrovým procesorům (od 2005)
Kolem frekvence $3{,}8$–$4\text{ GHz}$ narazil vývoj na fyzikální limity spotřeby a chlazení (*Power Wall*). Výrobci proto místo dalšího zvyšování frekvence přešli na zvyšování efektivity (IPC) a umisťování **více samostatných jader na jeden čip (*Multi-core*)**:
- **Intel Core 2 Duo / Core 2 Quad** (2 a 4 jádra, vysoké IPC, nízký příkon),
- **Intel Core i3 / i5 / i7** (architektura Nehalem – integrovaný paměťový řadič DDR3 v CPU, sdílená L3 cache, Turbo Boost, Hyper-Threading),
- **AMD Athlon 64 X2, Phenom a Phenom II X4 / X6** (integrovaný paměťový řadič již od generace K8, sběrnice HyperTransport, 2 až 6 fyzických jader).

---

## 5. Pracovní režimy a správa paměti (stránkování)

Aby procesory x86 / x86-64 zachovaly zpětnou kompatibilitu od původního IBM PC až po 64bitové systémy, podporují čtyři pracovní režimy:

| Režim | Zaveden u | Adresovatelná paměť | Charakteristika |
| :--- | :---: | :---: | :--- |
| **Reálný režim (*Real Mode*)** | 8086 | $1\text{ MiB}$ (20 bitů) | Výchozí režim po zapnutí/resetu (BIOS); chová se jako rychlý 8086 se segmentací bez ochrany paměti |
| **Chráněný režim (*Protected Mode*)** | 80286 / 80386 | $16\text{ MiB}$ (286), **$4\text{ GiB}$** (386+) | Standard 32b OS (Windows XP/7 32b, Linux); segmentové registry jsou selektory do tabulek deskriptorů (`GDT`/`LDT`), 4 prstence oprávnění (**Ring 0** jádro až **Ring 3** aplikace), preemptivní multitasking a stránkování |
| **Virtuální 8086 (*V86 Mode*)** | 80386 | $1\text{ MiB}$ / úloha | Podrežim chráněného režimu pro bezpečný běh starých 16b DOS programů v izolovaném okně pod 32b OS |
| **Dlouhý režim (*Long Mode*)** | x86-64 | $2^{64}\text{ B}$ (48b virt. = $256\text{ TiB}$) | 64bitový režim s podrežimy: *64-bit Mode* (nativní 64b aplikace) a *Compatibility Mode* (běh 32b aplikací pod 64b OS, např. WOW64) |

### Stránkování a virtuální paměť
- Jednotka **MMU** rozděluje paměť na pevné bloky zvané **stránky** (standardně **$4\text{ KiB}$**, případně velké stránky $2\text{ MiB}$ / $4\text{ MiB}$).
- Každý proces má vlastní souvislý **virtuální adresní prostor**, který je přes **stránkovací tabulky** mapován na nesouvislé fyzické rámce v RAM (překlad urychluje cache adres **TLB – *Translation Lookaside Buffer***).
- Při nedostatku fyzické RAM odkládá OS nepoužívané stránky na disk do **odkládacího souboru** (*swap / pagefile*). Při přístupu k odložené stránce vyvolá procesor výjimku (*page fault*) a OS stránku vrátí do RAM.
- *(Pozn.: U 32bitových systémů s rozšířením **PAE** lze 36bitovou fyzickou adresou u serverů obsloužit až $64\text{ GiB}$ RAM; běžné 32bitové Windows využijí cca $3{,}2$–$3{,}5\text{ GiB}$, protože zbytek $4\text{ GiB}$ prostoru zabírá mapování I/O a VRAM.)*

---

## 6. Techniky zvyšování výkonu moderních procesorů

Celkový výkon procesoru závisí jak na taktovací frekvenci $f$, tak na počtu vykonaných instrukcí za jeden hodinový takt (**IPC – *Instructions Per Clock***):

1. **Zřetězené zpracování instrukcí (*Pipelining*):** Instrukční cyklus (Fetch $\to$ Decode $\to$ Execute $\to$ Memory $\to$ Write-back) pracuje jako výrobní linka – v každém taktu se v různých fázích zpracovává několik instrukcí současně. Delší pipeline umožňuje vyšší takt, ale chybný skok ji musí celou vyprázdnit (*pipeline flush*).
2. **Superskalární architektura:** Procesor má více paralelních výkonných jednotek (několik ALU, FPU, SIMD) a dokáže v jednom taktu provést více nezávislých instrukcí najednou.
3. **Predikce skoků (*Branch Prediction*) a spekulativní vykonávání:** Prediktor na základě historie odhadne směr podmíněného skoku (úspěšnost $> 95\,\%$) a procesor větve provede dopředu; při chybném odhadu výsledky zahodí.
4. **Vykonávání mimo pořadí (*Out-of-Order Execution*, OoO):** Čeká-li instrukce na pomalá data z RAM, procesor mezitím provede následující nezávislé instrukce a výsledky nakonec zapíše v přesném programovém pořadí (*In-Order Retirement*).
5. **Hierarchie vyrovnávacích pamětí (Cache L1, L2, L3):**
   - **L1 cache:** nejrychlejší (latence $3$–$4$ takty), nejmenší (typicky $32\text{ KiB}$ instrukční + $32\text{ KiB}$ datová na jádro).
   - **L2 cache:** větší ($256\text{ KiB}$ až několik MiB), latence ~10–15 taktů.
   - **L3 cache:** největší ($4$–$12\text{ MiB}$ u procesorů kolem r. 2010), sdílená všemi jádry na čipu.
6. **Vektorové instrukce SIMD (*Single Instruction, Multiple Data*):** Jediná instrukce provede stejnou operaci nad více daty současně (video, zvuk, 3D grafika): **MMX** (64b) $\to$ **3DNow!** $\to$ **SSE** (128b float) $\to$ **SSE2 / SSE3 / SSSE3 / SSE4**.
7. **Hyper-Threading (SMT – *Simultaneous Multithreading*):** Jedno fyzické jádro má zdvojené sady registrů a stavových obvodů, takže se operačnímu systému jeví jako **dvě logická jádra** a lépe vytěžuje výpočetní jednotky (nárůst výkonu v paralelních úlohách cca $15$–$30\,\%$).

---

## 7. Srovnání architektur CISC a RISC

| Vlastnost | CISC (*Complex Instruction Set Computer*) | RISC (*Reduced Instruction Set Computer*) |
| :--- | :--- | :--- |
| **Instrukční sada** | Rozsáhlá, složité vícefázové instrukce | Malá, jednoduchá a pravidelná sada |
| **Délka instrukcí** | Proměnlivá (u x86 od 1 do 15 bajtů) | Pevná (obvykle 32 bitů) – rychlé dekódování |
| **Doba vykonání** | Různý počet taktů | Ideálně 1 instrukce za 1 takt |
| **Přístup do paměti** | ALU může pracovat přímo s operandy v paměti | **Load/Store** – ALU pracuje výhradně s registry |
| **Počet registrů** | Historicky menší (IA-32 jen 8 univerzálních) | Velký počet registrů (typicky 32 a více) |
| **Typičtí zástupci** | Intel x86 / IA-32, x86-64 (Intel, AMD), Motorola 68000 | ARM, MIPS, PowerPC, SPARC, AVR |

> [!TIP]
> **Konvergence CISC a RISC:** Moderní procesory x86-64 (Pentium Pro/II/III/4, Core, Athlon/Phenom) jsou navenek **CISC** (kvůli zpětné kompatibilitě se softwarem), ale vnitřní dekodér rozkládá instrukce na jednoduché vnitřní mikrooperace ($\mu\text{ops}$) zpracovávané jádrem typu **RISC**.

---

## 8. Shrnutí: výhody, nevýhody, využití a historie

### ![Výhody](obrazky/12-obr-01.gif) Výhody 16bitových a vícebitových procesorů oproti 8bitovým
- **Násobně vyšší výpočetní výkon** – širší ALU, hardwarové násobení/dělení, integrované FPU, SIMD, pipelining, superskalární a vícejádrové zpracování.
- **Řádově větší adresovatelná paměť** ($1\text{ MiB} \to 16\text{ MiB} \to 4\text{ GiB} \to 256\text{ TiB}$ oproti $64\text{ KiB}$ u 8bitových CPU).
- **Hardwarová podpora moderních operačních systémů** – chráněný režim, ochrana paměti, stránkování, preemptivní multitasking a virtualizace.

### ![Nevýhody](obrazky/12-obr-02.png) Nevýhody
- **Vysoká složitost, cena a spotřeba elektrické energie** (TDP výkonných PC procesorů dosahuje $65$–$130\text{ W}$ a vyžaduje aktivní chlazení, zatímco 8bitový mikrokontrolér spotřebuje miliwatty).
- **Složitost zpětné kompatibility a historického dědictví** architektury x86 (segmentace v 16b režimu, proměnlivá délka instrukcí vyžadující složitý dekodér).

### ![Využití](obrazky/12-obr-03.gif) Využití
- **32bitové a 64bitové procesory:** osobní počítače, notebooky, pracovní stanice, servery, superpočítače, herní konzole a chytré telefony (ARM).
- **16bitové mikrokontroléry a signálové řadiče** (např. **TI MSP430**, **Microchip PIC24 / dsPIC**, **Infineon C166**): dodnes široce využívány v průmyslové automatizaci, automobilové elektronice, měřicí technice a ultra-nízkopříkonových bateriových zařízeních.

### ![Zajímavosti](obrazky/12-obr-04.gif) Zajímavosti
- Každý moderní 64bitový procesor PC (Intel Core / AMD Ryzen) **dodnes po zapnutí startuje v 16bitovém reálném režimu** kompatibilním s Intel 8086 z roku 1978, než jej zavaděč (BIOS/UEFI) přepne do chráněného a dlouhého (64bitového) režimu!
- Procesor **Intel 80286** neměl oficiální instrukci pro návrat z chráněného režimu zpět do reálného režimu – systémy musely vyvolat hardwarový reset CPU přes řadič klávesnice `8042` nebo trojitou výjimku (*triple fault*).

### ![Historie](obrazky/12-obr-05.gif) Historie
- **1978–1979:** **Intel 8086** (zrod architektury x86, $29\,000$ tranzistorů, $1\text{ MiB}$ RAM) a **Intel 8088** (použit v prvním **IBM PC 5150** v roce 1981).
- **1982:** **Intel 80286** ($134\,000$ tranzistorů, chráněný režim, $16\text{ MiB}$ RAM, IBM PC/AT).
- **1985–1989:** **Intel 80386** (první 32b x86, $4\text{ GiB}$ RAM, stránkování) a **80486** (pipeline, integrovaná L1 cache a FPU).
- **1993–2000:** **Pentium** (superskalární) $\to$ **Pentium Pro / II / III** (jádro P6, OoO, SSE) $\to$ **Pentium 4** (NetBurst, Hyper-Threading) a **AMD Athlon (K7)**.
- **2003–2010:** **AMD Athlon 64 / Opteron** (64bitová architektura **x86-64**), nástup vícejádrových procesorů (**Intel Core 2 / Core i3–i7**, **AMD Athlon 64 X2 / Phenom II**).
