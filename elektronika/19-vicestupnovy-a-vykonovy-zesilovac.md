# 19. Vícestupňový a výkonový (nízkofrekvenční) zesilovač

> [!NOTE]
> Otázka č. 19 v původním archivu maturitních otázek z roku 2010 chyběla. Téma **Vícestupňový a výkonový (nízkofrekvenční) zesilovač** bylo doplněno podle návaznosti osnov předmětu Elektronika (mezi otázkami *18. Jednostupňový tranzistorový zesilovač* a *20. Vysokofrekvenční zesilovač*).

Jednostupňový tranzistorový zesilovač často nestačí k dosažení požadovaného celkového zesílení, potřebného výstupního výkonu ani požadovaných vstupních a výstupních impedancí. Proto se jednotlivé zesilovací stupně řadí za sebe (**kaskádně**) do **vícestupňového zesilovače** (např. vstupní nízkošumový stupeň $\to$ napěťový budič $\to$ výkonový koncový stupeň).

---

## 1. Vícestupňový zesilovač a druhy vazeb mezi stupni

### Celkové zesílení a šířka pásma
U kaskády $n$ stupňů se celkový činitel zesílení rovná **součinu** zesílení jednotlivých stupňů (při započítání vzájemného zatěžování), v decibelech se zisky **sčítají**:

$$
A_{\text{celk}} = A_1 \cdot A_2 \cdots A_n, \qquad G_{\text{celk}} = G_1 + G_2 + \dots + G_n\;[\text{dB}]
$$

Při řazení více stupňů za sebe dochází k **zužování celkové šířky přenášeného pásma** (poklesy na okrajích pásma jednotlivých stupňů se sčítají). Pro $n$ shodných stupňů s mezními kmitočty $f_d$ a $f_h$ platí:

$$
f_{h,\text{celk}} = f_h \cdot \sqrt{2^{1/n} - 1}, \qquad f_{d,\text{celk}} = \frac{f_d}{\sqrt{2^{1/n} - 1}}
$$

### Druhy vazeb mezi zesilovacími stupni
Vazební člen přenáší užitečný signál z výstupu předchozího stupně na vstup následujícího stupně a řeší jejich stejnosměrné oddělení a impedanční přizpůsobení.

1. **Kapacitní (RC) vazba:** mezi kolektor předchozího a bázi následujícího stupně je zapojen vazební kondenzátor $C_v$. Stejnosměrné pracovní body stupňů jsou na sobě nezávislé, ale kondenzátor nepropustí stejnosměrnou složku a velmi nízké kmitočty (tvoří horní propust).
2. **Přímá (galvanická) vazba:** výstup jednoho stupně je připojen přímo na vstup dalšího stupně (bez kondenzátoru či transformátoru). Přenáší signály již od **$0\text{ Hz}$** (stejnosměrné zesilovače, operační zesilovače, moderní integrované obvody). Vyžaduje pečlivou tepelnou stabilizaci a často symetrické napájení ($\pm U_{CC}$), protože teplotní drift 1. stupně je zesilován všemi dalšími stupni.
3. **Transformátorová (indukční) vazba:** mezi stupně je zapojen vazební transformátor. Umožňuje dokonalé **impedanční přizpůsobení** (volbou převodu $p = N_1/N_2$ se transformuje impedance v poměru $p^2$) i galvanické oddělení. Nevýhodou jsou rozměry, cena, hmotnost a omezené kmitočtové pásmo (pro NF se dnes používá zřídka, uplatňuje se ve VF a elektronkových zesilovačích).
4. **Optická vazba (optočlen):** využívá LED diodu a fototranzistor/fotodiodu. Slouží k dokonalému **galvanickému oddělení** obvodů na různých potenciálech (např. měřicí technika, zpětná vazba ve spínaných zdrojích).

| Druh vazby | Přenáší DC ($0\text{ Hz}$) | Odděluje DC pracovní body | Impedanční přizpůsobení | Výhody / nevýhody |
| :--- | :---: | :---: | :---: | :--- |
| **RC (kapacitní)** | Ne | Ano | Ne | Levná, malá, jednoduchá; omezuje dolní kmitočet |
| **Přímá (galvanická)** | **Ano** | Ne | Ne | Vhodná pro IO a OZ, bez kondenzátorů; citlivá na teplotní drift |
| **Transformátorová** | Ne | Ano (i galvanicky) | **Ano** | Vysoká účinnost a přizpůsobení; velká, těžká, drahá |
| **Optická (optočlen)** | Ano | Ano (galvanické oddělení) | — | Vysoká izolační pevnost; omezená linearita a rychlost |

