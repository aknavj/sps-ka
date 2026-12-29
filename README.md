# Studijní materiály – SPŠ Karviná, Elektronické počítačové systémy (2010)

> **Téma:** Kompletní studijní a maturitní podklady odborných předmětů oboru **26-47-M/002 Elektronické počítačové systémy** (maturitní ročník 2010) v Markdownu a UTF-8.

## Rychlý rozcestník

| Sekce | Odkaz | Rozsah |
| :--- | :--- | :--- |
| **Oficiální osnovy a zadání** | [osnovy/maturitni-temata-2009.md](osnovy/maturitni-temata-2009.md) | Maturitní témata ELM, Elektronika, EPO (2009 i 2009/2010) a praktická maturita |
| **Maturitní otázky – Elektronika** | [elektronika/](#elektronika-130) | 30 otázek + 82 schémat a grafů |
| **Maturitní otázky – EPO** | [epo/](#elektronické-počítače--epo-135) | 35 otázek + 7 schémat a diagramů |
| **Maturitní otázky – ELM** | [elm/](#elektrotechnické-měření--elm-130) | 30 otázek s integrovanými schématy a vzorci |
| **Laboratorní protokoly a cvičení** | [protokoly/README.md](protokoly/README.md) | ELM (12 dok.), AUT – Automatizace (7 dok.), EPO / CIT (9 dok.) + 32 schémat a grafů |
| **Praktická maturita a příručky** | [prakticka-maturita/README.md](prakticka-maturita/README.md) | Příručka LPT portu, manuál Pascalu a praktické úlohy (ASM 8051, Pascal, Novell 4.1) |
| **Programování (PRV a EPO)** | [programovani/README.md](programovani/README.md) | Katalog + 40 zdrojových kódů (10× C, 18× Pascal, 12× ASM 8051) a instrukce Intel 8048 |

---

## Oficiální osnovy

- [Maturitní témata 2009 (ELM, Elektronika, EPO)](osnovy/maturitni-temata-2009.md) – seznam témat s přímými odkazy na vypracované otázky
- [Maturitní témata EPO 2009/2010 (25 témat)](osnovy/maturitni-temata-epo-2009-2010.md) – aktualizovaná osnova EPO s mapováním na vypracované okruhy
- [Praktická maturitní zkouška 2009 a zadání úloh EPO](osnovy/prakticka-maturita-2009.md) – 10 témat praktické maturity, bodové hodnocení a podrobná zadání úloh

---

## Laboratorní protokoly, praktická maturita a programování

### Laboratorní protokoly a zadání cvičení
- **[ELM – Elektrotechnické měření](protokoly/elm/README.md):** přehled 14 měřicích úloh + 11 laboratorních protokolů (odpory, RLC rezonance, 1f a 3f transformátor, 3f ASM, diody, tranzistory, RC články, AKO/MKO/BKO, elektroměr, vzájemná indukčnost, vnitřní odpor zdroje)
- **[AUT – Automatizace](protokoly/aut/README.md):** 7 laboratorních protokolů (statické a přechodové charakteristiky, převodníky, snímač teploty, dvoupolohová regulace, kombinační a sekvenční logické obvody, MH 7400)
- **[EPO / CIT – Číslicová technika a mikropočítače](protokoly/epo/README.md):** bezpečnostní a laboratorní předpisy, protokoly (AKO 555, AT89C52 ovládání 8 LED) a 6 sad zadání cvičení 2. a 3. ročníku

### Praktická maturita a příručky
- **[Přehled praktické maturity](prakticka-maturita/README.md):**
  - [Metodická příručka: Práce s paralelním portem LPT](prakticka-maturita/prirucka-paralelni-port-lpt.md)
  - [Manuál jazyka PASCAL](prakticka-maturita/manual-jazyka-pascal.md)
  - [Assembler 8051 – SS a krokový motor](prakticka-maturita/assembler-ss-a-krokovy-motor.md)
  - [Assembler 8051 – D/A převodník a řízení výstupů](prakticka-maturita/assembler-prevodnik-da-a-rizeni-vystupu.md)
  - [Assembler 8051 – Kódový zámek](prakticka-maturita/assembler-kodovy-zamek.md)
  - [Pascal – Motory a D/A převodník](prakticka-maturita/pascal-motory-a-prevodnik-da.md)
  - [Další úlohy a poznámky (Novell NetWare 4.1, 1f/3f motory, přehledové karty)](prakticka-maturita/dalsi-ulohy-a-poznamky.md)

### Programování – PRV a EPO
- **[Katalog zdrojových kódů](programovani/README.md):**
  - [Jazyk C (10 programů)](programovani/c.md) – paralelní port LPT, krokový motor, pila, obdélník, bitové operace, konzolové okno a menu
  - [Turbo Pascal (18 programů)](programovani/pascal.md) – krokové a SS motory, generátory průběhů (sinus, pila, schody), maticový a 7seg displej, PC Speaker, přerušení `INT 09h` a elektrotechnické výpočty
  - [Assembler Intel 8051 / AT89C51 (12 programů)](programovani/assembler-8051.md) – 1f/3f ASM měnič, krokový motor, 16seg displej, světelné noviny, matice 16×16, 32 LED řetězec, křižovatka, kódový zámek, blikač a zvuky přes D/A
  - [Instrukční soubor a architektura Intel 8048 (MCS-48)](programovani/instrukce-8048.md) – kompletní přehled instrukcí a registrů

---

## Elektronika (1–30)

| Č. | Otázka |
| :-: | :--- |
| 1 | [Elektrický obvod](elektronika/01-elektricky-obvod.md) |
| 2 | [Elektrická vodivost látek](elektronika/02-elektricka-vodivost-latek.md) |
| 3 | [Pasivní elektrické součástky](elektronika/03-pasivni-elektricke-soucastky.md) |
| 4 | [Polovodičový PN přechod, diody](elektronika/04-polovodicovy-pn-prechod-diody.md) |
| 5 | [Tranzistory](elektronika/05-tranzistory.md) |
| 6 | [Polovodičové spínací součástky](elektronika/06-polovodicove-spinaci-soucastky.md) |
| 7 | [Polovodičové součástky bez přechodu](elektronika/07-polovodicove-soucastky-bez-prechodu.md) |
| 8 | [Elektrický proud v plynech a ve vakuu](elektronika/08-elektricky-proud-v-plynech-a-ve-vakuu.md) |
| 9 | [Optoelektronické součástky](elektronika/09-optoelektronicke-soucastky.md) |
| 10 | [Obvody RC a RL](elektronika/10-obvody-rc-a-rl.md) |
| 11 | [Obvody RLC a rezonance](elektronika/11-obvody-rlc-a-rezonance.md) |
| 12 | [Harmonická analýza](elektronika/12-harmonicka-analyza.md) |
| 13 | [Usměrňovače](elektronika/13-usmernovace.md) |
| 14 | [Elektronické filtry](elektronika/14-elektronicke-filtry.md) |
| 15 | [Stabilizátory](elektronika/15-stabilizatory.md) |
| 16 | [Spínané zdroje napětí](elektronika/16-spinane-zdroje-napeti.md) |
| 17 | [Zesilovače](elektronika/17-zesilovace.md) |
| 18 | [Jednostupňový tranzistorový zesilovač](elektronika/18-jednostupnovy-tranzistorovy-zesilovac.md) |
| 19 | [Elektronický nízkofrekvenční zesilovač](elektronika/19-nizkofrekvencni-zesilovac.md) |
| 20 | [Vysokofrekvenční zesilovač](elektronika/20-vysokofrekvencni-zesilovac.md) |
| 21 | [Zpětná vazba zesilovače](elektronika/21-zpetna-vazba-zesilovace.md) |
| 22 | [Elektronický oscilátor](elektronika/22-elektronicky-oscilator.md) |
| 23 | [Elektronický generátor nesinusových kmitů](elektronika/23-generator-nesinusovych-kmitu.md) |
| 24 | [Elektronický klopný obvod](elektronika/24-elektronicky-klopny-obvod.md) |
| 25 | [Operační zesilovač (OZ)](elektronika/25-operacni-zesilovac.md) |
| 26 | [Elektromagnetické pole](elektronika/26-elektromagneticke-pole.md) |
| 27 | [Modulace a demodulace](elektronika/27-modulace-a-demodulace.md) |
| 28 | [Rozhlasový přijímač](elektronika/28-rozhlasovy-prijimac.md) |
| 29 | [Televizní technika](elektronika/29-televizni-technika.md) |
| 30 | [Zdroje a záznam signálu ve sdělovací technice](elektronika/30-zdroje-a-zaznam-signalu.md) |

---

## Elektronické počítače – EPO (1–35)

| Č. | Otázka |
| :-: | :--- |
| 1 | [Číselné soustavy](epo/01-ciselne-soustavy.md) |
| 2 | [Logické integrované obvody](epo/02-logicke-integrovane-obvody.md) |
| 3 | [Kombinační logické obvody](epo/03-kombinacni-logicke-obvody.md) |
| 4 | [Sekvenční obvody](epo/04-sekvencni-obvody.md) |
| 5 | [Rozdělení počítačů](epo/05-rozdeleni-pocitacu.md) |
| 6 | [Osmibitové mikropočítače](epo/06-osmibitove-mikropocitace.md) |
| 7 | [Jazyk symbolických adres (JSA)](epo/07-jazyk-symbolickych-adres.md) |
| 8 | [Podpůrné obvody](epo/08-podpurne-obvody.md) |
| 9 | [Přerušení v mikropočítači](epo/09-preruseni-v-mikropocitaci.md) |
| 10 | [Sběrnice mikropočítačů](epo/10-sbernice-mikropocitacu.md) |
| 11 | [Paměti v počítačích](epo/11-pameti-v-pocitacich.md) |
| 12 | [16bitové a vícebitové procesory](epo/12-16-a-vicebitove-procesory.md) |
| 13 | [Jednočipové mikropočítače](epo/13-jednocipove-mikropocitace.md) |
| 14 | [Převodníky D/A a A/D – princip, druhy, vlastnosti](epo/14-prevodniky-da-ad.md) |
| 15 | [Sběrnice počítačů PC – typy, architektura a vlastnosti](epo/15-sbernice-pocitacu-pc.md) |
| 16 | [Videokarty, grafika počítačů](epo/16-videokarty-grafika-pc.md) |
| 17 | [Řadiče disků pro PC](epo/17-radice-disku-pro-pc.md) |
| 18 | [Disky pro počítače PC – FD, HD, optické disky, SSD a organizace dat](epo/18-disky-pro-pocitace-pc.md) |
| 19 | [Síťové karty pro PC](epo/19-sitove-karty-pro-pc.md) |
| 20 | [Speciální karty pro PC – zvuková karta, modem, TV a rozhlasová karta](epo/20-specialni-karty-pro-pc.md) |
| 21 | [Monitory a displeje](epo/21-monitory-a-displeje.md) |
| 22 | [Periferie počítačů – vstupní, výstupní zařízení a rozhraní](epo/22-periferie-pocitacu.md) |
| 23 | [Lokální počítačové sítě – hardware](epo/23-lokalni-pocitacove-site-hardware.md) |
| 24 | [Lokální počítačové sítě – software](epo/24-lokalni-pocitacove-site-software.md) |
| 25 | [Počítačové sítě typu Peer-to-Peer – princip malých sítí, software](epo/25-pocitacove-site-peer-to-peer.md) |
| 26 | [Počítačová síť Server–Client – LAN, WAN, MAN, Internet, VoIP](epo/26-pocitacova-sit-server-client.md) |
| 27 | [Pracovní stanice v počítačové síti – vlastnosti, disková/bezdisková stanice, start](epo/27-pracovni-stanice-v-pocitacove-siti.md) |
| 28 | [File server v počítačové síti – úloha serveru v síti, typy serverů](epo/28-file-server-v-pocitacove-siti.md) |
| 29 | [Základní desky](epo/29-zakladni-desky.md) |
| 30 | [Logický analyzátor](epo/30-logicky-analyzator.md) |
| 31 | [Digitální signální osciloskopy](epo/31-digitalni-signalni-osciloskopy.md) |
| 32 | [Obvody MICROWIRE a I²C](epo/32-obvody-microwire-a-i2c.md) |
| 33 | [Integrovaný měřicí systém GPIB](epo/33-integrovany-merici-system-gpib.md) |
| 34 | [Programovatelný automat PLC](epo/34-programovatelny-automat-plc.md) |
| 35 | [Digitální signálový procesor (DSP)](epo/35-digitalni-signalovy-procesor.md) |

---

## Elektrotechnické měření – ELM (1–30)

| Č. | Otázka |
| :-: | :--- |
| 1 | [Chyby měření elektrických veličin](elm/01-chyby-mereni-elektrickych-velicin.md) |
| 2 | [Analogové měřicí soustavy](elm/02-analogove-merici-soustavy.md) |
| 3 | [Měření napětí a proudu](elm/03-mereni-napeti-a-proudu.md) |
| 4 | [Měření odporů](elm/04-mereni-odporu.md) |
| 5 | [Měření kapacit](elm/05-mereni-kapacit.md) |
| 6 | [Měření indukčností](elm/06-mereni-indukcnosti.md) |
| 7 | [Měření výkonu a energie](elm/07-mereni-vykonu-a-energie.md) |
| 8 | [Měření rezonančních křivek](elm/08-mereni-rezonancnich-krivek.md) |
| 9 | [Měření činitele jakosti a ztrátového činitele](elm/09-mereni-cinitele-jakosti-a-ztratoveho-cinitele.md) |
| 10 | [Měření na elektronických zesilovačích](elm/10-mereni-na-elektronickych-zesilovacich.md) |
| 11 | [Měření statických charakteristik aktivních součástek](elm/11-mereni-statickych-charakteristik-aktivnich-soucastek.md) |
| 12 | [Měření dynamických charakteristik aktivních součástek](elm/12-mereni-dynamickych-charakteristik-aktivnich-soucastek.md) |
| 13 | [Elektronické generátory signálů](elm/13-elektronicke-generatory-signalu.md) |
| 14 | [Stejnosměrné elektronické analogové voltmetry](elm/14-stejnosmerne-elektronicke-analogove-voltmetry.md) |
| 15 | [Střídavé elektronické analogové voltmetry](elm/15-stridave-elektronicke-analogove-voltmetry.md) |
| 16 | [Elektronické číslicové voltmetry](elm/16-elektronicke-cislicove-voltmetry.md) |
| 17 | [Elektronické čítače](elm/17-elektronicke-citace.md) |
| 18 | [Elektronické osciloskopy](elm/18-elektronicke-osciloskopy.md) |
| 19 | [Měření zkreslení signálů](elm/19-mereni-zkresleni-signalu.md) |
| 20 | [Měření modulace signálu](elm/20-mereni-modulace-signalu.md) |
| 21 | [Měření frekvence a periody signálu](elm/21-mereni-frekvence-a-periody-signalu.md) |
| 22 | [Měření fázového posuvu signálů](elm/22-mereni-fazoveho-posuvu-signalu.md) |
| 23 | [Měření imitancí obvodů](elm/23-mereni-imitanci-obvodu.md) |
| 24 | [Elektronické Q-metry](elm/24-elektronicke-q-metry.md) |
| 25 | [Měření magnetických veličin a materiálů](elm/25-mereni-magnetickych-velicin-a-materialu.md) |
| 26 | [Měření netočivých elektrických strojů](elm/26-mereni-netocivych-elektrickych-stroju.md) |
| 27 | [Měření točivých elektrických strojů stejnosměrných](elm/27-mereni-tocivych-elektrickych-stroju-stejnosmernych.md) |
| 28 | [Měření točivých elektrických strojů (synchronních)](elm/28-mereni-tocivych-elektrickych-stroju-synchronnich.md) |
| 29 | [Měření točivých elektrických strojů asynchronních](elm/29-mereni-tocivych-elektrickych-stroju-asynchronnich.md) |
| 30 | [Měření elektrických přístrojů](elm/30-mereni-elektrickych-pristroju.md) |
