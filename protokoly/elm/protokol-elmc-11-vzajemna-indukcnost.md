# Úloha č. 11 – Měření vzájemné indukčnosti

> **Předmět:** ELM | **Téma:** Měření vzájemné indukčnosti dvou magneticky vázaných cívek metodou transformátoru naprázdno a metodou sériového zapojení

## Zadání

1. Metodou transformátoru naprázdno voltmetrem a ampérmetrem změřte vzájemnou indukčnost dvou magneticky vázaných cívek.
2. Metodou sériového zapojení (souhlasného a nesouhlasného) změřte vzájemnou indukčnost týchž dvou cívek a výsledky obou metod porovnejte.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / typové označení | Výrobce | Označení |
| :-: | :--- | :--- | :--- | :-: |
| 1 | Regulační autotransformátor | $120 / 220\,\text{V}$, $3 / 10\,\text{A}$, RA 10 | ZPA Prešov | RAT |
| 2 | Měřený transformátor | Primár $220\,\text{V}$, sekundár $20\,\text{V}$, MN AO66 | ZPA Prešov | TR |
| 3 | Ampérmetr | $2\text{–}500\,\text{mA}\sim$, TP 1,5 | Metra | A |
| 4 | Voltmetr | $2{,}4\text{–}600\,\text{V}\sim$, TP 2,5 | Metra | V |

## Teoretický rozbor a schéma zapojení

### Metoda transformátoru naprázdno

Při zanedbání činného odporu vinutí platí pro magneticky vázané cívky při nezatíženém sekundárním obvodu ($I_2 = 0$, $f = 50\,\text{Hz}$, $\omega = 2\pi f = 314{,}16\,\text{rad}\cdot\text{s}^{-1}$):

$$U_{20} = \omega \cdot M \cdot I_{10} = 2\pi f M I_{10} \quad \Longrightarrow \quad M = \frac{U_{20}}{2\pi f I_{10}}\;[\text{H}]$$

### Metoda sériového zapojení

Při sériovém propojení primárního a sekundárního vinutí mohou magnetické toky působit buď souhlasně (výsledná indukčnost $L_{\text{souh}} = L_1 + L_2 + 2M$), nebo nesouhlasně ($L_{\text{nes}} = L_1 + L_2 - 2M$):

$$L_A = \frac{U_A}{2\pi f I}, \qquad L_B = \frac{U_B}{2\pi f I}, \qquad M = \frac{|L_A - L_B|}{4}\;[\text{H}]$$

```text
  a) Metoda transformátoru naprázdno:          b) Metoda sériového zapojení:

     o---[ RAT ]---( A )---+   +---+              o---[ RAT ]---( A )---+---[ L1 ]---+
                           |   |   |                                    |            |
                        [ L1 ] [ L2 ] ( V )                           ( V )        [ L2 ]
                           |   |   |                                    |            |
     o---------------------+   +---+              o---------------------+------------+
                                                  (přepojením vývodů L2: nesouhlasně L_A / souhlasně L_B)
```

## Postup měření

