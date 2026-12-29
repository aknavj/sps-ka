# Úloha č. 1 – Měření RLC rezonančních křivek

> **Předmět:** ELM | **Téma:** Měření impedančních a fázových rezonančních křivek paralelního a sériového RLC obvodu měřičem BM 538

## Zadání

1. Vysokofrekvenčním měřičem impedance BM 538 změřte závislost impedance $Z$ a fázového posuvu $\varphi$ daných RLC obvodů na frekvenci a z naměřených hodnot sestrojte grafické rezonanční křivky pro impedanci a fázi.
2. Z naměřených křivek určete typ obvodu (sériový / paralelní), činitel jakosti $Q$, ztrátový činitel $\tan\delta$ a prvky náhradního obvodu ($R, L, C$).
3. Porovnejte chování sériového a paralelního RLC obvodu z hlediska impedance a fáze a uveďte jejich praktické využití.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / typové označení |
| :-: | :--- | :--- |
| 1 | Vysokofrekvenční měřič impedance a fáze se sondou | BM 538 |
| 2 | Čítač kmitočtu | BK 130 |
| 3 | Sériový RLC obvod | — |
| 4 | Paralelní RLC obvod | — |

## Teoretický rozbor a schéma zapojení

$$Z = Z_0 \cdot 10^{\pm \text{dB}/20}, \qquad F = \frac{f}{f_0} - \frac{f_0}{f}$$

$$B_3 = f_{3\,\text{nadr}} - f_{3\,\text{podr}}, \qquad Q_3 = \frac{f_0}{B_3}$$

$$Q_6 = \frac{f_0}{B_6}\sqrt{3}, \qquad Q_{10} = \frac{f_0}{B_{10}}\sqrt{9}, \qquad Q_{20} = \frac{f_0}{B_{20}}\sqrt{99}$$

$$Q = \frac{Q_3 + Q_6 + Q_{10} + Q_{20}}{4}, \qquad \tan\delta = \frac{1}{Q}$$

**Prvky náhradního obvodu** ($\omega_0 = 2\pi f_0$, $R_s = Z_0$ pro sériový, $R_p = Z_0$ pro paralelní):

$$L_s = \frac{Q \cdot Z_0}{\omega_0}, \quad C_s = \frac{1}{\omega_0 \cdot R_s \cdot Q}, \qquad L_p = \frac{Z_0}{\omega_0 \cdot Q}, \quad C_p = \frac{Q}{\omega_0 \cdot Z_0}$$

```text
   +--------+          +------------+          +-------+
   |   Č    |<---------|  BM 538    |===sonda==|  Z_x  |
   | BK 130 |          | (Z, φ)     |          | (RLC) |
   +--------+          +------------+          +-------+
```

- `Č` – čítač kmitočtu (BK 130)
- `Z, φ` – vysokofrekvenční měřič impedance a fáze (BM 538)
- `Z_x` – měřená impedance (sériový / paralelní RLC obvod)

## Postup měření

1. Ve vypnutém stavu připojíme vf sondu k měřiči impedance BM 538.
2. Připojíme měřený RLC obvod a vyhledáme rezonanční kmitočet jako extrém impedance $Z$ (minimum pro sériový, maximum pro paralelní obvod) při fázovém posuvu $\varphi = 0^\circ$.
3. Přístroj zkalibrujeme zasunutím sondy do kalibračního otvoru (na rozsahu $Z = 100\,\Omega$ nastavíme výchylku na plnou stupnici a fázi na $\varphi = 0^\circ$).
4. Odečteme rezonanční kmitočet $f_0$ a rezonanční impedanci $Z_0$.
5. Pro změny impedance o $1\text{–}20\,\text{dB}$ (pokles u paralelního, nárůst u sériového obvodu) odečteme podrezonanční a nadrezonanční kmitočty $f_{\text{podr}}, f_{\text{nadr}}$ a fázové posuvy $\varphi_{\text{podr}}, \varphi_{\text{nadr}}$.
6. Vypočítáme poměrné rozladění $F$, šířky pásma $B$, činitel jakosti $Q$, ztrátový činitel $\tan\delta$ a prvky náhradního obvodu $R, L, C$.

## Naměřené hodnoty a výpočty

### Paralelní obvod – RLC č. 1 ($f_0 = 1{,}29\,\text{MHz}$, $Z_0 = 9{,}5\,\text{k}\Omega$)

