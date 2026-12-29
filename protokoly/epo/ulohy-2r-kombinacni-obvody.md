# Laboratorní úlohy – Kombinační logické obvody (2. ročník)

> **Předmět:** EPO / CIT | **Téma:** DTL členy, charakteristiky hradel 7400/7402, minimalizace logických funkcí, LED, kodéry a dekodéry

---

## 1. DTL logické členy

**Zadání:**
Pomocí diod a tranzistorů sestavte základní logické funkce **OR**, **AND**, **NOT**, **NOR** a **NAND**.
- Jako pracovní odpory diodových členů použijte hodnoty $10\,\text{k}\Omega$.
- U tranzistorů zapojte v bázi $100\,\text{k}\Omega$ *(v zadání značeno `M10`, tj. $0{,}1\,\text{M}\Omega$)* a v kolektoru $1\,\text{k}\Omega$ (`1K0`).
- V obvodu báze dále zapojte 1 posouvací diodu **KA 262**.
- Logickou funkci překontrolujte podle pravdivostní tabulky, hodnoty napětí změřte voltmetrem a doplňte je do schématu obvodu při napájecím napětí $5\,\text{V}$.

---

## 2. Charakteristiky hradel NAND a NOR

**Zadání:**
Na daných integrovaných hradlech **NAND (7400)** a **NOR (7402)** změřte:

1. **Proudový odběr** ze zdroje $+5\,\text{V}$ pro úroveň **L** ($I_{CCL}$) a úroveň **H** ($I_{CCH}$) při výstupu naprázdno.
2. **Vstupní charakteristiku** $I_1 = f(U_1)$ v rozsahu hodnot $U_1 = -1\text{ až }+5{,}5\,\text{V}$ po $0{,}5\,\text{V}$ (do obvodu regulovatelného zdroje zapojte ochranný odpor $R = 1\,\text{k}\Omega$).
3. **Převodní charakteristiku** $U_2 = f(U_1)$ v rozsahu hodnot $U_1 = 0\text{ až }+5\,\text{V}$ po $0{,}5\,\text{V}$, v dílčí oblasti $U_1 = +1{,}1\text{ až }+1{,}8\,\text{V}$ jemněji po $0{,}1\,\text{V}$.
4. **Výstupní charakteristiku** $U_2 = f(I_2)$ pro úrovně **L** a **H** při zatížení odpory $R = \infty,\; 10\,\text{k}\Omega,\; 4{,}7\,\text{k}\Omega,\; 2{,}2\,\text{k}\Omega,\; 1\,\text{k}\Omega,\; 470\,\Omega,\; 220\,\Omega,\; 100\,\Omega,\; 68\,\Omega,\; 47\,\Omega,\; 33\,\Omega$ *(při malých hodnotách $R < 220\,\Omega$ měřte rychle, abyste nepoškodili integrované obvody velkými proudy)*.

Z naměřených hodnot sestrojte grafické závislosti a zjištěné údaje porovnejte s hodnotami publikovanými v katalogu.

### Tabulky naměřených a vypočtených hodnot

#### 2.1 Napájecí proudy

- $I_{CCL} = \dots\,\text{mA}$
- $I_{CCH} = \dots\,\text{mA}$

#### 2.2 Vstupní charakteristika $I_1 = f(U_1)$

| $U_1\,[\text{V}]$ | $-1{,}0$ | $-0{,}5$ | $0{,}0$ | $0{,}5$ | $1{,}0$ | $1{,}5$ | $2{,}0$ | $2{,}5$ | $3{,}0$ | $3{,}5$ | $4{,}0$ | $4{,}5$ | $5{,}0$ | $5{,}5$ |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| $I_1\,[\text{mA}]$ | | | | | | | | | | | | | | |

#### 2.3 Převodní charakteristika $U_2 = f(U_1)$

