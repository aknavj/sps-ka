# 23. Lokální počítačové sítě – hardware

> **Téma:** Pasivní prvky a přenosová média (koaxiální kabel, kroucená dvojlinka, optické vlákno), strukturovaná kabeláž, aktivní síťové prvky (repeater, hub, bridge, switch, router) a topologie LAN.

**Lokální počítačová síť (LAN – *Local Area Network*)** propojuje počítače, servery a síťová zařízení na geograficky omezeném území (kancelář, budova, škola, areál firmy). Její hardwarovou infrastrukturu tvoří **pasivní prvky** (přenosová média, konektory, kabeláž), **aktivní prvky** (zařízení zpracovávající a směrující signál/data) a zvolená **síťová topologie**.

---

## 1. Pasivní prvky a přenosová média

Pasivní prvky signál nijak nezesilují ani nemodifikují (nepotřebují elektrické napájení), pouze zajišťují fyzické vedení a propojení.

### 1. Koaxiální kabel (historicky pro sběrnicové sítě)
- **Konstrukce:** Středový měděný vodič obalený polyetylenovou (PE) izolací, obklopený vodivým stínicím opletením a vnějším ochranným pláštěm.
- **Typy koaxiálních kabelů:**
  - **RG-58 (Ethernet 10BASE-2, tenký koax):** Charakteristická impedance **$50\text{ }\Omega$**, max. délka segmentu **185 m**, rychlost **10 Mb/s**, útlum cca 2 dB/100 m.
  - **RG-8 / RG-11 (Ethernet 10BASE-5, tlustý koax):** Impedance **$50\text{ }\Omega$**, max. délka **500 m**, odbočky min. po **2,5 m**.
  - **RG-62 (ARCNET):** Impedance **$93\text{ }\Omega$**, rychlost 2,5 / 4 / 16 Mb/s.
  - **RG-59 / RG-6 (TV rozvody a kabelový internet):** Impedance **$75\text{ }\Omega$**.
- **Příslušenství (10BASE-2):**
  - **BNC konektory a T-kusy:** Propojují jednotlivé úseky kabelu přímo se síťovou kartou stanice (u tenkého koaxu min. odstup mezi T-kusy 0,5 m).
  - **Terminátory (zakončovací odpory):** Musí být osazeny na **obou koncích** koaxiálního vedení a jejich odpor musí přesně odpovídat impedanci vedení (**$50\text{ }\Omega$**), aby nedocházelo k odrazům signálu a výpadku celé sítě.

### 2. Kroucená dvojlinka (TP – *Twisted Pair*)
Nejpoužívanější přenosové médium současných lokálních sítí LAN (hvězdicová topologie).
- **Konstrukce:** Obsahuje **4 páry** vzájemně zkroucených izolovaných měděných vodičů (zkroucení potlačuje elektromagnetické rušení a přeslechy mezi páry). Charakteristická impedance vedení je **$100\text{ }\Omega$**, maximální délka segmentu **100 m**.
- **Stínění:**
  - **UTP (*Unshielded TP*):** Nestíněná – nejlevnější, nejběžnější v kancelářích.
  - **FTP / STP / S/FTP (*Foiled / Shielded TP*):** Stíněná hliníkovou fólií a/nebo opletením kolem celého kabelu či jednotlivých párů – do prostředí se silným elektromagnetickým rušením (průmysl, souběh se silovým vedením).
- **Konektory:** **RJ-45** (8P8C – 8 pinů) pro datové sítě (pro srovnání: telefonní linky používají menší 4/6pinový **RJ-11**).
- **Využití párů a kategorie kabelů:**
  - *10BASE-T / 100BASE-TX (Fast Ethernet):* Využívají pouze **2 aktivní páry** (jeden pár TxD pro vysílání, druhý pár RxD pro příjem $\rightarrow$ plný duplex **FDx**).
  - *1000BASE-T (Gigabit Ethernet):* Využívá obousměrně **všechny 4 páry** současně ($4 \times 250\text{ Mb/s} = 1\text{ Gb/s}$).

| Kategorie | Max. šířka pásma | Podporovaná rychlost (do 100 m) | Použití |
| :---: | :---: | :---: | :--- |
| **Kat. 5** | 100 MHz | 100 Mb/s | Starší sítě Fast Ethernet |
| **Kat. 5e** | 100 MHz | **1 Gb/s** | Běžný standard pro Gigabit Ethernet |
| **Kat. 6** | 250 MHz | **1 Gb/s** (10 Gb/s do 55 m) | Moderní strukturovaná kabeláž |
| **Kat. 6A / 7** | 500 / 600 MHz | **10 Gb/s** (100 m) | Datová centra, páteřní rozvody |

