# 19. Elektronický nízkofrekvenční zesilovač

> **Téma:** Elektronický nízkofrekvenční zesilovač – signálový, výkonový, korekční

**Nízkofrekvenční (NF) zesilovač** je elektronický obvod určený k zesilování elektrických signálů ve slyšitelném (akustickém) kmitočtovém pásmu – pro kvalitní reprodukci (Hi-Fi) typicky **$20\text{ Hz}$ až $20\text{ kHz}$** (pro řeč a telefonii postačuje cca $300\text{ Hz}$ až $3{,}4\text{ kHz}$).

Jednostupňový tranzistorový zesilovač nestačí k dosažení potřebného celkového zesílení, kmitočtové korekce ani výstupního výkonu pro reproduktor. Kompletní nízkofrekvenční zesilovač se proto skládá z kaskády specializovaných funkčních bloků: **signálového předzesilovače**, **korekčního zesilovače** a **výkonového (koncového) zesilovače**.

```mermaid
flowchart LR
    A["Zdroj signálu<br/>(mikrofon, gramofon,<br/>CD, linkový vstup)"] --> B["Signálový zesilovač<br/>(předzesilovač)<br/>mV → ~1 V"]
    B --> C["Korekční zesilovač<br/>(basy, výšky, ekvalizér,<br/>RIAA, Loudness)"]
    C --> D["Regulace hlasitosti<br/>a vyvážení (Balance)"]
    D --> E["Výkonový (koncový)<br/>zesilovač<br/>(třída A / AB / D)"]
    E --> F["Reproduktor<br/>(4 Ω / 8 Ω)"]
```

---

## 1. Signálové NF zesilovače (předzesilovače)

Úkolem **signálového zesilovače (předzesilovače)** je věrně zesílit velmi slabé napěťové signály ze zdrojů (dynamický či kondenzátorový mikrofon: $0{,}2$–$10\text{ mV}$, magnetodynamická gramofonová přenoska: $2$–$5\text{ mV}$, magnetofonová hlava) na normalizovanou **linkovou úroveň** (typicky $0{,}5$ až $1\text{ V}_{\text{ef}}$) a zajistit vhodné **impedanční přizpůsobení**.

### Požadavky na signálový předzesilovač
- **Minimální vlastní šum (nízkošumový návrh):** protože šum prvního stupně se zesiluje všemi následujícími stupni, rozhoduje vstupní stupeň o celkovém odstupu signálu od šumu ($S/N$). Používají se speciální nízkošumové tranzistory (např. `BC550C`, `2SC2240`, nízkošumové JFETy) nebo audio operační zesilovače (`NE5532`, `OPA2134`) s malým klidovým kolektorovým proudem ($I_C \approx 0{,}1$–$1\text{ mA}$) a kovovrstvými rezistory.
- **Vysoká vstupní impedance** (typicky $10\text{ k}\Omega$ až $1\text{ M}\Omega$, u mikrofonů $1$–$2\text{ k}\Omega$, u MM přenosek přesně $47\text{ k}\Omega$), aby předzesilovač nezatěžoval zdroj signálu.
- **Nízká výstupní impedance** (desítky až stovky $\Omega$) pro bezproblémové vybuzení dalších stupňů a potlačení vlivu kapacity propojovacích kabelů.
- **Velká přebuditelnost a lineární přenosová charakteristika** (minimální harmonické zkreslení THD).

### Vícestupňový zesilovač – celkové zesílení a šířka pásma
U kaskády $n$ stupňů se celkový činitel napěťového zesílení rovná **součinu** zesílení jednotlivých stupňů (při započítání vzájemného zatěžování), v decibelech se zisky **sčítají**:

$$
A_{\text{celk}} = A_1 \cdot A_2 \cdots A_n, \qquad G_{\text{celk}} = G_1 + G_2 + \dots + G_n\;[\text{dB}]
$$

Při řazení více stupňů za sebe dochází k **zužování celkové šířky přenášeného pásma** (poklesy na okrajích pásma jednotlivých stupňů se sčítají). Pro $n$ shodných stupňů s mezními kmitočty $f_d$ a $f_h$ (pokles o $-3\text{ dB}$) platí:

