# 6. Polovodičové spínací součástky

> **Téma:** Konstrukce, voltampérové charakteristiky a princip činnosti diaku, tyristoru (SCR) a triaku, fázové řízení výkonu a moderní výkonové spínací součástky (IGBT, GTO).

> Diak, tyristor, triak, GTO tyristor a IGBT – struktura, voltampérové charakteristiky, podmínky sepnutí a vypnutí a fázové řízení výkonu.

Polovodičové spínací součástky (především prvky tyristorové skupiny) jsou vícevrstvé polovodičové prvky schopné skokově přecházet mezi nevodivým (blokovacím) a vodivým (propustným) stavem. Slouží především ve výkonové elektronice k bezkontaktnímu spínání, usměrňování a regulaci elektrického výkonu.

---

## Diak

**Diak** (*Diode AC switch*) je nejjednodušší obousměrná polovodičová spínací součástka. Má nejčastěji třívrstvou souměrnou strukturu **PNP** nebo **NPN** (případně pětivrstvou) se dvěma stejnými přechody PN. Protože jde o souměrnou strukturu, vykazuje stejné vlastnosti pro obě polarity přiloženého napětí. Diak **nemá řídicí elektrodu** – je spínán výhradně dosažením určité velikosti přiloženého napětí.

![Struktura, schematická značka a voltampérová charakteristika diaku](obrazky/06-obr-01.png)

### VA charakteristika a činnost diaku
- VA charakteristika je středově souměrná (v I. a III. kvadrantu má stejný průběh).
- Při napětí nižším než **spínací (překlopné) napětí $U_{BO}$** (typicky $28\text{–}36\,\text{V}$, např. běžný typ DB3 má $U_{BO} \approx 32\,\text{V}$) je jeden z přechodů v závěrném směru a diakem protéká jen zanedbatelný svodový proud (až do $I_{BO}$).
- Při dosažení napětí $U_{BO1}$ (nebo $U_{BO2}$ v opačné polaritě) dojde k lavinovému průrazu závěrně polarizovaného přechodu, diak **skokově přejde do oblasti záporného diferenciálního odporu** – napětí na něm klesne o $\Delta U$ (typicky o $5\text{–}10\,\text{V}$) a proud prudce vzroste.
- K vypnutí dojde při poklesu proudu pod přídržnou hodnotu (např. při vybití kondenzátoru nebo průchodu střídavého proudu nulou).

### Použití diaku
Diak se používá hlavně jako **pomocná spínací (spouštěcí) součástka** v řídicích obvodech pro generování strmých zapalovacích impulzů pro **triaky a tyristory** (např. ve stmívačích a regulátorech otáček) a také jako jednoduchá **přepěťová ochrana**.

---

## Tyristor (SCR – Silicon Controlled Rectifier)

**Tyristor** (neboli jednosměrný řízený usměrňovač) je čtyřvrstvá polovodičová spínací součástka se strukturou **PNPN** a se třemi přechody ($J_1$: PN, $J_2$: NP, $J_3$: PN).

### Elektrody tyristoru
- **A – anoda** (vnější vrstva P),
- **K – katoda** (vnější vrstva N),
- **G – řídicí elektroda / Gate** (připojena k vnitřní vrstvě P u katody).

Pod pojmem tyristor chápeme výkonový polovodičový spínací prvek, který může pracovat ve třech základních stavech: **závěrném**, **blokovacím** a **propustném**.

![Struktura, schematická značka a voltampérová charakteristika tyristoru](obrazky/06-obr-02.png)

### Pracovní stavy a VA charakteristika tyristoru

1. **Závěrný stav (III. kvadrant, $U_{AK} < 0$):**
   - Na anodu je připojen záporný pól a na katodu kladný pól vnějšího zdroje. Na řídicí elektrodu G nesmí být přiváděn žádný řídicí signál ($U_{GK} = 0$, jinak vzroste závěrný proud a hrozí tepelné zničení).
   - Přechody $J_1$ a $J_3$ jsou polarizovány v závěrném směru, přechod $J_2$ v propustném směru. Tyristorem prochází jen malý závěrný proud (až do závěrného průrazného napětí $U_{BR}$, které nesmí být překročeno).
