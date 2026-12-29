# 8. Elektrický proud v plynech a ve vakuu

> **Téma:** Vedení elektrického proudu ve vakuu, druhy emise elektronů, vakuové elektronky (dioda, trioda, tetroda, pentoda), elektrické výboje v plynech a jejich využití.

> Emise elektronů, vakuové elektronky (dioda, trioda, tetroda, pentoda), nesamostatný a samostatný výboj v plynech.

## Vedení elektrického proudu ve vakuu

Vakuum (vyčerpaný prostor) neobsahuje žádné volné nosiče elektrického náboje, je tedy samo o sobě dokonalým izolantem. Aby mohl ve vakuu protékat elektrický proud, musí být splněny dvě podmínky:
1. Musí existovat zdroj volných elektronů – elektrony se musí uvolnit z povrchu pevného materiálu (katody) procesem zvaným **emise elektronů**.
2. Mezi elektrodami (katodou a anodou) musí být vytvořeno **elektrostatické pole**, které uvolněné elektrony urychluje směrem ke kladně nabité anodě.

---

## Emise elektronů

Aby volný elektron mohl opustit povrch vodiče (kovu) a vystoupit do vakua, musí překonat přitažlivé síly kladných iontů mřížky (tzv. **zrcadlovou sílu**) a povrchovou potenciálovou bariéru. Musí mu být dodána minimální energie zvaná **výstupní práce $W_v$**, která se obvykle udává v elektronvoltech ($\text{eV}$, kde $1\,\text{eV} \approx 1{,}602 \cdot 10^{-19}\,\text{J}$). Elektrony s rychlostí kolmou k povrchu větší než $v_{\min}$ ($W_k = \frac{1}{2} m_e v_{\min}^2 \ge W_v$) překonají zrcadlovou sílu a opustí vodič.

Podle druhu dodávané energie rozlišujeme čtyři základní druhy emise:

1. **Tepelná emise (termoemise):**
   - Využívá se u vakuových elektronek, obrazovek a výbojek.
   - Elektrony získávají potřebnou energii zahříváním kovové elektrody – **katody** (přímo žhavené průchodem proudu, nebo nepřímo žhavené samostatným žhavicím vláknem).
   - Množství emitovaných elektronů (emisní proud) exponenciálně závisí na teplotě katody a na výstupní práci materiálu (pro snížení výstupní práce se používají wolframové, thoriované nebo oxidové katody s vrstvou $\text{BaO}$, $\text{SrO}$).
2. **Světelná emise (fotoemise – vnější fotoelektrický jev):**
   - Používá se u vakuových fotonek, fotonásobičů a snímacích elektronek.
   - Elektrony získávají kinetickou energii pohlcením fotonů světelného záření dopadajícího na **fotokatodu** z vhodného materiálu s malou výstupní prací (např. cesium). Podmínkou je dostatečná frekvence světla ($h \cdot f \ge W_v$).
3. **Sekundární emise:**
   - Nastává, dopadají-li rychlé elektrony nebo jiné částice na povrch pevného materiálu.
   - Nárazem těchto dopadajících částic, které tvoří tzv. **primární proud $I_P$**, předají svou kinetickou energii elektronům v povrchové vrstvě látky a vyrážejí je z povrchu atomů. Některé z nich mají složku rychlosti kolmou k povrchu dostatečně velkou na to, aby překonaly výstupní práci a opustily materiál jako **sekundární elektrony** (tvořící sekundární proud $I_S$).
   - Poměr $\delta = I_S / I_P$ se nazývá **činitel sekundární emise**. Jev je užitečný ve **fotonásobičích** (zesílení slabých světelných signálů), naopak nežádoucí je např. u tetrod (dynatronový efekt).
