# 9. Optoelektronické součástky

> **Téma:** Zdroje optického záření (LED, laserová dioda), zobrazovací prvky (LCD, OLED, obrazovky), detektory světla (fotorezistor, fotodioda, fototranzistor, fotovoltaický článek) a optočleny.

> Zdroje záření (LED, laserová dioda, OLED), zobrazovače (LCD, CRT obrazovka, plazma), detektory (fotorezistor, fotodioda, fototranzistor, fotovoltaický článek) a optočlen.

**Optoelektronika** je obor elektroniky, který se zabývá vzájemnou přeměnou elektrických a optických signálů (světelného, infračerveného nebo ultrafialového záření). Optoelektronické součástky rozdělujeme na:
1. **Zdroje záření (emitory)** – přeměňují elektrickou energii na záření.
2. **Zobrazovače (displeje)** – zprostředkovávají vizuální informaci člověku.
3. **Detektory záření (fotosenzory)** – přeměňují optický signál na elektrický.
4. **Optočleny** – kombinují zdroj a detektor pro galvanické oddělení obvodů.

---

## Zdroje optického záření

### LED (Light Emitting Diode – elektroluminiscenční dioda)
**LED** je polovodičová součástka obsahující přechod PN. Prochází-li přechodem elektrický proud v **propustném směru**, dochází k zářivé rekombinaci elektronů a děr a přechod vyzařuje (emituje) **nekoherentní světlo s úzkým spektrem** (nebo infračervené či ultrafialové záření). Tento jev se nazývá **elektroluminiscence**.

- **Barva záření** (vlnová délka) závisí na šířce zakázaného pásma použitého polovodiče (sloučeniny prvků III. a V. skupiny: $\text{GaAs}$ – IR, $\text{GaAsP}$ – červená/žlutá, $\text{GaP}$ – zelená, $\text{GaN}$ / $\text{InGaN}$ – modrá a bílá s luminoforem).
- **Propustné napětí $U_F$:** cca $1{,}2\,\text{V}$ (IR), $1{,}8\text{–}2{,}2\,\text{V}$ (červená, žlutá, zelená), $3{,}0\text{–}3{,}6\,\text{V}$ (modrá, bílá). Proud je vždy nutné omezit sériovým předřadným rezistorem nebo zdrojem konstantního proudu.
- **Výhody:** vysoká účinnost, dlouhá životnost (desítky tisíc hodin), mechanická odolnost, rychlé spínání, malé rozměry.
- **Použití:** indikace stavů, sedmisegmentové displeje, úsporné osvětlení, podsvícení LCD, dálkové ovladače (IR).

### Laserová dioda (LD)
Speciální polovodičová dioda s optickým rezonátorem (dvě rovnoběžné zrcadlové plochy na čipu), ve které po překročení prahového proudu dochází ke **stimulované emisi**.
- Vyzařuje **koherentní, monochromatické a vysoce směrové (úzký svazek)** záření o vysokém výkonu.
- **Použití:** optické mechaniky (CD, DVD, Blu-ray), laserové tiskárny, čtečky čárových kódů, vysokorychlostní přenos dat optickými vlákny, měření vzdáleností.

### OLED (Organic LED)
Elektroluminiscenční dioda využívající tenké vrstvy **organických polovodičů**. Každý obrazový bod (pixel) OLED displeje svítí samostatně bez potřeby podsvícení.
- **Výhody:** dokonalá černá a extrémní kontrast (černý pixel je zcela zhasnutý), široké pozorovací úhly, extrémně rychlá odezva, velmi tenké a dokonce i ohebné panely.
- **Nevýhody:** postupné stárnutí organických materiálů (riziko „vypalování“ statického obrazu), vyšší výrobní cena u velkých úhlopříček.

---

## Zobrazovací prvky (displeje)

### LCD (Liquid Crystal Display – displej z tekutých krystalů)
**LCD** je tenké a ploché zobrazovací zařízení složené z mřížky (matice) barevných nebo monochromatických **pixelů**, umístěných před zdrojem světla (podsvícení – dříve CCFL trubice, dnes LED) nebo před odraznou plochou (reflektorem u reflexních displejů). Vyznačuje se velmi nízkou spotřebou elektrické energie.

#### Princip činnosti (TN – Twisted Nematic)
Každý pixel (subpixel) LCD se skládá z vrstvy molekul **tekutých krystalů** uzavřených mezi dvěma skleněnými deskami s průhlednými elektrodami (ITO) a jemnými orientačními drážkami, a ze **dvou polarizačních filtrů**, jejichž osy polarizace jsou na sebe kolmé ($90^\circ$). Bez tekutých krystalů by bylo světlo procházející prvním filtrem druhým filtrem zcela zablokováno.

