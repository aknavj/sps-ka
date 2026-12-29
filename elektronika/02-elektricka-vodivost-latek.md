# 2. Elektrická vodivost látek

> **Téma:** Elektrická vodivost a měrný odpor, pásmová teorie pevných látek, vodiče, vlastní a příměsové polovodiče (typu N a P), elektrické izolanty a teplotní závislost odporu.

> Vodič, polovodič, izolant – pásmová teorie pevných látek, vlastní a příměsové polovodiče, měrný odpor a teplotní závislost.

## Elektrická vodivost a měrný odpor

Schopnost látky vést elektrický proud závisí na koncentraci a pohyblivosti volných nosičů elektrického náboje. Kvantitativně se vyjadřuje pomocí **měrného elektrického odporu (rezistivity) $\rho$** a **měrné elektrické vodivosti (konduktivity) $\gamma$** (příp. $\sigma$):

$$R = \rho \cdot \frac{l}{S} \qquad \Longrightarrow \qquad \rho = R \cdot \frac{S}{l} \quad [\Omega \cdot \text{m}]$$

$$\gamma = \frac{1}{\rho} \quad [\text{S} \cdot \text{m}^{-1}]$$

kde $l$ je délka vodiče ($\text{m}$) a $S$ je plocha jeho průřezu ($\text{m}^2$).

### Přehledové srovnání látek podle vodivosti

| Kategorie | Měrný odpor $\rho$ [$\Omega \cdot \text{m}$] | Šířka zakázaného pásma $\Delta W$ [$\text{eV}$] | Příklady materiálů |
| :--- | :---: | :---: | :--- |
| **Vodiče** | $10^{-8} \text{ až } 10^{-5}$ | $0$ (pásma se překrývají) | Stříbro, měď, zlato, hliník, uhlík (grafit) |
| **Polovodiče** | $10^{-4} \text{ až } 10^{6}$ | $0{,}1 \text{ až } 3$ (Ge: $0{,}67\,\text{eV}$, Si: $1{,}12\,\text{eV}$, GaAs: $1{,}42\,\text{eV}$) | Křemík (Si), germanium (Ge), selen (Se), GaAs, PbS |
| **Izolanty** | $10^{8} \text{ až } 10^{18}$ | $> 4\text{–}5$ | Porcelán, sklo, plasty, slída, papír, suché dřevo, vzduch |

---

## Pásmová teorie pevných látek

U osamoceného atomu mohou elektrony zaujímat pouze diskrétní energetické hladiny. V krystalické mřížce pevné látky na sebe sousední atomy silně působí, takže se energetické hladiny rozštěpí na široké souvislé **energetické pásy**:

1. **Valenční pásmo** – nejvyšší pásmo obsazené valenčními elektrony, které zajišťují chemické vazby mezi atomy. Elektrony v úplně zaplněném valenčním pásmu se nemohou volně pohybovat krystalem.
2. **Vodivostní pásmo** – nejbližší vyšší pásmo. Elektrony, které se do něj dostanou, se mohou v elektrickém poli volně pohybovat a přenášet elektrický proud.
3. **Zakázané pásmo ($\Delta W$ nebo $E_g$)** – oblast energií mezi valenčním a vodivostním pásmem, kde se elektrony v ideálním čistém krystalu nemohou vyskytovat.

Rozdělení látek podle pásmového modelu:
- **Vodiče (kovy):** valenční a vodivostní pásmo se překrývají (nebo je valenční pásmo jen částečně zaplněno). Elektrony nepotřebují žádnou aktivační energii, aby přešly do vodivostního pásma – vodič obsahuje velké množství volných elektronů za každé teploty.
- **Polovodiče:** zakázané pásmo je úzké ($\approx 0{,}5\text{–}2\,\text{eV}$). Při absolutní nule ($0\,\text{K}$) se chovají jako izolanty, ale již při pokojové teplotě získá část elektronů dostatečnou tepelnou nebo světelnou energii k překonání zakázaného pásma.
- **Izolanty:** zakázané pásmo je velmi široké ($> 4\,\text{eV}$). Běžná tepelná energie nestačí k přechodu elektronů do vodivostního pásma, takže látka proud prakticky nevede.

