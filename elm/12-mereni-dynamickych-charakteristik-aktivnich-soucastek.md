# 12. Měření dynamických charakteristik aktivních součástek

> **Téma:** Malosignálové (dynamické) parametry aktivních součástek v okolí pracovního bodu – diferenciální odpor, hybridní ($h$) parametry bipolárního tranzistoru pro nízké kmitočty, jejich měření, admitanční ($y$) parametry pro vysoké kmitočty a mezní kmitočtové a spínací parametry.

---

## 1. Princip dynamických charakteristik a diferenciální odpor

Zatímco statické charakteristiky popisují klidový stejnosměrný stav, **dynamické (malosignálové) parametry a charakteristiky** vyjadřují **změny kolem nastaveného pracovního bodu** $P$ při přivedení malého střídavého signálu. Protože v dostatečně malém okolí pracovního bodu lze zakřivenou V/A charakteristiku nahradit tečnou, chová se aktivní součástka pro malé signály jako **lineární obvod (čtyřpól)**.

```text
         I
         ▲             /
         │            / P'(U', I')
      I' ├ ─ ─ ─ ─ ─ ●
         │          /│
    ΔI   │         / │
         │   P    /  │
       I ├ ─ ●───┴───┘
         │  /│   ΔU  │
         └─┴─┴───────┴────► U
             U       U'
```

Při změně pracovního bodu z $P(U, I)$ na $P'(U', I')$ se definují přírůstky $\Delta U = U' - U$ a $\Delta I = I' - I$. **Diferenciální (dynamický) odpor** v pracovním bodě $P$ je dán směrnicí tečny ke charakteristice:

$$
r_d = \frac{\Delta U}{\Delta I} \quad \left(\text{přesně } r_d = \frac{\mathrm{d}u}{\mathrm{d}i}\right)
$$

- Například u polovodičové diody v propustném směru platí pro pokojovou teplotu přibližný vztah $r_d \approx \frac{U_T}{I_D} \approx \frac{26\text{ mV}}{I_D}$ (tj. s rostoucím proudem $I_D$ diferenciální odpor klesá).
- Pro zesilovač zatížený střídavou impedancí $Z_z$ se v soustavě výstupních charakteristik sestrojuje **dynamická (střídavá) zatěžovací přímka**, která prochází klidovým pracovním bodem $P$ a má strmější sklon než stejnosměrná zatěžovací přímka ($R_{z\sim} < R_{z=}$).

---

## 2. Hybridní parametry ($h$-parametry) bipolárního tranzistoru

Pro nízké kmitočty (řádově do stovek kHz až jednotek MHz) se bipolární tranzistor modeluje jako lineární aktivní čtyřpól popsaný **hybridními (smíšenými) rovnicemi** pro malé střídavé složky $u_1, i_1$ na vstupu a $u_2, i_2$ na výstupu:

$$
\begin{aligned}
u_1 &= h_{11} \cdot i_1 + h_{12} \cdot u_2 \\
i_2 &= h_{21} \cdot i_1 + h_{22} \cdot u_2
\end{aligned}
$$

> [!NOTE]
> V ručně psaných poznámkách na skenu je ve druhé rovnici drobný překlep ($h_{12} \cdot U_2$); správný člen je samozřejmě $h_{22} \cdot u_2$. V zapojení se společným emitorem se k indexům přidává písmeno $e$ ($h_{11e}, h_{12e}, h_{21e}, h_{22e}$).

### Význam a definice jednotlivých $h$-parametrů

| Parametr | Definice | Podmínka | Název a fyzikální význam | Jednotka | Typická hodnota (Si NPN, SE, $I_C = 1\text{ mA}$) |
| :---: | :--- | :---: | :--- | :---: | :--- |
| **$h_{11}$** | $h_{11} = \left.\dfrac{u_1}{i_1}\right\|_{u_2 = 0}$ | Výstup střídavě **nakrátko** ($u_2 = 0$) | Vstupní impedance nakrátko | $\Omega$ | $1\text{–}5\text{ k}\Omega$ |
| **$h_{21}$** | $h_{21} = \left.\dfrac{i_2}{i_1}\right\|_{u_2 = 0}$ | Výstup střídavě **nakrátko** ($u_2 = 0$) | Proudový zesilovací činitel nakrátko ($\beta$) | $1$ (bezrozměr.) | $100\text{–}500$ |
| **$h_{12}$** | $h_{12} = \left.\dfrac{u_1}{u_2}\right|_{i_1 = 0}$ | Vstup střídavě **naprázdno** ($i_1 = 0$) | Zpětný napěťový činitel naprázdno | $1$ (bezrozměr.) | $10^{-4}\text{–}10^{-3}$ |
| **$h_{22}$** | $h_{22} = \left.\dfrac{i_2}{u_2}\right|_{i_1 = 0}$ | Vstup střídavě **naprázdno** ($i_1 = 0$) | Výstupní admitance naprázdno | $\text{S}$ | $10\text{–}50\,\mu\text{S}$ |

