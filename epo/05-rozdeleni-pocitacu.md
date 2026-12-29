# 5. Rozdělení počítačů

> **Téma:** Rozdělení počítačů podle principu zpracování dat na číslicové (digitální), analogové a hybridní, jejich srovnání a moderní kategorizace počítačových systémů.

**Počítač** je stroj (technický systém) určený ke zpracování informací (dat). Z teoretického hlediska jde u číslicového počítače o programovatelný sekvenční automat, jehož chování je určeno **programem** – tedy uspořádanou posloupností instrukcí.

Základní rozdělení počítačů podle způsobu reprezentace a zpracování dat rozlišuje počítače **číslicové (digitální)**, **analogové** a **hybridní**.

---

## 1. Číslicové (digitální) počítače

Číslicový počítač zpracovává **diskrétní číselné a logické hodnoty** (reprezentované v binární soustavě pomocí bitů `0` a `1`). Operace jsou prováděny v aritmeticko-logické jednotce postupně jedna za druhou (případně paralelně u moderních vícejádrových procesorů). Data i program jsou uloženy v operační paměti počítače.

### Základní části číslicového počítače
- **ALU (Aritmeticko-logická jednotka)** – provádí aritmetické ($+, -, \cdot, /$) a logické (`AND`, `OR`, `NOT`, `XOR`, porovnání, bitové posuvy) operace. Co má vykonat, jí určuje řadič.
- **Řadič (CU – Control Unit)** – řídí vykonávání operací a přenos dat. Zajišťuje výběr a dekódování instrukcí programu a vydává řídicí povely všem ostatním jednotkám. (ALU + řadič + registry tvoří dohromady **CPU**.)
- **Paměť** – uchovává program (instrukce) i zpracovávaná data. Existují dvě základní koncepce:
  1. **Von Neumannova koncepce** – společná operační paměť i společná sběrnice pro data i pro programy.
  2. **Harvardská koncepce** – paměť je fyzicky oddělena na paměť programu (instrukcí) a paměť dat, každá má vlastní sběrnici.
- **Vstupní obvody (zařízení)** – hardware, kterým počítač získává data z okolí (klávesnice, myš, snímače, skener, síťová karta, A/D převodník).
- **Výstupní obvody (zařízení)** – předávají zpracované výsledky od počítače uživateli nebo akčním členům (monitor, tiskárna, reproduktory, displeje, D/A převodník).

### Srovnání Von Neumannovy a Harvardské koncepce

| Vlastnost | Von Neumannova koncepce | Harvardská koncepce |
| :--- | :--- | :--- |
| **Uložení programu a dat** | Společná paměť | Oddělená paměť programu a paměť dat |
| **Sběrnice** | Společná datová/adresová sběrnice | Dvě nezávislé sběrnice (pro instrukce a pro data) |
| **Rychlost (propustnost)** | Omezena společnou sběrnicí (*Von Neumannovo úzké hrdlo*) | Vyšší – lze současně načítat instrukci i data |
| **Šířka slova** | Stejná pro instrukce i data | Může být rozdílná (např. 16b instrukce, 8b data) |
| **Flexibilita a cena** | Jednodušší návrh, dynamické využití paměti | Složitější zapojení, vyšší cena |
| **Typické použití** | Osobní počítače (x86), servery | Jednočipové mikropočítače (AVR, PIC, 8051), DSP |

*(Moderní procesory PC využívají tzv. **modifikovanou Harvardskou architekturu**: hlavní RAM je společná podle Von Neumanna, ale vnitřní L1 cache je rozdělena na instrukční L1i a datovou L1d.)*

---

## 2. Analogové počítače

Analogový počítač je zařízení určené k **simulování fyzikálních dějů pomocí spojitých elektrických veličin** (nejčastěji elektrického napětí nebo proudu). Zpracovává **analogové (spojité) signály** v reálném čase.

- Proměnné veličiny modelovaného fyzikálního systému (např. dráha, rychlost, zrychlení, teplota, tlak) jsou přímo vyjádřeny spojitým elektrickým napětím.
- **Základním stavebním prvkem** je **operační zesilovač (OZ)** zapojený jako:
  - **invertor** (změna znaménka),
  - **sčítačka** (lineární kombinace napětí),
  - **integrátor** (výpočet integrálu – základní prvek pro řešení diferenciálních rovnic),
  - **násobička / funkční měnič** (nelineární závislosti).
- **Programování:** Provádí se fyzickým **propojením funkčních bloků na propojovacím poli** (tzv. *patch panel*) pomocí kabelů a nastavením koeficientů na přesných potenciometrech.
- **Výhody:** Okamžitý paralelní výpočet spojitých soustav diferenciálních rovnic v reálném čase (rychlost nezávisí na složitosti soustavy, ale jen na počtu bloků).
- **Nevýhody:** Omezená přesnost (daná tolerancí součástek, šumem a teplotním driftem – typicky $0{,}01\,\%$ až $1\,\%$), absence obecné paměti, pracné přepojování při změně úlohy. Historicky se používaly např. v letectví, kosmonautice a regulaci elektráren.

---

## 3. Hybridní počítače

Hybridní počítače spojují nejdůležitější přednosti **analogových** a **číslicových** počítačů do jednoho celku.

