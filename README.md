# Maturitní otázky – Elektronické počítačové systémy (SPŠ Karviná, 2009/2010)

Kompletní přepis, oprava a doplnění vypracovaných maturitních otázek ze střední průmyslové školy (obor **Elektronické počítačové systémy**, maturitní ročník **2009/2010**) převedený z původních dokumentů Word (`.doc`) a ručně psaných skenů (`.gif`/`.jpg`) do čistého Markdownu.

## Co bylo provedeno

- **Převod do Markdownu:** Všech 95 otázek (30 z Elektroniky, 35 z EPO a 30 z ELM) bylo převedeno do jednotného formátu s přehlednou strukturou nadpisů, srovnávacími tabulkami, matematickými vzorci v LaTeXu (`$...$`, `$$...$$`) a blokovými schématy.
- **Zachování a čištění podkladů:** Původní schémata, grafy a skeny byly extrahovány do složek `elektronika/obrazky/`, `epo/obrazky/` a `elm/obrazky/`. Drobné obrázky vzorců z Editoru rovnic byly přepsány do čistého LaTeXu a odstraněny zkopírované chybné hlavičky z Wordu.
- **Odborné opravy:** Opraveny překlepy i faktické nepřesnosti z původních zápisků (např. elektrody unipolárních tranzistorů G/S/D, duplicitní nadpis synchronního čítače, syntaxe instrukcí 8051, poloduplex I²C a GPIB, 48bitová MAC adresa, drobné přepisy ve vzorcích u můstků a $h/y$-parametrů v ELM apod.).
- **Přepis ručně psaných skenů:** Celý předmět **ELM (č. 1–30, 35 skenů)** i otázky **EPO č. 3** (3 skeny) a **EPO č. 14** (2 skeny) byly kompletně přepsány do strukturovaného textu a doplněny o chybějící okruhy, přičemž všechny původní skeny zůstaly vloženy přímo v dokumentech.
- **Dopracování nedokončených otázek:** Kompletně dokončeny soubory označené v archivu jako `neni hotove` (**Elektronika č. 14**, **EPO č. 15, 17, 18**) i nedopsané či velmi stručné otázky (např. useknutá sekce o 8253 v EPO č. 8, prázdná schémata v EPO č. 2 a 4, stručné podklady v Elektronika č. 15, 23, 27, 28 a EPO č. 1, 10, 25, 27, 28).
- **Doplnění chybějících otázek:** Tři otázky, které v původních archivech z roku 2010 zcela chyběly, byly nově zpracovány podle logické návaznosti osnov oboru EPS (označeny v hlavičce poznámkou):
  - **Elektronika č. 16** – *Napájecí zdroje*
  - **Elektronika č. 19** – *Vícestupňový a výkonový (nízkofrekvenční) zesilovač*
  - **EPO č. 13** – *32-bitové a 64-bitové počítače (procesory)*

---

## Elektronika (1–30)

