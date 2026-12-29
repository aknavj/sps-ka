# 18. Jednostupňový tranzistorový zesilovač

> **Téma:** Základní zapojení jednostupňového tranzistorového zesilovače (SE, SC, SB), jejich srovnání, nastavení a tepelná stabilizace pracovního bodu, zatěžovací přímka a pracovní třídy (A, B, AB, C).

**Jednostupňový tranzistorový zesilovač** obsahuje jeden aktivní zesilovací prvek – bipolární tranzistor (NPN nebo PNP) a pasivní součástky zajišťující napájení, nastavení pracovního bodu a přivedení i odebrání střídavého signálu.

Protože má tranzistor tři elektrody (**bázi B**, **emitor E** a **kolektor C**), zatímco zesilovací čtyřpól má dva páry svorek (vstupní $1$–$1'$ a výstupní $2$–$2'$), musí být vždy jedna elektroda **společná pro vstupní i výstupní obvod** (z hlediska střídavého signálu). Podle toho rozlišujeme tři základní zapojení tranzistorového zesilovače: **SE**, **SC** a **SB**.

---

## 1. Základní zapojení tranzistoru (SE, SC, SB)

### Zapojení se společným emitorem (SE)
Nejrozšířenější a nejuniverzálnější zesilovací zapojení. Vstupní signál se přivádí na **bázi**, výstupní signál se odebírá z **kolektoru** a **emitor** je (střídavě přes kondenzátor $C_E$) společný pro vstup i výstup (svorky $1$–$1'$, $2$–$2'$).

![Tranzistorový zesilovač v zapojení se společným emitorem (SE)](obrazky/18-obr-01.png)

**Typické vlastnosti** (pro křemíkový tranzistor NPN malého výkonu při nízkých kmitočtech):
- **Velký napěťový** ($A_u \approx 100$ až $300$), **velký proudový** ($A_i \approx 100$ až $300$) a tudíž **velmi velký výkonový zesilovací činitel** ($A_p = A_u \cdot A_i \approx 10\,000$ až $30\,000$, tj. přes $40\text{ dB}$).
- **Střední vstupní impedance** (řádově jednotky $\text{k}\Omega$, např. $1$–$5\text{ k}\Omega$) a **střední až velká výstupní impedance** (řádově jednotky až desítky $\text{k}\Omega$, např. $R_{\text{výst}} \approx R_C$, cca $2$–$10\text{ k}\Omega$).
- **Invertující zapojení:** výstupní napětí je fázově pootočeno o **$180^\circ$** oproti vstupnímu napětí (vzroste-li $u_{BE}$, vzroste proud $I_C$, zvětší se úbytek na $R_C$ a napětí na kolektoru $u_{CE} = U_{CC} - I_C R_C$ klesne).
- **Použití:** univerzální napěťové a výkonové zesilovače NF i VF.

### Zapojení se společným kolektorem (SC – emitorový sledovač)
Vstupní signál se přivádí na **bázi**, výstupní signál se odebírá z **emitoru** a **kolektor** je (pro střídavý signál přes napájecí zdroj $U_{CC}$) společný pro vstup i výstup. Říká se mu **emitorový sledovač**, protože napětí na emitoru věrně „sleduje“ napětí na bázi ($u_E = u_B - U_{BE}$).

![Tranzistorový zesilovač v zapojení se společným kolektorem (SC – emitorový sledovač)](obrazky/18-obr-02.png)

**Typické vlastnosti** (pro tranzistor NPN malého výkonu při nízkých kmitočtech):
- **Velký proudový zesilovací činitel** ($A_i \approx h_{21E} + 1 \approx 100$ až $300$).
- **Napěťový zesilovací činitel je menší než 1** (blízký jedné: $A_u \approx 0{,}95$ až $0{,}99 < 1$).
- **Výkonový zesilovací činitel je střední až velký** ($A_p \approx A_i \approx 100$ až $300$).
- **Velká vstupní impedance** (řádově desítky až stovky $\text{k}\Omega$, např. $50\text{ k}\Omega$) a **malá výstupní impedance** (řádově desítky až stovky $\Omega$, např. $100\,\Omega$).
- **Neinvertující zapojení:** výstupní signál **není** fázově pootočen vůči vstupnímu ($\varphi = 0^\circ$).
- **Použití:** impedanční transformátor (oddělovací stupeň mezi zdrojem s velkým výstupním odporem a zátěží s malým odporem), koncové stupně výkonových zesilovačů a stabilizátorů.

