# 17. Elektronické čítače

> **Téma:** Princip a základní parametry elektronických čítačů ($f_{\max}$, rozlišovací schopnost $\Delta t$), blokové schéma univerzálního čítače, měřicí režimy (kmitočet, perioda, časový interval, poměr kmitočtů, čítání událostí), chyby měření čítačem a využití elektronického čítače v číslicovém voltmetru s mezipřevodem na časový interval.

---

## 1. Základní parametry elektronických čítačů

**Elektronický čítač** je číslicový měřicí přístroj, který počítá elektrické impulzy přicházející na jeho vstup a ve spojení s přesným normálem kmitočtu umožňuje velmi přesně měřit kmitočet, periodu, časové intervaly, poměr kmitočtů i další veličiny převedené na čas nebo kmitočet.

### Dva základní technické parametry čítače

- **$f_{\max}$ – nejvyšší provozní rychlost čítání** (maximální kmitočet vstupních impulzů, které je vstupní stupeň a první dekáda čítače ještě schopna spolehlivě spočítat, např. $100\text{ MHz}$, $1\text{ GHz}$).
- **$\Delta t$ – rozlišovací schopnost** (minimální časový interval mezi dvěma po sobě jdoucími impulzy, které čítač ještě dokáže rozlišit jako dva samostatné impulzy):

$$
\Delta t = \frac{1}{f_{\max}}
$$

*(Například pro $f_{\max} = 100\text{ MHz}$ je rozlišovací schopnost $\Delta t = 10\text{ ns}$.)*

---

## 2. Použití čítače v číslicovém voltmetru (mezipřevod na časový interval)

Jedním z klasických využití elektronických čítačů jsou **číslicové voltmetry s mezipřevodem napětí na časový interval** (tzv. *Single-Slope* A/D převodník):

- **Princip:** Využívají princip **počítání napěťových impulzů z přesného vysokofrekvenčního generátoru (hodinových impulzů $f_N$) v časovém intervalu $t_x$, jehož délku ovládá měřené napětí $U_x$**.

### Časové diagramy číslicového V-metru s mezipřevodem na časový interval

```text
  u_pily (pilové napětí)
  + ▲         /|        /|        /|
    │  U_x   / |       / |       / |
    │ ─ ─ ─ ●─ |─ ─ ─ ●─ |─ ─ ─ ●─ |──  úroveň měřeného napětí U_x
  0 ┼──────●───┼─────●───┼─────●───┼──► t
    │     /|   |    /|   |    /|   |
  - │    / |   |/  / |   |/  / |   |/
         :     :     :     :     :
  u_1    │     :     │     :     │      startovací impulzy (průchod pily nulou)
    ▲   ┌┐     :    ┌┐     :    ┌┐
    └───┘└─────┼────┘└─────┼────┘└────► t
         :     :     :     :     :
  f_N    :     :     :     :     :      přesný hodinový signál (krystalový normál)
    ▲ ||||||||||||||||||||||||||||||||||► t
         :     :     :     :     :
  u_2    :     │     :     │     :      zastavovací impulzy (rovnost pily a U_x)
    ▲    :    ┌┐     :    ┌┐     :
    └────┼────┘└─────┼────┘└─────┼────► t
         :     :     :     :     :
  N      │  N  │     │  N  │     │      pakety čítaných impulzů v intervalu t_x
    ▲    |||||||     |||||||     |||||
    └────┴─────┴─────┴─────┴─────┴────► t
         ◄─t_x─►
```

### Průběh měření krok za krokem