$$
f_{h,\text{celk}} = f_h \cdot \sqrt{2^{1/n} - 1}, \qquad f_{d,\text{celk}} = \frac{f_d}{\sqrt{2^{1/n} - 1}}
$$

### Druhy vazeb mezi zesilovacími stupni
Vazební člen přenáší střídavý užitečný signál z výstupu předchozího stupně na vstup následujícího stupně a řeší stejnosměrné oddělení a impedanční přizpůsobení:

1. **Kapacitní (RC) vazba:** mezi výstup předchozího a vstup následujícího stupně je zapojen vazební kondenzátor $C_v$. Stejnosměrné pracovní body stupňů jsou na sobě nezávislé, ale kondenzátor tvoří horní propust a nepropustí stejnosměrnou složku ani velmi nízké kmitočty.
2. **Přímá (galvanická) vazba:** výstup jednoho stupně je připojen přímo na vstup dalšího bez kondenzátoru. Přenáší signály od **$0\text{ Hz}$** (stejnosměrné zesilovače, operační zesilovače, moderní integrované i diskrétní Hi-Fi zesilovače se symetrickým napájením $\pm U_{CC}$). Vyžaduje důslednou teplotní stabilizaci a zápornou zpětnou vazbu, protože teplotní drift 1. stupně se zesiluje dalšími stupni.
3. **Transformátorová (indukční) vazba:** umožňuje dokonalé **impedanční přizpůsobení** (transformace impedance s kvadrátem převodu $p^2 = (N_1/N_2)^2$) a galvanické oddělení (např. symetrické studiové mikrofonní vstupy, elektronkové zesilovače). Nevýhodou jsou rozměry, cena a omezené kmitočtové pásmo.
4. **Optická vazba (optočlen):** dokonalé galvanické oddělení obvodů na rozdílných potenciálech (měřicí technika, zpětná vazba spínaných zdrojů); pro vysoce lineární audio se běžně nepoužívá.

| Druh vazby | Přenáší DC ($0\text{ Hz}$) | Odděluje DC pracovní body | Impedanční přizpůsobení | Výhody / nevýhody |
| :--- | :---: | :---: | :---: | :--- |
| **RC (kapacitní)** | Ne | Ano | Ne | Levná, jednoduchá; omezuje dolní mezní kmitočet $f_d$ |
| **Přímá (galvanická)** | **Ano** | Ne | Ne | Vhodná pro IO a OZ, bez fázového zkreslení na basech; citlivá na drift |
| **Transformátorová** | Ne | Ano (i galvanicky) | **Ano** | Výborné přizpůsobení a potlačení brumu; velká, těžká, drahá |
| **Optická (optočlen)** | Ano | Ano (galvanické oddělení) | — | Vysoká izolační pevnost; omezená linearita |

### Diferenciální zesilovač a Darlingtonovo zapojení
- **Diferenciální (rozdílový) zesilovač:** symetrická dvojice shodných tranzistorů $T_1, T_2$ se spojenými emitory napájenými ze zdroje konstantního proudu $I_0$. Je standardním vstupním stupněm operačních i výkonových NF zesilovačů. Silně zesiluje **rozdílový signál** ($u_d = u_1 - u_2$, zesílení $A_d$) a potlačuje **soufázové rušení** a teplotní drift ($u_c = \frac{u_1 + u_2}{2}$, zesílení $A_c \ll 1$). Kvalitu vyjadřuje činitel potlačení soufázového signálu:
  $$
  \mathrm{CMRR} = 20 \cdot \log\left|\frac{A_d}{A_c}\right|\;[\text{dB}]
  $$
- **Darlingtonovo zapojení:** kaskádní spojení dvou tranzistorů téže polarity (emitor 1. na bázi 2., spojené kolektory). Výsledný proudový zesilovací činitel je přibližně součinem obou ($h_{21E,\text{celk}} \approx h_{21E1} \cdot h_{21E2} \sim 1\,000$–$10\,000$), má vysoký vstupní odpor, ale dvojnásobné napětí $U_{BE} \approx 1{,}4\text{ V}$.

