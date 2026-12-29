# 7. Měření výkonu a energie

> **Téma:** Druhy elektrických výkonů v AC obvodech, měření činného výkonu wattmetrem (zapojení I a II, korekce vlastní spotřeby, konstanta wattmetru), V/A metoda, měření výkonu v trojfázových sítích (Aronovo zapojení) a měření elektrické energie elektroměry.

---

## Druhy elektrického výkonu a energie

Ve **stejnosměrných obvodech** existuje jediný elektrický výkon $P = U \cdot I$ $[\text{W}]$.

V **jednofázových harmonických střídavých obvodech** rozlišujeme tři druhy výkonu (tvoří pravoúhlý **trojúhelník výkonů** s úhlem fázového posunu $\varphi$ mezi napětím a proudem):

| Veličina | Značka | Jednotka | Vzorec | Fyzikální význam |
| :--- | :---: | :---: | :---: | :--- |
| **Činný výkon** | $P$ | $\text{W}$ (watt) | $P = U \cdot I \cdot \cos\varphi$ | Skutečně přeměněný výkon na teplo, světlo či mechanickou práci. |
| **Jalový výkon** | $Q$ | $\text{var}$ | $Q = U \cdot I \cdot \sin\varphi$ | Výkon periodicky se přelévající mezi zdrojem a magnetickým/elektrickým polem zátěže (nezvyšuje užitečnou práci, zatěžuje vedení). |
| **Zdánlivý výkon** | $S$ | $\text{VA}$ | $S = U \cdot I = \sqrt{P^2 + Q^2}$ | Dimenzovací výkon zdrojů, transformátorů a vedení. |
| **Účiník** | $\cos\varphi$ | bezrozměrný | $\cos\varphi = \dfrac{P}{S}$ | Poměr činného a zdánlivého výkonu ($0 \le \cos\varphi \le 1$). |

**Elektrická energie (práce)** $W$ je integrálem činného výkonu za čas $t$ (u stálého výkonu $W = P \cdot t$). Základní jednotkou je joule ($1\,\text{J} = 1\,\text{W}\cdot\text{s}$), v praxi se používá **kilowatthodina** ($1\,\text{kWh} = 3{,}6\,\text{MJ}$).

---

## 1. Měření činného výkonu wattmetrem

K měření činného výkonu $P$ se nejčastěji používá **elektrodynamický** (příp. ferodynamický nebo elektronický) **wattmetr**, který má dvě cívky:

- **proudová cívka (`PC`)** – zapojuje se **sériově** se spotřebičem (malý odpor $R_{PC}$),
- **napěťová cívka (`NC`)** – zapojuje se **paralelně** k obvodu (velký odpor $R_{NC}$).

> **Důležité zásady při práci s wattmetrem:**
> 1. **Současné zapojení ampérmetru a voltmetru:** spolu s wattmetrem se téměř vždy zapojuje i `A`-metr a `V`-metr – jednak pro výpočet zdánlivého výkonu $S = U \cdot I$ a následné zjištění účiníku $\cos\varphi = \dfrac{P}{S}$, jednak jako **kontrola proti přetížení a poškození wattmetru** (při malém $\cos\varphi$ může ručka wattmetru ukazovat jen malou výchylku, přestože proudová či napěťová cívka jsou již přetíženy!).
> 2. **Svorky označené tečkou / hvězdičkou (`•` / `*`):** označují počátky vinutí `PC` a `NC` – musí být zapojeny k témuž potenciálu (zpravidla směrem ke zdroji), aby wattmetr ukazoval kladnou výchylku.
> 3. **Konstanta wattmetru $k_W$:** analogový wattmetr mívá několik proudových a napěťových rozsahů ($I_R, U_R$) a společnou stupnici o $\alpha_{\max}$ dílcích:
>    $$k_W = \frac{U_R \cdot I_R}{\alpha_{\max}} \quad [\text{W/dílek}], \qquad P_W = k_W \cdot \alpha$$

Stejně jako u Ohmovy metody existují **dvě základní zapojení wattmetru** podle toho, zda je napěťová cívka zapojena za proudovou cívkou (u spotřebiče) nebo před ní (u zdroje).

