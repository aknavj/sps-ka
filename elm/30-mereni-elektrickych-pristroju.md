# 30. Měření elektrických přístrojů

> **Téma:** Zkoušky a měření spínačů (přechodový a izolační odpor, izolační pevnost, rázové vlny $1{,}2/50\,\mu\text{s}$ a $8/20\,\mu\text{s}$, oteplovací zkouška, zkratová odolnost, vypínací schopnost), pojistky (charakteristiky gG/aM, tavný integrál $I^2t$), jističe (tepelná a elektromagnetická spoušť, charakteristiky B/C/D, životnost) a proudové chrániče (RCD).

## 1. Spínače (vypínače, stykače, odpojovače)

U elektrických spínacích přístrojů se v rámci typových, kusových i revizních zkoušek ověřují jejich elektrické, tepelné, dielektrické a mechanické vlastnosti.

### a) Přechodový odpor kontaktů a izolační odpor

- **Přechodový odpor sepnutých kontaktů $R_p$:**
  - Řádově **$\mu\Omega$ až $\text{m}\Omega$** (u výkonových vypínačů $10\text{--}100\,\mu\Omega$, u malých spínačů a relé jednotky až desítky $\text{m}\Omega$).
  - Měří se **V–A metodou s velkými stejnosměrnými proudy** (typicky $10\text{--}100\,\text{A}$, čtyřvodičové / Kelvinovo připojení nebo mikroohmmetr / Thomsonův můstek), aby se prorazily případné povrchové oxidové vrstvy a vyloučil se odpor přívodů.
- **Izolační odpor ve vypnutém stavu $R_{\text{iz}}$:**
  - Měří se mezi přívodními a odvodními kontakty (přes otevřenou dráhu), mezi póly navzájem a mezi živými částmi a kostrou.
  - Hodnoty v řádu **$\text{M}\Omega$ až $\text{G}\Omega$**.
  - Měří se stejnosměrným napětím **min. $100\,\text{V}$** (podle normy obvykle **$500\,\text{V}$** u NN přístrojů, **$1000\,\text{V}$ až $5000\,\text{V}$** u VN přístrojů) pomocí megaohmmetru nebo V–A metodou s mikroampérmetrem.

### b) Izolační (elektrická) pevnost a rázová zkouška

**Izolační pevnost** je schopnost izolace odolat definovanému zkušebnímu napětí bez průrazu nebo přeskoku.

- **Zkouška přiloženým střídavým napětím ($50\,\text{Hz}$):**
  - Zkušební napětí, které musí vypínač vydržet bez průrazu **alespoň $1\,\text{min}$**.
  - Orientační normový vztah pro přístroje NN (v poznámkách uvedeno pro vyšší napětí):
    $$U_{\text{zk}} = 1\,\text{kV} + 2 U_n \qquad (\text{tj. } 2 U_n + 1000\,\text{V},\ \text{min. } 1500\text{--}2000\,\text{V})$$
    *(Pro přístroje VN jsou zkušební napětí ještě vyšší dle tabulek ČSN EN 62271, např. pro $U_n = 22\,\text{kV}$ je jednominutové napětí $50\,\text{kV}$ ef.)*
- **Rázová zkouška (pro VN, VVN a UVN – simulace úderu blesku a spínacích přepětí):**
  - **Princip generátoru (Marxův rázový generátor):** Nabíjí se kondenzátor $C$ (nebo kaskáda kondenzátorů paralelně) a přes pomocný spínač (kulové jiskřiště) se impulzně přenese náboj do tvarovacího RC obvodu a na testovaný vypínač.
  - Používají se **normalizované rázové vlny** (definované dobou čela $T_1$ a dobou týlu do poklesu na $50\,\%$ maxima $T_2$):
    - **Normalizovaná atmosférická (blesková) rázová vlna napětí $1{,}2 / 50\,\mu\text{s}$:** strmé čelo $T_1 = 1{,}2\,\mu\text{s}$ k vrcholu $U_m$, pozvolný týl klesající na $0{,}5\,U_m$ za $T_2 = 50\,\mu\text{s}$ (pro spínací přepětí VVN se používá vlna $250 / 2500\,\mu\text{s}$).
    - **Normalizovaná rázová vlna proudu $8 / 20\,\mu\text{s}$** (pro svodiče přepětí a proudové zkoušky): čelo $T_1 = 8\,\mu\text{s}$ k vrcholu $I_m$, pokles na polovinu za $T_2 = 20\,\mu\text{s}$.

