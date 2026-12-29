# 24. Elektronický klopný obvod

> **Téma:** Princip, tranzistorová zapojení, časové průběhy a použití základních elektronických klopných obvodů – astabilního (AKO), monostabilního (MKO), bistabilního (BKO) a Schmittova (SKO).

## 1. Základní charakteristika a rozdělení

**Elektronický klopný obvod** je spínací obvod s kladnou zpětnou vazbou, jehož výstupní napětí se skokově (lavinovitě) překlápí mezi dvěma definovanými logickými úrovněmi (**log. 0** a **log. 1**).

Každý klopný obvod se skládá ze dvou částí:
- **aktivní část** – spínací a zesilovací prvky (bipolární tranzistory, MOSFETy, logická hradla, operační zesilovače),
- **pasivní část** – rezistory a kondenzátory (případně cívky), které tvoří zpětnovazební a časovací obvody.

Rychlost přechodových dějů a doby trvání kvazistabilních stavů určuje **časová konstanta $\tau$**:

$$\tau = R \cdot C \qquad \text{(pro obvod RC)}, \qquad \tau = \frac{L}{R} \qquad \text{(pro obvod RL)}$$

### Rozdělení klopných obvodů podle počtu stabilních stavů

| Typ klopného obvodu | Zkratka | Počet stabilních stavů | Způsob překlopení | Hlavní použití |
| :--- | :---: | :---: | :--- | :--- |
| **Astabilní** | AKO | 0 (2 kvazistabilní) | Samovolně a periodicky | Generátor obdélníkového signálu |
| **Monostabilní** | MKO | 1 stabilní + 1 kvazistabilní | Spouštěcím impulsem; návrat samovolný po čase $t_w$ | Časovač, zpožďovač, tvarovač impulsů |
| **Bistabilní** | BKO | 2 stabilní | Vnějšími spouštěcími impulsy (do obou stavů) | 1bitová paměť, čítače, děliče kmitočtu |
| **Schmittův** | SKO | 2 (určené vstupním napětím) | Překročením horní nebo dolní prahové úrovně (hystereze) | Tvarovač signálu, odstranění rušení a zákmitů |

---

## 2. Astabilní klopný obvod (AKO)

Astabilní klopný obvod nemá ani jeden stabilní stav – neustále se periodicky překlápí mezi dvěma kvazistabilními hodnotami (log. 0 a log. 1). Používá se jako **generátor obdélníkového signálu**.

![Tranzistorové schéma astabilního klopného obvodu (AKO)](obrazky/24-obr-01.png)

**Princip činnosti (tranzistorové zapojení):**
- Po připojení napájecího napětí ($+5\text{ V}$) se otevře rychlejší z tranzistorů, například $T_1$. Na jeho bázi bude napětí $+0{,}7\text{ V}$ a na kolektoru $0\text{ V}$.
- Nabitý kondenzátor $C_2$ přenese záporný náboj do báze druhého tranzistoru $T_2$. Tranzistor $T_2$ se uzavře a na jeho výstupu (kolektoru) bude napětí $+5\text{ V}$.
- Tento stav je však jen dočasný, protože se kondenzátor $C_2$ nabíjí přes bázový rezistor $R_{B2}$ směrem k $+5\text{ V}$.
- Při dosažení napětí $+0{,}7\text{ V}$ na bázi se tranzistor $T_2$ otevře, na jeho kolektoru klesne napětí na $0\text{ V}$ a nabitý kondenzátor $C_1$ přenese záporné napětí na bázi $T_1$, čímž se $T_1$ uzavře.
- Celý cyklus se neustále opakuje s dobami poloperiod $t_1 \approx 0{,}7 R_{B1} C_1$ a $t_2 \approx 0{,}7 R_{B2} C_2$ (perioda $T = t_1 + t_2$).

**Integrovaná realizace AKO:**
- Pomocí dvou logických hradel NAND/NOR nebo invertorů (CMOS 4011, 4049) s RC vazbou.
- Pomocí jednoho Schmittova invertoru (74HC14 / CD40106) s jediným rezistorem a kondenzátorem.
- Pomocí integrovaného časovače **NE555** v astabilním zapojení.

---

## 3. Monostabilní klopný obvod (MKO)

Monostabilní klopný obvod (univibrátor) má **jeden trvalý (stabilní) stav**. Spouštěcím impulsem se na přesně definovanou dobu přepne do druhého (kvazistabilního) stavu, poté se samovolně vrátí zpět do stabilního stavu a čeká na další spouštěcí impuls.