2. **Blokovací stav (I. kvadrant, $U_{AK} > 0$, tyristor nesepnut):**
   - Na anodu A je připojen kladný pól a na katodu K záporný pól. Přechody $J_1$ a $J_3$ jsou v propustném směru, ale prostřední přechod **$J_2$ je v závěrném směru** – blokuje průchod proudu až do spínacího (překlopného) napětí $U_{BO}$ (při $I_G = 0$).
3. **Propustný stav (I. kvadrant, tyristor sepnut):**
   - Připojíme-li na řídicí elektrodu G kladný impulz proti katodě K, přechod $J_3$ je v propustném směru a začne protékat řídicí proud $I_G$. Tím se sníží blokovací schopnost přechodu $J_2$ (s rostoucím $I_G$ klesá spínací napětí z $U_{BO}$ na $U_{B1}, U_{B2}$, až při $I_G \ge I_{GT}$ tyristor sepne prakticky při jakémkoli kladném $U_{AK}$).
   - Tyristor přejde do plně vodivého stavu s nízkým úbytkem napětí ($U_{AK} \approx 1\text{–}2\,\text{V}$) a velkým anodovým proudem $I_A$, omezeným pouze vnější zátěží. (Vnitřní kladnou zpětnou vazbu si lze představit jako vzájemně propojený tranzistor PNP a NPN.)

### Podmínky sepnutí a vypnutí tyristoru

- **Podmínky sepnutí:**
  1. Kladné napětí mezi anodou a katodou ($U_{AK} > 0$).
  2. Přivedení dostatečného řídicího proudového impulzu $I_G \ge I_{GT}$ (nebo překročení napětí $U_{BO}$ či příliš strmého nárůstu napětí $\mathrm{d}u/\mathrm{d}t$, což jsou v praxi nežádoucí způsoby sepnutí).
  3. Anodový proud musí během trvání impulzu dosáhnout alespoň **západkového (spínacího) proudu $I_L$**. Poté lze řídicí impulz odpojit – tyristor zůstává sepnutý sám (ztrácí řízení elektrodou G).
- **Podmínky vypnutí (komutace):**
  - Běžný tyristor **nelze vypnout** řídicí elektrodou G.
  - Vypne se tehdy, klesne-li anodový proud $I_A$ pod tzv. **přídržný proud $I_H$** (typicky jednotky až desítky $\text{mA}$) na dobu delší než je vypínací doba tyristoru.
  - Ve střídavých obvodech dochází k vypnutí automaticky při každém průchodu proudu nulou (**přirozená komutace**). Ve stejnosměrných obvodech je nutné obvod přerušit nebo proud nakrátko přepólovat pomocným obvodem (**nucená komutace**).

---

## Triak

**Triak** (*Triode AC switch*) je obousměrný triodový tyristor s pětivrstvou strukturou (NPNPN / PNPNP) a čtyřmi přechody. Funkčně se chová jako **dva tyristory zapojené antiparalelně** se společnou řídicí elektrodou G.

Elektrody triaku se označují **A1** (nebo $MT_1$, $T_1$ – hlavní elektroda, vůči níž se připojuje řídicí signál), **A2** ($MT_2$, $T_2$ – druhá hlavní elektroda) a **G** (řídicí elektroda).

![Náhradní schéma triaku – antiparalelní zapojení dvou tyristorů](obrazky/06-obr-03.png)

![Schematická značka triaku s elektrodami A1, A2 a G](obrazky/06-obr-04.png)

### Vlastnosti a VA charakteristika triaku
- Triak může spínat a regulovat střídavý proud v **kladné i záporné půlvlně** (jeden vnitřní tyristor spíná kladnou, druhý zápornou půlvlnu).
- Jeho VA charakteristika má v **I. i III. kvadrantu** stejný tvar jako propustná část charakteristiky tyristoru (řízená velikostí proudu $I_G$).
- Lze jej sepnout kladným i záporným impulzem na elektrodě G při obou polaritách napětí na A2 (čtyři spínací kvadranty).
- Vypíná se automaticky při poklesu hlavního proudu pod přídržný proud $I_H$ (průchod nulou v každé půlperiodě).
- Ve srovnání s tyristorem je triak vhodný pro nižší výkony a nižší kmitočty (obvykle síťových $50/60\,\text{Hz}$ – omezená rychlost zotavení $\mathrm{d}u/\mathrm{d}t$).

