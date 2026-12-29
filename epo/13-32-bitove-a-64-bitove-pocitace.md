# 13. 32-bitové a 64-bitové počítače (procesory)

> [!NOTE]
> Otázka č. 13 v původním archivu maturitních otázek z roku 2010 chyběla. Téma **32-bitové a 64-bitové počítače (procesory)** bylo odvozeno z návaznosti osnov předmětu EPO (bezprostředně navazuje na otázku *12. 16-bitové počítače*) a bylo nově kompletně zpracováno v rozsahu odpovídajícím středoškolské maturitě z oboru Elektronické počítačové systémy (stav kolem roku 2010).

---

## 1. Vývoj 32bitové architektury (IA-32 / x86)

Přechod z 16bitových procesorů (8086, 80286) na 32bitovou architekturu **IA-32** (Intel Architecture 32-bit, obecně označovanou **x86**) představoval zásadní zlom v historii osobních počítačů. Šířka univerzálních registrů, aritmeticko-logické jednotky (ALU) a datové i adresové sběrnice se rozšířila na **32 bitů**, čímž bylo odstraněno omezení 16bitové segmentace paměti a zpřístupněn lineární adresní prostor až **4 GB**.

### Přehled klíčových generací 32bitových procesorů

- **Intel 80386 (1985)** – první 32bitový procesor architektury x86 (verze DX s plnou 32bitovou datovou sběrnicí a levnější SX s 16bitovou externí sběrnicí). Přinesl 32bitové registry (`EAX`, `EBX`, `ECX`, `EDX`, `ESI`, `EDI`, `EBP`, `ESP`, `EIP`), plochý paměťový model, hardwarovou podporu **stránkování** (virtuální paměti) a režim **Virtual 8086**.
- **Intel 80486 (1989)** – zavedl zřetězené zpracování instrukcí (**pipeline**, 5 stupňů), integroval vyrovnávací paměť **L1 cache** (8 kB) přímo na čip a u verze DX obsahoval integrovaný matematický koprocesor **FPU** (dříve samostatný čip 80387). Verze DX2/DX4 využívaly vnitřní násobení frekvence sběrnice.
- **Intel Pentium (1993)** – první **superskalární** procesor x86 (dvě paralelní celočíselné pipeline U a V umožňující vykonat až 2 instrukce za takt), 64bitová externí datová sběrnice, oddělená L1 cache pro instrukce a data (Harvardská architektura uvnitř čipu) a predikce skoků. Pozdější verze **Pentium MMX** přidala multimediální instrukce SIMD.
- **Intel Pentium Pro (1995) a Pentium II / III (1997–1999)** – architektura **P6** přinesla zásadní koncepci: složité instrukce CISC (x86) jsou dekodérem rozkládány na jednoduché vnitřní mikrooperace ($\mu\text{ops}$) podobné RISC, které se vykonávají mimo původní pořadí (**Out-of-Order Execution**). Pentium II zavedlo pouzdro Slot 1 a L2 cache na destičce procesoru; Pentium III přidalo instrukční sadu **SSE** a integrovalo plnorychlostní L2 cache přímo na jádro (Coppermine).
- **Intel Pentium 4 (2000–2006)** – architektura **NetBurst** zaměřená na extrémně vysoké taktovací frekvence (až 3,8 GHz) díky velmi dlouhé pipeline (20, u jádra Prescott až 31 stupňů). Přinesla instrukce **SSE2/SSE3** a technologii **Hyper-Threading** (jedno fyzické jádro se tváří jako dvě logická). Nevýhodou byl vysoký příkon a ztrátové teplo (TDP).
- **AMD K6, Athlon (K7) a Athlon XP (1997–2004)** – konkurence Intelu plně kompatibilní s x86. Architektura **Athlon (K7)** nabídla velmi výkonnou superskalární a FPU jednotku, vlastní instrukce **3DNow!** a rychlou sběrnici EV6. Pozdější modely používaly výkonnostní značení (PR rating, např. Athlon XP 2500+) místo samotné frekvence.

---

## 2. Rozšíření na 64bitovou architekturu

Se vzrůstajícími nároky operačních systémů, databází, vědeckých výpočtů a grafiky přestal stačit 32bitový adresní prostor 4 GB. Vznikly dvě odlišné cesty k 64bitovým procesorům:

