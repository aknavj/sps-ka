# 16. Spínané zdroje napětí

> **Téma:** Spínané zdroje napětí – střídač, pulzní měnič

**Spínané zdroje napětí** (*SMPS – Switched-Mode Power Supply*) jsou elektronické měniče elektrické energie, ve kterých výkonové polovodičové prvky (tranzistory MOSFET, IGBT, dříve bipolární tranzistory či tyristory) nepracují v lineárním (spojitém) režimu jako proměnný odpor, ale ve **spínacím režimu** – jsou buď zcela **sepnuty** (malý úbytek napětí $U_{DS} \approx 0$, velký proud), nebo zcela **rozepnuty** (nulový proud $I_D = 0$, plné závěrné napětí).

Díky tomu jsou ztráty na spínacím prvku minimální a spínané zdroje dosahují **vysoké účinnosti** ($80$–$96\,\%$) a **malých rozměrů i hmotnosti**. Dnes dominují téměř ve veškeré spotřební, výpočetní i průmyslové elektronice (počítačové zdroje ATX, nabíječky, televizory, LED zdroje, frekvenční měniče, fotovoltaické střídače, záložní zdroje UPS).

---

## 1. Princip a blokové schéma síťového spínaného zdroje (SMPS)

U klasického (lineárního) síťového zdroje se napětí $230\text{ V} / 50\text{ Hz}$ nejprve transformuje těžkým síťovým transformátorem, usměrní, vyfiltruje a poté spojitě stabilizuje (přebytečný výkon se mění v teplo).

**Síťový spínaný zdroj** postupuje opačně:
1. Síťové napětí $230\text{ V} / 50\text{ Hz}$ se přes **vstupní EMI filtr** a ochrany nejprve **přímo usměrní** a vyfiltruje na vysoké stejnosměrné napětí ($U_{DC} \approx 230 \cdot \sqrt{2} \approx 325\text{ V}$).
2. Výkonový spínač (nebo střídač) toto stejnosměrné napětí **rozseká vysokou spínací frekvencí** (typicky $20\text{ kHz}$ až $500\text{ kHz}$, u moderních GaN/SiC zdrojů až přes $1\text{ MHz}$).
3. Vysokofrekvenční střídavý / pulzní průběh se přenese přes **malý VF feritový transformátor**, který upraví napětí a zajistí **galvanické oddělení** od sítě. Protože přenášený výkon transformátoru roste s frekvencí, má VF transformátor jen zlomek rozměrů a hmotnosti síťového $50\text{ Hz}$ transformátoru.
4. Na sekundární straně se VF napětí usměrní **rychlými diodami** (Schottkyho nebo *Ultra-Fast*, příp. synchronním usměrněním pomocí MOSFETů) a vyhladí **LC filtrem**.
5. Stabilizace výstupního napětí probíhá **zpětnou vazbou přes optočlen** (kvůli zachování galvanického oddělení), která řídí střídu spínání v řídicím obvodu (**PWM** – pulsně šířková modulace).

### Blokové schéma síťového spínaného zdroje

```mermaid
flowchart LR
    A["Síť 230 V / 50 Hz"] --> B["EMI filtr<br/>+ pojistka / NTC"]
    B --> C["Síťový usměrňovač<br/>+ filtr (325 V DC)<br/>(+ obvod PFC)"]
    C --> D["VF spínač /<br/>střídač (MOSFET)"]
    D --> E["VF feritový<br/>transformátor"]
    E --> F["Rychlý usměrňovač<br/>(Schottky) + LC filtr"]
    F --> G["Výstup DC"]
    F -.-> H["Snímání napětí<br/>(TL431) + optočlen"]
    H -.-> I["Řídicí obvod<br/>(PWM kontrolér)"]
    I -.-> D
```

---

## 2. Pulzní měniče (DC/DC měniče)

**Pulzní měnič** (DC/DC měnič) přeměňuje stejnosměrné napětí jedné úrovně na stejnosměrné napětí jiné úrovně (nižší, vyšší nebo opačné polarity) s využitím akumulačních prvků (tlumivka $L$, kondenzátor $C$, případně VF transformátor) a polovodičového spínače.

