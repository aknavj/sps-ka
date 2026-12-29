# Laboratorní úlohy – Atmel AT89C52: LED řetězce, kódový zámek, D/A převodník a zvuky (3. ročník)

> **Předmět:** EPO | **Téma:** Mikrokontrolér AT89C52 – řízení 8 a 32 LED, kódový zámek, D/A převodník MDAC08, řízení ss motorku a generátor zvuků

---

## Společné technické podmínky pro mikropočítač Atmel AT89C52

- **Takt procesoru:** $1\,\text{MHz}$ (strojový cyklus $1\,\mu\text{s}$) při frekvenci krystalu $12\,\text{MHz}$.
- **Klávesnice (brána `P3`):**
  - bit `P3.7` v log. `0` indikuje stisk libovolné klávesy,
  - bity `P3.3`, `P3.2`, `P3.1`, `P3.0` udávají 4bitový kód naposledy stisknuté klávesy (`0h`–`Fh`).
- **Čtení z bran:** Pro čtení z bran (i jednotlivých bitů) je nutné na příslušné vývody nejprve zapsat log. `1`; nevýznamné bity lze maskovat (nulovat).
- **Požadovaná dokumentace:** Řešení znázorněte graficky (vývojový diagram), zapište a vytiskněte program v jazyce symbolických adres (JSA) včetně překladu (soubor `*.prn`) pomocí assembleru **AS51** do strojových kódů procesorů řady ATMEL, komentářů a popisu funkce; uveďte možné způsoby řešení úloh.

---

## 1. Řízení výstupů (8 LED)

**Zadání:**
Sestavte program pro řízení 8 LED připojených k bráně `P1` v 8 kombinacích, které uložíte do paměti mikropočítače ve formě tabulek *(příp. s použitím aritmetických nebo logických funkcí mikroprocesoru)*. Zbývající brány zhasněte.
- Volbu výstupní kombinace provádějte volbou čísla `1`–`8` z klávesnice po spuštění programu.
- Časový interval mezi změnami v kombinacích volte $0{,}5\,\text{s}$; vysvětlete, jak se interval realizuje a jak jej lze měnit.

*(Viz též vypracovaný protokol pro obdobnou úlohu: [protokol-02-atmel-ovladani-led.md](protokol-02-atmel-ovladani-led.md).)*

---

## 2. Zámek na kód

**Zadání:**
Pomocí mikropočítače **AT89C52** realizujte zámek na kód. Čtyřmístný kód uložte do paměti programu mikropočítače a porovnávejte jej s kódem zadávaným z klávesnice. Zbývající brány zhasněte.

- **Počet zadaných číslic:** zobrazujte na horní čtveřici bitů brány `P0` (`P0.7`–`P0.4`) v kódu BCD.
- **Otevření zámku:** rozsvícení 2 vnitřních LED brány `P2` (`P2.4`, `P2.3`) po dobu $2\,\text{s}$ (alternativně krajní LED brány `P2` po dobu $1\,\text{s}$).
- **Poplach (chybný kód):** přeblikávání čtveřic LED brány `P1` po dobu $15\,\text{s}$ s intervalem $0{,}25\,\text{s}$ (alternativně blikání všech LED brány `P1` s intervalem $0{,}5\,\text{s}$).

---

## 3. Generování průběhů D/A převodníkem

**Zadání:**
Pomocí 8bitového D/A převodníku typu **MDAC08** s operačním zesilovačem **TL061** připojeného k bráně `P0` vytvořte programovatelný generátor elektronických průběhů napětí:

- **a)** obdélníkový,
- **b)** trojúhelníkový,
- **c)** pilový (kladný i záporný),
- **d)** sinusový ze 40 vzorků na periodu,
- **e)** schodovitý s krokem $16_D$ (kladný, záporný, obousměrný).

**Podmínky a měření:**
- Výběr průběhu proveďte klávesnicí s čísly `8h`–`Fh`.
- Zjistěte na osciloskopu skutečný generovaný průběh, zakreslete jej a uveďte možný kmitočtový a napěťový rozsah u jednotlivých časových průběhů.
- Při generaci obdélníku a schodů zpomalte vysílání dat pomocí prázdných instrukcí (`NOP`), případně časovačem nebo podprogramem – jinak vzhledem k rychlosti D/A převodníku a operačního zesilovače dojde k deformacím průběhu (zkreslení).

---

## 4. Řízení stejnosměrného (ss) motorku pomocí mikropočítače

**Zadání:**
Realizujte řízení malého stejnosměrného motorku pomocí 8bitového D/A převodníku **MDAC08** připojeného k bráně `P0` s výkonovým zesilovačem **L272**. Sestavte program:

- **a) Přímé řízení:** Otáčky odpovídají stisknutému číslu – motorek ovládáme přímo z klávesnice tlačítky `0` až `F`, přičemž `0` a `F` odpovídají maximálním rychlostem v opačných směrech a `8`, `9` minimálním otáčkám.
- **b) Programové řízení** (cyklus se opakuje):
  $3\,\text{s}$ vpřed polovičními otáčkami $\to$ $2\,\text{s}$ stop $\to$ $5\,\text{s}$ vzad plnými otáčkami $\to$ $4\,\text{s}$ vzad polovičními otáčkami $\to$ $1{,}5\,\text{s}$ stop $\to$ $3\,\text{s}$ vpřed plnými otáčkami $\to$ $2{,}5\,\text{s}$ stop.

---

## 5. Řízení řetězu o 32 LEDkách

**Zadání:**
Proveďte řízení řetězu 32 LED ve třech funkcích:

1. **Kruhový posuvný registr 32bit vpravo** s rychlostí 4 posuvy za $1\,\text{s}$ s kolující logickou `1` (svítící LED) – tzv. *světelný had*.
2. **Posuvný registr 32bit vlevo** s ručním zadáváním hodnot pomocí kláves `0` (zhasne pravou LED) a `1` (rozsvítí pravou LED); na stisk jiných kláves nesmí program reagovat.
3. **Bitové nastavování 8 LED brány `P2`** stiskem kláves `0`–`7` pro příslušný bit tak, že první stisk danou LED rozsvítí a druhý stisk téže klávesy LED zhasne (nejvyšší bit 7 je vlevo).

---

## 6. Generátor zvuků

**Zadání:**
Realizujte generaci zvuků pomocí D/A převodníku **MDAC08** připojeného k bráně `P0` s výkonovým zesilovačem **L272**. Sestavte program, který bude po stisku kláves `0`–`F` vytvářet sinusový tón o 20 vzorcích s proměnnou výškou (s využitím časovače); tón bude znít neustále až do stisku další klávesy.
