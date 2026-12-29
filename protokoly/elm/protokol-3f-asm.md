# Úloha č. 3 – Měření na trojfázovém asynchronním stroji (3f ASM)

> **Předmět:** ELM | **Téma:** Zatěžovací zkouška trojfázového asynchronního stroje v podsynchronním (motorickém) a nadsynchronním (generátorovém) režimu

## Zadání

1. Na trojfázovém asynchronním stroji proveďte zatěžovací zkoušku v **podsynchronním** režimu pro zatížení $1{,}50;\; 1{,}25;\; 1{,}00;\; 0{,}75;\; 0{,}50;\; 0{,}25$ a $0$-násobku jmenovitého momentu stroje a v **nadsynchronním** režimu pro zatížení $1{,}50;\; 1{,}25;\; 1{,}00;\; 0{,}75;\; 0{,}50;\; 0{,}25$ a $0{,}10$-násobku jmenovitého momentu stroje pomocí trojfázového komutátorového dynamometru.
2. Pro každé zatížení při konstantním napětí změřte soupravou QN 10 fázové proudy a elektrický výkon stroje a mechanickým otáčkoměrem určete skutečné otáčky.
3. Vypočtěte mechanický výkon, účinnost, účiník a skluz stroje (z otáček a pro menší skluzy také stroboskopickou metodou).
4. Sestrojte pracovní charakteristiky stroje $P_E, I_F, M, n, \eta, \cos\varphi, s = f(P_M)$ a porovnejte hodnoty při jmenovitém výkonu se štítkovými údaji.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / typové označení |
| :-: | :--- | :--- |
| 1 | 3f asynchronní motor s kotvou nakrátko | AP 100L/4S; $2{,}2\,\text{kW}$; $1\,400\,\text{ot./min}$; $4{,}8\,\text{A}$ |
| 2 | 3f komutátorový dynamometr (DM) | 1KS26-4; max. $12{,}5\,\text{kW}$; do $3\,000\,\text{ot./min}$; $7{,}5\,\text{A}$ |
| 3 | 3f měřicí soustava | QN 10; $0\text{–}100\,\text{A}$; $0\text{–}550\,\text{V}$ |
| 4 | 3f indukční regulátor | Nastavení napájecího napětí |
| 5 | Mechanický otáčkoměr | $0\text{–}48\,000\,\text{ot./min}$ |
| 6 | Stroboskopická výbojka a stopky | Měření skluzu při malém zatížení |

## Teoretický rozbor a schéma zapojení

Asynchronní motor lze rozbíhat přímo (velký záběrový proud cca $27\,\text{A}$), napěťově, frekvenčně nebo pomocí pomocného stroje (dynamometru), který před připojením k síti roztočí soustrojí na synchronní otáčky a minimalizuje proudový ráz.

**Štítkové údaje a základní vztahy** ($1\,\text{kp}\cdot\text{m} = 9{,}81\,\text{N}\cdot\text{m}$, síťové napětí $U = 440\,\text{V}$):

$$P_{\text{jm}} = 2{,}2\,\text{kW}, \qquad n_{\text{jm}} = 1\,400\,\text{min}^{-1}, \qquad n_s = \frac{60 \cdot f}{p} = \frac{60 \cdot 50}{2} = 1\,500\,\text{min}^{-1}$$

$$\omega_{\text{jm}} = \frac{2\pi n_{\text{jm}}}{60}, \qquad M_{\text{jm}} = \frac{P_{\text{jm}}}{\omega_{\text{jm}}}$$

$$P_E = d \cdot k, \qquad I_F = \frac{I_1 + I_2 + I_3}{3}, \qquad P_M = M \cdot \omega \approx M\;[\text{kp}\cdot\text{m}] \cdot n\;[\text{min}^{-1}]$$

$$\eta_{\text{podsynch.}} = \frac{P_M}{P_E} \cdot 100\,\% \quad (n < n_s), \qquad \eta_{\text{nadsynch.}} = \frac{P_E}{P_M} \cdot 100\,\% \quad (n > n_s)$$

$$\cos\varphi = \frac{P_E}{\sqrt{3} \cdot U \cdot I_F}, \qquad s_o = \frac{n_s - n}{n_s} \cdot 100\,\%, \qquad s_s = \frac{60 \cdot (z / t)}{n_s} \cdot 100\,\%$$

kde $z$ je počet otáček značky na stroboskopickém kotouči za čas $t\;[\text{s}]$.

