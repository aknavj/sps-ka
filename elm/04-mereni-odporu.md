# 4. Měření odporů

> **Téma:** Rozdělení odporů podle velikosti, měření voltmetrem a ampérmetrem (včetně čtyřvodičové metody pro malé odpory), Wheatstoneův a Thomsonův můstek, poměrová metoda, měření jedním voltmetrem, ohmmetry a měření velkých izolačních odporů.

---

## Rozdělení elektrických odporů podle velikosti

Volba měřicí metody závisí především na velikosti měřeného odporu $R_x$ a požadované přesnosti:

| Kategorie odporů | Typický rozsah | Hlavní zdroj chyby | Vhodné metody |
| :--- | :---: | :--- | :--- |
| **Malé odpory** | $< 1\,\Omega$ | Přechodové odpory svorek a odpor přívodních vodičů | Čtyřvodičová V/A metoda, **Thomsonův (Kelvinův) dvojitý můstek**, poměrová metoda |
| **Střední odpory** | $1\,\Omega \text{ až } 100\,\text{k}\Omega$ (příp. $1\,\text{M}\Omega$) | Vlastní spotřeba V-metru a A-metru | V/A (Ohmova) metoda, **Wheatstoneův můstek**, ohmmetry, digitální multimetry |
| **Velké a izolační odpory** | $> 1\,\text{M}\Omega$ | Povrchové svodové proudy, velmi malé měřicí proudy | Metoda jednoho V-metru, poměrová metoda (s $\mu\text{A}$), **megaohmmetry**, metoda vybíjení kondenzátoru |

---

## 1. Měření voltmetrem a ampérmetrem (Ohmova metoda)

Využívá Ohmův zákon $R_x = \dfrac{U_x}{I_x}$ při stejnosměrném napájení (pro bezindukční odpory lze použít i střídavé).

### Střední odpory

Dvě základní zapojení podle porovnání $R_x$ s mezním odporem $R_m = \sqrt{R_A \cdot R_V}$ (podrobné korekční vzorce viz otázka č. 3):

```text
  V před A (větší odpory, R_x > R_m):       V za A (menší odpory, R_x < R_m):
  +-------+---( A )---+                     +---( A )---+-------+
  |       |           |                     |           |       |
[ = ]   ( V )       [R_x]                 [ = ]       ( V )   [R_x]
  |       |           |                     |           |       |
  +-------+-----------+                     +-----------+-------+
```

1. **Voltmetr před ampérmetrem** (pro větší odpory, $R_x > R_m$):
   $$R_x = \frac{U_V}{I_A} - R_A$$
2. **Voltmetr za ampérmetrem** (pro menší odpory, $R_x < R_m$):
   $$R_x = \frac{U_V}{I_A - \dfrac{U_V}{R_V}}$$

### Malé odpory (čtyřvodičové – Kelvinovo zapojení)

U odporů pod $1\,\Omega$ (bočníky, vinutí strojů, přechodové odpory kontaktů) by odpory přívodů a svorek zcela znehodnotily výsledek. Proto se měřený odpor $R_x$ opatří **čtyřmi svorkami** – vnějšími **proudovými** a vnitřními **napěťovými**:

```text
         +---[ R_p ]---( A )---+
         |                     | (proudová svorka)
       [===]                 [===]---(napěťová svorka)---+
        DC                   [R_x]                     ( mV )
       [===]                 [===]---(napěťová svorka)---+
         |                     | (proudová svorka)
         +---------------------+
```

- Regulačním rezistorem $R_p$ se nastaví měřicí proud odečítaný na ampérmetru `A`.
- Milivoltmetr `mV` s velkým vnitřním odporem měří úbytek napětí **přímo mezi napěťovými svorkami** odporu $R_x$, takže jím protéká zanedbatelný proud a přechodové odpory na přívodech napětí se neuplatní.

---

## 2. Můstková metoda

Můstkové metody patří mezi **nulové (vyvažovací) metody** s velmi vysokou přesností, protože v rovnovážném stavu neodebírá nulový indikátor `NI` žádný proud a výsledek nezávisí na napájecím napětí.

### Obecný (Wheatstoneův) můstek

```text
                  (I_1 ->)
                 /        \
           Z_1=Z_x        Z_2
              /              \
           (A)-----( NI )-----(B)
              \              /
             Z_3            Z_4
                 \        /
                  (I_2 ->)
                 |        |
                 +--( U )-+
```

