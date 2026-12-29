# 1. Chyby měření elektrických veličin

> **Téma:** Absolutní, relativní a redukovaná chyba měření, třída přesnosti přístrojů, korekční křivka, rozdělení chyb měření, šíření chyb při nepřímém měření a základy statistického zpracování a nejistot měření.

---

## Základní pojmy a druhy vyjádření chyb

Při každém měření fyzikální nebo elektrické veličiny se naměřená hodnota $X_N$ více či méně liší od skutečné (pravé) hodnoty $X_S$. Tuto odchylku nazýváme **chybou měření**. Skutečnou hodnotu $X_S$ v praxi neznáme absolutně přesně – nahrazujeme ji tzv. **konvenčně pravou hodnotou**, získanou měřením přístrojem o řád přesnějším (etalonem).

### Absolutní chyba

**Absolutní chyba** $\Delta_x$ je rozdíl mezi naměřenou hodnotou a hodnotou skutečnou:

$$\Delta_x = X_N - X_S$$

- $X_N$ – hodnota naměřená (odečtená na měřidle),
- $X_S$ – skutečná (správná) hodnota měřené veličiny,
- $|\Delta_x|$ – absolutní hodnota absolutní chyby (velikost odchylky bez ohledu na znaménko).

Absolutní chyba má **stejnou fyzikální jednotku** jako měřená veličina (např. $\text{V}$, $\text{A}$, $\Omega$) a může být kladná (přístroj ukazuje více) nebo záporná (přístroj ukazuje méně).

### Oprava (korekce)

**Oprava** $O$ je hodnota opačná k absolutní chybě:

$$O = -\Delta_x = X_S - X_N$$

Přičtením opravy k naměřené hodnotě získáme opravenou (skutečnou) hodnotu:

$$X_S = X_N + O$$

### Relativní chyba

Samotná absolutní chyba nevypovídá o kvalitě měření (chyba $1\,\text{V}$ je velká při měření $5\,\text{V}$, ale zanedbatelná při měření $10\,\text{kV}$). Proto se zavádí **relativní chyba** $\delta$ jako poměr absolutní chyby a skutečné hodnoty (v praxi se při malých chybách ve jmenovateli často dosazuje $X_N$):

$$\delta = \frac{\Delta_x}{X_S} \qquad \text{v procentech:} \quad \delta = \frac{\Delta_x}{X_S} \cdot 100\,\%$$

Relativní chyba je **bezrozměrné číslo**. Nejčastěji se vyjadřuje:

- bezrozměrně (poměrem, např. $0{,}005$),
- v **procentech** ($\%$, tj. $10^{-2}$),
- v **promile** ($\text{‰}$, tj. $10^{-3}$),
- v **ppm** (*parts per million*, tj. $10^{-6} = \frac{1}{10^6}$ – u velmi přesných etalonů, krystalových oscilátorů a digitálních přístrojů).

### Redukovaná chyba a třída přesnosti (TP)

U analogových měřicích přístrojů se přesnost udává vzhledem k **nejvyšší hodnotě měřicího rozsahu** $X_R$ (u přístrojů s nulou uprostřed vzhledem k součtu krajních hodnot rozsahu). Takto vztažená chyba se nazývá **redukovaná (poměrná) chyba**:

$$\delta_R = \frac{\Delta_x}{X_R} \cdot 100\,\%$$

**Třída přesnosti (TP)** udává největší přípustnou absolutní hodnotu redukované chyby měřicího přístroje za referenčních (jmenovitých) podmínek:

$$\delta_{\text{TP}} = \text{TP} = \frac{|\Delta_{\max}|}{X_R} \cdot 100\,\%$$

- $|\Delta_{\max}|$ (v poznámkách $|\Delta_m|$) – maximální možná absolutní chyba přístroje na daném rozsahu,
- $X_R$ – měřicí rozsah (nejvyšší hodnota stupnice měřicího přístroje).

Normalizovaná řada **tříd přesnosti** (podle ČSN EN 60051 / poznámek):

$$\text{TP: } \quad 0{,}05 \text{ – } 0{,}1 \text{ – } 0{,}2 \text{ – } 0{,}5 \text{ – } 1 \text{ – } 1{,}5 \text{ – } (2) \text{ – } 2{,}5 \text{ – } 5$$