![Tranzistorové schéma monostabilního klopného obvodu (MKO)](obrazky/24-obr-02.png)

**Princip činnosti (tranzistorové zapojení):**
- V klidovém (stabilním) stavu je přes rezistor $R_{B1}$ otevřen tranzistor $T_1$ (na bázi má $+0{,}7\text{ V}$, na kolektoru $0\text{ V}$). Toto nulové napětí nestačí přes $R_{B2}$ k otevření tranzistoru $T_2$ – ten zůstává zavřený a na kolektoru má napětí $+5\text{ V}$. *(Označení $T_1/T_2$ je zrcadlově symetrické – klidově otevřený je vždy tranzistor napájený bázovým rezistorem přímo na $+U_{CC}$ přes kapacitní vazbu, zatímco druhý má odporovou vazbu.)*
- Kondenzátor $C_1$ (resp. $C$) se v klidovém stavu nabije přibližně na napětí $U_{CC} - U_{BE} = 5 - 0{,}7 = 4{,}3\text{ V}$. Tento stav je stabilní.
- Přivedením kladného spouštěcího impulsu (přes vazební kondenzátor $C_K$) na bázi zavřeného tranzistoru se tento tranzistor dočasně otevře, na jeho kolektoru klesne napětí na $0\text{ V}$ a nabitý kondenzátor $C_1$ přenese záporné napětí na bázi dříve otevřeného tranzistoru, který se uzavře.
- Kondenzátor se začne přebíjet přes bázový rezistor k $+5\text{ V}$. Po dosažení napětí $+0{,}7\text{ V}$ se uzavřený tranzistor opět otevře a obvod se lavinovitě vrátí do původního stabilního stavu.

Doba trvání výstupního impulsu (kvazistabilního stavu) je nezávislá na délce krátkého spouštěcího impulsu:
$$t_w \approx 0{,}7 \cdot R_B \cdot C$$

![Časový průběh vstupních spouštěcích a výstupních tvarovaných impulsů MKO](obrazky/24-obr-03.png)

**Integrovaná realizace a aplikace MKO:**
- Obvody **74121** (nespouštitelný během impulsu), **74123** (znovuspouštitelný – *retriggerable*), časovač **NE555** ($t_w = 1{,}1 RC$).
- **Aplikace:** zpožďování impulsů, prodlužování nebo zkracování (normalizace) délky impulsů, časové spínače (schodišťový automat), hlídač přítomnosti signálu (*watchdog*), potlačení zákmitů tlačítek.

---

## 4. Bistabilní klopný obvod (BKO)

Bistabilní klopný obvod má **obě polohy stabilní**. Prvním spouštěcím impulsem se překlopí do druhého stabilního stavu a v něm zůstane libovolně dlouho (dokud je napájen), dokud jej další spouštěcí impuls nepřeklopí zpět. Tvoří základní **jednobitovou paměťovou buňku** číslicové techniky.

![Tranzistorové schéma bistabilního klopného obvodu (BKO)](obrazky/24-obr-04.png)

**Princip činnosti (tranzistorové zapojení):**
- Obě vazby mezi kolektory a bázemi jsou **čistě odporové** ($R_{B1}, R_{B2}$).
- Po připojení napájecího napětí se rychlejší z tranzistorů (např. $T_1$) otevře – na bázi má $+0{,}7\text{ V}$ a na kolektoru $0\text{ V}$.
- Přes bázový odpor $R_{B2}$ neteče do báze $T_2$ žádný proud, proto $T_2$ zůstane trvale zavřený a na jeho kolektoru je $+5\text{ V}$ (které přes $R_{B1}$ udržují $T_1$ trvale otevřený).
- Přivedením spouštěcího impulsu přes $C_2$ do báze $T_2$ se $T_2$ sepne, jeho kolektor klesne na $0\text{ V}$ a přes $R_{B1}$ se uzavře $T_1$. Obvod se překlopí do druhého stabilního stavu.
- Impuls přivedený přes $C_1$ do báze $T_1$ jej překlopí zpět.

### Integrované bistabilní klopné obvody