### Proč se nazývají „hybridní“?

Protože kombinují veličiny s různými rozměry – jeden parametr je impedance ($\Omega$), jeden admitance ($\text{S}$) a dva jsou bezrozměrné poměry. Hlavní praktickou výhodou je snadná měřitelnost při nízkých kmitočtech:
- **Střídavý zkrat na výstupu ($u_2 = 0$):** snadno se realizuje připojením dostatečně velkého blokovacího kondenzátoru paralelně k výstupu (příp. měřením úbytku na velmi malém snímacím rezistoru $R_s \ll 1/h_{22}$), přičemž stejnosměrný pracovní bod zůstane zachován.
- **Střídavý stav naprázdno na vstupu ($i_1 = 0$):** realizuje se zapojením velkého sériového odporu (nebo velké tlumivky $X_L \gg h_{11}$) do obvodu báze, aby bázovým obvodem nemohl protékat střídavý proud.

---

## 3. Měření parametru $h_{21e}$ (a ostatních $h$-parametrů)

### Přírůstkové (statické/kvazistatické) měření $h_{21e}$ ze skenu

Pro rychlé zjištění proudového zesilovacího činitele $h_{21e}$ v okolí pracovního bodu lze použít základní zapojení ze skenu:

```text
           R_B (proměnný)    I_B            I_C
    ┌─────┐   ┌────┐       ┌────┐        ┌────┐   ┌─────┐
  + │     ├───┤ R_B├───┬───┤ A1 ├──┐ C ┌─┤ A2 ├───┤     │ +
    │U_BE │   └────┘   │   └────┘ ╭┴───┴╮└────┘   │U_CE │
  - │     │            │       B ─┤ NPN │         │     │ -
    └─────┘            │          ╰┬───┬╯         └─────┘
       │              (V) U_BE     │ E │             │
       └───────────────┴───────────┴───┴─────────────┘
```

1. Pomocí zdroje $U_{CE}$ nastavíme požadované kolektorové napětí (během měření zůstává konstantní, takže $\Delta U_{CE} = 0$, což odpovídá podmínce $u_2 = 0$).
2. Rezistorem $R_B$ nastavíme výchozí bázový proud $I_{B1}$ a odečteme kolektorový proud $I_{C1}$.
3. Mírnou změnou $R_B$ změníme bázový proud na $I_{B2}$ a odečteme nový kolektorový proud $I_{C2}$.
4. Dynamický proudový zesilovací činitel spočítáme jako poměr přírůstků:

$$
h_{21e} = \left.\frac{\Delta I_C}{\Delta I_B}\right|_{U_{CE} = \text{konst.}} = \frac{I_{C2} - I_{C1}}{I_{B2} - I_{B1}}
$$

### Střídavé (malosignálové) měření $h$-parametrů

Přesnější laboratorní měření se provádí střídavým signálem nízkého kmitočtu (typicky $f = 1\text{ kHz}$) s malou amplitudou (aby nedošlo ke zkreslení):
- **Měření $h_{11e}$ a $h_{21e}$:** Do báze se přes velký rezistor $R_g \gg h_{11e}$ a oddělovací kondenzátor přivádí známý střídavý proud $i_1 = u_g / R_g$ (zdroj konstantního proudu). Výstup kolektoru je střídavě zkratován přes malý snímací rezistor $R_s$ (např. $10\text{–}100\,\Omega$) a velký kondenzátor. Citlivým střídavým milivoltmetrem se změří $u_1$ (na bázi) a $u_s = i_2 \cdot R_s$ (na $R_s$):
  $$h_{11e} = \frac{u_1}{i_1}, \qquad h_{21e} = \frac{u_s / R_s}{i_1}$$
- **Měření $h_{12e}$ a $h_{22e}$:** Vstup báze je střídavě naprázdno (velká tlumivka nebo rezistor $R_B \gg h_{11e}$). Na výstup (kolektor) se přes oddělovací kondenzátor přivede střídavé napětí $u_2$. Změří se indukované napětí na bázi $u_1$ a výstupní proud $i_2$ (z úbytku na malém sériovém odporu):
  $$h_{12e} = \frac{u_1}{u_2}, \qquad h_{22e} = \frac{i_2}{u_2}$$

---

## 4. Admitanční parametry ($y$-parametry) pro vysoké kmitočty

Při vysokých kmitočtech (jednotky až stovky MHz) se silně uplatňují **parazitní kapacity přechodů** ($C_{be}, C_{bc}$) a indukčnosti přívodů. Realizace stavu „naprázdno“ ($i_1 = 0$) se stává technicky nemožnou, protože i malá parazitní kapacita představuje při vysokém kmitočtu nízkou reaktanci ($X_C = \frac{1}{2\pi f C}$).

Proto se pro vysoké kmitočty používají **admitanční parametry ($y$-parametry)**, u kterých se **všechny čtyři parametry definují za stavu nakrátko** (buď $u_2 = 0$, nebo $u_1 = 0$), což lze při VF snadno zajistit blokovacími kondenzátory.