```text
   Rázová vlna napětí (1,2 / 50 µs)          Rázová vlna proudu (8 / 20 µs)
   u ^                                        i ^
 U_m +   .-.                                I_m +    .-.
     |  /   '-.                                 |   /   '-.
0,5  | /       '-.                         0,5  |  /       '-.
 U_m +/           '-.                       I_m + /           '-.
     |/              '-.                        |/               '-.
   0 +--+-----------+------> t                0 +---+-----------+------> t
       T_1         T_2                             T_1         T_2
     (1,2 µs)    (50 µs)                          (8 µs)     (20 µs)
```

### c) Oteplovací zkouška

- Ověřuje, že při trvalém provozu nedojde k překročení dovoleného oteplení kontaktů, svorek, izolace a ovládacích cívek.
- Provádí se až do ustálení teploty (změna $< 1\,\text{K/h}$):
  - u **hlavních proudových drah** se spínač zatěžuje jmenovitým proudem $I_n$ (příp. $1{,}1\,I_n$),
  - u **ovládacích elektromagnetických cívek** (stykačů, relé) se zkouška provádí při zvýšeném napětí **$U = 110\,\%\,U_n$** (jak uvádějí poznámky).
- Teplota se měří **termočlánky** (na kontaktech a svorkách) a **metodou změny odporu** (u cívek).

### d) Zkratová odolnost

Schopnost sepnutého přístroje přenést zkratový proud bez poškození:
1. **Elektrodynamická (dynamická) odolnost ($I_{\text{dyn}}$ / $I_{\text{pk}}$):** Odolnost proti obrovským mechanickým (elektrodynamickým) silám úměrným čtverci nárazového zkratového proudu ($F \propto i_{\max}^2$) v první půlvlně zkratu (odlétávání kontaktů, deformace přípojnic).
2. **Tepelná odolnost ($I_{\text{th}}$):** Odolnost proti tepelným účinkům zkratového proudu po definovanou dobu (obvykle $1\,\text{s}$ nebo $3\,\text{s}$, $Q \propto I_{\text{th}}^2 \cdot t$) – nesmí dojít ke svaření kontaktů ani zničení izolace.

### e) Zapínací a vypínací schopnost

- **Zapínací schopnost:** Schopnost bezpečně sepnout obvod i při plném zkratovém proudu (bez svaření kontaktů při jejich odskoku).
- **Vypínací schopnost:** Schopnost bezpečně přerušit obvod (uhasit elektrický oblouk) při jmenovitém proudu i při maximálním zkratovém proudu a odolat následnému **zotavenému napětí**. U velkých VN a VVN vypínačů, kde nestačí výkon zkušebny, se používají **syntetické zkušební obvody (Weilův obvod)** – velký zkratový proud dodává zkratový generátor při nízkém napětí a těsně před průchodem proudu nulou se připojí vysokonapěťový rázový obvod simulující zotavené napětí.

---

## 2. Pojistky

**Tavná pojistka** je nejjednodušší a velmi spolehlivý jistící přístroj chránící obvod před nadproudy (přetížením a zkratem) přetavením tavného vodiče (drátku nebo pásku z Cu/Ag v křemenném písku) a uhašením oblouku.

- **Přetížení:** proudy zhruba v rozsahu $1{,}2\text{--}5 \cdot I_n$ (v poznámkách orientačně $2 \cdot I_n$) – přetavení nastává v řádu sekund až desítek minut.
- **Zkrat:** proudy $> 5 \cdot I_n$ (desítky až tisíce násobků $I_n$) – přetavení v řádu milisekund (často ještě před dosažením prvního maxima zkratového proudu → **omezovací účinek pojistky**).

### Vypínací (ampérsekundová) charakteristika pojistky $t = f(I / I_n)$

```text
          t [s] ^
                |  \   \
                |   \   \   2. pomalá pojistka (T / aM)
                |    \   '-.
                |     \     '-.
                |      '-.     '--.
                | 1. rychlá\       '---.
                |  (F / gG) '-.         '----.
                |              '---.          '----.
                +-------------------+------------------> I / I_n
                0     1,25  1,6
```

1. **Křivka 1 – rychlé pojistky:** Přetaví se při stejném násobku nadproudu za kratší čas (ochrana citlivých obvodů, vedení, polovodičů).
2. **Křivka 2 – pomalé (zpožděné) pojistky:** Snášejí krátkodobé proudové špičky bez přetavení (např. záběrné proudy motorů, nabíjení kondenzátorů).

### Kategorie užití tavných pojistek (ČSN EN 60269)

První malé písmeno určuje rozsah vypínání (`g` = celorozsahové: přetížení i zkrat; `a` = částečnorozsahové: pouze zkrat), druhé velké písmeno chráněné zařízení:

