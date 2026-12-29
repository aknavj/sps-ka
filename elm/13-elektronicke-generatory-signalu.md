# 13. Elektronické generátory signálů

> **Téma:** Rozdělení elektronických měřicích generátorů podle tvaru signálu a kmitočtového pásma, požadavky na stabilitu a zkreslení, nízkofrekvenční (Wienův RC) a vysokofrekvenční generátory, rozmítané generátory (wobblery), generátory tvarovaných a šumových signálů a moderní syntéza kmitočtu (PLL, DDS).

---

## 1. Rozdělení elektronických generátorů

Elektronické měřicí generátory slouží jako přesné a definované zdroje zkušebních signálů při měření vlastností elektronických součástek, zesilovačů, filtrů i přenosových soustav.

### Rozdělení podle tvaru generovaného napětí

1. **Generátory harmonického (sinusového) napětí:**
   - **bez modulace** (nemodulované – např. tónové generátory),
   - **s modulací** (umožňují amplitudovou AM, kmitočtovou FM, fázovou PM či impulzovou IM modulaci).
2. **Generátory tvarovaných (neharmonických) napětí:**
   - **obdélníkové** (symetrické i asymetrické),
   - **pilové a trojúhelníkové**,
   - **impulzové** (definovaná šířka impulzu, perioda, strmost hran a zpoždění).
3. **Generátory šumového napětí** (náhodný signál se spojitým spektrem – např. bílý a růžový šum).

### Rozdělení podle kmitočtového pásma

| Pásmo | Kmitočtový rozsah | Typické použití |
| :--- | :---: | :--- |
| **Velmi nízké frekvence (VNF / infrazvuk)** | $10^{-3}\text{ až }10^1\text{ Hz}$ | Regulační a automatizační technika, mechanické vibrace |
| **Nízké frekvence (NF / akustické)** | $10^1\text{ až }10^5\text{ Hz}$ | Měření NF zesilovačů, filtrů, elektroakustika |
| **Vysoké frekvence (VF)** | $10^4\text{ až }10^7\text{ Hz}$ *(resp. až $10^9\text{ Hz}$)* | Radiotechnika, VF obvody, přijímače, vysílače |
| **Velmi vysoké a mikrovlnné frekvence (VVF)** | $> 10^8\text{ až }10^{11}\text{ Hz}$ | Telekomunikace, radarová technika, vysokorychlostní spoje |

> [!NOTE]
> V ručně psaných poznámkách je u nízkých frekvencí drobný přepis `$10^1 \div 105$` (chybějící horní index) – správně jde o rozsah $10^1\text{ až }10^5\text{ Hz}$ (tj. $10\text{ Hz}$ až $100\text{ kHz}$).

### Obecné požadavky na měřicí generátory

- **Vysoká kmitočtová stabilita**, stálost a přesnost nastaveného kmitočtu (malý teplotní a časový drift).
- **Co nejmenší harmonické zkreslení** (u harmonických generátorů) a stálost výstupní amplitudy v celém přelaďovacím rozsahu.
- **Definovaný a nízký výstupní odpor** (přizpůsobený zátěži, obvykle $50\,\Omega$, $75\,\Omega$ nebo $600\,\Omega$) a přesný kalibrovaný výstupní dělič (atenuátor).

---

## 2. Obecné blokové schéma měřicího generátoru

```mermaid
flowchart LR
    OSC["Oscilátor<br/>(RC / LC / DDS)"] --> ODD["Oddělovací stupeň<br/>(eliminace vlivu zátěže)"]
    ODD --> MOD["Modulátor<br/>(AM / FM / IM)"]
    MOD --> VYK["Výkonový zesilovač<br/>+ ALC stabilizace"]
    VYK --> DEL["Kalibrovaný dělič<br/>(atenuátor)"]
    DEL --> VYST["Výstup<br/>(50 Ω / 600 Ω)"]
    VYK -.-> IND["Indikátor výstupní<br/>úrovně (V-metr)"]
```