### Řízení pulzních měničů (PWM a PFM)
Výstupní napětí se nejčastěji reguluje **pulsně šířkovou modulací (PWM)** při konstantní spínací frekvenci $f_s = \frac{1}{T}$ změnou **činitele plnění (střídy) $D$**:

$$
D = \frac{t_{\text{on}}}{T} = \frac{t_{\text{on}}}{t_{\text{on}} + t_{\text{off}}} \qquad (0 < D < 1)
$$

kde $t_{\text{on}}$ je doba sepnutí spínače a $T$ je perioda spínání. Při malém zatížení mohou některé kontroléry přecházet do **frekvenční modulace (PFM)** nebo vynechávání pulzů (*burst mode*) pro snížení spínacích ztrát.

Podle průběhu proudu tlumivkou rozlišujeme:
- **Režim spojitého proudu (CCM – *Continuous Conduction Mode*):** proud tlumivkou během periody nikdy neklesne na nulu (vhodné pro větší výkony, menší zvlnění proudu).
- **Režim nespojitého proudu (DCM – *Discontinuous Conduction Mode*):** proud tlumivkou před koncem periody klesne na nulu (menší tlumivka, přirozené vypínání diody při nulovém proudu).

---

### A. Galvanicky neoddělené pulzní měniče (s tlumivkou)

#### 1. Snižující měnič (*Buck*, step-down)
Vytváří výstupní napětí **nižší**, než je vstupní ($U_{\text{výst}} < U_{\text{vst}}$), se stejnou polaritou.

```
         S (MOSFET)          L
+U_vst ────/ ──────┬──────/\/\/\──────┬──── +U_výst
                   │                  │
                  ─── D (nulová)     ═╪═ C   R_z
                  ╱▲╲                 │      │
GND ───────────────┴──────────────────┴──────┴──── GND
```

- **Sepnutý spínač ($t_{\text{on}}$):** dioda $D$ je závěrně polarizována, proud ze zdroje teče přes spínač $S$ a tlumivku $L$ do zátěže a kondenzátoru $C$. V magnetickém poli tlumivky se akumuluje energie.
- **Rozepnutý spínač ($t_{\text{off}}$):** tlumivka si snaží udržet stejný směr proudu, indukované napětí na ní změní polaritu, čímž otevře nulovou diodu $D$ a energie z tlumivky napájí zátěž a dobíjí kondenzátor $C$.
- **Převodní vztah (v režimu CCM):**
  $$
  U_{\text{výst}} = D \cdot U_{\text{vst}}
  $$
- **Použití:** lokální napájení procesorů (VRM na základních deskách PC – z $12\text{ V}$ na $1{,}2\text{ V}$), mikrokontroléry, autozapalovačové USB nabíječky. *(Pozn.: Nahrazením nulové diody druhým MOSFETem vzniká tzv. **synchronní Buck měnič** s ještě vyšší účinností.)*

#### 2. Zvyšující měnič (*Boost*, step-up)
Vytváří výstupní napětí **vyšší**, než je vstupní ($U_{\text{výst}} > U_{\text{vst}}$), se stejnou polaritou.

```
              L              D
+U_vst ────/\/\/\───┬───────►|────────┬──── +U_výst
                    │                 │
                    / S              ═╪═ C   R_z
                    │                 │      │
GND ────────────────┴─────────────────┴──────┴──── GND
```

- **Sepnutý spínač ($t_{\text{on}}$):** tlumivka $L$ je připojena přímo na vstupní zdroj $U_{\text{vst}}$, proud v ní lineárně roste a hromadí se magnetická energie. Dioda $D$ je uzavřena, zátěž napájí kondenzátor $C$.
- **Rozepnutý spínač ($t_{\text{off}}$):** tlumivka vyvolá napěťový impuls, který se **sečte** se vstupním napětím $U_{\text{vst}}$ a přes diodu $D$ nabije výstupní kondenzátor $C$ na napětí vyšší než $U_{\text{vst}}$.
- **Převodní vztah (v režimu CCM):**
  $$
  U_{\text{výst}} = \frac{U_{\text{vst}}}{1 - D}
  $$
- **Použití:** powerbanky (z $3{,}7\text{ V}$ Li-Ion na $5\text{ V}$ USB), napájení bílých LED z jednoho článku, **aktivní obvody PFC** (zvyšují usměrněné síťové napětí na cca $380$–$400\text{ V}$ DC).