| Č. | Otázka | Stav oproti archivu 2010 |
| :-: | :--- | :--- |
| 1 | [Elektrický obvod](elektronika/01-elektricky-obvod.md) | Převedeno a doplněno |
| 2 | [Elektrická vodivost látek](elektronika/02-elektricka-vodivost-latek.md) | Převedeno a doplněno |
| 3 | [Pasivní elektrické součástky](elektronika/03-pasivni-elektricke-soucastky.md) | Převedeno a doplněno |
| 4 | [Polovodičový PN přechod, diody](elektronika/04-polovodicovy-pn-prechod-diody.md) | Převedeno a doplněno |
| 5 | [Tranzistory](elektronika/05-tranzistory.md) | Převedeno, opraveno a doplněno |
| 6 | [Polovodičové spínací součástky](elektronika/06-polovodicove-spinaci-soucastky.md) | Převedeno a doplněno |
| 7 | [Polovodičové součástky bez přechodu](elektronika/07-polovodicove-soucastky-bez-prechodu.md) | Převedeno a doplněno |
| 8 | [Elektrický proud v plynech a ve vakuu](elektronika/08-elektricky-proud-v-plynech-a-ve-vakuu.md) | Převedeno a doplněno |
| 9 | [Optoelektronické součástky](elektronika/09-optoelektronicke-soucastky.md) | Převedeno a doplněno |
| 10 | [Obvody RC a RL](elektronika/10-obvody-rc-a-rl.md) | Převedeno a doplněno |
| 11 | [Obvody RLC a rezonance](elektronika/11-obvody-rlc-a-rezonance.md) | Převedeno a doplněno |
| 12 | [Harmonická analýza](elektronika/12-harmonicka-analyza.md) | Převedeno a doplněno |
| 13 | [Usměrňovače](elektronika/13-usmernovace.md) | Převedeno a doplněno |
| 14 | [Elektronické filtry](elektronika/14-elektronicke-filtry.md) | **Dopracováno** (původně `neni hotove`) |
| 15 | [Stabilizátory](elektronika/15-stabilizatory.md) | Převedeno a rozšířeno |
| 16 | [Napájecí zdroje](elektronika/16-napajeci-zdroje.md) | **Nově doplněno** (chybělo v archivu) |
| 17 | [Zesilovače](elektronika/17-zesilovace.md) | Převedeno a doplněno |
| 18 | [Jednostupňový tranzistorový zesilovač](elektronika/18-jednostupnovy-tranzistorovy-zesilovac.md) | Převedeno a doplněno |
| 19 | [Vícestupňový a výkonový (nízkofrekvenční) zesilovač](elektronika/19-vicestupnovy-a-vykonovy-zesilovac.md) | **Nově doplněno** (chybělo v archivu) |
| 20 | [Vysokofrekvenční zesilovač](elektronika/20-vysokofrekvencni-zesilovac.md) | Převedeno, opraveno a doplněno |
| 21 | [Zpětná vazba zesilovače](elektronika/21-zpetna-vazba-zesilovace.md) | Převedeno a doplněno |
| 22 | [Elektronický oscilátor](elektronika/22-elektronicky-oscilator.md) | Převedeno a doplněno |
| 23 | [Elektronický generátor nesinusových kmitů](elektronika/23-generator-nesinusovych-kmitu.md) | Převedeno a rozšířeno |
| 24 | [Elektronický klopný obvod](elektronika/24-elektronicky-klopny-obvod.md) | Převedeno a doplněno |
| 25 | [Operační zesilovač (OZ)](elektronika/25-operacni-zesilovac.md) | Převedeno a doplněno |
| 26 | [Elektromagnetické pole](elektronika/26-elektromagneticke-pole.md) | Převedeno a doplněno |
| 27 | [Modulace a demodulace](elektronika/27-modulace-a-demodulace.md) | Převedeno a výrazně rozšířeno |
| 28 | [Rozhlasový přijímač](elektronika/28-rozhlasovy-prijimac.md) | Převedeno a výrazně rozšířeno |
| 29 | [Televizní technika](elektronika/29-televizni-technika.md) | Převedeno a doplněno |
| 30 | [Zdroje a záznam signálu ve sdělovací technice](elektronika/30-zdroje-a-zaznam-signalu.md) | Převedeno a doplněno |

---

## Elektronické počítače – EPO (1–35)

