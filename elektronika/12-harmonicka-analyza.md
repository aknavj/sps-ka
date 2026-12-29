# 12. Harmonická analýza

> **Téma:** Základní hodnoty periodických signálů, Fourierova věta a řada, kmitočtová spektra nesinusových průběhů, metody harmonické analýzy a činitel harmonického zkreslení (THD).

**Harmonická analýza** je teoretická i praktická metoda rozkladu periodických nesinusových signálů na součet jednoduchých harmonických (sinusových a kosinusových) složek a případně stejnosměrné složky.

Při řešení elektrických obvodů s časově proměnnými veličinami složitého tvaru lze analýzu výrazně zjednodušit tím, že původní signál nahradíme součtem jednoduchých průběhů, se kterými umíme snadno počítat (díky principu superpozice u lineárních obvodů). Vhodnými základními průběhy jsou:
1. **stálý stejnosměrný signál**,
2. **harmonický (sinusový nebo kosinusový) signál**.

---

## 1. Základní hodnoty periodických signálů

Pro popis účinků periodického (i nesinusového) signálu s periodou $T$ definujeme dvě klíčové hodnoty:

- **Střední hodnota ($I_{\text{stř}}$, $U_{\text{stř}}$)** – hodnota stálého stejnosměrného proudu, který přenese za dobu jedné periody $T$ stejný elektrický náboj jako uvažovaný proud. Odpovídá stejnosměrné složce signálu $a_0$:
  $$
  I_{\text{stř}} = \frac{1}{T} \int_0^T i(t)\,\mathrm{d}t
  $$
- **Efektivní hodnota ($I_{\text{ef}}$, $U_{\text{ef}}$)** – hodnota stálého stejnosměrného proudu, který za stejnou dobu $T$ vykoná na stejném rezistoru stejnou tepelnou práci (uvolní stejné teplo) jako uvažovaný proud:
  $$
  I_{\text{ef}} = \sqrt{\frac{1}{T} \int_0^T i^2(t)\,\mathrm{d}t}
  $$

Je-li signál rozložen na stejnosměrnou složku $U_0$ a jednotlivé harmonické složky s efektivními hodnotami $U_{1\text{ef}}, U_{2\text{ef}}, \dots$, platí pro jeho celkovou efektivní hodnotu (**Parsevalův vztah**):

$$
U_{\text{ef}} = \sqrt{U_0^2 + U_{1\text{ef}}^2 + U_{2\text{ef}}^2 + U_{3\text{ef}}^2 + \dots} = \sqrt{U_0^2 + \frac{1}{2}\sum_{n=1}^{\infty} U_{mn}^2}
$$

---

## 2. Fourierova věta a Fourierova řada

**Fourierova věta** říká, že každá jednoznačně určená periodická funkce $f(t)$ s periodou $T$ a opakovacím kmitočtem $f_0 = \frac{1}{T}$, která má v jedné periodě konečný počet extrémů a konečný počet nespojitostí (tzv. Dirichletovy podmínky), může být vyjádřena nekonečnou trigonometrickou (**Fourierovou**) řadou:

$$
f(t) = a_0 + a_1 \cos(\omega_0 t) + a_2 \cos(2\omega_0 t) + \dots + a_n \cos(n\omega_0 t) + b_1 \sin(\omega_0 t) + b_2 \sin(2\omega_0 t) + \dots + b_n \sin(n\omega_0 t)
$$

Zkráceně pomocí sumy:

$$
f(t) = a_0 + \sum_{n=1}^{\infty} \bigl(a_n \cos(n\omega_0 t) + b_n \sin(n\omega_0 t)\bigr)
$$

kde:
- $\omega_0 = 2\pi f_0 = \frac{2\pi}{T}$ je základní úhlový kmitočet,
- $a_0$ je **stejnosměrná složka** (střední hodnota signálu za periodu),
- $a_1 \dots a_n$ jsou kosinusové **Fourierovy koeficienty**,
- $b_1 \dots b_n$ jsou sinusové **Fourierovy koeficienty**,
- $n = 1$ označuje **základní (1.) harmonickou složku** o kmitočtu $f_0$,
- $n = 2, 3, \dots$ označuje **vyšší harmonické složky** o kmitočtech $2f_0, 3f_0, \dots, n f_0$.

### Amplitudově-fázový tvar Fourierovy řady

Každou dvojici kosinusové a sinusové složky téhož řádu $n$ lze sloučit do jediné harmonické funkce s amplitudou $c_n$ (příp. $A_n$) a počáteční fází $\varphi_n$:

$$
f(t) = a_0 + \sum_{n=1}^{\infty} c_n \sin(n\omega_0 t + \varphi_n)
$$

kde platí:

$$
c_n = \sqrt{a_n^2 + b_n^2}, \qquad \operatorname{tg}\varphi_n = \frac{a_n}{b_n}
$$

### Vliv symetrie signálu na harmonické složky
- **Sudá funkce** ($f(-t) = f(t)$, symetrická podle osy $y$): obsahuje pouze kosinusové složky ($b_n = 0$).
- **Lichá funkce** ($f(-t) = -f(t)$, symetrická podle počátku): obsahuje pouze sinusové složky ($a_n = 0$, $a_0 = 0$).
- **Půlvlnná (alternující) symetrie** ($f(t + T/2) = -f(t)$): obsahuje pouze **liché harmonické** ($n = 1, 3, 5, \dots$), sudé harmonické a stejnosměrná složka jsou nulové.

---

## 3. Spektra periodických signálů

Grafické znázornění velikostí (amplitud $c_n$) jednotlivých harmonických složek v závislosti na kmitočtu $f$ se nazývá **amplitudové kmitočtové spektrum** (obdobně závislost $\varphi_n(f)$ je **fázové spektrum**). Periodické signály mají **diskrétní (čárové) spektrum** – energie je soustředěna pouze v celistvých násobcích základního kmitočtu $f_0$.

| Typ signálu (amplituda $U_m$) | Stejnosměrná složka $a_0$ | Obsažené harmonické | Průběh amplitud harmonických $c_n$ | Fourierův rozvoj (příklad symetrického tvaru) |
| :--- | :--- | :--- | :--- | :--- |
| **Obdélníkový** (symetrický, střída 1:1) | $0$ | Pouze liché ($1, 3, 5, \dots$) | Klesají jako $\frac{1}{n}$ | $u(t) = \frac{4U_m}{\pi}\left(\sin\omega_0 t + \frac{1}{3}\sin 3\omega_0 t + \frac{1}{5}\sin 5\omega_0 t + \dots\right)$ |
| **Trojúhelníkový** (symetrický) | $0$ | Pouze liché ($1, 3, 5, \dots$) | Klesají rychle jako $\frac{1}{n^2}$ | $u(t) = \frac{8U_m}{\pi^2}\left(\sin\omega_0 t - \frac{1}{9}\sin 3\omega_0 t + \frac{1}{25}\sin 5\omega_0 t - \dots\right)$ |
| **Pilový** (symetrický) | $0$ | Všechny ($1, 2, 3, 4, \dots$) | Klesají jako $\frac{1}{n}$ | $u(t) = \frac{2U_m}{\pi}\left(\sin\omega_0 t - \frac{1}{2}\sin 2\omega_0 t + \frac{1}{3}\sin 3\omega_0 t - \dots\right)$ |
| **Jednocestně usměrněný sinus** | $\frac{U_m}{\pi}$ | Základní + všechny sudé ($1, 2, 4, 6, \dots$) | Klesají jako $\frac{1}{n^2 - 1}$ | $u(t) = \frac{U_m}{\pi} + \frac{U_m}{2}\sin\omega_0 t - \frac{2U_m}{\pi}\left(\frac{\cos 2\omega_0 t}{3} + \frac{\cos 4\omega_0 t}{15} + \dots\right)$ |
| **Dvoucestně usměrněný sinus** | $\frac{2U_m}{\pi}$ | Pouze sudé ($2, 4, 6, \dots$) | Klesají jako $\frac{1}{n^2 - 1}$ | $u(t) = \frac{2U_m}{\pi} - \frac{4U_m}{\pi}\left(\frac{\cos 2\omega_0 t}{3} + \frac{\cos 4\omega_0 t}{15} + \frac{\cos 6\omega_0 t}{35} + \dots\right)$ |

> [!TIP]
> Čím strmější změny (skoky, ostré hrany) signál v časové oblasti obsahuje, tím pomaleji klesají amplitudy jeho vyšších harmonických a tím **širší kmitočtové pásmo** je nutné pro jeho nezkreslený přenos (srovnej obdélníkový signál s poklesem $\propto 1/n$ vs. hladší trojúhelníkový signál s poklesem $\propto 1/n^2$).

---

## 4. Metody provedení harmonické analýzy

### Numerická metoda
Používá se v případě, kdy neznáme analytický předpis funkce $f(t)$ a průběh signálu je dán pouze graficky (např. ze záznamu osciloskopu) nebo tabulkou naměřených vzorků.

