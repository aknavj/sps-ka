# Úloha č. 2 – Statická charakteristika snímače teploty

> **Předmět:** AUT | **Téma:** Statická charakteristika odporového snímače teploty (termistor NTC)

## Zadání

Změřte statickou charakteristiku odporového snímače teploty v rozsahu teplot $20\text{–}60\ ^\circ\text{C}$, sestrojte grafickou závislost odporu na teplotě a pro zvolený pracovní bod určete statickou citlivost snímače.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / poznámka |
| :-: | :--- | :--- |
| 1 | Odporový snímač teploty | Polovodičový termistor NTC |
| 2 | Zařízení pro ohřev snímače s teploměrem | Rozsah teplot $20\text{–}60\ ^\circ\text{C}$ |
| 3 | Ohmmetr | Měření elektrického odporu snímače $R$ |
| 4 | Propojovací vodiče | — |

## Teoretický rozbor a schéma zapojení

Polovodičové teplotní snímače (termistory NTC – *Negative Temperature Coefficient*) mají záporný teplotní součinitel odporu: s rostoucí teplotou roste koncentrace volných nosičů náboje v polovodiči a jejich elektrický odpor exponenciálně klesá:

$$R(T) = R_0 \cdot e^{B \left(\frac{1}{T} - \frac{1}{T_0}\right)}$$

Statická citlivost snímače v okolí pracovního bodu je dána směrnicí tečny ke statické charakteristice:

$$S = \frac{\Delta R}{\Delta t} \quad [\text{k}\Omega \cdot {}^\circ\text{C}^{-1}]$$

```text
          +-------------------+
          |  Ohřívaná lázeň   |
          |  s teploměrem (t) |
          |   +-----------+   |
          |   |  Snímač   |---+----o
          |   |  (NTC)    |        ( Ω )  Ohmmetr
          |   +-----------+---+----o
          +-------------------+
```

## Postup měření

1. Snímač teploty připojíme k ohmmetru a umístíme jej spolu s referenčním teploměrem do ohřívacího zařízení.
2. Změříme výchozí odpor snímače při pokojové teplotě $t = 20\ ^\circ\text{C}$.
3. Postupně zvyšujeme teplotu snímače v rozsahu $20\text{–}60\ ^\circ\text{C}$ a pro jednotlivé teploty odečítáme odpovídající hodnoty elektrického odporu $R$.
4. Naměřené hodnoty zaznamenáme do tabulky, sestrojíme graf statické charakteristiky a pro zvolený pracovní bod vypočteme statickou citlivost.

## Naměřené hodnoty a výpočty

| Měření | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| $t\ [^\circ\text{C}]$ | 20 | 24 | 29 | 35 | 39 | 42 | 45 | 49 | 55 | 60 |
| $R\ [\text{k}\Omega]$ | 5,04 | 3,92 | 3,20 | 3,19 | 2,50 | 2,28 | 2,22 | 1,89 | 1,65 | 1,43 |

![Statická charakteristika snímače teploty](obrazky/02-graf-snimac-teploty.png)

*(Poznámka ke grafu: na vodorovné ose jsou vyneseny hodnoty teploty $t\ [^\circ\text{C}]$ v rozsahu $20\text{–}60\ ^\circ\text{C}$, na svislé ose hodnoty odporu $R\ [\text{k}\Omega]$.)*

### Výpočet statické citlivosti (pro okolí bodu $t = 40\ ^\circ\text{C}$, interval $35\text{–}45\ ^\circ\text{C}$)

$$S = \frac{\Delta R}{\Delta t} = \frac{2{,}22 - 3{,}19}{45 - 35} = \frac{-0{,}97}{10} = -0{,}097\ \text{k}\Omega \cdot {}^\circ\text{C}^{-1} = -97\ \Omega \cdot {}^\circ\text{C}^{-1}$$

## Závěr

Měřením byla ověřena statická charakteristika odporového snímače teploty v rozsahu $20\text{–}60\ ^\circ\text{C}$. S rostoucí teplotou klesá odpor snímače nelineárně z $5{,}04\ \text{k}\Omega$ při $20\ ^\circ\text{C}$ na $1{,}43\ \text{k}\Omega$ při $60\ ^\circ\text{C}$, což potvrzuje, že jde o polovodičový termistor typu NTC se záporným teplotním součinitelem odporu. Největší citlivost vykazuje snímač v oblasti nižších teplot; v okolí $40\ ^\circ\text{C}$ činí statická citlivost přibližně $-97\ \Omega \cdot {}^\circ\text{C}^{-1}$.
