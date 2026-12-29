# 5. Tranzistory

> **Téma:** Bipolární tranzistory (NPN, PNP) a unipolární tranzistory (JFET, MOSFET) – struktura, princip činnosti, statické charakteristiky, základní parametry a vzájemné srovnání.

> Bipolární tranzistory (NPN a PNP), unipolární tranzistory (JFET a MOSFET) – struktura, princip činnosti, režimy, základní zapojení a srovnání.

**Tranzistor** je aktivní polovodičová součástka se třemi vývody, která slouží k **zesilování** elektrických signálů nebo k jejich **spínání**. Podle fyzikálního principu vedení proudu se tranzistory dělí na dvě hlavní skupiny:

- **Bipolární tranzistory (BJT)** – tvoří je dvojice přechodů PN a na vedení proudu se podílejí **oba druhy nosičů náboje** (elektrony i díry). Jsou řízeny **proudem** přiváděným do báze.
- **Unipolární tranzistory (FET – polem řízené tranzistory)** – na vedení proudu vodivým kanálem se podílí pouze **jeden druh nosičů náboje** (buď jen elektrony, nebo jen díry). Jsou řízeny **elektrickým polem (napětím)** na řídicí elektrodě.

---

## Bipolární tranzistory (BJT – Bipolar Junction Transistor)

### Struktura a rozlišení NPN a PNP

Bipolární tranzistor se skládá ze tří polovodičových vrstev se střídavým typem vodivosti, které vytvářejí dva přechody PN (emitorový a kolektorový):

- **Emitor (E)** – silně dotovaná krajní vrstva, která vstřikuje (emituje) nosiče náboje do báze.
- **Báze (B)** – velmi tenká, slabě dotovaná střední řídicí vrstva.
- **Kolektor (C)** – druhá krajní vrstva (s větší plochou pro odvod tepla), která shromažďuje nosiče procházející z emitoru přes bázi.

Podle uspořádání vrstev rozlišujeme dva komplementární typy (prostřední písmeno určuje typ vodivosti báze):

- **Typ N-P-N:** krajní vrstvy (E, C) jsou typu N, střední vrstva (B) je typu P. Při běžné funkci má na kolektoru **kladné napětí** vůči emitoru ($U_{CE} > 0$) a do báze vstupuje kladný proud $I_B$. Ve schematické značce směřuje šipka na emitoru **ven** (od báze).
- **Typ P-N-P:** krajní vrstvy (E, C) jsou typu P, střední vrstva (B) je typu N. Při běžné funkci má na kolektoru **záporné napětí** vůči emitoru ($U_{CE} < 0$) a proud báze vystupuje ven. Ve schematické značce směřuje šipka na emitoru **dovnitř** (k bázi).

### Princip činnosti a proudový zesilovací činitel

Bipolární tranzistor je ovládán malým proudem báze $I_B$, kterým řídí podstatně větší kolektorový proud $I_C$ tekoucí mezi kolektorem a emitorem. Platí základní proudové vztahy:

$$I_E = I_B + I_C$$

$$\beta = h_{21E} = \frac{I_C}{I_B} \qquad \text{(stejnosměrný proudový zesilovací činitel, typicky } 20\text{–}500\text{)}$$

$$\alpha = \frac{I_C}{I_E} = \frac{\beta}{\beta + 1} \approx 0{,}98\text{–}0{,}998$$

Když je přechod báze–emitor (B–E) polarizován v propustném směru ($U_{BE} \approx 0{,}7\,\text{V}$ u Si NPN), emitor vstřikuje velké množství většinových nosičů (u NPN elektronů) do velmi tenké báze. Jen malá část (cca $1\,\%$) v bázi zrekombinuje a tvoří bázový proud $I_B$; převážná většina (cca $99\,\%$) difunduje přes tenkou bázi k závěrně polarizovanému přechodu báze–kolektor (B–C), kde je silným elektrickým polem urychlena do kolektoru jako proud $I_C$.

### Pracovní režimy bipolárního tranzistoru

