# 16. Napájecí zdroje

> [!NOTE]
> Otázka č. 16 v původním archivu maturitních otázek z roku 2010 chyběla. Téma **Napájecí zdroje** bylo doplněno podle návaznosti osnov předmětu Elektronika (bezprostředně navazuje na otázky *13. Usměrňovače*, *14. Elektronické filtry* a *15. Stabilizátory* a předchází tématu *17. Zesilovače*).

**Napájecí zdroj** je elektronické zařízení, které přeměňuje elektrickou energii ze vstupního zdroje (nejčastěji z rozvodné sítě $230\text{ V} / 50\text{ Hz}$, případně z akumulátoru) na elektrickou energii o požadovaném napětí, proudu a kvalitě pro napájení elektronických obvodů (zátěže).

Naprostá většina elektronických přístrojů vyžaduje **stejnosměrné stabilizované napětí** s minimálním zvlněním a bezpečným **galvanickým oddělením** od rozvodné sítě. Podle principu činnosti dělíme síťové napájecí zdroje na **lineární** a **spínané**.

---

## 1. Lineární (klasický) síťový napájecí zdroj

Lineární zdroj pracuje přímo na síťovém kmitočtu $50\text{ Hz}$ a výstupní napětí upravuje spojitým (lineárním) stabilizátorem.

### Blokové schéma lineárního zdroje

```mermaid
flowchart LR
    A["Síť 230 V / 50 Hz<br/>+ pojistka"] --> B["Síťový<br/>transformátor"]
    B --> C["Usměrňovač<br/>(např. Graetz)"]
    C --> D["Vyhlazovací<br/>filtr (C, LC)"]
    D --> E["Lineární<br/>stabilizátor"]
    E --> F["Ochrany a<br/>výstup DC"]
```

### Funkce jednotlivých bloků
1. **Vstupní ochrana (pojistka, varistor, vypínač):** chrání zdroj i síť před zkratem a přepěťovými špičkami.
2. **Síťový transformátor ($50\text{ Hz}$):**
   - upravuje síťové napětí $230\text{ V}$ na požadovanou nižší (příp. vyšší) hodnotu,
   - zajišťuje **galvanické oddělení** výstupu od nebezpečného síťového napětí.
3. **Usměrňovač (nejčastěji Graetzův můstek):** přeměňuje střídavé napětí ze sekundárního vinutí transformátoru na pulzující stejnosměrné napětí o kmitočtu zvlnění $100\text{ Hz}$.
4. **Vyhlazovací filtr (elektrolytický kondenzátor, příp. LC/RC článek):** vyhlazuje pulzující napětí zmenšením jeho střídavé složky (zvlnění).
5. **Lineární stabilizátor (diskrétní nebo integrovaný 78xx / LM317):** udržuje přesnou a konstantní hodnotu výstupního napětí $U_{\text{výst}}$ nezávisle na kolísání sítě a změnách odběru zátěže a dále potlačuje zbytkové zvlnění.
6. **Výstupní ochrany:** chrání zdroj i napájenou zátěž proti nadproudu, zkratu a přepětí.

**Hlavní výhody a nevýhody:** Lineární zdroj má jednoduché zapojení, velmi nízké výstupní zvlnění a prakticky neprodukuje elektromagnetické rušení (vhodné pro citlivou měřicí a audiotechniku). Hlavní nevýhodou je **velký a těžký síťový transformátor** a **nízká účinnost** ($30$–$60\,\%$), protože přebytečný výkon se na lineárním stabilizátoru mění v teplo.

---

## 2. Spínané napájecí zdroje (SMPS)

**Spínané zdroje** (*SMPS – Switched-Mode Power Supply*) dnes dominují v téměř veškeré spotřební i průmyslové elektronice (počítačové zdroje ATX, nabíječky telefonů a notebooků, televizory, LED zdroje).

### Princip činnosti
Místo těžkého transformátoru na $50\text{ Hz}$ se síťové napětí nejprve **přímo usměrní** na vysoké stejnosměrné napětí ($\approx 325\text{ V}$), následně se pomocí výkonového spínacího tranzistoru (MOSFET, IGBT) **rozseká vysokou frekvencí** (typicky $20\text{ kHz}$ až $500\text{ kHz}$, někdy i přes $1\text{ MHz}$) a převede přes **malý vysokofrekvenční feritový transformátor**. Protože přenesený výkon transformátoru roste s frekvencí, má VF transformátor jen zlomek rozměrů a hmotnosti síťového transformátoru. Regulace výstupního napětí probíhá změnou střídy spínání (**PWM** – pulsně šířková modulace) přes galvanicky oddělenou zpětnou vazbu (optočlen).

### Blokové schéma síťového spínaného zdroje

```mermaid
flowchart LR
    A["Síť 230 V / 50 Hz"] --> B["EMI filtr<br/>+ ochrany"]
    B --> C["Síťový usměrňovač<br/>+ filtr (325 V DC)<br/>(+ obvod PFC)"]
    C --> D["VF spínač /<br/>střídač (MOSFET)"]
    D --> E["VF feritový<br/>transformátor"]
    E --> F["Rychlý usměrňovač<br/>(Schottky) + LC filtr"]
    F --> G["Výstup DC"]
    F -.-> H["Snímání napětí<br/>+ optočlen"]
    H -.-> I["Řídicí obvod<br/>(PWM kontrolér)"]
    I -.-> D
```