---

## 2. Diferenciální zesilovač a Darlingtonovo zapojení

### Diferenciální (rozdílový) zesilovač
Je klíčovým vstupním stupněm **operačních zesilovačů** i moderních výkonových NF zesilovačů. Tvoří jej symetrická dvojice shodných tranzistorů $T_1, T_2$ se spojenými emitory napájenými ze **zdroje konstantního proudu** $I_0$.

- **Rozdílový signál ($u_d = u_1 - u_2$):** rozdílové napětí se výrazně zesílí (**rozdílové zesílení $A_d$**), protože při zvýšení proudu jedním tranzistorem klesne o tutéž hodnotu proud druhým tranzistorem ($I_{E1} + I_{E2} = I_0 = \text{konst.}$).
- **Soufázový signál ($u_c = \frac{u_1 + u_2}{2}$):** napětí působící stejně na oba vstupy (např. rušení, síťový brum, teplotní drift obou tranzistorů) je silně potlačeno (**soufázové zesílení $A_c \ll 1$**), protože zdroj konstantního proudu nedovolí současnou změnu proudu obou větví.
- Kvalitu vyjadřuje **činitel potlačení soufázového signálu (CMRR – *Common-Mode Rejection Ratio*)**:
  $$
  \mathrm{CMRR} = 20 \cdot \log\left|\frac{A_d}{A_c}\right|\;[\text{dB}]
  $$

### Darlingtonovo zapojení
Spojení dvou tranzistorů téže polarity (NPN + NPN nebo PNP + PNP), kdy je emitor prvního (budicího) tranzistoru připojen přímo na bázi druhého (výkonového) tranzistoru a kolektory jsou spojeny dohromady.
- Výsledná dvojice se chová jako jediný „superbeta“ tranzistor s proudovým zesílením rovným přibližně **součinu** obou činitelů:
  $$
  h_{21E,\text{celk}} \approx h_{21E1} \cdot h_{21E2} \qquad (\text{řádově } 1\,000 \text{ až } 10\,000)
  $$
- Má velmi vysoký vstupní odpor a malý budicí proud, proto se používá ve výkonových stupních a stabilizátorech.
- **Nevýhody:** dvojnásobné prahové napětí báze–emitor ($U_{BE} \approx 1{,}4\text{ V}$), vyšší saturační napětí $U_{CE,\text{sat}}$ a pomalejší vypínání.

---

## 3. Výkonové (koncové) nízkofrekvenční zesilovače

Úkolem koncového stupně je dodat co největší elektrický výkon do zátěže s nízkou impedancí (např. reproduktor $4\,\Omega$ nebo $8\,\Omega$) při malé míře zkreslení a co nejvyšší účinnosti.

### Pracovní třídy výkonových zesilovačů
1. **Třída A:** jednočinný (příp. dvojčinný) stupeň s trvale velkým klidovým proudem. Má minimální zkreslení, ale velmi nízkou účinnost (max. $25\,\%$ s odporovou zátěží, $50\,\%$ s transformátorem) a silně hřeje i bez signálu.
2. **Třída B:** využívá **dvojčinný (push-pull) stupeň**, kde jeden tranzistor zesiluje kladnou půlvlnu a druhý zápornou půlvlnu signálu. Klidový proud je nulový $\implies$ vysoká účinnost (teoreticky až $78{,}5\,\%$), ale trpí **přechodovým zkreslením**.
3. **Třída AB:** nejrozšířenější řešení lineárních Hi-Fi a výkonových zesilovačů. Nastaví se malý klidový proud (desítky mA), čímž oba tranzistory mírně vedou v okolí průchodu nulou – přechodové zkreslení vymizí při zachování dobré účinnosti ($50$–$70\,\%$).
4. **Třída D (spínané / digitální zesilovače):** vstupní analogový signál se převede na **PWM** (pulsně šířkovou modulaci) o kmitočtu stovek kHz, výkonové MOSFETy pracují v čistě spínacím režimu (plně sepnuto / rozepnuto) a výstupní LC dolní propust rekonstruuje zesílený zvukový signál pro reproduktor. Dosahují účinnosti **$90$–$95\,\%$**, vyžadují jen minimální chlazení a dominují v přenosné elektronice, aktivních reprosoustavách a subwooferech.

---

## 4. Dvojčinný komplementární stupeň (Push-Pull) a přechodové zkreslení

