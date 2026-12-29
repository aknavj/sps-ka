# 26. Měření netočivých elektrických strojů

> **Téma:** Princip a převod transformátorů, měření převodu, polarity a hodinového úhlu, odporu vinutí, izolačního stavu, měření naprázdno a nakrátko, určení účinnosti a úbytku napětí, měřicí transformátory.

## Netočivé elektrické stroje – transformátory

Mezi **netočivé elektrické stroje** patří především **transformátory** (výkonové, rozvodné, napájecí, autotransformátory, měřicí transformátory proudu a napětí) a **tlumivky**.

**Transformátor** je netočivý elektrický stroj pracující na principu vzájemné elektromagnetické indukce dvou (nebo více) vinutí na společném feromagnetickém jádru (složeném ze vzájemně izolovaných transformátorových plechů kvůli omezení vířivých proudů).

```text
               I_1  --->      Φ (magnetický tok v jádru)      <--- I_2
             o---------+   +-----------------------------+   +---------o
                       |   | +-------------------------+ |   |
                       )   | |                         | |   (
               U_1    N_1  | |    Feromagnetické       | |  N_2   U_2
                       )   | |        jádro            | |   (
                       |   | +-------------------------+ |   |
             o---------+   +-----------------------------+   +---------o
```

### Hlavní funkce a základní vztahy transformátoru

1. **Galvanické oddělení** primárního obvodu od sekundárního (bezpečnostní oddělovací transformátory, neplatí u autotransformátoru).
2. **Transformace napětí, proudu a impedance** podle **převodního poměru $p$**:

$$\frac{U_1}{U_2} = \frac{I_2}{I_1} = \frac{N_1}{N_2} = p$$

*(Pro ideální transformátor platí $U_1 I_1 = U_2 I_2$; pro reálný transformátor platí $U_{10}/U_{20} = N_1/N_2 = p$ přesně naprázdno.)*

3. **Transformace impedance (odporu):** Odpor zátěže $R_2$ připojený na sekundární stranu se na primární straně jeví jako přepočtený odpor $R_1$:

$$R_1 = \frac{U_1}{I_1} = \frac{p \cdot U_2}{I_2 / p} = p^2 \cdot \frac{U_2}{I_2} = p^2 \cdot R_2$$

Obecně pro komplexní impedanci: $\underline{Z}_1 = p^2 \cdot \underline{Z}_2$ (využívá se pro impedanční přizpůsobení, např. u výstupních transformátorů).

---

## Přehled měření a zkoušek na transformátorech

Podle elektrotechnických norem (ČSN EN 60076) se u transformátorů provádějí tyto základní kusové a typové zkoušky:

1. Měření **převodu $p$** a určení **polarity** (u 3f transformátorů **hodinového úhlu** a skupiny spojení).
2. Měření **stejnosměrného (ohmického) odporu vinutí** $R_1, R_2$.
3. Měření **izolačního odporu** a **elektrické pevnosti izolace** (přiloženým i indukovaným napětím).
4. **Měření naprázdno** (určení ztrát v železe $\Delta P_{\text{Fe}}$ a proudu naprázdno $I_0$).
5. **Měření nakrátko** (určení ztrát ve vinutí $\Delta P_{\text{Cu}}$ a napětí nakrátko $U_k, u_k$).
6. Určení **účinnosti $\eta$** a **úbytku napětí $\Delta u$** při zatížení.
7. **Oteplovací zkouška** (ověření nepřekročení dovoleného oteplení vinutí a oleje).

---

### 1. Měření převodu, polarity a hodinového úhlu

- **Měření převodu $p$:** Na primární vinutí přivedeme jmenovité (nebo nižší) střídavé napětí $U_{10}$ a vysokoohmovým voltmetrem změříme sekundární napětí naprázdno $U_{20}$. Pak $p = U_{10}/U_{20}$. Přesněji se převod měří kompenzačně (poměrovým můstkem) nebo specializovaným měřičem převodu (TTR).
- **Určení polarity (souhlasných začátků vinutí):**
  - *Metoda stejnosměrného rázu:* K primárnímu vinutí připojíme přes spínač baterii a k sekundárnímu magnetoelektrický voltmetr s nulou uprostřed. Při zapnutí proudu do svorky `A` se ručka vychýlí na kladnou stranu, je-li kladná svorka voltmetru na souhlasném začátku `a`.
  - *Střídavá metoda:* Propojíme jednu svorku primáru a sekundáru (např. `X` s `x`) a změříme napětí mezi druhými svorkami `A` a `a`. Je-li $U_{Aa} = |U_1 - U_2|$, jsou `A` a `a` souhlasné začátky (souhlasná polarita); je-li $U_{Aa} = U_1 + U_2$, jsou opačné.