| Pracovní režim | Přechod B–E | Přechod B–C | Chování tranzistoru a využití |
| :--- | :---: | :---: | :--- |
| **Aktivní (zesilovací)** | Propustně | Závěrně | $I_C = \beta \cdot I_B$; tranzistor pracuje jako proudem řízený **zesilovač** analogových signálů. |
| **Uzavřený (závěrný)** | Závěrně (nebo $U_{BE} < 0{,}5\,\text{V}$) | Závěrně | $I_B \approx 0$, $I_C \approx 0$; tranzistor se chová jako **rozepnutý spínač**. |
| **Nasycený (saturace)** | Propustně | Propustně | Tranzistor je plně otevřen ($I_B > I_C / \beta$), napětí $U_{CE(\text{sat})} \approx 0{,}1\text{–}0{,}3\,\text{V}$; chová se jako **sepnutý spínač**. |
| **Inverzní** | Závěrně | Propustně | Emitor a kolektor si vymění role; malé zesílení ($\beta_I \ll \beta$), využívá se jen výjimečně (např. vstupní hradla TTL). |

*V spínacím režimu přechází tranzistor co nejrychleji mezi stavem **uzavřeným** a stavem **saturace**, čímž se minimalizují výkonové ztráty ($P = U_{CE} \cdot I_C$).*

### Základní zapojení bipolárního tranzistoru

Podle toho, která elektroda je společná pro vstupní a výstupní obvod, rozlišujeme tři základní zapojení:

| Zapojení | Vstup / Výstup | Napěťové zesílení $A_u$ | Proudové zesílení $A_i$ | Vstupní / výstupní odpor | Fázový posun | Typické použití |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **SE (společný emitor)** | B / C | Velké ($> 1$) | Velké ($\approx \beta$) | Střední / střední až velký | $180^\circ$ (invertuje) | Univerzální napěťové a výkonové zesilovače, spínače (nejčastější). |
| **SB (společná báze)** | E / C | Velké ($> 1$) | $< 1$ ($\approx \alpha$) | Velmi malý / velmi velký | $0^\circ$ | Vysokofrekvenční (VF) zesilovače (malá parazitní kapacita). |
| **SC (společný kolektor – emitorový sledovač)** | B / E | $\approx 1$ (mírně $< 1$) | Velké ($\approx \beta + 1$) | Velmi velký / velmi malý | $0^\circ$ | Impedanční přizpůsobení, oddělovací stupně. |

---

## Unipolární tranzistory (FET – Field Effect Transistor)

U unipolárních tranzistorů se na vedení proudu podílí pouze jeden druh nosičů náboje. K řízení proudu se využívá **elektrostatické pole**, kterým se mění vodivost polovodičového kanálu.

Elektrody unipolárních tranzistorů jsou:
- **Gate (G – hradlo):** řídicí elektroda, na kterou se přivádí řídicí napětí $U_{GS}$,
- **Source (S – zdroj):** elektroda, ze které nosiče náboje vstupují do kanálu (obdoba emitoru u BJT),
- **Drain (D – odtok / kolektor):** elektroda, kterou nosiče kanál opouštějí (obdoba kolektoru u BJT).

Základním zesilovacím parametrem FET je **strmost převodní charakteristiky $S$** (nebo $g_m$):

$$S = \left.\frac{\Delta I_D}{\Delta U_{GS}}\right|_{U_{DS}=\text{konst.}} \quad [\text{mA/V} = \text{mS}]$$

### JFET (Junction FET – tranzistor s přechodovým hradlem)

JFET je tvořen tyčinkou polovodiče (vodivým kanálem typu **N** nebo **P**), na jejíchž koncích jsou elektrody **S** a **D**. Do kanálu je z boků vdifundována oblast opačného typu vodivosti, která tvoří řídicí elektrodu **G** (vzniká PN přechod mezi hradlem a kanálem).

- **Princip činnosti:** Přechod G–kanál se vždy polarizuje v **závěrném směru** (u N-kanálu je $U_{GS} \le 0$, u P-kanálu $U_{GS} \ge 0$).
  - Při $U_{GS} = 0$ je kanál plně otevřen a prochází maximální proud $I_{DSS}$.
  - Zvětšováním závěrného napětí $|U_{GS}|$ se rozšiřuje vyprázdněná oblast PN přechodu do kanálu, čímž se **zužuje průřez kanálu** a klesá proud $I_D$.
  - Při dosažení **závěrného (přiškrcovacího) napětí $U_P$ (resp. $U_{GS(\text{off})}$)** se kanál zcela uzavře a $I_D = 0$.
- **Vlastnosti:** Velmi vysoký vstupní odpor ($10^8\text{–}10^{11}\,\Omega$), nízký šum, pracuje pouze v režimu **ochuzování** (bez řídicího napětí vede proud).

### MOSFET (IGFET – tranzistor s izolovaným hradlem)

