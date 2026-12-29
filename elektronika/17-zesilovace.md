# 17. Zesilovače

> **Téma:** Rozdělení elektronických zesilovačů, jejich základní parametry (zesílení, vstupní a výstupní impedance, kmitočtová charakteristika, výkon, účinnost), druhy zkreslení a odstup signálu od šumu (SNR).

**Zesilovač** je elektronické zařízení, které zesiluje slabý vstupní elektrický signál (např. z mikrofonu, antény nebo snímače) na větší výkonovou, napěťovou nebo proudovou úroveň potřebnou pro další zpracování nebo pro buzení koncového měniče (např. reproduktoru). Zesílení signálu je umožněno tím, že aktivní prvek (tranzistor, elektronka, operační zesilovač) řídí slabým vstupním signálem odběr energie z pomocného **stejnosměrného napájecího zdroje**.

Zesilovací stupeň má dvě vstupní svorky a dvě výstupní svorky – chová se tedy jako aktivní **čtyřpól (dvojbran)**.

![Blokové schéma zesilovacího stupně jako aktivního dvojbranu](obrazky/17-obr-01.png)

Pro výkonovou bilanci zesilovače platí:

$$
P_- = P_\sim + P_v
$$

kde $P_-$ je příkon odebíraný ze stejnosměrného napájecího zdroje, $P_\sim$ je užitečný střídavý výkon dodaný do zátěže $R_L$ a $P_v$ je ztrátový výkon přeměněný v teplo.

---

## 1. Rozdělení zesilovačů

### Podle zesilované veličiny
- **Napěťové zesilovače:** prioritou je vysoké napěťové zesílení $A_u$ (předzesilovače, měřicí zesilovače).
- **Proudové zesilovače:** prioritou je vysoké proudové zesílení $A_i$ (při $A_u \approx 1$, např. emitorový sledovač pro impedanční přizpůsobení).
- **Výkonové (koncové) zesilovače:** dodávají do zátěže velký elektrický výkon (např. koncové audio zesilovače pro reproduktory, vysílací stupně). Udává se u nich **jmenovitý (sinusový) výkon** dosažený při plném vybuzení sinusovým signálem na jmenovité zátěži při zaručeném činiteli zkreslení.

### Podle fázového posunu mezi vstupem a výstupem
- **Neinvertující zesilovač:** fázový posun je $0^\circ$ (výstupní signál je ve fázi se vstupním).
- **Invertující zesilovač:** fázový posun je $180^\circ$ (výstupní signál má opačnou fázi než vstupní, např. zapojení se společným emitorem).

### Podle kmitočtového pásma a šířky pásma
- **Stejnosměrné zesilovače:** zesilují signály již od $0\text{ Hz}$ (přímá galvanická vazba).
- **Nízkofrekvenční (NF) zesilovače:** pro akustické pásmo cca $20\text{ Hz}$ až $20\text{ kHz}$.
- **Vysokofrekvenční (VF) a mezifrekvenční (MF) zesilovače:** kmitočty nad $100\text{ kHz}$ až do řádu GHz.
- **Úzkopásmové (selektivní) zesilovače:** zesilují jen úzké pásmo kolem zvoleného kmitočtu (používají rezonanční obvody).
- **Širokopásmové (impulzní, video) zesilovače:** zesilují velmi široké pásmo kmitočtů (od jednotek Hz až po desítky MHz).

### Podle typu zpracovávaného signálu
- **Analogové (spojité)** zesilovače – zesilují spojitý signál co nejvěrněji.
- **Impulzní / spínané** zesilovače – zpracovávají impulzní signály nebo využívají PWM (třída D).

### Podle pracovní třídy (třídy provozu)

| Třída | Poloha klidového pracovního bodu $Q$ | Úhel otevření $\theta$ (část periody) | Max. teoretická účinnost | Zkreslení | Typické použití |
| :---: | :--- | :---: | :---: | :--- | :--- |
| **A** | Uprostřed lineární části převodní charakteristiky | $360^\circ$ (celá perioda) | $25\,\%$ (odporová zátěž), $50\,\%$ (transformátor) | Minimální (nejvěrnější) | Předzesilovače, malé signály, highend Hi-Fi |
| **B** | Na prahu otevření tranzistoru ($I_{C0} = 0$) | $180^\circ$ (jedna půlvlna) | $78{,}5\,\%$ ($\pi/4$) | Přechodové zkreslení při průchodu nulou | Dvojčinné koncové stupně (spíše ve třídě AB) |
| **AB** | Mírně nad prahem otevření (malý klidový proud) | $180^\circ < \theta < 360^\circ$ | $50$–$70\,\%$ | Velmi malé (odstraněno přechodové zkreslení) | Nejběžnější lineární koncové NF zesilovače |
| **C** | Hluboko v závěrné oblasti ($I_{C0} = 0$) | $< 180^\circ$ (krátké proudové impulzy) | až $85$–$90\,\%$ | Velké (obnovuje se rezonančním obvodem) | VF výkonové stupně vysílačů s LC zátěží |
| **D** | Spínací režim (PWM – tranzistor jen sepnut/rozepnut) | Spínaný provoz | $90$–$95\,\%$ | Nízké (po LC výstupním filtru) | Moderní výkonové audio zesilovače, subwoofery, mobilní zařízení |