### Architektura IA-64 (Intel Itanium)
- Zcela nová, čistě 64bitová architektura vyvinutá firmami Intel a HP (první Itanium v roce 2001).
- Založena na principu **EPIC** (*Explicitly Parallel Instruction Computing*, příbuzná VLIW), kde paralelizaci instrukcí řeší již překladač.
- **Nevýhoda:** nebyla nativně kompatibilní se stávajícím 32bitovým softwarem x86 (běh 32bitových programů byl velmi pomalý přes emulaci). Uplatnila se pouze v drahých podnikových serverech a superpočítačích, nikoli v běžných PC.

### Architektura x86-64 (AMD64 / Intel 64 / EM64T)
- V roce **2003** představila firma AMD architekturu **AMD64** (procesory **Opteron** a **Athlon 64**), která zpětně kompatibilně rozšířila stávající instrukční sadu IA-32 na 64 bitů.
- Intel tuto architekturu přejal pod označením **EM64T** (později **Intel 64**) a nasadil ji v procesorech Pentium 4 (Prescott), Core 2 a Core i3/i5/i7.
- **Hlavní přínosy x86-64:**
  - Rozšíření všech 8 univerzálních registrů na 64 bitů (`RAX`–`RSP`) a přidání **8 nových 64bitových registrů** (`R8`–`R15`), celkem 16 univerzálních registrů.
  - Zdvojnásobení počtu registrů **XMM** pro instrukce SSE (z 8 na 16).
  - Plná hardwarová zpětná kompatibilita s 32bitovými aplikacemi bez ztráty výkonu.
  - Hardwarová podpora ochrany proti spuštění kódu z datových stránek paměti (**NX bit** u AMD / **XD bit** u Intelu).

---

## 3. Pracovní režimy procesorů x86 / x86-64

Aby zůstala zachována kompatibilita od původního IBM PC až po moderní 64bitové operační systémy, umí procesory přepínat mezi několika pracovními režimy:

1. **Reálný režim (*Real Mode*)**
   - Výchozí režim po zapnutí nebo resetu počítače (využívá jej BIOS při startu systému).
   - Procesor se chová jako rychlý 16bitový Intel 8086.
   - Adresuje pouze **1 MB** paměti ($2^{20}\text{ B}$) pomocí segmentové adresace ($\text{fyzická adresa} = \text{segment} \times 16 + \text{offset}$).
   - Neexistuje žádná ochrana paměti – každý program má plný přístup ke všemu hardwaru.

2. **Chráněný režim (*Protected Mode*)**
   - Standardní režim 32bitových operačních systémů (Windows NT/XP/Vista/7 32-bit, Linux).
   - Plný 32bitový adresní prostor (**4 GB**), hardwarová **ochrana paměti** a oddělení oprávnění do 4 prstenců (**Ring 0** – jádro OS s plnými právy, až **Ring 3** – uživatelské aplikace).
   - Podporuje **preemptivní multitasking** (operační systém přiděluje procesorový čas jednotlivým procesům a může proces násilně přerušit) a **stránkování** (virtuální paměť).

3. **Virtuální režim 8086 (*Virtual 8086 / V86 Mode*)**
   - Podrežim chráněného režimu zavedený u 80386.
   - Umožňuje spouštět staré 16bitové programy pro MS-DOS v izolovaném okně pod 32bitovým operačním systémem pod plnou kontrolou ochrany paměti.

4. **Dlouhý režim (*Long Mode* – 64bitový režim)**
   - Dostupné u procesorů x86-64 pro 64bitové operační systémy. Má dva podrežimy:
     - **64bitový podrežim (*64-bit Mode*)** – běh nativních 64bitových aplikací s přístupem k 64bitovým registrům a adresnímu prostoru.
     - **Kompatibilní podrežim (*Compatibility Mode*)** – umožňuje 64bitovému OS spouštět běžné 32bitové (a 16bitové chráněné) aplikace bez nutnosti překompilace (ve Windows realizováno vrstvou WOW64).

---

## 4. Adresní prostor, stránkování a virtuální paměť

### Porovnání adresního prostoru

$$N_{\text{adres}} = 2^{k}$$

kde $k$ je šířka adresy v bitech:

