# 20. Vysokofrekvenční zesilovač

> **Téma:** Selektivní (laděné) vysokofrekvenční zesilovače, neutralizace a kaskodové zapojení pro zajištění stability, širokopásmové (video) zesilovače, kmitočtové korekce a šumové vlastnosti VF zesilovačů.

**Vysokofrekvenční (VF) zesilovače** jsou určeny pro zesilování signálů vyšších kmitočtů (obvykle nad $100\text{ kHz}$ až do řádu GHz). Jejich vstupní i výstupní obvody bývají tvořeny rezonančními obvody nebo jejich soustavami.

### Základní rozdělení VF zesilovačů
- **Úzkopásmové (selektivní / laděné):** zesilují pouze úzké kmitočtové pásmo kolem naladěného rezonančního kmitočtu $f_0$ a okolní nežádoucí signály potlačují (vstupní VF a mezifrekvenční MF stupně rozhlasových a TV přijímačů).
- **Širokopásmové (aperiodické / videozesilovače):** zesilují velmi široké pásmo kmitočtů s rovnoměrným zesílením (osciloskopy, obrazové zesilovače, anténní zesilovače).

Při návrhu a konstrukci VF zesilovačů je nutné respektovat vysokofrekvenční zásady, abychom předešli nežádoucí zpětné vazbě a následnému **rozkmitání** (samočinné oscilaci) zesilovače. Zásadní pozornost se věnuje vysokofrekvenčním parametrům aktivních součástek – především **tranzitnímu kmitočtu $f_T$** tranzistoru a jeho parazitním kapacitám ($C_{cb}$, $C_{be}$).

---

## 1. Selektivní (laděné) vysokofrekvenční zesilovače

Požadované šířky přenášeného pásma a selektivity se u selektivních VF zesilovačů dosahuje zapojením **jednoduchých paralelních rezonančních obvodů**, **vázaných rezonančních obvodů (pásmových filtrů)**, případně **elektromechanických, keramických či krystalových filtrů** namísto kolektorového rezistoru $R_C$.

### VF zesilovač s jednoduchým paralelním rezonančním obvodem

![Schéma selektivního vysokofrekvenčního zesilovače s paralelním LC rezonančním obvodem v kolektoru](obrazky/20-obr-02.png)

V kolektoru tranzistoru v zapojení SE je místo rezistoru $R_C$ zapojen paralelní rezonanční obvod $L, C$.

- **Pro stejnosměrný proud:** cívka $L$ má velmi malý činný odpor, takže na kolektoru tranzistoru je klidové stejnosměrné napětí téměř rovno celému napájecímu napětí $U_{CC}$.
- **V rezonanci ($f = f_0$):** paralelní rezonanční obvod vykazuje **maximální (činnou) impedanci**, rovnou jeho výslednému paralelnímu rezonančnímu odporu $R_p$. Napěťové zesílení stupně ($|A_u| \approx g_m \cdot R_p$) tak dosahuje **maxima** a signál o rezonančním kmitočtu je zesílen a veden přes vazební kondenzátor $C_{v2}$ na výstup.
- **Mimo rezonanci ($f \ne f_0$):** impedance paralelního obvodu prudce klesá (pro $f < f_0$ zkratuje kolektor k $+U_{CC}$ cívka $L$, pro $f > f_0$ kondenzátor $C$), takže signály o jiných kmitočtech jsou silně potlačeny.

#### Tlumení obvodu, odbočky a parazitní kapacity
Odpor $R_{p0}$ představuje vlastní paralelní ztrátový odpor nezatíženého rezonančního obvodu tvořeného součástkami $L$ a $C$. V reálném zesilovači však rezonanční obvod tlumí ještě **výstupní odpor tranzistoru $r_2$** ($1/h_{22e}$), **vstupní odpor následujícího stupně $R_z$** (na schématu $Z_{\text{vst2}}$) a odpory rezistorů pro nastavení pracovního bodu. Všechny tyto vnější odpory jsou reprezentovány výsledným **tlumicím odporem $R_{Tl}$**, který je připojen paralelně k $R_{p0}$ a tvoří s ním výsledný provozní odpor $R_p = R_{p0} \parallel R_{Tl}$.

