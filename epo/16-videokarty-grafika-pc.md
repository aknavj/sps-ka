# 16. Videokarty, grafika počítačů

> **Téma:** Textový a grafický režim, bloková struktura videokarty (GPU, VRAM, RAMDAC), vývoj grafických standardů (MDA, Hercules, CGA, EGA, VGA, SVGA), 3D akcelerátory a obrazové výstupy.

**Videokarta** (grafická karta, grafický adaptér) je zařízení, které zabezpečuje výstup obrazových dat z počítače na obrazovku monitoru (případně projektoru či televizoru). Ovlivňuje, jaký software a rozlišení může uživatel na počítači provozovat a jak rychle se scéna vykresluje a přenáší na obrazovku.

---

## 1. Základní režimy práce videokarty

Většina videokaret (zejména historických a při startu počítače v BIOSu) dovoluje práci ve dvou základních režimech:

1. **Textový režim**
   - Umožňuje zobrazovat pouze předem definované znaky: písmena (`A, a, B, b, ...`), číslice (`0–9`), speciální znaky (`&, ^, %, ...`) a pseudografické znaky (rámečky pro vykreslování tabulek a oken).
   - Každý znak je přesně definován pomocí matice bodů uložené v paměti znakového generátoru a lze jej zobrazovat pouze jako celek (např. obrazovka o rozměru $80 \times 25$ znaků, kde každý znak zabírá v paměti jen 2 bajty – kód ASCII a atribut barvy).
   - Výhodou je minimální náročnost na velikost videopaměti a velmi rychlé zobrazování.

2. **Grafický režim**
   - Informace jsou zobrazovány po jednotlivých obrazových bodech – tzv. **pixelech** (*Picture Element*).
   - Neomezuje se na předem definované znaky, ale může z jednotlivých pixelů vykreslit prakticky libovolnou grafiku, písma různých velikostí, fotografie či 3D scény (závisí na rozlišení, barevné hloubce a výkonu konkrétní karty).
   - Velikost jednoho obrazového snímku (*framebufferu*) v paměti je dána vztahem:

$$V_{\text{snímku}} = X \cdot Y \cdot \frac{b}{8}\text{ [B]}$$

kde $X \times Y$ je rozlišení v pixelech a $b$ je barevná hloubka v bitech na pixel (např. 24 bitů = True Color = 16,7 mil. barev, nebo 32 bitů s alfa kanálem).

---

## 2. Princip činnosti a bloková struktura videokarty

```text
+-------------------+       +-------------------+       +--------------------+
| Sběrnice počítače |<----->|  Grafický čip     |<----->|  Videopaměť (VRAM) |
| (PCI / AGP / PCIe)|       |  (GPU / procesor) |       |  (GDDR2/3/4/5)     |
+-------------------+       +----+---------+----+       +--------------------+
                                 |         |
                         +-------+         +------------+
                         v                              v
                +-----------------+           +--------------------+
                |  Video BIOS     |           | Digitální výstup   |  --> DVI-D, HDMI,
                |  (ROM / Flash)  |           | (TMDS / DP)        |      DisplayPort
                +-----------------+           +--------------------+
                                                        |
                                                        v
                                              +--------------------+
                                              |  RAMDAC            |  --> VGA (D-Sub)
                                              |  (3× D/A převodník)|      RGB + H/V Sync
                                              +--------------------+
```