### Rovnice čtyřpólu v $y$-parametrech

$$
\begin{aligned}
i_1 &= y_{11} \cdot u_1 + y_{12} \cdot u_2 \\
i_2 &= y_{21} \cdot u_1 + y_{22} \cdot u_2
\end{aligned}
$$

> [!NOTE]
> V ručně psaných poznámkách na skenu je ve druhé rovnici drobný překlep v označení levé strany ($Y_2$ místo $I_2$). Všechny $y$-parametry jsou při VF obecně **komplexní veličiny**: $y_{ij} = g_{ij} + j b_{ij}$ (reálná vodivostní složka $g$ a imaginární susceptanční složka $b$).

### Přehled $y$-parametrů

| Parametr | Definice | Podmínka | Název | Jednotka |
| :---: | :--- | :---: | :--- | :---: |
| **$y_{11}$** | $y_{11} = \left.\dfrac{i_1}{u_1}\right\|_{u_2 = 0}$ | Výstup nakrátko ($u_2 = 0$) | Vstupní admitance nakrátko | $\text{S}$ |
| **$y_{21}$** | $y_{21} = \left.\dfrac{i_2}{u_1}\right\|_{u_2 = 0}$ | Výstup nakrátko ($u_2 = 0$) | Přenosová admitance (strmost) nakrátko | $\text{S}$ |
| **$y_{12}$** | $y_{12} = \left.\dfrac{i_1}{u_2}\right\|_{u_1 = 0}$ | Vstup nakrátko ($u_1 = 0$) | Zpětná admitance nakrátko | $\text{S}$ |
| **$y_{22}$** | $y_{22} = \left.\dfrac{i_2}{u_2}\right\|_{u_1 = 0}$ | Vstup nakrátko ($u_1 = 0$) | Výstupní admitance nakrátko | $\text{S}$ |

- Měření $y$-parametrů se provádí pomocí **VF admitančních můstků** nebo **vektorových analyzátorů**.
- Pro velmi vysoké a mikrovlnné kmitočty (nad $300\text{ MHz}$ až desítky GHz), kde již nelze realizovat ani spolehlivý zkrat kvůli indukčnosti přívodů a riziku rozkmitání tranzistoru, se používají **rozptylové parametry ($S$-parametry: $S_{11}, S_{21}, S_{12}, S_{22}$)**, které se měří na vedení zakončeném přesnou charakteristickou impedancí (obvykle $Z_0 = 50\,\Omega$) pomocí vektorového obvodového analyzátoru (VNA).

---

## 5. Doplnění: Kmitočtové, spínací a FET dynamické parametry

### Kmitočtové parametry tranzistoru

S rostoucím kmitočtem klesá proudový zesilovací činitel $|h_{21e}|$ (kvůli parazitním kapacitám a konečné době průletu nosičů bází):
- **Mezní kmitočet $f_\beta$ (též $f_{h21e}$):** kmitočet, při kterém $|h_{21e}|$ klesne na $\frac{1}{\sqrt{2}} \approx 0{,}707$ (o $3\text{ dB}$) své nízkofrekvenční hodnoty $h_{21e0}$.
- **Tranzitní kmitočet $f_T$:** kmitočet, při kterém modul proudového zesilovacího činitele v zapojení SE klesne na jednotku ($|h_{21e}| = 1$). Platí přibližně:

$$
f_T \approx h_{21e0} \cdot f_\beta
$$

### Unipolární tranzistory (JFET, MOSFET) a elektronky

Protože je vstupní proud unipolárního tranzistoru zanedbatelný, je hlavním dynamickým parametrem **strmost** $S$ (též $g_m$ či $y_{21s}$):

$$
S = g_m = \left.\frac{\Delta I_D}{\Delta U_{GS}}\right|_{U_{DS} = \text{konst.}} \quad [\text{S, mS, mA/V}]
$$

### Spínací (impulzní) parametry aktivních součástek

Při použití tranzistoru jako spínače se osciloskopem měří dynamické časové odezvy na obdélníkový řídicí impulz:
- **$t_d$ (doba zpoždění, *delay time*):** čas od náběhu řídicího impulzu do dosažení $10\,\%$ kolektorového proudu $I_C$,
- **$t_r$ (doba náběhu, *rise time*):** čas vzrůstu $I_C$ z $10\,\%$ na $90\,\%$,
- **$t_s$ (doba saturace/akumulace, *storage time*):** zpoždění vypnutí dané odsáváním přebytečných nosičů z báze po zániku řídicího impulzu (do poklesu $I_C$ na $90\,\%$),
- **$t_f$ (doba doběhu, *fall time*):** čas poklesu $I_C$ z $90\,\%$ na $10\,\%$.

Celková doba zapnutí je $t_{\text{on}} = t_d + t_r$ a celková doba vypnutí $t_{\text{off}} = t_s + t_f$.

---

## Původní poznámky a schémata

![Původní poznámky – Měření dynamických charakteristik aktivních součástek](obrazky/12-sken-01.jpg)
