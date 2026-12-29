# 27. Modulace a demodulace

> **Téma:** Význam modulace, analogové spojité modulace (AM, FM, PM), impulsní modulace (PAM, PWM, PFM, PPM, PCM), digitální klíčování (ASK, FSK, PSK, QAM) a principy demodulace.

## 1. Význam modulace ve sdělovací technice

**Modulace** je proces, při kterém se jeden nebo více parametrů **nosného signálu** (obvykle vysokofrekvenční harmonické vlny nebo sledu impulsů) mění v závislosti na okamžité hodnotě užitečného **modulačního (informačního) signálu** (řeč, hudba, obraz, digitální data).

**Proč nelze nízkofrekvenční signál přímo vysílat anténou:**
1. **Rozměry antén:** Pro akustický signál o kmitočtu $f = 1\text{ kHz}$ je vlnová délka $\lambda = \frac{c}{f} = 300\text{ km}$, takže půlvlnný dipól by musel být dlouhý $150\text{ km}$ – prakticky nerealizovatelné.
2. **Účinnost vyzařování:** Nízkofrekvenční signály se z antény téměř nevyzařují do prostoru.
3. **Kmitočtový multiplex (současný přenos více stanic):** Přenesením různých nízkofrekvenčních signálů na různé nosné kmitočty lze současně vysílat stovky rozhlasových a televizních stanic bez vzájemného rušení; přijímač si pak naladěním vybere jen požadovanou stanici.

---

## 2. Analogové spojité modulace

Harmonická nosná vlna má obecný tvar:
$$u_n(t) = U_n \cdot \sin(\omega_n t + \varphi_0)$$
Podle toho, který ze tří parametrů nosné vlny měníme (amplitudu $U_n$, kmitočet $\omega_n$ nebo fázi $\varphi_0$), rozlišujeme **AM**, **FM** a **PM**.

### 2.1 Amplitudová modulace (AM)

Při **amplitudové modulaci** se mění **amplituda nosné vlny** v závislosti na okamžité hodnotě modulačního signálu, zatímco kmitočet a fáze zůstávají konstantní.

![Časové průběhy amplitudové modulace: a) nosná vlna, b) modulační signál, c) a d) modulovaná vlna AM s různou hloubkou modulace](obrazky/27-obr-01.png)

Pro harmonický modulační signál $u_m(t) = U_m \cos(\omega_m t)$ je rovnice AM vlny:
$$u_{\text{AM}}(t) = U_n \left[1 + m \cos(\omega_m t)\right] \cos(\omega_n t)$$

#### Hloubka (činitel) modulace $m$
Udává, jak výrazně se mění amplituda nosné vlny:
$$m = \frac{U_m}{U_n} = \frac{U_{\max} - U_{\min}}{U_{\max} + U_{\min}} \qquad (\text{často v } \%, \text{ tj. } m \cdot 100\,\%)$$
- Pro nezkreslený přenos musí platit **$0 < m \le 1$** ($0\text{–}100\,\%$).
- Při **$m > 1$** dochází k **přemodulování** – obálka se protíná a při běžné obálkové demodulaci vzniká silné zkreslení a rušení sousedních kanálů.

#### Kmitočtové spektrum AM a šířka pásma
Rozložením součinu kosinů dostaneme tři spektrální složky:
$$u_{\text{AM}}(t) = U_n \cos(\omega_n t) + \frac{m U_n}{2} \cos\big((\omega_n - \omega_m)t\big) + \frac{m U_n}{2} \cos\big((\omega_n + \omega_m)t\big)$$
1. **Nosná vlna** na kmitočtu $f_n$ (nenese žádnou informaci, avšak spotřebovává většinu vysílacího výkonu – i při $m = 1$ nese nosná $66{,}7\,\%$ celkového výkonu!).
2. **Dolní postranní pásmo (LSB)** v rozsahu $\langle f_n - f_{m,\max},\; f_n \rangle$.
3. **Horní postranní pásmo (USB)** v rozsahu $\langle f_n,\; f_n + f_{m,\max} \rangle$.

Celková **šířka pásma** AM signálu je dvojnásobkem nejvyššího modulačního kmitočtu:
$$B_{\text{AM}} = 2 \cdot f_{m,\max}$$
Např. v AM rozhlase (DV, SV, KV) je kanálová rozteč $9\text{ kHz}$, takže přenášený NF signál je omezen na $f_{m,\max} = 4{,}5\text{ kHz}$.