- **Hodinový úhel (třífázové transformátory):** Udává fázový posuv mezi sdruženým napětím primáru a sekundáru v násobcích $30^\circ$ (např. `Dy11` znamená primár do trojúhelníku $\Delta$, sekundár do hvězdy $Y$ s vyvedeným uzlem, fázový posuv $11 \times 30^\circ = 330^\circ$, tj. sekundár předbíhá primár o $30^\circ$).

---

### 2. Měření odporu vinutí

Měří se **stejnosměrným proudem** (aby se neuplatnila indukčnost vinutí) – pro větší odpory Wheatstonovým můstkem, pro malé odpory ($< 1\,\Omega$) **Thomsonovým můstkem** nebo **V–A metodou** (voltmetr přímo na svorkách vinutí). Při měření je nutné vyčkat na ustálení proudu (vliv velké časové konstanty $\tau = L/R$) a **před odpojením zdroje vždy nejprve odpojit voltmetr**, aby jej nezničila vysoká napěťová špička z indukčnosti!

Změřený odpor $R_t$ při okolní teplotě $t$ se přepočítává na referenční teplotu $75\,^\circ\text{C}$ (pro měď $\alpha_{20} \approx 0{,}00393\,\text{K}^{-1}$, resp. konstanta $235\,\text{K}$):

$$R_{75} = R_t \cdot \frac{235 + 75}{235 + t}$$

Z nárůstu odporu po zatěžovací zkoušce ($R_2$ oproti studenému $R_1$) se také stanovuje **střední oteplení vinutí $\Delta\vartheta$**.

---

### 3. Měření naprázdno

Primární vinutí připojíme přes **ampérmetr, voltmetr a wattmetr** (případně regulační autotransformátor) na **jmenovité napětí $U_{1N}$** při jmenovité frekvenci; **sekundární vinutí zůstává rozpojeno** ($I_2 = 0$).

```text
                +---( A )---[ W (proudová) ]---+---------+
                |                              |         |
   U_1N (~) ----+                   +----( V )-+      +-----+
                |                   |   [W nap.]      | TR  |  U_20 (rozpojeno, I_2 = 0)
                +-------------------+-----------------+-----+
```

*(Pozn.: V praxi se měří i ze strany nižšího napětí, které je bezpečnější, přičemž naměřené ztráty v železe jsou stejné!)*

**Co z měření naprázdno určíme:**
- **Proud naprázdno $I_0$** (obvykle $1\text{--}8\,\%$ jmenovitého proudu $I_{1N}$).
- **Příkon (ztráty) naprázdno $P_0$:** Protože je $I_0$ malý, jsou ztráty v mědi $R_1 I_0^2$ zanedbatelné a platí:
  $$P_0 \approx \Delta P_{\text{Fe}} \qquad (\text{ztráty v železe – hysterezní + vířivé})$$
- **Účiník naprázdno:** $\cos\varphi_0 = \frac{P_0}{U_{1N} \cdot I_0}$ (velmi nízký, cca $0{,}1\text{--}0{,}3$ – výrazně indukční charakter).
- **Parametry příčné větve náhradního schématu:**
  $$R_{\text{Fe}} = \frac{U_{1N}^2}{P_0}, \qquad I_{\text{Fe}} = I_0 \cos\varphi_0, \qquad I_\mu = I_0 \sin\varphi_0, \qquad X_\mu = \frac{U_{1N}}{I_\mu}$$

---

### 4. Měření nakrátko

**Sekundární vinutí zkratujeme** nakrátko silným vodičem (nebo přes ampérmetr). Na primární stranu přivedeme pomocí regulačního transformátoru **velmi nízké napětí $U_k$** a plynule je zvyšujeme, dokud primárním (i sekundárním) vinutím neprotéká přesně **jmenovitý proud $I_{1N}$**.

```text
                +---( A )---[ W (proudová) ]---+---------+
                |                              |         |
   U_k (~) -----+                   +----( V )-+      +-----+---+
  (regulovat.)  |                   |   [W nap.]      | TR  |   | zkrat (I_2 = I_2N)
                +-------------------+-----------------+-----+---+
```

**Co z měření nakrátko určíme:**
- **Napětí nakrátko $U_k$** a **poměrné (procentní) napětí nakrátko $u_k$** (důležitý štítkový údaj, typicky $4\text{--}12\,\%$):
  $$u_k = \frac{U_k}{U_{1N}} \cdot 100\,\%$$
  *(Určuje velikost zkratového proudu při poruše v síti: $I_{k,\text{ust}} = \frac{100}{u_k\,\%} \cdot I_N$, a je klíčovou podmínkou pro paralelní chod transformátorů!)*
- **Příkon (ztráty) nakrátko $P_k$:** Protože je napětí $U_k$ velmi malé, je magnetický tok i ztráty v železe zanedbatelné ($\propto U_k^2$) a platí:
  $$P_k \approx \Delta P_{\text{CuN}} \qquad (\text{jmenovité ztráty ve vinutí / v mědi})$$