| $\Delta Z$ [dB] | $Z$ [k$\Omega$] | $\varphi_{\text{podr}}$ [$^\circ$] | $\varphi_{\text{nadr}}$ [$^\circ$] | $f_{\text{podr}}$ [MHz] | $f_{\text{nadr}}$ [MHz] | $F_{\text{podr}}$ [-] | $F_{\text{nadr}}$ [-] |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | 8,4 | 8 | -20 | 1,27 | 1,31 | -0,03 | +0,03 |
| 2 | 7,5 | 24 | -37 | 1,24 | 1,35 | -0,08 | +0,09 |
| 3 | 6,7 | 32 | -46 | 1,23 | 1,37 | -0,10 | +0,12 |
| 4 | 6,0 | 39 | -53 | 1,21 | 1,39 | -0,13 | +0,15 |
| 5 | 5,3 | 44 | -58 | 1,19 | 1,40 | -0,16 | +0,16 |
| 6 | 4,7 | 50 | -64 | 1,17 | 1,44 | -0,20 | +0,22 |
| 7 | 4,2 | 53 | -68 | 1,15 | 1,46 | -0,23 | +0,25 |
| 8 | 3,7 | 56 | -70 | 1,13 | 1,48 | -0,27 | +0,28 |
| 9 | 3,3 | 59 | -73 | 1,11 | 1,51 | -0,30 | +0,32 |
| 10 | 3,0 | 61 | -76 | 1,09 | 1,55 | -0,34 | +0,37 |
| 11 | 2,6 | 64 | -79 | 1,06 | 1,58 | -0,40 | +0,41 |
| 12 | 2,4 | 66 | -80 | 1,04 | 1,63 | -0,43 | +0,47 |
| 13 | 2,2 | 67 | -83 | 1,00 | 1,70 | -0,51 | +0,56 |
| 14 | 1,9 | 68 | -86 | 1,00 | 1,70 | -0,51 | +0,56 |
| 15 | 1,7 | 69 | -88 | 0,97 | 1,80 | -0,58 | +0,68 |
| 16 | 1,5 | 71 | -88 | 0,93 | 1,86 | -0,67 | +0,75 |
| 17 | 1,35 | 74 | -89 | 0,86 | 1,94 | -0,83 | +0,84 |
| 18 | 1,2 | 74 | -89 | 0,81 | 2,04 | -0,96 | +0,95 |
| 19 | 1,1 | 76 | -90 | 0,76 | 2,15 | -1,11 | +1,07 |
| 20 | 0,95 | 76 | -90 | 0,74 | 2,26 | -1,17 | +1,18 |

### Sériový obvod – RLC č. 2 ($f_0 = 23{,}97\,\text{MHz}$, $Z_0 = 11\,\Omega$)

| $\Delta Z$ [dB] | $Z$ [$\Omega$] | $\varphi_{\text{podr}}$ [$^\circ$] | $\varphi_{\text{nadr}}$ [$^\circ$] | $f_{\text{podr}}$ [MHz] | $f_{\text{nadr}}$ [MHz] | $F_{\text{podr}}$ [-] | $F_{\text{nadr}}$ [-] |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | 12,4 | -42 | 31 | 23,1 | 24,6 | -0,07 | +0,05 |
| 2 | 13,9 | -50 | 38 | 22,8 | 24,8 | -0,10 | +0,07 |
| 3 | 15,6 | -56 | 45 | 22,6 | 25,1 | -0,12 | +0,09 |
| 4 | 17,4 | -60 | 49 | 22,4 | 25,3 | -0,14 | +0,11 |
| 5 | 19,6 | -64 | 52 | 22,1 | 25,6 | -0,16 | +0,13 |
| 6 | 22,0 | -68 | 54 | 21,9 | 25,8 | -0,18 | +0,15 |
| 7 | 24,6 | -71 | 58 | 21,6 | 26,3 | -0,21 | +0,19 |
| 8 | 27,6 | -73 | 62 | 21,3 | 26,6 | -0,24 | +0,21 |
| 9 | 31,0 | -75 | 66 | 21,0 | 27,0 | -0,27 | +0,24 |
| 10 | 34,8 | -77 | 68 | 20,6 | 27,4 | -0,30 | +0,27 |
| 11 | 39,0 | -78 | 71 | 20,2 | 28,0 | -0,34 | +0,31 |
| 12 | 43,8 | -80 | 72 | 19,9 | 28,6 | -0,37 | +0,36 |
| 13 | 49,0 | -82 | 74 | 19,0 | 29,0 | -0,47 | +0,38 |
| 14 | 55,0 | -83 | 75 | 19,0 | 30,0 | -0,47 | +0,45 |
| 15 | 61,8 | -84 | 76 | 18,4 | 30,8 | -0,54 | +0,51 |
| 16 | 69,4 | -86 | 77 | 17,8 | 31,4 | -0,60 | +0,55 |
| 17 | 77,8 | -87 | 78 | 17,2 | 32,4 | -0,68 | +0,61 |
| 18 | 87,4 | -88 | 79 | 16,5 | 33,6 | -0,76 | +0,69 |
| 19 | 98,0 | -89 | 80 | 15,7 | 35,1 | -0,87 | +0,78 |
| 20 | 110,0 | -90 | 80 | 15,0 | 36,6 | -0,97 | +0,87 |

