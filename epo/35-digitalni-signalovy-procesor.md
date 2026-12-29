# 35. Digitální signálový procesor (DSP)

> **Téma:** Charakteristika a řetězec zpracování signálu v DSP, Harvardská architektura a jednotka MAC, dělení na DSP s pevnou a pohyblivou řádovou čárkou, klíčové algoritmy (FIR/IIR, FFT) a použití.

## 1. Charakteristika a důvody vzniku DSP

**DSP** (*Digital Signal Processor* – digitální signálový procesor) je specializovaný mikroprocesor, jehož vnitřní architektura a instrukční sada jsou hardwarově optimalizovány pro **rychlé, deterministické zpracování digitálních signálů v reálném čase**. Hlavním požadavkem na DSP je plynulé zpracování velkého toku dat „protékajících“ procesorem při vysokém podílu matematických operací (zejména násobení a sčítání).

### Proč digitální zpracování nahrazuje analogové obvody?
Klasické analogové obvody pro zpracování signálů (aktivní filtry, ekvalizéry, modulátory) jsou náročné na návrh, citlivé na tolerance a teplotní stárnutí součástek, obtížně reprodukovatelné a po výrobě nelze jejich funkci téměř měnit. Naproti tomu **digitální zpracování pomocí DSP** nabízí:
- **Přesnou reprodukovatelnost a stabilitu** (nepodléhá stárnutí ani teplotnímu driftu součástek).
- **Softwarovou modifikovatelnost** (změna typu filtru či algoritmu vyžaduje pouze úpravu programu bez zásahu do hardwaru).
- **Realizovatelnost složitých algoritmů** (adaptivní filtry, komprese, FFT, lineární fáze), které jsou analogově nerealizovatelné.
- **Klesající cenu křemíku a rostoucí výkon** integrovaných obvodů.

---

## 2. Řetězec zpracování signálu v DSP

![Typický řetězec pro zpracování signálu v DSP](obrazky/35-obr-01.png)

*Obr. 1 – Typický řetězec pro zpracování signálu v DSP*

Typický systém pro digitální zpracování spojitého signálu pracuje v následujících krocích:

1. **Vstupní antialiasingový filtr (dolní propust):** Omezí šířku pásma analogového signálu pod Nyquistovu frekvenci ($f_{\max} < f_s / 2$), aby při vzorkování nedošlo k aliasingu.
2. **A/D převodník (ADC):** Vzorkuje analogový signál a převádí jej na proud binárních číselných vzorků $x[n]$.
3. **Zpracování v DSP:** Procesor nad proudem vzorků průběžně provádí matematické algoritmy (filtrace, Fourierova transformace, komprese, modulace) uložené v paměti programu a vytváří výstupní posloupnost $y[n]$. *(U výpočetně extrémně náročných algoritmů může docházet k definovanému zpracovatelskému zpoždění – latenci.)*
4. **D/A převodník (DAC) a výstupní rekonstrukční filtr:** Převádí zpracovaný digitální signál zpět na spojitý analogový signál a vyhlazuje schodovitý průběh.

---

## 3. Architektura digitálního signálového procesoru

Běžné univerzální procesory (von Neumannova architektura) narážejí při zpracování signálů na úzké hrdlo jediné společné sběrnice a na pomalé násobení či adresování polí. DSP proto zavádí několik klíčových architektonických prvků:

### 3.1 Harvardská a modifikovaná Harvardská architektura
- **Harvardská architektura** fyzicky odděluje **paměť programu** a **paměť dat** včetně jejich samostatných adresových a datových sběrnic. Procesor tak může v jednom taktu současně načítat další instrukci i zpracovávat data.
- **Modifikovaná Harvardská architektura** (používaná u většiny moderních DSP) jde ještě dále: umožňuje načítat datové koeficienty (např. koeficienty filtru) také z programové paměti nebo využívá **dvě nezávislé datové paměti a sběrnice (X a Y)** + vyrovnávací paměť instrukcí (cache). V jediném cyklu lze tak paralelně načíst instrukci, vzorek signálu $x[n-k]$ i koeficient filtru $h[k]$.