---

## 2. Korekční zesilovače

Zatímco ideální signálový zesilovač má v celém pásmu $20\text{ Hz}$–$20\text{ kHz}$ dokonale rovnou (plochou) kmitočtovou charakteristiku, **korekční zesilovač** má kmitočtovou charakteristiku **záměrně tvarovanou**.

**Důvody použití kmitočtových korekcí:**
1. **Vlastnosti lidského sluchu:** citlivost lidského ucha není pro všechny kmitočty stejná – při tichém poslechu ucho výrazně méně vnímá hluboké basy a nejvyšší výšky (*Fletcherovy–Munsonovy křivky stejné hlasitosti*).
2. **Kompenzace akustiky místnosti a reproduktorů** (tlumení nebo zdůraznění určitých kmitočtových pásem podle osobního vkusu či vlastností místnosti).
3. **Technická nutnost záznamových médií:** při záznamu na gramofonovou desku nebo magnetofonový pásek se signál předem kmitočtově upravuje (*preemfáze*) a při přehrávání se přesně inverzní charakteristikou vrací do původního tvaru (*deemfáze*).

### A. Regulátory barvy tónu (basy a výšky) – Baxandallův obvod

Nejrozšířenějším obvodem pro nezávislou plynulou regulaci **hloubek (basů)** a **výšek** (typicky v rozsahu $\pm 12$ až $\pm 15\text{ dB}$ kolem zlomového kmitočtu $1\text{ kHz}$) je **Baxandallův korektor** (vynalezen roku 1952):

1. **Pasivní korektor (bez zpětné vazby):** skládá se pouze z RC sítě a dvou lineárních potenciometrů. Je jednoduchý a bez vlastního šumu, ale v nulové (rovné) poloze vnáší **velký vložný útlum** (typicky $-20\text{ dB}$, tj. zeslabí signál $10\times$), který musí dohnat následující zesilovací stupeň.
2. **Aktivní (zpětnovazební) Baxandallův korektor:** kmitočtově závislá RC síť s potenciometry pro basy ($P_1$) a výšky ($P_2$) je zapojena přímo v **záporné zpětné vazbě invertujícího operačního zesilovače** (příp. tranzistorového stupně):
   - Ve střední poloze potenciometrů jsou poměry vstupní a zpětnovazební impedance shodné pro všechny kmitočty $\implies$ zesílení je rovné **$A_u = -1$ ($0\text{ dB}$)** bez vložného útlumu a bez vzájemného ovlivňování regulace basů a výšek.
   - Posunutím jezdce potenciometru **basů** k výstupu OZ se zvětšuje zpětnovazební impedance pro nízké kmitočty (hloubky se **zdvihají**); posunutím ke vstupu se basy **tlumí**.
   - Obdobně potenciometr **výšek** (připojený přes malé vazební kondenzátory propouštějící jen vysoké kmitočty) mění poměr impedancí pro vysoké kmitočty nad $1\text{ kHz}$.

```
                         ┌────── C1 ──────┐
                         │                │
                    ┌───R2───[ P1 basy ]──R3───┐
                    │            ▲             │
                    │            │             │
u_vst ─── R1 ───────┼─────── C2 ─┘             │
                    │                          ├───┬───► u_výst
                    ├─── C3 ─[ P2 výšky ]─ C4 ─┘   │
                    │            ▲                 │
                    │            │        ┌───┐    │
                    │            └───────┤ -  │    │
                    │                    │ OZ ├────┘
                    └────────────────────┤ +  │
                                    GND──┴────┘
```
*(Zjednodušený princip aktivního Baxandallova korektoru s OZ – v reálném zapojení se používají přesné poměry odporů a kapacit pro nulový zisk ve střední poloze.)*

