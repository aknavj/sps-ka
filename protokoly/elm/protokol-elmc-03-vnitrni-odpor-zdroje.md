# Úloha č. 3 – Měření vnitřního odporu zdroje

> **Předmět:** ELM | **Téma:** Určení vnitřního odporu a napětí naprázdno napěťového zdroje ze zatěžovací charakteristiky

## Zadání

Změřte zatěžovací charakteristiku $U = f(I)$ daného napěťového zdroje a určete jeho napětí naprázdno $U_i$, vnitřní odpor $R_i$ a zkratový proud $I_K$.

## Použité přístroje a pomůcky

| Poř. č. | Název | Parametry / typové označení | Výrobce | Označení |
| :-: | :--- | :--- | :--- | :-: |
| 1 | Měřený zdroj | $220\text{–}120\,\text{V}$ / $6\,\text{V}$, $0{,}5\,\text{A}$, EL 172 B | Metra | $U_i$ |
| 2 | Posuvný rezistor | $44\,\Omega$, $2{,}5\,\text{A}$ | Metra | $R$ |
| 3 | Ampérmetr | TP 1 | Metra | A |
| 4 | Voltmetr | DU 10, TP 1,5 / 2,5 | Metra | V |

## Teoretický rozbor a schéma zapojení

Skutečný napěťový zdroj lze nahradit ideálním zdrojem elektromotorického napětí $U_i$ (napětí naprázdno) a sériovým vnitřním odporem $R_i$. Při zatížení zdroje proudem $I$ klesá svorkové napětí $U$ o vnitřní úbytek $U_{R_i} = R_i \cdot I$:

$$U = U_i - R_i \cdot I \quad \Longrightarrow \quad R_i = \frac{U_i - U}{I}$$

Při zapojení ampérmetru před voltmetrem je nutné k napětí naměřenému voltmetrem $U_V$ přičíst úbytek napětí na vnitřním odporu ampérmetru $R_A$:

$$U_A = R_A \cdot I, \qquad U = U_V + U_A$$

Z lineární zatěžovací charakteristiky $U = f(I)$ se prodloužením přímky k $I = 0$ určí napětí naprázdno $U_i$, ze směrnice přímky vnitřní odpor $R_i = -\dfrac{\Delta U}{\Delta I}$ a zkratový proud $I_K = \dfrac{U_i}{R_i}$.

```text
    +----[ R_i ]----+---o---( A )---+-------+
    |     U_Ri      |   ^    U_A    |       |
  ( U_i )           |   U         ( V )   [ R ]  (posuvný rezistor)
    |               |   |          U_V      |
    +---------------+---o-----------+-------+
      měřený zdroj
```

## Postup měření

*(Související metodika: [00-prehled-uloh-elm.md – Úloha 1.4](00-prehled-uloh-elm.md#14-určení-vnitřního-odporu-zdroje))*

1. Zapojíme obvod podle schématu (posuvný rezistor $R$ na maximální odpor).
2. Postupným zmenšováním odporu $R$ nastavujeme proud $I$ od $0{,}20\,\text{A}$ do $0{,}60\,\text{A}$ po $0{,}05\,\text{A}$.
3. Pro každý proud odečteme výchylku ampérmetru $\alpha_A$, voltmetru $\alpha_V$ a zjistíme vnitřní odpor ampérmetru $R_A$ na zvoleném rozsahu.
4. Vypočítáme úbytek napětí na ampérmetru $U_A = R_A \cdot I$ a skutečné svorkové napětí zdroje $U = U_V + U_A$.
5. Sestrojíme graf zatěžovací charakteristiky $U = f(I)$ a určíme $U_i$, $R_i$ a $I_K$.

## Naměřené hodnoty a výpočty

| č. m. | $\alpha_A$ [d] | $k_A$ [A/d] | $I$ [A] | $\alpha_V$ [d] | $k_V$ [V/d] | $U_V$ [V] | $U_A = R_A \cdot I$ [V] | $U = U_V + U_A$ [V] | Poznámka |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :--- |
| 1 | 0,20 | 1/1 | 0,20 | 34 | 12/60 | 6,8 | 0,222 | 7,022 | $R_A = 1\,111\,\text{m}\Omega$ |
| 2 | 0,25 | 1/1 | 0,25 | 33 | 12/60 | 6,6 | 0,278 | 6,878 | $R_A = 1\,111\,\text{m}\Omega$ |
| 3 | 0,30 | 1/1 | 0,30 | 32 | 12/60 | 6,4 | 0,333 | 6,733 | $R_A = 1\,111\,\text{m}\Omega$ |
| 4 | 0,35 | 1/1 | 0,35 | 31 | 12/60 | 6,2 | 0,389 | 6,589 | $R_A = 1\,111\,\text{m}\Omega$ |
| 5 | 0,40 | 1/1 | 0,40 | 30 | 12/60 | 6,0 | 0,444 | 6,444 | $R_A = 1\,111\,\text{m}\Omega$ |
| 6 | 0,45 | 1/1 | 0,45 | 29 | 12/60 | 5,8 | 0,500 | 6,300 | $R_A = 1\,111\,\text{m}\Omega$ |
| 7 | 0,50 | 1/1 | 0,50 | 28 | 12/60 | 5,6 | 0,556 | 6,156 | $R_A = 1\,111\,\text{m}\Omega$ |
| 8 | 0,55 | 1/1 | 0,55 | 27 | 12/60 | 5,4 | 0,611 | 6,011 | $R_A = 1\,111\,\text{m}\Omega$ |
| 9 | 0,60 | 1/1 | 0,60 | 26 | 12/60 | 5,2 | 0,667 | 5,867 | $R_A = 1\,111\,\text{m}\Omega$ |

### Příklad výpočtu (1. řádek tabulky a určení parametrů zdroje)

$$U_V = \alpha_V \cdot k_V = 34 \cdot \frac{12}{60} = 6{,}8\,\text{V}, \qquad U_A = R_A \cdot I = 1{,}111 \cdot 0{,}20 = 0{,}222\,\text{V}$$

$$U = U_V + U_A = 6{,}8 + 0{,}222 = 7{,}022\,\text{V}$$

Z lineárního poklesu svorkového napětí mezi $I_1 = 0{,}20\,\text{A}$ ($U_1 = 7{,}022\,\text{V}$) a $I_9 = 0{,}60\,\text{A}$ ($U_9 = 5{,}867\,\text{V}$):

$$R_i = \frac{U_1 - U_9}{I_9 - I_1} = \frac{7{,}022 - 5{,}867}{0{,}60 - 0{,}20} = \frac{1{,}155}{0{,}40} = 2{,}89\,\Omega$$

$$U_i = U_1 + R_i \cdot I_1 = 7{,}022 + 2{,}89 \cdot 0{,}20 = 7{,}60\,\text{V}, \qquad I_K = \frac{U_i}{R_i} = \frac{7{,}60}{2{,}89} = 2{,}63\,\text{A}$$

## Závěr

Naměřená zatěžovací charakteristika zdroje má přesně lineární klesající průběh. Po započtení korekce na vnitřní odpor ampérmetru ($R_A = 1{,}111\,\Omega$) byl určen vnitřní odpor měřeného zdroje $R_i = 2{,}89\,\Omega$, napětí naprázdno $U_i = 7{,}60\,\text{V}$ a teoretický zkratový proud $I_K = 2{,}63\,\text{A}$.
