# 29. Měření točivých elektrických strojů asynchronních

> **Téma:** Konstrukce asynchronního motoru (klecový a kroužkový rotor), měření odporu vinutí, napětí rotoru, měření naprázdno a nakrátko, oddělení ztrát, skluz a měření otáček, momentová a proudová charakteristika, účinnost a Heylandův diagram.

## Princip a konstrukce asynchronního stroje

**Asynchronní (indukční) motor** je nejpoužívanější elektrický motor v průmyslu. Stator obsahuje třífázové vinutí, které vytváří **točivé magnetické pole** se synchronními otáčkami $n_s = \frac{60 f}{p}$.

Na rozdíl od synchronního stroje **rotor není trvalý magnet ani nemá cizí stejnosměrné buzení** – proudy v rotoru vznikají čistě elektromagnetickou indukcí. Podle provedení rotoru rozlišujeme:
1. **Rotor s kotvou nakrátko (klecový)** – drážky rotoru jsou vyplněny hliníkovými nebo měděnými tyčemi spojenými na obou koncích zkratovacími kruhy (jednoduchý, robustní, bezúdržbový).
2. **Kroužkový rotor** – obsahuje třífázové vinutí vyvedené přes 3 sběrné kroužky a kartáče na vnější spouštěcí/regulační rezistory (umožňuje snížit záběrný proud a zvýšit záběrný moment).

Aby se v rotoru indukovalo napětí, musí se rotor otáčet mírně pomaleji než točivé pole statoru ($n < n_s$). Relativní rozdíl otáček vyjadřuje **skluz $s$**:

$$s = \frac{n_s - n}{n_s} \qquad (\text{často v procentech: } s\,\% = \frac{n_s - n}{n_s} \cdot 100\,\%)$$

*(Jmenovitý skluz bývá $s_N \approx 1\text{--}6\,\%$; frekvence proudů v rotoru je $f_2 = s \cdot f_1$.)*

---

## Přehled měření na asynchronních motorech

### 1. Měření odporu vinutí

- Měří se **stejnosměrným proudem** (vyloučí se indukčnost vinutí) mezi všemi dvojicemi svorek statoru ($U\text{--}V$, $V\text{--}W$, $W\text{--}U$) a u kroužkových motorů i mezi kroužky rotoru.
- Poznámka z výuky uvádí, že se pro měření odporu statorového vinutí (zejména u výkonnějších motorů s velmi malým odporem) **nepoužívají běžné Wheatstonovy můstky**, ale **V–A metoda** (zapojení voltmetru přímo na svorky vinutí pro měření malých odporů, příp. Thomsonův můstek či mikroohmmetr):

```text
   + o----( A )----+----[ Vinutí R_x ]----+----o -
                   |                      |
                   +--------( V )---------+
```

- **Přepočet na odpor jedné fáze $R_f$** z průměrné hodnoty odporu $R_{\text{sv}}$ naměřeného mezi dvěma vnějšími svorkami:
  - při spojení do hvězdy ($Y$): $R_{\text{sv}} = 2 R_f \implies R_f = \frac{R_{\text{sv}}}{2}$,
  - při spojení do trojúhelníku ($\Delta$): $R_{\text{sv}} = \frac{2}{3} R_f \implies R_f = \frac{3}{2} R_{\text{sv}}$.
- Změřený odpor se přepočítává na referenční teplotu ($75\,^\circ\text{C}$). Současně se megaohmmetrem měří **izolační odpor** vinutí proti kostře a mezi fázemi.

---

### 2. Spojení vinutí ($\Delta$ a $Y$)

Svorkovnice třífázového motoru (6 svorek $U_1, V_1, W_1$ a $U_2, V_2, W_2$) umožňuje zapojení statorového vinutí do:
- **hvězdy ($Y$)** – na každé fázi je fázové napětí $U / \sqrt{3}$,
- **trojúhelníku ($\Delta$)** – na každé fázi je plné sdružené napětí $U$.

Přepínač **$Y / \Delta$** se používá pro šetrný rozběh větších motorů (navržených pro trvalý chod v $\Delta$): při rozběhu v $Y$ klesne záběrný proud i záběrný moment na **$1/3$** oproti zapojení v $\Delta$.

---

### 3. Měření napětí rotoru (a převodu $p$)