*(Pozn.: Standardní mezinárodní řada IEC 60051 obsahuje hodnoty `0,05; 0,1; 0,2; 0,5; 1; 1,5; 2,5; 5`; hodnota `2` se vyskytovala u starších nebo speciálních přístrojů.)*

| Třída přesnosti | Kategorie přístroje | Typické použití |
| :---: | :--- | :--- |
| **0,05 – 0,1 – 0,2** | Laboratorní normály a etalony | Kalibrace, přesná laboratorní měření |
| **0,5** | Přesné laboratorní přístroje | Školní a vývojové laboratoře |
| **1 – 1,5** | Provozní a rozvaděčové přístroje | Běžná dílenská a kontrolní měření |
| **2,5 – 5** | Orientační (indikační) přístroje | Rozvaděče, indikace stavu |

#### Výpočet maximální chyby z třídy přesnosti

Ze znalosti TP a zvoleného rozsahu $X_R$ určíme:

1. **Maximální absolutní chybu** (je konstantní po celé stupnici):
   $$|\Delta_{\max}| = \frac{\text{TP} \cdot X_R}{100}$$
2. **Maximální relativní chybu** při naměřené hodnotě $X_N$:
   $$|\delta_{\max}| = \frac{|\Delta_{\max}|}{X_N} \cdot 100\,\% = \text{TP} \cdot \frac{X_R}{X_N}\,\%$$

> **Praktický důsledek:** Relativní chyba analogového přístroje prudce roste směrem k začátku stupnice (pro $X_N \to 0$ roste $|\delta_{\max}| \to \infty$). Proto **volíme rozsah tak, aby se výchylka ručky nacházela v horní třetině (alespoň v horních dvou třetinách) stupnice**.

#### Vyjádření přesnosti digitálních přístrojů

U digitálních multimetrů se nejvyšší dovolená chyba udává jako součet chyby vztažené k **odečtenému údaji** (*reading*, `rdg`) a chyby vztažené k **poslednímu platnému místu displeje** (*digit*, `dgt`) nebo k rozsahu (`rng`):

$$|\Delta_{\max}| = \pm\left(a\,\% \text{ z údaje} + n \cdot \text{dgt}\right) \qquad \text{nebo} \qquad \pm\left(a\,\% \text{ rdg} + b\,\% \text{ rng}\right)$$

---

## Korekční křivka

Přesnost analogového (i jiného) přístroje lze zpřesnit jeho **cejchováním / kalibrací** proti přesnějšímu etalonu na hlavních dílcích stupnice. Výsledkem je **korekční křivka** (křivka oprav $O = f(\alpha)$ nebo křivka chyb $\Delta = f(\alpha)$):

- skládá se z **přímkových úseků** (lomená čára spojující naměřené kalibrační body na hlavních dílcích stupnice),
- chyba nebo oprava mezi hlavními dílky se určuje **lineární interpolací** z krajních hodnot daného přímkového úseku.

```text
  Δ, O [V]
    ^
    |        *                  *
    |      /   \              /   \
  0 +----*-------\----------/-------*-----> dílky stupnice (α, resp. V)
    |              \      /
    |                \  /
    |                  *
```

*(Graf na původním skenu znázorňuje lomenou korekční křivku v souřadnicích oprava/chyba na svislé ose proti dílkům stupnice na vodorovné ose.)*

Při kalibraci musí všechny body korekční křivky ležet uvnitř pásma tolerance $\pm |\Delta_{\max}|$ daného třídou přesnosti přístroje.

---

## Rozdělení chyb měření

### 1. Podle povahy a zákonitosti výskytu

| Druh chyby | Charakteristika | Příklady | Způsob omezení |
| :--- | :--- | :--- | :--- |
| **Systematické (soustavné)** | Při opakovaném měření za stejných podmínek mají stálou velikost a znaménko, nebo se mění podle určitého zákona. | Nesprávně vynulovaný přístroj, chyba metody (vlastní spotřeba V/A-metru), teplotní drift, parazitní termonapětí, nepřesná hodnota etalonu. | Zavedení opravy (korekce), kalibrace, volba vhodné měřicí metody, kompenzace vnějších vlivů. |
| **Náhodné** | Mění se nepředvídatelně co do velikosti i znaménka; vznikají souběhem mnoha drobných nekontrolovatelných vlivů. | Šum v obvodu, kolísání napájecího napětí, mechanické tření v ložiscích, chvění, drobné nepřesnosti odečtu. | Nelze je odstranit opravou; omezují se **opakováním měření** a **statistickým vyhodnocením** (průměrováním). |
| **Hrubé (omyly)** | Výrazně vybočují z řady ostatních měření. | Špatné odečtení stupnice nebo rozsahu, přehození svorek, záměna jednotek, chyba v zápisu. | Identifikace a **vyřazení** z výsledků, opakování měření. |