#### 3. Snižující-zvyšující / invertující měnič (*Buck-Boost*)
Dokáže napětí snižovat ($D < 0{,}5$) i zvyšovat ($D > 0{,}5$), základní zapojení přitom **obrací polaritu** výstupního napětí oproti vstupu.
- Při sepnutí spínače se nabíjí tlumivka připojená k zemi; při rozepnutí se energie tlumivky vybíjí přes obráceně zapojenou diodu do výstupního kondenzátoru se zápornou polaritou.
- **Převodní vztah (v režimu CCM):**
  $$
  U_{\text{výst}} = -U_{\text{vst}} \cdot \frac{D}{1 - D}
  $$
- **Použití:** bateriová zařízení (napětí baterie kolísá nad i pod požadovaným výstupem), tvorba záporného napájecího napětí pro operační zesilovače. *(Pro neinvertující variantu se používá topologie **SEPIC** nebo **Čukův měnič**.)*

---

### B. Galvanicky oddělené pulzní měniče (s VF transformátorem)

Pokud je vyžadováno bezpečné oddělení výstupu od vstupu (síťové zdroje, průmyslové měniče), nahrazuje se tlumivka VF transformátorem s převodem $n = N_2 / N_1$:

| Topologie | Princip přenosu energie | Počet spínačů | Typický výkon | Typické použití |
| :--- | :--- | :---: | :---: | :--- |
| **Blokující (*Flyback*)** | Odvozen z Buck-Boost; transformátor se vzduchovou mezerou slouží jako akumulační tlumivka – při $t_{\text{on}}$ energii ukládá do jádra, při $t_{\text{off}}$ ji předává do sekundáru | 1 | do $100$–$150\text{ W}$ | Nabíječky telefonů a notebooků, adaptéry, pohotovostní (Standby) zdroje |
| **Propustný (*Forward*)** | Odvozen z Buck; energie se přenáší na sekundár přímo během sepnutí spínače $t_{\text{on}}$ (nutné odmagnetovací vinutí a výstupní tlumivka) | 1 (nebo 2) | $100$–$400\text{ W}$ | Menší počítačové a průmyslové zdroje, LED zdroje |
| **Dvojčinný (*Push-Pull*)** | Transformátor s vyvedeným středem primáru; dva spínače magnetují jádro střídavě v obou směrech (lepší využití jádra) | 2 | $200$–$1\,000\text{ W}$ | Nízkonapěťové měniče z akumulátorů ($12/24\text{ V}$ DC na $230\text{ V}$ AC – auto/UPS) |
| **Polomůstkový (*Half-Bridge*)** | Dva spínače v sérii + kapacitní dělič napájecího napětí; na primáru je střídavě $\pm U_{DC}/2$ | 2 | $250$–$1\,000\text{ W}$ | Klasické PC zdroje ATX, televizory, audio zesilovače |
| **Plnomůstkový (*Full-Bridge*)** | Čtyři spínače v H-můstku; na primáru je plné střídavé napětí $\pm U_{DC}$ | 4 | $> 500\text{ W}$ až desítky kW | Serverové zdroje, svařovací invertory, průmyslové zdroje |

---

## 3. Střídače (invertory – měniče DC/AC)

**Střídač (invertor)** je výkonový elektronický měnič, který přeměňuje **stejnosměrné napětí (DC) na střídavé napětí (AC)** požadovaného kmitočtu a amplitudy. Střídač je nejen jádrem každého síťového spínaného zdroje (vysokofrekvenční střídač před VF transformátorem), ale také samostatným zařízením v energetice, pohonech a záložních zdrojích.

### Rozdělení střídačů
- **Podle počtu fází:** jednofázové (1f) a trojfázové (3f).
- **Podle zdroje na vstupu:** napěťové (vstup je tvrdý zdroj napětí s velkým kondenzátorem – nejběžnější) a proudové (vstupní tlumivka udržuje konstantní proud).
- **Podle způsobu komutace (vypínání spínačů):**
  - *síťově komutované* (řízené tyristorové můstky pracující v režimu střídače do tvrdé sítě – rekuperace),
  - *samokomutované (autonomní)* – využívají plně řiditelné spínače (MOSFET, IGBT, GTO) a mohou pracovat i do ostrovní zátěže bez rozvodné sítě.

