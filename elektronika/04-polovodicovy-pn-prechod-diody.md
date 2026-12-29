# 4. Polovodičový PN přechod, diody

> **Téma:** Fyzika a princip PN přechodu, polarizace v propustném a závěrném směru, voltampérová charakteristika diody, dioda ve střídavém obvodu a přehled druhů diod (usměrňovací, Zenerova, Schottkyho, varikap, tunelová aj.).

> Fyzika PN přechodu, přímý a závěrný směr, voltampérová charakteristika, druhy a vlastnosti diod.

## Fyzika a princip PN přechodu

**PN přechod** je rozhraní v jediném monokrystalu polovodiče, kde bezprostředně sousedí oblast s vodivostí **typu P** (většinové nosiče jsou díry, pevné ionty akceptorů jsou záporné) a oblast s vodivostí **typu N** (většinové nosiče jsou elektrony, pevné ionty donorů jsou kladné).

### Vznik hradlové (vyprázdněné) vrstvy
1. **Difuze nosičů:** Vlivem velkého rozdílu koncentrací začnou volné elektrony z oblasti N difundovat do oblasti P a díry z oblasti P do oblasti N.
2. **Rekombinace a vyprázdněná oblast:** V blízkosti rozhraní se elektrony a díry vzájemně rekombinují. Vzniká **vyprázdněná oblast (hradlová vrstva)** bez volných nosičů náboje – chová se jako tenký izolant.
3. **Prostorový náboj a potenciálová bariéra:** Odchodem elektronů z oblasti N zůstávají u rozhraní nekompenzované kladné ionty donorů ($+$) a odchodem děr z oblasti P zůstávají záporné ionty akceptorů ($-$). Mezi těmito vrstvami vzniká vnitřní elektrické pole (**difuzní napětí $U_D$**, tzv. potenciálová bariéra), které brání další difuzi většinových nosičů a ustavuje rovnovážný stav.

Typická velikost potenciálové bariéry (prahového napětí):
- **Křemík (Si):** $U_D \approx 0{,}6\text{–}0{,}7\,\text{V}$
- **Germanium (Ge):** $U_D \approx 0{,}2\text{–}0{,}3\,\text{V}$

---

## Polovodičová dioda a polarizace přechodu PN

**Polovodičová dioda** je nelineární elektronická součástka s jedním přechodem PN a dvěma elektrodami:
- **Anoda (A)** – připojena k polovodiči typu **P**,
- **Katoda (K)** – připojena k polovodiči typu **N**.

### Propustný (přímý) směr

Při připojení kladného pólu vnějšího zdroje k anodě (typ P) a záporného pólu ke katodě (typ N) působí vnější elektrické pole proti vnitřnímu poli přechodu. Hradlová vrstva se **zužuje** a po překročení prahového napětí $U_D$ téměř zanikne. Většinové nosiče (elektrony z N a díry z P) snadno přecházejí přes rozhraní – diodou protéká velký **propustný proud $I_F$**. Elektrický odpor diody je velmi malý, avšak na diodě vždy zůstává charakteristický úbytek napětí (u křemíkové diody zhruba $0{,}7\,\text{V}$).

![Zapojení diody v propustném směru – žárovka svítí](obrazky/04-obr-01.png)

### Závěrný směr

Při připojení kladného pólu zdroje ke katodě (typ N) a záporného pólu k anodě (typ P) jsou většinové nosiče odtahovány od rozhraní směrem k elektrodám. Hradlová vrstva se **rozšiřuje** a elektrický odpor diody je velmi velký. V ideálním případě diodou žádný proud neprochází. Ve skutečnosti protéká velmi malý **závěrný (zbytkový) proud $I_R$** (u Si řádově $\text{nA}$ až $\mu\text{A}$), způsobený tepelně generovanými minoritními nosiči náboje. Tento proud výrazně roste s teplotou.

![Zapojení diody v závěrném směru – žárovka nesvítí](obrazky/04-obr-02.png)

---

## Voltampérová (VA) charakteristika diody

VA charakteristika udává závislost proudu $I$ protékajícího diodou na přiloženém napětí $U$. Je silně nelineární a nesymetrická (přibližně popsána Shockleyovou rovnicí $I = I_0 (e^{U / (n U_T)} - 1)$):

1. **Propustná oblast (I. kvadrant, $U > 0$):**
   - Pro $U < U_D$ (cca $0{,}7\,\text{V}$ u Si, $0{,}3\,\text{V}$ u Ge) protéká jen zanedbatelný proud.
   - Po překročení **prahového (kolenového) napětí $U_D$** proud exponenciálně strmě roste. Proto musí být v obvodu vždy zařazen prvek omezující proud (např. rezistor nebo zátěž).
2. **Závěrná oblast (III. kvadrant, $U < 0$):**
   - Do dosažení průrazného napětí $U_{BR}$ protéká téměř konstantní, velmi malý závěrný proud $I_R$.
   - Při překročení **průrazného napětí $U_{BR}$** dojde k průrazu a prudkému nárůstu závěrného proudu. Není-li proud omezen, dojde k tepelnému zničení běžné diody.