---

## 2. Základní parametry zesilovačů

### Zesílení a útlum (zesilovací činitel a zisk v dB)
Má-li signál po průchodu čtyřpólem stejný tvar a větší výkon, mluvíme o **zesílení**; pokud se výkon zmenší, jde o **útlum**.

Podíl výstupní a vstupní veličiny se nazývá **zesilovací činitel** ($A$, v některé literatuře také $V = S_2 / S_1$). Převrácený podíl vstupní a výstupní veličiny je **činitel útlumu** ($D = S_1 / S_2 = 1/V$). Rozlišujeme:

$$
A_u = \frac{U_2}{U_1}, \qquad A_i = \frac{I_2}{I_1}, \qquad A_p = \frac{P_2}{P_1} = A_u \cdot A_i
$$

V praxi se zesílení (zisk $G$) a útlum ($A_{\text{dB}} = -G$) vyjadřují v logaritmických jednotkách – **decibelech (dB)**, protože u vícestupňových zesilovačů se jednotlivé zisky (nebo poklesy) v dB jednoduše **sčítají** ($G_{\text{celk}} = G_1 + G_2 + \dots$):

- **Výkonový zisk:**
  $$
  G_p = 10 \cdot \log\frac{P_2}{P_1}\;[\text{dB}] \qquad \left(\text{útlum: } A = 10 \cdot \log\frac{P_1}{P_2}\;[\text{dB}]\right)
  $$
- **Napěťový a proudový zisk** (platí přesně při rovnosti vstupní a výstupní impedance $R_1 = R_2$, používá se však běžně i obecně):
  $$
  G_u = 20 \cdot \log\frac{U_2}{U_1}\;[\text{dB}], \qquad G_i = 20 \cdot \log\frac{I_2}{I_1}\;[\text{dB}]
  $$

### Vstupní a výstupní odpor (impedance)
- **Vstupní odpor $R_{\text{vst}} = \frac{\Delta u_1}{\Delta i_1}$:** určuje, jak moc zesilovač zatěžuje zdroj signálu (u napěťových zesilovačů se požaduje co **největší** $R_{\text{vst}}$).
- **Výstupní odpor $R_{\text{výst}} = \frac{\Delta u_2}{\Delta i_2}$:** určuje „tvrdost“ výstupu vůči zátěži (u napěťových a výkonových NF zesilovačů se požaduje co **nejmenší** $R_{\text{výst}}$, u výkonových VF přenosů se volí impedanční přizpůsobení $R_{\text{výst}} = R_z$).

### Kmitočtová (přenosová) a fázová charakteristika, šířka pásma
Ideální zesilovač by zesiloval signál všech kmitočtů stejně a bez fázového posunu, bez ohledu na strmost hran. Vzhledem k vazebním a blokovacím kondenzátorům (omezují nízké kmitočty) a parazitním kapacitám a indukčnostem polovodičů i montáže (omezují vysoké kmitočty) to v praxi není možné.

**Kmitočtová (amplitudová) charakteristika** vyjadřuje závislost zesílení na kmitočtu $f$ (obvykle v logaritmickém měřítku). **Šířka přenášeného pásma $B$** je určena rozdílem **horního mezního kmitočtu $f_h$** a **dolního mezního kmitočtu $f_d$**, na nichž výstupní napětí klesne na $\frac{1}{\sqrt{2}} \approx 70{,}7\,\%$ své maximální (střední) hodnoty – tedy **pokles o $3\text{ dB}$** (výkon klesne na polovinu):

$$
B = f_h - f_d
$$

![Přenosová (kmitočtová) charakteristika zesilovače a vztahy pro výpočet útlumu a zisku v decibelech](obrazky/17-obr-03.png)

Současně se zkoumá **fázová charakteristika** $\varphi(f)$, která ukazuje závislost fázového posunu mezi výstupním a vstupním signálem na kmitočtu.

---

## 3. Zkreslení zesíleného signálu

Každý reálný zesilovač mění do určité míry tvar vstupního signálu. Rozlišujeme **lineární** a **nelineární** zkreslení.

### Lineární zkreslení
Vzniká na lineárních reaktančních prvcích (kondenzátorech, cívkách) – nevytváří v signálu žádné nové kmitočty (harmonické složky). Sinusový signál jednoho kmitočtu zůstane stále sinusový (změní se jen jeho amplituda nebo fáze). Složený nesinusový signál se však zkreslí. Dělí se na:

1. **Útlumové (amplitudové / kmitočtové) zkreslení:** jednotlivé harmonické složky složeného signálu jsou zesíleny různou měrou (např. vyšší harmonické jsou utlumeny, viz obr. 3 níže). Výrazně deformuje tvar **obdélníkových impulzů**, jejichž Fourierův rozklad obsahuje velké množství vysokých harmonických – náběžné a sestupné hrany se zaoblují (viz obr. 4). Požadovaný horní mezní kmitočet $f_{ch}$ (resp. $f_h$) pro požadovanou dobu náběžné hrany $t_r$ (*rise time*) lze odhadnout ze vztahu:
   $$
   f_{ch} \ge \frac{1}{2 \cdot t_r} \qquad \left(\text{přesněji pro 10–90\,\% hranu RC stupně: } f_h \approx \frac{0{,}35}{t_r}\right)
   $$
2. **Fázové zkreslení:** vzniká, pokud různé kmitočtové složky procházejí zesilovačem s různým časovým zpožděním (fázový posun není přímo úměrný kmitočtu). Sinusový signál tvarově nezkreslí, pouze jej časově posune, avšak u složených a impulzních signálů mění výsledný tvar vlny.

![Útlumové zkreslení harmonického součtového signálu a obdélníkových impulzů](obrazky/17-obr-04.png)

### Nelineární zkreslení
Vzniká, pokud vztah mezi vstupním a výstupním signálem není lineární – příčinou je zakřivení převodních charakteristik polovodičových prvků (tranzistorů, diod), špatně zvolený pracovní bod nebo přebuzení zesilovače (oříznutí špiček – limitace). Na výstupu se pak při buzení čistou sinusovkou objevují **nové kmitočty** (vyšší harmonické složky, případně součtové a rozdílové kmitočty – tzv. **intermodulační zkreslení**).

![Vznik nelineárního zkreslení na zakřivené převodní charakteristice tranzistoru](obrazky/17-obr-05.png)

![Skládání základní a vyšších (2. a 3.) harmonických složek do výsledného zkresleného signálu](obrazky/17-obr-06.png)

Kvalitu věrnosti přenosu vyjadřuje **činitel harmonického zkreslení $d$** (značeno také $k$ nebo **THD** – *Total Harmonic Distortion*), definovaný jako poměr efektivní hodnoty vyšších harmonických složek k celkové efektivní hodnotě signálu:

$$
d = \frac{\sqrt{U_{2f}^2 + U_{3f}^2 + U_{4f}^2 + \dots}}{\sqrt{U_{1f}^2 + U_{2f}^2 + U_{3f}^2 + U_{4f}^2 + \dots}} \cdot 100\,\%
$$

kde $U_{1f}$ je napětí základní harmonické složky a $U_{2f}, U_{3f}, \dots$ jsou napětí druhé, třetí a dalších harmonických složek. Při přenosu a zesilování zvuku v normě **Hi-Fi** (*High Fidelity* – vysoká věrnost) musí být činitel zkreslení menší než **$1\,\%$** (u moderních zesilovačů bývá pod $0{,}05\,\%$).

---

## 4. Šum a odstup signál/šum (SNR)

V každém elektronickém obvodu vznikají náhodné rušivé napěťové fluktuace – **vlastní šum**, který omezuje nejmenší zesílitelný signál:
- **Tepelný (Johnsonův–Nyquistův) šum:** způsoben chaotickým tepelným pohybem elektronů v rezistorech ($U_{\check{s}} = \sqrt{4 k_B T R B}$).
- **Výstřelový (Schottkyho) šum:** způsoben diskrétním průchodem jednotlivých nosičů náboje přes PN přechod.
- **Blikavý ($1/f$) šum:** projevuje se zejména na nízkých kmitočtech.

Kvalitu zesilovače z hlediska šumu popisují:
- **Odstup signál/šum (SNR – *Signal-to-Noise Ratio*):** poměr užitečného signálu a šumu v decibelech (pro Hi-Fi se požaduje alespoň $60$ až $90\text{ dB}$):
  $$
  \mathrm{SNR} = 10 \cdot \log\frac{P_s}{P_{\check{s}}} = 20 \cdot \log\frac{U_s}{U_{\check{s}}}\;[\text{dB}]
  $$
- **Činitel šumu $F$** (resp. šumové číslo $NF = 10\log F$ v dB): vyjadřuje, kolikrát zesilovač zhorší poměr signál/šum na výstupu oproti vstupu ($F = \frac{\mathrm{SNR}_{\text{vst}}}{\mathrm{SNR}_{\text{výst}}} \ge 1$).