- **Bez přiloženého elektrického napětí (pole):** molekuly tekutých krystalů se přirozeně srovnají podle kolmých drážek na elektrodách do šroubovice stočené o $90^\circ$. Tato šroubovice postupně **otočí rovinu polarizace procházejícího světla o $90^\circ$**, takže světlo druhým polarizátorem projde (pixel je světlý).
- **Po přiložení elektrického napětí (pole):** molekuly se natočí podél siločar elektrického pole (kolmo ke sklům), šroubovice zanikne, rovina polarizace světla se neotočí a druhý polarizátor světlo zablokuje (pixel je tmavý). Plynulou změnou napětí lze regulovat propustnost (odstíny šedi).

*Barevný LCD displej* má každý pixel rozdělen na tři subpixely opatřené barevnými filtry **R (červená), G (zelená), B (modrá)**.

#### Technologie řízení a typy LCD panelů
- **Pasivní matice (STN / DSTN):** jednodušší (kalkulačky, znakové displeje), pomalá odezva, nižší kontrast.
- **Aktivní matice – TFT (Thin Film Transistor):** každý subpixel má vlastní tenkovrstvý tranzistor a paměťový kondenzátor, což zajišťuje vysoký kontrast, rychlou odezvu a stabilní obraz.
- **Varianty TFT panelů:** **TN** (rychlá odezva, horší pozorovací úhly), **IPS** (věrné barvy a široké pozorovací úhly), **VA** (vysoký kontrast a hlubší černá).

### Vakuová obrazovka (CRT – Cathode Ray Tube)
**Obrazovka** je vakuové zobrazovací zařízení ovládané elektrickými signály, které pozorovateli zprostředkovává vizuální informaci (dříve televize, počítačové monitory, analogové osciloskopy).

Systém elektrod je uložen ve vyčerpané skleněné baňce, jejíž přední čelní stěna je zevnitř pokryta vrstvou **luminoforu**, která tvoří **stínítko**. Na luminofor je zaostřován tenký **elektronový svazek**, jehož zdrojem je **elektronová tryska** (žhavená katoda, řídicí Wehneltův válec a zaostřovací elektrody) umístěná v hrdle obrazovky. Elektrony svazku jsou urychlovány vysokým kladným anodovým napětím (u černobílých cca $10\text{–}15\,\text{kV}$, u barevných TV typicky **$22\text{–}28\,\text{kV}$**). V místě dopadu svazku na luminofor dochází ke katodoluminiscenci a vzniká zářící bod.

Vychylování svazku po celé ploše stínítka (řádkový a snímkový rozklad) zajišťuje **vychylovací soustava** (u TV a monitorů magnetická cívkami na hrdle, u osciloskopů elektrostatická vychylovacími destičkami). Barevné CRT obrazovky mají tři elektronové trysky (R, G, B) a za stínítkem perforovanou **stínicí masku** (příp. mřížku Trinitron), která zajišťuje, že každý svazek dopadá pouze na body příslušné barvy.

![Principiální uspořádání vakuové obrazovky CRT s číslovanými částmi](obrazky/09-obr-01.png)

**Principiální uspořádání obrazovky (popis k obrázku):**
1. elektronový svazek,
2. vnitřní grafitový vodivý povlak (anoda a elektrostatické stínění),
3. luminofor (stínítko),
4. čelní skleněná stěna,
5. kontakt pro připojení vysokého anodového napětí,
6. místo, kde působí vychylovací soustava,
7. elektronová tryska,
8. hrdlo baňky,
9. patice (vývody elektrod).

### Plazmový displej (PDP)
Každý subpixel je miniaturní komůrka naplněná směsí vzácných plynů (neon, xenon). Elektrický výboj vytvoří plazma, které vyzařuje UV záření; to následně excituje barevný luminofor (R, G, B) na stěně komůrky (obdoba miniaturní zářivky). Vyznačoval se výbornou černou, širokými úhly a rychlou odezvou, nevýhodou byla vyšší spotřeba, hmotnost a riziko vypalování – dnes vytlačen LCD a OLED.

---

## Detektory optického záření (fotosenzory)

### Fotorezistor (LDR – Light Dependent Resistor)
**Fotorezistor** je pasivní polovodičová součástka bez přechodu PN, jejíž **elektrický odpor se snižuje se zvyšující se intenzitou dopadajícího světla** (vnitřní fotoelektrický jev – fotony uvolňují další volné nosiče náboje).

![Schematická značka fotorezistoru](obrazky/09-obr-02.png)