#### Varianty amplitudové modulace
- **AM (DSB-FC):** klasická AM s plnou nosnou a oběma postranními pásmy (rozhlas DV, SV, KV; jednoduchý přijímač, ale nízká energetická účinnost).
- **DSB (DSB-SC):** obě postranní pásma s **potlačenou nosnou** (šetří výkon, vyžaduje synchronní demodulátor).
- **SSB (Single Sideband):** **jedno postranní pásmo** s potlačenou nosnou – poloviční šířka pásma ($B = f_{m,\max}$) a veškerý výkon vysílače je soustředěn do užitečné informace (radioamatéři, letecká a námořní komunikace).
- **VSB (Vestigial Sideband):** částečně potlačené jedno postranní pásmo (používáno u analogového TV obrazového signálu).

**Nevýhody AM:** velká citlivost na atmosférické a průmyslové rušení (rušivé impulsy se přímo přičítají k amplitudě signálu) a nízká energetická účinnost.

---

### 2.2 Frekvenční (FM) a fázová modulace (PM)

Oba typy patří mezi tzv. **úhlové modulace**, při kterých zůstává amplituda nosné vlny **konstantní**.

#### Frekvenční modulace (FM)
Při **frekvenční modulaci** se mění **okamžitý kmitočet nosné vlny** přímo úměrně okamžitému napětí modulačního signálu:
$$f(t) = f_n + \Delta f \cdot \frac{u_m(t)}{U_m}$$

![Časové průběhy frekvenční modulace: a) nosná vlna, b) modulační signál, c) frekvenčně modulovaná vlna FM](obrazky/27-obr-02.png)

- **Kmitočtový (frekvenční) zdvih $\Delta f$:** největší odchylka okamžitého kmitočtu od klidového kmitočtu nosné vlny $f_n$, odpovídající maximální amplitudě modulačního signálu (pro VKV FM rozhlas je normalizován na $\Delta f = \pm 75\text{ kHz}$).
- **Index frekvenční modulace ($M$ nebo $\beta_{\text{FM}}$):**
  $$M = \frac{\Delta f}{f_m}$$
- **Šířka pásma FM signálu (Carsonovo pravidlo):** Spektrum FM vlny tvoří teoreticky nekonečná řada postranních kmitočtů $f_n \pm k \cdot f_m$ (daných Besselovými funkcemi). Pro přenos cca $98\,\%$ výkonu stačí šířka pásma daná **Carsonovým pravidlem**:
  $$B_{\text{FM}} \approx 2 \cdot (\Delta f + f_{m,\max})$$
  Pro VKV stereofonní rozhlas ($\Delta f = 75\text{ kHz}$, nejvyšší kmitočet stereofonního multiplexního signálu $f_{m,\max} \approx 53\text{ kHz}$, s RDS $57\text{ kHz}$) je potřebná šířka pásma asi **$240\text{ kHz}$** (resp. $200\text{–}300\text{ kHz}$).
- Protože FM vyžaduje mnohem širší pásmo než AM, používá se až od pásma **VKV ($f_n > 30\text{ MHz}$)**, zejména v rozhlasovém pásmu $87{,}5\text{–}108\text{ MHz}$.
- **Hlavní výhoda FM:** **velmi malý vliv rušení** na jakost přenášeného NF signálu – amplitudové rušivé špičky se před demodulátorem jednoduše oříznou v **omezovači amplitudy**, aniž by se poškodila informace uložená v kmitočtu.

#### Fázová modulace (PM)
Při **fázové modulaci** se mění **fáze nosné vlny** přímo úměrně okamžité hodnotě modulačního signálu (změna kmitočtu je pak úměrná derivaci modulačního signálu). S FM je úzce spjata (FM lze vyrobit pomocí fázového modulátoru po předchozí integraci modulačního signálu).

---

## 3. Impulsní modulace

U impulsních modulací není nosnou vlnou sinusovka, ale **periodický sled obdélníkových impulsů**.

![Porovnání časových průběhů impulsních modulací: PWM, PFM a PPM](obrazky/27-obr-03.png)

- **PAM (Pulse Amplitude Modulation – impulsová amplitudová):** mění se výška (amplituda) impulsů podle vzorků modulačního signálu (první krok digitalizace).
- **PWM / PŠM (Pulse Width Modulation – impulsová šířková):** mění se šířka (střída) impulsů při konstantní periodě a amplitudě. Široké využití ve **spínaných zdrojích**, regulaci výkonu motorů a LED a ve **zesilovačích třídy D**.
- **PFM (Pulse Frequency Modulation – impulsová frekvenční):** mění se opakovací kmitočet impulsů při konstantní šířce impulsu.
- **PPM (Pulse Position Modulation – impulsová polohová / fázová):** mění se časový posun impulsu vůči referenčnímu taktu (odolnější proti šumu, nižší spotřeba energie; používá se např. v dálkovém ovládání a optických spojích).
- **PCM (Pulse Code Modulation – impulsová kódová):** vzorky signálu (PAM) jsou **kvantovány** na konečný počet úrovní a **zakódovány** do binárních slov (posloupnosti bitů `0` a `1`). Základ veškeré moderní digitální telefonie (ISDN), digitálního zvuku (Audio CD) i digitálního vysílání.