- **Měří se pouze u kroužkových strojů.**
- **Rotor musí být zastaven ($n = 0$, $s = 1$)** a jeho sběrné kroužky musí být **rozpojené** (naprázdno).
- Na stator přivedeme jmenovité napětí $U_{1N}$ a vysokoohmovým voltmetrem změříme sdružené napětí mezi kroužky rotoru $U_{20}$ (v několika polohách rotoru kvůli kontrole symetrie).
- **Napěťový převod:** $p = \frac{U_{1N}}{U_{20}}$ (stojící kroužkový asynchronní motor s otevřeným rotorem se chová přesně jako transformátor naprázdno!).

---

### 4. Měření ztrát (naprázdno a nakrátko)

Ztráty v asynchronním motoru se dělí na:
1. **Mechanické ztráty $\Delta P_{\text{mech}}$:** tření v ložiskách, ventilační ztráty (odpor vzduchu) a u kroužkových motorů tření kartáčů (uhlíků) o kroužky.
2. **Elektrické ztráty:**
   - **Ztráty v železe $\Delta P_{\text{Fe}}$** (hysterezní a vířivé ve statorovém jádru) – zjišťují se **při měření naprázdno** (při nezatíženém motoru, $s \approx 0$, proto jsou rotorové ztráty v železe zanedbatelné).
   - **Ztráty v mědi (vinutí) $\Delta P_{\text{Cu}}$** – představují joulové ztráty na odporu statorového a rotorového vinutí ($\Delta P_{\text{Cu1}} = 3 R_1 I_1^2$, $\Delta P_{\text{Cu2}} = s \cdot P_\delta$) – zjišťují se při **měření nakrátko** (se zabrzděným rotorem, tj. při zkratu sekundáru).

#### Měření naprázdno a oddělení ztrát $\Delta P_{\text{mech}}$ a $\Delta P_{\text{Fe}}$

Motor běží nezatížený ($P_2 = 0$, $n \approx n_s$). Měříme příkon $P_0$ (dvěma wattmetry – Aronovým zapojením), proud $I_0$ a napětí $U_1$. Od příkonu $P_0$ odečteme ztráty v mědi statoru $3 R_1 I_0^2$:

$$P_0' = P_0 - 3 R_1 I_0^2 = \Delta P_{\text{Fe}} + \Delta P_{\text{mech}}$$

Pro **oddělení $\Delta P_{\text{Fe}}$ a $\Delta P_{\text{mech}}$** postupně snižujeme napájecí napětí $U_1$ (od $1{,}2\,U_N$ až k nejnižšímu napětí, při kterém motor ještě nezpomalí) a vyneseme graf $P_0' = f(U_1^2)$. Protože $\Delta P_{\text{Fe}} \propto U_1^2$ a $\Delta P_{\text{mech}} \approx \text{konst.}$, tvoří body přímku – její **protažení (extrapolace) k $U_1 = 0$** vytne na svislé ose přímo **mechanické ztráty $\Delta P_{\text{mech}}$**!

#### Měření nakrátko (se zabrzděným rotorem)

Rotor pevně zabrzdíme ($n = 0$, $s = 1$; u kroužkového motoru kroužky zkratujeme). Na stator přivedeme **snížené napětí $U_k$** (obvykle $15\text{--}30\,\%\,U_N$) tak, aby vinutím procházel jmenovitý proud $I_{1N}$. Změříme $U_k, I_k, P_k$ (a příp. záběrný moment $M_k$).
- Ztráty nakrátko $P_k \approx \Delta P_{\text{Cu1}} + \Delta P_{\text{Cu2}}$ (protože $U_k$ je malé, $\Delta P_{\text{Fe}}$ je zanedbatelné a $\Delta P_{\text{mech}} = 0$).
- Přepočet záběrného proudu na plné jmenovité napětí $U_N$: $I_z \approx I_k \cdot \frac{U_N}{U_k}$ (typicky $I_z = (5\text{--}8) \cdot I_N$).

---

### 5. Měření proudu, otáček a skluzu

- **Proudy:**
  - **$I_z$** – záběrný proud (při $0$ otáčkách, $s = 1$),
  - **$I_n$** ($I_N$) – jmenovitý proud (štítkový údaj při jmenovitém zatížení),
  - **$I_0$** – proud naprázdno (bývá relativně velký, $25\text{--}45\,\%\,I_N$, kvůli vzduchové mezeře).
