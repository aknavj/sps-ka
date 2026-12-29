# Úloha č. 2.20 – Měření výstupní charakteristiky tranzistoru

> **Předmět:** ELM | **Téma:** Měření výstupních charakteristik a proudového zesilovacího činitele bipolárního tranzistoru KU 601 v zapojení SE

## Zadání

Na bipolárním tranzistoru KU 601 v zapojení se společným emitorem (SE) změřte výstupní charakteristiky $I_C = f(U_{CE})$ pro tři proudy báze ($I_B = 3,\; 6,\; 9\,\text{mA}$). Z výstupních charakteristik odvoďte převodovou charakteristiku $I_C = f(I_B)$ a určete proudový zesilovací činitel $h_{21E}$ při kolektorovém napětí $U_{CE} = 6\,\text{V}$.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / typové označení | Označení ve schématu |
| :-: | :--- | :--- | :-: |
| 1 | Voltmetr | $(1\text{–}20)\,\text{V}=$ | V |
| 2 | Miliampérmetr 1 | $(100\text{–}1\,000)\,\text{mA}=$ | mA1 |
| 3 | Miliampérmetr 2 | $(3\text{–}12)\,\text{mA}=$ | mA2 |
| 4 | Rezistor | $1\,000\,\Omega$ | R |
| 5 | Bipolární tranzistor | KU 601 (NPN výkonový) | T |
| 6 | Stabilizovaný zdroj 1 | $(0\text{–}20)\,\text{V}$, $(0\text{–}1)\,\text{A}$ | $U_{1\,\text{reg}}$ |
| 7 | Stabilizovaný zdroj 2 | $(0\text{–}20)\,\text{V}$, $(0\text{–}1)\,\text{A}$ | $U_{2\,\text{reg}}$ |

## Teoretický rozbor a schéma zapojení

- **Výstupní charakteristika (zapojení SE):** $I_C = f(U_{CE})$ při $I_B = \text{konst.}$
- **Převodová charakteristika:** $I_C = f(I_B)$ při $U_{CE} = \text{konst.}$
- **Proudový zesilovací činitel:**

$$h_{21E} = \left.\frac{\Delta I_C}{\Delta I_B}\right|_{U_{CE} = \text{konst.}}$$

**Mezní hodnoty tranzistoru KU 601:**

$$U_{CE\max} = 50\,\text{V}, \qquad I_{C\max} = 3\,\text{A}, \qquad P_{C\max} = 10\,\text{W} \quad (P_C = U_{CE} \cdot I_C)$$

![Schéma zapojení pro měření výstupní charakteristiky tranzistoru se společným emitorem](obrazky/protokol-2-20-schema-tranzistor-se.png)

## Postup měření

1. Zapojíme obvod podle schématu.
2. Stabilizovaným zdrojem $U_{2\,\text{reg}}$ nastavíme postupně konstantní bázový proud $I_B = 3,\; 6,\; 9\,\text{mA}$ (kontrolujeme na mA2).
3. Pro každý proud $I_B$ nastavujeme zdrojem $U_{1\,\text{reg}}$ napětí kolektor–emitor $U_{CE} = 1,\; 2,\; 3,\; 4,\; 5,\; 6,\; 8,\; 10,\; 12,\; 14\,\text{V}$ a na mA1 odečítáme kolektorový proud $I_C$. U $I_B = 9\,\text{mA}$ ukončíme měření při $U_{CE} = 6\,\text{V}$, aby nebyl překročen dovolený ztrátový výkon $P_{C\max} = 10\,\text{W}$.
4. Do I. kvadrantu sestrojíme výstupní charakteristiky $I_C = f(U_{CE})$, do II. kvadrantu z nich odvodíme převodovou charakteristiku $I_C = f(I_B)$ pro $U_{CE} = 6\,\text{V}$ a určíme proudový zesilovací činitel $h_{21E}$.

## Naměřené hodnoty a výpočty

| $\alpha_V$ [d] | $k_V$ [V/d] | $U_{CE}$ [V] | $\alpha_{A1}$ [d] ($3\,\text{mA}$) | $k_{A1}$ [mA/d] | $I_C$ [mA] ($I_B = 3\,\text{mA}$) | $\alpha_{A1}$ [d] ($6\,\text{mA}$) | $k_{A1}$ [mA/d] | $I_C$ [mA] ($I_B = 6\,\text{mA}$) | $\alpha_{A1}$ [d] ($9\,\text{mA}$) | $k_{A1}$ [mA/d] | $I_C$ [mA] ($I_B = 9\,\text{mA}$) |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 10 | 12/120 | 1 | 61 | 600/120 | 305 | 70,5 | 1500/150 | 705 | 110,0 | 1500/150 | 1100 |
| 20 | 12/120 | 2 | 61,2 | 600/120 | 306 | 71,2 | 1500/150 | 712 | 111,0 | 1500/150 | 1110 |
| 30 | 12/120 | 3 | 62 | 600/120 | 309 | 72,0 | 1500/150 | 720 | 112,1 | 1500/150 | 1121 |
| 40 | 12/120 | 4 | 62,1 | 600/120 | 310 | 72,3 | 1500/150 | 723 | 113,9 | 1500/150 | 1139 |
| 50 | 12/120 | 5 | 62,5 | 600/120 | 312,5 | 73,0 | 1500/150 | 730 | 115,0 | 1500/150 | 1150 |
| 60 | 12/120 | 6 | 62,8 | 600/120 | 314 | 73,8 | 1500/150 | 738 | 116,5 | 1500/150 | 1165 |
| 80 | 12/120 | 8 | 64 | 600/120 | 320,5 | 74,4 | 1500/150 | 744 | — | — | — |
| 100 | 12/120 | 10 | 64,5 | 600/120 | 322,5 | 77,2 | 1500/150 | 772 | — | — | — |
| 120 | 12/120 | 12 | 65 | 600/120 | 325,5 | 78,9 | 1500/150 | 789 | — | — | — |
| 70 | 24/120 | 14 | 66,5 | 600/120 | 332 | 81,5 | 1500/150 | 815 | — | — | — |

### Výpočet proudového zesilovacího činitele (pro $U_{CE} = 6\,\text{V}$)

Při kolektorovém napětí $U_{CE} = 6\,\text{V}$ odpovídají bázovým proudům $I_B = 3;\; 6;\; 9\,\text{mA}$ kolektorové proudy $I_C = 314;\; 738;\; 1\,165\,\text{mA}$. Proudový zesilovací činitel v intervalu $I_B = 6\text{–}9\,\text{mA}$:

$$h_{21E} = \frac{\Delta I_C}{\Delta I_B} = \frac{1\,165 - 738}{9 - 6} = \frac{427}{3} \approx 142$$

## Závěr

Naměřené výstupní charakteristiky tranzistoru KU 601 v zapojení se společným emitorem potvrzují, že v aktivní oblasti závisí kolektorový proud $I_C$ především na velikosti bázového proudu $I_B$ a s rostoucím napětím $U_{CE}$ roste jen mírně (vlivem Earlyho jevu a oteplení přechodu). Převodová charakteristika při $U_{CE} = 6\,\text{V}$ je v měřeném rozsahu téměř lineární s proudovým zesilovacím činitelem $h_{21E} \approx 142$.
