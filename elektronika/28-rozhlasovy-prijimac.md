# 28. Rozhlasový přijímač

> **Téma:** Přijímač s přímým zesílením a superheterodynový přijímač (blokové schéma, mezifrekvence, zrcadlový kmitočet), rozhlasová pásma, parametry přijímačů, RDS a digitální rozhlas (DAB).

**Rozhlasový přijímač** je elektronické zařízení, které ze směsi elektromagnetických vln zachycených anténou vybere signál požadované vysílací stanice, zesílí jej, demoduluje z něj původní nízkofrekvenční (zvukový) signál a po výkonovém zesílení jej přivede do reproduktoru nebo sluchátek.

---

## 1. Přijímač s přímým zesílením

U přijímače s přímým zesílením se přijímaný signál zesiluje a demoduluje přímo na svém původním vysokém kmitočtu (bez kmitočtové přeměny).

![Blokové schéma rozhlasového přijímače s přímým zesílením](obrazky/28-obr-01.png)

**Jednotlivé bloky přijímače:**
- **Anténa:** Zachytí elektromagnetické vlny; napětí indukované v anténě bývá velmi malé – řádově **několik desítek $\mu\text{V}$** (až jednotky mV u silných místních vysílačů).
- **V – Vstupní laděný obvod:** Vybírá signál požadované stanice a potlačuje ostatní kmitočty. Používá **paralelní rezonanční obvod LC** s proměnnou kapacitou (ladicím kondenzátorem nebo varikapem).
- **VFZ – Vysokofrekvenční zesilovač:** Zesiluje vybraný slabý VF signál přicházející ze vstupního obvodu na úroveň potřebnou pro spolehlivou činnost demodulátoru.
- **D – Demodulátor:** Oddělí nosnou vysokou frekvenci od nízkofrekvenčního (zvukového) signálu (pro AM typicky diodový obálkový detektor).
- **NFZ – Nízkofrekvenční zesilovač:** Výkonově zesílí získaný nízkofrekvenční signál pro buzení reproduktoru či sluchátek.

### Zpětnovazební přijímač (audion)
Pro zvýšení malé citlivosti a selektivity jednoduchého přímého přijímače se historicky zaváděla regulovatelná **kladná zpětná vazba** ve VF stupni (těsně pod mezí rozkmitání). Tím se výrazně zvýšilo zesílení i jakost $Q$ laděného obvodu.

**Nevýhody přijímače s přímým zesílením:**
- Při přelaďování v širokém pásmu se mění **selektivita i zesílení** (šířka pásma LC obvodu $B = f_0 / Q$ se s kmitočtem mění).
- Nutnost souběžně přelaďovat více stupňů VFZ najednou; při velkém zesílení na stejném kmitočtu má přijímač sklon k **samovolnému rozkmitání** (vazba z výstupu VFZ zpět na vstup).
- Proto se dnes v běžném rozhlase používá téměř výhradně **superheterodyn**.

---

## 2. Superheterodynový přijímač (superhet)

Chceme-li dosáhnout vysoké citlivosti, stálé selektivity v celém ladicím rozsahu a snadného přelaďování na různé stanice, používá se princip **superheterodynu** (přijímače s kmitočtovou přeměnou na pevný mezifrekvenční kmitočet).

![Blokové schéma superheterodynového přijímače](obrazky/28-obr-02.png)

### Princip činnosti a jednotlivé bloky

1. **V – Vstupní obvod (případně VF předzesilovač):**
   - Laděný rezonanční obvod vybírá z antény hrubě kmitočet přijímané stanice $f_s$ (na schématu $f_{nm}$) a především **potlačuje zrcadlový kmitočet**.
   - U citlivých a VKV přijímačů následuje nízkošumový VF předzesilovač (zlepšuje odstup signálu od šumu a brání pronikání signálu místního oscilátoru zpět do antény).
2. **SM + O – Měnič kmitočtu (směšovač a místní oscilátor):**
   - Tvoří jej **laditelný místní oscilátor (O)** o kmitočtu $f_o$ a nelineární (nebo násobící) **směšovač (SM)**.
   - Vstupní obvod a oscilátorový obvod se přelaďují **souběžně** (mechanicky tandemovým kondenzátorem nebo elektronicky varikapy řízenými syntézou PLL) tak, aby jejich kmitočty udržovaly stálý rozdíl rovný **mezifrekvenci $f_{mf}$**:
     $$f_o = f_s + f_{mf} \qquad (\text{horní směšování, nejběžnější}) \qquad \text{nebo} \qquad f_o = f_s - f_{mf}$$
   - Směšováním vznikají součtové a rozdílové složky $f_o \pm f_s$; následující filtr vybere právě konstantní rozdílový kmitočet:
     $$f_{mf} = |f_o - f_s| = \text{konst.}$$