- **Měření otáček $n$ pomocí otáčkoměrů (tachometrů):**
  - **Elektrické** – tachodynamo (napětí přímo úměrné $n$), impulzní indukční/Hallovy snímače.
  - **Odstředivé (mechanické)** – ruční mechanický otáčkoměr přitlačený k hřídeli.
  - **Optické a stroboskopické** – bezdotykové (nezatěžují motor); laserový optický otáčkoměr (reflexní páska na hřídeli) nebo stroboskop (umožňuje velmi přesně změřit přímo i malý **skluz $s$** počítáním pomalého zdánlivého couvání značky při záblescích synchronizovaných se sítí $50\,\text{Hz}$!).

---

### 6. Momentová a proudová charakteristika $M = f(n)$, $I = f(n)$

Následující graf shrnuje jak průběh krouticího momentu $M$, tak průběh statorového proudu $I$ v závislosti na otáčkách $n$ ve všech třech pracovních režimech asynchronního stroje:

```text
          M, I ^
               |
          I_z  *-.                  _.--._ M_max (zvratný moment)
               |  '-.            .-'      \
               |     '-.       .'          \  (M_n, I_n)
          M_z  +--------*----.'             *
               |        |   /           .-'  \
               |        |  /        .-'       \   I_0
               |        | /     .-'            *-------+
   ------------+--------+------+---------------+-------+-------> n
          -n   |        0                      n_n    n_s   +n
               |                                       \
     <-- Brzda |         M O T O R             |        \  Generátor -->
      (s > 1)  |       (0 < s < 1)             |         '._ (s < 0)
               |                               |            '._ -M_max
```

#### Pracovní oblasti stroje

1. **Brzdový režim ($n < 0$, $s > 1$):** Rotor se otáčí proti směru točivého pole (např. při brzdění protiproudem); stroj odebírá energii ze sítě i z hřídele a vše mění v teplo.
2. **Motorický režim ($0 \le n < n_s$, $0 < s \le 1$):**
   - Při $n = 0$: **záběrný moment $M_z$** a maximální **záběrný proud $I_z$**.
   - Při kritickém skluzu $s_z$: **zvratný (maximální) moment $M_{\max}$**.
   - **Stabilní pracovní oblast** leží mezi $M_{\max}$ a $n_s$ (strmá klesající část křivky, kde leží jmenovitý pracovní bod $n_N, M_N, I_N$). Při přetížení nad $M_{\max}$ se motor zastaví („zvrátí“).
   - Proud $I$ klesá od vysokého $I_z$ až k minimálnímu proudu naprázdno $I_0$ při $n = n_s$.
3. **Generátorický režim ($n > n_s$, $s < 0$):** Rotor je poháněn nad synchronní otáčky; moment mění znaménko a stroj dodává činný výkon do sítě (vyžaduje však ze sítě odběr jalového magnetizačního výkonu).

*(Momentovou charakteristiku analyticky vyjadřuje **Klossův vztah**: $\frac{M}{M_{\max}} = \frac{2}{\frac{s}{s_z} + \frac{s_z}{s}}$.)*

---

## Zatěžovací zkouška, účinnost a Heylandův diagram (doplnění učiva ELM)

- **Zatěžovací zkouška:** Motor zatěžujeme brzdou (dynamometrem) od chodu naprázdno až po $1{,}25\,P_N$ a měříme $U_1, I_1, P_1, n, M$. Sestrojují se provozní charakteristiky $I_1, n, \cos\varphi, \eta = f(P_2)$.
- **Určení účinnosti $\eta$:**
  - *Přímou metodou:* $\eta = \frac{P_2}{P_1} = \frac{M \cdot \omega}{P_1}$.
  - *Nepřímou (ztrátovou) metodou:* $\eta = \frac{P_1 - \sum \Delta P}{P_1}$, kde $\sum \Delta P = \Delta P_{\text{Fe}} + \Delta P_{\text{mech}} + \Delta P_{\text{Cu1}} + \Delta P_{\text{Cu2}} + \Delta P_{\text{dod}}$.
- **Heylandův (kruhový) diagram:** Grafická metoda, která umožňuje pouze ze **dvou levných zkoušek (naprázdno a nakrátko)** a změřeného $R_1$ sestrojit kružnici statorového proudu $\underline{I}_1$ a z ní odečíst všechny provozní veličiny motoru ($P_1, P_2, M, s, \cos\varphi, \eta$) v celém rozsahu zatížení bez nutnosti motor mechanicky brzdit!

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/29-sken-01.jpg)