```text
  +----------------+         +-----------------------+         +------------------+
  | Paměť programu |<=======>|     Řadič + Pipeline  |<=======>|  Datová paměť X  |
  |  (instrukce)   |         |  (Zero-overhead loop) |         |  (vzorky signálu)|
  +----------------+         +-----------+-----------+         +--------+---------+
                                         |                              |
                                         v                              v
                             +-----------------------+         +------------------+
                             |   Výpočetní jádro     |<=======>|  Datová paměť Y  |
                             |  [ALU] + [MAC 1 takt] |         |   (koeficienty)  |
                             +-----------+-----------+         +--------+---------+
                                         ^                              ^
                                         |                              |
                             +-----------+------------------------------+---------+
                             |  Adresové generátory DAG 1 a DAG 2                 |
                             |  (kruhové buffery, bit-reversed adresování)        |
                             +----------------------------------------------------+
```

### 3.2 Specializovaná hardwarová jednotka MAC (*Multiply-Accumulate*)
Základní operací naprosté většiny algoritmů DSP (konvoluce, korelace, filtry FIR/IIR, FFT) je **součin a přičtení do akumulátoru**:

$$A \leftarrow A + B \cdot k$$

Jednotka **MAC** (hardwarová paralelní násobička přímo propojená se sčítačkou a širokým akumulátorem) dokáže tuto operaci vykonat v **jediném hodinovém taktu**.
- **Strážné bity (*Guard Bits*):** Akumulátor má větší bitovou šířku než výsledek násobení (např. u 16bitového DSP má násobička 32bitový výstup a akumulátor 40 bitů), což brání přetečení při sčítání stovek členů.
- **Saturační aritmetika:** Při případném přetečení nedojde k „přetočení“ znaménka (z kladného maxima do záporného minima, což by ve zvuku způsobilo silné lupnutí), ale hodnota se bezpečně omezí na krajní mez (saturace).

### 3.3 Adresové generátory DAG (*Data Address Generator*)
DSP obsahuje dvě nebo více nezávislých jednotek **DAG**, které paralelně s výpočtem v MAC počítají adresy operandů v paměti a podporují specializované adresovací režimy:
- **Kruhové buffery (*Circular Buffers* / modulo adresování):** Umožňují automatický návrat ukazatele na začátek vyrovnávací paměti bez programového testování mezí (klíčové pro posuvné okno vzorků u digitálních filtrů).
- **Bitově obrácené adresování (*Bit-Reversed Addressing*):** Zrcadlově obrací pořadí bitů adresy (např. `001` → `100`), což výrazně urychluje přerovnávání dat při výpočtu rychlé Fourierovy transformace (**FFT**).

> Díky paralelní spolupráci **MAC + 2× DAG + oddělených sběrnic** provede DSP v **jediném taktu** načtení dvou operandů ze dvou bufferů, jejich vynásobení, přičtení do akumulátoru a posun obou ukazatelů na další prvky (běžnému univerzálnímu procesoru by tytéž kroky zabraly kolem 5 i více taktů).

### 3.4 Pipeline, hardwarové smyčky a DMA
- **Pipeline (zřetězené zpracování instrukcí):** Současné provádění různých fází několika po sobě jdoucích instrukcí (načtení, dekódování, čtení operandů, provedení) zvyšuje taktovací kmitočet a propustnost.
- **Hardwarové smyčky (*Zero-Overhead Looping*):** DSP má hardwarové čítače smyček, takže opakování vnitřního cyklu filtru nestojí žádné dodatečné takty na dekrementaci čítače a podmíněný skok.
- **Řadiče DMA a sériové porty:** Umožňují přesouvat vzorky přímo mezi A/D a D/A převodníky a pamětí bez zatěžování výpočetního jádra.

---

## 4. Rozdělení DSP

### 4.1 Podle použité aritmetiky
V praxi se DSP dělí především na procesory s **pevnou řádovou čárkou** (do níž technicky spadají i celočíselné DSP) a s **pohyblivou (plovoucí) řádovou čárkou**:

| Kritérium | Pevná řádová čárka (*Fixed-Point* / celočíselné) | Pohyblivá řádová čárka (*Floating-Point*) |
| :--- | :--- | :--- |
| **Reprezentace čísel** | Celá čísla nebo zlomky s pevně zvolenou polohou binární čárky (formát Q, např. 16b nebo 24b). | Mantisa + exponent (standard IEEE 754, 32bit *single* nebo 64bit *double*). |
| **Dynamický rozsah a přesnost** | Omezený dynamický rozsah (u 16 bitů cca $96\text{ dB}$); hrozí přetečení a zaokrouhlovací šum. | Obrovský dynamický rozsah (u 32bit IEEE 754 přes $1500\text{ dB}$), prakticky bez rizika přetečení. |
| **Náročnost vývoje SW** | Vyšší – programátor musí ručně škálovat a normalizovat mezivýsledky. | Výrazně jednodušší a rychlejší vývoj (přímý přepis matematických rovnic z C/MATLABu). |
| **Cena, složitost a spotřeba** | Jednodušší čip, **nízká cena a malá spotřeba** – ideální pro masovou výrobu a bateriová zařízení. | Složitější křemík, **vyšší cena a spotřeba** – ideální pro náročné aplikace a menší série. |