### Hlavní části grafické karty
- **Grafický procesor (GPU – *Graphics Processing Unit*):** Specializovaný vysoce paralelní procesor, který čte obrazová data a příkazy od CPU, provádí 2D/3D výpočty a zapisuje hotový digitální obraz do videopaměti.
- **Videopaměť (VRAM / RAM):** Musí být velmi rychlá (vysoká taktovací frekvence a široká paměťová sběrnice, např. 128, 256 až 512 bitů). Slouží pro uložení aktuálního snímku (*framebuffer*), Z-bufferu (hloubka 3D scény), textur a geometrie. Moderní karty používají paměti **GDDR2, GDDR3, GDDR4 a GDDR5** (upravené DDR SDRAM pro vysokou datovou propustnost).
- **Video BIOS (ROM / Flash):** Obsahuje základní firmware pro inicializaci videokarty při zapnutí PC a základní rutiny pro zobrazování v textovém/VGA režimu ještě před zavedením ovladačů operačního systému.
- **RAMDAC (DAC – *Digital-to-Analog Converter*):** Převádí digitální obraz z videopaměti na trojici spojitých analogových napěťových signálů pro tři základní barvy **RGB** (*Red* – červená, *Green* – zelená, *Blue* – modrá), které vyžadují analogové CRT monitory (a analogový vstup LCD přes konektor VGA). U digitálních výstupů (DVI-D, HDMI, DisplayPort) se RAMDAC obchází a signál jde přímo digitálně.
- **Sběrnice (BUS):** Propojení s počítačem:
  - **PCI** – starší paralelní sběrnice (32/64 bitů, 133 MB/s), pro moderní grafiku dávno nedostačující.
  - **AGP** – speciální sběrnice vyvinutá firmou Intel výhradně pro grafické karty (verze 1× až 8×, až 2,13 GB/s); byla nahrazena sběrnicí PCI Express.
  - **PCI Express (PCIe ×16)** – moderní velmi rychlá sériová point-to-point sběrnice (u PCIe 2.0 ×16 až 8 GB/s jednosměrně / 16 GB/s obousměrně).
- **Obnovovací (snímková) frekvence:** Aby lidské oko nevnímalo blikání, musí být obraz na obrazovce periodicky překreslován. U klasických **CRT monitorů** je pro šetrnost k očím doporučena frekvence minimálně **85 Hz** (u LCD monitorů díky stálému svitu pixelů postačuje standardních **60 Hz**).

---

## 3. Historický vývoj grafických standardů PC

### MDA / MGA (*Monochrome Display Adapter*) a Hercules (HGC)
- **MDA (1981, IBM):** Původní černobílý (zelený/jantarový) adaptér pro IBM PC. Podporoval **pouze textový režim** ($80 \times 25$ znaků, velmi ostrá matice znaku $9 \times 14$ bodů). Neumožňoval grafiku.
- **Hercules / MGA (1982):** Rozšířila MDA o monochromatický **grafický režim** s rozlišením **$720 \times 348$ bodů** ve 2 barvách. Velmi oblíbená pro textové editory a technické výkresy (CAD) 80. let.

### CGA (*Color Graphics Adapter*, 1981)
- První barevný grafický adaptér od firmy IBM; pracoval v textovém i grafickém, monochromatickém i barevném režimu (16 kB RAM).
- **Textový režim:** $80 \times 25$ nebo $40 \times 25$ znaků ve 2 nebo 16 barvách. Nevýhodou oproti MDA byla hrubší matice jednoho znaku **$8 \times 8$ bodů**, což vedlo k horší čitelnosti textu.
- **Grafický režim:**
  - $640 \times 200$ bodů černobíle (2 barvy),
  - $320 \times 200$ bodů ve **4 barvách** (z palety 16 barev).

### EGA (*Enhanced Graphics Adapter*, 1984)
- První všestranně využitelná barevná karta firmy IBM (64–256 kB RAM).
- **Textový režim:** $80 \times 25$ znaků v matici **$8 \times 14$ bodů** $\rightarrow$ dobrá čitelnost textu.
- **Grafický režim:** Maximální rozlišení **$640 \times 350$ bodů v 16 barvách** (volených z palety 64 barev).
- Umožňovala ve své době solidní práci s textem i grafikou, ale pro profesionální grafiku stále nedostačovala (stále používala digitální TTL rozhraní k monitoru).