V číslicové technice se BKO realizují pomocí logických hradel a dělí se na:
- **Asynchronní BKO typu RS** – dva vstupy $S$ (*Set* – nastavení $Q = 1$) a $R$ (*Reset* – nulování $Q = 0$). Realizuje se křížovou vazbou dvou hradel NAND nebo NOR.
- **Synchronní (taktované) BKO** – mění svůj stav pouze při aktivní úrovni nebo hraně hodinového signálu `CLK`:
  - **KO typu D (Data / Delay)** – na výstup $Q$ přepíše hodnotu vstupu $D$ při hraně `CLK`. Použití: registry, záchytné paměti (*latch*), posuvné registry.
  - **KO typu JK** – univerzální KO bez zakázaného stavu; při $J = K = 1$ překlápí výstup na opačnou hodnotu (*toggle*).
  - **KO typu T (Toggle)** – jediný vstup (nebo $J = K = 1$, příp. D-KO se zpětnou vazbou $\overline{Q} \to D$). Při každé náběžné (nebo sestupné) hraně `CLK` změní stav výstupu $\Rightarrow$ funguje jako **dělič kmitočtu dvěma** ($f_{\text{výst}} = f_{\text{vst}} / 2$). Kaskádou $n$ obvodů T vzniká binární čítač (dělič $2^n$).

---

## 5. Schmittův klopný obvod (SKO)

**Schmittův klopný obvod** je prahový (komparační) klopný obvod s **hysterezí**. Nemá časovou konstantu RC, ale překlápí se podle okamžité úrovně vstupního analogového signálu. Má dvě odlišná rozhodovací (prahová) napětí:
- **horní prahové napětí $U_H$** (při rostoucím vstupním napětí se výstup překlopí),
- **dolní prahové napětí $U_L$** (při klesajícím vstupním napětí se výstup vrátí zpět), přičemž $U_L < U_H$.

Rozdíl těchto dvou úrovní se nazývá **šířka hystereze**:
$$\Delta U_H = U_H - U_L$$

![Tranzistorové schéma Schmittova klopného obvodu (SKO)](obrazky/24-obr-05.png)

**Princip činnosti tranzistorového SKO:**
- Oba tranzistory $T_1$ a $T_2$ mají **společný emitorový rezistor $R_E$**, který zavádí proudovou **kladnou zpětnou vazbu**.
- Při nízkém vstupním napětí $U_x$ je $T_1$ zavřený a $T_2$ je otevřený (přes dělič $R_2, R_3, R_4$). Na emitorovém rezistoru $R_E$ vzniká proudem $T_2$ napětí $U_{E1}$ (typicky $5\text{–}10\,\%$ $U_{CC}$).
- Aby se $T_1$ otevřel, musí vstupní napětí $U_x$ překročit horní práh $U_H = U_{E1} + 0{,}7\text{ V}$. Jakmile se $T_1$ začne otevírat, klesne napětí na jeho kolektoru a tím začne zavírat $T_2$. Zmenší se proud přes $R_E$ (zvolíme-li $R_2 > R_5$, takže proud $T_1$ je menší než původní proud $T_2$), klesne emitorové napětí na nižší hodnotu $U_{E2}$, což ještě více otevře $T_1$ – obvod se lavinovitě překlopí.
- Při poklesu vstupního napětí se obvod vrátí zpět až při nižším prahu $U_L = U_{E2} + 0{,}7\text{ V} < U_H$.
- Ochranná dioda na vstupu chrání přechod B–E tranzistoru $T_1$ před záporným napětím.

**Integrovaná realizace SKO:**
- **Operační zesilovač** s kladnou zpětnou vazbou (odporový dělič z výstupu na neinvertující vstup – viz otázka 25).
- **Integrované logické obvody se Schmittovým vstupem**, např. **74HC14** (šest invertorů), **74132** (čtyři hradla NAND), **CD40106** (CMOS). V schématech se označují symbolem hysterezní smyčky uvnitř značky hradla.

### Aplikace Schmittova klopného obvodu
- **Tvarování signálu** – převod pomalu se měnícího nebo sinusového signálu na čistý obdélníkový signál se strmými hranami (pro buzení číslicových obvodů).
- **Potlačení šumu a rušení** – rušení menší než šířka hystereze $\Delta U_H$ nezpůsobí nežádoucí vícenásobné překlápění výstupu.
- **Odstranění zákmitů mechanických kontaktů (debouncing)** – ve spojení s RC filtrem odstraňuje přechodové zákmity tlačítek a přepínačů.
- **Jednoduchý relaxační oscilátor** – připojením zpětnovazebního rezistoru a vstupního kondenzátoru k invertoru se Schmittovým vstupem.
