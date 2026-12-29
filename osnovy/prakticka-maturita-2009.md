# Praktická maturitní zkouška – témata, hodnocení a zadání úloh (2008/2009)

> **Téma:** Přehled témat praktické maturitní zkoušky (obory `26-47-M/002` Elektronické počítačové systémy a `26-41-M/002` Elektrotechnika, doba trvání 420 minut), kritéria bodového hodnocení a zadání vybraných úloh pro mikropočítač Atmel AT89C51.

---

## 1. Témata k praktické maturitní zkoušce (1–10)

| Č. | Oficiální téma praktické zkoušky | Související teoretické podklady |
| :---: | :--- | :--- |
| 1 | **Řízení D/A převodníku počítačem v jazyce PASCAL – generování průběhů** | [EPO 14 – D/A a A/D převodníky](../epo/14-prevodniky-da-ad.md), [EPO 22 – Porty PC](../epo/22-periferie-pocitacu.md) |
| 2 | **Řízení krokových motorků počítačem v jazyce PASCAL** | [EPO 22 – Porty PC](../epo/22-periferie-pocitacu.md), [ELN 16 – Spínané zdroje / střídače](../elektronika/16-spinane-zdroje-napeti.md) |
| 3 | **Dynamické buzení displejů počítačem v jazyce PASCAL** | [EPO 21 – Monitory a displeje](../epo/21-monitory-a-displeje.md), [ELN 09 – Optoelektronika](../elektronika/09-optoelektronicke-soucastky.md) |
| 4 | **Generování zvuků počítačem v jazyce PASCAL** | [EPO 20 – Zvukové karty](../epo/20-specialni-karty-pro-pc.md), [ELN 12 – Harmonická analýza](../elektronika/12-harmonicka-analyza.md) |
| 5 | **Řízení motorků mikropočítačem ATMEL** | [EPO 13 – Jednočipové mikropočítače](../epo/13-jednocipove-mikropocitace.md), [EPO 07 – JSA](../epo/07-jazyk-symbolickych-adres.md), [ELN 16 – Střídače](../elektronika/16-spinane-zdroje-napeti.md) |
| 6 | **Řízení D/A převodníku mikropočítačem ATMEL** | [EPO 13 – Jednočipové mikropočítače](../epo/13-jednocipove-mikropocitace.md), [EPO 14 – D/A převodníky](../epo/14-prevodniky-da-ad.md) |
| 7 | **Řízení displejů mikropočítačem ATMEL** | [EPO 13 – Jednočipové mikropočítače](../epo/13-jednocipove-mikropocitace.md), [EPO 07 – JSA](../epo/07-jazyk-symbolickych-adres.md) |
| 8 | **Zámek na kód – mikropočítač ATMEL** | [EPO 13 – Jednočipové mikropočítače](../epo/13-jednocipove-mikropocitace.md), [EPO 07 – JSA](../epo/07-jazyk-symbolickych-adres.md) |
| 9 | **Instalace pracovní stanice – PC** | [EPO 27 – Pracovní stanice v síti](../epo/27-pracovni-stanice-v-pocitacove-siti.md), [EPO 29 – Základní desky](../epo/29-zakladni-desky.md) |
| 10 | **Instalace síťového serveru** | [EPO 24 – Lokální sítě software](../epo/24-lokalni-pocitacove-site-software.md), [EPO 28 – File server](../epo/28-file-server-v-pocitacove-siti.md) |

---

## 2. Kritéria a bodové hodnocení

### Hodnocené oblasti práce (celkem 20 bodů)
- **6 bodů** – teoretický rozbor problematiky, popis funkce, možnosti řešení, náčrty
- **10 bodů** – zapojovací schémata, vývojové diagramy, postup řešení, průběh vlastního programování, funkce, naměřené hodnoty, grafy
- **4 body** – splnění zadání, zpracování úkolu, zhodnocení výsledků

### Klasifikační stupnice

| Bodový zisk | Výsledná známka |
| :---: | :---: |
| **20 – 18 b.** | **1** (výborný) |
| **17 – 14 b.** | **2** (chvalitebný) |
| **13 – 8 b.** | **3** (dobrý) |
| **7 – 4 b.** | **4** (dostatečný) |
| **3 – 0 b.** | **5** (nedostatečný) |

---

## 3. Zadání praktických úloh EPO (mikropočítač Atmel AT89C51)

Níže jsou uvedena zadání vybraných praktických maturitních úloh pro mikropočítač **Atmel (řada 8051 / AT89C51)**.

---

### Úloha 2: Světelné noviny (8místný 16segmentový displej)

**Zadání:**  
Pomocí mikropočítače Atmel zobrazte na **8místném 16segmentovém displeji** pohyblivý nápis (**min. 20 znaků**, posun o 1 znak vlevo každých **$0{,}5\text{ s}$**) s využitím 3 výstupních bran `P1`, `P2`, `P3`:
- **Brána `P1`** ovládá vnější segmenty **A až H** (`P1.0` = segment A, …, `P1.7` = segment H).
- **Brána `P2`** ovládá vnitřní segmenty **K až U** (`P2.0` = segment K, …, `P2.7` = segment U).
- **Brána `P3`** určuje aktivní pozici (místo displeje) zprava podle významu jednotlivých bitů (`P3.0` vpravo, `P3.7` vlevo).
- **Generátor znaků** uložte do paměti programu jako tabulku pro společnou anodu (**SA**) nebo pro společnou katodu (**SK**):
  - na **sudých adresách** data segmentů A až H,
  - na **lichých adresách** data segmentů K až U.
