# Laboratorní úlohy – Atmel AT89C52: Řízení motorů (3. ročník)

> **Předmět:** EPO | **Téma:** Mikrokontrolér AT89C52 – řízení krokového motoru SMR 300-100, 3f synchronního motoru, 3f a 1f asynchronního motoru

---

## 1. Krokový motor (SMR 300-100)

**Zadání:**
Pomocí budiče připojeného k bráně `P0` roztočte krokový motor **SMR 300-100** podle následujícího cyklu, který se opakuje:
1. $30$ kroků vlevo rychlostí $2\text{ kroky / }1\,\text{s}$,
2. zastavení na $3\,\text{s}$,
3. $15$ kroků vpravo rychlostí $2\text{ kroky / }1{,}5\,\text{s}$,
4. zastavení na $2\,\text{s}$.

### Mapování brány `P0` a způsoby řízení

| Bit brány `P0` | `P0.0` | `P0.1` | `P0.2` | `P0.3` | `P0.4` | `P0.5` | `P0.6` | `P0.7` |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| **Vinutí fáze** | $F_1$ | $F_2$ | $F_3$ | $F_4$ | $F_1^*$ | $F_2^*$ | $F_3^*$ | $F_4^*$ |

*(Hvězdičkou je označen druhý krokový motor.)*

- **Logika spínání:** Vysláním log. `0` na příslušný bit se vinutí sepne, vyslání log. `1` vinutí zablokuje. Sepnutí fází je indikováno řetězem 8 LED.
- **Výběr řízení z klávesnice (`4` / `8`):**
  - **Čtyřtaktní řízení (kód 2–2):** současné napájení dvou sousedních vinutí.
  - **Osmitaktní řízení (kód 1–2):** střídavé napájení jednoho a dvou sousedních vinutí (docílí se polovičního kroku).
- **Bezpečnostní omezení:** Nesmí dojít k současnému sepnutí dvou protějších fází ani více než dvou fází najednou.

---

## 2. Trojfázový synchronní motor (3f SM)

**Zadání:**
Pomocí budiče (3f střídače) proveďte rozběh modelu **3f synchronního motoru** v zapojení do hvězdy (**Y**) podle následujícího cyklu (opakuje se od začátku):
1. rozběh vpravo počáteční frekvencí $\frac{1}{3}\,\text{Hz}$ po dobu $10\,\text{s}$,
2. plynulé zvýšení frekvence na $5\,\text{Hz}$ za $40\,\text{s}$,
3. ustálený chod na $5\,\text{Hz}$ po dobu $5\,\text{s}$,
4. plynulé snížení frekvence na $\frac{1}{3}\,\text{Hz}$ za $40\,\text{s}$,
5. zastavení na $3\,\text{s}$,
6. stejný cyklus pro otáčení vlevo.

### Mapování brány `P0`

| Bit brány `P0` | `P0.0` | `P0.1` | `P0.2` | `P0.3` | `P0.4` | `P0.5` | `P0.6` | `P0.7` |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| **Fáze a úroveň** | $-12\,\text{V}$ ($L_1$) | $+12\,\text{V}$ ($L_1$) | *(nevyužito)* | $-12\,\text{V}$ ($L_2$) | $+12\,\text{V}$ ($L_2$) | *(nevyužito)* | $-12\,\text{V}$ ($L_3$) | $+12\,\text{V}$ ($L_3$) |

- **Logika spínání:** Vysláním log. `1` se sepne příslušná napěťová úroveň, vysláním log. `0` se zablokuje.
- **Kritické upozornění:** Při současném vyslání dvou log. `1` do obou napěťových úrovní téže fáze dojde ke **zkratu a zničení měniče!**
- **Stav `00` (obě nuly u jedné fáze):** výstupní napětí je $0\,\text{V}$ (svítí obě indikační LED polovičním jasem; při $+12\,\text{V}$ svítí červená LED, při $-12\,\text{V}$ zelená LED).
- **Způsoby řízení (volba z klávesnice `6` / `C`):**
  - **6taktní řízení:** sepnutí vinutí na $+12\,\text{V}$ trvá $\frac{1}{2}$ periody a na $-12\,\text{V}$ druhou $\frac{1}{2}$ periody.
  - **12taktní řízení:** $1$ takt $0\,\text{V}$ $\to$ $5$ taktů $+12\,\text{V}$ $\to$ $1$ takt $0\,\text{V}$ $\to$ $5$ taktů $-12\,\text{V}$. Poskytuje na nízkých frekvencích plynulejší chod (menší krok) a napěťový průběh bližší sinusovce.
  - Následující fáze je vždy časově zpožděna o $\frac{1}{3}$ periody (fázový posun $120^\circ$).

---

## 3. Trojfázový asynchronní motor (3f ASM)

**Zadání:**
Pomocí budiče (3f střídače) proveďte rozběh modelu **3f asynchronního motoru s kotvou nakrátko** v zapojení **Y**:
1. rozběh počáteční frekvencí $25\,\text{Hz}$ po dobu $5\,\text{s}$,
2. plynulé snížení frekvence na $10\,\text{Hz}$,
3. chod na $10\,\text{Hz}$ po dobu $10\,\text{s}$,
4. zastavení na $10\,\text{s}$,
5. stejný rozběh v opačném směru.

Řízení napětí v jednotlivých fázích na bráně `P0` je shodné jako u 3f synchronního motoru (viz úloha č. 2 výše, včetně ochrany proti zkratu).

---

## 4. Jednofázový asynchronní motor (1f ASM)

**Zadání:**
Pomocí budiče (1f střídače) proveďte frekvenční regulaci modelu **1f asynchronního motoru** v rozsahu $20\text{–}100\,\text{Hz}$ čtyřmi tvary napájecího napětí (výběr z klávesnice klávesami `1` až `4`):

1. **Obdélníky $12\,\text{V}$ bez mezery.**
2. **Obdélníky $12\,\text{V}$ s mezerou** o šířce $\frac{1}{2}$ impulzu.
3. **Schody s mezerou:** schod $5\,\text{V}$ a mezera o šířce $\frac{1}{2}$ schodu $12\,\text{V}$.
4. **PWM (pulzně šířková modulace)** podle sinusovky s počtem $18$ impulzů na periodu.

**Rychlostní profil (opakující se cyklus):**
1. roztočení na $50\,\text{Hz}$ po dobu $10\,\text{s}$,
2. plynulé zvýšení na $100\,\text{Hz}$ za $20\,\text{s}$,
3. udržení na $100\,\text{Hz}$ po dobu $5\,\text{s}$,
4. plynulé snížení na $10\,\text{Hz}$ za $40\,\text{s}$,
5. zastavení na $5\,\text{s}$.

### Mapování brány `P0`

| Bit brány `P0` | `P0.0` | `P0.1` | `P0.2` | `P0.3` | `P0.4` | `P0.5` | `P0.6` | `P0.7` |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| **Vývod a úroveň** | $0\,\text{V}$ (1. vývod) | *(nevyužito)* | $5\,\text{V}$ (1. vývod) | $12\,\text{V}$ (1. vývod) | $0\,\text{V}$ (2. vývod) | *(nevyužito)* | $5\,\text{V}$ (2. vývod) | $12\,\text{V}$ (2. vývod) |

- Sepnutí na napájecí napětí $5\,\text{V}$ nebo $12\,\text{V}$ se provede vysláním log. `1` na příslušný bit.
- Vyslání log. `0` na `P0.0`, resp. `P0.4`, sepne příslušný vývod vinutí na $0\,\text{V}$.