- Aby se nadměrně nezmenšoval provozní činitel jakosti $Q$ (a tím nezhoršovala selektivita), bývá signál do obvodu přiváděn nebo z něj odebírán z **odbočky v indukční nebo kapacitní větvi** rezonančního obvodu (impedanční transformace snižující tlumení).
- Rovněž ladicí kondenzátor $C$ nepředstavuje jedinou kapacitu v obvodu. Celková kapacita $C_c$ je součtem ladicí kapacity $C$, výstupní kapacity tranzistoru $C_2$, kapacity montáže $C_m$ a vstupní kapacity následujícího stupně $C_z$:
  $$
  C_c = C + C_2 + C_m + C_z
  $$

#### Rezonanční kmitočet a šířka pásma
Rezonanční kmitočet obvodu je dán **Thomsonovým vztahem**:

$$
f_0 = \frac{1}{2\pi\sqrt{L C_c}}
$$

Třídecibelová šířka přenášeného pásma $B_3$ závisí na **provozním činiteli jakosti $Q$** zatíženého rezonančního obvodu:

$$
B_3 = \frac{f_0}{Q}
$$

### Vázané rezonanční obvody (pásmový filtr)
Jednoduchý rezonanční obvod má špičatou rezonanční křivku a pozvolné boky, takže při širším propustném pásmu má špatnou selektivitu vůči sousedním kanálům. Proto se v MF a VF zesilovačích používají **dva vzájemně vázané rezonanční obvody** (indukční vazbou cívek nebo kapacitní vazbou), naladěné na stejný kmitočet $f_0$:

- **Podkritická vazba ($k < k_{\text{krit}}$):** křivka je jednohrbá, užší, ale menší přenos.
- **Kritická vazba ($k = k_{\text{krit}} = \frac{1}{Q}$):** maximální přenos a plochý vrchol; třídecibelová šířka přenášeného pásma je oproti jednoduchému obvodu $\sqrt{2}$-krát větší ($B_3 = \sqrt{2}\,\frac{f_0}{Q}$), přičemž boky křivky jsou mnohem **strmější** (vyšší selektivita a lepší činitel obdélníkovosti). *(Pozn.: při mírně nadkritické vazbě se šířka pásma dále rozšiřuje na úkor mírného sedla uprostřed pásma, někdy se v učebních textech pro nadkritickou vazbu uvádí faktor $\approx \sqrt{3}$.)*
- **Nadkritická vazba ($k > k_{\text{krit}}$):** vzniká dvouhrbá rezonanční křivka se sedlem uprostřed a širokým, ostře ohraničeným pásmem.

---

## 2. Stabilita VF zesilovačů: neutralizace a kaskodové zapojení

V zapojení se společným emitorem (SE) existuje uvnitř tranzistoru **parazitní kapacita kolektor–báze $C_{cb}$** (zpětná vazební kapacita). Na vysokých kmitočtech má $C_{cb}$ malou reaktanci a způsobuje dva zásadní problémy:
1. **Millerův jev:** kapacita $C_{cb}$ se na vstupu projevuje zvětšená o napěťové zesílení: $C_M = C_{cb}(1 + |A_u|)$, čímž výrazně snižuje horní mezní kmitočet.
2. **Nežádoucí vnitřní zpětná vazba:** část zesíleného výstupního signálu z kolektoru se vrací zpět do báze. Pokud rezonanční obvody na vstupu i výstupu způsobí vhodný fázový posun, zesilovač se **rozkmitá** (změní se v oscilátor).

