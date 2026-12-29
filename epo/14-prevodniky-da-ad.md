# 14. Převodníky D/A a A/D – princip, druhy, vlastnosti

> **Téma:** Princip A/D převodu (vzorkování, Shannon-Kotelnikův teorém, kvantování), druhy A/D převodníků (paralelní Flash, aproximační SAR, integrační Dual-Slope, Sigma-Delta), princip a druhy D/A převodníků (PWM, váhový rezistorový, příčkový R–2R) a základní parametry převodníků.

Převodníky slouží k převodu spojitých **analogových signálů** (napětí, proud) na nespojité **číslicové (digitální) signály** (binární čísla) a naopak. Představují nezbytné rozhraní mezi analogovým reálným světem (senzory, mikrofony, reproduktory, akční členy) a číslicovými systémy (počítači, mikrokontroléry, DSP).

---

## 1. A/D převodníky (ADC – Analog-to-Digital Converter)

Převod analogového signálu na digitální se skládá ze dvou základních fází: **vzorkování** (diskretizace v čase) a **kvantování** (diskretizace v amplitudě), následovaného zakódováním do binární podoby.

### a) Vzorkování (Sampling)
- Spojitý analogový signál se měří v pravidelných časových okamžicích s periodou vzorkování $T_{\text{vz}}$ (vzorkovací frekvencí $f_{\text{vz}} = \frac{1}{T_{\text{vz}}}$).
- Řídí se **Shannon-Kotelnikovým (Nyquistovým) vzorkovacím teorémem**, který říká, že pro věrnou rekonstrukci signálu bez ztráty informace se musí z každé periody nejvyšší harmonické složky signálu odebrat **alespoň 2 vzorky**:

$$f_{\text{vz}} \ge 2 \cdot f_{m}$$

kde $f_{\text{vz}}$ je vzorkovací frekvence a $f_m$ je nejvyšší frekvence obsažená v převáděném (měřeném) signálu.
- **Příklad z praxe:** U záznamu hudby na audio CD je použita vzorkovací frekvence **$f_{\text{vz}} = 44{,}1\text{ kHz}$**, takže lze bez zkreslení zachytit zvuky až do frekvence cca **$22\text{ kHz}$**, což plně dostačuje pro rozsah slyšitelnosti lidského ucha ($20\text{ Hz}$ až $16\text{–}20\text{ kHz}$). Pokud by byl signál vzorkován nižší frekvencí, docházelo by ke zkreslení zvanému **aliasing** (proto se před převodník řadí dolnopropustný *anti-aliasing* filtr).
- **Vzorkovač (obvod S&H – *Sample and Hold*):** V nejjednodušším pojetí je realizován pomocí **integračního RC článku** (případně elektronického spínače a paměťového kondenzátoru $C$). Kondenzátor se nabije na okamžitou hodnotu vstupního napětí $u(t)$ a po dobu vlastního A/D převodu tuto hodnotu $u'(t)$ udržuje konstantní, aby se napětí během převodu neměnilo.

```text
  Vzorkování harmonického signálu (>= 2 vzorky/periodu):    Vzorkovací (integrační) RC článek:

    u ^                                                            R
      |    .---.                                           o-----[===]-----+-----o
      |   / |   \            .---.                                         |
      |  /  |    \          / |                           u(t)           ===== C  u'(t)
    --+-----+-----+--------+--+------> t                                   |
      |  1. |  2.  \  |   /   | 2. vzorek                  o---------------+-----o
      | vz. | vz.   '---'     |
```

### b) Kvantování (Quantization)
- Kvantizátor přiřazuje každé naměřené analogové hodnotě vzorku nejbližší z konečného počtu diskrétních kvantizačních hladin (celé číslo zakódované v binární soustavě).
- Výsledkem je schodovitý průběh signálu. Rozdíl mezi skutečnou analogovou hodnotou a přiřazenou kvantizační úrovní se nazývá **kvantizační chyba** (kvantizační šum) – nelze ji zpětně odstranit, lze ji pouze zmenšit zvýšením počtu bitů převodníku.