3. **MFZ – Mezifrekvenční zesilovač:**
   - Zesiluje signál na **jediném pevném kmitočtu $f_{mf}$**, nezávisle na tom, jakou stanici právě posloucháme!
   - Obsahuje pevně naladěné pásmové propusti (keramické filtry, LC pásmové filtry, krystalové nebo SAW filtry), které zajišťují **hlavní zesílení i vysokou a konstantní selektivitu** celého přijímače.
   - **Normalizované mezifrekvence:**
     - pro **AM přijímače** (DV, SV, KV): **$f_{mf} = 455\text{ kHz}$** (dříve v Evropě též $465\text{ kHz}$ nebo $468\text{ kHz}$),
     - pro **FM přijímače** (VKV): **$f_{mf} = 10{,}7\text{ MHz}$**.
   - *(U FM přijímačů je součástí konce MFZ také **omezovač amplitudy**, který ořezává amplitudové rušení.)*
4. **D – Demodulátor:**
   - Z mezifrekvenčního signálu získá původní nízkofrekvenční signál (pro AM diodový detektor, pro FM poměrový/kvadraturní/PLL detektor + stereodekodér pro rozdělení kanálů L a P).
5. **AVC / AGC (Automatické vyrovnávání citlivosti / Automatic Gain Control):**
   - Ze stejnosměrné složky za AM demodulátorem (úměrné síle přijímané stanice) se získá řídicí napětí, které se přes dolní propust přivádí zpět do **MFZ a VFZ**.
   - Při silném signálu automaticky sníží zesílení (zabrání přebuzení a zkreslení), při slabém signálu zesílení zvýší $\Rightarrow$ hlasitost při přelaďování mezi blízkými a vzdálenými stanicemi zůstává přibližně stejná a kompenzují se úniky signálu (*fading*).
6. **NFZ – Nízkofrekvenční zesilovač:**
   - Zesiluje demodulovaný zvukový signál (včetně regulace hlasitosti a tónových korekcí) a budí reproduktory.

### Zrcadlový kmitočet ($f_z$)

Nevýhodou superheterodynu je existence tzv. **zrcadlového kmitočtu**. Protože směšovač vytváří rozdílový kmitočet $f_{mf} = |f_o - f_s|$, projde do MFZ kromě žádaného signálu $f_s = f_o - f_{mf}$ také rušivý signál ležící symetricky na druhé straně od $f_o$:

$$f_z = f_o + f_{mf} = f_s + 2 \cdot f_{mf} \qquad (\text{pro horní směšování } f_o = f_s + f_{mf})$$

*Příklad:* Naladíme-li FM stanici $f_s = 90{,}0\text{ MHz}$ při $f_{mf} = 10{,}7\text{ MHz}$, oscilátor kmitá na $f_o = 100{,}7\text{ MHz}$. Zrcadlový kmitočet leží na $f_z = 90{,}0 + 2 \cdot 10{,}7 = 111{,}4\text{ MHz}$ (proč je zvolena vysoká $f_{mf} = 10{,}7\text{ MHz}$: aby zrcadlový kmitočet spadl mimo pásmo VKV a vstupní obvod jej snadno potlačil).

**Potlačení zrcadlového kmitočtu:** zajišťuje výhradně selektivita **vstupního laděného obvodu** a VF předzesilovače *před směšovačem* (za směšovačem už zrcadlový signál leží přímo na $f_{mf}$ a nelze jej oddělit). U profesionálních komunikačních přijímačů se používá **dvojí (příp. trojí) směšování** (první $f_{mf1}$ velmi vysoká kvůli zrcadlu, druhá $f_{mf2}$ nízká kvůli ostré selektivitě).

---

## 3. Rozhlasová pásma a šířky kanálů