---

### A. Jednofázové střídače

#### 1. Polomůstkový jednofázový střídač (*Half-Bridge*)
Využívá dva spínače ($T_1, T_2$ s antiparalelními zpětnými diodami pro jalový proud indukční zátěže) a dva sériově zapojené filtrační kondenzátory ($C_1, C_2$) tvořící umělý střed zdroje ($+U_{DC}/2$ a $-U_{DC}/2$).
- Sepnutím $T_1$ je na zátěži kladné napětí $+U_{DC}/2$, sepnutím $T_2$ záporné napětí $-U_{DC}/2$.
- **Pozor:** Oba spínače nesmí být nikdy sepnuty současně (hrozí průstřelný zkrat napájecího zdroje) – v řízení se zavádí tzv. **mrtvá doba (*dead-time*)**.

#### 2. Plnomůstkový jednofázový střídač (*Full-Bridge*, H-můstek)
Tvoří jej čtyři spínače ($T_1, T_2, T_3, T_4$) s antiparalelními diodami uspořádané do tvaru písmene **H** se zátěží v příčce:

```
          +U_DC
        ┌───┴───┐
      T1│       │T3
        ├──[Z]──┤  ◄── Výstup AC (zátěž Z)
      T2│       │T4
        └───┬───┘
           GND
```

- Sepnutím diagonální dvojice **$T_1 + T_4$** teče proud zátěží zleva doprava ($+U_{DC}$).
- Sepnutím opačné dvojice **$T_2 + T_3$** teče proud zátěží zprava doleva ($-U_{DC}$).
- Sepnutím obou horních ($T_1 + T_3$) nebo obou dolních ($T_2 + T_4$) spínačů lze na výstupu vytvořit **nulový stav ($0\text{ V}$)** – tzv. *mezeru*, která umožňuje regulovat efektivní hodnotu napětí i potlačovat vyšší harmonické složky!

---

### B. Tvary výstupního napětí a PWM řízení střídačů

Podle způsobu spínání tranzistorů lze na výstupu střídače vytvářet různé tvary střídavého napětí:

1. **Obdélníkové napětí (bez mezery):** nejjednodušší řízení (střída $50\,\%$), ale obsahuje obrovské množství lichých vyšších harmonických (3., 5., 7., …), které způsobují přehřívání motorů a transformátorů.
2. **Modifikovaný (trapézový / schodovitý) sinus:** obdélníkové pulzy s **nulovou mezerou** (řízením šířky pulzu lze potlačit 3. harmonickou a stabilizovat $U_{\text{ef}}$). Používá se v levných měničích $12\text{ V} \to 230\text{ V}$ a levných UPS; postačí pro spínané zdroje a odporovou zátěž, nehodí se pro motory a citlivou audiotechniku.
3. **Čistý sinus pomocí SPWM (*Sinusoidal PWM*):**
   - Porovnáváním referenční **sinusovky** (o požadované výstupní frekvenci, např. $50\text{ Hz}$) s vysokofrekvenčním **trojúhelníkovým (nosným) signálem** (typicky několik až desítky kHz) v komparátoru vzniká sled obdélníkových impulzů s proměnlivou šířkou (u průchodu nulou jsou pulzy úzké, u maxima sinusovky nejširší).
   - Po průchodu výstupním **LC filtrem** (nebo přímo indukčností vinutí motoru) se vysokofrekvenční nosná složka vyfiltruje a zůstane **čisté sinusové napětí** s minimálním harmonickým zkreslením (THD $< 3\,\%$).
   - Současnou změnou amplitudy a frekvence referenční sinusovky lze plynule měnit jak výstupní frekvenci, tak napětí (např. udržovat konstantní poměr $U/f = \text{konst.}$ při řízení otáček asynchronních motorů).

---

### C. Trojfázové střídače

**Trojfázový můstkový střídač** se skládá ze **tří spínacích větví** (celkem **6 výkonových spínačů**, nejčastěji IGBT nebo MOSFET s antiparalelními diodami), jejichž středy tvoří výstupní fáze **U, V, W** vzájemně posunuté o **$120^\circ$**:

