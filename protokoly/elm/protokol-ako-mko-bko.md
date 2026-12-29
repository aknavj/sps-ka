# Klopné obvody s tranzistory (AKO, BKO, MKO)

> **Předmět:** ELM | **Téma:** Zapojení, měření a osciloskopické ověření astabilního, bistabilního a monostabilního klopného obvodu s bipolárními tranzistory

## Zadání

1. Zapojte symetrický astabilní klopný obvod (AKO) s bipolárními tranzistory pro kmitočet $f = 1\,\text{Hz}$, do kolektorových obvodů zařaďte svítivé diody (LED) a ověřte jeho funkci. Při vyšším kmitočtu (v řádu kHz) změřte a zakreslete z osciloskopu průběhy napětí v kolektorech a bázích obou tranzistorů.
2. Zapojte bistabilní klopný obvod (BKO) s tranzistory, ověřte jeho překlápění a změřte průběhy na osciloskopu.
3. Zapojte monostabilní klopný obvod (MKO) s tranzistory a změřte průběhy na osciloskopu.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / poznámka |
| :-: | :--- | :--- |
| 1 | Stabilizovaný zdroj stejnosměrného napětí | $+5\,\text{V}$ / $+12\,\text{V}$ |
| 2 | Dvoukanálový osciloskop | Sledování průběhů na bázích a kolektorech |
| 3 | Generátor impulsů / NF generátor | Spouštění BKO a MKO |
| 4 | Nepájivé pole a sada součástek | 2× NPN tranzistor (např. KC 238), rezistory, kondenzátory, LED diody |

## Teoretický rozbor a schéma zapojení

- **AKO (astabilní klopný obvod):** Nemá žádný stabilní stav a periodicky se překlápí mezi dvěma kvazistabilními stavy. Doby, po které jsou tranzistory střídavě uzavřeny, určují časové konstanty bázových RC článků ($\ln 2 \approx 0{,}693$):
  $$\tau_1 = R_{B1} \cdot C_1, \qquad \tau_2 = R_{B2} \cdot C_2, \qquad T \approx 0{,}693 \cdot (R_{B1} C_1 + R_{B2} C_2)$$
  Pro symetrický AKO ($R_{B1} = R_{B2} = R_B$, $C_1 = C_2 = C$):
  $$T \approx 1{,}386 \cdot R_B C, \qquad f = \frac{1}{T}$$

- **BKO (bistabilní klopný obvod):** Má dva stabilní stavy a mění stav pouze působením vnějšího spouštěcího impulsu. S dynamickým (čítacím) vstupem pracuje jako dělič kmitočtu dvěma ($f_{\text{výst}} = f_{\text{vst}} / 2$).

- **MKO (monostabilní klopný obvod):** Má jeden stabilní a jeden dočasný (nestabilní) stav. Po přivedení spouštěcího impulsu přejde na dobu $t_i \approx 0{,}693 \cdot R C$ do nestabilního stavu a poté se samočinně vrací do klidového stavu (doba mezi budicími impulsy nesmí klesnout pod zotavovací dobu obvodu).

### Principiální schéma symetrického AKO s tranzistory

```text
          +Ucc
           |-------+---------+---------+
           |       |         |         |
         [Rc1]   [Rb1]     [Rb2]     [Rc2]
           |       |         |         |
           +---||--+         +--||-----+
           |   C1  \       /   C2      |
           |        \     /            |
           |         \   /             |
           |          \ /              |
           |          / \              |
           |         /   \             |
           +--------+     +------------+
           |                           |
         |/ C                         C \|
    T1 --| B                           B |-- T2
         |\ E                         E /|
           |                           |
          GND                         GND
```

## Postup měření

1. **AKO:** Navrhneme hodnoty součástek pro $f = 1\,\text{Hz}$ (s LED v kolektorech), zapojíme symetrický AKO a ověříme střídavé blikání LED. Poté vyměníme kondenzátory za menší kapacity (kmitočet v řádu kHz), odpojíme LED a na osciloskopu změříme periodu a zakreslíme průběhy napětí na kolektorech a bázích obou tranzistorů.
2. **BKO:** Zapojíme bistabilní klopný obvod s tranzistory, přivedeme spouštěcí impulsy a na osciloskopu ověříme překlápění a dělení vstupního kmitočtu dvěma.
3. **MKO:** Zapojíme monostabilní klopný obvod, přivedeme spouštěcí impulsy z generátoru a na osciloskopu změříme délku výstupního impulsu v závislosti na hodnotách $R$ a $C$.

## Naměřené hodnoty a výpočty

### Návrh součástek pro symetrický AKO

**Varianta pro $f = 1\,\text{Hz}$ ($T = 1\,\text{s}$):**
Zvolíme $R_B = 10\,\text{k}\Omega$ a kolektorové rezistory $R_C = 470\,\Omega$ (v sérii s LED):

$$C = \frac{T}{1{,}386 \cdot R_B} = \frac{1}{1{,}386 \cdot 10^4} \approx 72{,}2\,\mu\text{F} \quad (\text{zvolena řadová hodnota } C = 68\,\mu\text{F})$$

Kontrola periody pro $C = 68\,\mu\text{F}$:

$$T = 1{,}386 \cdot 10^4 \cdot 68 \cdot 10^{-6} = 0{,}94\,\text{s} \implies f \approx 1{,}06\,\text{Hz}$$

**Varianta pro $f \approx 1\,\text{kHz}$ ($T = 1\,\text{ms}$):**
Při $R_B = 10\,\text{k}\Omega$ zvolíme $C = 68\,\text{nF}$:

$$T = 1{,}386 \cdot 10^4 \cdot 68 \cdot 10^{-9} = 0{,}94\,\text{ms} \implies f \approx 1{,}06\,\text{kHz}$$

### Návrh délky impulsu MKO

Pro $R = 10\,\text{k}\Omega$ a $C = 100\,\text{nF}$ činí teoretická šířka výstupního impulsu:

$$t_i \approx 0{,}693 \cdot R \cdot C = 0{,}693 \cdot 10^4 \cdot 100 \cdot 10^{-9} = 0{,}693\,\text{ms}$$

## Závěr

Praktickým zapojením a osciloskopickým měřením byla ověřena činnost všech tří základních typů tranzistorových klopných obvodů:
- **AKO** pracuje jako samostatný generátor obdélníkového signálu bez stabilního stavu, jehož perioda je přímo úměrná časovým konstantám $R_B C$.
- **BKO** disponuje dvěma stabilními stavy, mezi nimiž se překlápí vnějšími spouštěcími impulsy a pracuje jako dělič kmitočtu dvěma.
- **MKO** setrvává v jednom stabilním stavu a po vybuzení generuje výstupní impuls definované délky $t_i \approx 0{,}693 \cdot R C$, načež se sám vrací do klidového stavu.