### 2. Podle původu (zdroje chyby)

1. **Chyby přístrojové** – dány konstrukcí, výrobními tolerancemi a stárnutím součástek měřidla (tření, hystereze, nelinearita, nepřesnost děličů).
2. **Chyby metody** – vyplývají ze samotného zapojení a zpětného působení přístroje na měřený obvod (např. nenulový vnitřní odpor ampérmetru $R_A$, konečný vnitřní odpor voltmetru $R_V$, zanedbání ztrátového odporu cívky). Lze je často výpočtem korigovat.
3. **Chyby vlivem prostředí (vnější vlivy)** – odchylka teploty, vlhkosti, tlaku, cizí magnetická a elektrická pole, změna pracovní polohy přístroje, frekvence a tvar průběhu napětí.
4. **Chyby osobní (subjektivní)** – nedokonalost lidských smyslů:
   - **chyba paralaxy** (šikmý pohled na ručku proti stupnici – odstraňuje se zrcátkovou stupnicí),
   - zaokrouhlování, zpožděná reakce (např. při stopování času).

---

## Chyba nepřímého měření (šíření chyb)

Měříme-li veličinu $y = f(x_1, x_2, \dots, x_n)$ nepřímo (výpočtem z přímo naměřených veličin $x_1, \dots, x_n$), přenášejí se chyby dílčích měření do výsledku. Pro nejnepříznivější případ (mezní chybu) platí pravidla:

| Operace | Vztah | Maximální chyba výsledku |
| :--- | :---: | :--- |
| **Součet / rozdíl** | $y = x_1 \pm x_2$ | Sčítají se **absolutní** chyby: $|\Delta_y| = |\Delta_{x_1}| + |\Delta_{x_2}|$ |
| **Součin / podíl** | $y = x_1 \cdot x_2$ nebo $y = \dfrac{x_1}{x_2}$ | Sčítají se **relativní** chyby: $|\delta_y| = |\delta_{x_1}| + |\delta_{x_2}|$ |
| **Mocnina** | $y = x^k$ | $|\delta_y| = |k| \cdot |\delta_x|$ |
| **Obecná funkce** | $y = f(x_1, \dots, x_n)$ | $|\Delta_y| = \sum_{i=1}^{n} \left|\dfrac{\partial f}{\partial x_i}\right| \cdot |\Delta_{x_i}|$ |

---

## Statistické zpracování a nejistota měření

Při $n$-krát opakovaném měření téže veličiny ($x_1, x_2, \dots, x_n$) za shodných podmínek hodnotíme náhodnou složku chyby statisticky:

1. **Aritmetický průměr** (nejlepší odhad skutečné hodnoty):
   $$\bar{x} = \frac{1}{n} \sum_{i=1}^{n} x_i$$

2. **Výběrová směrodatná odchylka** (charakterizuje rozptyl jednotlivých měření):
   $$s = \sqrt{\frac{1}{n - 1} \sum_{i=1}^{n} (x_i - \bar{x})^2}$$

3. **Standardní nejistota typu A** (vyhodnocená statisticky z opakovaných měření):
   $$u_A = \frac{s}{\sqrt{n}}$$

4. **Standardní nejistota typu B** (vyhodnocená z jiných informací – třída přesnosti, dokumentace přístroje; pro rovnoměrné rozdělení v intervalu $\pm \Delta_{\max}$):
   $$u_B = \frac{\Delta_{\max}}{\sqrt{3}}$$

5. **Kombinovaná standardní nejistota** a **rozšířená nejistota**:
   $$u_C = \sqrt{u_A^2 + u_B^2}, \qquad U = k \cdot u_C$$
   kde koeficient rozšíření je nejčastěji $k = 2$ (odpovídá spolehlivosti cca $95\,\%$ pro normální rozdělení).

Výsledek měření se pak zapisuje ve tvaru:

$$X = \bar{x} \pm U \quad [\text{jednotka}] \quad (k = 2)$$

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/01-sken-01.jpg)
