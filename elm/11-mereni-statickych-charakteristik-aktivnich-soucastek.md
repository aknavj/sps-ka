# 11. Měření statických charakteristik aktivních součástek

> **Téma:** Statické (stejnosměrné) voltampérové charakteristiky aktivních součástek – měření polovodičových diod v propustném a závěrném směru, měření bipolárních tranzistorů (čtyřkvadrantová soustava charakteristik, pracovní bod, zbytkové proudy, saturační napětí a stejnosměrný zesilovací činitel) a přehled měření unipolárních tranzistorů a dalších aktivních součástek.

---

## 1. Základní pojmy a rozdělení aktivních součástek

**Statické charakteristiky** jsou závislosti elektrických veličin (především proudu na napětí, tzv. **voltampérové – V/A charakteristiky**) změřené **stejnosměrným (ss) proudem a napětím** při ustáleném tepelném stavu součástky. Udávají chování součástky v klidovém (stejnosměrném) režimu a slouží k určení souřadnic pracovního bodu, mezních hodnot i základních katalogových parametrů.

Mezi **aktivní součástky** patří:
- **elektronky** (vakuové diody, triody, pentody – dnes především ve speciální VF a audiotechnice),
- **polovodičové součástky** – diody (usměrňovací, spínací, Zenerovy, Schottkyho, LED), bipolární tranzistory (NPN, PNP), unipolární tranzistory (JFET, MOSFET), tyristory, triaky, diaky, integrované obvody (IO) aj.

> [!NOTE]
> Polovodičové diody a tranzistory mají silně nelineární charakteristiky závislé na teplotě. Při měření je nutné dbát na to, aby nedošlo k překročení dovoleného ztrátového výkonu $P_{\max}$ ani mezního proudu $I_{\max}$ a napětí $U_{\max}$.

---

## 2. Měření statické V/A charakteristiky diody

Statická charakteristika polovodičové diody $I_D = f(U_D)$ se měří odděleně v **propustném směru** (malá napětí, velké proudy, malý odpor diody) a v **závěrném směru** (velká napětí, velmi malé proudy řádu nA až $\mu\text{A}$, velmi velký odpor diody).

### Zapojení pro měření v propustném směru

V propustném směru má otevřená dioda malý odpor ($R_D$ v řádu jednotek až desítek ohmů). Používá se proto **zapojení pro měření malých odporů (metoda $a$)**, kde voltmetr měří přímo napětí na diodě a miliampérmetr je zapojen před voltmetrem:

```text
          R (dělič)
  (+) o─────┬───────┐       ┌────┐
            │       ▼       │ mA │
            │     ┌───┐     └─┬──┘
           ┌┴┐    │   ├───────┴──────┬──────┐
           │R│◄───┘   │              │      │
           └┬┘        │             (V)    ═▼═  Dioda D
            │         │              │      │
  (-) o─────┴─────────┴──────────────┴──────┘
```

- Nastavení napětí se provádí potenciometrem $R$ zapojeným jako dělič napětí (případně regulovatelným laboratorním zdrojem s proudovým omezením a ochranným rezistorem v sérii).
- Aby systematická chyba způsobená proudem tekoucím voltmetrem ($I_{\text{mA}} = I_D + I_V$) byla zanedbatelná (pod $1\,\%$), musí mít voltmetr dostatečně velký vnitřní odpor oproti odporu diody $R_d$:

$$
R_V \ge 100 \cdot R_d
$$

### Zapojení pro měření v závěrném směru

V závěrném směru je dioda zapojena opačně (katoda na $+$, anoda na $-$). Protože odpor diody v závěrném směru je velmi velký ($R_D$ v řádu $\text{M}\Omega$ až $\text{G}\Omega$), používá se **zapojení pro měření velkých odporů (metoda $b$)** – mikroampérmetr ($\mu\text{A}$ / nA) se zapojuje přímo do série s diodou a voltmetr se připojuje před mikroampérmetr (měří $U_D + U_A$, přičemž úbytek na mikroampérmetru je oproti desítkám voltů zanedbatelný). V sérii s diodou je vždy nutné zařadit **ochranný rezistor** pro omezení proudu v případě dosažení průrazného napětí $U_{BR}$.

