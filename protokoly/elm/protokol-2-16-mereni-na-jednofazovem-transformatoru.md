# Úloha č. 2.16 – Měření na jednofázovém transformátoru

> **Předmět:** ELM | **Téma:** Určení převodu napětí, měření naprázdno a měření nakrátko na jednofázovém transformátoru

## Zadání

U daného jednofázového transformátoru ($220/20\,\text{V}$, $100\,\text{VA}$) určete převod napětí a proveďte zkoušku naprázdno a zkoušku nakrátko. Vypočtěte ztráty v železe, ztráty v mědi, účiníky, procentní napětí nakrátko a ustálený zkratový proud.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / typové označení |
| :-: | :--- | :--- |
| 1 | Regulační autotransformátor | $(0\text{–}220)\,\text{V}\sim$ |
| 2 | Jednofázový transformátor | $220 / 20\,\text{V}\sim$, $S_N = 100\,\text{VA}$ |
| 3 | Ampérmetr | $(0{,}1\text{–}1)\,\text{A}\sim$, EL 110 |
| 4 | Voltmetr V1 | $(10\text{–}220)\,\text{V}\sim$, DU-10 |
| 5 | Voltmetr V2 | $(10\text{–}20)\,\text{V}\sim$ |
| 6 | Wattmetr | $(60\text{–}240)\,\text{V}$, $(0{,}5\text{–}1)\,\text{A}$, odpor napěťové cívky $R_{NC} = 2\,000\,\Omega$ |

## Teoretický rozbor a schéma zapojení

- **Převod napětí:** $p = \dfrac{U_2}{U_1}$
- **Zkouška naprázdno (určení ztrát v železe $\Delta P_0$):**
  $$P_{NC} = \frac{U_1^2}{R_{NC}}, \qquad \Delta P_0 = P_0 - P_{NC}, \qquad \cos\varphi_0 = \frac{\Delta P_0}{U_1 \cdot I_0}$$
- **Zkouška nakrátko (určení ztrát v mědi $\Delta P_K$, napětí nakrátko $u_K$ a ustáleného zkratového proudu $I_{KU}$):**
  $$I_N = \frac{S_N}{U_N}, \qquad P_{NC} = \frac{U_{1K}^2}{R_{NC}}, \qquad \Delta P_K = P_K - P_{NC}, \qquad \cos\varphi_K = \frac{\Delta P_K}{U_{1K} \cdot I_N}$$
  $$u_K = \frac{U_{1K}}{U_N} \cdot 100\,\%, \qquad I_{KU} = I_N \cdot \frac{100}{u_K}$$

![Schéma zapojení pro měření na jednofázovém transformátoru](obrazky/protokol-2-16-schema-1f-trafo.jpg)

## Postup měření

1. **Převod napětí:** Regulačním autotransformátorem nastavíme na voltmetru V1 polovinu jmenovitého napětí $U_1 = 110\,\text{V}$ a na voltmetru V2 odečteme sekundární napětí $U_2$.
2. **Měření naprázdno:** Odpojíme voltmetr V2, nastavíme jmenovité napětí $U_1 = 220\,\text{V}$ a odečteme proud naprázdno $I_0$ a příkon $P_0$. Z odečtu $P_0$ odečteme vlastní spotřebu napěťové cívky wattmetru $P_{NC}$.
3. **Měření nakrátko:** Regulační autotransformátor přepojíme na bezpečný napájecí zdroj $24\,\text{V}\sim$ a sekundární vinutí transformátoru zkratujeme. Postupným zvyšováním napětí od nuly nastavíme jmenovitý primární proud $I_N = S_N / U_N = 0{,}46\,\text{A}$ a odečteme napětí nakrátko $U_{1K}$ a příkon $P_K$.

## Naměřené hodnoty a výpočty

**Štítkové údaje transformátoru:** $S_N = 100\,\text{VA}$, $U_N = 220\,\text{V}$, $I_N = \dfrac{100}{220} \approx 0{,}46\,\text{A}$.

### Převod napětí

| $U_1$ [V] | $\alpha_{V2}$ [d] | $k_{V2}$ [V/d] | $U_2$ [V] | $p$ [-] |
| :-: | :-: | :-: | :-: | :-: |
| 110 | 55 | 120/60 | 10,6 | 0,096 |

$$p = \frac{U_2}{U_1} = \frac{10{,}6}{110} = 0{,}096$$

### Měření naprázdno

| $U_1$ [V] | $I_0$ [A] | $\alpha_W$ [d] | $k_W$ [W/d] | $P_0$ [W] | $R_{NC}$ [$\Omega$] | $P_{NC}$ [W] | $\Delta P_0$ [W] | $\cos\varphi_0$ [-] |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 220 | 0,132 | 12 | $240 \cdot 0{,}5 / 12$ | 29,0 | 2000 | 24,2 | 4,8 | 0,165 |

$$P_{NC} = \frac{U_1^2}{R_{NC}} = \frac{220^2}{2\,000} = 24{,}2\,\text{W}, \qquad \Delta P_0 = P_0 - P_{NC} = 29{,}0 - 24{,}2 = 4{,}8\,\text{W}$$

$$\cos\varphi_0 = \frac{\Delta P_0}{U_1 \cdot I_0} = \frac{4{,}8}{220 \cdot 0{,}132} = 0{,}165$$

### Měření nakrátko

| $I_N$ [A] | $U_{1K}$ [V] | $\alpha_W$ [d] | $k_W$ [W/d] | $P_K$ [W] | $R_{NC}$ [$\Omega$] | $P_{NC}$ [W] | $\Delta P_K$ [W] | $\cos\varphi_K$ [-] | $u_K$ [%] | $I_{KU}$ [A] |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 0,46 | 14,2 | 27 | 30/120 | 6,75 | 2000 | 0,10 | 6,65 | 1,00 | 6,47 | 7,10 |

$$P_{NC} = \frac{U_{1K}^2}{R_{NC}} = \frac{14{,}2^2}{2\,000} = 0{,}10\,\text{W}, \qquad \Delta P_K = P_K - P_{NC} = 6{,}75 - 0{,}10 = 6{,}65\,\text{W}$$

$$u_K = \frac{U_{1K}}{U_N} \cdot 100\,\% = \frac{14{,}23}{220} \cdot 100\,\% = 6{,}47\,\%, \qquad I_{KU} = I_N \cdot \frac{100}{u_K} = 0{,}46 \cdot \frac{100}{6{,}47} = 7{,}10\,\text{A}$$

## Závěr

Změřený převod napětí $p = 0{,}096$ odpovídá jmenovitému převodu transformátoru ($20 / 220 \approx 0{,}091$ včetně korekce na úbytek napětí při zatížení). Po odečtení vlastní spotřeby napěťové cívky wattmetru jsou ztráty v železe naprázdno ($\Delta P_0 = 4{,}8\,\text{W}$) menší než ztráty v mědi nakrátko ($\Delta P_K = 6{,}65\,\text{W}$). Zatímco naprázdno má transformátor výrazně induktivní charakter ($\cos\varphi_0 = 0{,}165$), nakrátko převažuje činný odpor vinutí a účiník se blíží jedné ($\cos\varphi_K \approx 1{,}00$). Procentní napětí nakrátko $u_K = 6{,}47\,\%$ odpovídá ustálenému zkratovému proudu $I_{KU} = 7{,}10\,\text{A}$.