### 3. Optické kabely (světlovody)
- **Princip:** Přenos dat světelnými impulzy (infračervené světlo o vlnové délce typicky **$850\text{ nm}$, $1310\text{ nm}$ nebo $1550\text{ nm}$**, tedy řádově kolem $1\text{ }\mu\text{m}$) na základě **úplného odrazu světla** na rozhraní skleněného jádra a pláště s odlišným indexem lomu.
- **Typy optických vláken:**
  - **Mnohovidové (MM – *Multi-Mode*):** Širší jádro ($50\text{ }\mu\text{m}$ nebo $62{,}5\text{ }\mu\text{m}$, vnější plášť $125\text{ }\mu\text{m}$). Světlo se šíří po více drahách (videch), jako zdroj stačí levnější LED/VCSEL dioda. Dosah stovky metrů až ~2 km (páteře uvnitř budov).
  - **Jednovidové (SM – *Single-Mode*):** Extrémně tenké jádro ($9\text{–}10\text{ }\mu\text{m}$, plášť $125\text{ }\mu\text{m}$). Světlo (laser) se šíří jedinou přímou cestou bez vidové disperze. Útlum pod **$0{,}5\text{–}1\text{ dB/km}$**, dosah **desítky kilometrů** bez opakovače, rychlosti **1 Gb/s, 10 Gb/s až 100+ Gb/s**.
- **Výhody:** Zcela **odolné proti elektromagnetickému rušení**, galvanické oddělení budov (ochrana proti blesku a zemním smyčkám), nemožnost nepozorovaného odposlechu, obrovská rychlost a dosah.
- **Nevýhody:** Vyšší cena aktivních prvků (SFP moduly), náročnější sváření a ukončování (konektory ST, SC, LC).

### 4. Bezdrátové přenosy
- **Infračervený přenos (IrDA):** Optický přenos infračervenými LED diodami na přímou viditelnost (dosah cca 1 m, rychlost do 1–4 Mb/s – dnes překonáno).
- **Wi-Fi (WLAN – IEEE 802.11a/b/g/n):** Rádiový přenos v bezlicenčních pásmech **2,4 GHz a 5 GHz**, rychlosti **11 až 300+ Mb/s**, dosah desítky metrů uvnitř budov (se směrovými anténami a přímou viditelností venku i jednotky km).
- **Bluetooth (WPAN – IEEE 802.15.1):** Krátkodosahová síť v pásmu 2,4 GHz s malým vysílacím výkonem (jednotky mW), podporuje až **8 aktivních zařízení** v jednom pikonetu, dosah běžně 10 m (třída 2) až 100 m (třída 1), rychlost 1–3 Mb/s.

---

## 2. Strukturovaná kabeláž

Standardizovaný (ISO/IEC 11801) a modulární způsob budování pasivní kabelové infrastruktury v budovách s životností 15+ let:
- **Horizontální kabeláž:** Rozvod kabelů TP (Kat. 5e/6) od datových zásuvek RJ-45 v místnostech do podlažního datového rozvaděče (**racku**), délka trasy max. 90 m (+ max. 10 m propojovacích kabelů *patchcordů*).
- **Páteřní (vertikální) kabeláž:** Propojuje jednotlivé podlažní rozvaděče s hlavním rozvaděčem budovy (serverovnou) – typicky optickými kabely.
- **Patch panel (propojovací pole):** Pasivní lišta v rozvaděči, do jejíž zadní části jsou napevno zařezány kabely ze zdí a na přední straně jsou porty RJ-45 (příp. optické spojky), které se krátkými *patchcordy* pružně propojují do aktivních prvků (switchů).

---

## 3. Aktivní prvky počítačových sítí a jejich zařazení v ISO/OSI

Aktivní prvky vyžadují elektrické napájení a aktivně pracují se signálem, rámci nebo pakety.