Můstek je **vyvážen tehdy, když nulový indikátor `NI` ukazuje nulu** ($U_{AB} = 0$, $I_{NI} = 0$). Tehdy prochází větvemi $Z_1, Z_2$ tentýž proud $I_1$ a větvemi $Z_3, Z_4$ tentýž proud $I_2$, a potenciály uzlů `A` a `B` jsou shodné:

$$I_1 \cdot Z_1 = I_2 \cdot Z_3 \qquad \text{a současně} \qquad I_1 \cdot Z_2 = I_2 \cdot Z_4$$

Vydělením obou rovnic získáme **obecnou podmínku rovnováhy můstku** (součin protilehlých impedancí se rovná):

$$Z_1 \cdot Z_4 = Z_2 \cdot Z_3 \qquad \Longrightarrow \qquad Z_x = Z_1 = \frac{Z_2 \cdot Z_3}{Z_4}$$

Pro stejnosměrný **Wheatstoneův můstek** (čistě odporové větve $R_1 = R_x, R_2, R_3, R_4$, citlivý galvanometr jako `NI`):

$$R_x = R_2 \cdot \frac{R_3}{R_4}$$

V praxi bývá poměr $R_3 / R_4$ přepínatelný v dekádách ($0{,}001; 0{,}01; 0{,}1; 1; 10; 100; 1000$) a $R_2$ je přesná odporová dekáda. Dosahuje se přesnosti $0{,}01\text{–}0{,}1\,\%$ v rozsahu cca $1\,\Omega$ až $1\,\text{M}\Omega$.

### Thomsonův (Kelvinův) dvojitý můstek (pro malé odpory)

Pro přesné měření **malých odporů** ($10^{-6}\,\Omega$ až $1\,\Omega$) se používá **Thomsonův můstek**, který má oproti Wheatstoneovu můstku přídavnou dvojici pomocných poměrných odporů $R_3', R_4'$ překlenující spojovací přívod $r_s$ mezi $R_x$ a normálem $R_N$. Při splnění podmínky $\dfrac{R_3}{R_4} = \dfrac{R_3'}{R_4'}$ se odpor přívodu $r_s$ zcela vyruší a platí:

$$R_x = R_N \cdot \frac{R_3}{R_4}$$

---

## 3. Poměrová metoda

Porovnává neznámý odpor $R_x$ s přesným známým normálem $R_N$ pomocí jednoho měřicího přístroje (nebo dvou shodných přístrojů).

### a) Malé odpory (sériové zapojení – porovnání napětí)

Neznámý odpor $R_x$ a normál $R_N$ se zapojí **sériově** k zdroji stálého proudu; postupně (nebo dvěma shodnými voltmetry) se změří napětí $U_x$ a $U_N$:

```text
         +--------- [ = ] ---------+
         |                         |
         +---[ R_x ]---+---[ R_N ]-+
         |    |   |    |    |   |
         |   (  V  )   |   (  V  )
         |     U_x     |     U_N
```

Protože oběma odpory protéká tentýž proud, platí:

$$\frac{R_x}{R_N} = \frac{U_x}{U_N} \qquad \Longrightarrow \qquad R_x = R_N \cdot \frac{U_x}{U_N}$$

Chyba metody způsobená konečným odporem voltmetru $R_V$ (pro $R_x \approx R_N$):

$$\delta_m \approx \frac{R_N - R_x}{R_N + R_V}$$

*(Přesněji při přepínání jednoho voltmetru $\delta_m = \frac{R_N - R_x}{R_x + R_V}$; je-li $R_x = R_N$, chyba metody vymizí!)*

### b) Velké odpory (paralelní / přepínané zapojení – porovnání proudů)

Zdroj stálého napětí se přes citlivý mikroampérmetr ($\mu\text{A}$) s vnitřním odporem $R_A$ přepíná na neznámý odpor $R_x$ a normál $R_N$:

```text
         +---( μA )---o  přepínač
         |            |\
       [ = ]          o o
         |            | |
         |         [R_x] [R_N]
         |            | |
         +------------+-+
```

Při stejném napětí jsou proudy nepřímo úměrné odporům:

$$\frac{R_x}{R_N} = \frac{I_N}{I_x} \qquad \Longrightarrow \qquad R_x = R_N \cdot \frac{I_N}{I_x}$$

Relativní chyba metody způsobená vnitřním odporem mikroampérmetru $R_A$:

