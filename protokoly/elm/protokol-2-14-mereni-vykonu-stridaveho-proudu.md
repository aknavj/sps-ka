# Úloha č. 2.14 – Měření výkonů střídavého proudu

> **Předmět:** ELM | **Téma:** Měření činného, jalového a zdánlivého příkonu, proudu a účiníku jednofázového indukčního motoru

## Zadání

U daného jednofázového indukčního motoru změřte činný příkon a proud při různém napájecím napětí. Z naměřených hodnot určete účiník, fázový posun, činný a jalový proud, zdánlivý a jalový příkon. Pro jmenovité napětí $U = 220\,\text{V}$ zobrazte výsledky ve fázorovém diagramu proudů a příkonů, porovnejte je se štítkovými hodnotami a měření zhodnoťte.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / typové označení | Výrobce |
| :-: | :--- | :--- | :--- |
| 1 | Wattmetr | Rozsahy $(0{,}5\text{–}5)\,\text{A}$, napěťové rozsahy do $300\,\text{V}$ | Metra |
| 2 | Ampérmetr | TP 1; $(0\text{–}5)\,\text{A}\sim$ | Metra |
| 3 | Voltmetr | HLV-1; rozsahy $60 / 120 / 300\,\text{V}\sim$ | Metra |
| 4 | Regulační autotransformátor | $(0\text{–}220)\,\text{V}\sim$ | — |
| 5 | Jednofázový indukční motor | $220\,\text{V}$; $3{,}3\,\text{A}$; $250\,\text{W}$; $1\,410\,\text{ot/min}$ | — |

## Teoretický rozbor a schéma zapojení

Současným měřením napětí $U$, proudu $I$ a činného příkonu $P$ jednofázového indukčního motoru lze vypočítat všechny složky proudu a příkonu střídavého obvodu:

$$\cos\varphi = \frac{P}{U \cdot I}, \qquad S = U \cdot I\;[\text{VA}], \qquad Q = U \cdot I \cdot \sin\varphi\;[\text{var}]$$

$$I_{\check{c}} = I \cdot \cos\varphi\;[\text{A}], \qquad I_j = I \cdot \sin\varphi\;[\text{A}]$$

Při zapnutí obvodu musí být regulační autotransformátor nastaven na nulu, protože indukční motor má vysoký záběrový proud ($5\text{–}8\times$ jmenovitý proud).

![Schéma zapojení pro měření výkonu jednofázového indukčního motoru](obrazky/protokol-2-14-schema-vykon-1f-motor.png)

## Postup měření

1. Zapojíme obvod podle schématu a zkontrolujeme nulovou polohu regulačního autotransformátoru.
2. Postupně nastavujeme napětí na voltmetru $U = 55,\; 110,\; 165,\; 220\,\text{V}$.
3. Pro každé napětí odečteme proud $I$ z ampérmetru a výchylku wattmetru $\alpha_W$ (činný příkon $P = \alpha_W \cdot k_W$).
4. Vypočítáme účiník $\cos\varphi$, fázový posun $\varphi$, zdánlivý příkon $S$, jalový příkon $Q$, činný proud $I_{\check{c}}$ a jalový proud $I_j$.
5. Pro jmenovité napětí $U = 220\,\text{V}$ sestrojíme fázorové diagramy proudů a příkonů.

## Naměřené hodnoty a výpočty

| č. m. | $\alpha_V$ [d] | $k_V$ [V/d] | $U$ [V] | $I$ [A] | $\alpha_W$ [d] | $k_W$ [W/d] | $P$ [W] | $\cos\varphi$ [-] | $\varphi$ [$^\circ$] | $Q$ [var] | $S$ [VA] | $I_{\check{c}}$ [A] | $I_j$ [A] |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | 55 | 60/60 | 55 | 0,64 | 10 | 1,25 | 12,5 | 0,355 | 69,2 | 32,9 | 35,2 | 0,227 | 0,598 |
| 2 | 55 | 120/60 | 110 | 1,30 | 16 | 2,50 | 40,0 | 0,280 | 73,8 | 137,3 | 143,0 | 0,364 | 1,248 |
| 3 | 33 | 300/60 | 165 | 2,15 | 19 | 5,00 | 95,0 | 0,268 | 74,5 | 341,8 | 354,8 | 0,576 | 2,071 |
| 4 | 44 | 300/60 | 220 | 3,15 | 18 | 10,0 | 180,0 | 0,260 | 74,9 | 669,2 | 693,0 | 0,818 | 3,042 |

### Příklad výpočtu (pro $U = 220\,\text{V}$, 4. měření)

$$P = \alpha_W \cdot k_W = 18 \cdot 10 = 180\,\text{W}, \qquad S = U \cdot I = 220 \cdot 3{,}15 = 693{,}0\,\text{VA}$$

$$\cos\varphi = \frac{P}{S} = \frac{180}{693{,}0} = 0{,}260 \implies \varphi = \arccos(0{,}260) = 74{,}9^\circ$$

$$Q = U \cdot I \cdot \sin\varphi = 693{,}0 \cdot \sin(74{,}9^\circ) = 669{,}2\,\text{var}$$

$$I_{\check{c}} = I \cdot \cos\varphi = 3{,}15 \cdot 0{,}260 = 0{,}818\,\text{A}, \qquad I_j = I \cdot \sin\varphi = 3{,}15 \cdot \sin(74{,}9^\circ) = 3{,}042\,\text{A}$$

## Závěr

Měřením na nezatíženém jednofázovém indukčním motoru bylo potvrzeno, že s rostoucím napájecím napětím roste odebíraný proud i činný a jalový příkon. Při chodu naprázdno převažuje magnetizační (jalová) složka proudu ($I_j = 3{,}04\,\text{A}$ oproti $I_{\check{c}} = 0{,}82\,\text{A}$ při $220\,\text{V}$), takže motor pracuje s nízkým účiníkem ($\cos\varphi = 0{,}26$). Odebíraný činný příkon $180\,\text{W}$ a proud $3{,}15\,\text{A}$ zůstávají pod štítkovými jmenovitými hodnotami motoru ($250\,\text{W}$, $3{,}3\,\text{A}$), protože motor nebyl mechanicky zatížen.