### Zapojení I (napěťová cívka a voltmetr za proudovou cívkou – u spotřebiče)

```text
           I_Z     I_A         U_PC
          ---->---( A )---+---(• PC )---+-------+-----> I_S
                          |     W       |       |       |
       ( ~ ) U_Z          |    (•)      |      (V)    [ S ] spotřebič
                          |    (NC)     o T_2   |       |
                          |     | I_NC  |       |       |
          ----------------+-----+-------+-------+-------+
```

- **Kdy použít:**
  - pro **měření výkonu spotřebiče s malou impedancí** (malé napětí, velký proud → ztráta v `NC` je malá oproti $P_S$),
  - pro **měření výkonu zdroje pracujícího do velké zatěžovací impedance** (malý proud → ztráta v `PC` a `A` je malá).
- **Korekce vlastních spotřeb:**
  - Napěťová cívka wattmetru je přímo na svorkách spotřebiče, ale proudovou cívkou teče $I_S + I_{NC}$ (při odečtu wattmetru se voltmetr odpojuje tlačítkem `T_2`, aby jeho spotřeba nezatěžovala údaj $P_W$). Skutečný výkon spotřebiče $P_S$ (při odpojeném V-metru) je:
    $$P_S = P_W - \frac{U_V^2}{R_{NC}}$$
  - Výkon dodávaný zdrojem $P_Z$ (při odpojeném V-metru) zahrnuje navíc ztráty na `A`-metru a proudové cívce `PC`:
    $$P_Z = P_W + I^2 \cdot (R_{PC} + R_A)$$

### Zapojení II (napěťová cívka a voltmetr před proudovou cívkou – u zdroje)

```text
                               U_PC       U_A
          ----+-------+---(• PC )---( A )---+-----> I_S
              |       |     W        I_A    |
       ( ~ ) (V) U_V  |    (•)            [ S ] spotřebič
         U_Z  |       |    (NC)             |
              |       |     | I_NC          |
          ----+-------+-----+---------------+
```

- **Kdy použít:**
  - pro **měření výkonu spotřebiče s velkou impedancí** (malý proud → ztráta na $R_{PC} + R_A$ je zanedbatelná),
  - pro **měření výkonu zdroje pracujícího do malé zatěžovací impedance** (malé napětí → ztráta na $R_V \parallel R_{NC}$ je zanedbatelná).
- **Korekce vlastních spotřeb:**
  - Proudová cívka měří přesný proud spotřebiče $I_S = I_A$, ale napěťová cívka snímá napětí zdroje $U_S + U_{PC} + U_A$. Skutečný výkon spotřebiče $P_S$:
    $$P_S = P_W - I^2 \cdot (R_{PC} + R_A)$$
    *(Pozn.: V rukopisu je $R_{PC}$ označeno jako $R_{CA}$ – odpor proudové cívky.)*
  - Výkon dodávaný zdrojem $P_Z$ (při připojeném V-metru i NC před proudovou cívkou):
    $$P_Z = P_W + \frac{U_V^2}{R_V \parallel R_{NC}} = P_W + U_V^2 \left(\frac{1}{R_V} + \frac{1}{R_{NC}}\right)$$

---

## 2. Měření výkonu V/A metodou

- U **stejnosměrného proudu** určíme přímo činný výkon $P = U \cdot I$.
- U **střídavého proudu** měří V/A metoda pouze **zdánlivý výkon** $S = U \cdot I$ (neznáme fázový posun $\varphi$; činný výkon $P = U \cdot I$ platí jen pro čistě odporovou zátěž s $\cos\varphi = 1$).
- **Volba zapojení podle impedance spotřebiče:**
  - **Malá impedance spotřebiče** ($Z_S < \sqrt{R_A R_V}$): voltmetr přímo na spotřebiči (`A` před `V`),
  - **Velká impedance spotřebiče** ($Z_S > \sqrt{R_A R_V}$): ampérmetr přímo v sérii se spotřebičem (`V` před `A`).
  *(Pozn.: Na původním ručním skenu dole jsou popisky „velká impedance“ a „malá impedance“ u dvou dolních nákresů V/A metody omylem prohozené oproti správnému pravidlu i oproti zapojením wattmetru výše.)*