| Druh vysílání | Pásma | Kmitočtový rozsah | Šířka pásma / kanálová rozteč | Mezifrekvence $f_{mf}$ |
| :--- | :--- | :--- | :--- | :--- |
| **AM rozhlas** | DV (dlouhé vlny) | $148{,}5\text{–}283{,}5\text{ kHz}$ | **$9\text{ kHz}$** | $455\text{ kHz}$ |
| **AM rozhlas** | SV (střední vlny) | $526{,}5\text{–}1606{,}5\text{ kHz}$ | **$9\text{ kHz}$** (v Evropě) | $455\text{ kHz}$ |
| **AM rozhlas** | KV (krátké vlny) | $3\text{–}30\text{ MHz}$ (vyhrazené úseky) | **$5\text{–}9\text{ kHz}$** | $455\text{ kHz}$ |
| **FM rozhlas** | VKV II (CCIR) | $87{,}5\text{–}108\text{ MHz}$ | **cca $200\text{–}240\text{ kHz}$** | $10{,}7\text{ MHz}$ |

---

## 4. Základní vlastnosti (parametry) rozhlasového přijímače

- **Citlivost:** Schopnost přijímat slabé signály. Udává se jako nejmenší vstupní napětí na anténních svorkách (v $\mu\text{V}$), při kterém přijímač dosáhne předepsaného výstupního výkonu a odstupu signálu od šumu (typicky $20\text{–}26\text{ dB}$). Kvalitní FM přijímače mají citlivost kolem $1\text{–}3\,\mu\text{V}$.
- **Selektivita (výběrovost):** Schopnost oddělit požadovanou stanici od blízkých silných stanic na sousedních kanálech. Rozlišuje se:
  - *selektivita proti sousednímu kanálu* (určena především filtry v MFZ, udává se v dB),
  - *potlačení zrcadlového příjmu* (určeno vstupními obvody před směšovačem).
- **Dynamika (odolnost proti přebuzení / velkým signálům):** Rozsah vstupních napětí (v dB) od nejmenšího přijatelného signálu (daného šumem) po největší signál, který ještě nezpůsobí nelineární zkreslení, křížovou modulaci nebo zahlcení směšovače.
- **Kmitočtová stabilita naladění:** Schopnost udržet přesné naladění stanice v čase a při změnách teploty. V moderních přijímačích ji zajišťuje **krystalem řízená kmitočtová syntéza s fázovým závěsem (PLL)** (digitální ladění s přesností na kroky $50\text{ kHz}$ či $100\text{ kHz}$).
- **Věrnost reprodukce:** Přenášené akustické pásmo (u FM až $30\text{ Hz}\text{–}15\text{ kHz}$), malé harmonické zkreslení a dobrý přeslech mezi stereofonními kanály.

---

## 5. Doplňkové služby a digitální rozhlas

### RDS (Radio Data System)
Systém přenosu doplňkových digitálních informací v klasickém analogovém VKV FM vysílání. Digitální data rychlostí $1187{,}5\text{ bit/s}$ modulují (BPSK) pomocnou podnosnou **$57\text{ kHz}$** (trojnásobek $19\text{ kHz}$ pilotního kmitočtu sterea), tedy nad slyšitelným pásmem.
- **PS (Program Service):** krátký 8znakový název stanice na displeji.
- **AF (Alternative Frequencies):** seznam alternativních vysílačů téže stanice – autorádio se během jízdy samo přeladí na silnější vysílač.
- **TP / TA (Traffic Program / Announcement):** dopravní hlášení (automaticky přeruší CD/MP3 a zesílí hlášení).
- **RT (Radio Text):** delší textové zprávy (název skladby, interpret, zprávy).
- **CT (Clock Time):** přesný čas a datum.

### Digitální rozhlas (DAB / DAB+)
**DAB** (*Digital Audio Broadcasting*) nahrazuje analogovou modulaci digitálním přenosem v pásmu III ($174\text{–}230\text{ MHz}$) a L-pásmu ($1{,}45\text{ GHz}$):
- Využívá odolnou vícenosnou modulaci **COFDM** (odolnou vůči vícecestnému šíření a odrazům, vhodnou pro mobilní příjem v jednofrekvenčních sítích SFN).
- Jeden rádiový multiplex (šířka $1{,}536\text{ MHz}$) přenáší současně 10–20 rozhlasových stanic v CD kvalitě bez šumu a praskání (kodek MPEG-1 Layer II u DAB, modernější **HE-AAC / AAC+** u **DAB+**).
- Umožňuje kromě zvuku přenášet i textové informace, obrázky (*Slideshow*) a dopravní data.