| $U_1\,[\text{V}]$ | $0{,}0$ | $0{,}5$ | $1{,}0$ | $1{,}1$ | $1{,}2$ | $1{,}3$ | $1{,}4$ | $1{,}5$ | $1{,}6$ | $1{,}7$ | $1{,}8$ | $2{,}0$ | $2{,}5$ | $3{,}0$ | $3{,}5$ | $4{,}0$ | $4{,}5$ | $5{,}0$ |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| $U_2\,[\text{V}]$ | | | | | | | | | | | | | | | | | | |

#### 2.4a Výstupní charakteristika – úroveň L

| $R\,[\Omega]$ | $\infty$ | $10\,\text{k}$ | $4{,}7\,\text{k}$ | $2{,}2\,\text{k}$ | $1{,}0\,\text{k}$ | $470$ | $220$ | $100$ | $68$ | $47$ | $33$ |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| $U_2\,[\text{V}]$ | | | | | | | | | | | |
| $I_2\,[\text{mA}]$ | | | | | | | | | | | |

#### 2.4b Výstupní charakteristika – úroveň H

| $R\,[\Omega]$ | $\infty$ | $10\,\text{k}$ | $4{,}7\,\text{k}$ | $2{,}2\,\text{k}$ | $1{,}0\,\text{k}$ | $470$ | $220$ | $100$ | $68$ | $47$ | $33$ |
| :--- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| $U_2\,[\text{V}]$ | | | | | | | | | | | |
| $I_2\,[\text{mA}]$ | | | | | | | | | | | |

---

## 3. Logické funkce a minimalizace

**Zadání:**

1. Pomocí integrovaných dvouvstupových hradel **NAND (7400)** a **NOR (7402)** navrhněte schémata pro tyto základní logické funkce: **BUFFER**, **NOT**, **AND**, **NAND**, **OR**, **NOR**, **EXOR** a **EXNOR**. Správnost návrhu zkontrolujte zapojením obvodů a ověřením funkcí podle pravdivostních tabulek.
2. Minimalizujte zadanou logickou funkci na logické **1** v Karnaughově mapě a pomocí De Morganových zákonů převeďte funkci na realizaci z hradel **NAND**. Totéž proveďte pro logické **0** a realizaci z hradel **NOR**. Navrhněte schémata a zkontrolujte správnost zapojením obvodů, ověřením podle pravdivostních tabulek a testerem Karnaughovy mapy:

