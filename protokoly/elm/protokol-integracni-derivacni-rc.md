# Integrační a derivační RC články

> **Předmět:** ELM | **Téma:** Měření amplitudové a fázové frekvenční charakteristiky integračního a derivačního RC článku

## Zadání

Změřte amplitudovou a fázovou frekvenční charakteristiku integračního (dolní propust) a derivačního (horní propust) RC článku v rozsahu kmitočtů $10\,\text{Hz}$ až $1\,\text{MHz}$ při vstupním napětí $U_1 = 1\,\text{V}_{\text{ef}}$. Z naměřených hodnot určete mezní (kritický) kmitočet $f_k$ a porovnejte naměřené průběhy s teoretickým výpočtem.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / typové označení |
| :-: | :--- | :--- |
| 1 | NF generátor (sinusový) | BM 534 |
| 2 | NF generátor (tvarové signály) | NG 1.81 |
| 3 | Dvoukanálový osciloskop | BM 556 (režim X–Y a ČZ) |
| 4 | Čítač kmitočtu | BM 641 |
| 5 | Milivoltmetry | BM 512 (2 ks) |
| 6 | RLC můstek | BM 559 |
| 7 | Přípravek s RC články | Integrační a derivační RC článek |

## Teoretický rozbor a schéma zapojení

- **Napěťový přenos:**
  $$A_N = \frac{U_{2N}}{U_1}, \qquad A\;[\text{dB}] = 20\log A$$
- **Fázový posuv z Lissajousovy elipsy na osciloskopu (režim X–Y):**
  $$\varphi_{XN} = \arcsin\left(\frac{X_N}{X_{MN}}\right), \qquad \varphi_{YN} = \arcsin\left(\frac{Y_N}{Y_{MN}}\right)$$
- **Teoretické charakteristiky** s kritickým kmitočtem $f_k = \dfrac{1}{2\pi R C}$:
  - **Integrační článek (dolní propust, $f_k \approx 460\,\text{Hz}$):**
    $$A_V = \frac{1}{\sqrt{1 + (f/f_k)^2}}, \qquad \varphi_V = -\arctan\left(\frac{f}{f_k}\right)$$
  - **Derivační článek (horní propust, $f_k \approx 1{,}9\,\text{kHz}$):**
    $$A_V = \frac{f / f_k}{\sqrt{1 + (f/f_k)^2}}, \qquad \varphi_V = +\arctan\left(\frac{f_k}{f}\right)$$

```text
  Integrační článek (dolní propust):          Derivační článek (horní propust):

     o-----[ R ]-----+-----o                     o-----||-----+-----o
                     |                                 C      |
    U1             ===== C  U2                  U1          [ R ]  U2
                     |                                        |
     o---------------+-----o                     o------------+-----o
```

## Postup měření