### Zapojení se společnou bází (SB)
Vstupní signál se přivádí na **emitor**, výstupní signál se odebírá z **kolektoru** a **báze** je společná pro vstup i výstup.

![Tranzistorový zesilovač v zapojení se společnou bází (SB)](obrazky/18-obr-03.png)

**Typické vlastnosti** (pro tranzistor NPN malého výkonu při nízkých kmitočtech):
- **Malý proudový zesilovací činitel** ($A_i = \alpha = \frac{I_C}{I_E} < 1$, typicky $0{,}98$ až $0{,}995$).
- **Velký napěťový zesilovací činitel** (řádově $100$ až $300$) a **střední výkonový zesilovací činitel** ($A_p \approx A_u \approx 100$ až $200$).
- **Velmi malá vstupní impedance** (řádově desítky $\Omega$, např. $20$–$50\,\Omega$) a **velká výstupní impedance** (řádově desítky až stovky $\text{k}\Omega$, resp. dána $R_z$).
- **Neinvertující zapojení:** výstupní signál **není** fázově pootočen vůči vstupnímu ($\varphi = 0^\circ$).
- **Výborné vysokofrekvenční vlastnosti:** uzemněná báze stíní vstup od výstupu, takže se neuplatňuje Millerův jev (vliv parazitní kapacity $C_{cb}$).
- **Použití:** vstupní VF zesilovače (přizpůsobení na koaxiální kabel $50\,\Omega$ nebo $75\,\Omega$), součást kaskodových zesilovačů.

---

## 2. Srovnávací tabulka zapojení SE, SC a SB

| Vlastnost | Společný emitor (SE) | Společný kolektor (SC) | Společná báze (SB) |
| :--- | :--- | :--- | :--- |
| **Vstup / Výstup** | Báze / Kolektor | Báze / Emitor | Emitor / Kolektor |
| **Napěťové zesílení $A_u$** | Velké ($\sim 100$–$300$) | Malé ($< 1$, blízko $1$) | Velké ($\sim 100$–$300$) |
| **Proudové zesílení $A_i$** | Velké ($\sim 100$–$300$) | Velké ($\sim 100$–$300$) | Malé ($< 1$, blízko $1$) |
| **Výkonové zesílení $A_p$** | Velmi velké ($\sim 10^4$) | Střední ($\sim 100$–$300$) | Střední ($\sim 100$–$200$) |
| **Vstupní impedance $Z_{\text{vst}}$** | Střední ($1$–$5\text{ k}\Omega$) | Velká ($50$–$200\text{ k}\Omega$) | Malá ($20$–$50\,\Omega$) |
| **Výstupní impedance $Z_{\text{výst}}$** | Střední až velká ($2$–$10\text{ k}\Omega$) | Malá ($50$–$200\,\Omega$) | Velká ($10\text{ k}\Omega$–$1\text{ M}\Omega$) |
| **Fázový posun $\varphi$** | **$180^\circ$ (invertuje)** | $0^\circ$ (neinvertuje) | $0^\circ$ (neinvertuje) |
| **Hlavní použití** | Univerzální zesilovač | Oddělovací stupeň, impedanční přizpůsobení | VF zesilovače, kaskoda |

---

## 3. Nastavení a tepelná stabilizace pracovního bodu

Aby tranzistor zesiloval vstupní signál bez zkreslení (oříznutí jedné z půlvln), musí pracovat v aktivní oblasti – tj. přechod B–E musí být polarizován v **propustném směru** ($U_{BE} \approx 0{,}6$ až $0{,}7\text{ V}$ pro Si) a přechod C–B v **závěrném směru**. Tím se nastaví **klidový pracovní bod $Q$** určený klidovým kolektorovým proudem $I_{C0}$ a klidovým napětím $U_{CE0}$.

### Proč je nutná tepelná stabilizace
Parametry bipolárního tranzistoru jsou silně závislé na teplotě: s rostoucí teplotou klesá prahové napětí $U_{BE}$ (cca o $-2\text{ mV/K}$), exponenciálně roste zbytkový proud $I_{C0}$ a roste proudový zesilovací činitel $h_{21E}$. Bez stabilizace by nárůst teploty způsobil nárůst kolektorového proudu $I_C$, ten by tranzistor dále zahříval až k posunu pracovního bodu do saturace nebo k **tepelnému průrazu** (zničení tranzistoru).