- **Konstrukce:** Na polovodičovou vrstvu (nejčastěji sulfid kademnatý **$\text{CdS}$** pro viditelné světlo, sulfid olovnatý **$\text{PbS}$** pro IR, případně křemík nebo germanium) jsou naneseny kovové elektrody ve tvaru propletených **hrabiček** (zvětšení aktivní plochy a snížení odporu). Vlivem osvětlení se mění vodivost polovodiče mezi těmito elektrodami (odpor klesá z řádu $\text{M}\Omega$ ve tmě na stovky $\Omega$ na světle).
- **Vlastnosti:** Velká citlivost, jednoduché zapojení (nepolarizovaný), ale **pomalá odezva** (desítky až stovky milisekund).
- **Použití:** soumrakové spínače (veřejné osvětlení), expozimetry, automatická regulace jasu displejů.

### Fotodioda
**Fotodioda** je plošná polovodičová dioda (často typu PIN) konstrukčně upravená tak, aby přes průhledné okénko (nebo čočku) v pouzdru pronikalo světlo přímo do oblasti přechodu PN.

![Schematická značka fotodiody](obrazky/09-obr-03.png)

- **Princip:** Není-li přechod osvětlen, má VA charakteristika stejný průběh jako běžná dioda (protéká pouze nepatrný *temný proud*). Dopadající fotony uvolňují v přechodu PN páry elektron–díra (vnitřní fotoelektrický jev).
- **Pracovní režimy:**
  1. **Fotovodivý režim (závěrný směr – nejběžnější pro detekci):** Dioda je polarizována v závěrném směru. Při rovnoměrném zvyšování osvětlení dochází k **lineárnímu růstu závěrného proudu** (chová se jako proudový zdroj řízený světlem, resp. pasivní prvek s odporem závislým na osvětlení).
  2. **Fotovoltaický režim (bez vnějšího napětí):** Přechod generuje vlastní napětí (princip fotovoltaického článku).
- **Vlastnosti:** Velmi **rychlá odezva** na změny osvětlení – řádově **$10^{-6}\text{ až }10^{-9}\,\text{s}$** (nanosekundy u PIN fotodiod), výborná linearita.
- **Použití:** přijímače infračervených dálkových ovladačů, optické přenosy dat (optická vlákna), optické závory, měření světla.

### Fototranzistor
Bipolární tranzistor (nejčastěji NPN), u kterého světlo dopadá přes okénko v pouzdru na závěrně polarizovaný přechod **báze–kolektor** (často nemá vyvedenou bázi, jen elektrody C a E).
- Přechod B–C funguje jako fotodioda a vyvolaný fotoproud tvoří bázový proud, který je následně zesílen proudovým zesilovacím činitelem $\beta$ tranzistoru ($I_C \approx \beta \cdot I_{\text{foto}}$).
- **Vlastnosti:** Mnohonásobně **větší citlivost** než fotodioda, avšak **nižší rychlost spínání** (odezva řádově jednotky až desítky $\mu\text{s}$).
- **Použití:** optické závory, snímače otáček (enkodéry), optočleny.

### Fotovoltaický (solární) článek
Velkoplošná křemíková (monokrystalická, polykrystalická nebo tenkovrstvá) fotodioda pracující ve **fotovoltaickém režimu** (IV. kvadrant VA charakteristiky), která přímo přeměňuje energii slunečního záření na elektrickou energii.
- Napětí jednoho křemíkového článku naprázdno je přibližně **$0{,}5\text{–}0{,}6\,\text{V}$**; pro získání vyššího napětí a výkonu se články řadí sérioparalelně do fotovoltaických panelů.

---

## Optočlen (optokapler)

**Optočlen** je integrovaná součástka, která v jednom neprůhledném pouzdru spojuje **zdroj záření** (nejčastěji infračervenou LED) a **detektor záření** (fototranzistor, fotodiodu, fototriak nebo fototyristor), oddělené průhledným elektrickým izolantem (vzduchová mezera, průhledná pryskyřice, sklo).

- **Funkce:** Přenos elektrického signálu (analogového i digitálního) mezi dvěma obvody pomocí světla za současného dokonalého **galvanického (elektrického) oddělení** (izolační pevnost typicky $2{,}5\text{–}5\,\text{kV}$).
- **Klíčový parametr:** Proudový přenosový činitel **CTR** (*Current Transfer Ratio*, $\text{CTR} = \frac{I_C}{I_F} \cdot 100\,\%$).
- **Použití:**
  - bezpečnostní oddělení silové (síťové $230\,\text{V}$) a řídicí (nízkonapěťové mikrokontrolérové) části obvodu (např. zpětná vazba ve spínaných zdrojích, spínání triaků pomocí optotriaku MOC3021),
  - potlačení zemních smyček a přepětí na komunikačních rozhraních (průmyslové vstupy/výstupy PLC, MIDI).