| Označení | Název / určení | Chování a použití |
| :---: | :--- | :--- |
| **gG** | Celorozsahové pro všeobecné použití | Jištění vedení a kabelů proti přetížení i zkratu (nejběžnější silnoproudé pojistky). Smluvní netavicí proud $I_{\text{nf}} = 1{,}25\,I_n$, smluvní tavicí proud $I_f = 1{,}6\,I_n$ (do 1 h). |
| **aM** | Částečnorozsahové pro motory | Pomalé, chrání **pouze proti zkratu** (nevybaví záběrným proudem motoru); proti přetížení musí být doplněny tepelným relé (motorovým spouštěčem). |
| **gR / aR** | Ultrarychlé pro polovodiče | Extrémně malý tavný integrál $I^2t$ pro ochranu tyristorů, diod a frekvenčních měničů. |
| **F / T / FF** | Přístrojové (skleněné trubičkové) | `FF` = superrychlá, `F` = rychlá (*flink*), `T` = pomalá (*träge*). |

### Tavný (Jouleův) integrál $I^2t$

Pro posouzení tepelného namáhání chráněného prvku a **selektivity** jištění je klíčový **Jouleův (tavný) integrál** $[\text{A}^2\cdot\text{s}]$:

$$I^2 t = \int_0^{t_v} i^2(\tau)\,d\tau = I^2 t_p + I^2 t_o$$

- **$I^2 t_p$ (předobloukový / tavný integrál):** energie potřebná k roztavení tavného prvku.
- **$I^2 t_o$ (obloukový integrál):** energie uvolněná během hoření a zhášení oblouku.
- Celkový vypínací integrál $I^2 t$ pojistky musí být menší než mezní integrál chráněného kabelu či polovodiče. Pro selektivitu dvou sériových pojistek musí být celkový vypínací $I^2 t$ menší pojistky menší než předobloukový $I^2 t_p$ předřazené větší pojistky.

---

## 3. Jističe

**Jistič** je opakovaně použitelný mechanický spínací a jistící přístroj vybavený dvěma spouštěmi (u běžných instalačních jističů):

1. **Tepelná spoušť (bimetalový pásek):**
   - Ohřívá se průchodem proudu, prohýbá se a s časovým zpožděním mechanicky uvolní vypínací mechanismus.
   - Slouží k ochraně proti **dlouhodobému přetížení** (nepřímo závislá časová charakteristika – čím větší proud, tím kratší doba).
   - **Špatně (pomalu) vypíná zkraty** (kvůli tepelné setrvačnosti).
   - Normované smluvní proudy (pro jističe B, C, D): smluvní nevypínací proud **$1{,}13\,I_n$** (nesmí vypnout do 1 h), smluvní vypínací proud **$1{,}45\,I_n$** (musí vypnout do 1 h).
2. **Elektromagnetická spoušť (cívka s pohyblivým jádrem / kotvou):**
   - Při dosažení prahového zkratového proudu elektromagnet okamžitě vyrazí západku a rozpojí kontakty (vypínací doba $< 10\text{--}20\,\text{ms}$).
   - **Rychle vypíná zkraty** a je prakticky **časově nezávislá**.

### Vypínací charakteristika jističe

```text
          t [s] ^
                |  \   :
                |   \  :   1. tepelná spoušť (bimetal)
                |    \ :      (pásmo tolerance: teplý / studený stav)
                |     \:
                |      |  :
                |      |  :    2. elektromagnetická spoušť
                |      +--+--.    (zkratová, časově nezávislá)
                |            +--------------------
                +------+-----+-----------------------> I / I_n
                0    1,13   3–5 (B) / 5–10 (C) / 10–20 (D)
```

*(Čárkovaně je vyznačeno pásmo tolerance – dolní hranice odpovídá teplému stavu po předchozím zatížení, horní hranice studenému stavu.)*

#### Vypínací charakteristiky instalačních jističů (ČSN EN 60898)

| Charakteristika | Pásmo elektromagnetické (zkratové) spouště | Typické použití |
| :---: | :---: | :--- |
| **B** | $3\,I_n$ až $5\,I_n$ | Světelné a zásuvkové obvody v bytech, kabelová vedení s malými záběrnými proudy. |
| **C** | $5\,I_n$ až $10\,I_n$ | Spotřebiče s vyššími zapínacími proudy (malé motory, zářivkové skupiny, spínané zdroje). |
| **D** | $10\,I_n$ až $20\,I_n$ | Zařízení s velmi vysokými záběrnými proudy (transformátory, velké motory, svářečky). |