---

## Elektrický vodič

**Elektrický vodič** je látka, která dobře vede elektrický proud, protože obsahuje velké množství *volných* částic s elektrickým nábojem (nejčastěji elektronů, případně kladných a záporných iontů). Mezi nejlepší vodiče patří **stříbro** ($\rho \approx 1{,}6 \cdot 10^{-8}\,\Omega\cdot\text{m}$), **měď** ($\rho \approx 1{,}7 \cdot 10^{-8}\,\Omega\cdot\text{m}$), **zlato** a **hliník** ($\rho \approx 2{,}8 \cdot 10^{-8}\,\Omega\cdot\text{m}$). V elektrotechnice se z ekonomických a mechanických důvodů nejčastěji používá měď a hliník.

Podle mechanismu vedení elektrického proudu dělíme vodiče na dvě skupiny:

### Vodiče 1. řádu
Patří sem **kovy** a **uhlík ve formě grafitu**. Elektrický proud přenášejí volné elektrony (tzv. elektronový plyn). Při průchodu elektrického proudu nedochází k přenosu hmoty ani k chemickým změnám vodiče – projevuje se pouze tepelný a magnetický účinek proudu.

### Vodiče 2. řádu (elektrolyty)
Patří sem vodné **roztoky** kyselin, zásad a solí a jejich **taveniny**. Elektrický proud přenášejí elektricky nabité částice zvané **ionty** (kladné kationty putují ke katodě, záporné anionty k anodě). Pohybem iontů dochází k přenosu hmoty a k chemickým změnám na elektrodách (elektrolýza). Protože jsou ionty mnohem větší a hmotnější než elektrony, je jejich pohyblivost menší a elektrická vodivost elektrolytů je výrazně nižší než u kovů.

---

## Polovodič

**Polovodič** je pevná krystalická látka, jejíž elektrická vodivost leží mezi vodiči a izolanty a **výrazně závisí na vnějších i vnitřních podmínkách**, takže ji lze snadno ovlivňovat:
- **Vnější podmínky:** dodání energie – nejčastěji tepelné (zahřátí), světelné (osvětlení), případně působení elektrického či magnetického pole.
- **Vnitřní podmínky:** řízené přidání *příměsi* jiného chemického prvku do krystalové mřížky (tzv. **dotování**).

Mezi typické polovodiče patří prvky IV. skupiny periodické soustavy **křemík (Si)** a **germanium (Ge)**, dále **selen (Se)** a sloučeniny jako **arsenid gallitý (GaAs)**, **karbid křemíku (SiC)** nebo **sulfid olovnatý (PbS)**.

### Vlastní (intrinzický) polovodič

Chemicky dokonale čistý polovodič (např. čistý křemík, čtyřmocný prvek). Každý atom je spojen kovalentními vazbami se čtyřmi sousedními atomy.

Dodáním energie (např. tepelné) se některý elektron z vazby uvolní – vzniká **volný elektron** (přechází do vodivostního pásma) a na jeho místě ve vazbě zůstává prázdné místo s kladným efektivním nábojem zvané **díra**. Tomuto procesu říkáme **generace** páru elektron–díra. Opačný děj, kdy volný elektron zaplní díru a uvolní energii (teplo nebo foton), se nazývá **rekombinace**.

Ve vlastním polovodiči je koncentrace volných elektronů rovna koncentraci děr ($n = p = n_i$).

### Příměsové (extrinzické) polovodiče

Řízeným přidáním stopového množství (řádově $1$ atom příměsi na $10^6\text{–}10^8$ atomů polovodiče) vhodného prvku lze dramaticky zvýšit vodivost a určit převládající (majoritní) typ nosičů náboje.

