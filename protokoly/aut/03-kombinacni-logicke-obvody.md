# Úloha č. 3 – Kombinační logické obvody

> **Předmět:** AUT | **Téma:** Návrh a ověření kombinačních logických obvodů pro ovládání návěstidla a signalizaci vytížení dopravníků

## Zadání

1. Navrhněte kombinační logický obvod pro ovládání světel železničního návěstidla ($x$ – zelená, $y$ – červená, $z$ – modrá) podle polohy tří výhybek $a, b, c$ a ověřte jej na stavebnici logických obvodů.
2. Navrhněte kombinační logický obvod pro signalizaci vytížení čtyř dopravníků $D_1$ až $D_4$, které dopravují materiál ze zásobníků $z_1\text{–}z_4$ na centrální dopravník. Výstupní signál $S$ má nabývat logické 1, pokud jsou v činnosti 2 a více dopravníků.

## Použité přístroje a pomůcky

| Poř. č. | Název | Poznámka |
| :-: | :--- | :--- |
| 1 | Stavebnice logických obvodů | Praktické ověření logického obvodu návěstidla |
| 2 | Propojovací vodiče | — |

## Teoretický rozbor a schéma zapojení

### Úloha 1 – Ovládání světel návěstidla

- **Vstupy (polohy výhybek):** $a, b, c \in \{0, 1\}$.
- **Výstupy (světla návěstidla):**
  - **Jízda rovně** ($a=1, b=1, c=1$): svítí zelená ($x = 1, y = 0, z = 0$).
  - **Jízda do odbočky** ($a=0, b=0, c \in \{0, 1\}$): svítí zelená a modrá ($x = 1, y = 0, z = 1$).
  - **Stůj** (ostatní nepřípustné polohy výhybek): svítí červená ($x = 0, y = 1, z = 0$).

![Stavy světel návěstidla](obrazky/03-navestidlo-stavy.jpg)

![Schéma výhybek a připojení návěstidla k logickému obvodu](obrazky/03-navestidlo-vyhybky.jpg)

![Blokové schéma logického obvodu návěstidla](obrazky/03-navestidlo-blokove-schema.jpg)

### Úloha 2 – Signalizace vytížení dopravníků

Výstupní signál $S = 1$ nastává tehdy, když jsou současně v provozu alespoň dva ze čtyř dopravníků $D_1$ ($a$), $D_2$ ($b$), $D_3$ ($c$), $D_4$ ($d$).

![Schéma čtyř dopravníků ze zásobníků z1 až z4](obrazky/03-dopravniky-schema.jpg)

![Blokové schéma logického obvodu vytížení dopravníků](obrazky/03-dopravniky-blokove-schema.png)

## Postup měření

1. Podle zadaných podmínek obou úloh sestavíme pravdivostní tabulky pro všechny kombinace vstupních proměnných.
2. Hodnoty z pravdivostních tabulek přeneseme do Karnaughových map a provedeme minimalizaci výstupních funkcí.
3. Podle minimalizovaných logických rovnic nakreslíme bloková schémata obou kombinačních obvodů.
4. První úlohu (ovládání návěstidla) sestavíme na stavebnici logických obvodů a pro všech 8 kombinací vstupů $a, b, c$ ověříme správnost výstupů $x, y, z$.

## Naměřené hodnoty a výpočty

### Úloha 1 – Ovládání světel návěstidla

#### Pravdivostní tabulka

| $a$ | $b$ | $c$ | $x$ (zelená) | $y$ (červená) | $z$ (modrá) |
| :-: | :-: | :-: | :-: | :-: | :-: |
| 0 | 0 | 0 | 1 | 0 | 1 |
| 0 | 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 |

#### Karnaughovy mapy a minimalizované rovnice

**Výstup $x$ (zelená):**

| $c \setminus ab$ | $00$ | $01$ | $11$ | $10$ |
| :-: | :-: | :-: | :-: | :-: |
| **0** | 1 | 0 | 0 | 0 |
| **1** | 1 | 0 | 1 | 0 |

$$x = \overline{a}\cdot\overline{b} + a\cdot b\cdot c = z + a\cdot b\cdot c$$

**Výstup $y$ (červená):**

| $c \setminus ab$ | $00$ | $01$ | $11$ | $10$ |
| :-: | :-: | :-: | :-: | :-: |
| **0** | 0 | 1 | 1 | 1 |
| **1** | 0 | 1 | 0 | 1 |

$$y = \overline{a}\cdot b + a\cdot\overline{b} + b\cdot\overline{c} = \overline{x}$$

**Výstup $z$ (modrá):**

| $c \setminus ab$ | $00$ | $01$ | $11$ | $10$ |
| :-: | :-: | :-: | :-: | :-: |
| **0** | 1 | 0 | 0 | 0 |
| **1** | 1 | 0 | 0 | 0 |

$$z = \overline{a}\cdot\overline{b}$$

### Úloha 2 – Signalizace vytížení dopravníků

#### Pravdivostní tabulka

| $D_1$ ($a$) | $D_2$ ($b$) | $D_3$ ($c$) | $D_4$ ($d$) | $S$ |
| :-: | :-: | :-: | :-: | :-: |
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 0 | 1 | 0 |
| 0 | 0 | 1 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 1 |
| 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 1 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 0 | 1 | 1 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 0 | 1 | 1 |
| 1 | 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

#### Karnaughova mapa a minimalizovaná rovnice

| $ab \setminus cd$ | $00$ | $01$ | $11$ | $10$ |
| :-: | :-: | :-: | :-: | :-: |
| **00** | 0 | 0 | 1 | 0 |
| **01** | 0 | 1 | 1 | 1 |
| **11** | 1 | 1 | 1 | 1 |
| **10** | 0 | 1 | 1 | 1 |

$$S = c\cdot d + b\cdot c + b\cdot d + a\cdot d + a\cdot c + a\cdot b$$

## Závěr

Obě úlohy byly teoreticky vyřešeny pomocí pravdivostních tabulek a minimalizace v Karnaughových mapách. U první úlohy (ovládání světel železničního návěstidla) byla funkce logického obvodu rovněž prakticky ověřena na stavebnici logických obvodů, přičemž všechny výstupní stavy souhlasily s pravdivostní tabulkou. U druhé úlohy (vytížení dopravníků) vede minimalizace k symetrickému součtu všech šesti dvojic vstupních signálů, který spolehlivě indikuje současný běh dvou a více dopravníků.