1. **Generátor lineárního pilového napětí** vytváří přesnou pilu rostoucí od záporných k kladným hodnotám s konstantní strmostí $k = \frac{\Delta u}{\Delta t}\,[\text{V/s}]$.
2. **Komparátor nuly** v okamžiku průchodu pilového napětí nulou vygeneruje startovací impulz **`u₁`**, který otevře hlavní hradlo čítače.
3. Po dobu otevření hradla procházejí do dekadického čítače hodinové impulzy z přesného normálového krystalového generátoru o kmitočtu **`f_N`**.
4. **Komparátor měřeného napětí** v okamžiku, kdy pilové napětí dosáhne velikosti měřeného napětí $U_x$, vygeneruje zastavovací impulz **`u₂`**, který hradlo uzavře.
5. V čítači zůstane napočítán počet impulzů **`N`**, který je přímo úměrný délce intervalu $t_x$, a tedy i měřenému napětí $U_x$:

$$
t_x = \frac{U_x}{k}, \qquad N = f_N \cdot t_x = \frac{f_N}{k} \cdot U_x \implies U_x = \frac{k}{f_N} \cdot N
$$

- **Určení polarity $U_x$:** U kladného napětí $U_x > 0$ nastane nejprve impulz $u_1$ a pak $u_2$; u záporného napětí $U_x < 0$ nastane nejprve $u_2$ a pak $u_1$ $\Rightarrow$ řídicí logika podle pořadí impulzů automaticky zobrazí znaménko `+` nebo `-`.
- **Nevýhoda této metody:** Přesnost silně závisí na **linearitě a teplotní stálosti strmosti $k$ pilového napětí** (tento nedostatek odstraňuje převodník s dvojí integrací – viz otázka 16).

---

## 3. Doplnění: Univerzální elektronický čítač a jeho blokové schéma

Moderní univerzální čítače měří kmitočet, periodu, časové intervaly, šířku impulzů i poměr kmitočtů. Skládají se z následujících bloků:

```mermaid
flowchart LR
    VST["Vstupní signál<br/>(kanál A / B)"] --> TVAR["Vstupní zesilovač<br/>+ Schmittův tvarovač"]
    TVAR --> HRADLO["Hlavní hradlo<br/>(AND)"]
    OSC["Krystalový normál<br/>(f_N, např. 10 MHz)"] --> DEL["Dekadický dělič<br/>časové základny<br/>(T_m = 10 ms .. 10 s)"]
    DEL --> RID["Řídicí logika<br/>(režim měření)"]
    RID --> HRADLO
    HRADLO --> CIT["Dekadický čítač<br/>(BCD)"]
    CIT --> PAM["Vyrovnávací paměť<br/>(Latch)"]
    PAM --> DISP["Dekodér a displej"]
```

- **Vstupní tvarovač:** přizpůsobuje úroveň signálu (atenuátor, vazba AC/DC) a pomocí **Schmittova klopného obvodu** s hysterezí a nastavitelnou spouštěcí úrovní (*Trigger level*) převádí libovolný periodický signál (sinus, trojúhelník) na ostré obdélníkové impulzy bez falešných zákmitů.
- **Krystalový normál kmitočtu ($f_N$):** vysoce stabilní křemenný oscilátor (obvykle $10\text{ MHz}$); pro vyšší přesnost teplotně kompenzovaný (**TCXO**) nebo umístěný v termostatu (**OCXO**, stabilita až $10^{-8}\text{–}10^{-9}$).
- **Dekadický dělič časové základny:** dělí kmitočet $f_N$ v násobcích 10 a vytváří přesná časová okna (brány) $T_m = 1\text{ ms}, 10\text{ ms}, 0{,}1\text{ s}, 1\text{ s}, 10\text{ s}$.
- **Vyrovnávací paměť (Latch):** drží na displeji předchozí výsledek během probíhajícího nového měření, aby číslice neproblikávaly.

---

## 4. Základní měřicí režimy univerzálního čítače