```text
  L1 (R) o----+                     +----+
  L2 (S) o----+---[ 3f soustava ]---+----+---( 3f ASM )=====( 3f DM )
  L3 (T) o----+       QN 10         +----+       |           brzda / motor
              (R, S, T vstup / výstup)           +--[ otáčkoměr n + stroboskop ]
```

*(Pro měření v nadsynchronním/generátorovém režimu se zamění vstupy a výstupy proudových obvodů na měřicí soustavě QN 10.)*

## Postup měření

### Rozběh a měření

1. Zkontrolujeme sled fází (směr otáčení při sníženém napětí); při nadsynchronním měření zaměníme vstupy a výstupy měřicí soustavy QN 10.
2. Nastavíme síťové napětí (motor je odpojený), zapneme ventilátor dynamometru a roztočíme dynamometr na synchronní otáčky $1\,500\,\text{min}^{-1}$.
3. Připojíme asynchronní motor k síti.
4. Ze štítku vypočítáme jmenovitý moment $M_{\text{jm}} = 15\,\text{N}\cdot\text{m} \approx 1{,}53\,\text{kp}\cdot\text{m}$.
5. Na stupnici dynamometru nastavujeme požadované násobky $M_{\text{jm}}$, ze soustavy QN 10 odečítáme proudy $I_1, I_2, I_3$ a výkon $P_E$, otáčkoměrem skutečné otáčky $n$ a při menších skluzech stroboskopicky počet otáček značky $z$ za čas $t$.

### Vypínání soustrojí

1. Mechanický moment snížíme na nulu ($M = 0$).
2. Odpojíme asynchronní motor od sítě.
3. Snížíme otáčky dynamometru na nulu, vypneme dynamometr a nakonec jeho ventilátor.

## Naměřené hodnoty a výpočty

**Napětí sítě při měření:** $U = 440\,\text{V}$. Řádky 1–7 odpovídají **podsynchronnímu (motorickému)** režimu, řádky 8–14 **nadsynchronnímu (generátorovému)** režimu.

| č. m. | $I_1$ [A] | $I_2$ [A] | $I_3$ [A] | $d$ [d] | $k$ [W/d] | $P_E$ [W] | $M$ [kp·m] | $n$ [min⁻¹] | $z$ [ot.] | $t$ [s] | $I_F$ [A] | $P_M$ [W] | $\eta$ [%] | $\cos\varphi$ [-] | $s_o$ [%] | $s_s$ [%] |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | 7,0 | 7,2 | 7,2 | 510 | 8 | 4080 | 2,30 | 1370 | — | — | 7,13 | 3151,0 | 77,23 | 0,75 | 8,67 | — |
| 2 | 6,0 | 6,2 | 6,2 | 420 | 8 | 3360 | 1,92 | 1390 | — | — | 6,13 | 2668,8 | 79,43 | 0,72 | 7,33 | — |
| 3 | 5,0 | 5,2 | 5,2 | 340 | 8 | 2720 | 1,53 | 1400 | — | — | 5,13 | 2142,0 | 78,75 | 0,70 | 6,67 | — |
| 4 | 4,0 | 4,2 | 4,2 | 260 | 8 | 2080 | 1,15 | 1420 | 5 | 4,8 | 4,13 | 1633,0 | 78,51 | 0,66 | 5,33 | 4,17 |
| 5 | 3,3 | 3,5 | 3,5 | 380 | 4 | 1520 | 0,77 | 1450 | 5 | 8,7 | 3,43 | 1116,5 | 73,45 | 0,58 | 3,33 | 2,30 |
| 6 | 2,8 | 2,9 | 2,9 | 200 | 4 | 800 | 0,38 | 1470 | 3 | 10,3 | 2,87 | 558,6 | 69,83 | 0,37 | 2,00 | 1,17 |
| 7 | 2,5 | 2,7 | 2,7 | 20 | 4 | 80 | 0,00 | 1485 | 1 | 28,5 | 2,63 | 0,0 | 0,00 | 0,04 | 1,00 | 0,14 |
| 8 | -6,4 | -6,6 | -6,4 | -400 | 8 | -3200 | -2,30 | 1560 | — | — | -6,47 | -3588,0 | 89,19 | 0,65 | -4,00 | — |
| 9 | -5,4 | -5,4 | -5,2 | -320 | 8 | -2560 | -1,90 | 1550 | — | — | -5,33 | -2945,0 | 86,93 | 0,63 | -3,33 | — |
| 10 | -4,6 | -4,8 | -4,6 | -260 | 8 | -2080 | -1,53 | 1540 | 5 | 4,4 | -4,67 | -2356,2 | 88,28 | 0,59 | -2,67 | 4,55 |
| 11 | -3,4 | -4,0 | -3,8 | -380 | 4 | -1520 | -1,15 | 1530 | 5 | 7,4 | -3,73 | -1759,5 | 86,39 | 0,53 | -2,00 | 2,70 |
| 12 | -3,2 | -3,4 | -3,2 | -260 | 4 | -1040 | -0,77 | 1520 | 5 | 10,8 | -3,27 | -1170,4 | 88,86 | 0,42 | -1,33 | 1,85 |
| 13 | -2,7 | -2,9 | -2,7 | -100 | 4 | -400 | -0,38 | 1500 | 3 | 14,5 | -2,77 | -570,0 | 70,18 | 0,19 | 0,00 | 0,83 |
| 14 | -2,5 | -2,7 | -2,6 | -20 | 4 | -80 | -0,15 | 1490 | 1 | 15,0 | -2,60 | -223,5 | 35,79 | 0,04 | 0,67 | 0,27 |