![Rozdělení jedné periody signálu na stejné dílky pro numerickou harmonickou analýzu](obrazky/12-obr-02.jpg)

Periodu $2\pi$ rozdělíme na $c$ stejných dílků o úhlovém kroku $\Delta\alpha$, přičemž $n$ je nejvyšší řád harmonické, kterou chceme určit (podmínka vychází ze vzorkovacího teorému):

$$
\Delta\alpha = \frac{2\pi}{c}, \qquad c \ge 2n + 2
$$

V každém bodě $k = 1, 2, \dots, c$ odečteme funkční hodnotu $y_k$ při úhlu $\alpha_k = k \cdot \Delta\alpha$ a Fourierovy koeficienty spočítáme přibližně pomocí součtů:

$$
a_0 \approx \frac{1}{c}\sum_{k=1}^{c} y_k, \qquad a_n \approx \frac{2}{c}\sum_{k=1}^{c} y_k \cos(n\alpha_k), \qquad b_n \approx \frac{2}{c}\sum_{k=1}^{c} y_k \sin(n\alpha_k)
$$

Čím větší je počet dílků $c$, tím je výsledek přesnější, ale výpočet je pracnější (v dnešní praxi se k tomu používá počítačová **Diskrétní Fourierova transformace – DFT**, respektive rychlý algoritmus **FFT**).

### Grafická metoda
Každou odečtenou funkční hodnotu $y_k$ si představíme jako vektor (fázor) délky $y_k$, který svírá úhel $n\alpha_k$ s referenční osou. Jednotlivé fázory skládáme geometricky za sebe (do mnohoúhelníku). Průměty výsledného fázoru do vodorovné a svislé osy udávají součty $y_k \sin(n\alpha_k)$ a $y_k \cos(n\alpha_k)$, ze kterých po vydělení hodnotou $c/2$ získáme přímo koeficienty $b_n$, $a_n$, výslednou amplitudu $c_n$ a fázi $\varphi_n$.

![Grafická metoda harmonické analýzy – vektorové skládání hodnot y_k](obrazky/12-obr-04.png)

### Matematická (analytická) metoda
Pokud známe přesný matematický předpis funkce $f(t)$, určíme Fourierovy koeficienty přesným výpočtem pomocí určitých integrálů (tato metoda vyžaduje integrální počet):

$$
a_0 = \frac{1}{T}\int_0^T f(t)\,\mathrm{d}t, \qquad a_n = \frac{2}{T}\int_0^T f(t)\cos(n\omega_0 t)\,\mathrm{d}t, \qquad b_n = \frac{2}{T}\int_0^T f(t)\sin(n\omega_0 t)\,\mathrm{d}t
$$

### Přístrojová (experimentální) metoda
V technické praxi se spektrum signálu měří přímo pomocí **spektrálního analyzátoru** (analogového s přeladitelným úzkopásmovým filtrem nebo digitálního na bázi FFT) nebo měřiče harmonického zkreslení.

---

## 5. Činitel harmonického zkreslení (THD)

Když čistě sinusový signál prochází nelineárním obvodem (např. zesilovačem s zakřivenou převodní charakteristikou), objeví se na jeho výstupu kromě původní základní harmonické $U_1$ také nežádoucí vyšší harmonické složky $U_2, U_3, \dots$

Míru tohoto nelineárního zkreslení vyjadřuje **činitel harmonického zkreslení $k$** (v anglosaské literatuře **THD** – *Total Harmonic Distortion*, někdy značen také $d$). Definuje se jako poměr efektivní hodnoty všech vyšších harmonických k efektivní hodnotě celého signálu (evropská norma IEC/ČSN) nebo k efektivní hodnotě základní harmonické (norma IEEE / běžné v audio technice):

$$
k = \frac{\sqrt{U_2^2 + U_3^2 + U_4^2 + \dots}}{\sqrt{U_1^2 + U_2^2 + U_3^2 + U_4^2 + \dots}} \cdot 100\,\% \qquad \text{resp.} \qquad \mathrm{THD} = \frac{\sqrt{U_2^2 + U_3^2 + U_4^2 + \dots}}{U_1} \cdot 100\,\%
$$

Pro malá zkreslení ($k < 10\,\%$) dávají oba vzorce prakticky totožnou hodnotu. Pro kvalitní Hi-Fi zesilovače se požaduje $k < 0{,}1\,\%$ až $1\,\%$.