```
              +U_DC
        ┌───────┼───────┐
      T1│     T3│     T5│
        ├─► U   ├─► V   ├─► W    (3f zátěž / motor Y nebo D)
      T2│     T4│     T6│
        └───────┼───────┘
               GND
```

- **Šestipulzní (blokové) řízení:** v každém ze šesti $60^\circ$ intervalů periody vedou vždy tři spínače (dva horní + jeden dolní, nebo jeden horní + dva dolní). Mezi fázemi vzniká stupňovité (šestischodové) střídavé napětí.
- **Trojfázové PWM / vektorové řízení (SVPWM):** každá ze tří větví je modulována vysokofrekvenční PWM podle tří referenčních sinusovek posunutých o $120^\circ$.
- **Hlavní použití 3f střídačů:**
  - **Frekvenční měniče** pro plynulou regulaci otáček trojfázových asynchronních a synchronních motorů (průmyslové pohony, výtahy, elektrická vozidla, lokomotivy),
  - **Fotovoltaické (solární) elektrárny** – přeměna DC energie z panelů a baterií na síťové $3\times 230/400\text{ V} / 50\text{ Hz}$,
  - výkonné trojfázové **záložní zdroje UPS**.

---

## 4. Srovnání lineárního a spínaného napájecího zdroje

| Parametr | Lineární napájecí zdroj | Spínaný napájecí zdroj (SMPS) |
| :--- | :--- | :--- |
| **Pracovní režim prvku** | Spojitý (lineární) – přebytek se mění v teplo | Spínací (ON/OFF) – minimální ztráty |
| **Účinnost $\eta$** | Nízká ($30$–$60\,\%$) | Vysoká ($80$–$95\,\%$) |
| **Rozměry a hmotnost** | Velké a těžké (transformátor $50\text{ Hz}$, velké chladiče) | Malé a lehké (VF feritový transformátor) |
| **Výstupní zvlnění a šum** | Velmi malé (řádově $\mu\text{V}$ až mV) | Vyšší (desítky mV, VF spínací špičky) |
| **Elektromagnetické rušení (EMI)** | Prakticky žádné | Značné – vyžaduje vstupní i výstupní odrušovací filtry a stínění |
| **Rozsah vstupního napětí** | Úzký (např. $230\text{ V} \pm 10\,\%$) | Velmi široký (často univerzální $100$–$240\text{ V}$ AC) |
| **Složitost a opravitelnost** | Jednoduchý, snadno opravitelný | Složitější zapojení, práce na primární straně s nebezpečným napětím $325\text{ V}$ DC |
| **Typické použití** | Laboratorní zdroje, Hi-Fi audio, citlivá měřicí technika | Počítače (ATX), adaptéry, nabíječky, TV, LED, průmyslové zdroje |

---

## 5. Ochrany spínaných a napájecích zdrojů

Pro spolehlivý a bezpečný provoz bývají spínané zdroje vybaveny komplexní sadou ochran:

- **Nadproudová ochrana (OCP – *Over-Current Protection*):** snímá proud spínačem (bočníkem v emitoru/source nebo proudovým transformátorem) a při překročení limitu okamžitě zkrátí PWM impuls (*pulse-by-pulse current limiting*) nebo zdroj vypne.
- **Zkratová ochrana (SCP – *Short-Circuit Protection*):** při zkratu na výstupu odpojí měnič nebo přejde do režimu *hiccup* (škytání – zdroj se periodicky pokouší nastartovat s minimálním průměrným výkonem, dokud zkrat nezmizí).
- **Přepěťová ochrana (OVP – *Over-Voltage Protection*):** chrání napájenou elektroniku (např. základní desku PC) před zničením při selhání zpětné vazby; při překročení meze okamžitě zablokuje PWM kontrolér (příp. sepne tyristorovou ochranu *crowbar*).
- **Podpěťová ochrana (UVP / UVLO – *Under-Voltage Lockout*):** nedovolí spuštění spínacích MOSFETů, dokud napájecí napětí řídicího obvodu nedosáhne bezpečné úrovně (zabraňuje neúplnému otevření MOSFETu a jeho přehřátí).
- **Tepelná ochrana (OTP – *Over-Temperature Protection*):** při přehřátí chladiče nebo čipu odpojí spínání.
- **Omezení zapínacího proudového rázu (*Soft-Start*):** prázdný vstupní filtrační kondenzátor ($325\text{ V}$) představuje při zapnutí téměř zkrat; proudový ráz se omezuje sériovým termistorem **NTC** (za studena má odpor jednotek až desítek $\Omega$, po zahřátí jeho odpor klesne) a na straně PWM pozvolným plynulým náběhem střídy.
- **Vstupní přepěťová a nadproudová ochrana:** tavná pojistka a paralelně připojený **varistor (MOV)** proti napěťovým špičkám ze sítě.

