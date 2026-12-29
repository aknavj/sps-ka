# Úloha č. 2.19 – Měření V-A charakteristiky diody

> **Předmět:** ELM | **Téma:** Měření statických voltampérových charakteristik usměrňovací diody, Zenerovy diody a LED

## Zadání

U předložených diod (usměrňovací dioda KY 708, Zenerova dioda KZ 707 a svítivá dioda LED LQ 112) změřte voltampérové statické charakteristiky v propustném, resp. závěrném směru. Z naměřených hodnot sestrojte grafické závislosti, ve zvolených pracovních bodech určete statický a dynamický odpor, srovnejte vlastnosti jednotlivých diod a uveďte příklady použití.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / typové označení |
| :-: | :--- | :--- |
| 1 | Stabilizovaný zdroj | $0\text{–}20\,\text{V}=$; $0\text{–}1\,\text{A}=$ |
| 2 | Voltmetr | $(0\text{–}12)\,\text{V}=$; TP 1 |
| 3 | Ampérmetr | $(0{,}1\text{–}600)\,\text{mA}=$; TP 1 |
| 4 | Posuvný rezistor | $250\,\Omega$ |
| 5 | Usměrňovací dioda | KY 708 |
| 6 | LED dioda | LQ 112 |
| 7 | Zenerova dioda | KZ 707 |

## Teoretický rozbor a schéma zapojení

Polovodičová dioda je součástka s přechodem PN a nelineární voltampérovou charakteristikou:
- **Propustný směr:** Anoda je připojena ke kladnému pólu zdroje (`+`). Po překonání prahového napětí ($U_0 \approx 0{,}6\text{–}0{,}7\,\text{V}$ u křemíkových diod, $U_0 \approx 1{,}6\text{–}2{,}0\,\text{V}$ u LED) proud strmě roste.
- **Závěrný směr:** Katoda je připojena ke kladnému pólu zdroje (`+`). Běžnou diodou protéká pouze zanedbatelný závěrný proud; u Zenerovy diody (KZ 707) nastává při dosažení Zenerova napětí nedestruktivní průraz, při němž napětí zůstává téměř konstantní v širokém rozsahu proudů.

Statický a dynamický odpor v pracovním bodě $P$:

$$R_S = \frac{U}{I}\;[\Omega], \qquad r_D = \frac{\Delta U}{\Delta I}\;[\Omega]$$

```text
          +-----[ R (250 Ω) ]-----( mA )-----+-----+
          |                                  |     |
      ( U_zdroj )                          ( V )  [D]
          |                                  |     |
          +----------------------------------+-----+
```

## Postup měření

1. Zapojíme měřicí obvod podle schématu s ochranným posuvným rezistorem $R = 250\,\Omega$.
2. Stabilizovaným zdrojem a posuvným rezistorem nastavujeme předepsané proudy $I$:
   - pro **KY 708 (propustný směr)**, **KZ 707 (propustný i závěrný směr):** $I = 0{,}5;\; 1;\; 2;\; 5;\; 10;\; 20;\; 50;\; 100;\; 200;\; 500\,\text{mA}$ (pracovní bod $P$: $I = 200\,\text{mA}$),
   - pro **LED LQ 112 (propustný směr):** $I = 0{,}2;\; 0{,}5;\; 1;\; 2;\; 4;\; 6;\; 8;\; 12;\; 16;\; 20\,\text{mA}$ (pracovní bod $P$: $I = 12\,\text{mA}$).
3. Pro každý proud odečteme napětí $U$ na voltmetru a zapíšeme do tabulky.
4. Sestrojíme grafy $I = f(U)$, v pracovním bodě $P$ sestrojíme tečnu a vypočteme statický odpor $R_S$ a dynamický odpor $r_D$.

## Naměřené hodnoty a výpočty

### Dioda KY 708 – propustný směr

| č. m. | $\alpha_A$ [d] | $k_A$ [mA/d] | $I$ [mA] | $\alpha_V$ [d] | $k_V$ [V/d] | $U$ [V] | Parametry pracovního bodu |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :--- |
| 1 | 100 | 0,005 | 0,5 | 45 | 0,01 | 0,45 | Pracovní bod $P$: $I = 200\,\text{mA}$ |
| 2 | 50 | 0,02 | 1 | 47 | 0,01 | 0,47 | $R_S = 3{,}65\,\Omega$ |
| 3 | 100 | 0,02 | 2 | 51 | 0,01 | 0,51 | $\Delta U = 0{,}607\,\text{V}$ |
| 4 | 100 | 0,05 | 5 | 55 | 0,01 | 0,55 | $\Delta I = 88{,}85\,\text{mA}$ |
| 5 | 50 | 0,2 | 10 | 58 | 0,01 | 0,58 | $r_D = 6{,}83\,\Omega$ |
| 6 | 100 | 0,2 | 20 | 62 | 0,01 | 0,62 | |
| 7 | 50 | 1 | 50 | 66 | 0,01 | 0,66 | |
| 8 | 100 | 1 | 100 | 70 | 0,01 | 0,70 | |
| 9 | 40 | 5 | 200 | 73 | 0,01 | 0,73 | |
| 10 | 100 | 5 | 500 | 80 | 0,01 | 0,80 | |

### Zenerova dioda KZ 707 – závěrný směr