### Průběh V/A charakteristiky diody

```text
                I [mA]
                ▲           /
                │          /  propustný směr
                │         /   (exponenciální nárůst)
                │        /
                │      _/
    U_BR        │    _/
 ───┼───────────┼───┴──────────────► U [V]
   /│  závěrný  │  0,6 V (Si)
  / │   směr    │
 │  │ (průraz)  │
```

- **Propustný směr ($U > 0$):** do prahového (kolenního) napětí $U_p$ protéká pouze zanedbatelný proud; po jeho překročení proud exponenciálně narůstá (Shockleyova rovnice $I = I_0 (e^{U/(n U_T)} - 1)$). Orientační prahová napětí:
  - křemíková dioda (Si): $U_p \approx 0{,}6\text{–}0{,}7\text{ V}$,
  - germaniová dioda (Ge): $U_p \approx 0{,}2\text{–}0{,}3\text{ V}$,
  - Schottkyho dioda: $U_p \approx 0{,}2\text{–}0{,}4\text{ V}$,
  - LED dioda: $U_p \approx 1{,}6\text{–}3{,}5\text{ V}$ (podle barvy).
- **Závěrný směr ($U < 0$):** protéká jen velmi malý závěrný proud $I_R$ (u Si řádu nA, u Ge řádu $\mu\text{A}$). Při dosažení **průrazného napětí** $U_{BR}$ (u Zenerovy diody označovaného jako Zenerovo napětí $U_Z$) dochází k lavinovému nebo Zenerovu průrazu a proud prudce roste. U běžných diod nesmí dojít k tepelnému průrazu.

---

## 3. Měření statických charakteristik bipolárního tranzistoru

Měření stejnosměrných charakteristik tranzistoru slouží k **určování souřadnic pracovního bodu** $Q = [I_{B0}, U_{BE0}, I_{C0}, U_{CE0}]$ a k ověření jeho katalogových parametrů. Nejčastěji se tranzistor měří v **zapojení se společným emitorem (SE)**, které se v praxi nejvíce používá.

### Co se u tranzistoru staticky měří

1. **Zbytkové proudy** ($I_{CE0}, I_{CER}, I_{CES}, I_{CEU}$, příp. $I_{CB0}$),
2. **Saturační napětí** ($U_{CE\text{sat}}$, $U_{BE\text{sat}}$),
3. **Stejnosměrný proudový zesilovací činitel** ($h_{21E}$ neboli $B$),
4. **Soustava stejnosměrných (statických) charakteristik** (čtyřkvadrantový diagram).

### Měřicí zapojení pro soustavu charakteristik (zapojení SE, NPN)

```text
  + o──┬───┐      ┌────┐    I_B                 I_C      ┌────┐      ┌───┬──o +
       │   ▼      │ μA │───►──┬────────┐     ┌────►──────┤ mA ├──────┤   ▼
      ┌┴┐┌───┐    └────┘      │        │  C  │           └────┘      │  ┌┴┐
  U_1 │R││   │               (V)    B ╭┴─────┴╮           │          │  │R│ U_2
      └┬┘└───┘               U_BE    ─┤  NPN  │          (V)        (V) └┬┘
       │                      │       ╰┬─────┬╯          U_CE        │   │
       │                      │        │  E  │ I_E        │          │   │
  - o──┴──────────────────────┴────────┴──▼──┴────────────┴──────────┴───┴──o -
```

- **Vstupní (bázový) obvod:** napájecí zdroj $U_1$ s děličem (potenciometrem $R$) nastavuje bázový proud $I_B$ měřený mikroampérmetrem (`μA`) a napětí $U_{BE}$ měřené voltmetrem (`V`).
- **Výstupní (kolektorový) obvod:** napájecí zdroj $U_2$ s děličem $R$ (a kontrolním voltmetrem) nastavuje kolektorové napětí $U_{CE}$ měřené voltmetrem (`V`) a kolektorový proud $I_C$ měřený miliampérmetrem (`mA`). Pro proudy platí $I_E = I_B + I_C$.

---