4. **Vlastní emise (autoemise / studená emise):**
   - Dochází k ní působením extrémně silných elektrických polí ($E > 10^8\,\text{V/m}$), např. na ostrých hrotech elektrod, která snižují potenciálovou bariéru a umožňují vytrhávání elektronů z povrchu studeného kovu (kvantovým tunelováním).
   - Emisní proud prudce roste s intenzitou elektrického pole (v základním přiblížení úměrně druhé mocnině intenzity pole a exponenciálnímu členu dle Fowler–Nordheimova zákona). Využívá se např. v elektronových mikroskopech nebo rentgenkách.

---

## Vakuové elektronky

**Elektronky** jsou aktivní součástky tvořené soustavou elektrod uzavřených ve skleněné nebo kovokeramické vyčerpané baňce (vysoké vakuum). Podle počtu elektrod (bez žhavicího vlákna) se dělí na diody, triody, tetrody, pentody atd.

### Vakuová dioda (2 elektrody: A, K)
Je tvořena žhavenou **katodou (K)** a **anodou (A)** ve vyčerpané baňce.
- Po nažhavení katoda emituje elektrony, které kolem ní vytvářejí záporný **prostorový náboj** (oblak elektronů).
- **Náběhový proud:** Některé nejrychlejší elektrony dopadnou na anodu i při $U_{AK} = 0$ (nebo mírně záporném napětí), čímž vzniká malý náběhový proud.
- **Propustný směr ($U_{AK} > 0$):** Kladná anoda přitahuje elektrony, anodový proud $I_A$ roste s anodovým napětím podle Child–Langmuirova zákona ($I_A \propto U_{AK}^{3/2}$).
- **Oblast nasyceného proudu:** Při vysokém $U_{AK}$ dopadnou na anodu všechny elektrony, které je katoda při dané teplotě schopna emitovat – proud $I_A$ se již dále nezvětšuje.
- **Závěrný směr ($U_{AK} < 0$):** Záporná anoda elektrony odpuzuje, proud neprochází. Dioda tak slouží jako **usměrňovač** a detektor.

![Voltampérová charakteristika a schematická značka vakuové diody](obrazky/08-obr-01.png)

### Vakuová trioda (3 elektrody: A, K, G)
Kromě anody a katody obsahuje ještě **řídicí mřížku (G)** ve tvaru jemné síťky nebo šroubovice z tenkého drátu, umístěnou blízko katody mezi katodou a anodou.
- Protože je mřížka velmi blízko katodě, ovlivňuje její elektrické pole prostorový náboj mnohem silněji než pole anody.
- Připojením **záporného napětí $U_{GK} < 0$** proti katodě mřížka odpuzuje elektrony zpět ke katodě a zmenšuje (přiškrcuje) anodový proud $I_A$. Malou změnou napětí $U_{GK}$ (bez odběru mřížkového proudu!) lze tedy řídit velké změny anodového proudu a napětí $\Rightarrow$ **zesilování signálu**.

![Anodové (výstupní) a převodní charakteristiky vakuové triody se schematickou značkou](obrazky/08-obr-02.png)

#### Základní parametry triody
1. **Strmost $S$** – jak silně mřížkové napětí mění anodový proud:
   $$S = \left.\frac{\Delta I_A}{\Delta U_{GK}}\right|_{U_{AK}=\text{konst.}} \quad [\text{mA/V}]$$
2. **Vnitřní (diferenciální) odpor $R_i$:**
   $$R_i = \left.\frac{\Delta U_{AK}}{\Delta I_A}\right|_{U_{GK}=\text{konst.}} \quad [\Omega]$$
3. **Zesilovací činitel $\mu$** – udává, kolikrát účinněji působí napětí na mřížce než napětí na anodě:
   $$\mu = \left.-\frac{\Delta U_{AK}}{\Delta U_{GK}}\right|_{I_A=\text{konst.}}$$
Tyto tři parametry spojuje **Barkhausenova rovnice**:
$$\mu = S \cdot R_i$$

*Nevýhoda triody:* poměrně velká parazitní kapacita mezi anodou a řídicí mřížkou ($C_{AG}$), která způsobuje nežádoucí zpětnou vazbu a rozkmitání při vysokých kmitočtech.