### Příklady výpočtů

**Jmenovitý moment:**

$$\omega_{\text{jm}} = \frac{2\pi n_{\text{jm}}}{60} = \frac{2\pi \cdot 1\,400}{60} = 146{,}61\,\text{rad}\cdot\text{s}^{-1}, \qquad M_{\text{jm}} = \frac{P_{\text{jm}}}{\omega_{\text{jm}}} = \frac{2\,200}{146{,}61} \approx 15{,}0\,\text{N}\cdot\text{m} \approx 1{,}53\,\text{kp}\cdot\text{m}$$

**Podsynchronní režim (4. řádek tabulky):**

$$P_E = d \cdot k = 260 \cdot 8 = 2\,080\,\text{W}, \qquad I_F = \frac{4{,}0 + 4{,}2 + 4{,}2}{3} = 4{,}13\,\text{A}$$

$$P_M = M \cdot n = 1{,}15 \cdot 1\,420 = 1\,633\,\text{W}, \qquad \eta = \frac{P_M}{P_E} \cdot 100\,\% = \frac{1\,633}{2\,080} \cdot 100\,\% = 78{,}51\,\%$$

$$\cos\varphi = \frac{P_E}{\sqrt{3} \cdot U \cdot I_F} = \frac{2\,080}{\sqrt{3} \cdot 440 \cdot 4{,}13} = 0{,}66$$

$$s_o = \frac{1\,500 - 1\,420}{1\,500} \cdot 100\,\% = 5{,}33\,\%, \qquad s_s = \frac{60 \cdot (5 / 4{,}8)}{1\,500} \cdot 100\,\% = 4{,}17\,\%$$

**Nadsynchronní režim (10. řádek tabulky):**

$$P_E = (-260) \cdot 8 = -2\,080\,\text{W}, \qquad I_F = \frac{-4{,}6 - 4{,}8 - 4{,}6}{3} = -4{,}67\,\text{A}$$

$$P_M = -1{,}53 \cdot 1\,540 = -2\,356{,}2\,\text{W}, \qquad \eta = \frac{P_E}{P_M} \cdot 100\,\% = \frac{-2\,080}{-2\,356{,}2} \cdot 100\,\% = 88{,}28\,\%$$

$$\cos\varphi = \frac{-2\,080}{\sqrt{3} \cdot 440 \cdot (-4{,}67)} = 0{,}59, \qquad s_o = \frac{1\,500 - 1\,540}{1\,500} \cdot 100\,\% = -2{,}67\,\%$$

## Závěr

Zatěžovací zkouška potvrdila plynulý přechod trojfázového asynchronního stroje mezi motorickým (podsynchronním, $n < 1\,500\,\text{min}^{-1}$, $s > 0$) a generátorovým (nadsynchronním, $n > 1\,500\,\text{min}^{-1}$, $s < 0$) režimem. Při jmenovitém momentu $M = 1{,}53\,\text{kp}\cdot\text{m}$ dosáhl motor otáček $n = 1\,400\,\text{min}^{-1}$ (shodně se štítkem), mechanického výkonu $P_M = 2\,142\,\text{W}$ (blízkého štítkovým $2{,}2\,\text{kW}$), proudu $I_F = 5{,}13\,\text{A}$ (mírně nad štítkovými $4{,}8\,\text{A}$), účinnosti $\eta = 78{,}75\,\%$ a účiníku $\cos\varphi = 0{,}70$. Naprázdno klesá účiník až na $0{,}04$, s rostoucím zatížením účiník i účinnost prudce rostou až k maximu v okolí jmenovitého zatížení.