*(Související metodika: [00-prehled-uloh-elm.md – Úloha 11](00-prehled-uloh-elm.md#11-integrační-a-derivační-rc-články))*

1. K měřenému článku připojíme sinusový generátor BM 534, čítač BM 641, vstupní a výstupní milivoltmetr a osciloskop BM 556 v režimu X–Y (kanál A – vstup, kanál B – výstup).
2. V rozsahu $f = 10\,\text{Hz}\text{–}1\,\text{MHz}$ udržujeme konstantní vstupní napětí $U_1 = 1\,\text{V}_{\text{ef}}$ a pro každý kmitočet odečteme výstupní napětí $U_{2N}$ a rozměry Lissajousovy elipsy $X_N, X_{MN}, Y_N, Y_{MN}$.
3. Vypočítáme přenos $A_N$, fázové posuvy $\varphi_{XN}, \varphi_{YN}$ a porovnáme je s teoretickými hodnotami $A_V, \varphi_V$.
4. Pro kontrolu přechodového chování přivedeme na článek obdélníkový signál z generátoru NG 1.81 na podkritickém ($f < 0{,}1 f_k$) a nadkritickém ($f > 10 f_k$) kmitočtu a pozorujeme tvar výstupního napětí.

## Naměřené hodnoty a výpočty

### Integrační RC článek ($U_1 = 1\,\text{V}_{\text{ef}}$, $f_k \approx 460\,\text{Hz}$)

| $f$ [Hz] | $U_{2N}$ [mV] | $X_N$ | $X_{MN}$ | $Y_N$ | $Y_{MN}$ | $A_N$ [-] | $\varphi_{XN}$ [$^\circ$] | $\varphi_{YN}$ [$^\circ$] | $A_V$ [-] | $A_V$ [dB] | $\varphi_V$ [$^\circ$] |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 10 | 950 | 0 | 12,5 | 0 | 15 | 0,95 | 0,00 | 0,00 | 0,99 | -0,08 | -1,24 |
| 20 | 950 | 1 | 14 | 1 | 18 | 0,95 | 4,09 | 3,18 | 0,99 | -0,08 | -2,49 |
| 50 | 950 | 2 | 14 | 2 | 18 | 0,95 | 8,21 | 6,37 | 0,99 | -0,05 | -6,20 |
| 100 | 1000 | 3 | 14 | 3 | 16 | 1,00 | 12,37 | 10,80 | 0,98 | -0,17 | -12,26 |
| 200 | 900 | 6 | 12 | 5 | 14 | 0,90 | 30,00 | 20,92 | 0,93 | -0,65 | -23,45 |
| 500 | 650 | 18 | 24 | 14 | 20 | 0,65 | 48,59 | 44,42 | 0,70 | -3,09 | -47,38 |
| 1 k | 450 | 21 | 26 | 12 | 14 | 0,45 | 53,87 | 58,99 | 0,44 | -7,10 | -65,29 |
| 2 k | 220 | 24 | 26 | 16 | 17 | 0,22 | 67,38 | 70,25 | 0,24 | -12,3 | -77,05 |
| 5 k | 90 | 25 | 26 | 6 | 6 | 0,09 | 74,05 | 90,00 | 0,10 | -20,0 | -84,74 |
| 10 k | 40 | 23 | 24 | 14 | 14 | 0,04 | 73,40 | 90,00 | 0,049 | -26,0 | -87,36 |
| 20 k | 23 | 24 | 24 | 18 | 18 | 0,023 | 90,00 | 90,00 | 0,025 | -32,0 | -88,68 |
| 50 k | 6 | 25 | 25 | 15 | 15 | 0,006 | 90,00 | 90,00 | 0,009 | -40,0 | -89,47 |
| 100 k | 4 | 23 | 23 | 7 | 7 | 0,004 | 90,00 | 90,00 | 0,004 | -47,0 | -89,86 |
| 200 k | 2,1 | 22 | 22 | 4 | 4 | 0,0021 | 90,00 | 90,00 | 0,0024 | -52,0 | -89,95 |
| 500 k | 0,8 | 20 | 20 | 1 | 1 | 0,0008 | 90,00 | 90,00 | 0,0009 | -60,0 | -89,97 |
| 1 M | 0,5 | 26 | 26 | 1 | 1 | 0,0005 | 90,00 | 90,00 | 0,0004 | -67,0 | -89,99 |

### Derivační RC článek ($U_1 = 1\,\text{V}_{\text{ef}}$, $f_k \approx 1{,}9\,\text{kHz}$)

| $f$ [Hz] | $U_{2N}$ [mV] | $X_N$ | $X_{MN}$ | $Y_N$ | $Y_{MN}$ | $A_N$ [-] | $\varphi_{XN}$ [$^\circ$] | $\varphi_{YN}$ [$^\circ$] | $A_V$ [-] | $A_V$ [dB] | $\varphi_V$ [$^\circ$] |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 10 | 7 | 10 | 10 | 15 | 15 | 0,007 | 90,00 | 90,00 | 0,005 | -46,0 | 87,30 |
| 20 | 10 | 13 | 13 | 16 | 16 | 0,010 | 90,00 | 90,00 | 0,010 | -40,0 | 84,60 |
| 50 | 28 | 36 | 36 | 16 | 16 | 0,028 | 90,00 | 90,00 | 0,020 | -33,0 | 76,80 |
| 100 | 40 | 28 | 28 | 16 | 16 | 0,040 | 90,00 | 90,00 | 0,050 | -26,0 | 64,90 |
| 200 | 100 | 27 | 27 | 14 | 14 | 0,100 | 90,00 | 68,90 | 0,100 | -20,0 | 46,90 |
| 500 | 230 | 28 | 30 | 26 | 30 | 0,230 | 68,96 | 60,00 | 0,250 | -12,0 | 23,17 |
| 1 k | 440 | 25 | 28 | 12 | 15 | 0,440 | 63,23 | 53,10 | 0,460 | -7,0 | 12,20 |
| 2 k | 700 | 14 | 18 | 8 | 14 | 0,700 | 51,00 | 34,90 | 0,720 | -3,0 | 6,10 |
| 5 k | 880 | 8 | 22 | 10 | 30 | 0,880 | 21,30 | 19,50 | 0,930 | -0,6 | 2,40 |
| 10 k | 900 | 5 | 22 | 2 | 14 | 0,900 | 13,10 | 8,21 | 0,970 | -0,26 | 1,23 |
| 20 k | 960 | 2 | 24 | 1 | 15 | 0,960 | 4,78 | 3,82 | 1,000 | -0,009 | 0,61 |
| 50 k | 960 | 2 | 24 | 1 | 15 | 0,960 | 4,78 | 3,82 | 1,000 | -0,009 | 0,24 |
| 100 k | 950 | 2 | 24 | 1 | 15 | 0,950 | 4,78 | 3,82 | 1,000 | -0,009 | 0,12 |
| 200 k | 900 | 2 | 24 | 1 | 14 | 0,900 | 4,78 | 4,09 | 1,000 | -0,009 | 0,06 |
| 500 k | 960 | 5 | 25 | 3 | 16 | 0,960 | 11,54 | 10,80 | 1,000 | -0,009 | 0,02 |
| 1 M | 960 | 10 | 25 | 6 | 15 | 0,960 | 23,57 | 23,58 | 1,000 | -0,009 | 0,01 |

### Příklad výpočtu (integrační článek, $f = 500\,\text{Hz}$)

$$A_N = \frac{U_{2N}}{U_1} = \frac{0{,}65}{1{,}0} = 0{,}65, \qquad \varphi_{XN} = \arcsin\left(\frac{18}{24}\right) = 48{,}59^\circ, \qquad \varphi_{YN} = \arcsin\left(\frac{14}{20}\right) = 44{,}42^\circ$$

## Závěr

Naměřené amplitudové a fázové charakteristiky dobře souhlasí s teoretickým modelem pasivních RC filtrů 1. řádu. Integrační článek (dolní propust, $f_k \approx 460\,\text{Hz}$) propouští nízké kmitočty s téměř jednotkovým přenosem a nad mezním kmitočtem jeho přenos klesá se strmostí $-20\,\text{dB/dekádu}$ při fázovém zpoždění blížícím se $-90^\circ$. Derivační článek (horní propust, $f_k \approx 1{,}9\,\text{kHz}$) naopak potlačuje nízké kmitočty a nad $f_k$ přenáší signál s malým fázovým posuvem; nárůst měřeného fázového posuvu nad $500\,\text{kHz}$ je způsoben parazitní vstupní kapacitou osciloskopu a měřicích sond.