### B. Ekvalizéry (grafický a parametrický)
Pokud nestačí pouhá dvoupásmová regulace basů a výšek (příp. třípásmová basy–středy–výšky), používá se **ekvalizér**:
- **Grafický ekvalizér:** rozděluje slyšitelné pásmo na $5$, $10$ (oktávový) až $31$ (třetinooktávový) pevných kmitočtových pásem pomocí sady aktivních pásmových propustí (často realizovaných gyrátory nebo filtry s OZ). Každé pásmo má samostatný posuvný potenciometr – vzájemná poloha tahových jezdců přímo „graficky“ znázorňuje výslednou kmitočtovou charakteristiku.
- **Parametrický ekvalizér:** umožňuje u každého korekčního pásma nezávisle nastavit **tři parametry**:
  1. střední kmitočet $f_0$,
  2. šířku pásma (činitel jakosti $Q$),
  3. velikost zdvihu nebo útlumu (v dB).
  Používá se v profesionálních mixážních pultech a nahrávacích studiích k přesnému potlačení akustické zpětné vazby nebo rezonancí místnosti.

### C. Fyziologická regulace hlasitosti (*Loudness*)
Při tichém poslechu ztrácí lidské ucho citlivost na nízké (a částečně i nejvyšší) kmitočty, takže hudba zní „ploše“ bez basů. **Fyziologická regulace hlasitosti** tento jev kompenzuje:
- Používá logaritmický potenciometr hlasitosti opatřený **pevnou odbočkou** (obvykle v $1/3$ až $1/2$ dráhy), ke které je připojen kmitočtově závislý **RC obvod**.
- Při **nízké hlasitosti** (jezdec pod odbočkou) RC člen částečně svádí střední kmitočty k zemi, čímž relativně **zvýrazňuje hloubky** (a u některých zapojení i výšky).
- Při **vysoké hlasitosti** (jezdec u horního konce potenciometru) se vliv RC odbočky vyřazuje a kmitočtová charakteristika je rovná. Funkci lze obvykle vypnout přepínačem *Loudness* / *Direct*.

### D. Gramofonový předzesilovač s korekcí RIAA
Při záznamu zvuku na vinylovou gramofonovou desku nelze zaznamenat všechny kmitočty se stejnou amplitudou výchylky rydla:
- Hluboké basy by měly příliš široký rozkmit drážky (na desku by se vešlo jen málo záznamu a jehla by vyskakovala).
- Vysoké kmitočty by měly naopak extrémně malý rozkmit a utopily by se v mechanickém šumu povrchu vinylu.

Proto se při výrobě desky signál záměrně upraví (**preemfáze**) – basy se zeslabí a výšky zesílí. Při přehrávání z magnetodynamické přenosky (MM / MC) musí **korekční předzesilovač RIAA** provést přesně opačnou úpravu (**deemfázi**), kterou definuje norma RIAA pomocí **tří časových konstant** (realizovaných přesnými RC členy ve zpětné vazbě OZ):

| Časová konstanta $\tau = R \cdot C$ | Zlomový kmitočet $f = \frac{1}{2\pi\tau}$ | Význam v křivce RIAA |
| :---: | :---: | :--- |
| **$3\,180\,\mu\text{s}$** | **$50{,}05\text{ Hz}$** | Dolní omezení zdvihu basů (pod $50\text{ Hz}$ se zdvih ustálí na $+20\text{ dB}$ oproti $1\text{ kHz}$) |
| **$318\,\mu\text{s}$** | **$500{,}5\text{ Hz}$** | Přechod mezi zdvihem basů a rovným středovým úsekem ($1\text{ kHz} = 0\text{ dB}$) |
| **$75\,\mu\text{s}$** | **$2\,122\text{ Hz}$** | Začátek poklesu výšek se strmostí $-20\text{ dB/dekádu}$ (na $20\text{ kHz}$ útlum $-20\text{ dB}$) |

Celkový rozdíl zesílení RIAA korektoru mezi $20\text{ Hz}$ a $20\text{ kHz}$ tak činí téměř **$40\text{ dB}$** ($100\times$ v napětí).

---

