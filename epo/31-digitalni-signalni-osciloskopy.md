# 31. Digitální signální osciloskopy

> **Téma:** Princip a blokové schéma digitálního paměťového osciloskopu (DSO), klíčové parametry (šířka pásma, vzorkovací frekvence, hloubka paměti), režimy spouštění a vzorkování a srovnání s analogovým osciloskopem.

## 1. Princip digitálního osciloskopu (DSO)

**Digitální osciloskop** – v odborné praxi nejčastěji označovaný zkratkou **DSO** (*Digital Storage Oscilloscope*, digitální paměťový osciloskop; též digitální signální osciloskop) – slouží ke sledování, měření a záznamu časových průběhů **analogových i digitálních elektrických signálů**. Běžné přístroje mají **1 až 4 vstupní kanály**.

Na rozdíl od klasického analogového osciloskopu, který přímo vychyluje elektronový paprsek na stínítku CRT obrazovky, digitální osciloskop vstupní signál **vzorkuje**, převádí **A/D převodníkem** na posloupnost číselných hodnot a ukládá je do **akviziční paměti**. Zobrazený průběh je tedy **digitální rekonstrukcí** z navzorkovaných bodů. Po naplnění paměti (nebo souběžně u moderních přístrojů) může být měřený signál dále matematicky zpracováván procesorem a odesílán do počítače (přes USB, LAN, GPIB nebo RS-232).

Protože se obraz skládá z diskrétních vzorků, může při nedostatečné vzorkovací frekvenci vzniknout zkreslený či neexistující nízkofrekvenční obraz zvaný **aliasing**. Velmi důležitá je také kvalita vstupní analogové části (dělič, zesilovač), protože jakákoli chyba na analogovém vstupu se přenese do digitálních dat.

---

## 2. Blokové schéma DSO

```text
Vstupní signál
      |
      v
+----------------+    +----------------+    +--------------+    +---------------+
| Vstupní dělič  |--->|    Vstupní     |--->|  Vzorkovač   |--->| A/D převodník |
| (kompenzovaný  |    |   zesilovač    |    |    (S&H)     |    | (Flash / SAR) |
| RC, AC/DC/GND) |    | (až 1000x)     |    +--------------+    +-------+-------+
+----------------+    +-------+--------+           ^                    |
                              |                    |                    v
                              v                    |            +---------------+
                      +----------------+    +------+-------+    |  Akviziční    |
                      |   Spouštěcí    |--->|   Časová     |--->|    paměť      |
                      |    obvody      |    |  základna    |    | (FIFO / SRAM) |
                      |   (Trigger)    |    |  (krystal)   |    +-------+-------+
                      +----------------+    +--------------+            |
                                                                        v
                                                                +---------------+
                                                                |    Řídicí     |
                                                                | procesor / DSP|
                                                                +---+---+-------+
                                                                    |   |
                                    +-------------------------------+   +------------------+
                                    v                                                      v
                            +---------------+                                      +---------------+
                            |    Displej    |                                      |  Rozhraní PC  |
                            | (LCD / rastr) |                                      | (USB,LAN,GPIB)|
                            +---------------+                                      +---------------+
```

### Popis hlavních bloků
1. **Vstupní vazba a dělič:** Přepínač vazby (AC/DC/GND) a kmitočtově kompenzovaný odporově-kapacitní (RC) dělič upravuje amplitudu signálu na rozsah vhodný pro zesilovač.
2. **Vstupní zesilovač:** Širokopásmový nízkošumový zesilovač (zesílení až $1000\times$) přizpůsobuje slabé signály na plný rozsah A/D převodníku.
3. **Vzorkovač S&H (*Sample and Hold*):** V přesném okamžiku hodinového impulzu „zmrazí“ hodnotu napětí na dobu nezbytnou pro převod v ADC.
4. **A/D převodník (ADC):** Převádí analogové vzorky na binární čísla.
   - **Paralelní převodník (*Flash ADC*)** – extrémně rychlý (vzorkování až desítky GSa/s), ale má menší rozlišení (obvykle 6–8 bitů; používají se i prokládané a zřetězené *pipelined* varianty).
   - **Aproximační převodník (SAR)** – vyšší rozlišení (12–16 bitů), ale nižší rychlost; vhodný pro nízkofrekvenční a vysoce přesná měření.
   - Mezi chyby převodníku patří kvantizační chyba, posunutí nuly (**offset**) a integrální/diferenciální **nelinearita**.
5. **Akviziční paměť:** Rychlá paměť typu **FIFO** nebo statická **SRAM** (CMOS; dříve u extrémně rychlých přístrojů drahá a energeticky náročná logika ECL s velkým zahříváním).
6. **Časová základna a spouštění (Trigger):** Řídí okamžik vzorkování pomocí přesného krystalového oscilátoru (relativní přesnost až $10^{-5}$).
7. **Řídicí procesor / DSP a displej:** Provádí interpolaci, měření parametrů, FFT, ukládání dat a vykreslení na obrazovku.