---

## 4. Základní digitální modulace (klíčování)

Při přenosu digitálních dat (`0` a `1`) rádiovým kanálem se parametry vysokofrekvenční nosné vlny mění **skokově (diskrétně)** – hovoříme o klíčování (*Shift Keying*):

| Zkratka | Název | Měněný parametr nosné | Charakteristika a použití |
| :--- | :--- | :--- | :--- |
| **ASK** | Amplitude Shift Keying | Amplituda | Nejjednodušší (speciální případ OOK – zapnuto/vypnuto); citlivé na rušení (dálkové ovladače $433\text{ MHz}$, optika). |
| **FSK** | Frequency Shift Keying | Kmitočet ($f_0$ pro `0`, $f_1$ pro `1`) | Dobrá odolnost proti rušení (starší modemy, GSM používá GMSK, bezdrátové senzory). |
| **PSK** | Phase Shift Keying | Fáze (BPSK: $0^\circ / 180^\circ$; QPSK: 4 fáze = 2 bity/symbol) | Vysoká spektrální účinnost a odolnost proti šumu (DVB-S, GPS, Wi-Fi, Bluetooth). |
| **QAM** | Quadrature Amplitude Modulation | Současně **amplituda i fáze** (např. 16-QAM, 64-QAM, 256-QAM) | Přenáší mnoho bitů na jeden symbol (64-QAM = 6 bitů/symbol); vysoká přenosová rychlost (DVB-T, DVB-C, ADSL, Wi-Fi). |

---

## 5. Demodulace (detekce)

**Demodulace** je opačný postup – zpětné získání původního modulačního (užitečného) signálu z přijatého modulovaného signálu. Probíhá v **přijímači** (obvykle za mezifrekvenčním zesilovačem).

### 5.1 Demodulace AM

- **Diodový (obálkový) detektor:** Nejjednodušší a nejrozšířenější AM demodulátor (sériové nebo paralelní zapojení). Tvoří jej **polovodičová dioda** (usměrní VF signál – propustí jen jednu půlvlnu) následovaná **RC dolní propustí** (vyhladí nosný kmitočet a na výstupu sleduje obálku, tedy NF signál).
  - Časová konstanta $\tau = R \cdot C$ musí splňovat podmínku:
    $$\frac{1}{f_n} \ll R \cdot C \ll \frac{1}{f_{m,\max}}$$
    (kondenzátor se nesmí stačit vybít mezi periodami nosné, ale musí stačit sledovat nejrychlejší poklesy modulačního signálu).
- **Synchronní (produktový) detektor:** Násobí přijímaný signál místně generovanou nosnou vlnou přesně shodného kmitočtu a fáze a výsledek filtruje dolní propustí. Nutný pro demodulaci **DSB** a **SSB** (kde nosná chybí).

### 5.2 Demodulace FM

Před samotný FM demodulátor se vždy řadí **omezovač amplitudy**, který odstraní amplitudové rušení. Princip FM demodulace spočívá v převodu změn kmitočtu na změny fáze nebo amplitudy:

- **Fázový detektor (Foster–Seeleyův diskriminátor):** Využívá fázový posuv vázaných rezonančních obvodů naladěných na mezifrekvenci ($10{,}7\text{ MHz}$); fázový posuv se s odchylkou kmitočtu mění a dvojice protisměrných diod jej převede na kladné/záporné NF napětí. Vyžaduje dobrý předřazený omezovač.
- **Poměrový (ratiový) detektor:** Modifikace fázového detektoru s jednou diodou otočenou a velkým stabilizačním elektrolytickým kondenzátorem; sám potlačuje amplitudové rušení.
- **Koincidenční (kvadraturní) detektor:** Používá se zejména v integrovaných obvodech (realizován např. násobičkou / dvojicí tranzistorů). Porovnává přímý FM signál se stejným signálem posunutým v rezonančním obvodu o $90^\circ + \Delta\varphi(f)$. Doba jejich časového překryvu (koincidence) je přímo úměrná okamžitému kmitočtu; střední hodnota výstupních impulsů dává NF signál.
- **Demodulátor se smyčkou fázového závěsu (PLL):** Skládá se z fázového detektoru, dolní propusti a napěťově řízeného oscilátoru (**VCO**). Smyčka udržuje kmitočet VCO přesně synchronizovaný se vstupním FM signálem; řídicí napětí přiváděné do VCO je přímo věrným demodulovaným NF signálem. Vyniká vysokou linearitou a obejde se bez laděných cívek.