### Vakuová tetroda (4 elektrody: A, K, G1, G2)
Vznikne vložením druhé mřížky – **stínicí mřížky ($G_2$)** – mezi řídicí mřížku $G_1$ a anodu A. Používala se např. jako vysílací elektronka.
- Stínicí mřížka $G_2$ se připojuje na kladné napětí (obvykle o něco nižší než anodové) a pro střídavý signál je uzemněna přes kondenzátor.
- **Výhody:** výrazně zmenšuje parazitní kapacitu $C_{AG_1}$ (umožňuje práci na vysokých kmitočtech) a zvětšuje vnitřní odpor i zesilovací činitel.
- **Nevýhoda – dynatronový efekt (jev):** Při anodovém napětí $U_{AK}$ nižším než napětí stínicí mřížky $U_{G_2K}$ dopadají primární elektrony na anodu a vyrážejí z ní **sekundární elektrony**. Protože má $G_2$ vyšší potenciál než anoda, odsává tyto sekundární elektrony k sobě. Výsledkem je **pokles anodového proudu** v části charakteristiky (oblast záporného diferenciálního odporu – tzv. dynatronová proláklina na Obr. 151), což způsobuje velké zkreslení zesilovaného signálu.

![Anodové charakteristiky a schematická značka vakuové tetrody s patrným dynatronovým jevem](obrazky/08-obr-03.png)

### Vakuová pentoda (5 elektrod: A, K, G1, G2, G3)
Vznikne vložením třetí mřížky – **hradicí (brzdicí) mřížky ($G_3$)** – mezi stínicí mřížku $G_2$ a anodu A.
- Hradicí mřížka $G_3$ má řídké vinutí a je uvnitř elektronky (nebo vně) spojena přímo s **katodou** (nulový potenciál).
- **Funkce $G_3$:** Rychlé primární elektrony proletí řídkou mřížkou $G_3$ bez potíží až na anodu, ale pomalé **sekundární elektrony** vyražené z anody jsou zápornějším polem $G_3$ odpuzeny zpět na anodu a nemohou se dostat na $G_2$.
- **Výsledek:** Dynatronový jev je zcela odstraněn, pentoda má velký zesilovací činitel, velký vnitřní odpor, malé parazitní kapacity a velkou účinnost (široké využití v NF výkonových zesilovačích – např. EL34, EL84 – i ve VF stupních).

---

## Elektrický proud v plynech (elektrické výboje)

Za běžných podmínek jsou plyny dobrými izolanty, protože se skládají z elektricky neutrálních atomů a molekul. K tomu, aby plyn vedl proud, musí dojít k jeho **ionizaci** – vzniku volných elektronů a kladných iontů (příp. záporných iontů). Opačným dějem je **rekombinace**.

### Nesamostatný a samostatný výboj
1. **Nesamostatný výboj:**
   - Probíhá pouze tehdy, působí-li vnější **ionizátor** (UV záření, rentgenové/radioaktivní záření, vysoká teplota – plamen). Po vypnutí ionizátoru výboj okamžitě zaniká.
   - Při malém napětí platí Ohmův zákon; při dalším zvýšení napětí nastává **nasycený proud** (všechny ionty vytvořené ionizátorem za sekundu dorazí na elektrody dříve, než stačí zrekombinovat).
2. **Nárazová ionizace a přechod k samostatnému výboji:**
   - Při dalším zvýšení napětí získají volné elektrony mezi srážkami dostatečnou kinetickou energii k tomu, aby při nárazu do neutrálních atomů plynu vyrazily další elektrony (**nárazová ionizace** $\Rightarrow$ elektronová lavina). Kladné ionty dopadající na katodu navíc vyrážejí sekundární elektrony.
   - Jakmile je napětí rovno **zápalnému napětí $U_z$**, začne plyn produkovat nové nosiče sám – výboj pokračuje i po odstranění vnějšího ionizátoru a stává se **samostatným výbojem**.

