# Úloha č. 1 – Astabilní klopný obvod s časovačem NE555

> **Předmět:** EPO | **Téma:** Návrh, zapojení a ověření generátoru obdélníkových impulzů s integrovaným časovačem 555

## Zadání

Navrhněte a zapojte astabilní klopný obvod (generátor impulzů) s integrovaným časovačem **NE555** ve dvou variantách:
1. s periodou $T = 1\,\text{s}$ pro vizuální indikaci pomocí LED,
2. s periodou $T = 500\,\mu\text{s}$ ($f = 2\,\text{kHz}$) pro pozorování výstupního průběhu na osciloskopu.

## Použité přístroje a pomůcky

| Poř. č. | Název | Hodnota / poznámka |
| :-: | :--- | :--- |
| 1 | Integrovaný časovač | NE555 (MAA555) |
| 2 | Rezistor $R_1$ | $1{,}5\,\text{k}\Omega$ |
| 3 | Rezistor $R_{2(1\,\text{s})}$ | $2{,}7\,\text{k}\Omega$ |
| 4 | Rezistor $R_{2(500\,\mu\text{s})}$ | $4{,}7\,\text{k}\Omega$ |
| 5 | Kondenzátor $C_{(1\,\text{s})}$ | $220\,\mu\text{F}$ (elektrolytický) |
| 6 | Kondenzátor $C_{(500\,\mu\text{s})}$ | $68\,\text{nF}$ |
| 7 | Blokovací kondenzátor $C_b$ | $10\,\text{nF}$ (vývod 5 proti GND) |
| 8 | Stabilizátor napětí + napájecí adaptér | Stabilizované napájení $+5\,\text{V}$ (z adaptéru $7{,}5\,\text{V}$) |
| 9 | Indikační LED s předřadným rezistorem | Optická indikace při $T = 1\,\text{s}$ |
| 10 | Osciloskop | Pozorování průběhů na výstupu (vývod č. 3) |

## Teoretický rozbor a schéma zapojení

Astabilní klopný obvod (AKO) s integrovaným časovačem **NE555** pracuje jako samostatný generátor obdélníkových impulzů. Časovací kondenzátor $C$ se nabíjí přes sériovou kombinaci rezistorů $R_1 + R_2$ z napájecího napětí $U_{CC}$ mezi prahovými úrovněmi $\frac{1}{3} U_{CC}$ a $\frac{2}{3} U_{CC}$ a vybíjí se přes rezistor $R_2$ do vybíjecího vývodu č. 7 (*DISCHARGE*).

Doba nabíjení $t_H$, doba vybíjení $t_L$ a celková perioda kmitů $T$ ($\ln 2 \approx 0{,}693 \approx 0{,}7$):

$$t_H = 0{,}693 \cdot (R_1 + R_2) \cdot C, \qquad t_L = 0{,}693 \cdot R_2 \cdot C$$

$$T = t_H + t_L \approx 0{,}7 \cdot (R_1 + 2 R_2) \cdot C \quad \Longrightarrow \quad R_2 = \frac{\dfrac{T}{0{,}7 \cdot C} - R_1}{2}$$

![Schéma zapojení astabilního klopného obvodu s časovačem 555](obrazky/protokol-01-ako-555-schema.png)

**Zapojení vývodů integrovaného obvodu NE555 na schématu:**
- horní napájecí lišta $+U_{CC}$: vývody **4** (`RESET`) a **8** (`VCC`),
- vlevo shora: dělič $R_1$ mezi $+U_{CC}$ a vývod **7** (`DISCHARGE`), $R_2$ mezi vývod **7** a spojené vývody **6** (`THRESHOLD`) + **2** (`TRIGGER`), časovací kondenzátor $C$ proti `GND`,
- dole uprostřed: vývod **1** (`GND`),
- vpravo nahoře: vývod **3** (`OUT` – výstup signálu),
- vpravo dole: vývod **5** (`CONTROL VOLTAGE`), blokovaný kondenzátorem $10\,\text{nF}$ proti `GND`.

## Postup měření

1. Zapojíme obvod podle schématu na nepájivém poli s časovacími součástkami pro první variantu ($R_1 = 1{,}5\,\text{k}\Omega$, $R_2 = 2{,}7\,\text{k}\Omega$, $C = 220\,\mu\text{F}$) a na výstup č. 3 připojíme indikační LED s předřadným rezistorem.
2. Připojíme stabilizované napájení $+5\,\text{V}$ a vizuálně ověříme pravidelné blikání LED s periodou přibližně $1\,\text{s}$.
3. Odpojíme napájení, vyměníme časovací prvky za druhou variantu ($R_2 = 4{,}7\,\text{k}\Omega$, $C = 68\,\text{nF}$) a na výstup č. 3 připojíme sondu osciloskopu.
4. Připojíme napájení, na osciloskopu ověříme obdélníkový průběh výstupního napětí a změříme periodu a střídu impulzů.

## Naměřené hodnoty a výpočty

### Varianta 1 – perioda $T = 1\,\text{s}$ ($C = 220\,\mu\text{F}$, $R_1 = 1\,500\,\Omega$)

$$R_2 = \frac{\dfrac{1}{0{,}7 \cdot 220 \cdot 10^{-6}} - 1\,500}{2} = \frac{6\,494 - 1\,500}{2} \approx 2\,497\,\Omega$$

Zvolena nejbližší normalizovaná řadová hodnota $R_2 = 2{,}7\,\text{k}\Omega$. Skutečná teoretická perioda:

$$T = 0{,}693 \cdot (1\,500 + 2 \cdot 2\,700) \cdot 220 \cdot 10^{-6} = 1{,}05\,\text{s} \implies f \approx 0{,}95\,\text{Hz}$$

### Varianta 2 – perioda $T = 500\,\mu\text{s}$ ($C = 68\,\text{nF}$, $R_1 = 1\,500\,\Omega$)

$$R_2 = \frac{\dfrac{500 \cdot 10^{-6}}{0{,}7 \cdot 68 \cdot 10^{-9}} - 1\,500}{2} = \frac{10\,504 - 1\,500}{2} \approx 4\,502\,\Omega$$

Zvolena nejbližší normalizovaná řadová hodnota $R_2 = 4{,}7\,\text{k}\Omega$. Skutečná teoretická perioda a kmitočet:

$$T = 0{,}693 \cdot (1\,500 + 2 \cdot 4\,700) \cdot 68 \cdot 10^{-9} = 514\,\mu\text{s} \implies f \approx 1{,}95\,\text{kHz}$$

## Závěr

Astabilní klopný obvod s časovačem NE555 byl úspěšně navržen a ověřen v obou frekvenčních pásmech. S hodnotami $C = 220\,\mu\text{F}$ a $R_2 = 2{,}7\,\text{k}\Omega$ generuje obvod pomalé impulzy s periodou cca $1\,\text{s}$ vhodné pro indikaci LED; po záměně součástek na $C = 68\,\text{nF}$ a $R_2 = 4{,}7\,\text{k}\Omega$ generuje stabilní obdélníkový signál o periodě přibližně $500\,\mu\text{s}$ ($f \approx 2\,\text{kHz}$), což bylo potvrzeno pozorováním na osciloskopu.