- **Parametry podélné větve náhradního schématu:**
  $$Z_k = \frac{U_k}{I_{1N}}, \qquad R_k = \frac{P_k}{I_{1N}^2}, \qquad X_k = \sqrt{Z_k^2 - R_k^2}, \qquad \cos\varphi_k = \frac{P_k}{U_k I_{1N}}$$
  *(Složky napětí nakrátko: činná $u_R = u_k \cos\varphi_k$ a jalová $u_X = u_k \sin\varphi_k$.)*

---

### 5. Určení účinnosti transformátoru

**Účinnost $\eta$** udává poměr odevzdaného činného výkonu $P_2$ ku přivedenému příkonu $P_1$. Výkonové transformátory patří k nejúčinnějším elektrickým strojům ($\eta = 95\text{--}99{,}5\,\%$).

#### a) Přímá metoda

Měří se přímo příkon $P_1$ a výkon do zátěže $P_2$:

$$\eta = \frac{P_2}{P_1} \cdot 100\,\%$$

**Nevýhody:** Pro velké transformátory je obtížné vytvořit odpovídající zátěž a mařit obrovský výkon; navíc při $\eta \approx 99\,\%$ malá chyba wattmetrů (např. $0{,}5\,\%$) zcela znehodnotí výsledek (lze naměřit i $\eta > 100\,\%$). Používá se proto jen u malých transformátorů.

#### b) Nepřímá (ztrátová) metoda – nejpoužívanější a nejpřesnější

Využívá ztráty naměřené **naprázdno ($P_0 = \Delta P_{\text{Fe}}$)** a **nakrátko ($P_k = \Delta P_{\text{CuN}}$)**. Ztráty v železe jsou při $U_1 = U_{1N}$ konstantní (nezávisí na zatížení), zatímco ztráty v mědi rostou s kvadrátem poměrného zatížení $\beta = \frac{I_2}{I_{2N}} = \frac{S}{S_N}$:

$$\Delta P_{\text{Cu}} = \beta^2 \cdot P_k$$

Účinnost při libovolném poměrném zatížení $\beta$ a účiníku zátěže $\cos\varphi_2$ pak je:

$$\eta = \frac{P_2}{P_2 + P_0 + \beta^2 P_k} = \frac{\beta \cdot S_N \cdot \cos\varphi_2}{\beta \cdot S_N \cdot \cos\varphi_2 + P_0 + \beta^2 \cdot P_k}$$

**Maximální účinnost transformátoru** nastává tehdy, když se **ztráty v železe rovnají ztrátám v mědi** ($P_0 = \beta^2 P_k$), tedy při optimálním zatížení:

$$\beta_{\text{opt}} = \sqrt{\frac{P_0}{P_k}}$$

*(Běžně se transformátory navrhují tak, aby $\eta_{\max}$ leželo kolem $\beta \approx 0{,}5\text{--}0{,}7$.)*

### 6. Úbytek napětí při zatížení

Z výsledků měření nakrátko (složek $u_R$ a $u_X$) lze určit procentní úbytek sekundárního napětí při zatížení $\beta$ a účiníku $\cos\varphi_2$ (Kappův diagram):

$$\Delta u\,\% \approx \beta \cdot (u_R \cos\varphi_2 + u_X \sin\varphi_2)$$

*(U indukční zátěže je $\sin\varphi_2 > 0$ a napětí klesá; u kapacitní zátěže je $\sin\varphi_2 < 0$ a sekundární napětí může při zatížení dokonce stoupnout nad $U_{20}$!)*

---

## Měření měřicích transformátorů (MTP a MTN)

U **měřicích transformátorů proudu (MTP)** a **napětí (MTN)** se kontroluje především jejich třída přesnosti (např. $0{,}2$; $0{,}5$; $1$):
- **Proudová chyba** $\varepsilon_I = \frac{p_n I_2 - I_1}{I_1} \cdot 100\,\%$ (obdobně **napěťová chyba** $\varepsilon_U$ u MTN).
- **Úhlová chyba $\delta$** – fázový posuv mezi primárním a otočeným sekundárním fázorem (uvádí se v úhlových minutách).
- Měří se rozdílovou (kompenzační) metodou porovnáním s **normálovým měřicím transformátorem** stejného převodu (např. Schering-Albertiho nebo Hohleho můstek).
- **Důležité bezpečnostní pravidlo:** Sekundární vinutí **MTP nesmí zůstat za provozu rozpojeno** (hrozí přesycení jádra, nebezpečně vysoké napěťové špičky a zničení izolace), naopak sekundární vinutí **MTN nesmí být zkratováno**.

---

## Původní poznámky a schémata

![Původní poznámky – strana 1](obrazky/26-sken-01.jpg)