Nejčastější zapojení koncového NF stupně používá **komplementární dvojici výkonových tranzistorů** (jeden **NPN** a jeden **PNP** se shodnými parametry) v zapojení emitorových sledovačů (SC) se symetrickým napájením $\pm U_{CC}$ (případně s nesymetrickým napájením a velkým výstupním vazebním kondenzátorem):

```
                +Ucc
                 │
               ┌─┴─┐
              ╱│ T1│ (NPN)
      ┌───────►│   │
      │       ╲└─┬─┘
      │          ├─── R_E1 ───┐
     D1         │             ├───► Výstup (reproduktor R_z)
  u_in──┤        │             │
     D2         │             │
      │          ├─── R_E2 ───┘
      │       ╱┌─┴─┐
      └───────►│ T2│ (PNP)
              ╲└─┬─┘
                 │
                -Ucc
```

### Princip činnosti
- V **kladné půlvlně** vstupního signálu se otevírá horní tranzistor $T_1$ (NPN) a dodává proud do reproduktoru z kladného zdroje $+U_{CC}$; tranzistor $T_2$ je uzavřen.
- V **záporné půlvlně** se otevírá dolní tranzistor $T_2$ (PNP) a odvádí proud z reproduktoru do záporného zdroje $-U_{CC}$; tranzistor $T_1$ je uzavřen.

### Přechodové zkreslení a jeho odstranění
Pokud by byly báze $T_1$ a $T_2$ spojeny přímo k sobě (čistá třída B), nevedl by žádný z tranzistorů v rozsahu vstupního napětí $-0{,}7\text{ V} < u_{\text{in}} < +0{,}7\text{ V}$ (prahové napětí přechodů $U_{BE}$). Výstupní signál by měl při každém průchodu nulou „schodek“ (pásmo necitlivosti), což způsobuje nepříjemné **přechodové zkreslení** (zejména u tichých pasáží zvuku).

**Odstranění (přechod do třídy AB):**
- Mezi báze obou tranzistorů se vloží předpětí cca $1{,}4\text{ V}$ pomocí **dvou sériově zapojených křemíkových diod** ($D_1, D_2$) nebo nastavitelného **násobiče $U_{BE}$** (pomocný tranzistor s odporovým děličem).
- Tím se oba koncové tranzistory trvale mírně pootevřou na malý klidový proud (cca $20$–$100\text{ mA}$), takže při průchodu signálu nulou plynule předávají vedení proudu jeden druhému.

---

## 5. Tepelná stabilizace a chlazení výkonových zesilovačů

Při velkém výkonu se koncové tranzistory silně zahřívají. Nárůst teploty snižuje jejich prahové napětí $U_{BE}$, což by bez stabilizace způsobilo lavinový nárůst klidového proudu až ke zničení tranzistorů.

### Tepelná stabilizace koncového stupně
1. **Tepelná vazba předpěťového prvku:** předpěťové diody ($D_1, D_2$) nebo tranzistor násobiče $U_{BE}$ se montují **přímo na stejný chladič** jako koncové tranzistory. S rostoucí teplotou chladiče klesá napětí na diodách/násobiči stejně jako $U_{BE}$ koncových tranzistorů, a klidový proud tak zůstává stabilní.
2. **Emitorové stabilizační rezistory ($R_{E1}, R_{E2}$):** malé výkonové rezistory (typicky $0{,}1$ až $0{,}47\,\Omega$) v emitorech zavádějí lokální proudovou zápornou zpětnou vazbu a současně vyrovnávají proudy při paralelním řazení více koncových tranzistorů.

### Chlazení a tepelný odpor
Ztrátový výkon $P_z$ v polovodičovém přechodu se musí odvést do okolí tak, aby teplota přechodu $T_j$ nepřekročila dovolenou mez $T_{j\max}$ (u křemíku obvykle $150\,^\circ\text{C}$). Odvod tepla se počítá obdobně jako Ohmův zákon pomocí **tepelných odporů $R_{th}$** (v $\text{K/W}$):

$$
T_j = T_a + P_z \cdot (R_{th,jc} + R_{th,cs} + R_{th,sa})
$$

kde:
- $T_a$ je teplota okolního vzduchu,
- $R_{th,jc}$ je vnitřní tepelný odpor přechod–pouzdro (*junction–case*, udává výrobce součástky),
- $R_{th,cs}$ je přechodový tepelný odpor pouzdro–chladič (*case–sink*, zmenšuje se teplovodivou pastou nebo slídovou/silikonovou izolační podložkou),
- $R_{th,sa}$ je tepelný odpor chladič–okolí (*sink–ambient*, závisí na ploše, tvaru, barvě chladiče a přirozeném či nuceném proudění vzduchu ventilátorem).
