# 14. Elektronické filtry

> **Téma:** Rozdělení elektronických filtrů (DP, HP, PP, PZ), kmitočtové charakteristiky a řád filtru, pasivní RC/RL/LC filtry, aktivní filtry s OZ, vyhlazovací filtry za usměrňovačem, činitel zvlnění a filtrace.

Při přenosu a zpracování signálů se často požaduje oddělení signálů v jedné kmitočtové oblasti od signálů v jiné kmitočtové oblasti (např. oddělení vysokofrekvenčního a nízkofrekvenčního signálu nebo potlačení síťového zvlnění za usměrňovačem). K tomuto účelu slouží **elektronické filtry**.

Elektronický filtr je **čtyřpól (dvojbran)**, který v určité kmitočtové oblasti (tzv. **propustném pásmu**) přenáší signál s malým útlumem, zatímco mimo tuto oblast (tzv. **nepropustném / závěrném pásmu**) signál výrazně tlumí.

Princip pasivních kmitočtových filtrů je založen na frekvenční závislosti reaktancí:
- **cívka ($L$)** klade střídavému proudu induktanci $X_L = 2\pi f L$, která s rostoucím kmitočtem **roste** (stejnosměrný proud propouští snadno, vysoké kmitočty blokuje),
- **kondenzátor ($C$)** klade střídavému proudu kapacitanci $X_C = \frac{1}{2\pi f C}$, která s rostoucím kmitočtem **klesá** (stejnosměrný proud blokuje, vysoké kmitočty propouští snadno).

---

## 1. Základní rozdělení filtrů

### Podle propouštěného kmitočtového pásma
1. **Dolní propust (DP, Low-Pass):** propouští kmitočty od $0\text{ Hz}$ do mezního kmitočtu $f_m$, vyšší kmitočty tlumí.
2. **Horní propust (HP, High-Pass):** zadržuje nízké kmitočty pod $f_m$ a propouští vysoké kmitočty nad $f_m$.
3. **Pásmová propust (PP, Band-Pass):** propouští pouze signály v určitém pásmu mezi dolním mezním kmitočtem $f_1$ a horním mezním kmitočtem $f_2$; nižší i vyšší kmitočty tlumí.
4. **Pásmová zádrž (PZ, Band-Stop / Notch):** tlumí signály v určitém kmitočtovém pásmu mezi $f_1$ a $f_2$, ostatní kmitočty propouští.

### Podle použitých součástek
- **Pasivní filtry:** složené pouze z pasivních prvků – **RC**, **RL**, **LC** (případně RLC). Nepotřebují napájecí zdroj, ale signál nemohou zesilovat (mají vložný útlum) a jejich chování závisí na impedanci zdroje a zátěže.
- **Aktivní filtry:** obsahují kromě rezistorů a kondenzátorů také aktivní prvek – nejčastěji **operační zesilovač (OZ)** nebo tranzistor. Nepotřebují objemné cívky (výhodné pro nízké kmitočty), mají velký vstupní a malý výstupní odpor a mohou signál i zesilovat.
- **Speciální filtry:** krystalové, keramické, elektromechanické, filtry s povrchovou akustickou vlnou (SAW) a **digitální filtry** (FIR, IIR realizované výpočtem v DSP).

---

## 2. Kmitočtová charakteristika, řád filtru a strmost útlumu

Vlastnosti filtru vyjadřuje **kmitočtová (amplitudová) charakteristika**, což je závislost napěťového přenosu $A(f) = \left|\frac{U_2}{U_1}\right|$ (často v decibelech: $A_{\text{dB}} = 20\log\left|\frac{U_2}{U_1}\right|$) na kmitočtu $f$, a **fázová charakteristika** $\varphi(f)$.

- **Mezní kmitočet $f_m$ ($f_{-3\text{ dB}}$)** je kmitočet na rozhraní propustného a nepropustného pásma, na kterém amplituda výstupního signálu klesne na $\frac{1}{\sqrt{2}} \approx 0{,}707$ maximální hodnoty v propustném pásmu, tedy o **$3\text{ dB}$** (výkon klesne na polovinu).
- **Řád filtru $n$** odpovídá počtu nezávislých akumulačních (reaktančních) prvků ($C$, $L$) v obvodu.
- **Strmost útlumu v nepropustném pásmu:** každý řád filtru přispívá asymptotickým poklesem přenosu o **$-20\text{ dB/dekádu}$** (tj. **$-6\text{ dB/oktávu}$**):
  - filtr 1. řádu: $-20\text{ dB/dek}$ ($-6\text{ dB/okt}$),
  - filtr 2. řádu: $-40\text{ dB/dek}$ ($-12\text{ dB/okt}$),
  - filtr $n$-tého řádu: $-20n\text{ dB/dek}$ ($-6n\text{ dB/okt}$).

---

## 3. Pasivní filtry (RC, RL, LC)

### Filtry typu RC (1. řádu)