---

## Fázové řízení výkonu

Nejčastějším využitím tyristorů a triaků je **fázové řízení výkonu** ve střídavých obvodech (stmívače žárovek, regulace otáček komutátorových motorů – vrtačky, vysavače, regulace topných těles):

1. Na začátku každé půlperiody síťového napětí je triak (nebo tyristor) v blokovacím stavu – zátěží neteče proud.
2. Pomocí fázovacího RC článku (s potenciometrem) a diaku se řídicí impulz zpozdí o nastavitelný **úhel otevření (zapálení) $\alpha$** ($0^\circ \text{ až } 180^\circ$).
3. V okamžiku příchodu impulzu triak sepne a vede proud po zbytek půlperiody až do průchodu proudu nulou, kdy samočinně vypne.
4. Změnou úhlu $\alpha$ se plynule mění efektivní hodnota napětí a výkonu dodávaného do zátěže (čím větší $\alpha$, tím menší výkon).
   - *Výhoda:* velmi vysoká účinnost (malé ztráty na spínacím prvku oproti odporové regulaci).
   - *Nevýhoda:* skokové zapínání proudu uprostřed půlvlny generuje vysokofrekvenční rušení (nutnost LC odrušovacího filtru) a zkresluje sinusový průběh proudu.

---

## Další moderní výkonové spínací součástky

### GTO tyristor (Gate Turn-Off Thyristor)
**Vypínatelný tyristor** se čtyřvrstvou strukturou PNPN, který lze na rozdíl od klasického tyristoru **vypnout i řídicí elektrodou G**:
- **Sepnutí:** kladným impulzem do G (jako běžný tyristor).
- **Vypnutí:** silným **záporným proudovým impulzem** z elektrody G (odsátí nosičů z báze – vypínací proud činí až $20\text{–}30\,\%$ anodového proudu).
- **Použití:** měniče velmi velkých výkonů (elektrická trakce – lokomotivy, tramvaje, průmyslové pohony MW třídy); dnes často nahrazován IGCT a IGBT.

### IGBT (Insulated Gate Bipolar Transistor)
**Bipolární tranzistor s izolovaným hradlem** kombinuje výhody **MOSFETu** na vstupu a **výkonového BJT** na výstupu. Má elektrody **Gate (G – hradlo)**, **Collector (C – kolektor)** a **Emitter (E – emitor)**:
- **Vstupní část (MOSFET):** řízení napětím ($U_{GE} \approx +15\,\text{V}$ pro sepnutí, $0\,\text{V}$ nebo záporné napětí pro vypnutí) s extrémně velkým vstupním odporem a minimálním řídicím výkonem.
- **Výstupní část (BJT):** nízký saturační úbytek napětí $U_{CE(\text{sat})}$ i při velkých proudech a vysokých napětích (stovky až tisíce voltů, stovky ampérů).
- **Použití:** frekvenční měniče pro asynchronní motory, střídače (fotovoltaika, UPS), elektromobily, indukční ohřev, invertorové svářečky.

### Přehledové srovnání spínacích součástek

| Součástka | Elektrody | Směr vedení | Způsob sepnutí | Způsob vypnutí | Typické použití |
| :--- | :---: | :---: | :--- | :--- | :--- |
| **Diak** | A1, A2 | Obousměrný | Překročením $U_{BO}$ | Pokles proudu pod $I_H$ | Spouštění triaků/tyristorů, přepěťová ochrana |
| **Tyristor (SCR)** | A, K, G | Jednosměrný | Impulz $I_G > 0$ (při $U_{AK} > 0$) | Pokles $I_A < I_H$ (nelze přes G) | Řízené usměrňovače, velké výkony |
| **Triak** | A1, A2, G | Obousměrný | Impulz do G (v obou půlvlnách) | Pokles $I < I_H$ (v nule) | Stmívače, regulace AC motorů a topení |
| **GTO tyristor** | A, K, G | Jednosměrný | Kladný impulz do G | Silný záporný impulz z G | Trakční a průmyslové měniče vysokého výkonu |
| **IGBT** | C, E, G | Jednosměrný | Kladné napětí $U_{GE}$ | Stažení $U_{GE} \le 0$ | Frekvenční měniče, střídače, elektromobily |