## 3. Výkonové (koncové) nízkofrekvenční zesilovače

Úkolem **výkonového (koncového) stupně** je dodat požadovaný elektrický výkon (od zlomku wattu u sluchátek po stovky až tisíce wattů u ozvučovacích aparatur) do zátěže s nízkou impedancí (reproduktor typicky $4\,\Omega$ nebo $8\,\Omega$) při malé míře zkreslení a co nejvyšší účinnosti.

### Pracovní třídy výkonových zesilovačů

| Třída | Úhel otevření | Klidový proud | Max. teoretická účinnost | Zkreslení a vlastnosti |
| :---: | :---: | :---: | :---: | :--- |
| **Třída A** | $360^\circ$ (celá perioda) | Velký (trvalý) | $25\,\%$ (odporová zátěž), $50\,\%$ (transformátor) | Minimální zkreslení; velmi nízká účinnost, silně hřeje i bez signálu (drahý Hi-End, předzesilovače) |
| **Třída B** | $180^\circ$ (půlvlna) | Nulový ($0\text{ mA}$) | $78{,}5\,\%$ ($\frac{\pi}{4}$) | Dvojčinný stupeň; vysoká účinnost, ale výrazné **přechodové zkreslení** při průchodu nulou |
| **Třída AB** | $180^\circ$ až $360^\circ$ | Malý ($20$–$100\text{ mA}$) | $50$–$70\,\%$ | **Nejběžnější třída lineárních Hi-Fi zesilovačů** – odstraňuje přechodové zkreslení při dobré účinnosti |
| **Třída D** | Spínaný režim (PWM) | Minimální | **$90$–$95\,\%$** | Výkonové MOSFETy pouze spínají VF signál PWM (stovky kHz), výstupní LC filtr rekonstruuje audio; minimální chlazení (subwoofery, aktivní repro, přenosná technika) |

---

## 4. Dvojčinný komplementární stupeň (Push-Pull) a přechodové zkreslení

Nejčastější zapojení lineárního koncového NF stupně využívá **komplementární dvojici výkonových tranzistorů** (jeden **NPN** a jeden **PNP** se shodnými parametry) v zapojení emitorových sledovačů (SC – napěťové zesílení $\approx 1$, velké proudové zesílení a velmi nízký výstupní odpor) se symetrickým napájením $\pm U_{CC}$ (příp. s nesymetrickým napájením a velkým výstupním vazebním kondenzátorem):

```
                +Ucc
                 │
               ┌─┴─┐
              ╱│ T1│ (NPN)
      ┌───────►│   │
      │       ╲└─┬─┘
      │          ├─── R_E1 ───┐
     D1          │            ├───► Výstup (reproduktor R_z)
  u_in──┤        │            │
     D2          │            │
      │          ├─── R_E2 ───┘
      │       ╱┌─┴─┐
      └───────►│ T2│ (PNP)
              ╲└─┬─┘
                 │
                -Ucc
```

### Princip činnosti
- V **kladné půlvlně** vstupního signálu se otevírá horní tranzistor $T_1$ (NPN) a dodává proud do reproduktoru ze zdroje $+U_{CC}$; tranzistor $T_2$ je uzavřen.
- V **záporné půlvlně** se otevírá dolní tranzistor $T_2$ (PNP) a odvádí proud z reproduktoru do zdroje $-U_{CC}$; tranzistor $T_1$ je uzavřen.

### Přechodové zkreslení a jeho odstranění
Pokud by byly báze $T_1$ a $T_2$ spojeny přímo k sobě (čistá třída B), nevedl by žádný z tranzistorů v rozsahu vstupního napětí $-0{,}7\text{ V} < u_{\text{in}} < +0{,}7\text{ V}$ (prahové napětí přechodů $U_{BE}$). Výstupní signál by měl při každém průchodu nulou „schodek“ (pásmo necitlivosti), což způsobuje nepříjemné **přechodové zkreslení** (zvlášť slyšitelné u tichých pasáží zvuku).