**MOSFET** (*Metal-Oxide-Semiconductor FET*) je polem řízený tranzistor, u něhož je řídicí elektroda **Gate (G)** od polovodičového kanálu mezi elektrodami **Source (S)** a **Drain (D)** dokonale **elektricky izolována** velmi tenkou vrstvou oxidu křemičitého ($\text{SiO}_2$). Struktura tedy tvoří kondenzátor kov–oxid–polovodič.

Díky extrémní miniaturizaci a nízké spotřebě umožňuje **nejvyšší hustotu integrace** – je základním stavebním prvkem moderních integrovaných obvodů (procesory, paměti, logika CMOS) i výkonové elektroniky.

#### Typy MOSFET podle vzniku kanálu
Každý z následujících dvou typů se vyrábí s **kanálem N** (NMOS) i s **kanálem P** (PMOS):

1. **MOSFET s indukovaným kanálem (obohacovací / enhancement, E-MOSFET)** – nejpoužívanější typ:
   - Při $U_{GS} = 0$ mezi elektrodami S a D neexistuje vodivý kanál $\Rightarrow$ tranzistor je **uzavřen** ($I_D = 0$).
   - Teprve po přiložení řídicího napětí většího než **prahové napětí $U_{GS(\text{th})}$** (kladného pro N-kanál, záporného pro P-kanál) elektrické pole přitáhne pod vrstvu oxidu nosiče náboje a **indukuje vodivý kanál** mezi S a D.
2. **MOSFET s vodivým kanálem (ochuzovací / depletion, D-MOSFET):**
   - Vodivý kanál je technologicky vytvořen již při výrobě $\Rightarrow$ při $U_{GS} = 0$ tranzistor **vede proud**.
   - Podle polarity $U_{GS}$ lze kanál dále obohacovat (proud roste), nebo ochuzovat (proud klesá až k uzavření).

#### Ochrana proti elektrostatickému výboji (ESD)
Vrstva izolačního oxidu $\text{SiO}_2$ pod hradlem je extrémně tenká (desítky nanometrů a méně) a vstupní odpor dosahuje $10^{12}\text{–}10^{15}\,\Omega$. Již nepatrný elektrostatický náboj (napětí desítek voltů z lidského těla nebo nářadí) může tuto izolaci nevratně **prorazit** a tranzistor zničit. Proto se při manipulaci s MOSFETy a CMOS obvody používají:
- antistatické obaly, podložky a zemnicí náramky,
- vnitřní ochranné Zenerovy nebo omezovací diody integrované přímo na čipu mezi hradlem a zdrojem,
- uzemněné pájecí stanice.

---

## Srovnání bipolárních (BJT) a unipolárních (FET) tranzistorů

| Kritérium | Bipolární tranzistor (BJT) | Unipolární tranzistor (JFET / MOSFET) |
| :--- | :--- | :--- |
| **Nosiče náboje** | Oba druhy (elektrony i díry) | Pouze jeden druh (elektrony nebo díry) |
| **Elektrody** | Báze (B), Emitor (E), Kolektor (C) | Gate / Hradlo (G), Source / Zdroj (S), Drain / Odtok (D) |
| **Způsob řízení** | **Proudem** ($I_B \Rightarrow I_C$) | **Napětím / el. polem** ($U_{GS} \Rightarrow I_D$) |
| **Vstupní odpor** | Relativně malý ($\text{k}\Omega$) | Extrémně velký (JFET $10^9\,\Omega$, MOSFET $> 10^{12}\,\Omega$) |
| **Řídicí výkon (statický)** | Nenulový ($I_B \cdot U_{BE}$) | Prakticky nulový ($I_G \approx 0$) |
| **Zesilovací parametr** | Proudový zesilovací činitel $\beta$ ($h_{21E}$) | Strmost $S$ ($g_m$) |
| **Teplotní stabilita** | Riziko tepelné laviny (s teplotou roste proud $I_C$) | Výhodnější u výkonových MOSFETů (kladný teplotní součinitel $R_{DS(\text{on})}$ umožňuje snadné paralelní řazení) |
| **Citlivost na ESD** | Odolnější | MOSFET velmi citlivý na elektrostatický výboj |
| **Hustota integrace** | Nižší | Velmi vysoká (základ digitálních IO – technologie CMOS) |
| **Hlavní použití** | Analogové zesilovače, zdroje proudu, přesné lineární obvody | Integrované obvody (CPU, paměti), rychlé výkonové spínače (spínané zdroje, měniče), vstupní stupně s velkým vstupním odporem |