### Základní topologie DC/DC měničů
Spínané měniče se dělí na **galvanicky neoddělené** (bez transformátoru, s tlumivkou) a **galvanicky oddělené** (s VF transformátorem):

1. **Neizolované DC/DC měniče:**
   - **Snižující (*Buck*, step-down):** $U_{\text{výst}} = D \cdot U_{\text{vst}}$ (vždy $U_{\text{výst}} < U_{\text{vst}}$). Nejčastější lokální stabilizátor na základních deskách PC a v mikrokontrolérech.
   - **Zvyšující (*Boost*, step-up):** $U_{\text{výst}} = \frac{U_{\text{vst}}}{1 - D}$ (vždy $U_{\text{výst}} > U_{\text{vst}}$). Používá se např. v powerbankách nebo aktivních obvodech PFC.
   - **Snižující-zvyšující (*Buck-Boost*) / invertující:** dokáže napětí snižovat i zvyšovat (základní zapojení mění polaritu výstupu): $U_{\text{výst}} = -U_{\text{vst}}\frac{D}{1 - D}$.
2. **Galvanicky oddělené měniče (se síťovým oddělením):**
   - **Blokující (*Flyback*):** nejrozšířenější pro výkony do cca $100$–$150\text{ W}$ (nabíječky, adaptéry). Transformátor slouží zároveň jako akumulační tlumivka (při sepnutí spínače se energie ukládá do jádra, při rozepnutí se předává přes sekundární diodu do výstupu).
   - **Propustný (*Forward*):** energie se přenáší na sekundár přímo během sepnutí spínače; výkony cca $100$–$400\text{ W}$.
   - **Půlmůstkový (*Half-Bridge*) a plnomůstkový (*Full-Bridge*):** pro střední a velké výkony ($250\text{ W}$ až několik kW, např. PC zdroje ATX, serverové a průmyslové zdroje).

---

## 3. Srovnání lineárního a spínaného napájecího zdroje

| Parametr | Lineární napájecí zdroj | Spínaný napájecí zdroj (SMPS) |
| :--- | :--- | :--- |
| **Účinnost $\eta$** | Nízká ($30$–$60\,\%$) | Vysoká ($80$–$95\,\%$) |
| **Rozměry a hmotnost** | Velké a těžké (transformátor $50\text{ Hz}$, velké chladiče) | Malé a lehké (VF feritový transformátor) |
| **Výstupní zvlnění a šum** | Velmi malé (řádově $\mu\text{V}$ až mV) | Vyšší (desítky mV, VF spínací špičky) |
| **Elektromagnetické rušení (EMI)** | Prakticky žádné | Značné – vyžaduje vstupní i výstupní odrušovací filtry a stínění |
| **Rozsah vstupního napětí** | Úzký (např. $230\text{ V} \pm 10\,\%$) | Velmi široký (často univerzální $100$–$240\text{ V AC}$) |
| **Složitost a opravitelnost** | Jednoduchý, snadno opravitelný | Složitější zapojení, práce na primární straně s nebezpečným napětím |
| **Typické použití** | Laboratorní zdroje, Hi-Fi audio, citlivá měřicí technika | Počítače (ATX), adaptéry, nabíječky, TV, průmyslové zdroje |

---

## 4. Ochrany napájecích zdrojů

Pro spolehlivý a bezpečný provoz bývají napájecí zdroje vybaveny sadou ochran:

- **Nadproudová ochrana (OCP – *Over-Current Protection*):** při překročení maximálního proudu $I_{\max}$ přejde zdroj do režimu omezení proudu:
  - *konstantní proudové omezení* – zdroj udržuje $I = I_{\max}$ a snižuje napětí (vhodné pro laboratorní zdroje),
  - *vratná charakteristika (foldback)* – při přetížení klesá napětí i proud, čímž se snižuje ztrátový výkon na regulačním tranzistoru při zkratu.
- **Zkratová ochrana (SCP – *Short-Circuit Protection*):** při zkratu na výstupu okamžitě odpojí nebo bezpečně omezí výstupní proud (u spínaných zdrojů režim *hiccup* – periodické pokusy o restart).
- **Přepěťová ochrana (OVP – *Over-Voltage Protection*):** chrání připojenou citlivou elektroniku před zničením při poruše stabilizátoru (např. proražení regulačního tranzistoru). Klasickou realizací je **tyristorová ochrana (*crowbar*)**, kdy Zenerova dioda při překročení mezního napětí sepne tyristor paralelně k výstupu, čímž záměrně vyvolá zkrat a přepálí tavnou pojistku.
- **Podpěťová ochrana (UVP – *Under-Voltage Protection*):** odpojí výstup nebo vypne měnič při poklesu napětí pod bezpečnou mez.
- **Tepelná ochrana (OTP – *Over-Temperature Protection*):** při přehřátí chladiče nebo čipu stabilizátor odpojí výstup (po vychladnutí se obvykle sám obnoví).
- **Omezení zapínacího proudového rázu (*Soft-Start*):** prázdné filtrační kondenzátory představují při zapnutí téměř zkrat; proudový ráz se omezuje sériovým termistorem **NTC** (za studena má větší odpor, po zahřátí jeho odpor klesne) nebo řízeným pozvolným náběhem PWM.
- **Ochrana proti přepólování:** sériová (příp. paralelní s pojistkou) dioda nebo tranzistor MOSFET na vstupu.