| Ozn. | Zadaná logická funkce |
| :-: | :--- |
| a) | $F_1 = AB\overline{C}\overline{D} + A\overline{B}\overline{C}D + A\overline{B}CD + \overline{A}BC\overline{D} + ABC\overline{D} + AB\overline{C}D + ABCD$ |
| b) | $F_2 = \overline{A}\overline{B}\overline{C}\overline{D} + A\overline{B}\overline{C}\overline{D} + \overline{A}\overline{B}C\overline{D} + A\overline{B}C\overline{D} + \overline{A}\overline{B}CD + \overline{A}BCD + AB\overline{C}D + A\overline{B}\overline{C}D$ |
| c) | $F_3 = \overline{A}\overline{B}C\overline{D} + A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}\overline{D} + ABC\overline{D} + AB\overline{C}\overline{D} + AB\overline{C}D + \overline{A}B\overline{C}D + ABCD + \overline{A}BC\overline{D}$ |
| d) | $F_4 = \overline{A}B\overline{C}D + AB\overline{C}D + \overline{A}\overline{B}C\overline{D} + A\overline{B}CD + \overline{A}\overline{B}\overline{C}\overline{D} + A\overline{B}C\overline{D} + \overline{A}\overline{B}\overline{C}D + \overline{A}B\overline{C}\overline{D}$ |
| e) | $F_5 = \overline{A}B\overline{C}D + \overline{A}\overline{B}CD + \overline{A}BC\overline{D} + A\overline{B}C\overline{D} + A\overline{B}CD + AB\overline{C}D + \overline{A}BCD + ABCD$ |
| f) | $F_6 = A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}D + AB\overline{C}D + \overline{A}\overline{B}C\overline{D} + A\overline{B}CD + \overline{A}\overline{B}CD + ABCD + \overline{A}BCD$ |
| g) | $F_7 = A\overline{B}C\overline{D} + \overline{A}BC\overline{D} + A\overline{B}CD + \overline{A}\overline{B}CD + ABCD + \overline{A}BCD + AB\overline{C}D + \overline{A}B\overline{C}D$ |
| h) | $F_8 = \overline{A}B\overline{C}\overline{D} + \overline{A}B\overline{C}D + AB\overline{C}D + \overline{A}\overline{B}CD + \overline{A}BCD + ABCD + A\overline{B}CD$ |
| i) | $F_9 = A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}D + AB\overline{C}D + \overline{A}\overline{B}CD + \overline{A}BCD + ABCD + A\overline{B}CD + \overline{A}\overline{B}C\overline{D} + ABC\overline{D}$ |
| j) | $F_{10} = AB\overline{C}\overline{D} + A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}D + AB\overline{C}D + A\overline{B}\overline{C}D + \overline{A}\overline{B}CD + \overline{A}BCD + ABCD + A\overline{B}CD + \overline{A}\overline{B}C\overline{D} + ABC\overline{D} + A\overline{B}C\overline{D}$ |
| k) | $F_{11} = \overline{A}\overline{B}CD + \overline{A}BCD + ABCD + A\overline{B}CD + \overline{A}B\overline{C}\overline{D} + AB\overline{C}\overline{D} + A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}D + AB\overline{C}D + ABC\overline{D}$ |
| l) | $F_{12} = \overline{A}\overline{B}CD + \overline{A}BCD + ABCD + A\overline{B}CD + \overline{A}\overline{B}\overline{C}\overline{D} + A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}D + AB\overline{C}D + ABC\overline{D}$ |
| m) | $F_{13} = A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}D + AB\overline{C}D + \overline{A}\overline{B}CD + \overline{A}BCD + ABCD + \overline{A}\overline{B}C\overline{D}$ |
| n) | $F_{14} = \overline{A}B\overline{C}D + AB\overline{C}D + \overline{A}BCD + ABCD + A\overline{B}CD + \overline{A}BC\overline{D} + A\overline{B}C\overline{D}$ |
| o) | $F_{15} = \overline{A}B\overline{C}\overline{D} + \overline{A}B\overline{C}D + \overline{A}\overline{B}CD + \overline{A}BCD + ABCD + A\overline{B}CD$ |
| p) | $F_{16} = A\overline{B}\overline{C}\overline{D} + \overline{A}\overline{B}CD + ABCD + \overline{A}\overline{B}C\overline{D} + ABC\overline{D}$ |
| q) | $F_{17} = AB\overline{C}\overline{D} + A\overline{B}\overline{C}\overline{D} + AB\overline{C}D + A\overline{B}\overline{C}D + \overline{A}\overline{B}CD + ABCD + A\overline{B}CD + \overline{A}\overline{B}C\overline{D} + ABC\overline{D} + A\overline{B}C\overline{D}$ |
| r) | $F_{18} = \overline{A}B\overline{C}\overline{D} + AB\overline{C}\overline{D} + A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}D + AB\overline{C}D + ABCD + ABC\overline{D}$ |
| s) | $F_{19} = \overline{A}\overline{B}\overline{C}\overline{D} + A\overline{B}\overline{C}\overline{D} + ABCD + ABC\overline{D}$ |
| t) | $F_{20} = A\overline{B}\overline{C}\overline{D} + AB\overline{C}D + A\overline{B}CD + \overline{A}\overline{B}C\overline{D}$ |
| u) | $F_{21} = AB\overline{C}D + \overline{A}\overline{B}CD + \overline{A}BCD + ABCD + \overline{A}BC\overline{D} + A\overline{B}C\overline{D}$ |
| v) | $F_{22} = \overline{A}B\overline{C}\overline{D} + \overline{A}\overline{B}CD + \overline{A}BCD + ABCD$ |
| w) | $F_{23} = A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}D + ABCD + \overline{A}\overline{B}C\overline{D} + ABC\overline{D}$ |
| x) | $F_{24} = AB\overline{C}\overline{D} + A\overline{B}\overline{C}\overline{D} + A\overline{B}\overline{C}D + \overline{A}\overline{B}C\overline{D} + ABC\overline{D} + A\overline{B}C\overline{D}$ |
| y) | $F_{25} = \overline{A}B\overline{C}\overline{D} + AB\overline{C}\overline{D} + A\overline{B}\overline{C}\overline{D} + A\overline{B}CD$ |
| z) | $F_{26} = A\overline{B}\overline{C}\overline{D} + \overline{A}\overline{B}\overline{C}\overline{D} + \overline{A}\overline{B}CD + ABC\overline{D}$ |
| A) | $F_{27} = A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}D + \overline{A}\overline{B}CD + \overline{A}BCD + A\overline{B}CD + \overline{A}\overline{B}C\overline{D}$ |
| B) | $F_{28} = \overline{A}B\overline{C}D + AB\overline{C}D + \overline{A}BCD + \overline{A}BC\overline{D} + A\overline{B}C\overline{D}$ |
| C) | $F_{29} = \overline{A}B\overline{C}\overline{D} + \overline{A}B\overline{C}D + AB\overline{C}D + \overline{A}BCD$ |
| D) | $F_{30} = A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}D + ABCD + \overline{A}\overline{B}C\overline{D} + ABC\overline{D}$ |
| E) | $F_{31} = AB\overline{C}\overline{D} + A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}D + A\overline{B}\overline{C}D + \overline{A}\overline{B}C\overline{D} + ABC\overline{D} + A\overline{B}C\overline{D}$ |
| F) | $F_{32} = \overline{A}B\overline{C}\overline{D} + AB\overline{C}\overline{D} + A\overline{B}\overline{C}\overline{D} + \overline{A}B\overline{C}D + \overline{A}BCD + A\overline{B}CD$ |
| G) | $F_{33} = \overline{A}\overline{B}\overline{C}\overline{D} + A\overline{B}\overline{C}\overline{D} + \overline{A}\overline{B}CD + ABC\overline{D}$ |