| Typ RC filtru | Zapojení děliče | Mezní kmitočet $f_m$ | Přenos $\left|\frac{U_2}{U_1}\right|$ | Fázový posun $\varphi$ při $f = f_m$ |
| :--- | :--- | :--- | :--- | :---: |
| **Dolní propust (DP)** | $R$ v sérii, $C$ paralelně k výstupu | $f_m = \frac{1}{2\pi RC}$ | $\frac{1}{\sqrt{1 + (f/f_m)^2}}$ | $-45^\circ$ (rozsah $0^\circ$ až $-90^\circ$) |
| **Horní propust (HP)** | $C$ v sérii, $R$ paralelně k výstupu | $f_m = \frac{1}{2\pi RC}$ | $\frac{1}{\sqrt{1 + (f_m/f)^2}}$ | $+45^\circ$ (rozsah $+90^\circ$ až $0^\circ$) |

- **RC pásmová propust:** vznikne kaskádním spojením horní a dolní RC propusti (pro $f_{m1} < f_{m2}$) nebo pomocí **Wienova článku** (sériový a paralelní RC obvod v děliči).
- **RC pásmová zádrž:** typicky zapojení **dvojité T (Twin-T)** složené z paralelního spojení dolní a horní propusti tvaru T; při kmitočtu $f_0 = \frac{1}{2\pi RC}$ má teoreticky nekonečný útlum.

### Filtry typu RL (1. řádu)
Obdobné k filtrům RC, jen je kondenzátor nahrazen cívkou:
- **RL dolní propust:** $L$ v sérii, $R$ paralelně k výstupu; $f_m = \frac{R}{2\pi L}$.
- **RL horní propust:** $R$ v sérii, $L$ paralelně k výstupu; $f_m = \frac{R}{2\pi L}$.

Filtry RL se pro nízkofrekvenční signály používají méně často, protože cívky jsou oproti kondenzátorům rozměrnější, dražší a mají nezanedbatelný parazitní odpor vinutí.

### Filtry typu LC
Vzniknou použitím cívek a kondenzátorů (bez tlumicích rezistorů). Používají se tam, kde se požaduje **strmý přechod** kmitočtové charakteristiky na rozhraní propustného a nepropustného pásma a malé ztráty výkonu (např. výkonové filtry zdrojů, reproduktorové výhybky, VF obvody).

Podle uspořádání prvků se staví jako články tvaru **L (půlčlánek, 2. řád)**, **T (3. řád)** nebo **$\Pi$ (3. řád)**. Pro základní symetrické LC propusti platí mezní kmitočet $f_m \propto \frac{1}{\pi\sqrt{LC}}$ a charakteristická impedance $Z_0 = \sqrt{\frac{L}{C}}$.

- **LC dolní propust** (cívky v podélné větvi, kondenzátory v příčné větvi – článek $\Pi$ a článek T):

![LC dolní propust v zapojení článků pí a T](obrazky/14-obr-01.png)

- **LC horní propust** (kondenzátory v podélné větvi, cívky v příčné větvi – článek $\Pi$ a článek T):

![LC horní propust v zapojení článků pí a T](obrazky/14-obr-02.png)

- **LC pásmová propust** (sériový rezonanční obvod v podélné větvi propouští $f_r$, paralelní v příčné větvi nezkratuje $f_r$):

![LC pásmová propust](obrazky/14-obr-03.png)

- **LC pásmová zádrž** (paralelní rezonanční obvod v podélné větvi blokuje $f_r$, sériový v příčné větvi zkratuje $f_r$):

![LC pásmová zádrž](obrazky/14-obr-04.png)

---

## 4. Aktivní filtry s operačním zesilovačem (OZ)

Aktivní filtry využívají RC sítě v kombinaci s operačním zesilovačem (OZ) se zpětnou vazbou.

### Výhody aktivních filtrů
- Nevyžadují cívky (ideální pro nízké a střední kmitočty, např. v audiotechnice a měřicí technice).
- Vysoký vstupní odpor a velmi nízký výstupní odpor OZ umožňuje snadné kaskádní řazení stupňů bez vzájemného ovlivňování.
- Lze snadno nastavit nejen mezní kmitočet a činitel jakosti, ale i **zesílení v propustném pásmu** ($A_u > 1$).

### Nevýhody
- Vyžadují napájecí zdroj pro OZ.
- Horní pracovní kmitočet je omezen tranzitním kmitočtem a rychlostí přeběhu OZ (obvykle do stovek kHz až jednotek MHz).
- Zpracovávají pouze signály malých výkonů (nemohou nahradit výkonové LC filtry v síťových zdrojích).