| č. m. | $\alpha_A$ [d] | $k_A$ [mA/d] | $I$ [mA] | $\alpha_V$ [d] | $k_V$ [V/d] | $U$ [V] | Parametry pracovního bodu |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :--- |
| 1 | 100 | 0,005 | 0,5 | 111 | 0,1 | 11,1 | Pracovní bod $P$: $I = 200\,\text{mA}$ |
| 2 | 50 | 0,02 | 1 | 112 | 0,1 | 11,2 | $R_S = 58{,}0\,\Omega$ |
| 3 | 100 | 0,02 | 2 | 112 | 0,1 | 11,2 | $\Delta U = 11{,}365\,\text{V}$ |
| 4 | 100 | 0,05 | 5 | 113 | 0,1 | 11,3 | $\Delta I = 88{,}85\,\text{mA}$ |
| 5 | 50 | 0,2 | 10 | 113 | 0,1 | 11,3 | $r_D = 127{,}9\,\Omega$ |
| 6 | 100 | 0,2 | 20 | 113 | 0,1 | 11,3 | |
| 7 | 50 | 1 | 50 | 114 | 0,1 | 11,4 | |
| 8 | 100 | 1 | 100 | 115 | 0,1 | 11,5 | |
| 9 | 40 | 5 | 200 | 116 | 0,1 | 11,6 | |
| 10 | 100 | 5 | 500 | 117,5 | 0,1 | 11,75 | |

### Zenerova dioda KZ 707 – propustný směr

| č. m. | $\alpha_A$ [d] | $k_A$ [mA/d] | $I$ [mA] | $\alpha_V$ [d] | $k_V$ [V/d] | $U$ [V] | Parametry pracovního bodu |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :--- |
| 1 | 100 | 0,005 | 0,5 | 56 | 0,01 | 0,56 | Pracovní bod $P$: $I = 200\,\text{mA}$ |
| 2 | 50 | 0,02 | 1 | 60 | 0,01 | 0,60 | $R_S = 3{,}95\,\Omega$ |
| 3 | 100 | 0,02 | 2 | 62 | 0,01 | 0,62 | $\Delta U = 0{,}698\,\text{V}$ |
| 4 | 100 | 0,05 | 5 | 65 | 0,01 | 0,65 | $\Delta I = 88{,}85\,\text{mA}$ |
| 5 | 50 | 0,2 | 10 | 65 | 0,01 | 0,66 | $r_D = 7{,}86\,\Omega$ |
| 6 | 100 | 0,2 | 20 | 69 | 0,01 | 0,69 | |
| 7 | 50 | 1 | 50 | 71 | 0,01 | 0,71 | |
| 8 | 100 | 1 | 100 | 74 | 0,01 | 0,74 | |
| 9 | 40 | 5 | 200 | 79 | 0,01 | 0,79 | |
| 10 | 100 | 5 | 500 | 87 | 0,01 | 0,87 | |

### LED dioda LQ 112 – propustný směr

| č. m. | $\alpha_A$ [d] | $k_A$ [mA/d] | $I$ [mA] | $\alpha_V$ [d] | $k_V$ [V/d] | $U$ [V] | Parametry pracovního bodu |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :--- |
| 1 | 40 | 0,005 | 0,2 | 80 | 0,02 | 1,60 | Pracovní bod $P$: $I = 12\,\text{mA}$ |
| 2 | 100 | 0,005 | 0,5 | 84 | 0,02 | 1,68 | $R_S = 163{,}3\,\Omega$ |
| 3 | 50 | 0,02 | 1 | 86 | 0,02 | 1,72 | $\Delta U = 2{,}018\,\text{V}$ |
| 4 | 100 | 0,02 | 2 | 89 | 0,02 | 1,78 | $\Delta I = 6{,}97\,\text{mA}$ |
| 5 | 80 | 0,05 | 4 | 91 | 0,02 | 1,82 | $r_D = 289{,}5\,\Omega$ |
| 6 | 30 | 0,2 | 6 | 93 | 0,02 | 1,86 | |
| 7 | 40 | 0,2 | 8 | 95 | 0,02 | 1,90 | |
| 8 | 60 | 0,2 | 12 | 98 | 0,02 | 1,96 | |
| 9 | 80 | 0,2 | 16 | 101 | 0,02 | 2,02 | |
| 10 | 100 | 0,2 | 20 | 103 | 0,02 | 2,06 | |

### Příklad výpočtu (KY 708, pracovní bod $I = 200\,\text{mA}$)

$$R_S = \frac{U}{I} = \frac{0{,}73}{0{,}2} = 3{,}65\,\Omega, \qquad r_D = \frac{\Delta U}{\Delta I} = \frac{0{,}607}{0{,}08885} = 6{,}83\,\Omega$$

## Závěr

Naměřené V-A charakteristiky potvrzují typické chování jednotlivých druhů polovodičových diod. Křemíková usměrňovací dioda KY 708 i Zenerova dioda KZ 707 v propustném směru vykazují prahové napětí kolem $0{,}5\text{–}0{,}7\,\text{V}$ a nízký statický odpor ($3{,}65\,\Omega$, resp. $3{,}95\,\Omega$ při $200\,\text{mA}$). V závěrném směru udržuje Zenerova dioda KZ 707 téměř konstantní napětí $11{,}1\text{–}11{,}75\,\text{V}$ v rozsahu tří řádů proudu, což se využívá ve stabilizátorech a zdrojích referenčního napětí. Svítivá dioda LED LQ 112 má vyšší prahové napětí ($1{,}6\text{–}2{,}06\,\text{V}$) a nižší pracovní proudy (jednotky až desítky mA), což odpovídá jejímu použití pro optickou signalizaci a zobrazování.