### Přehled VA charakteristiky výboje v plynech
Se vzrůstajícím proudem prochází výboj charakteristickými oblastmi:
1. **Oblast nesamostatného výboje** (lineární část $\rightarrow$ nasycený proud $\rightarrow$ Townsendův temný výboj s nárazovou ionizací až po zápalné napětí $U_z$).
2. **Doutnavý výboj** (po zapálení napětí klesne na nižší hořící napětí, proudy $\mu\text{A}$ až desítky $\text{mA}$; normální doutnavý výboj má téměř konstantní napětí – dříve využíváno ve stabilizačních doutnavkách).
3. **Obloukový výboj** (při velkých proudech se katoda rozžhaví na vysokou teplotu, nastává silná tepelná emise, napětí klesá na desítky voltů a proud prudce roste – klesající VA charakteristika se záporným diferenciálním odporem $\Rightarrow$ nutno omezovat proud tlumivkou nebo rezistorem).

---

## Druhy samostatných výbojů

### Samostatný výboj za normálního (atmosférického) tlaku

- **Obloukový výboj:**
  - Vzniká při velkých proudech a nižším napětí (typicky $U_{\min} \approx 40\text{–}60\,\text{V}$, $I > 10\,\text{A}$), často oddálením dotýkajících se elektrod.
  - Vyznačuje se velmi vysokou teplotou plazmatu ($3000\text{–}6000\,^\circ\text{C}$) a intenzivním světlem (silná tepelná emise z katody).
  - **Využití:** elektrické svařování, obloukové tavicí pece, výkonné obloukové a rtuťové/xenonové výbojky (reflektory, projektory).
- **Jiskrový výboj:**
  - Krátkodobý, nárazový samostatný výboj vznikající při velmi vysoké intenzitě elektrického pole (ve vzduchu cca $3\,\text{kV/mm}$). Doprovází jej jasný záblesk a zvukový efekt (zahřátí a prudká expanze vzduchu).
  - **Výskyt a využití:** atmosférický **blesk**, jiskření na kontaktech a u kondenzátorů, zapalovací svíčky spalovacích motorů, elektroerozivní obrábění.
- **Koróna (trsový výboj):**
  - Přirozený neúplný samostatný výboj, který vzniká v nehomogenním elektrickém poli v okolí vodičů o malém poloměru křivosti (hroty, tenké dráty vedení velmi vysokého napětí). Záleží na velikosti napětí, rozměrech a tvaru vodiče i na vlhkosti vzduchu.
  - Projevuje se fialovým světélkováním, syčením a tvorbou ozonu. Na vedeních VVN způsobuje energetické ztráty a rádiové rušení; užitečně se využívá v elektrostatických odlučovačích popílku a kopírkách/laserových tiskárnách.

### Samostatný výboj za sníženého tlaku

Ve zředěném plynu (tlak řádově desítky až stovky $\text{Pa}$) je střední volná dráha elektronů podstatně delší, takže elektrony získají mezi srážkami větší energii a k zapálení výboje stačí mnohem nižší napětí.

- **Doutnavý výboj:**
  - Má nejširší technické využití ze všech výbojů v plynech.
  - Podle délky výbojové trubice a převažující svítící oblasti rozlišujeme:
    - **krátká trubice** – využívá záření u katody (**katodový výboj / záporné doutnavé světlo**) $\Rightarrow$ **doutnavky** (signalizační kontrolky, zkoušečky fázového napětí, digitrony, stabilizátory napětí),
    - **dlouhá trubice** – většinu délky vyplňuje zářící **anodový (kladný) sloupec** $\Rightarrow$ **výbojové (neonové) reklamní trubice** a **zářivky** (rtuťová pára produkuje UV záření, které se na luminoforu na stěně trubice mění na viditelné světlo).
  - Barva světla závisí na druhu plnicího plynu (neon – oranžovočervená, argon – modrofialová, sodíkové páry – žlutá, rtuť – modrozelená + UV).