---

## 3. Měření výkonu v trojfázových soustavách *(doplnění)*

1. **Souměrná zátěž (libovolné zapojení Y nebo $\Delta$):** stačí **1 wattmetr** zapojený v jedné fázi (při nedostupném nulovém vodiči se vytvoří umělý nulový bod třemi stejnými rezistory):
   $$P = 3 \cdot P_1$$
2. **Nesouměrná čtyřvodičová soustava (L1, L2, L3 + N):** použijí se **3 wattmetry**, každý mezi fázovým a nulovým vodičem:
   $$P = P_1 + P_2 + P_3$$
3. **Nesouměrná třívodičová soustava (bez nulového vodiče) – Aronovo zapojení (metoda 2 wattmetrů):**
   - Dva wattmetry mají proudové cívky v libovolných dvou fázích (např. L1 a L3) a jejich napěťové cívky jsou zapojeny proti zbývající třetí fázi (L2), tedy $W_1$ měří $I_1, U_{12}$ a $W_2$ měří $I_3, U_{32}$.
   - **Celkový činný výkon** (platí pro libovolnou i nesouměrnou zátěž a dokonce i pro nesinusové průběhy!):
     $$P = P_1 + P_2$$
     *(Při $\cos\varphi < 0{,}5$, tedy $\varphi > 60^\circ$, ukazuje jeden z wattmetrů zápornou výchylku – je nutno přepólovat jeho napěťovou cívku a hodnotu odečíst!)*
   - Pro **souměrnou harmonickou zátěž** lze z Aronova zapojení určit i **jalový výkon** a účiník:
     $$Q = \sqrt{3} \cdot (P_1 - P_2), \qquad \tan\varphi = \sqrt{3} \cdot \frac{P_1 - P_2}{P_1 + P_2}$$

---

## 4. Měření elektrické energie (elektroměry)

Elektroměr integruje činný výkon v čase a měří tak **činnou elektrickou energii (práci)** v $\text{kWh}$ (existují i elektroměry jalové energie v $\text{kvarh}$). *(Pozn.: V rukopisu u hesla „elektroměr“ stojí zkráceně „měří činný výkon“ – přesněji jeho otáčky odpovídají činnému výkonu a počítadlo integruje činnou energii.)*

### Indukční elektroměr (viz také otázka č. 2)

- Obsahuje napěťovou cívku `NC`, proudovou cívku `PC`, hliníkový kotouček, permanentní brzdný magnet a mechanické počítadlo se šnekovým převodem.
- Důležitým údajem na štítku je **konstanta elektroměru** $C_e$ v $\text{ot/kWh}$ (počet otáček kotoučku na $1\,\text{kWh}$ spotřebované energie).
- **Kontrola přesnosti elektroměru (cejchování):** změří se čas $t\,[\text{s}]$ potřebný pro $N$ otáček kotoučku při konstantním výkonu $P_W\,[\text{W}]$ měřeném přesným wattmetrem:
  $$P_e = \frac{3600 \cdot 1000 \cdot N}{C_e \cdot t} \quad [\text{W}], \qquad \delta = \frac{P_e - P_W}{P_W} \cdot 100\,\%$$

### Elektronické (statické) elektroměry *(doplnění)*

- Nemají žádné pohyblivé části; proud se snímá bočníkem, MTP nebo Hallovou sondou, napětí odporovým děličem.
- Okamžité hodnoty $u(t)$ a $i(t)$ se vzorkují v A/D převodníku a digitální signálový procesor vypočítává $P = \frac{1}{T}\int u(t)i(t)\,\mathrm{d}t$ a energii $W = \sum P \cdot \Delta t$.
- Umožňují snadné **vícetarifní měření** (VT/NT), měření ve všech čtyřech kvadrantech (odběr i dodávka z FVE), vyšší přesnost a dálkový odečet (*smart metering*), přičemž konstanta se udává v **$\text{imp/kWh}$** (blikání LED).

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/07-sken-01.jpg)