---

## 3. Klíčové parametry DSO

### 3.1 Šířka pásma ($B$)
Udává nejvyšší kmitočet harmonického signálu, při kterém klesne zobrazená amplituda v důsledku vlastností vstupních analogových obvodů o **$3\text{ dB}$** (tj. na $70{,}7\,\%$ skutečné hodnoty). Pro věrné zobrazení obdélníkových signálů (které obsahují vyšší harmonické složky) by šířka pásma měla být alespoň **3× až 5× větší** než základní kmitočet měřeného signálu.

### 3.2 Vzorkovací kmitočet ($f_s$) a aliasing
Udává počet odebraných vzorků za sekundu – v jednotkách **MSa/s** (*megasamples per second*) až **GSa/s** (*gigasamples per second*).

Podle **Shannon–Kotělnikova (Nyquistova) vzorkovacího teorému** musí být vzorkovací kmitočet ostře větší než dvojnásobek nejvyšší frekvenční složky $f_{\max}$ obsažené v signálu:

$$f_s > 2 \cdot f_{\max}$$

Není-li podmínka splněna, dochází k **aliasingu** – vysokofrekvenční signál se falešně zobrazí jako neexistující nízkofrekvenční průběh. V praxi (bez ideálního rekonstrukčního filtru) se pro věrné zobrazení tvaru vlny doporučuje alespoň $k = 5\text{ až }10$ vzorků na jednu periodu, tedy:

$$f_{\text{měřená}} \le \frac{f_s}{k}$$

### 3.3 Vertikální rozlišení (počet bitů ADC)
Běžné rychlé DSO používají **8bitový ADC**, který rozlišuje $H = 2^8 = 256$ kvantizačních úrovní ($0\text{ až }255$). Minimální rozlišitelná změna (kvantizační chyba) je $CH = 1$ úroveň (LSB). Při plném vybuzení rozsahu je relativní chyba rozlišení:

$$P = \frac{CH}{H} \cdot 100\,\% = \frac{1}{256} \cdot 100\,\% \approx 0{,}39\,\%$$

> **Praktický důsledek:** Pokud signál zabírá jen malou část výšky obrazovky (např. jen 25 úrovní místo 256), relativní chyba kvantování vzroste desetkrát ($\approx 4\,\%$). Proto je vždy nutné nastavit vertikální citlivost (V/dílek) tak, aby signál využíval co největší část rozsahu obrazovky. Moderní přesné osciloskopy nabízejí i 10–12bitové ADC.

### 3.4 Hloubka paměti ($N$)
Udává počet vzorků uložitelných do paměti na jeden kanál (od **4 kSa** u starších modelů po **1 MSa až stovky MSa** u moderních přístrojů). Čím větší hloubka paměti, tím delší časový úsek $T = \frac{N}{f_s}$ lze zachytit bez nutnosti snižovat vzorkovací kmitočet (čímž se předchází aliasingu i zkreslení hran při „zoomování“).

### 3.5 Vícekanálové DSO
Starší či levnější vícekanálové DSO sdílejí jeden A/D převodník (buď zpracovávají kanály střídavě obdobně jako režim ALT, nebo při zapnutí více kanálů rozdělují maximální vzorkovací rychlost mezi kanály). Kvalitní moderní DSO mívají nezávislý ADC pro každý kanál, což umožňuje simultánní vzorkování.

---

## 4. Režimy spouštění a vzorkování

### Časová základna a spouštění (Triggering)
- **Režimy chodu:**
  - **Auto / RUN (volnoběžné):** Kreslí stopu i bez splnění spouštěcí podmínky; při nalezení triggeru se synchronizuje.
  - **Normal (synchronizované):** Aktualizuje záznam pouze při splnění spouštěcí podmínky.
  - **Single / ONCE (jednorázové):** Zachytí pouze jediný průchod signálu po spuštění a zastaví se (klíčové pro neperiodické děje).
- **Poloha spouštěcího bodu:** Stejně jako u logického analyzátoru umožňuje DSO **pre-trigger** (záznam děje *před* spouštěcí událostí), **post-trigger** a **delay trigger** (zpožděný záznam).
- **Podněty pro spouštění:** Náběžná/sestupná hrana, nastavená napěťová úroveň, vazba AC/DC, šířka impulzu, video signál nebo digitální sběrnice.

### Režimy vzorkování