### Životnost (elektrická trvanlivost) jističe

Počet bezpečných vypnutí jističe silně klesá s velikostí vypínaného proudu (vlivem opalování kontaktů elektrickým obloukem):

```text
      I (vypínaný proud) ^
                         |
                 I_vn    +---.
                         |    \
                         |     '-.
                         |        '--.
                 I_n     +            '-------------.
                         |
                         +-----------------------------> počet vypnutí
```

- **$I_n$** – jmenovitý proud jističe (při $I_n$ vydrží jistič typicky **$4\,000$ až $10\,000$ elektrických cyklů**, mechanická životnost je $10\,000\text{--}20\,000$ cyklů).
- **$I_{vn}$ ($I_{cn}$ / $I_{cu}$)** – maximální vypínací nadproud / jmenovitá zkratová vypínací schopnost (např. $6\,\text{kA}$ nebo $10\,\text{kA}$): při takto velkém zkratu vydrží jistič pouze **několik málo vypnutí** (typicky $1\text{--}3$ cykly, poté je nutné jej zkontrolovat nebo vyměnit).

---

## 4. Proudové chrániče – RCD (doplnění učiva ELM)

**Proudový chránič (RCD – *Residual Current Device*)** chrání osoby před úrazem elektrickým proudem při dotyku živých i neživých částí a objekty před požárem způsobeným zemním svodovým proudem.

### Princip činnosti

Všechny pracovní vodiče obvodu (u 1f: `L` a `N`; u 3f: `L1, L2, L3` a `N`) procházejí jádrem **součtového proudového transformátoru** (ochranný vodič `PE` chráničem **neprochází**!).
- V bezporuchovém stavu je vektorový součet proudů nulový ($\sum \underline{i} = 0$) → výsledný magnetický tok v jádru je nulový.
- Při poruše izolace nebo dotyku člověka odteče část proudu mimo chránič do země (**reziduální / rozdílový proud $I_\Delta$**) → v jádru vznikne nenulový tok, v sekundárním vinutí se indukuje napětí a **polarizované relé** okamžitě vybaví spínací mechanismus chrániče.

### Rozdělení a typy RCD

- Podle jmenovitého reziduálního proudu $I_{\Delta n}$:
  - **$30\,\text{mA}$** (příp. $10\,\text{mA}$) – doplňková ochrana osob před úrazem (zásuvky, koupelny).
  - **$100\,\text{mA}$ / $300\,\text{mA}$** – ochrana proti požáru a selektivní předřazené chrániče (typ `S`).
- Podle citlivosti na tvar poruchového proudu:
  - **Typ AC** – pouze střídavý sinusový proud.
  - **Typ A** – střídavý i pulzující stejnosměrný proud (spínané zdroje, pračky, elektronika).
  - **Typ F / B** – i pro vyšší frekvence (typ F) a hladký stejnosměrný proud (typ B – fotovoltaika, nabíječky elektromobilů, 3f frekvenční měniče).

### Měření a revizní zkoušky proudových chráničů

Provádějí se speciálním **revizním přístrojem (testerem RCD)** mezi fází za chráničem a vodičem `PE`:
1. **Funkční zkouška testovacím tlačítkem `T`:** Ověřuje mechanickou funkčnost (vytváří umělý rozdílový proud přes vestavěný rezistor).
2. **Zkouška nevybavení při $0{,}5 \cdot I_{\Delta n}$:** Chránič **nesmí** vypnout.
3. **Měření skutečného vybavovacího proudu $I_\Delta$ (rampový test):** Proud se plynule zvyšuje – chránič typu AC musí vybavit v rozmezí **$0{,}5 \cdot I_{\Delta n} < I_\Delta \le 1{,}0 \cdot I_{\Delta n}$** (u typu A pro pulzující proud $0{,}35\text{--}1{,}4\,I_{\Delta n}$).
4. **Měření vybavovacího času $t_A$:**
   - při $1 \times I_{\Delta n}$: musí vypnout nejpozději do **$300\,\text{ms}$** (obvykle vypíná za $15\text{--}40\,\text{ms}$),
   - při $5 \times I_{\Delta n}$: musí vypnout nejpozději do **$40\,\text{ms}$**.
5. **Kontrola dotykového napětí $U_d$:** Přístroj vyhodnotí, zda při $I_{\Delta n}$ nepřekročí dotykové napětí na neživé části dovolenou mez $U_d \le 50\,\text{V}$ (v mokrých prostorech $\le 25\,\text{V}$).

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/30-sken-01.jpg)

![Původní poznámky – strana 2](obrazky/30-sken-02.jpg)