### 4.2 Další hlediska dělení
- **Šířka datové sběrnice:** Od **16 bitů** (běžné řízení, hlas) přes **24 bitů** (kvalitní audio) až po **32 bitů** (floating-point, video, telekomunikace).
- **Počet jader:** **Jednojádrové** vs. **vícejádrové** DSP (pro základnové stanice mobilních sítí, radary a zpracování videa v reálném čase).

---

## 5. Klíčové algoritmy a oblasti využití

### Nejčastější algoritmy DSP
1. **Digitální filtry FIR a IIR:**
   - **FIR (*Finite Impulse Response* – s konečnou impulzní odezvou):** Nerekurzivní filtr založený přímo na diskrétní konvoluci (vždy stabilní, snadná realizace lineární fáze):
     $$y[n] = \sum_{k=0}^{N-1} h[k] \cdot x[n-k]$$
   - **IIR (*Infinite Impulse Response* – s nekonečnou impulzní odezvou):** Rekurzivní filtr využívající i předchozí výstupní vzorky (strmější charakteristika při nižším řádu, ale je třeba hlídat stabilitu):
     $$y[n] = \sum_{k=0}^{M} b_k \cdot x[n-k] - \sum_{j=1}^{N} a_j \cdot y[n-j]$$
2. **Diskrétní a rychlá Fourierova transformace (DFT / FFT):** Převádí signál z časové oblasti do frekvenční oblasti (spektrální analýza, filtrace ve spektrální oblasti, modulace OFDM).

### Oblasti praktického nasazení
- **Zpracování zvuku a řeči:** Komprese a dekomprese (**MP3, AAC, AC-3**, hlasové kodeky VoIP), ekvalizéry, digitální mixážní pulty, aktivní potlačení hluku a ozvěny (*echo cancellation*), naslouchátka.
- **Zpracování obrazu a videa:** Komprese (**JPEG, MPEG, H.264**), stabilizace obrazu, filtrace šumu a rozpoznávání obrazu.
- **Telekomunikace:** Mobilní telefony a základnové stanice (GSM, UMTS, LTE, Wi-Fi), xDSL a kabelové modemy, korekce chyb.
- **Průmysl a řízení pohonů:** Vektorové řízení střídavých a bezkartáčových motorů (BLDC, PMSM), spínané zdroje a měniče.
- **Vojenství, letectví a medicína:** Zpracování signálů z **radarů a sonarů**, lékařské zobrazovací a diagnostické přístroje (**EKG, EEG, ultrazvuk, CT/MRI**).

---

## 6. Významní výrobci a zástupci DSP

| Výrobce | Rodina / Zástupce | Charakteristika a typické použití |
| :--- | :--- | :--- |
| **Texas Instruments (TI)** | **TMS320C2000** | 16/32bitové DSP/DSC optimalizované pro řízení motorů a výkonovou elektroniku. |
| **Texas Instruments (TI)** | **TMS320C5000** | Extrémně úsporné 16bitové fixed-point DSP pro přenosná zařízení a audio. |
| **Texas Instruments (TI)** | **TMS320C6000** | Vysoce výkonné VLIW procesory (fixed i floating-point) pro video, radary a telekomunikace. |
| **Analog Devices (ADI)** | **SHARC** (*ADSP-21xxx*) | Špičkové 32bitové floating-point DSP (profesionální audio, měřicí technika, průmysl). |
| **Analog Devices (ADI)** | **Blackfin** | Konvergentní 16/32bitová architektura spojující DSP a klasický mikrokontrolér (multimedia, embedded). |
| **Freescale / Motorola (NXP)** | **DSP56000 / DSP56300** | Známá 24bitová fixed-point rodina hojně používaná v profesionálním audiu a syntezátorech. |

*(Pozn.: Řada moderních 32bitových mikrokontrolérů – například jádra ARM Cortex-M4/M7 nebo dsPIC od Microchipu – dnes rovněž obsahuje integrované DSP instrukce včetně jednocyklové jednotky MAC.)*