### Metody potlačení vlivu kapacity $C_{cb}$
1. **Neutralizace:** z výstupního obvodu (např. z opačného konce symetrické cívky rezonančního obvodu nebo pomocného vinutí s fází otočenou o $180^\circ$) se zavede do báze přes malý **neutralizační kondenzátor $C_N$** pomocný signál opačné fáze. Oba zpětnovazební proudy (přes $C_{cb}$ a přes $C_N$) se v bázi vzájemně vyruší.
2. **Kaskodové zapojení (SE + SB):** kombinace dvou tranzistorů v sérii – vstupní tranzistor $T_1$ pracuje v zapojení **SE** a jako jeho kolektorová zátěž slouží emitor druhého tranzistoru $T_2$ v zapojení **SB** (s bází zablokovanou kondenzátorem k zemi):
   - Protože stupeň SB má velmi malý vstupní odpor, je napěťové zesílení 1. tranzistoru přibližně rovno jedné ($A_{u1} \approx -1$), čímž se **téměř úplně eliminuje Millerův jev** i zpětný přenos $C_{cb}$ na vstup.
   - Druhý tranzistor (SB) zajistí velké napěťové zesílení bez nebezpečí rozkmitání (uzemněná báze stíní vstup od výstupu).
   - Kaskoda tak spojuje velký vstupní odpor a zesílení zapojení SE s vynikající VF stabilitou a nízkým šumem zapojení SB.
3. **Použití dvouhřížových (dual-gate) MOSFETů:** druhé hradlo ($G_2$) uzemněné pro VF plní obdobnou stínicí funkci jako kaskoda (a zároveň umožňuje snadné automatické řízení zesílení – AGC).

---

## 3. Širokopásmové zesilovače (videozesilovače)

**Širokopásmové zesilovače** jsou takové zesilovače, u nichž je šířka zesilovaného pásma kmitočtů podstatně širší než u běžných NF nebo selektivních VF zesilovačů (mnohem větší než $10$ až $20\text{ kHz}$). Například u osciloskopů se běžně používají zesilovače s šířkou pásma $1$ až $100\text{ MHz}$, v televizní technice jsou typické tzv. **videozesilovače** (*obrazové zesilovače*) s šířkou pásma $6\text{ MHz}$.

Širokopásmové zesilovače rozdělujeme na:
- **dolnopropustné**, u nichž je dolní mezní kmitočet řádu hertzů nebo nulový ($0\text{ Hz}$, stejnosměrně vázaný zesilovač),
- **pásmové**, s vlastnostmi široké pásmové propusti.

### Požadavky na dolnopropustné širokopásmové zesilovače (videozesilovače)
1. Musí zesílit kmitočty v rozsahu **$0\text{ Hz}$ až $6\text{ MHz}$** se stejným časovým zpožděním (lineární fázová charakteristika, aby se nezkreslovaly hrany obrazových impulzů) a s poklesem maximálně o **$3\text{ dB}$**.
2. Se stejným zesílením musí přenést i stejnosměrnou složku (určuje střední jas obrazu).
3. Odstup signál/šum ($\mathrm{SNR}$) musí být alespoň **$40\text{ dB}$**.

Pro zapojení takového zesilovače se používá zapojení se společným emitorem (SE) ve **třídě A**, doplněné o přídavné **kmitočtově korekční prvky** pro rozšíření přenášeného pásma.

![Zapojení širokopásmového zesilovače (videozesilovače) s kompenzační tlumivkou Lc a emitorovým členem ReCe a jeho amplitudová charakteristika](obrazky/20-obr-05.png)

### Korekce zesílení na straně vysokých kmitočtů
Horní mezní kmitočet stupně je omezen velikostí parazitní kapacity $C_c$, připojené paralelně k zatěžovacímu odporu $R_c$ (součet výstupní kapacity tranzistoru, kapacity montáže a vstupní kapacity dalšího stupně), a tranzitním kmitočtem tranzistoru $f_T$. Kmitočtová charakteristika má na horním konci dva kmitočty zlomu $f_{1m}$ a $f_{2m}$:
- v intervalu mezi $f_{1m}$ a $f_{2m}$ má přenosová charakteristika spád **$6\text{ dB/oktávu}$** ($20\text{ dB/dekádu}$),
- za druhým mezním kmitočtem $f_{2m}$ má spád **$12\text{ dB/oktávu}$** ($40\text{ dB/dekádu}$).