**Odstranění (přechod do třídy AB):**
- Mezi báze obou tranzistorů se vloží stálé předpětí cca $1{,}4\text{ V}$ pomocí **dvou sériově zapojených křemíkových diod** ($D_1, D_2$) nebo nastavitelného **násobiče $U_{BE}$** (pomocný tranzistor s odporovým děličem).
- Tím se oba koncové tranzistory trvale mírně pootevřou na malý klidový proud ($20$–$100\text{ mA}$), takže při průchodu signálu nulou plynule předávají vedení proudu jeden druhému a přechodové zkreslení vymizí.

*(Pozn.: Pro velmi vysoké výkony lze dva koncové stupně zapojit do **můstku – BTL**, kde je reproduktor připojen mezi výstupy dvou protifázově buzených zesilovačů; výstupní napětí je dvojnásobné a teoretický výkon až čtyřnásobný – běžné u autorádií napájených jen $12\text{ V}$.)*

---

## 5. Tepelná stabilizace, chlazení a ochrany koncového stupně

Při velkém výkonu se koncové tranzistory zahřívají. Nárůst teploty snižuje jejich prahové napětí $U_{BE}$ (cca o $-2\text{ mV/K}$), což by bez stabilizace vedlo k lavinovému nárůstu klidového proudu (*tepelný průraz*) a zničení tranzistorů.

### Tepelná stabilizace
1. **Tepelná vazba předpěťového prvku:** předpěťové diody ($D_1, D_2$) nebo tranzistor násobiče $U_{BE}$ se montují **přímo na stejný chladič** jako koncové tranzistory. S rostoucí teplotou chladiče klesá předpětí na diodách/násobiči stejným tempem jako $U_{BE}$ koncových tranzistorů, a klidový proud tak zůstává stabilní.
2. **Emitorové stabilizační rezistory ($R_{E1}, R_{E2}$):** malé výkonové rezistory (typicky $0{,}1$ až $0{,}47\,\Omega$) v emitorech zavádějí lokální proudovou zápornou zpětnou vazbu a současně vyrovnávají proudy při paralelním řazení více koncových tranzistorů.

### Chlazení a tepelný odpor
Ztrátový výkon $P_z$ v polovodičovém přechodu se musí odvést do okolí tak, aby teplota přechodu $T_j$ nepřekročila dovolenou mez $T_{j\max}$ (u křemíku obvykle $150\,^\circ\text{C}$). Odvod tepla se počítá obdobně jako Ohmův zákon pomocí **tepelných odporů $R_{th}$** (v $\text{K/W}$):

$$
T_j = T_a + P_z \cdot (R_{th,jc} + R_{th,cs} + R_{th,sa})
$$

kde:
- $T_a$ je teplota okolního vzduchu,
- $R_{th,jc}$ je vnitřní tepelný odpor přechod–pouzdro (*junction–case*, udává výrobce součástky),
- $R_{th,cs}$ je přechodový tepelný odpor pouzdro–chladič (*case–sink*, zmenšuje se teplovodivou pastou, příp. slídovou či silikonovou izolační podložkou),
- $R_{th,sa}$ je tepelný odpor chladič–okolí (*sink–ambient*, závisí na ploše, tvaru a barvě chladiče a přirozeném či nuceném proudění vzduchu ventilátorem).

### Ochrany výkonových NF zesilovačů
- **Ochrana proti stejnosměrnému napětí na výstupu (DC ochrana):** při průrazu koncového tranzistoru by se plné napájecí napětí $\pm U_{CC}$ dostalo do reproduktoru a spálilo jeho cívku – obvod okamžitě rozpojí výstupní relé.
- **Zpožděné připojení reproduktorů (*Soft-start* / *Anti-thump*):** relé připojí reproduktory až $2$–$5\text{ s}$ po zapnutí, čímž potlačí lupnutí z nabíjení vazebních a filtračních kondenzátorů.
- **Nadproudová / zkratová a tepelná ochrana:** omezuje výstupní proud při zkratu na svorkách a odpojí zesilovač při přehřátí chladiče.