| Č. | Otázka | Stav oproti archivu 2010 |
| :-: | :--- | :--- |
| 1 | [Číselné soustavy](epo/01-ciselne-soustavy.md) | Převedeno a výrazně rozšířeno |
| 2 | [Logické integrované obvody](epo/02-logicke-integrovane-obvody.md) | Převedeno a doplněno (chybějící zapojení) |
| 3 | [Kombinační logické obvody](epo/03-kombinacni-logicke-obvody.md) | **Přepsáno ze 3 skenů** + doplněno |
| 4 | [Sekvenční obvody](epo/04-sekvencni-obvody.md) | Převedeno, opraveno a doplněno |
| 5 | [Rozdělení počítačů](epo/05-rozdeleni-pocitacu.md) | Převedeno a doplněno |
| 6 | [Osmibitové mikropočítače](epo/06-osmibitove-mikropocitace.md) | Převedeno a doplněno |
| 7 | [Jazyk symbolických adres (JSA)](epo/07-jazyk-symbolickych-adres.md) | Převedeno, opraveno a doplněno |
| 8 | [Podpůrné obvody](epo/08-podpurne-obvody.md) | Převedeno a dokončeno (8253, 8251, 8259, 8237) |
| 9 | [Přerušení v mikropočítači](epo/09-preruseni-v-mikropocitaci.md) | Převedeno a doplněno |
| 10 | [Sběrnice mikropočítačů](epo/10-sbernice-mikropocitacu.md) | Převedeno a rozšířeno |
| 11 | [Paměti v počítačích](epo/11-pameti-v-pocitacich.md) | Převedeno a doplněno |
| 12 | [16bitové počítače](epo/12-16-bitove-pocitace.md) | Převedeno, opraveno a doplněno |
| 13 | [32-bitové a 64-bitové počítače (procesory)](epo/13-32-bitove-a-64-bitove-pocitace.md) | **Nově doplněno** (chybělo v archivu) |
| 14 | [Převodníky D/A a A/D – princip, druhy, vlastnosti](epo/14-prevodniky-da-ad.md) | **Přepsáno ze 2 skenů** + doplněno |
| 15 | [Sběrnice počítačů PC – typy, architektura a vlastnosti](epo/15-sbernice-pocitacu-pc.md) | **Dopracováno** (původně `neni hotove`) |
| 16 | [Videokarty, grafika počítačů](epo/16-videokarty-grafika-pc.md) | Převedeno a doplněno |
| 17 | [Řadiče disků pro PC](epo/17-radice-disku-pro-pc.md) | **Dopracováno** (původně `neni hotove`) |
| 18 | [Disky pro počítače PC – FD, HD, optické disky, SSD a organizace dat](epo/18-disky-pro-pocitace-pc.md) | **Dopracováno** (původně `neni hotove`) |
| 19 | [Síťové karty pro PC](epo/19-sitove-karty-pro-pc.md) | Převedeno, opraveno a doplněno |
| 20 | [Speciální karty pro PC – zvuková karta, modem, TV a rozhlasová karta](epo/20-specialni-karty-pro-pc.md) | Převedeno a doplněno |
| 21 | [Monitory a displeje](epo/21-monitory-a-displeje.md) | Převedeno a doplněno |
| 22 | [Periferie počítačů – vstupní, výstupní zařízení a rozhraní](epo/22-periferie-pocitacu.md) | Převedeno a doplněno |
| 23 | [Lokální počítačové sítě – hardware](epo/23-lokalni-pocitacove-site-hardware.md) | Převedeno a doplněno |
| 24 | [Lokální počítačové sítě – software](epo/24-lokalni-pocitacove-site-software.md) | Převedeno a doplněno |
| 25 | [Počítačové sítě typu Peer-to-Peer – princip malých sítí, software](epo/25-pocitacove-site-peer-to-peer.md) | Převedeno a rozšířeno |
| 26 | [Počítačová síť Server–Client – LAN, WAN, MAN, Internet, VoIP](epo/26-pocitacova-sit-server-client.md) | Převedeno, opraveno a doplněno |
| 27 | [Pracovní stanice v počítačové síti – vlastnosti, disková/bezdisková stanice, start](epo/27-pracovni-stanice-v-pocitacove-siti.md) | Převedeno a výrazně rozšířeno |
| 28 | [File server v počítačové síti – úloha serveru v síti, typy serverů](epo/28-file-server-v-pocitacove-siti.md) | Převedeno a výrazně rozšířeno |
| 29 | [Základní desky](epo/29-zakladni-desky.md) | Převedeno, opraveno a doplněno |
| 30 | [Logický analyzátor](epo/30-logicky-analyzator.md) | Převedeno a doplněno |
| 31 | [Digitální signální osciloskopy](epo/31-digitalni-signalni-osciloskopy.md) | Převedeno, opraveno a doplněno |
| 32 | [Obvody MICROWIRE a I²C](epo/32-obvody-microwire-a-i2c.md) | Převedeno, opraveno a doplněno |
| 33 | [Integrovaný měřicí systém GPIB](epo/33-integrovany-merici-system-gpib.md) | Převedeno, opraveno a doplněno |
| 34 | [Programovatelný automat PLC](epo/34-programovatelny-automat-plc.md) | Převedeno, opraveno a doplněno |
| 35 | [Digitální signálový procesor (DSP)](epo/35-digitalni-signalovy-procesor.md) | Převedeno a doplněno |

---

## Elektrotechnické měření – ELM (1–30)

> Všech 30 otázek bylo kompletně zachováno v původním archivu `elm.zip` ve formě 35 ručně psaných skenů (stránky jsou vloženy na konci každého souboru). Všechny poznámky byly přepsány do Markdownu/LaTeXu, opraveny a doplněny o chybějící středoškolské učivo.