## 4. Čtyřkvadrantová soustava V/A charakteristik tranzistoru (SE)

Statické chování bipolárního tranzistoru v zapojení SE plně popisují čtyři vzájemně provázané charakteristiky, které se vynášejí do společného čtyřkvadrantového souřadného systému (osy: nahoru $I_C\,[\text{mA}]$, doprava $U_{CE}\,[\text{V}]$, doleva $I_B\,[\mu\text{A}]$, dolů $U_{BE}\,[\text{V}]$):

```text
                                I_C [mA]
                                   ▲
                 II. převodní      │  :    I. výstupní (I_B = konst.)
               I_C = f(I_B)   \    │  :  ┌────────────────── I_B3
                               \   │  : /─────────────────── I_B2
                                \  │  :/──────────────────── I_B1
                                 \ │  /───────────────────── I_B0
  I_B [µA] ◄──────────────────────┼─┴────────────────────────► U_CE [V]
                             ____/│    \  (čárkovaně: mez saturace)
                           _/     │     \___
                III. vstupní      │         \_______
               I_B = f(U_BE)      │    IV. zpětného působení
                                  ▼       U_BE = f(U_CE)
                               U_BE [V]
```

| Kvadrant | Název charakteristiky | Matematický zápis | Parametr (konst.) | Praktický význam |
| :---: | :--- | :--- | :--- | :--- |
| **I.** | **Výstupní** | $I_C = f(U_{CE})$ | $I_B = \text{konst.}$ | Volba pracovního bodu, saturační oblast, zatěžovací přímka, hyperbola $P_{C\max}$ |
| **II.** | **Převodní (proudová)** | $I_C = f(I_B)$ | $U_{CE} = \text{konst.}$ | Určení stejnosměrného ($h_{21E}$) a dynamického ($h_{21e}$) zesilovacího činitele |
| **III.** | **Vstupní** | $I_B = f(U_{BE})$ | $U_{CE} = \text{konst.}$ | Charakteristika přechodu B–E (podobná diodě), vstupní odpor |
| **IV.** | **Zpětného působení** | $U_{BE} = f(U_{CE})$ | $I_B = \text{konst.}$ | Zpětný vliv výstupního napětí na vstup (u křemíkových tranzistorů velmi malý) |

- V **I. kvadrantu** se zřetelně odděluje **oblast saturace** (vlevo od čárkované mezní křivky při malém $U_{CE}$, kde proud $I_C$ strmě roste z nuly) od **aktivní (lineární) oblasti**, kde křivky pro jednotlivé $I_B = \text{konst.}$ probíhají téměř vodorovně. Oblast bezpečného provozu je shora omezena **hyperbolou maximálního ztrátového výkonu**:

$$
P_{C\max} = U_{CE} \cdot I_C
$$

---

## 5. Zbytkové proudy tranzistoru

**Zbytkové proudy** jsou nežádoucí malé proudy tekoucí kolektorem v závěrném (zavřeném) stavu tranzistoru. Výrazně rostou s teplotou (přibližně se zdvojnásobí při každém zvýšení teploty o $8\text{–}10\,^\circ\text{C}$). Podle zapojení obvodu báze–emitor rozlišujeme čtyři základní zbytkové proudy kolektor–emitor:

| Označení | Stav obvodu báze–emitor (B–E) | Relativní velikost |
| :---: | :--- | :--- |
| **$I_{CE0}$** | Báze rozpojena ($I_B = 0$) | Největší ($I_{CE0} \approx (h_{21E} + 1)\cdot I_{CB0}$) |
| **$I_{CER}$** | Mezi B a E zapojen definovaný odpor $R_{BE}$ | Menší než $I_{CE0}$ |
| **$I_{CES}$** | Báze zkratována přímo na emitor ($U_{BE} = 0$, angl. *short*) | Menší než $I_{CER}$ |
| **$I_{CEU}$** (též $I_{CEX}$) | Na přechod B–E přiloženo závěrné předpětí $U_{R0}$ ($U_{BE} < 0$) | Nejmenší (blíží se $I_{CB0}$) |

Pro jejich velikost obecně platí nerovnost:

$$
I_{CB0} \lesssim I_{CEU} < I_{CES} < I_{CER} < I_{CE0}
$$

### Měřicí zapojení zbytkových proudů

```text
    ┌──────┐    ┌───┐         ┌───┐
    │      ├────┤ R ├────┬────┤ A ├────┐ C         Přepínatelné zapojení B-E:
    │ U_CE │    └───┘    │    └───┘  ╭─┴─╮        (1) rozpojeno  -> I_CE0 (I_B = 0)
    │      │            (V)        B │NPN│◄──┬──┬──┬──┐
    │      │             │           ╰─┬─╯   │  │  │  │
    └──────┘             │             │ E   o  │ ┌┴┐ │ (-)
       │                 │             │        │ │R│┌┴─┴┐ U_R0
       │                 │             │     o  │ │ ││   │
       └─────────────────┴─────────────┴─────┴──┴─┴─┴┴───┘ (+)
                                        I_B=0  zkrat R_BE  U_R0
```

- Zdroj $U_{CE}$ napájí přes ochranný rezistor kolektorový obvod, voltmetr `V` měří zkušební napětí $U_{CE}$ a citlivý mikroampérmetr (nebo pikoampérmetr) `A` měří příslušný zbytkový proud.
- Na vstupu B–E se podle měřeného parametru volí: rozpojená báze ($I_B = 0 \Rightarrow I_{CE0}$), přímý zkrat ($I_{CES}$), definovaný rezistor $R_{BE}$ ($I_{CER}$), nebo pomocný zdroj závěrného napětí $U_{R0}$ ($I_{CEU}$).

---

## 6. Saturační napětí a stejnosměrný zesilovací činitel

- **Stejnosměrný proudový zesilovací činitel ($h_{21E}$, resp. $B$ nebo $\beta_{DC}$):** je poměr kolektorového proudu k bázovému proudu v daném pracovním bodě (při předepsaném $U_{CE}$):

$$
h_{21E} = B = \left.\frac{I_C}{I_B}\right|_{U_{CE} = \text{konst.}}
$$

- **Saturační (nasycovací) napětí ($U_{CE\text{sat}}$, $U_{BE\text{sat}}$):** měří se při přebuzení tranzistoru do stavu plného sepnutí (obvykle se volí poměr $I_C / I_B = 10$ nebo $20$, výrazně menší než $h_{21E}$). U křemíkových spínacích tranzistorů dosahuje typicky $U_{CE\text{sat}} \approx 0{,}1\text{–}0{,}3\text{ V}$ a $U_{BE\text{sat}} \approx 0{,}7\text{–}0{,}9\text{ V}$.

---

## 7. Měření dalších aktivních součástek a charakterograf

- **Unipolární tranzistory (JFET, MOSFET):** jsou řízeny napětím $U_{GS}$ při prakticky nulovém proudu řídicí elektrody ($I_G \approx 0$). Měří se:
  - **převodní charakteristika** $I_D = f(U_{GS})$ při $U_{DS} = \text{konst.}$ – určuje se závěrné/prahové napětí ($U_P$, resp. $U_{GS(\text{th})}$) a proud $I_{DSS}$ při $U_{GS} = 0$,
  - **výstupní charakteristiky** $I_D = f(U_{DS})$ při $U_{GS} = \text{konst.}$ – ohmická (lineární) oblast a saturační oblast; u spínacích MOSFETů se z ohmické oblasti určuje odpor v sepnutém stavu $R_{DS(\text{on})} = U_{DS} / I_D$.
- **Tyristory a triaky:** měří se zápalné napětí a proud řídicí elektrody ($U_{GT}, I_{GT}$), přídržný proud $I_H$ a úbytek napětí v propustném směru $U_T$.
- **Charakterograf (osciloskopické měření charakteristik):** přístroj, který na součástku přivádí stupňovitý řídicí proud/napětí (např. $I_B$) a periodicky rozmítané (nebo pulzní) napětí $U_{CE}$ a na obrazovce v režimu **X–Y** zobrazí celou soustavu výstupních charakteristik najednou. Výhodou pulzního měření je minimální oteplování měřené součástky.