---

## 6. Záložní zdroje (UPS)

**UPS** (*Uninterruptible Power Supply* – zdroj nepřerušovaného napájení) je praktickou ukázkou spojení usměrňovače, akumulátoru a **střídače (DC $\to$ AC)**. Zajišťuje napájení důležitých zařízení (servery, počítače, zdravotnická technika) při výpadku nebo poruše sítě:

1. **Off-line (Standby UPS):** při normálním provozu je zátěž připojena přímo na síť; při výpadku přepne relé zátěž na akumulátor a střídač (doba přepnutí $4$–$10\text{ ms}$). Nejlevnější řešení pro domácí PC.
2. **Line-interactive UPS:** obsahuje navíc regulační autotransformátor (AVR), který vyrovnává podpětí a přepětí bez vybíjení baterie; doba přepnutí při výpadku je $2$–$4\text{ ms}$.
3. **On-line UPS (s dvojitou konverzí):** síťové napětí se trvale usměrňuje na stejnosměrné (dobíjí baterii) a sinusový **PWM střídač** z něj nepřetržitě vytváří nové, dokonale čisté napětí $230\text{ V} / 50\text{ Hz}$. **Doba přepnutí při výpadku je $0\text{ ms}$**, zátěž je plně oddělena od všech rušení v síti.

---

## 7. Důležité parametry spínaných zdrojů

- **Jmenovité výstupní napětí $U_{\text{výst}}$, maximální proud $I_{\max}$ a výkon $P_{\text{výst}} = U_{\text{výst}} \cdot I_{\max}$.**
- **Účinnost $\eta$:** poměr odebíraného výstupního výkonu k celkovému vstupnímu příkonu ze sítě (u PC zdrojů certifikace *80 PLUS* vyžaduje $\eta \ge 80\,\%$ v celém rozsahu zatížení $20$–$100\,\%$):
  $$
  \eta = \frac{P_{\text{výst}}}{P_{\text{vst}}} \cdot 100\,\%
  $$
- **Zvlnění a šum (*Ripple & Noise*):** velikost zbytkové střídavé složky na výstupu (udává se v $\text{mV}_{pp}$ – špička–špička; obsahuje složku $100\text{ Hz}$ i VF spínací špičky).
- **Síťová a zatěžovací stabilita (*Line & Load Regulation*):** procentní odchylka $U_{\text{výst}}$ při změně vstupního napětí a při změně zátěže z $0\,\%$ na $100\,\%$.
- **Účiník ($\cos\varphi$, PF) a obvod PFC (*Power Factor Correction*):** klasický spínaný zdroj s diodovým můstkem a filtračním kondenzátorem odebírá ze sítě úzké proudové špičky pouze u vrcholů sinusovky ($\text{PF} \approx 0{,}5$–$0{,}65$), čímž zatěžuje síť vyššími harmonickými.
  - *Pasivní PFC:* velká síťová tlumivka před/za usměrňovačem ($\text{PF} \approx 0{,}75$–$0{,}85$).
  - *Aktivní PFC:* zvyšující (*Boost*) pulzní měnič za vstupním můstkem tvaruje odebíraný proud do přesného sinusového průběhu ve fázi se síťovým napětím ($\text{PF} > 0{,}95$–$0{,}99$, zároveň umožňuje univerzální provoz $100$–$240\text{ V}$ AC).
- **Doba udržení (*Hold-up time*):** doba (typicky $10$–$20\text{ ms}$, tj. alespoň jedna síťová půlvlna až perioda), po kterou zdroj udrží výstupní napětí v toleranci po náhlém výpadku sítě díky energii uložené ve vysokonapěťovém vstupním kondenzátoru.