---

## 4. Optoelektronické součástky

**Zadání:**

1. Změřte V-A charakteristiky červené, zelené a žluté LED v propustném směru $I_F = f(U_F)$ pro proudy $1,\; 2,\; 3,\; 4,\; 5,\; 10,\; 15\text{ a }20\,\text{mA}$. Do obvodu zapojte ochranný odpor $220\,\Omega$ (`K22`) a z naměřených hodnot sestrojte grafické závislosti.
2. Určete zapojení vývodů sedmisegmentového LED displeje se společnou anodou (SA) připojením na zdroj přes ochranný odpor $220\,\Omega$ (`K22`).

---

## 5. Kodéry a dekodéry

**Zadání:**

1. Dle katalogu zapojte **IO 7442** – dekodér BCD / 1 z 10 a 10 ks LED s ochranným odporem $220\,\Omega$ (`K22`) ve společných anodách.
2. Dle katalogu zapojte **IO D146(7)** – dekodér BCD / 7 segmentů s LED displejem se sedmi ochrannými rezistory $220\,\Omega$ (`K22`) v katodách.
3. Dle katalogu zapojte **IO D345** a **D347** – dekodéry BCD / 7 segmentů s LED displejem bez ochranných odporů (vnitřní proudové zdroje $8\text{–}12\,\text{mA}$).
4. Dle katalogu zapojte v kladné napájecí větvi s ochranným odporem $270\,\Omega$ (`K27`) **IO MH1KK1** – kodér 16tlačítkové klávesnice. Funkci prověřte podle pravdivostní tabulky pomocí modulu dekodéru se sedmisegmentovkou; výběrové výstupy použijte pro zhasnutí displeje, pokud není stisknuto žádné tlačítko.