| Architektura | Šířka adresy | Teoretický adresní prostor | Praktické limity (kolem r. 2010) |
| :--- | :---: | :---: | :--- |
| **16bitová (8086)** | 20 bitů | $2^{20}\text{ B} = 1\text{ MB}$ | 640 kB konvenční paměti |
| **32bitová (IA-32)** | 32 bitů | $2^{32}\text{ B} = 4\text{ GB}$ | Běžné 32b Windows využijí ~3,2–3,5 GB (zbytek zabírá mapování I/O a VRAM); s **PAE** (36 bitů) až 64 GB u serverů |
| **64bitová (x86-64)** | 64 bitů | $2^{64}\text{ B} = 16\text{ EB}$ (exabajtů) | Fyzicky realizováno typicky 48 bitů virtuální adresy (256 TB) a 36–48 bitů fyzické adresy (64 GB – 256 TB) |

### Stránkování a virtuální paměť
- Jednotka správy paměti (**MMU – Memory Management Unit**) uvnitř procesoru rozděluje paměť na pevné bloky zvané **stránky** (standardně o velikosti **4 kB**, případně velké stránky 2 MB / 4 MB).
- Každý proces „vidí“ svůj vlastní souvislý **virtuální adresní prostor**, který je pomocí **stránkovacích tabulek** překládán na nesouvislé fyzické rámce v paměti RAM (překlad urychluje speciální cache adres **TLB – Translation Lookaside Buffer**).
- Pokud fyzická RAM nestačí, operační systém odkládá málo používané stránky na pevný disk do **odkládacího souboru** (*swap / pagefile*). Při pokusu o přístup k odložené stránce vyvolá procesor výjimku (*page fault*) a OS stránku načte zpět do RAM.
- Stránkování zároveň zajišťuje **ochranu paměti** – proces nemůže zapisovat do paměti jiného procesu ani do jádra operačního systému.

---

## 5. Techniky zvyšování výkonu moderních procesorů

Výkon procesoru nezávisí jen na taktovací frekvenci $f$, ale také na počtu instrukcí vykonaných za jeden hodinový takt (**IPC – Instructions Per Clock**). Pro zvýšení IPC a celkového výkonu se využívají následující architektury a techniky:

### Zřetězené zpracování instrukcí (Pipeline)
- Vykonávání instrukce je rozděleno na několik za sebou jdoucích fází (např. načtení instrukce – *Fetch*, dekódování – *Decode*, provedení – *Execute*, přístup do paměti – *Memory*, zápis výsledku – *Write-back*).
- Zatímco se jedna instrukce vykonává, další se již dekóduje a následující se načítá z paměti (princip výrobní linky).
- Delší pipeline umožňuje vyšší taktovací frekvenci, ale při chybně předpovězeném skoku se musí celá vyprázdnit (*pipeline flush*), což snižuje výkon.

### Superskalární architektura
- Procesor obsahuje **více paralelních výkonných jednotek** (několik celočíselných ALU, FPU, jednotek pro načítání/ukládání dat a SIMD).
- Dokáže během jediného hodinového cyklu načíst, dekódovat a provést několik nezávislých instrukcí současně.

### Predikce skoků (*Branch Prediction*) a spekulativní vykonávání
- Podmíněné skoky narušují plynulý chod pipeline, protože procesor dopředu neví, zda skok nastane.
- Prediktor skoků na základě historie předchozích průchodů odhadne směr větvení a procesor instrukce vykoná **spekulativně**. Pokud byl odhad správný (úspěšnost u moderních CPU přesahuje 95 %), ušetří se desítky taktů; při chybném odhadu se spekulativní výsledky zahodí.

### Vykonávání mimo pořadí (*Out-of-Order Execution*, OoO)
- Pokud některá instrukce čeká na pomalá data z operační paměti, procesor nezahálí, ale vykoná následující instrukce v programu, které na jejím výsledku nezávisí.
- Výsledky se nakonec uloží a zpřístupní přesně v původním programovém pořadí (*In-Order Retirement*), aby byla zachována správnost výpočtu.

### Vyrovnávací paměti (Cache L1, L2, L3)
Operační paměť RAM je mnohem pomalejší než jádro procesoru. Tento rozdíl vyrovnává hierarchie velmi rychlých statických pamětí **SRAM (Cache)** integrovaných na čipu procesoru:
- **L1 cache** – nejrychlejší (latence ~3–4 takty), nejmenší (typicky 32 kB instrukční + 32 kB datová pro každé jádro).
- **L2 cache** – větší (256 kB až několik MB), o něco pomalejší (latence ~10–15 taktů), samostatná pro jádro nebo sdílená dvojicí jader.
- **L3 cache** – největší (4–12 MB u procesorů kolem r. 2010), sdílená všemi jádry na čipu, výrazně omezuje přístupy do pomalé hlavní RAM.