- **Oddělovací stupeň** zabraňuje tomu, aby změna připojené zátěže ovlivňovala kmitočet oscilátoru.
- **ALC (Automatic Level Control)** udržuje konstantní amplitudu při změně kmitočtu.
- **Kalibrovaný dělič (atenuátor)** umožňuje přesně a krokově (např. po $10\text{ dB}$ nebo $20\text{ dB}$) snižovat výstupní úroveň až do oblasti $\mu\text{V}$ při zachování konstantního výstupního odporu.

---

## 3. Nízkofrekvenční (NF) generátory

Pro nízké kmitočty by cívky v LC oscilátorech byly příliš rozměrné a nekvalitní, proto se jako hlavní obvod používají **RC oscilátory**, nejčastěji s **Wienovým článkem** (případně záznějové generátory směšující dva VF oscilátory).

### Požadavky na NF generátory

- **Plynulá změna kmitočtu** v rámci rozsahu a **dekadické přepínání rozsahů** ($\times 1, \times 10, \times 100, \dots$).
- **Velmi nízké harmonické zkreslení** – běžně pod $1\,\%$, u přesných generátorů pro měření zkreslení pod $0{,}1\,\%$ (až $0{,}01\,\%$).

### Wienův RC článek (zpětnovazební síť)

Wienův článek tvoří kaskáda horní a dolní propusti – sériová větev $R_1, C_1$ a paralelní větev $R_2, C_2$:

```text
          R1       C1
  o─────[────]────┤├────┬─────────o
                        │
  U_1              ┌────┴────┐   U_2
                  ┌┴┐       ═╪═
                  │R2│      C2
                  └┬┘        │
  o────────────────┴────┬────┴────o
```

Při symetrickém návrhu platí podmínka:

$$
R_1 = R_2 = R, \qquad C_1 = C_2 = C
$$

Rezonanční (kvazirezonanční) kmitočet, při němž má Wienův článek **nulový fázový posun** ($\varphi = 0^\circ$) a maximální přenos $\beta = \frac{U_2}{U_1} = \frac{1}{3}$, je:

$$
f_0 = \frac{1}{2\pi R C}
$$

- Pro udržení čistých sinusových kmitů musí mít zesilovač zapojený s Wienovým článkem napěťové zesílení přesně $A_u = 3$ (splnění Barkhausenovy podmínky $A_u \cdot \beta = 1$).
- Stabilizaci amplitudy a nízké zkreslení zajišťuje nelineární prvek v záporné zpětné vazbě (klasicky malá žárovka, PTC/NTC termistor nebo řízený tranzistor FET).
- Plynulé přelaďování se provádí zdvojeným otočným kondenzátorem (nebo zdvojeným potenciometrem), dekadické rozsahy se přepínají změnou rezistorů $R$ (nebo kondenzátorů $C$) v násobcích $10$.

---

## 4. Vysokofrekvenční (VF) generátory

VF generátory využívají laděné **LC oscilátory** (Hartleyův, Colpittsův, Clappův), krystalové oscilátory nebo moderní kmitočtové syntezátory (PLL, DDS).

### Základní požadavky na VF generátory

- **Vysoká kmitočtová stabilita** (kvalitní cívky, teplotní kompenzace, krystalová reference).
- **Možnost modulace:** amplitudová (**AM**), kmitočtová (**FM**), případně impulzová (**IM**) – interním (např. $1\text{ kHz}$) nebo externím modulačním signálem.
- **Malý (definovaný) výstupní odpor** (standardně $50\,\Omega$, v TV a kabelové technice $75\,\Omega$) pro impedanční přizpůsobení koaxiálním kabelům.
- **Dokonalé stínění** (kovové přepážky uvnitř přístroje, průchodkové kondenzátory, stíněný výstupní atenuátor) – zabraňuje nežádoucímu vyzařování VF signálu mimo výstupní konektor, které by při měření citlivých přijímačů (úrovně jednotek $\mu\text{V}$) znehodnotilo měření.

---

## 5. Rozmítané generátory (wobblery)

**Rozmítaný generátor** (wobbler) je VF nebo NF generátor, jehož výstupní kmitočet se pravidelně a plynule mění (rozmítá) v nastaveném kmitočtovém pásmu $(f_{\min} \text{ až } f_{\max})$ při zachování konstantní amplitudy.

