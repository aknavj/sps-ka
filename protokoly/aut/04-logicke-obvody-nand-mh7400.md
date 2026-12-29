# Úloha č. 4 – Logické obvody NAND (IO MH 7400)

> **Předmět:** AUT | **Téma:** Ověření IO MH 7400 a realizace základních i zadané logické funkce v bázi NAND

## Zadání

1. Ověřte funkci integrovaného obvodu **MH 7400** (čtyři dvouvstupová hradla NAND) a výsledky zapište do pravdivostní tabulky.
2. Pomocí IO MH 7400 realizujte základní logické funkce: **negaci (NOT)**, **součin (AND)**, **součet (OR)** a **negovaný součet (NOR)**. Správnost ověřte pravdivostními tabulkami.
3. Zadanou logickou funkci $Z = (a + \overline{b}) \cdot c + a$ realizujte výhradně prostřednictvím hradel **NAND** a její činnost ověřte pravdivostní tabulkou.

## Použité přístroje a pomůcky

| Poř. č. | Název | Poznámka |
| :-: | :--- | :--- |
| 1 | Integrovaný obvod MH 7400 | 4× dvouvstupové hradlo NAND (TTL, napájení $+5\ \text{V}$: pin 14 = $+U_{CC}$, pin 7 = GND) |
| 2 | Zdroj stejnosměrného napětí | $+5\ \text{V}$ |
| 3 | Logická zkoušečka | Ověřování logických úrovní |
| 4 | Propojovací vodiče | — |

## Teoretický rozbor a schéma zapojení

Hradlo **NAND** tvoří univerzální (úplný) logický systém – s využitím De Morganových zákonů lze z hradel NAND realizovat libovolnou logickou funkci:

- **NOT:** $z = \overline{a} = \overline{a \cdot a}$
- **AND:** $z = a \cdot b = \overline{\overline{a \cdot b}}$
- **OR:** $z = a + b = \overline{\overline{a} \cdot \overline{b}}$
- **NOR:** $z = \overline{a + b} = \overline{\overline{\overline{a} \cdot \overline{b}}}$

Úprava zadané funkce do báze NAND:

$$Z = (a + \overline{b}) \cdot c + a = \overline{\overline{\overline{\overline{a} \cdot b} \cdot c} \cdot \overline{a}}$$

### Zapojení vývodů integrovaného obvodu MH 7400

![Zapojení vývodů integrovaného obvodu MH 7400](obrazky/04-mh7400-schema.png)

### Schémata realizací

**Funkce OR ($z = \overline{\overline{a}\cdot\overline{b}}$):**

![Realizace funkce OR pomocí tří hradel NAND](obrazky/04-nand-realizace-or.png)

**Funkce NAND / AND, NOT a NOR:**

![Značka hradla NAND](obrazky/04-hradlo-nand.png)

![Realizace negace spojením vstupů hradla](obrazky/04-hradlo-not.png)

![Značka hradla NOR](obrazky/04-hradlo-nor.png)

**Zadaná logická funkce $Z$:**

![Realizace zadané logické funkce pomocí čtyř hradel NAND](obrazky/04-nand-zadana-funkce.png)

## Postup měření

1. Připojíme napájecí napětí $+5\ \text{V}$ na vývod 14 a zem (GND) na vývod 7 integrovaného obvodu MH 7400.
2. Postupně ověříme funkci všech čtyř dvouvstupových hradel NAND a naměřené hodnoty zapíšeme do pravdivostní tabulky.
3. Pomocí hradel NAND na obvodu MH 7400 postupně zapojíme a logickou zkoušečkou ověříme základní funkce OR, AND, NOT a NOR.
4. Sestavíme obvod pro zadanou logickou funkci tří proměnných $Z = (a + \overline{b})\cdot c + a$ ze čtyř hradel NAND a porovnáme naměřené výstupní úrovně s teoretickou pravdivostní tabulkou.

## Naměřené hodnoty a výpočty

### Ověření funkce jednotlivých hradel IO MH 7400 (NAND)

| $a$ | $b$ | Hradlo 1 (pin 3) | Hradlo 2 (pin 6) | Hradlo 3 (pin 8) | Hradlo 4 (pin 11) |
| :-: | :-: | :-: | :-: | :-: | :-: |
| 0 | 0 | 1 | 1 | 1 | 1 |
| 0 | 1 | 1 | 1 | 1 | 1 |
| 1 | 0 | 1 | 1 | 1 | 1 |
| 1 | 1 | 0 | 0 | 0 | 0 |

### Realizace základních logických funkcí

| $a$ | $b$ | OR ($a + b$) | AND ($a \cdot b$) | NOR ($\overline{a + b}$) |
| :-: | :-: | :-: | :-: | :-: |
| 0 | 0 | 0 | 0 | 1 |
| 0 | 1 | 1 | 0 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 | 0 |

| $a$ | NOT ($\overline{a}$) |
| :-: | :-: |
| 0 | 1 |
| 1 | 0 |

### Zadaná logická funkce $Z = (a + \overline{b}) \cdot c + a$

| $a$ | $b$ | $c$ | $Z_v$ (vypočteno) | $Z_n$ (naměřeno) |
| :-: | :-: | :-: | :-: | :-: |
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 1 | 0 | 0 | 1 | 1 |
| 1 | 0 | 1 | 1 | 1 |
| 1 | 1 | 0 | 1 | 1 |
| 1 | 1 | 1 | 1 | 1 |

## Závěr

Byla ověřena bezchybná funkce všech čtyř hradel NAND integrovaného obvodu MH 7400. Praktickým zapojením bylo potvrzeno, že pomocí hradel NAND lze realizovat všechny základní logické funkce (NOT, AND, OR, NOR) i složitější kombinační funkci $Z = (a + \overline{b})\cdot c + a$, přičemž všechny naměřené výstupní stavy odpovídaly teoretickým pravdivostním tabulkám.