---

## 5. Zdroje konstantního proudu

Na rozdíl od napěťového zdroje udržuje **zdroj konstantního proudu** neměnný proud $I_z$ tekoucí zátěží bez ohledu na velikost odporu zátěže (v mezích dostupného napájecího napětí). Ideální zdroj proudu má **nekonečně velký vnitřní odpor** ($R_i \to \infty$).

### Realizace zdrojů proudu
- **S bipolárním tranzistorem a Zenerovou diodou:** báze tranzistoru je udržována na konstantním napětí $U_Z$, takže na emitorovém rezistoru $R_E$ je konstantní napětí $U_E = U_Z - U_{BE}$ a kolektorový proud (zátěží v kolektoru) je konstantní:
  $$
  I_C \approx I_E = \frac{U_Z - U_{BE}}{R_E}
  $$
- **S integrovaným stabilizátorem LM317:** jediný rezistor $R$ zapojený mezi vývody `OUT` a `ADJ` (zátěž za vývodem `ADJ`) udržuje stálý proud $I = \frac{1{,}25\text{ V}}{R}$.
- **S operačním zesilovačem (OZ):** velmi přesný zdroj proudu řízený referenčním napětím přes snímací rezistor.
- **Proudové zrcadlo:** dvojice spárovaných tranzistorů (základní stavební blok v integrovaných obvodech a diferenciálních zesilovačích).

**Použití:** napájení výkonových **LED diod**, nabíjení akumulátorů (NiMH, Li-Ion ve fázi CC), měření odporů a polovodičových prvků, vnitřní obvody operačních zesilovačů.

---

## 6. Záložní zdroje (UPS)

**UPS** (*Uninterruptible Power Supply* – zdroj nepřerušovaného napájení) zajišťuje napájení důležitých zařízení (servery, počítače, zdravotnická a zabezpečovací technika) při výpadku, poklesu nebo přepětí v elektrické síti. Obsahuje nabíječ, akumulátor a střídač (DC $\to$ AC).

1. **Off-line (Standby UPS):** při normálním provozu je zátěž připojena přímo na síť; při výpadku se relé přepne na akumulátor a střídač (doba přepnutí cca $4$–$10\text{ ms}$). Nejlevnější řešení pro domácí PC.
2. **Line-interactive UPS:** navíc obsahuje regulační transformátor (AVR – automatická regulace napětí), který vyrovnává podpětí a přepětí bez vybíjení baterie; doba přepnutí při výpadku je $2$–$4\text{ ms}$.
3. **On-line UPS (s dvojitou konverzí):** síťové napětí se trvale usměrňuje na stejnosměrné (které zároveň dobíjí baterii) a střídač z něj nepřetržitě vytváří nové, dokonale čisté sinusové napětí $230\text{ V} / 50\text{ Hz}$. **Doba přepnutí při výpadku je $0\text{ ms}$**, zátěž je plně izolována od veškerých poruch sítě. Používá se pro kritické servery a nemocniční techniku.

---

## 7. Důležité parametry napájecích zdrojů

- **Jmenovité výstupní napětí $U_{\text{výst}}$ a maximální proud $I_{\max}$** (výstupní výkon $P_{\text{výst}} = U_{\text{výst}} \cdot I_{\text{výst}}$).
- **Účinnost $\eta$:** poměr odebíraného výstupního výkonu k celkovému vstupnímu příkonu ze sítě:
  $$
  \eta = \frac{P_{\text{výst}}}{P_{\text{vst}}} \cdot 100\,\%
  $$
- **Zvlnění a šum (*Ripple & Noise*):** velikost zbytkové střídavé složky na výstupu (udává se obvykle v $\text{mV}_{pp}$ – špička–špička).
- **Síťová a zatěžovací stabilita (regulace):** procentní změna výstupního napětí při změně vstupního napětí (*line regulation*) a při změně zátěže z $0\,\%$ na $100\,\%$ (*load regulation*, souvisí s vnitřním odporem $R_i$).
- **Účiník ($\cos\varphi$, PF) a obvod PFC (*Power Factor Correction*):** spínané zdroje bez PFC odebírají ze sítě nesinusové proudové špičky; aktivní PFC (zvyšující měnič před hlavním kondenzátorem) tvaruje odběr proudu do sinusového tvaru ve fázi s napětím ($\text{PF} > 0{,}95$).
- **Doba udržení (*Hold-up time*):** doba (typicky $10$–$20\text{ ms}$), po kterou zdroj udrží výstupní napětí v toleranci po náhlém výpadku sítě díky energii ve vstupním kondenzátoru.