### VGA (*Video Graphics Array*, 1987)
- Přelomový standard firmy IBM (původně pro IBM PS/2, 256 kB RAM), který položil základy moderní PC grafiky a zavedl **analogové RGB rozhraní** (15pinový konektor D-Sub) s RAMDAC převodníkem umožňujícím spojité řízení jasu barev (paleta $2^{18} = 262\,144$ odstínů).
- **Textový režim:** $80 \times 25$ znaků v matici **$9 \times 14$** (resp. $9 \times 16$) bodů v 16 barvách.
- **Grafický režim:**
  - $640 \times 480$ bodů v **16 barvách**,
  - $320 \times 200$ bodů v **256 barvách** (velmi populární v 90. letech pro hry).

### MCGA (*Multi-Color Graphics Array*, 1987)
- Zjednodušená (levnější) varianta karty VGA určená pro počítače IBM PS/2 model 25 a 30.
- V textovém režimu měla stejné možnosti jako VGA, ale chyběly jí některé EGA režimy. V grafickém režimu dovolovala:
  - $640 \times 480$ bodů ve **2 barvách**,
  - $320 \times 200$ bodů v **256 barvách**.

### SVGA (*Super VGA*, od r. 1989) a moderní rozlišení (VESA)
- Souhrnné označení pro rozšíření standardu VGA (standardizováno asociací VESA) s větší pamětí (512 kB, 1 MB, 4 MB až gigabajty) a vyššími rozlišeními i barevnými hloubkami (**High Color** 16 bitů = 65 536 barev, **True Color** 24/32 bitů = 16,7 mil. barev):
  - **SVGA:** $800 \times 600$, **XGA:** $1024 \times 768$, **SXGA:** $1280 \times 1024$, **UXGA:** $1600 \times 1200$,
  - širokoúhlé standardy (kolem r. 2010): **WSXGA+** ($1680 \times 1050$), **Full HD** ($1920 \times 1080$), **WUXGA** ($1920 \times 1200$), **WQXGA** ($2560 \times 1600$).

### Přehledová tabulka historických standardů

| Standard | Rok | Signál monitoru | Textový režim (matice) | Max. grafické rozlišení / barvy |
| :--- | :---: | :---: | :---: | :--- |
| **MDA** | 1981 | Digitální TTL | $80 \times 25$ ($9 \times 14$) | Bez grafického režimu |
| **Hercules (MGA)** | 1982 | Digitální TTL | $80 \times 25$ ($9 \times 14$) | $720 \times 348$ / 2 barvy (mono) |
| **CGA** | 1981 | Digitální TTL | $80 \times 25$ ($8 \times 8$) | $320 \times 200$ / 4 barvy; $640 \times 200$ / 2 barvy |
| **EGA** | 1984 | Digitální TTL | $80 \times 25$ ($8 \times 14$) | $640 \times 350$ / 16 barev z 64 |
| **MCGA** | 1987 | Analogový RGB | $80 \times 25$ ($8 \times 16$) | $320 \times 200$ / 256 barev; $640 \times 480$ / 2 barvy |
| **VGA** | 1987 | Analogový RGB | $80 \times 25$ ($9 \times 16$) | $640 \times 480$ / 16 barev; $320 \times 200$ / 256 barev |
| **SVGA / moderní** | 1989+ | Analogový i digitální | Plná zpětná kompatibilita | $800 \times 600$ až $2560 \times 1600$+ / 24–32 bitů |

---

## 4. Grafické akcelerátory a moderní 3D grafika

**Grafický akcelerátor** obsahuje vlastní specializovaný procesor (GPU), který dokáže provádět grafické operace přímo ve videopaměti na základě zaslaných instrukcí a příkazů. Tím se **minimalizuje zatížení hlavního procesoru (CPU) a systémové sběrnice**. Pro využití akcelerace je vždy nutný příslušný **ovladač (driver)** v operačním systému.