$$\delta_m = \frac{\dfrac{1}{R_x} - \dfrac{1}{R_N}}{\dfrac{1}{R_A} + \dfrac{1}{R_N}} \cdot 100\,\%$$

### Hranice mezi malými a velkými odpory u poměrové metody

Porovnáním chyb obou variant poměrové metody dostaneme hraniční odpor:

$$R_m \approx \frac{R_A \cdot R_V}{R_N}$$

Pro $R_x < R_m$ je výhodnější metoda s voltmetrem (a), pro $R_x > R_m$ metoda s mikroampérmetrem (b).

---

## 4. Měření jedním voltmetrem (sériová metoda)

Vhodné zejména pro **velké odpory řádově srovnatelné s vnitřním odporem voltmetru** ($R_x \approx R_V$).

```text
         +-------- [ = ] --------+
         |         U_1           |
         +-----[ R_x ]-----( V )-+
         |    |       |          |
         |    +--o / o+  spínač  |
```

**Postup měření:**
1. Při **sepnutém spínači** (přemostěné $R_x$) změříme napětí zdroje $U_1$ (odpovídá výchylce $\alpha_1$).
2. Při **rozepnutém spínači** je $R_x$ zapojen v sérii s vnitřním odporem voltmetru $R_V$ a voltmetr naměří napětí $U_2$ (výchylka $\alpha_2$).

Z napěťového děliče $R_x$ a $R_V$ platí:

$$\frac{R_x}{R_V} = \frac{U_1 - U_2}{U_2} \qquad \Longrightarrow \qquad R_x = R_V \cdot \frac{U_1 - U_2}{U_2} = R_V \cdot \frac{\alpha_1 - \alpha_2}{\alpha_2}$$

*(Metoda nevyžaduje znalost absolutní hodnoty napětí zdroje – stačí poměr výchylek při stálém napětí zdroje; z rovnice vyplývá, že u analogového přístroje je nejmenší chyba kolem $U_2 \approx U_1/2$, tedy pro $R_x \approx R_V$.)*

---

## 5. Ohmmetry a měření izolačních odporů

### Analogové a digitální ohmmetry

- **Sériový analogový ohmmetr:** zdroj napětí $U$, reostat pro nulování, magnetoelektrické měřidlo a měřený odpor $R_x$ v sérii. Stupnice je **nepřímo úměrná a obrácená** ($0\,\Omega$ vpravo při plné výchylce, $\infty\,\Omega$ vlevo při nulové výchylce). Před měřením se svorky zkratují a nastaví se nula.
- **Paralelní analogový ohmmetr:** $R_x$ se připojuje paralelně k měřidlu; vhodný pro menší odpory, $0\,\Omega$ je vlevo.
- **Digitální ohmmetr (v DMM):** přesný **zdroj konstantního proudu** $I_0$ napájí měřený odpor $R_x$ a digitální voltmetr měří úbytek $U_x = I_0 \cdot R_x$. Přesné stolní DMM podporují **čtyřvodičové měření (4W)** k vyloučení odporu měřicích šňůr.

### Měření izolačních odporů (megaohmmetry)

- Izolační odpory (kabely, motory, elektrické instalace v řádu $\text{M}\Omega$ až $\text{T}\Omega$) se měří **stejnosměrným zkušebním napětím** ($250\,\text{V}, 500\,\text{V}, 1000\,\text{V}, 2500\,\text{V}, 5000\,\text{V}$) generovaným ručním induktorem nebo elektronickým DC/DC měničem.
- Dříve se používala **poměrová soustava (logometr)**, dnes elektronické měřiče izolačního odporu (teraohmmetry).
- K vyloučení **povrchových svodových proudů** (vlhkost, nečistoty na povrchu izolantu) se používá **třetí ochranná elektroda (`GUARD`)**, která odvede povrchový proud mimo měřicí větev.
- Při kontrole izolace se vyhodnocuje také **polarizační index** $\text{PI} = R_{\text{iz}}(10\,\text{min}) / R_{\text{iz}}(1\,\text{min})$.

### Měření odporu uzemnění

Odpor zemniče $R_Z$ (typicky jednotky $\Omega$) nelze měřit stejnosměrným proudem (polarizace a bludné proudy v půdě). Používá se **střídavý proud** (odlišného kmitočtu od $50\,\text{Hz}$, např. $80\text{–}130\,\text{Hz}$) a **tříbodová metoda** (měřený zemnič + proudová sonda + napěťová sonda v dostatečné vzdálenosti, typicky $20\text{–}40\,\text{m}$).
