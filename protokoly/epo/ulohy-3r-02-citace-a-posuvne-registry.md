# Laboratorní úlohy – Čítače a posuvné registry (3. ročník)

> **Předmět:** EPO | **Téma:** Asynchronní, desítkové, šestnáctkové a vratné synchronní čítače; posuvné registry

---

## Část A: Čítače

### 1. Asynchronní dvojkové čítače

**Zadání:**
Dle schématu zapojte 4bitové čítače s klopnými obvody **JK (7473)** a **D (7474)** se směrem čítání nahoru i dolů. Pomocí nulovacích vstupů $R$ (příp. nastavovacích vstupů $S$) a hradel **NAND 7400** zkraťte modul čítání na:

$$M' = 10_D,\; 11_D,\; 12_D,\; 13_D,\; 14_D,\; 15_D$$

### 2. Desítkové čítače a hodiny

**Zadání:**

- **Varianta A (hodiny):** Dle schématu zapojte 4řádový čítač se $2 \times \text{IO 7493}$ v řádu minut a $2 \times \text{IO 7490}$ v řádu hodin. Nulovacími vstupy zkraťte modul na $M' = 24_D\;60_D$, čímž při $1\,\text{s}$ impulzech získáte jednoduché hodiny. Případně jiným zkrácením modulů vytvořte 12h formát zobrazení hodin (`AM`/`PM`), kalendář na 7 dnů v týdnu, 31 dnů v měsíci apod.
- **Varianta B (desítkový 4řádový čítač):** Dle schématu zapojte 4řádový čítač s **IO 7490** s modulem čítání $M = 10\,000_D$ a nulovacími vstupy jej zkraťte na $M' = 24\;60_D$ pro jednoduché hodiny.

### 3. Šestnáctkové čítače

**Zadání:**
Dle schématu zapojte 4řádový čítač s **IO 7493** s modulem čítání $M = 10\,000_H$, pak nulovacími vstupy zkraťte modul čítání na $M' = \text{4E20}_H$.

### 4. Vratné synchronní desítkové čítače

**Zadání:**
Dle schématu zapojte 2řádový čítač s **IO 74192** s modulem čítání $M = 100_D$. Vyzkoušejte oba směry čítání řízené přepínačem z hradel **NAND 7400**. Pomocí RS klopného obvodu ovládejte čítání v rozmezí $15_D\text{ až }84_D$ obousměrně.

### 5. Vratné synchronní šestnáctkové čítače

**Zadání:**
Dle schématu zapojte 2řádový čítač s **IO 74193** s modulem čítání $M = 100_H$. Vyzkoušejte oba směry čítání řízené přepínačem z hradel **NAND 7400**. Pomocí RS klopného obvodu ovládejte čítání v rozmezí $2\text{A}_H\text{ až }\text{E3}_H$ obousměrně.

### Poznámky k čítačům

- Na vstup čítače přivádějte impulzy tlačítkem (s ošetřením logických úrovní) nebo z generátoru TTL (popř. vydělit 10).
- Na výstup čítačů připojte modul 7segmentového LED displeje s dekodérem v šestnáctkové (desítkové) soustavě.
- Vyzkoušejte způsoby zastavení (blokování) čítání, nulování, předvolby apod. ovládané spínači.

---

## Část B: Posuvné registry

### 1. Posuvné registry s JK a D klopnými obvody

**Zadání:**
Dle schématu zapojte 4bitové posuvné registry s klopnými obvody **JK (7473)** a **D (7474)** se směry posuvu vpravo a vlevo. Vhodným zpětným propojením vytvořte kruhový (cyklický) posuvný registr.

### 2. Integrované posuvné registry s posuvem vpravo

**Zadání:**
Dle schématu zapojte 5bitový registr **7496** a 8bitový registr **74164** a ověřte jejich funkci podle pravdivostní tabulky v katalogu. Dále pomocí hradel **NAND 7400** ovládejte datový vstup tak, aby se přepínačem změnil obyčejný registr na kruhový.

### 3. Integrované vratné posuvné registry

**Zadání:**
Dle schématu zapojte 8bitový vratný registr **74198** a ověřte jeho funkci podle pravdivostní tabulky v katalogu. Přepínačem sestaveným z hradel **NAND 7400** měňte směr posuvu dat.

### Poznámky k posuvným registrům

- Na hodinový vstup přivádějte impulzy tlačítkem (s ošetřením logických úrovní) nebo z NF generátoru TTL (příp. vydělit 10).
- Na výstupy připojte modul s řetězem LED (příp. sedmisegmentovým displejem) pro zobrazení stavu.