```text
  Kvantování navzorkovaného signálu (spojitý průběh vs. schodovitý signál po kvantování):

    u ^
    4 |              +-----+     <-- průběh po kvantování (diskrétní hladiny 1..4)
      |            .-+---. |
    3 |          ./  |   |.+---+
      |        +-----+   |     | <-- původní spojitý analogový signál
    2 |       /|         |     |
      |     +-+          |     |
    1 |    /|            |     |
      +---+--+-----------+-----+---> t
          t1 t2    t3    t4   t5   (okamžiky vzorků)
```

---

### Typy A/D převodníků

#### 1. Paralelní (Flash / bleskový) ADC
- Srovnává převáděné vstupní analogové napětí $U_x$ současně se soustavou pevných referenčních srovnávacích napětí $U_K$, vytvořených přesným odporovým děličem.
- Porovnávání probíhá najednou pomocí pole **komparátorů**, jejichž logické výstupy (tzv. teploměrový kód) převádí rychlý prioritní kodér na výstupní binární slovo.
- Pro $n$-bitový převodník je zapotřebí $2^n - 1$ komparátorů – například pro **8bitový převodník je potřeba 255 komparátorů** ($2^8 - 1 = 255$).
- **Výhoda:** Extrémně vysoká rychlost – doba převodu je řádově **$10\text{–}100\text{ ns}$** (u moderních čipů i pod $1\text{ ns}$, vzorkování v řádu GHz). Vhodné pro digitální osciloskopy, video a vysokofrekvenční signály.
- **Nevýhoda:** Exponenciální růst počtu komparátorů, velká plocha čipu, vysoká spotřeba a cena; proto se obvykle vyrábějí jen do rozlišení 6–10 bitů.

#### 2. Aproximační ADC (SAR – *Successive Approximation Register*)
- Převodník s postupnou aproximací postupně nastavuje vnitřní srovnávací napětí $U_K$ tak, aby se co nejpřesněji dorovnalo vstupnímu napětí $U_x$.
- V klasickém principu se srovnávací napětí nastavuje postupným spínáním (přemosťováním) přesné sady odporů v řadě (resp. pomocí vnitřního D/A převodníku) a porovnává se jedním komparátorem s $U_x$.
- **Princip binárního půlení intervalu:** Řídicí registr SAR testuje jednotlivé bity od nejvýznamnějšího (**MSB**) po nejméně významný (**LSB**). Nejprve nastaví MSB na `1` ($U_K = \frac{1}{2} U_{\text{ref}}$):
  - Pokud $U_x \ge U_K$, bit zůstane `1`.
  - Pokud $U_x < U_K$, bit se vynuluje zpět na `0`.
  - Stejně se postupuje pro další bity ($\frac{1}{4}, \frac{1}{8}, \dots$).
- **Vlastnosti:** Pro $n$-bitový převod stačí pouze **$n$ hodinových taktů** (doba převodu v jednotkách $\mu\text{s}$), dobrý kompromis mezi rychlostí, přesností (typicky 8–16 bitů) a cenou. Nejběžnější ADC v mikrokontrolérech a měřicích kartách PC.

#### 3. Integrační ADC (s dvojí integrací – *Dual-Slope*)
- Převádí napětí na časový interval, který měří digitální čítač:
  1. **První integrace (pevný čas $T_1$):** Vstupní napětí $U_x$ se po přesně danou dobu $T_1$ integruje v integrátoru s operačním zesilovačem. Výstupní napětí integrátoru dosáhne hodnoty úměrné střední hodnotě $U_x$.
  2. **Druhá integrace (měřený čas $T_2$):** Na vstup integrátoru se připojí přesné referenční napětí $-U_{\text{ref}}$ opačné polarity a integrátor se vybíjí zpět k nule. Čítač počítá hodinové impulzy po dobu $T_2$, než komparátor detekuje průchod nulou:

$$T_2 = T_1 \cdot \frac{U_x}{U_{\text{ref}}}$$

- **Výhody:** Velmi vysoká přesnost a linearita (nezávisí na dlouhodobé stabilitě $R$, $C$ ani taktovací frekvence, protože se v poměru $T_2/T_1$ vykrátí). Pokud je doba $T_1$ násobkem periody elektrické sítě ($20\text{ ms}$ pro $50\text{ Hz}$), **dokonale potlačuje síťové rušení**.
- **Nevýhoda:** Nízká rychlost (desítky až stovky ms – několik převodů za sekundu). Typické použití v **digitálních multimetrech** a laboratorních přístrojích.

#### 4. Sigma-Delta ($\Sigma\Delta$) ADC
- Využívá **převzorkování** (*oversampling* – vzorkuje mnohonásobně vyšší frekvencí, než vyžaduje Shannon-Kotelnikův teorém) a **tvarování kvantizačního šumu** (*noise shaping*).
- Skládá se z analogového **$\Sigma\Delta$ modulátoru** (sčítačka/rozdílový uzel $\Sigma$, integrátor, 1bitový komparátor a 1bitový DAC ve zpětné vazbě), který produkuje velmi rychlý 1bitový proud impulzů, a z **digitálního dolnopropustného decimačního filtru**, který z něj vypočítá vysoce přesné vícebitové číslo s nižší výstupní vzorkovací frekvencí.
- **Vlastnosti:** Dosahuje extrémně vysokého rozlišení (**16 až 24 bitů**), má minimální nároky na vstupní anti-aliasing filtr a je levný na výrobu v CMOS technologiích. Standard pro **zvukové karty (audio)**, přesné tenzometry a měření pomalu se měnících veličin.

---

## 2. D/A převodníky (DAC – Digital-to-Analog Converter)

D/A převodník převádí číslicové (binární) údaje na spojité analogové elektrické veličiny (napětí nebo proud).

### Typy D/A převodníků

#### 1. Převodník s pulzně šířkovou modulací (PWM)
- Generuje periodický obdélníkový signál o konstantní periodě $T$ a konstantní amplitudě $A$ ($U_{\max}$), u kterého se podle digitální hodnoty mění šířka (doba trvání) impulzu $t_i$ (tj. **střída** $\frac{t_i}{T}$).
- Následný dolnopropustný RC filtr (integrátor) signál vyhladí na jeho **střední hodnotu $U_{\text{stř}}$**. Z rovnosti ploch $S_1 = S_2$ (kde plocha obdélníku za periodu $S_1 = T \cdot U_{\text{stř}}$ odpovídá ploše impulzu $S_2 = t_i \cdot A$) plyne vztah:

```text
    u ^    |<------ T ------>|
  U_max ---+-------+         +-------+         S_1 = S_2
      |    |///////|         |       |         S_1 = T · U_stř  (celková střední plocha)
      |    |//S_1//|         |       |         S_2 = t_i · U_max (plocha impulzu)
  U_stř ---+-------+---------+-------+---
      |    |       |///S_2///|       |         ==> U_stř = U_max · (t_i / T)
      +----+-------+---------+-------+-----> t
           |<-t_i->|
```

$$U_{\text{stř}} = A \cdot \frac{t_i}{T}$$

- *Příklad:* U 3bitového PWM převodníku s $U_{\max} = 7\text{ V}$ je perioda rozdělena na 7 kroků (resp. 8 úrovní 0 až 7); při $t_i = 3$ dílky ze 7 je $U_{\text{stř}} = 7 \cdot \frac{3}{7} = 3\text{ V}$.
- **Výhody:** Extrémně jednoduchý a levný (běžně integrován v mikrokontrolérech pomocí časovačů), vysoká linearita.
- **Nevýhody:** Nízká rychlost (omezeno časovou konstantou výstupního RC filtru) a zbytkové zvlnění výstupního napětí.