### Základní topologie aktivních filtrů
- **Aktivní filtr 1. řádu (DP / HP):** pasivní RC článek připojený na vstup neinvertujícího zesilovače (případně RC člen v zpětné vazbě invertujícího zesilovače). Strmost $-20\text{ dB/dek}$.
- **Aktivní filtr 2. řádu – zapojení Sallen–Key:** velmi rozšířený filtr 2. řádu ($-40\text{ dB/dek}$) s neinvertujícím OZ a dvěma RC články s kladnou zpětnou vazbou kondenzátoru (pro DP) nebo rezistoru (pro HP).
- **Aktivní filtr s mnohonásobnou zpětnou vazbou (MFB):** používá invertující zapojení OZ, vhodný zejména pro pásmové propusti a zádrže s vyšším činitelem jakosti $Q$.
- **Aproximace přenosové charakteristiky:** volbou činitele jakosti jednotlivých stupňů lze optimalizovat tvar charakteristiky:
  - **Butterworthova** – maximálně plochá amplitudová charakteristika v propustném pásmu,
  - **Čebyševova** – strmější přechod do nepropustného pásma za cenu zvlnění v propustném pásmu,
  - **Besselova** – lineární fázová charakteristika (konstantní skupinové zpoždění, nezkresluje tvar impulzů).

---

## 5. Filtrace za usměrňovačem, činitel zvlnění a činitel filtrace

Výstupní napětí usměrňovače obsahuje kromě užitečné stejnosměrné složky $U_{ss}$ také nežádoucí střídavou složku (zvlnění / brum). K jejímu potlačení slouží **vyhlazovací filtry** (dolní propusti):

1. **Vyhlazovací (filtrační) kondenzátor $C$** připojený paralelně k zátěži $R_z$:
   - Při rostoucím napětí za usměrňovačem se kondenzátor nabíjí přes malý odpor transformátoru a diod až na vrcholové napětí $U_m$.
   - Když napětí za usměrňovačem klesne pod napětí na kondenzátoru, diody se uzavřou a zátěž je napájena vybíjením kondenzátoru s časovou konstantou $\tau = R_z C$.
   - Pro dostatečné vyhlazení musí platit $\tau = R_z C \gg T_z$, kde $T_z = \frac{1}{f_z}$ je perioda zvlnění ($10\text{ ms}$ pro dvoucestný 50 Hz usměrňovač).
   - Přibližná velikost mezivrcholového zvlnění při zatěžovacím proudu $I_z$:
     $$
     \Delta U_{pp} \approx \frac{I_z}{f_z \cdot C}
     $$
2. **Filtrační RC článek (článek $\Pi$ nebo $\Gamma$):** za první kondenzátor se zapojí sériový rezistor $R$ a druhý kondenzátor $C_2$. Používá se pro malé odběry proudu (na rezistoru vzniká úbytek stejnosměrného napětí a ztrátový výkon).
3. **Filtrační LC článek (tlumivka + kondenzátor):** rezistor je nahrazen filtrační tlumivkou $L$, která má malý stejnosměrný odpor (malý úbytek $U_{ss}$) a velkou reaktanci $X_L = 2\pi f_z L$ pro střídavé zvlnění. Vhodné pro větší odběry proudu.

### Činitel zvlnění $p$ (značeno také $\gamma$)
Udává míru zvlnění stejnosměrného napětí jako poměr střídavé složky ke stejnosměrné složce (střední hodnotě):

- **Definice přes efektivní hodnotu střídavé složky (nejčastější):**
  $$
  p = \frac{U_{\sim\text{ef}}}{U_{ss}} \qquad (\text{často vyjádřeno v procentech: } p\,\% = \frac{U_{\sim\text{ef}}}{U_{ss}}\cdot 100\,\%)
  $$
- **Alternativně přes amplitudu 1. harmonické zvlnění $U_{1m}$ nebo mezivrcholové zvlnění $\Delta U_{pp}$:**
  $$
  p_m = \frac{U_{1m}}{U_{ss}}, \qquad p_{pp} = \frac{\Delta U_{pp}}{U_{ss}}
  $$

Čím menší je činitel zvlnění $p$, tím kvalitněji je napětí vyhlazeno.

### Činitel filtrace (činitel vyhlazení) $K_f$
Udává, **kolikrát filtr zmenší činitel zvlnění** na výstupu ($p_2$) oproti činiteli zvlnění na vstupu ($p_1$):

$$
K_f = \frac{p_1}{p_2} = \frac{U_{\sim 1} / U_{ss1}}{U_{\sim 2} / U_{ss2}}
$$

Pokud je úbytek stejnosměrného napětí na filtru zanedbatelný ($U_{ss1} \approx U_{ss2}$), zjednoduší se vztah na poměr střídavých složek:

$$
K_f \approx \frac{U_{\sim 1}}{U_{\sim 2}}
$$

Pro jednotlivé vyhlazovací články (při $\omega_z = 2\pi f_z$ pro nejnižší kmitočet zvlnění) lze přibližně určit:
- **RC článek ($\Gamma$):** $K_f \approx \sqrt{1 + (\omega_z R C)^2} \approx \omega_z R C$ (pro $\omega_z RC \gg 1$),
- **LC článek ($\Gamma$):** $K_f \approx |\omega_z^2 L C - 1| \approx \omega_z^2 L C$ (pro $\omega_z^2 LC \gg 1$),
- **Kaskáda $m$ oddělených článků:** celkový činitel filtrace je přibližně roven součinu činitelů jednotlivých článků: $K_{f,\text{celk}} \approx K_{f1} \cdot K_{f2} \cdots K_{fm}$.