| Č. | Otázka | Stav oproti archivu 2010 |
| :-: | :--- | :--- |
| 1 | [Chyby měření elektrických veličin](elm/01-chyby-mereni-elektrickych-velicin.md) | Přepsáno ze skenu a doplněno |
| 2 | [Analogové měřicí soustavy](elm/02-analogove-merici-soustavy.md) | Přepsáno ze 2 skenů a doplněno |
| 3 | [Měření napětí a proudu](elm/03-mereni-napeti-a-proudu.md) | Přepsáno ze 2 skenů, opraveno a doplněno |
| 4 | [Měření odporů](elm/04-mereni-odporu.md) | Přepsáno ze skenu a doplněno |
| 5 | [Měření kapacit](elm/05-mereni-kapacit.md) | Přepsáno ze 2 skenů, opraveno a doplněno |
| 6 | [Měření indukčností](elm/06-mereni-indukcnosti.md) | Přepsáno ze 2 skenů, opraveno a doplněno |
| 7 | [Měření výkonu a energie](elm/07-mereni-vykonu-a-energie.md) | Přepsáno ze skenu, opraveno a doplněno |
| 8 | [Měření rezonančních křivek](elm/08-mereni-rezonancnich-krivek.md) | Přepsáno ze skenu a doplněno |
| 9 | [Měření činitele jakosti a ztrátového činitele](elm/09-mereni-cinitele-jakosti-a-ztratoveho-cinitele.md) | Přepsáno ze skenu, opraveno a doplněno |
| 10 | [Měření na elektronických zesilovačích](elm/10-mereni-na-elektronickych-zesilovacich.md) | Přepsáno ze skenu a doplněno |
| 11 | [Měření statických charakteristik aktivních součástek](elm/11-mereni-statickych-charakteristik-aktivnich-soucastek.md) | Přepsáno ze skenu a doplněno |
| 12 | [Měření dynamických charakteristik aktivních součástek](elm/12-mereni-dynamickych-charakteristik-aktivnich-soucastek.md) | Přepsáno ze skenu, opraveno a doplněno |
| 13 | [Elektronické generátory signálů](elm/13-elektronicke-generatory-signalu.md) | Přepsáno ze skenu, opraveno a doplněno |
| 14 | [Stejnosměrné elektronické analogové voltmetry](elm/14-stejnosmerne-elektronicke-analogove-voltmetry.md) | Přepsáno ze skenu a doplněno |
| 15 | [Střídavé elektronické analogové voltmetry](elm/15-stridave-elektronicke-analogove-voltmetry.md) | Přepsáno ze skenu a výrazně rozšířeno |
| 16 | [Elektronické číslicové voltmetry](elm/16-elektronicke-cislicove-voltmetry.md) | Přepsáno ze skenu a doplněno |
| 17 | [Elektronické čítače](elm/17-elektronicke-citace.md) | Přepsáno ze skenu a doplněno |
| 18 | [Elektronické osciloskopy](elm/18-elektronicke-osciloskopy.md) | Přepsáno ze skenu a doplněno |
| 19 | [Měření zkreslení signálů](elm/19-mereni-zkresleni-signalu.md) | Přepsáno ze skenu a doplněno |
| 20 | [Měření modulace signálu](elm/20-mereni-modulace-signalu.md) | Přepsáno ze skenu, upřesněno a doplněno |
| 21 | [Měření frekvence a periody signálu](elm/21-mereni-frekvence-a-periody-signalu.md) | Přepsáno ze skenu a doplněno |
| 22 | [Měření fázového posuvu signálů](elm/22-mereni-fazoveho-posuvu-signalu.md) | Přepsáno ze skenu a doplněno |
| 23 | [Měření imitancí obvodů](elm/23-mereni-imitanci-obvodu.md) | Přepsáno ze skenu, opraveno a doplněno |
| 24 | [Elektronické Q-metry](elm/24-elektronicke-q-metry.md) | Přepsáno ze skenu a doplněno |
| 25 | [Měření magnetických veličin a materiálů](elm/25-mereni-magnetickych-velicin-a-materialu.md) | Přepsáno ze skenu a doplněno |
| 26 | [Měření netočivých elektrických strojů](elm/26-mereni-netocivych-elektrickych-stroju.md) | Přepsáno ze skenu a doplněno |
| 27 | [Měření točivých elektrických strojů stejnosměrných](elm/27-mereni-tocivych-elektrickych-stroju-stejnosmernych.md) | Přepsáno ze skenu a doplněno |
| 28 | [Měření točivých elektrických strojů (synchronních)](elm/28-mereni-tocivych-elektrickych-stroju-synchronnich.md) | Přepsáno ze skenu, upřesněno a doplněno |
| 29 | [Měření točivých elektrických strojů asynchronních](elm/29-mereni-tocivych-elektrickych-stroju-asynchronnich.md) | Přepsáno ze skenu a doplněno |
| 30 | [Měření elektrických přístrojů](elm/30-mereni-elektrickych-pristroju.md) | Přepsáno ze 2 skenů a doplněno |