#### 2. Váhový D/A převodník (s váhovými rezistory)
- Jednotlivé datové bity ($D_0, D_1, D_2, \dots, D_{n-1}$) spínají referenční napětí přes **váhové rezistory**, jejichž hodnoty jsou odstupňovány v mocninách dvojky ($R, 2R, 4R, 8R, \dots, 2^{n-1}R$).
- Proudy z jednotlivých větví jsou úměrné binární váze příslušného bitu a sčítají se v uzlu (buď přes společný rezistor $R$, nebo přesněji na invertujícím vstupu **sčítacího operačního zesilovače**).

```text
  4bitový váhový D/A převodník (se sčítacím operačním zesilovačem):

  D_3 (MSB) o---[  R ]---+           +-----[ R_zp ]-----+
                         |           |                  |
  D_2       o---[ 2R ]---+           |    |\            |
                         +-----------+----|-\           |
  D_1       o---[ 4R ]---+                |  >----------+---o U_výst
                         |           +----|+/
  D_0 (LSB) o---[ 8R ]---+           |    |/
                                    GND
```

- Výstupní napětí pro $n$-bitové číslo $D = \sum_{i=0}^{n-1} b_i \cdot 2^i$:

$$U_{\text{výst}} = -U_{\text{ref}} \cdot R_{\text{zp}} \left( \frac{b_{n-1}}{R} + \frac{b_{n-2}}{2R} + \frac{b_{n-3}}{4R} + \dots + \frac{b_0}{2^{n-1}R} \right)$$

- **Výhody:** Velmi rychlý převod, snadný princip.
- **Nevýhody:** Pro větší počet bitů je nutný **obrovský rozsah hodnot přesných rezistorů** (např. pro 12 bitů je poměr největšího a nejmenšího odporu $2^{11} = 2048 : 1$). V integrovaných obvodech je téměř nemožné vyrobit tak rozdílné odpory se stejnou teplotní stabilitou a tolerancí pod $\frac{1}{2}\text{ LSB}$. Proto se používá jen do cca 4–6 bitů.

#### 3. D/A převodník s odporovou sítí R–2R (příčkový)
- Odstraňuje hlavní nevýhodu váhového převodníku tím, že využívá **pouze dvě hodnoty odporů – $R$ a $2R$** zapojené do opakující se příčkové (žebříčkové) sítě.
- V každém uzlu příčky se proud díky shodné vstupní impedanci větví vždy dělí přesně na polovinu ($I/2, I/4, I/8, \dots$), čímž automaticky vznikají binární váhy bitů.

```text
  4bitový příčkový D/A převodník R–2R:

                                                                    +-----[ R_zp ]-----+
                                                                    |                  |
  GND---[ 2R ]----+-----[ R ]-----+-----[ R ]-----+-----[ R ]-------+------|\          |
                  |               |               |               |        |-\         |
                [2R]            [2R]            [2R]            [2R]       |  >--------+--o U_výst
                  |               |               |               |    +---|+/
                o/ o            o/ o            o/ o            o/ o   |   |/
                |  |            |  |            |  |            |  |  GND
               D_0             D_1             D_2             D_3
              (LSB)                                           (MSB)

  (přepínače D_0..D_3 přepínají příslušnou větev 2R mezi U_ref pro log. 1 a GND pro log. 0)
```
- **Výhody oproti váhovému převodníku:**
  - Pouze dvě hodnoty odporů ($R$ a $2R$) – snadná výroba s extrémní přesností poměru na integrovaném čipu (rezistor $2R$ lze složit ze dvou shodných rezistorů $R$ v sérii).
  - Shodné teplotní závislosti všech rezistorů.
  - Konstantní výstupní impedance sítě a velmi vysoká rychlost převodu (používá se v rychlých DAC, např. RAMDAC v grafických kartách, i jako vnitřní DAC v aproximačních ADC).