- **Logika řízení:**
  - Pro modul se **společnou anodou (SA):** vyslání log. **`1`** na bit brány `P1`/`P2` rozsvítí daný segment; vyslání log. **`0`** na příslušný bit brány `P3` aktivuje danou pozici.
  - Pro modul se **společnou katodou (SK):** vyslání log. **`0`** na bit brány `P1`/`P2` rozsvítí daný segment; vyslání log. **`1`** na příslušný bit brány `P3` aktivuje danou pozici.

---

### Úloha 3: Maticový displej 16 × 16 LED

**Zadání:**  
Na displeji v matici **$16 \times 16$ LED** vytvořte pohyblivý text nebo grafický obrazec:
- **Řádky** jsou ovládány branami **`P2` a `P3`** v logické **`1`**:
  - horní řádek = `P3.7`, druhý řádek = `P3.6`, třetí řádek = `P3.5`, …, až po spodní řádek = `P2.0`.
- **Sloupce** se řídí bity bran **`P1` a `P0`**:
  - první sloupec zleva = `P1.7`, druhý = `P1.6`, třetí = `P1.5`, …, až po poslední sloupec vpravo = `P0.0`.
- **Dynamické buzení (multiplex):** Celý sloupec 16 LED může svítit najednou; zobrazení celého obrazu (řádků) se realizuje rychlým postupným přepínáním po jednotlivých sloupcích s obnovovací frekvencí **alespoň $25\times$ za sekundu**, aby lidské oko blikání nepostřehlo.
- Kódy znaků či obrazců lze uložit jako tabulku v paměti programu (čtenou instrukcí `MOVC`) nebo generovat přímo algoritmem.

---

### Úloha 7: Trojfázový asynchronní motor (3F ASM)

**Zadání:**  
Pomocí budiče – **trojfázového střídače** proveďte rozběh modelu **3F asynchronního motoru s kotvou nakrátko** v zapojení do hvězdy (**Y**):
1. Rozběh počáteční frekvencí **$25\text{ Hz}$** po dobu **$5\text{ s}$**.
2. Plynulé snižování frekvence na **$10\text{ Hz}$** a udržení otáčení na této frekvenci po dobu **$10\text{ s}$**.
3. Zastavení motoru na dobu **$10\text{ s}$**.
4. Rozběh v **opačném směru** (záměna pořadí fází) stejným způsobem.
5. Řízení napětí v jednotlivých fázích provádějte stejným principem jako u 3F synchronního motoru (tři fázová napětí posunutá o $120^\circ$).

---

### Úloha 8: Jednofázový asynchronní motor (1F ASM)

**Zadání:**  
Pomocí budiče – **jednofázového střídače** proveďte frekvenční regulaci modelu **1F asynchronního motoru** v rozsahu **$20$–$100\text{ Hz}$** následujícími čtyřmi volitelnými tvary napájecího napětí:
1. **Obdélníky $12\text{ V}$ bez mezery.**
2. **Obdélníky $12\text{ V}$ s mezerou** o šířce $1/2$ impulsu.
3. **Schodovitý průběh s mezerou** – schod $5\text{ V}$ a mezera o šířce $1/2$ šířky schodu $12\text{ V}$.
4. **PWM (pulsně šířková modulace)** podle sinusovky s počtem **18 impulsů na periodu**.

**Časový průběh cyklu:**
- Výběr typu řízení proveďte z klávesnice (volby `1` až `4`).
- Motor roztočte na **$50\text{ Hz}$** po dobu **$10\text{ s}$**.
- Plynule zvyšte frekvenci na **$100\text{ Hz}$** během **$20\text{ s}$** a udržte **$5\text{ s}$**.
- Plynule snižujte frekvenci na **$10\text{ Hz}$** během **$40\text{ s}$**.
- Motor zastavte na **$5\text{ s}$** a celý cyklus opakujte.

**Zapojení výstupní brány `P0`:**

| Vývod motoru | `0 V` (aktivní `0`) | `5 V` (aktivní `1`) | `12 V` (aktivní `1`) | Nevyužitý bit |
| :--- | :---: | :---: | :---: | :---: |
| **1. vývod vinutí** | `P0.0` | `P0.2` | `P0.3` | `P0.1` |
| **2. vývod vinutí** | `P0.4` | `P0.6` | `P0.7` | `P0.5` |

- Připojení vývodu vinutí na napájecí napětí **$5\text{ V}$** nebo **$12\text{ V}$** se provede vysláním logické **`1`** na příslušný bit (`P0.2`/`P0.3`, resp. `P0.6`/`P0.7`).
- Sepnutí vývodu vinutí na **$0\text{ V}$** se provede vysláním logické **`0`** na bit `P0.0` (resp. `P0.4`).