Rozšíření rovné části charakteristiky dosáhneme dvěma hlavními opatřeními:
1. **Zařazením kompenzační tlumivky $L_c$ do série s $R_c$ (tzv. paralelní VF korekce):** tlumivka $L_c$ kompenzuje pokles impedance způsobený parazitní kapacitou $C_c$ (tvoří s ní silně tlumený rezonanční obvod na horním okraji pásma), čímž prodlouží vodorovnou část charakteristiky a **zvýší mezní kmitočet $f_{1m}$ o $40$ až $60\,\%$**. Zvolíme-li velikost indukčnosti podle vztahu:
   $$
   L_c = k \cdot R_c^2 \cdot C_c
   $$
   kde součinitel $k$ volíme podle požadavku na přenos:
   - pro **maximálně plochou amplitudovou charakteristiku**: $k \approx 0{,}414$,
   - pro **optimální impulzní odezvu** (bez překmitu hran): $k = 0{,}25$ (běžně v praxi $k = 0{,}35$ až $0{,}5$).
2. **Emitorovým korekčním členem $R_e, C_e$:** na nízkých a středních kmitočtech zavádí rezistor $R_e$ zápornou proudovou zpětnou vazbu, která sice mírně sníží celkové zesílení, ale s rostoucím kmitočtem začíná kondenzátor $C_e$ rezistor $R_e$ přemosťovat (zpětná vazba slábne), čímž kompenzuje pokles zesílení na vysokých kmitočtech a rozšiřuje přenášené pásmo.

*(Na straně nízkých kmitočtů se v případě RC vazby používá korekční článek $R_k, C_k$ v napájecí větvi kolektoru, který při nízkých kmitočtech zvětšuje zatěžovací impedanci stupně a kompenzuje pokles na vazebních kondenzátorech.)*

---

## 4. Šum, selektivita a konstrukční zásady VF zesilovačů

- **Činitel šumu $F$ (šumové číslo $NF = 10\log F$):** u vstupních VF zesilovačů (např. předzesilovač za anténou, LNA – *Low-Noise Amplifier*) je nízký vlastní šum kritickým parametrem. Podle **Friisova vzorce** pro kaskádu stupňů:
  $$
  F_{\text{celk}} = F_1 + \frac{F_2 - 1}{A_{p1}} + \frac{F_3 - 1}{A_{p1} A_{p2}} + \dots
  $$
  je výsledný šum celého přijímače dán téměř výhradně **činitelem šumu prvního stupně $F_1$** (pokud má dostatečné výkonové zesílení $A_{p1}$).
- **Selektivita:** schopnost zesilovače oddělit požadovaný signál od blízkých rušivých signálů na sousedních kmitočtech (vyjadřuje se v dB jako útlum při určitém rozladění $\Delta f$, případně činitelem obdélníkovosti $S = B_{-60\text{ dB}} / B_{-3\text{ dB}}$).
- **Konstrukční zásady na VF:**
  - co **nejkratší přívody** součástek (každý mm vodiče představuje parazitní indukčnost $\approx 1\text{ nH}$), použití SMD součástek,
  - **stínění** (kovové krytky, přepážky mezi stupni, stíněné cívky) zabraňující nežádoucím magnetickým a kapacitním vazbám,
  - důsledné **VF blokování napájecích větví** (keramické kondenzátory malých kapacit v kombinaci s feritovými tlumivkami),
  - kvalitní rozlitá **zemnící plocha** (*ground plane*) na desce plošných spojů.
