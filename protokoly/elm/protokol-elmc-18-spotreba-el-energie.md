# Úloha č. 18 – Měření spotřeby elektrické energie

> **Předmět:** ELM | **Téma:** Kontrola přesnosti jednofázového elektroměru pomocí wattmetru a stopek

## Zadání

Překontrolujte přesnost jednofázového indukčního elektroměru přesným wattmetrem a stopkami při různém zatížení. Z naměřených hodnot vypočítejte relativní chybu elektroměru a rozhodněte, zda vyhovuje normě ČSN ($\pm 2\,\%$).

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / typové označení | Výrobce | Označení |
| :-: | :--- | :--- | :--- | :-: |
| 1 | Přípravek s elektroměrem a žárovkami | TP EE 911, $50\,\text{Hz}$, $220\,\text{V}$, žárovky $25 / 60 / 100\,\text{W}$ | — | E |
| 2 | Wattmetr | TP 0,5; $0{,}5 / 1\,\text{A}$; $60\text{–}240\,\text{V}$ | Metra | W |
| 3 | Stopky | Mechanické stopky | — | — |

## Teoretický rozbor a schéma zapojení

Jednofázový indukční elektroměr registruje spotřebovanou elektrickou energii počtem otáček kotouče $n$. Při převodové konstantě elektroměru $x = 2\,500\,\text{ot./kWh}$ odpovídá jedné otáčce kotouče energie:

$$K = \frac{3\,600}{x} = \frac{3\,600}{2\,500} = 1{,}44\,\text{kW}\cdot\text{s/ot.}$$

- **Energie registrovaná elektroměrem:**
  $$A = n \cdot K\;[\text{kW}\cdot\text{s}]$$
- **Skutečná spotřebovaná energie změřená wattmetrem a stopkami:**
  $$E = \frac{P \cdot t}{1\,000}\;[\text{kW}\cdot\text{s}]$$
- **Relativní chyba elektroměru** (přípustná mez dle ČSN je $\pm 2\,\%$):
  $$\delta = \frac{A - E}{E} \cdot 100\,\%$$

![Schéma zapojení pro kontrolu jednofázového elektroměru pomocí wattmetru a žárovkové zátěže](obrazky/protokol-elmc-18-schema-elektromer.png)

## Postup měření

1. Přístroje zapojíme podle schématu a rysku kotouče elektroměru nastavíme do výchozí polohy.
2. Zapneme žárovku o výkonu $25\,\text{W}$, odečteme příkon $P$ na wattmetru a stopkami třikrát změříme dobu $n = 1$ otáčky kotouče ($t_1, t_2, t_3$); vypočteme aritmetický průměr $t$.
3. Postup zopakujeme pro zátěže $60\,\text{W}$ a $100\,\text{W}$ (po 2 otáčkách), kombinace $25 + 100\,\text{W}$ a $60 + 100\,\text{W}$ (po 3 otáčkách) a plnou zátěž $25 + 60 + 100\,\text{W}$ (4 otáčky).
4. Z naměřených hodnot vypočítáme $E$, $A$ a relativní chybu $\delta$ a porovnáme ji s povolenou tolerancí ČSN.

## Naměřené hodnoty a výpočty

| č. m. | Zvolené zatížení [W] | $\alpha_W$ [d] | $k_W$ [W/d] | $P$ [W] | $n$ [ot.] | $t_1$ [s] | $t_2$ [s] | $t_3$ [s] | $t$ [s] | $E$ [kW·s] | $A$ [kW·s] | $\delta$ [%] |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | 25 | 27 | $240 \cdot 0{,}5 / 120$ | 27 | 1 | 59 | 59 | 60 | 59,3 | 1,60 | 1,44 | -10,1 |
| 2 | 60 | 65 | $240 \cdot 0{,}5 / 120$ | 65 | 2 | 47 | 47 | 46 | 46,6 | 3,03 | 2,88 | -4,92 |
| 3 | 100 | 102 | $240 \cdot 0{,}5 / 120$ | 102 | 2 | 29 | 29 | 29 | 29,0 | 2,96 | 2,88 | -2,64 |
| 4 | 125 | 64 | $240 \cdot 1 / 120$ | 128 | 3 | 36 | 34 | 35 | 35,0 | 4,48 | 4,32 | -3,57 |
| 5 | 160 | 83 | $240 \cdot 1 / 120$ | 166 | 3 | 35 | 35 | 34 | 34,6 | 5,74 | 4,32 | -24,8 |
| 6 | 185 | 94 | $240 \cdot 1 / 120$ | 188 | 4 | 31 | 31 | 31 | 31,0 | 5,83 | 5,76 | -1,17 |

### Příklad výpočtu (pro 2. řádek tabulky, zatížení $60\,\text{W}$)

$$P = \alpha_W \cdot k_W = 65 \cdot \frac{240 \cdot 0{,}5}{120} = 65\,\text{W}, \qquad t = \frac{47 + 47 + 46}{3} = 46{,}6\,\text{s}$$

$$E = \frac{P \cdot t}{1\,000} = \frac{65 \cdot 46{,}6}{1\,000} = 3{,}03\,\text{kW}\cdot\text{s}, \qquad A = n \cdot K = 2 \cdot 1{,}44 = 2{,}88\,\text{kW}\cdot\text{s}$$

$$\delta = \frac{A - E}{E} \cdot 100\,\% = \frac{2{,}88 - 3{,}03}{3{,}03} \cdot 100\,\% = -4{,}92\,\%$$

## Závěr

Z naměřených a vypočtených hodnot vyplývá, že zkoušený elektroměr trvale vykazuje zápornou chybu (registruje nižší energii než skutečně odebranou). Největší odchylky byly zjištěny při nejmenším zatížení $25\,\text{W}$ ($\delta = -10{,}1\,\%$) a při zatížení $160\,\text{W}$ ($\delta = -24{,}8\,\%$), zatímco při plné zátěži $185\,\text{W}$ činila chyba pouze $-1{,}17\,\%$. Protože ve většině měřicích bodů byla překročena přípustná tolerance $\pm 2\,\%$, zkoušený elektroměr normě ČSN nevyhovuje.
