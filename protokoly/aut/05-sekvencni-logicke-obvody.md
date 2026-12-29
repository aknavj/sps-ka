# Úloha č. 5 – Sekvenční logické obvody

> **Předmět:** AUT | **Téma:** Návrh sekvenčních logických obvodů pro řízení hydraulického rozvodu a dvou pásových dopravníků v bázi NAND

## Zadání

1. Navrhněte a prakticky ověřte sekvenční logický obvod (SLO) z hradel **NAND** pro ovládání modelu hydraulického rozvodu tak, aby se výška hladiny udržovala mezi horním snímačem $a$ a dolním snímačem $b$ pomocí dvou čerpadel.
2. Navrhněte sekvenční logický obvod z hradel **NAND** pro samočinné zapínání a vypínání dvou pásových dopravníků ($Y_1, Y_2$) podle polohy dopravovaného břemene snímané čtveřicí snímačů $S_1\text{–}S_4$.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / poznámka |
| :-: | :--- | :--- |
| 1 | Stavebnice logických obvodů | IO MH 7400 (hradla NAND) |
| 2 | Model hydraulického rozvodu | Nádrž se dvěma snímači hladiny ($a, b$) a dvěma čerpadly |
| 3 | Propojovací vodiče | — |

## Teoretický rozbor a schéma zapojení

Sekvenční logický obvod využívá zpětnou vazbu z výstupu do vstupní části, díky níž výstupní stav závisí nejen na aktuální kombinaci vstupů, ale i na předchozím stavu obvodu (paměťová funkce).

### Úloha 1 – Ovládání hydraulického rozvodu

- Hladina pod dolním snímačem ($a = 0, b = 0$): zapíná se plnicí čerpadlo č. 1 ($Y = 1, \overline{Y} = 0$).
- Stoupání hladiny mezi snímači ($a = 0, b = 1, Y_{\text{zp}} = 1$): zpětná vazba udržuje čerpadlo č. 1 v chodu.
- Dosažení horního snímače ($a = 1, b = 1$): čerpadlo č. 1 se vypíná ($Y = 0$) a spouští se přečerpávací čerpadlo č. 2 ($\overline{Y} = 1$).
- Klesání hladiny mezi snímači ($a = 0, b = 1, Y_{\text{zp}} = 0$): zpětná vazba udržuje v chodu čerpadlo č. 2 až do poklesu pod dolní snímač $b$.

![Model hydraulického rozvodu se snímači hladiny a, b a čerpadly č. 1 a č. 2](obrazky/05-hydraulicky-rozvod-model.png)

![Blokové schéma sekvenčního logického obvodu hydraulického rozvodu](obrazky/05-hydraulicky-rozvod-schema.jpg)

### Úloha 2 – Ovládání dvou pásových dopravníků

Snímače $S_1\text{–}S_4$ nabývají logické 1 při přítomnosti břemene; výstupy $Y_1 = 1$, resp. $Y_2 = 1$ spouštějí první, resp. druhý dopravník. Pomocí paměťových zpětnovazebních signálů $Y_{1p}, Y_{2p}$ zůstává příslušný dopravník v chodu i mezi jednotlivými snímači.

![Blokové schéma řízení prvního dopravníku Y1 pomocí hradel NAND](obrazky/05-dopravniky-schema-y1.jpg)

![Blokové schéma řízení druhého dopravníku Y2 pomocí hradel NAND](obrazky/05-dopravniky-schema-y2.jpg)

## Postup měření

1. Pro obě úlohy sestavíme přechodové pravdivostní tabulky se zahrnutím zpětnovazebních proměnných ($Y_{\text{zp}}$, resp. $Y_{1p}, Y_{2p}$).
2. Hodnoty přepíšeme do Karnaughových map, provedeme minimalizaci a De Morganovými zákony převedeme logické rovnice do báze NAND.
3. Podle blokového schématu první úlohy zapojíme řízení čerpadel na stavebnici logických obvodů a připojíme jej k modelu hydraulického rozvodu.
4. Ověříme plynulé cyklické udržování výšky hladiny mezi snímači $a$ a $b$. Druhou úlohu vyhodnotíme teoreticky.

## Naměřené hodnoty a výpočty

### Úloha 1 – Hydraulický rozvod

#### Přechodová tabulka

| $a$ | $b$ | $Y_{\text{zp}}$ | $Y$ (čerpadlo 1) | $\overline{Y}$ (čerpadlo 2) |
| :-: | :-: | :-: | :-: | :-: |
| 0 | 0 | 0 | 1 | 0 |
| 0 | 1 | 1 | 1 | 0 |
| 1 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 0 | 1 |

#### Karnaughova mapa a logická funkce pro výstup $Y$

| $a \setminus b Y_{\text{zp}}$ | $00$ | $01$ | $11$ | $10$ |
| :-: | :-: | :-: | :-: | :-: |
| **0** | 1 | $\times$ | 1 | 0 |
| **1** | $\times$ | $\times$ | 0 | $\times$ |

$$Y = \overline{b} + \overline{a} \cdot Y_{\text{zp}} = \overline{b \cdot \overline{\overline{a} \cdot Y_{\text{zp}}}}$$

### Úloha 2 – Pásové dopravníky

#### Přechodová tabulka

| $S_1$ | $S_2$ | $S_3$ | $S_4$ | $Y_{1p}$ | $Y_{2p}$ | $Y_1$ | $Y_2$ |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 0 | 1 | 0 | 1 | 0 |
| 0 | 0 | 1 | 0 | 1 | 0 | 0 | 1 |
| 0 | 0 | 0 | 1 | 0 | 1 | 0 | 0 |

#### Karnaughova mapa a funkce pro dopravník 1 ($Y_1$)

| $S_3 \setminus S_1 Y_{1p}$ | $10$ | $01$ | $00$ | $11$ |
| :-: | :-: | :-: | :-: | :-: |
| **0** | 1 | 1 | 0 | $\times$ |
| **1** | 0 | $\times$ | $\times$ | $\times$ |

$$Y_1 = S_1 + \overline{S_3} \cdot Y_{1p} = \overline{\overline{S_1} \cdot \overline{\overline{S_3} \cdot Y_{1p}}}$$

#### Karnaughova mapa a funkce pro dopravník 2 ($Y_2$)

| $S_4 \setminus S_3 Y_{2p}$ | $10$ | $01$ | $00$ | $11$ |
| :-: | :-: | :-: | :-: | :-: |
| **0** | 1 | 1 | 0 | $\times$ |
| **1** | 0 | $\times$ | $\times$ | $\times$ |

Analogicky k prvnímu dopravníku odpovídá spuštění druhého dopravníku při $S_3 = 1$ a zastavení při $S_4 = 1$ sekvenční rovnice v bázi NAND:

$$Y_2 = S_3 + \overline{S_4} \cdot Y_{2p} = \overline{\overline{S_3} \cdot \overline{\overline{S_4} \cdot Y_{2p}}}$$

## Závěr

Řízení modelu hydraulického rozvodu bylo úspěšně navrženo v bázi NAND a prakticky ověřeno: zpětnovazební sekvenční obvod spolehlivě přepínal čerpadla č. 1 a č. 2 a udržoval hladinu v nádrži mezi snímači $a$ a $b$. U druhé úlohy (ovládání dvou pásových dopravníků) byl zpracován kompletní teoretický návrh pomocí přechodové tabulky, Karnaughových map a realizace v bázi NAND.