---

## 3. Základní parametry převodníků

| Parametr | Symbol / Vztah | Popis a význam |
| :--- | :---: | :--- |
| **Rozlišení** | $n$ [bit] | Počet bitů digitálního slova. Určuje počet kvantizačních hladin $N = 2^n$ (např. 8 bitů = 256 úrovní, 12 bitů = 4096, 16 bitů = 65 536). |
| **Kvantizační krok (1 LSB)** | $q = \dfrac{U_{\text{ref}}}{2^n}$ | Nejmenší změna analogového napětí, kterou převodník dokáže rozlišit (např. pro $U_{\text{ref}} = 5\text{ V}$ a $n = 10\text{ bitů}$ je $q \approx 4{,}88\text{ mV}$). |
| **Kvantizační chyba** | $\Delta_q = \pm \dfrac{q}{2} = \pm \dfrac{1}{2}\text{ LSB}$ | Principiální chyba zaokrouhlení analogové hodnoty na nejbližší kvantizační úroveň (u ideálního převodníku). |
| **Doba převodu / Vzorkovací kmitočet** | $t_p$ [s], $f_{\text{vz}}$ [SPS / Hz] | Čas potřebný k jednomu převodu (u DAC doba ustálení – *settling time*), resp. maximální počet vzorků za sekundu (SPS – *Samples Per Second*). |
| **Diferenciální nelinearita (DNL)** | [LSB] | Maximální odchylka šířky skutečného kvantizačního kroku od ideální šířky $1\text{ LSB}$. Pokud $\text{DNL} \le -1\text{ LSB}$, dochází ke ztrátě kódů (*missing codes*) nebo ztrátě monotónnosti. |
| **Integrální nelinearita (INL)** | [LSB] | Maximální odchylka skutečné převodní charakteristiky od ideální přímky (po odstranění chyby nuly a zesílení). |
| **Chyba nuly (Offset) a zesílení (Gain)** | [LSB] nebo [%] | Posunutí převodní charakteristiky u nuly (offset) a odchylka její směrnice na horním konci rozsahu (gain error) – lze kompenzovat kalibrací. |
| **Odstup signálu od šumu (SNR)** | $\text{SNR} \approx 6{,}02\,n + 1{,}76\text{ dB}$ | Teoretický dynamický rozsah ideálního $n$-bitového převodníku (pro 16bitové CD audio cca $98\text{ dB}$). |

---

## 4. Přehledové srovnání typů ADC

| Typ ADC | Typické rozlišení | Rychlost převodu | Výhody | Nevýhody | Typické použití |
| :--- | :---: | :---: | :--- | :--- | :--- |
| **Paralelní (Flash)** | 6–10 bitů | $1\text{–}100\text{ ns}$ (nejrychlejší) | Okamžitý převod (1 takt) | $2^n - 1$ komparátorů, vysoká spotřeba a cena | Digitální osciloskopy, radar, video |
| **Aproximační (SAR)** | 8–16 bitů | $0{,}5\text{–}20\text{ }\mu\text{s}$ | Výborný poměr rychlost / přesnost / cena | Nutný obvod S&H, střední citlivost na rušení | Mikrokontroléry, měřicí karty, řídicí systémy |
| **Integrační (Dual-Slope)** | 12–20 bitů | $10\text{–}200\text{ ms}$ (pomalý) | Vysoká přesnost, potlačení síťového brumu 50 Hz | Velmi malá rychlost převodu | Digitální multimetry, váhy, pomalá měření |
| **Sigma-Delta ($\Sigma\Delta$)** | 16–24 bitů | $10\text{ }\mu\text{s}\text{–}10\text{ ms}$ | Extrémní rozlišení, jednoduchý vstupní filtr | Latence digitálního filtru | Zvukové karty, audio, přesné senzory |