- **Číslicová složka** slouží jako řídicí jednotka, zajišťuje logické operace, ukládání výsledků do paměti, řízení experimentu a komunikaci s uživatelem.
- **Analogová složka** pracuje jako vysoce rychlý koprocesor pro spojitý výpočet soustav diferenciálních rovnic v reálném čase.
- **Hybridní výpočetní soustava je vždy řízena číslicovým počítačem.**

### Spojovací jednotka (rozhraní)
Důležitým prvkem hybridního systému je **spojovací jednotka** (využívající **A/D** a **D/A převodníky**), která obstarává výměnu informací mezi oběma částmi přes 4 typy kanálů:
1. Přenos řídicích povelů (**Číslicový PC $\Rightarrow$ Analogový PC**).
2. Hlášení stavu analogového počítače a předávání logických řídicích signálů (**Analogový PC $\Rightarrow$ Číslicový PC**).
3. Přenos vypočítaných hodnot přes A/D převodník (**Analogový PC $\Rightarrow$ Číslicový PC**).
4. Přenos vypočítaných hodnot a koeficientů přes D/A převodník (**Číslicový PC $\Rightarrow$ Analogový PC**).

Řídicí povely předávané z číslicového počítače do analogového slouží k tomu, aby:
- převáděly analogový počítač do požadovaných pracovních stavů (výchozí podmínky, výpočet, pozastavení),
- udávaly adresy pro jednotlivé počítací prvky a potenciometry,
- řídily průběh analogového výpočetního programu.

```text
  Analogové vstupy ──► [ ADC ] ──► [ Číslicový počítač (ČP) ] ──► [ DAC ] ──► Analogové výstupy
```

*(Tento princip `ADC + ČP + DAC` je dnes základem všech moderních systémů číslicového zpracování signálů – DSP – a průmyslových řídicích systémů.)*

---

## 4. Srovnání číslicových, analogových a hybridních počítačů

| Vlastnost | Číslicový počítač | Analogový počítač | Hybridní počítač |
| :--- | :--- | :--- | :--- |
| **Zpracovávaný signál** | Diskrétní (binární `0`/`1`) | Spojitý (napětí, proud) | Oba (přes ADC / DAC) |
| **Základní stavební prvek** | Logická hradla, tranzistory, CPU | Operační zesilovač, R, C | CPU + operační zesilovače + převodníky |
| **Přesnost výpočtu** | Prakticky neomezená (dána počtem bitů) | Omezená (cca $0{,}01\,\%$–$1\,\%$, šum, drift) | Vysoká v digitální, střední v analogové části |
| **Způsob výpočtu** | Sekvenční (příp. paralelizovaný) | Plně paralelní, v reálném čase | Kombinovaný |
| **Paměť** | Velká a přesná (RAM, ROM, disky) | Prakticky žádná (jen krátkodobě na C) | Plná paměť v číslicové části |
| **Programování** | Softwarové (snadná změna programu) | Hardwarové (propojování bloků) | Softwarové + konfigurace analogové části |
| **Univerzálnost** | Extrémně univerzální | Specializovaný (simulace, dif. rovnice) | Specializovaný (simulátory, reálný čas) |
| **Typické využití** | Běžná výpočetní technika, řízení, věda | Historické simulátory, specializované obvody | Letecké/kosmické simulátory, neuročipy, DSP řízení |

---

## 5. Moderní rozdělení číslicových počítačů

V současnosti se naprostá většina počítačů řadí mezi číslicové a dále se člení podle výkonu, velikosti a určení:

1. **Superpočítače** – nejvýkonnější výpočetní systémy na světě tvořené tisíci až miliony procesorových jader a akcelerátorů (GPU) propojených rychlou sítí. Výkon se měří v petaFLOPS až exaFLOPS ($10^{15}$–$10^{18}$ operací v pohyblivé řádové čárce za sekundu). Použití: předpovědi počasí, klimatické modely, jaderné simulace, kvantová chemie, trénování AI.
2. **Sálové počítače (Mainframe)** – robustní počítače navržené pro extrémní spolehlivost, nepřetržitý provoz (24/7) a masivní paralelní zpracování transakcí (I/O propustnost). Použití: bankovnictví, pojišťovnictví, letové rezervační systémy, státní správa (např. IBM Z).
3. **Servery** – výkonné počítače poskytující síťové služby mnoha klientům (souborové, databázové, webové, virtualizační servery). Vyznačují se redundantními zdroji, pamětmi s korekcí chyb (ECC), diskovými poli RAID a montáží do stojanů (racků).
4. **Pracovní stanice (Workstation)** – vysoce výkonné jednoprocesorové či dvouprocesorové počítače pro jednotlivce v technických oborech (CAD/CAM, 3D modelování, střih videa, vědecké výpočty).
5. **Osobní počítače (PC – Personal Computer)** – univerzální počítače pro běžné uživatele:
   - stolní počítače (*desktop*),
   - přenosné počítače (*notebook*, *ultrabook*),
   - mobilní zařízení (*tablet*, *smartphone*).
6. **Vestavěné a jednočipové počítače (Embedded systémy)** – specializované mikropočítače a mikrokontroléry (MCU – např. rodiny 8051, AVR, PIC, ARM Cortex-M) nebo průmyslové automaty (**PLC**) určené k řízení konkrétního zařízení (pračka, řídicí jednotka motoru v automobilu, tiskárna, router, chytré senzory). Tvoří drtivou většinu všech dnes vyrobených procesorů.