| Aktivní prvek | Vrstva ISO/OSI | Pracuje s adresou | Hlavní funkce a vlastnosti |
| :--- | :---: | :---: | :--- |
| **Repeater (opakovač)** | **L1** (Fyzická) | Nezná adresy | Zesiluje a regeneruje zeslabený elektrický/optický signál pro prodloužení dosahu segmentu (např. propojení 185m koaxiálních úseků). |
| **Hub (rozbočovač)** | **L1** (Fyzická) | Nezná adresy | Víceportový opakovač (4–32 portů) pro hvězdicovou topologii. Veškerá data přijatá na jednom portu **okamžitě zkopíruje na všechny ostatní porty** $\rightarrow$ všechny stanice sdílejí jednu kolizní doménu, síť se přetěžuje a komunikaci lze snadno odposlouchávat. Dnes zcela nahrazen switchem. |
| **Síťová karta (NIC)** | **L1 + L2** | MAC adresa | Připojuje koncový počítač k síti (převod paralelních dat na sériový signál, kontrola CRC, CSMA/CD). |
| **Bridge (most)** | **L2** (Linková) | MAC adresa | Propojuje dva síťové segmenty (i různé technologie) a **filtruje rámce podle cílové MAC adresy** – odděluje kolizní domény. |
| **Switch (přepínač)** | **L2** (Linková) *(existují i L3)* | MAC adresa | Moderní víceportový most (5 až stovky portů, často s optickými uplinky). Učí se tabulku MAC adres připojených portů a přepíná rámce **hardwarově na rychlé vnitřní sběrnici** pouze na cílový port (100 Mb/s, 1 Gb/s, 10 Gb/s). Každý port je samostatná kolizní doména (**Full Duplex bez kolizí**). |
| **Access Point (AP)** | **L2** (Linková) | MAC adresa | Bezdrátový přístupový bod – tvoří most mezi bezdrátovou sítí Wi-Fi (802.11) a kabelovou sítí Ethernet (802.3). |
| **Router (směrovač)** | **L3** (Síťová) | **IP adresa** | Propojuje **různé logické sítě** (např. firemní/domácí LAN a internet), odděluje broadcastové domény. Na základě směrovacích tabulek vybírá nejvhodnější cestu pro IP pakety; běžně obsahuje také **NAT, DHCP server a firewall**. |
| **Gateway (brána)** | **L4–L7** (všechny) | Aplikační protokoly | Překládá komunikaci mezi zcela odlišnými síťovými architekturami a protokoly (připojení LAN k cizímu prostředí; v praxi TCP/IP se slovem *výchozí brána* označuje router ven z lokální sítě). |

---

## 4. Topologie lokálních sítí

Topologie určuje způsob fyzického (příp. logického) propojení uzlů v síti.

```text
  SBĚRNICE (BUS)                HVĚZDA (STAR)                  KRUH (RING)
                                    [PC]
  T==[PC]==[PC]==[PC]==T             |                        [PC]----[PC]
  (50 Ohm terminátory)        [PC]--[SW]--[PC]                 |        |
                                     |                        [PC]----[PC]
                                    [PC]
```

1. **Sběrnicová topologie (*Bus*):**
   - Všechny počítače a servery jsou připojeny podél jediného společného koaxiálního kabelu zakončeného na obou koncích terminátory (Ethernet 10BASE-2/5).
   - *Výhody:* Malá spotřeba kabelu, jednoduché rozšíření.
   - *Nevýhody:* **Přerušení kabelu nebo uvolnění jednoho terminátoru vyřadí z provozu celou síť**; obtížné hledání poruchy; sdílená propustnost a kolize (CSMA/CD). Dnes nepoužívaná.

2. **Hvězdicová topologie (*Star*):**
   - Každý počítač je připojen vlastním kabelem (TP) do centrálního aktivního prvku (**switch**, dříve hub).
   - Používá metodu přístupu **CSMA/CD** (u starých hubů), respektive přepínaný plný duplex bez kolizí (u switchů).
   - *Výhody:* **Výpadek jednoho kabelu či stanice neovlivní zbytek sítě**, snadná diagnostika a rozšiřování, vysoký výkon se switchem. Standard dnešních sítí LAN.
   - *Nevýhody:* Vyšší spotřeba kabeláže a závislost na funkčnosti centrálního prvku.

3. **Kruhová topologie (*Ring*):**
   - Uzly jsou zapojeny do uzavřeného kruhu (historicky **IBM Token Ring** po TP rychlostí 4/16 Mb/s, nebo optická páteř **FDDI** 100 Mb/s s dosahem 2 km na úsek; fyzicky se často zapojovala hvězdicově přes rozbočovač MAU až po 12 PC).
   - Po kruhu obíhá speciální rámec – **pešek (*token*)**. Vysílat smí vždy jen stanice, která drží token $\rightarrow$ **nevznikají kolize** a zpoždění je deterministické. Data putují kolem kruhu k příjemci a vrací se k odesílateli (při chybě odesílatel rámec opraví/odešle znovu).
   - *Nevýhoda:* Přerušení kruhu vyřadí síť (FDDI řešilo zdvojeným protisměrným kruhem).

4. **Stromová (hierarchická) topologie (*Tree*):**
   - Vzniká propojením více hvězdicových sítí do hierarchie (páteřní switch $\rightarrow$ podlažní switche $\rightarrow$ koncové stanice). Typická pro velké firemní a školní budovy.

5. **Síťová / úplná topologie (*Mesh*):**
   - Uzly jsou propojeny mnoha vzájemnými cestami (úplná *full-mesh* nebo částečná *partial-mesh*). Zajišťuje **vysokou redundanci a odolnost proti výpadku spojů** (používá se v páteřních sítích ISP, routerech a bezdrátových mesh sítích).