- **Použití:** rychlé a přehledné **měření logaritmické amplitudové frekvenční charakteristiky (LAFCH)** (např. pásmových propustí, MF zesilovačů, rezonančních obvodů) při současném zobrazení tvaru této křivky na obrazovce osciloskopu.
- **Princip:** Kmitočet oscilátoru se přelaďuje napětím (pomocí varikapové diody – VCO) řízeným pilovým průběhem, který současně budí horizontální osu **X** osciloskopu. Výstupní signál z měřeného obvodu se demoduluje VF detektorem a přivádí na vertikální osu **Y**. Pro přesný odečet kmitočtu na obrazovce se do signálu přimíchávají přesné **kmitočtové značky (markery)** odvozené z krystalového oscilátoru.

---

## 6. Generátory tvarovaných a šumových napětí

### Generátor obdélníkového napětí (tvarování ze sinusu)

Klasický způsob získání obdélníkového průběhu ze sinusového signálu spočívá v opakovaném **zesilování a omezování** amplitudy:

```mermaid
flowchart LR
    TG["TG<br/>(Tónový generátor)"] -->|"sinus"| O1["OMEZ<br/>(1. omezovač)"]
    O1 -->|"oříznutý lichoběžník"| Z1["Z₁<br/>(zesilovač)"]
    Z1 -->|"strmější lichoběžník"| O2["OMEZ<br/>(2. omezovač)"]
    O2 -->|"téměř obdélník"| Z2["Z₂<br/>(výstupní zesilovač)"]
    Z2 -->|"obdélník se strmými hranami"| OUT["Výstup"]
```

- **Tónový generátor (`TG`)** dodává sinusový signál požadovaného kmitočtu.
- První **omezovač (`OMEZ`)** (diodový nebo tranzistorový) ořízne vrcholy sinusoidy na plochý tvar (vznikne lichoběžník).
- **Zesilovač (`Z₁`)** signál zesílí, čímž se zvýší strmost náběžné a sestupné hrany.
- Druhý **omezovač (`OMEZ`)** a výstupní **zesilovač (`Z₂`)** (případně Schmittův klopný obvod) tvar dále zostří na obdélníkový průběh s krátkou dobou náběhu a doběhu.

### Funkční, impulzové a šumové generátory (doplnění)

- **Funkční generátory:** současně poskytují trojúhelníkový, obdélníkový a sinusový signál. Základem je zpětnovazební smyčka tvořená **integrátorem** (vyrábí lineární trojúhelník) a **Schmittovým klopným obvodem** (překlápí polaritu integrátoru a dává obdélník). Sinusový průběh se z trojúhelníku získává nelineárním (diodovým) tvarovačem.
- **Impulzové generátory:** dovolují nezávisle nastavovat opakovací kmitočet, šířku impulzu (střídu), dobu náběhu/doběhu, amplitudu, stejnosměrný posun (offset) i zpoždění oproti synchronizačnímu impulzu.
- **Generátory šumového napětí:** produkují náhodný signál s definovaným spektrálním rozložením (**bílý šum** má konstantní výkonovou spektrální hustotu na všech kmitočtech; **růžový šum** má pokles $3\text{ dB/oktávu}$). Jako fyzikální zdroj slouží lavinový šum Zenerovy diody, tepelný šum rezistoru nebo digitální generátor pseudonáhodné sekvence (PRBS).
- **Moderní syntéza kmitočtu (PLL a DDS):** dnešní laboratorní generátory využívají buď **fázový závěs (PLL)** s krystalovou referencí, nebo **přímou digitální syntézu (DDS)** – v paměti je uložena tabulka hodnot libovolného průběhu (sinus, obdélník i uživatelské tvary u tzv. **arbitrárních generátorů – AWG**), které se cyklicky posílají na rychlý D/A převodník s krystalovou přesností.

---

## Původní poznámky a schémata

![Původní poznámky – Elektronické generátory signálů](obrazky/13-sken-01.jpg)