1. **RTS (*Real-Time Sampling* – vzorkování v reálném čase):**
   - Vzorky jsou odebírány v jednom průchodu ve stejných časových intervalech $T_s = 1/f_s$.
   - Nezbytné pro **jednorázové a neperiodické signály**. Maximální měřitelná frekvence je omezena fyzickou rychlostí ADC (při překročení vzniká aliasing).
2. **ETS (*Equivalent-Time Sampling* – sekvenční ekvivalentní vzorkování):**
   - Použitelné **pouze pro opakující se (periodické) signály**.
   - Z každé periody se odebere jeden nebo několik vzorků s postupně zvětšovaným přesným časovým posuvem $\Delta t$ za spouštěcím okamžikem. Z mnoha period se poté složí jediný výsledný průběh s velmi vysokým *efektivním* vzorkovacím kmitočtem (mnohonásobně převyšujícím fyzickou rychlost ADC).
3. **RS / RIS (*Random Interleaved Sampling* – náhodné ekvivalentní vzorkování):**
   - Převodník vzorkuje periodický signál průběžně maximální rychlostí nezávisle na triggeru a přesně měří časový odstup mezi spouštěcím bodem a každým vzorkem.
   - Umožňuje poskládat vysokofrekvenční průběh rychleji a zachovat i funkci **pre-trigger**.

---

## 5. Zobrazení a pokročilé funkce DSO

### Způsoby zobrazení a zpracování vzorků
- **Rastrové zobrazení (LCD/TFT):** Standardní způsob (rozlišení např. $800\times 480$, $1024\times 768$ bodů); umožňuje barevně odlišit kanály, mřížku, kurzory i číselné hodnoty.
- **Režim X–Y:** Jeden kanál řídí osu X a druhý osu Y (Lissajousovy obrazce, měření fázového posunu, VA charakteristiky součástek; u starších DSO řešeno D/A převodníky na CRT).
- **Úpravy při vykreslování:**
  - **Decimování:** Redukce nadbytečného počtu vzorků v paměti na počet zobrazitelných sloupců obrazovky.
  - **Binning / Peak Detect:** Uchování minimální a maximální hodnoty v každém intervalu (zabraňuje zmizení úzkých rušivých špiček při dlouhé časové základně).
  - **Interpolace:** Propojení diskrétních vzorků spojitou křivkou – **lineární** (úsečkami, vhodné pro obdélníky) nebo **$\frac{\sin x}{x}$ interpolace** (ideální pro hladké harmonické a pásmově omezené signály).
  - **Průměrování (*Averaging*):** Zprůměrování několika po sobě jdoucích period účinně potlačuje náhodný šum.

### Pokročilé měřicí a analytické funkce
- **Automatická měření:** Přímý číselný výpočet efektivní hodnoty ($U_{\text{ef}} / U_{\text{RMS}}$), střední hodnoty, amplitudy ($U_{pp}$), periody ($T$), kmitočtu ($f$), šířky impulzů ($t_i$), doby náběhu a fázového posuvu.
- **Matematické operace a FFT:** Sčítání/odčítání/násobení kanálů (výpočet okamžitého výkonu $p(t) = u(t)\cdot i(t)$) a **FFT** (*Fast Fourier Transform*) – rychlá Fourierova transformace pro zobrazení frekvenčního spektra signálu (harmonická analýza).
- **Ukládání a export dat:** Uložení snímků obrazovky a naměřených dat (CSV) na USB flash disk nebo dálkové řízení a sběr dat přes **USB, Ethernet (LAN), GPIB či RS-232**.

---

## 6. Srovnání analogového a digitálního osciloskopu

| Kritérium | Analogový osciloskop (CRT) | Digitální osciloskop (DSO) |
| :--- | :--- | :--- |
| **Princip zobrazení** | Přímé vychylování elektronového paprsku v reálném čase. | Vzorkování, A/D převod, uložení do paměti a digitální rekonstrukce. |
| **Jednorázové a velmi pomalé děje** | Velmi obtížné až nemožné (stopa ihned pohasne). | Vynikající – trvalé uložení v paměti, režim Single a Roll. |
| **Pre-trigger (děj před spuštěním)** | Nemožný (jen velmi krátká zpožďovací linka řádu desítek ns). | Standardní funkce díky kruhové paměti. |
| **Riziko aliasingu** | Nevzniká (spojitý analogový signál). | Hrozí při nedostatečné vzorkovací rychlosti $f_s$. |
| **Automatická měření a FFT** | Ne (nutné odečítat z dílků rastru). | Ano (automatické výpočty, kurzory, FFT, ukládání, tisk, export do PC). |
| **Rozměry, hmotnost, spotřeba** | Velké a těžké (vakuová obrazovka s vysokým napětím). | Kompaktní, lehké, nízká spotřeba (i přenosné bateriové verze). |