*(Související metodika: [00-prehled-uloh-elm.md – Úloha 3.2](00-prehled-uloh-elm.md#32-měření-vzájemné-indukčnosti))*

1. **Metoda transformátoru naprázdno:** Regulačním autotransformátorem nastavujeme v primárním vinutí proud $I_{10} = 10\text{–}60\,\text{mA}$ po $10\,\text{mA}$ a na nezatíženém sekundárním vinutí měříme indukované napětí $U_{20}$.
2. **Metoda sériového zapojení:** Obě vinutí spojíme do série, nastavujeme proud $I = 10\text{–}60\,\text{mA}$ po $10\,\text{mA}$ a měříme celkové napětí $U_A$. Poté přepólujeme vývody druhého vinutí a pro tytéž proudy změříme napětí $U_B$.
3. Pro oba postupy vypočteme vzájemnou indukčnost $M$ a porovnáme výsledky.

## Naměřené hodnoty a výpočty

### Metoda transformátoru naprázdno ($f = 50\,\text{Hz}$)

| č. m. | $\alpha_A$ [d] | $k_A$ [mA/d] | $I_{10}$ [mA] | $\alpha_V$ [d] | $k_V$ [V/d] | $U_{20}$ [V] | $M$ [H] |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | 20 | 50/100 | 10 | 10 | 12/60 | 2,0 | 0,64 |
| 2 | 40 | 50/100 | 20 | 25 | 30/60 | 12,5 | 1,99 |
| 3 | 60 | 50/100 | 30 | 21 | 30/60 | 10,5 | 1,11 |
| 4 | 80 | 50/100 | 40 | 26 | 30/60 | 13,0 | 1,03 |
| 5 | 100 | 50/100 | 50 | 31 | 30/60 | 15,5 | 0,99 |
| 6 | 60 | 100/100 | 60 | 35 | 30/60 | 17,5 | 0,93 |

### Metoda sériového zapojení ($f = 50\,\text{Hz}$)

| č. m. | $\alpha_A$ [d] | $k_A$ [mA/d] | $I$ [mA] | $\alpha_{VA}$ [d] | $k_{VA}$ [V/d] | $U_A$ [V] | $L_A$ [H] | $\alpha_{VB}$ [d] | $k_{VB}$ [V/d] | $U_B$ [V] | $L_B$ [H] | $M$ [H] |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | 20 | 50/100 | 10 | 40 | 30/60 | 20,0 | 6,37 | 34,5 | 60/60 | 34,5 | 10,98 | 1,15 |
| 2 | 40 | 50/100 | 20 | 28 | 120/60 | 56,0 | 8,91 | 44,0 | 120/60 | 88,0 | 14,01 | 1,27 |
| 3 | 60 | 50/100 | 30 | 46 | 120/60 | 92,0 | 9,76 | 25,5 | 300/60 | 127,5 | 13,53 | 0,94 |
| 4 | 80 | 50/100 | 40 | 59 | 120/60 | 118,0 | 9,39 | 32,0 | 300/60 | 160,0 | 12,73 | 0,84 |
| 5 | 100 | 50/100 | 50 | 27 | 300/60 | 135,0 | 8,59 | 36,5 | 300/60 | 182,5 | 11,62 | 0,76 |
| 6 | 60 | 100/100 | 60 | 31 | 300/60 | 155,0 | 8,22 | 41,5 | 300/60 | 207,5 | 11,01 | 0,70 |

### Příklad výpočtu (pro $I = 40\,\text{mA}$, 4. měření)

**Metoda transformátoru naprázdno:**

$$U_{20} = 26 \cdot \frac{30}{60} = 13{,}0\,\text{V}, \qquad M = \frac{U_{20}}{2\pi f I_{10}} = \frac{13{,}0}{2\pi \cdot 50 \cdot 0{,}04} = 1{,}03\,\text{H}$$

**Metoda sériového zapojení:**

$$L_A = \frac{U_A}{2\pi f I} = \frac{118{,}0}{2\pi \cdot 50 \cdot 0{,}04} = 9{,}39\,\text{H}, \qquad L_B = \frac{U_B}{2\pi f I} = \frac{160{,}0}{2\pi \cdot 50 \cdot 0{,}04} = 12{,}73\,\text{H}$$

$$M = \frac{|L_A - L_B|}{4} = \frac{|9{,}39 - 12{,}73|}{4} = 0{,}84\,\text{H}$$

## Závěr

Oběma metodami byla změřena vzájemná indukčnost cívek transformátoru v oblasti přibližně $0{,}7\text{–}1{,}1\,\text{H}$. Z naměřených průběhů je patrné, že u transformátoru s feromagnetickým jádrem není vzájemná indukčnost $M$ konstantní – v oblasti vyšších magnetizačních proudů ($30\text{–}60\,\text{mA}$) pozvolna klesá v důsledku nelinearity magnetizační charakteristiky a postupného sycení jádra. Metoda transformátoru naprázdno je přímější a méně citlivá na odečítání dvou velkých blízkých indukčností $L_A$ a $L_B$.