### Vektorové (SIMD) instrukce
- **SIMD** (*Single Instruction, Multiple Data*) umožňuje provést jedinou instrukcí stejnou operaci nad více datovými prvky najednou (např. sečtení čtyř 32bitových čísel v 128bitovém registru).
- Zásadně zrychlují práci s multimédii (video, zvuk, 3D grafika) a vědecké výpočty.
- Historický vývoj: **MMX** (64bitové celočíselné) $\rightarrow$ **3DNow!** (AMD) $\rightarrow$ **SSE** (128bitové, float) $\rightarrow$ **SSE2, SSE3, SSSE3, SSE4** (postupně přidány celočíselné operace i přesnost double).

### Hyper-Threading (SMT) a vícejádrové procesory
- **Hyper-Threading (Simultaneous Multithreading – SMT):** jedno fyzické jádro má zdvojené sady registrů a řídicích obvodů, takže se operačnímu systému jeví jako **dvě logická jádra**. Lépe využívá nevyužité výpočetní jednotky během čekání prvního vlákna na paměť (nárůst výkonu v paralelních úlohách cca o 15–30 %).
- **Vícejádrové procesory (*Multi-core*):** vzhledem k fyzikálním limitům růstu frekvence (nad ~4 GHz extrémně roste spotřeba a teplo) přešli výrobci od roku 2005 k umisťování více samostatných procesorových jader na jeden křemíkový čip.
- **Typické vícejádrové procesory kolem roku 2010:**
  - **Intel Core 2 Duo / Core 2 Quad** (architektura Core – vysoké IPC, nízká spotřeba, 2 a 4 jádra).
  - **Intel Core i3 / i5 / i7** (architektura **Nehalem**, 2008–2010 – integrovaný paměťový řadič DDR3 přímo v CPU, sběrnice QPI/DMI, sdílená L3 cache, funkce **Turbo Boost** a Hyper-Threading).
  - **AMD Athlon 64 X2, Phenom a Phenom II X4 / X6** (integrovaný paměťový řadič již od generace K8, sběrnice **HyperTransport**, 2, 3, 4 až 6 fyzických jader).

---

## 6. Srovnání architektur CISC a RISC

Návrh instrukční sady procesoru se tradičně dělí na dvě filosofie – **CISC** a **RISC**.

| Vlastnost | CISC (*Complex Instruction Set Computer*) | RISC (*Reduced Instruction Set Computer*) |
| :--- | :--- | :--- |
| **Instrukční sada** | Rozsáhlá, obsahuje složité vícefázové instrukce (např. řetězcové operace, násobení přímo s pamětí) | Malá, jednoduchá a pravidelná sada základních instrukcí |
| **Délka instrukcí** | Proměnlivá (u x86 od 1 do 15 bajtů) – složitější dekódování | Pevná (obvykle 32 bitů) – rychlé a jednoduché dekódování |
| **Doba vykonání instrukce** | Různý počet taktů (často mnoho taktů na instrukci) | Ideálně 1 instrukce za 1 takt (snadná realizace pipeline) |
| **Přístup do paměti** | Aritmetické instrukce mohou pracovat přímo s operandy v paměti | Architektura **Load/Store** – s pamětí pracují pouze instrukce pro čtení/zápis, ALU pracuje jen s registry |
| **Počet registrů** | Historicky menší (u IA-32 jen 8 univerzálních registrů) | Velký počet univerzálních registrů (typicky 32 a více) |
| **Zatížení překladače / HW** | Složitý hardware, jednodušší práce pro programátora v assembleru a překladač | Jednodušší a úspornější hardware, vyšší nároky na optimalizační překladač |
| **Typičtí zástupci** | Intel x86 / IA-32, x86-64 (Intel, AMD), Motorola 68000 | ARM, MIPS, PowerPC, SPARC, AVR |

> [!TIP]
> **Konvergence v moderních procesorech:** Hranice mezi CISC a RISC se u moderních PC procesorů stírá. Procesory x86-64 (Core, Athlon/Phenom) jsou zvenku **CISC** (kvůli zachování kompatibility se softwarem), ale jejich vnitřní jádro rozkládá složité instrukce na jednoduché vnitřní mikrooperace ($\mu\text{ops}$) a zpracovává je na principu **RISC**. Naopak moderní RISC procesory (např. ARM) přebírají některé složitější instrukce (SIMD NEON, proměnlivou délku instrukcí Thumb-2) pro úsporu velikosti kódu.