#### Polovodič typu N (elektronová vodivost)
- Vzniká dotováním čtyřmocného polovodiče (Si, Ge) **pětimocným prvkem** (V. skupina – fosfor **P**, arsen **As**, antimon **Sb**).
- Čtyři valenční elektrony příměsi vytvoří kovalentní vazby se sousedními atomy křemíku a pátý elektron je vázán jen velmi slabě – snadno se uvolní do vodivostního pásma.
- Příměs se nazývá **donor** (dárce elektronů).
- **Majoritní (většinové) nosiče:** volné elektrony ($n \gg p$).
- **Minoritní (menšinové) nosiče:** díry (vzniklé tepelnou generací).

#### Polovodič typu P (děrová vodivost)
- Vzniká dotováním čtyřmocného polovodiče **trojmocným prvkem** (III. skupina – bor **B**, hliník **Al**, gallium **Ga**, indium **In**).
- K vytvoření čtvrté kovalentní vazby jeden elektron chybí, čímž vzniká **díra**, která může zachytit elektron ze sousední vazby (díra se pak zdánlivě pohybuje krystalem jako kladný náboj).
- Příměs se nazývá **akceptor** (příjemce elektronů).
- **Majoritní (většinové) nosiče:** díry ($p \gg n$).
- **Minoritní (menšinové) nosiče:** volné elektrony.

> Poznámka: Oba typy příměsových polovodičů jsou jako celek elektricky neutrální (počet protonů se rovná počtu elektronů).

---

## Elektrický izolant (dielektrikum)

**Elektrický izolant** je látka, která nevede elektrický proud, protože neobsahuje žádné volné částice s elektrickým nábojem (nebo jen zanedbatelné množství). Zamezuje průtoku elektrického proudu mezi vodiči s různým elektrickým potenciálem.

Dobrými izolanty jsou **porcelán, sklo, většina plastů (PVC, polyethylen, teflon), slída, suché dřevo, papír** a za normálních podmínek také **vzduch** a ostatní plyny.

- **Ideální izolant** – absolutně nevodivá látka bez jakýchkoli volných nosičů náboje ($\rho \to \infty$). V praxi neexistuje, používá se jako teoretický model pro zjednodušení výpočtů.
- **Reálný izolant** – obsahuje velmi malý počet volných nosičů (v důsledku nečistot, vlhkosti či tepelného rozkmitání). Po vložení do elektrického pole jím protéká nepatrný **svodový proud**. Při překročení kritické intenzity elektrického pole (**elektrické pevnosti** $E_p$, udávané v $\text{kV/mm}$) dochází k **elektrickému průrazu** a ztrátě izolačních vlastností.

---

## Teplotní závislost elektrického odporu

Elektrický odpor látek se mění s teplotou. V omezeném rozsahu teplot lze pro kovy použít lineární vztah:

$$R = R_0 \cdot \bigl[1 + \alpha \cdot (T - T_0)\bigr]$$

kde $R_0$ je odpor při referenční teplotě $T_0$ (obvykle $20\,^\circ\text{C}$) a $\alpha$ je **teplotní součinitel elektrického odporu** ($\text{K}^{-1}$).

- **Kovy (vodiče 1. řádu):** mají **kladný** teplotní součinitel ($\alpha > 0$). S rostoucí teplotou roste kmitání iontů v krystalové mřížce, což brání pohybu volných elektronů $\Rightarrow$ **odpor roste**, vodivost klesá. (U některých kovů při velmi nízkých teplotách blízko $0\,\text{K}$ nastává **supravodivost** – odpor skokově klesne na nulu.)
- **Slitiny odporových materiálů** (např. konstantan, manganin): mají $\alpha \approx 0$, jejich odpor téměř nezávisí na teplotě (použití pro přesné rezistory a bočníky).
- **Polovodiče, uhlík, elektrolyty a izolanty:** mají **záporný** teplotní součinitel ($\alpha < 0$). S rostoucí teplotou výrazně roste počet tepelně uvolněných nosičů náboje (u polovodičů exponenciálně), což převažuje nad poklesem pohyblivosti $\Rightarrow$ **odpor klesá**, vodivost roste. (Výjimkou mohou být silně dotované polovodiče v určitém teplotním pásmu, kde jsou již všechny příměsi ionizovány.)