### Výpočet parametrů paralelního obvodu (RLC č. 1)

$$Z(1\,\text{dB}) = Z_0 \cdot 10^{-1/20} = 9{,}5 \cdot 10^{-0{,}05} = 8{,}4\,\text{k}\Omega$$

$$B_3 = 1{,}37 - 1{,}23 = 0{,}14\,\text{MHz} \implies Q_3 = \frac{1{,}29}{0{,}14} = 9{,}21$$

$$B_6 = 1{,}44 - 1{,}17 = 0{,}27\,\text{MHz} \implies Q_6 = \frac{1{,}29}{0{,}27}\sqrt{3} = 8{,}27$$

$$B_{10} = 1{,}55 - 1{,}09 = 0{,}46\,\text{MHz} \implies Q_{10} = \frac{1{,}29}{0{,}46}\sqrt{9} = 8{,}41$$

$$B_{20} = 2{,}26 - 0{,}74 = 1{,}52\,\text{MHz} \implies Q_{20} = \frac{1{,}29}{1{,}52}\sqrt{99} = 8{,}44$$

$$Q = \frac{9{,}21 + 8{,}27 + 8{,}41 + 8{,}44}{4} = 8{,}58, \qquad \tan\delta = \frac{1}{Q} = 0{,}117$$

$$R_p = Z_0 = 9\,500\,\Omega, \qquad C_p = \frac{Q}{\omega_0 \cdot R_p} = 111\,\text{pF}, \qquad L_p = \frac{R_p}{\omega_0 \cdot Q} = 136\,\mu\text{H}$$

### Výpočet parametrů sériového obvodu (RLC č. 2)

$$Z(1\,\text{dB}) = Z_0 \cdot 10^{1/20} = 11 \cdot 10^{0{,}05} = 12{,}4\,\Omega$$

$$B_3 = 25{,}1 - 22{,}6 = 2{,}5\,\text{MHz} \implies Q_3 = \frac{23{,}97}{2{,}5} = 9{,}59$$

$$B_6 = 25{,}8 - 21{,}9 = 3{,}9\,\text{MHz} \implies Q_6 = \frac{23{,}97}{3{,}9}\sqrt{3} = 10{,}65$$

$$B_{10} = 27{,}4 - 20{,}6 = 6{,}8\,\text{MHz} \implies Q_{10} = \frac{23{,}97}{6{,}8}\sqrt{9} = 10{,}58$$

$$B_{20} = 36{,}6 - 15{,}0 = 21{,}6\,\text{MHz} \implies Q_{20} = \frac{23{,}97}{21{,}6}\sqrt{99} = 11{,}04$$

$$Q = \frac{9{,}59 + 10{,}65 + 10{,}58 + 11{,}04}{4} = 10{,}47, \qquad \tan\delta = \frac{1}{Q} = 0{,}096$$

$$R_s = Z_0 = 11\,\Omega, \qquad C_s = \frac{1}{\omega_0 \cdot R_s \cdot Q} = 57{,}6\,\text{pF}, \qquad L_s = \frac{Q \cdot Z_0}{\omega_0} = 0{,}76\,\mu\text{H}$$

## Závěr

Měření prokázalo rozdílné chování obou typů rezonančních obvodů. **Paralelní RLC obvod** má v rezonanci maximum impedance ($Z_0 = 9{,}5\,\text{k}\Omega$ při $f_0 = 1{,}29\,\text{MHz}$), pod rezonancí vykazuje induktivní charakter ($\varphi \to +90^\circ$) a nad rezonancí kapacitní charakter ($\varphi \to -90^\circ$). **Sériový RLC obvod** má naopak v rezonanci minimum impedance ($Z_0 = 11\,\Omega$ při $f_0 = 23{,}97\,\text{MHz}$), pod rezonancí má kapacitní charakter ($\varphi \to -90^\circ$) a nad rezonancí induktivní charakter ($\varphi \to +90^\circ$). Oba typy obvodů se v praxi široce uplatňují jako ladicí obvody, pásmové propusti a pásmové zádrže (odlaďovače) v radiotechnice a sdělovací technice.