### Mechanismy elektrického průrazu
- **Zenerův (tunelový) průraz** – u silně dotovaných diod s úzkou hradlovou vrstvou při nižších napětích (cca pod $5\,\text{V}$). Silné elektrické pole přímo vytrhává elektrony z kovalentních vazeb (kvantové tunelování). Má **záporný** teplotní součinitel napětí.
- **Lavinový průraz** – při vyšších napětích (nad $6\,\text{V}$). Urychlené minoritní nosiče získají dostatečnou kinetickou energii, aby srážkami s atomy mřížky vyrážely další elektrony (nárazová ionizace $\Rightarrow$ lavinový efekt). Má **kladný** teplotní součinitel napětí.

*Poznámka:* Elektrický průraz (Zenerův i lavinový) je sám o sobě **vratný (nedestruktivní)**, pokud vnější obvod omezí proud tak, aby nebyl překročen dovolený ztrátový výkon diody.

---

## Dioda ve střídavém obvodu

Zapojením jedné diody do série se zátěží v obvodu střídavého napětí dochází k **jednocestnému usměrnění**. Proud může diodou procházet pouze v té půlperiodě, kdy je dioda polarizována v propustném směru; v opačné půlperiodě je obvod uzavřen. Výsledný proud má stálý směr, ale proměnnou velikost – nazývá se **tepavý proud**.

![Časový průběh tepavého proudu při jednocestném usměrnění](obrazky/04-obr-03.png)

---

## Druhy polovodičových diod a jejich vlastnosti

| Druh diody | Princip a charakteristické vlastnosti | Typické použití |
| :--- | :--- | :--- |
| **Usměrňovací dioda** | Plošný PN přechod konstruovaný pro velké propustné proudy (jednotky až stovky $\text{A}$) a vysoká závěrná napětí (stovky až tisíce $\text{V}$). | Síťové usměrňovače (jednocestné, můstkové – Graetz), ochrana proti přepólování, nulovací diody u indukčních zátěží. |
| **Spínací (signálová) dioda** | Malá plocha přechodu, velmi malá parazitní kapacita, krátká doba zotavení (řádově $\text{ns}$). Např. 1N4148. | Rychlé spínací, logické a detekční (demodulační) obvody. |
| **Zenerova (stabilizační) dioda** | Navržena pro trvalou práci v oblasti **nedestruktivního závěrného průrazu**. Napětí $U_Z$ na ní zůstává téměř konstantní při velkých změnách proudu (vyrábí se od cca $2{,}4\,\text{V}$ do stovek $\text{V}$). | Jednoduché parametrické stabilizátory napětí, zdroje referenčního napětí, omezovače přepětí. |
| **Schottkyho dioda** | Místo PN přechodu využívá přechod **kov–polovodič (typu N)**. Vede proud jen většinovými nosiči $\Rightarrow$ extrémně rychlé spínání (žádný zotavovací náboj) a **nízký úbytek napětí** v propustném směru ($0{,}2\text{–}0{,}4\,\text{V}$). Nižší závěrné napětí a vyšší závěrný proud. | Spínané napájecí zdroje (vysoká účinnost), VF směšovače a detektory, rychlé digitální obvody (TTL Schottky). |
| **Varikap (kapacitní dioda)** | Využívá závislost šířky vyprázdněné vrstvy (a tím i **bariérové kapacity přechodu**) na velikosti přiloženého závěrného napětí. S rostoucím závěrným napětím se vrstva rozšiřuje a kapacita **klesá**. | Elektronické ladění rezonančních obvodů (rádia, TV tunery), kmitočtové modulátory, závěsy PLL. |
| **LED (elektroluminiscenční dioda)** | Při průchodu propustného proudu dochází k zářivé rekombinaci nosičů a vyzařování světla (viditelného, IR nebo UV). Úbytek napětí podle barvy $1{,}6\text{–}3{,}5\,\text{V}$. Materiály: GaAs, GaP, GaN. | Indikace stavů, osvětlení, displeje, optická komunikace, dálkové ovladače. |
| **Fotodioda** | Plošná dioda s průhledným okénkem pro dopad světla na přechod PN. Dopadající fotony uvolňují páry elektron–díra, čímž roste závěrný proud (úměrně osvětlení). | Optická čidla, dálkové ovládání, příjem signálů z optických vláken. |
| **PIN dioda** | Mezi vrstvy P a N je vložena silná vrstva vlastního (intrinzického) polovodiče **I**. Má velmi malou kapacitu v závěrném směru a v propustném směru se chová jako napěťově/proudově řízený VF odpor; také jako velmi rychlá fotodioda. | VF přepínače a atenuátory (útlumové články), rychlé optické detektory. |
| **Tunelová (Esakiho) dioda** | Extrémně silně dotovaný PN přechod. V propustném směru vykazuje oblast **záporného diferenciálního odporu** (s rostoucím napětím proud klesá) v důsledku kvantového tunelového jevu. | Velmi vysokofrekvenční (mikrovlnné) oscilátory a extrémně rychlé spínače. |