| Režim měření | Co prochází do čítače | Co řídí otevření hradla | Výpočet měřené veličiny | Vhodné použití |
| :--- | :--- | :--- | :--- | :--- |
| **Čítání událostí (Totalize)** | Vstupní impulzy | Ruční tlačítko Start/Stop | $N$ (celkový počet) | Počítání průchodů, impulzů |
| **Přímé měření kmitočtu ($f_x$)** | Měřený signál $f_x$ | Přesné okno $T_m$ z časové základny | $f_x = \dfrac{N}{T_m}$ | **Vyšší kmitočty** ($f_x > f_z$) |
| **Měření periody ($T_x$)** | Hodinové impulzy $f_N$ | 1 perioda (nebo $k$ period) měřeného signálu | $T_x = \dfrac{N}{k \cdot f_N}$ | **Nízké kmitočty** ($f_x < f_z$) |
| **Měření časového intervalu ($\Delta t$)** | Hodinové impulzy $f_N$ | Start z kanálu A, Stop z kanálu B | $\Delta t = \dfrac{N}{f_N}$ | Šířka impulzu, zpoždění, fázový posun |
| **Měření poměru ($f_A / f_B$)** | Rychlejší signál $f_A$ | Perioda (nebo $k$ period) signálu $f_B$ | $\dfrac{f_A}{f_B} = \dfrac{N}{k}$ | Kontrola děliček a násobiček |

### Zlomový kmitočet a reciproční čítače

- Při přímém měření nízkého kmitočtu (např. $f_x = 50\text{ Hz}$ s oknem $T_m = 1\text{ s}$) napočítá čítač jen $N = 50$ impulzů, takže chyba $\pm 1\text{ digit}$ činí obrovských $\pm 2\,\%$! Měřením periody s $f_N = 10\text{ MHz}$ však napočítá $N = 200\,000$ impulzů (chyba jen $0{,}0005\,\%$).
- Hranici mezi výhodností přímého měření kmitočtu a měření periody udává **zlomový kmitočet**:
  $$f_z = \sqrt{\frac{f_N}{T_m}}$$
- **Reciproční (mikroprocesorové) čítače** měří současně celý počet period $M$ vstupního signálu a přesný čas $T$ v hodinových taktech $f_N$, a kmitočet vypočítají jako $f_x = M / T$. Dosahují tak konstantního vysokého rozlišení v celém kmitočtovém pásmu od zlomků Hz až po MHz.

---

## 5. Chyby měření čítačem a rozšíření rozsahu

### Hlavní zdroje chyb elektronického čítače

1. **Chyba diskrétnosti ($\pm 1\text{ digit}$ / chyba časového okna):** protože vstupní signál a otevírací okno nejsou vzájemně fázově synchronizovány, může dojít k opomenutí nebo připočtení jednoho impulzu:
   $$\delta_d = \pm \frac{1}{N}$$
   *(Zmenšuje se prodloužením měřicí doby $T_m$ nebo zvýšením hodinového kmitočtu $f_N$.)*
2. **Chyba časové základny ($\delta_{f_N}$):** dána nepřesností, teplotní závislostí a stárnutím krystalového oscilátoru (typicky $10^{-5}$ u běžného krystalu až $10^{-9}$ u OCXO).
3. **Spouštěcí chyba (*trigger error*):** projevuje se při měření periody a časového intervalu v důsledku šumu superponovaného na měřený signál – čím pomalejší je hrana signálu (malé $\mathrm{d}u/\mathrm{d}t$), tím větší je časový rozptyl okamžiku sepnutí komparátoru.

### Rozšíření kmitočtového rozsahu (nad $f_{\max}$ čítače)

- **Předdělič (*prescaler*):** rychlý vysokofrekvenční dělič (např. $\div 10$, $\div 64$, $\div 100$) předřazený před vstup čítače – umožňuje měřit kmitočty do jednotek až desítek GHz (za cenu delší doby měření pro stejné rozlišení).
- **Heterodynní měnič:** směšování měřeného mikrovlnného signálu se známým násobkem krystalového normálu a čítání nižšího rozdílového kmitočtu.

---

## Původní poznámky a schémata

![Původní poznámky – Elektronické čítače](obrazky/17-sken-01.jpg)