### Vývoj akcelerace
1. **2D akcelerátory (začátek 90. let):** Hardwarově prováděly běžné operace grafického rozhraní (přesuny oken – *BitBLT*, vykreslování čar, výplně, kurzor myši).
2. **3D akcelerátory (od poloviny 90. let, např. 3dfx Voodoo, NVIDIA Riva/GeForce, ATI Radeon):**
   - Přebírají kompletní výpočet trojrozměrné scény tvořené sítěmi trojúhelníků (polygonů):
     - **Transformace a osvětlení (T&L)** – převod 3D souřadnic do 2D průmětu kamery a výpočet světel.
     - **Rasterizace** – převedení vektorových trojúhelníků na jednotlivé pixely (fragmenty).
     - **Texturování, filtrování a vyhlazování hran (Anti-Aliasing, Anizotropní filtrování)** – nanášení povrchových textur a odstranění „zubatých“ hran.
3. **Programovatelné shadery a unifikovaná architektura (stav kolem r. 2010):**
   - Starší karty měly oddělené jednotky (*Vertex Shaders* pro vrcholy a *Pixel Shaders* pro barvu pixelů).
   - Moderní GPU (NVIDIA GeForce 8/200/400, ATI Radeon HD 2000–5000) využívají **unifikované shadery** (*Stream Processors* / *CUDA jádra*) – stovky malých paralelních výpočetních jednotek, které dynamicky zpracovávají geometrii, pixely i obecné vědecké výpočty (**GPGPU** – CUDA, OpenCL).
   - Součástí GPU bývá také hardwarový dekodér HD videa (MPEG-2, H.264, VC-1).

### Grafická rozhraní (API) a zapojení více karet
- **DirectX (Direct3D):** Rozhraní firmy Microsoft pro operační systémy Windows (kolem r. 2010 verze DirectX 9, 10 a **DirectX 11** s podporou teselace).
- **OpenGL:** Otevřený multiplatformní standard (Windows, Linux, macOS, profesionální CAD aplikace).
- **Zapojení více grafických karet:** Pro dosažení extrémního výkonu lze v jednom PC propojit 2 až 4 grafické karty, které si dělí vykreslování snímků (např. střídání lichých a sudých snímků – AFR):
  - **NVIDIA SLI** (*Scalable Link Interface*),
  - **ATI / AMD CrossFireX**.
- **Integrované vs. dedikované grafiky:** Pro kancelářské PC a levné notebooky bývá GPU integrováno v čipsetu (případně přímo v procesoru) a sdílí hlavní paměť RAM; pro hry, 3D modelování a střih videa se používají výkonné samostatné (dedikované) karty s vlastní VRAM a chlazením.

---

## 5. Výstupní konektory grafických karet

| Rozhraní | Typ signálu | Charakteristika a využití |
| :--- | :---: | :--- |
| **VGA (D-Sub, 15 pinů)** | Analogový | Klasický konektor z éry CRT monitorů; signál prochází RAMDAC. Při vyšších rozlišeních náchylný na rušení a neostrost. |
| **DVI** (*Digital Visual Interface*) | Digitální i analogový | Varianty: **DVI-D** (pouze digitální), **DVI-A** (analogový), **DVI-I** (oba – snadná pasivní redukce na VGA). Verze *Single-Link* (do $1920 \times 1200$) a *Dual-Link* (až $2560 \times 1600$). |
| **HDMI** | Digitální (obraz + zvuk) | Kompaktní konektor pro monitory, televizory a projektory; přenáší nekomprimované HD video i vícekanálový digitální zvuk a podporuje ochranu obsahu **HDCP**. |
| **DisplayPort (DP)** | Digitální (obraz + zvuk) | Moderní otevřený bezlicenční standard (VESA, od r. 2006) určený jako nástupce DVI/VGA v PC; paketový přenos, vysoká propustnost a podpora vysokých rozlišení. |
| **S-Video / Kompozitní (Cinch)** | Analogový | Starší televizní výstupy (TV-Out) pro připojení k analogovým CRT televizorům. |
