# Laboratorní úlohy – Klopné obvody (3. ročník)

> **Předmět:** EPO | **Téma:** Klopné obvody AKO, MKO, BKO, SKO, RS/RST, JK (7472) a D (7474)

---

## 1. Astabilní klopný obvod (AKO)

**Zadání:**

1. **AKO se 2 tranzistory KC 238 (NPN):** Dle schématu zapojte AKO, bázové odpory $R_B$ volte v řádu $10\,\text{k}\Omega$, kolektorové odpory $R_C$ volte v řádu $100\,\Omega$. Podle zadaných časů překlápění vypočtěte hodnoty kapacit $C$ a připojte je do obvodu (elektrolytický kondenzátor kladným pólem `+` ke kolektoru). Při nízkých frekvencích pozorujte překlápění na svítivých diodách LED zapojených sériově s $R_C$; při vyšších frekvencích LED nezapojujte a činnost obvodu pozorujte na osciloskopu.
2. **AKO s hradly NAND (IO 7400):** Dle schématu zapojte hradla NAND v nesymetrickém a symetrickém zapojení. Použité odpory volte z hodnot $220\,\Omega\text{ až }680\,\Omega$, vypočtené kapacity připojte do obvodu (elektrolytický kondenzátor `+` k výstupu hradla). Při nízkých frekvencích pozorujte blikání na LED zapojené přes odpor $100\,\Omega\text{ až }560\,\Omega$ na výstup zbylého hradla NAND – vlastní AKO nezatěžujte. Činnost obvodu pozorujte na osciloskopu.
3. **AKO s operačním zesilovačem 741:** Dle schématu zapojte AKO s operačním zesilovačem 741 a zjistěte vliv referenčního napětí v rozsahu $-10\,\text{V}\text{ až }+10\,\text{V}$.
4. **AKO s časovačem NE 555:** Dle schématu zapojte AKO s integrovaným časovačem NE 555 *(viz též vypracovaný protokol [protokol-01-astabilni-ko-555.md](protokol-01-astabilni-ko-555.md))*.

---

## 2. Monostabilní klopný obvod (MKO)

**Zadání:**

1. **MKO se 2 tranzistory KC 238 (NPN):** Dle schématu zapojte MKO, bázové odpory $R_B$ volte v řádu $10\,\text{k}\Omega$, kolektorové odpory $R_C$ volte v řádu $100\,\Omega$. Podle zadaných časů impulzu vypočtěte hodnotu kapacity $C$ a připojte ji do obvodu (elektrolytický kondenzátor `+` ke kolektoru). Činnost obvodu pozorujte na osciloskopu.
2. **MKO s hradly NAND (IO 7400):** Dle schématu zapojte hradla NAND pro zkrácení impulzu s integračním a derivačním článkem a pro prodloužení impulzu. Činnost obvodu pozorujte na osciloskopu.
3. **MKO s časovačem NE 555:** Dle schématu zapojte MKO s integrovaným časovačem NE 555.
4. **Integrovaný MKO 74121 / 74123:** Dle schématu zapojte integrovaný MKO typu 74121 (1×) nebo 74123 (2×).

---

## 3. Bistabilní klopný obvod (BKO)

**Zadání:**
Dle schématu zapojte BKO se 2 tranzistory **KC 238 (NPN)** doplněný elektronickým přepínačem s diodami. Bázové odpory $R_B$ a odpory přepínače volte v řádu $10\,\text{k}\Omega$, kolektorové odpory $R_C$ volte v řádu $1\,\text{k}\Omega$. Činnost obvodu pozorujte na osciloskopu.

---

## 4. Schmittův klopný obvod (SKO)

**Zadání:**

1. **SKO se 2 tranzistory KC 238 (NPN):** Dle schématu zapojte SKO; na vstup připojte odpor $10\,\text{k}\Omega$ a antiparalelní diodu k přechodu BE prvního tranzistoru, kolektorové odpory $R_C$ volte v řádu $1\,\text{k}\Omega$, společný emitorový odpor $R_E = 100\,\Omega\text{–}220\,\Omega$, odporový dělič do báze druhého tranzistoru v řádu $10\,\text{k}\Omega$. Činnost obvodu pozorujte na osciloskopu.
2. **SKO s operačním zesilovačem:** Dle schématu zapojte SKO s operačním zesilovačem a zjistěte vliv referenčního napětí v rozsahu $-10\,\text{V}\text{ až }+10\,\text{V}$.

---

## 5. Klopné obvody RS a RST

**Zadání:**
Dle schématu zapojte **RS** a **RST** klopný obvod pomocí hradel **NAND (IO 7400)** a **NOR (IO 7402)** a ověřte jejich funkce podle pravdivostních tabulek.

---

## 6. Klopný obvod JK

**Zadání:**
Dle schématu zapojte integrovaný klopný obvod **JK 7472**, ověřte jeho funkci podle pravdivostní tabulky, zapojte jej také v režimu dvojkového čítače (děliče) a pozorujte chování na osciloskopu.

---

## 7. Klopný obvod D

**Zadání:**
Dle schématu zapojte integrovaný klopný obvod **D 7474**, ověřte jeho funkci podle pravdivostní tabulky, zapojte jej také v režimu dvojkového čítače (děliče) a pozorujte chování na osciloskopu.

---

## Poznámky k měření

- V daných měřicích bodech (kolektory a báze obou tranzistorů, u hradel vstupy a výstupy) pozorujte na osciloskopu časové průběhy.
- Průběhy překreslete s uvedením hodnot napětí a času; naměřené hodnoty porovnejte s teoretickými předpoklady a případné rozdíly zdůvodněte.
- Zjistěte vliv obvodových součástek $R, C$ na generované impulzy a určete mezní frekvence obvodů (u SKO spínací/vstupní napětí), kdy obvody přestávají správně pracovat.
- Budicí signál přiveďte z výstupu NF generátoru (TTL nebo SIN).
- U obvodů s operačním zesilovačem ověřte vliv referenčního napětí v rozsahu $-10\,\text{V}\text{ až }+10\,\text{V}$.
- Funkce klopných obvodů RS, RST, JK a D ověřte logickou sondou dle katalogu.