### Stabilizace bázovým děličem a emitorovým rezistorem $R_E$
Nejčastějším řešením (viz schéma SE výše) je kombinace **odporového děliče v bázi ($R_{B1}, R_{B2}$)** a **emitorového rezistoru $R_E$**:
1. **Dělič $R_{B1}, R_{B2}$** vytváří na bázi pevné („tvrdé“) předpětí $U_B$ (příčný proud děličem se volí $5\times$ až $10\times$ větší než bázový proud $I_B$).
2. **Emitorový rezistor $R_E$** zavádí **stejnosměrnou proudovou zápornou zpětnou vazbu**:
   - Zvýší-li se vlivem teploty kolektorový proud $I_C$ ($\approx I_E$), vzroste úbytek napětí na emitorovém rezistoru $U_E = I_E \cdot R_E$.
   - Protože napětí báze $U_B$ je pevně drženo děličem, zmenší se řídicí napětí $U_{BE} = U_B - U_E$.
   - Zmenšení $U_{BE}$ tranzistor přivře a vrátí proud $I_C$ zpět k požadované hodnotě pracovního bodu $Q$.
3. **Blokovací kondenzátor $C_E$** připojený paralelně k $R_E$: emitorový rezistor by svou zpětnou vazbou výrazně snížil i střídavé zesílení signálu. Kondenzátor $C_E$ má pro střídavý signál velmi malou reaktanci ($X_{CE} \ll R_E$), takže $R_E$ pro střídavý signál zkratuje k zemi – zachová plné střídavé zesílení, zatímco stejnosměrná tepelná stabilizace zůstane plně funkční.
4. **Vazební kondenzátory $C_{v1}, C_{v2}$:** propouštějí střídavý užitečný signál, ale blokují stejnosměrné složky, takže připojený generátor nebo zátěž nerozhodí nastavený stejnosměrný pracovní bod $Q$.

---

## 4. Zatěžovací přímka a pracovní třídy

Chování zesilovače v zapojení SE popisuje **statická (stejnosměrná) zatěžovací přímka** zakreslená do výstupních charakteristik tranzistoru $I_C = f(U_{CE})$ na základě rovnice výstupní smyčky:

$$
U_{CE} = U_{CC} - I_C \cdot (R_C + R_E)
$$

Přímka prochází dvěma krajními body:
- **bod naprázdno (zavřený tranzistor):** $I_C = 0$, $U_{CE} = U_{CC}$,
- **bod nakrátko (nasycený / saturovaný tranzistor):** $U_{CE} \approx 0$, $I_{C,\text{max}} = \frac{U_{CC}}{R_C + R_E}$.

**Klidový pracovní bod $Q = [U_{CE0}, I_{C0}]$** leží na této přímce (v průsečíku s charakteristikou pro klidový bázový proud $I_{B0}$). Pro **třídu A** a maximální symetrický nezkreslený rozkmit výstupního napětí se volí přibližně **uprostřed zatěžovací přímky** ($U_{CE0} \approx \frac{1}{2} U_{CC}$).

> [!TIP]
> Při připojení střídavé zátěže $R_v$ přes vazební kondenzátor $C_{v2}$ a zablokování $R_E$ kondenzátorem $C_E$ vidí tranzistor pro střídavý signál menší výsledný odpor $R_{ac} = R_C \parallel R_v$. Pracovní bod se při buzení pohybuje po **dynamické (střídavé) zatěžovací přímce**, která prochází klidovým bodem $Q$, ale je **strmější** než přímka statická.

### Rozdělení pracovních tříd podle polohy bodu $Q$
- **Třída A:** pracovní bod $Q$ leží uprostřed lineární části zatěžovací přímky; tranzistor vede po celou periodu ($360^\circ$), zkreslení je nejmenší, ale účinnost je nízká (velký klidový odběr i bez signálu).
- **Třída B:** pracovní bod $Q$ leží na prahu otevření ($I_{C0} = 0$); tranzistor zesiluje pouze jednu půlvlnu ($180^\circ$). Jednostupňový zesilovač ve třídě B by signál silně zkreslil, proto se používá ve dvojčinných (push-pull) zapojeních.
- **Třída AB:** pracovní bod $Q$ je mírně posunut do otevřené oblasti (malý klidový proud $I_{C0}$), aby se odstranilo přechodové zkreslení.
- **Třída C:** pracovní bod $Q$ leží hluboko v závěrné oblasti (báze má záporné předpětí); tranzistor vede jen krátké špičky ($< 180^\circ$) – používá se ve výkonových VF zesilovačích s laděným rezonančním obvodem, který doplní chybějící část sinusovky.
