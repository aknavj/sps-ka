# Úloha č. 2 – Ovládání 8 LED s volbou motivu blikání (AT89C52)

> **Předmět:** EPO | **Téma:** Návrh zapojení a programu v ASM51 pro mikrokontrolér Atmel AT89C52 ovládající 8 LED se 3 tlačítky

## Zadání

Navrhněte zapojení a sestavte program v jazyce symbolických adres (ASM51) pro mikrokontrolér **Atmel AT89C52**, který ovládá 8 diod LED ve třech volitelných režimech blikání (rotace, čtení z tabulky, vlastní sekvence) spouštěných třemi tlačítky s časovou prodlevou $1\,\text{s}$.

## Použité přístroje a pomůcky

| Poř. č. | Název | Množství / parametry | Připojení na AT89C52 |
| :-: | :--- | :--- | :--- |
| 1 | Mikrokontrolér | Atmel AT89C52 (1 ks) | — |
| 2 | Krystal | $f = 12\,\text{MHz}$ (1 ks) | XTAL1 (19), XTAL2 (18) |
| 3 | LED diody | 8 ks | Brána `P0` (`P0.0`–`P0.7`) |
| 4 | Omezovací rezistory | 8 ks ($250\text{–}1\,000\,\Omega$) | V sérii s LED proti $+U_{CC}$ |
| 5 | Tlačítka | 3 ks | `P1.0`, `P1.1`, `P1.2` proti GND |
| 6 | Blokovací keramický kondenzátor | $100\,\text{nF}$ | Napájení $+5\,\text{V}$ / GND |
| 7 | Nepájivé kontaktní pole, propojovací vodiče, programátor | Napájení $+5\,\text{V}$ | — |

## Teoretický rozbor a schéma zapojení

Mikrokontrolér **AT89C52** (architektura 8051) řídí osm LED diod připojených k bráně `P0` (zapojených proti $+U_{CC}$, tedy svítících při výstupní logické `0`) a snímá tři tlačítka na pinech `P1.0` až `P1.2` (aktivní v logické `0`):
1. **`P1.0` – Rotace:** bitová rotace vzoru v akumulátoru `A` doprava (`RR A`).
2. **`P1.1` – Načtení z tabulky:** postupné čtení 8 vzorů z paměti programu přes ukazatel `DPTR` (`MOVC A,@A+DPTR`).
3. **`P1.2` – Vlastní sekvence:** symetrické rozsvěcování a zhasínání LED od krajů do středu a zpět.

### Výpočet strojového cyklu a čekací smyčky

U mikrokontrolérů řady 8051 trvá jeden strojový cyklus 12 period hodinového oscilátoru. Při krystalu $f_{\text{krystalu}} = 12\,\text{MHz}$:

$$T_{\text{cykl}} = \frac{1}{f_{\text{krystalu}}} = \frac{1}{12 \cdot 10^6} \approx 0{,}0833\,\mu\text{s}, \qquad T_{\text{stroj}} = 12 \cdot T_{\text{cykl}} = 1\,\mu\text{s}$$

Pro dosažení prodlevy $t = 1\,\text{s} = 1\,000\,000\,\mu\text{s}$ jsou použity tři vnořené smyčky v podprogramu `CEKEJ` (využívající registry `R5`, `R6`, `R7`, aby neovlivňovaly registry hlavního programu):
- vnitřní smyčka (`8× NOP` + `DJNZ R7`, tj. $10\,\mu\text{s}$ na průchod, `R7 = 200`): $200 \cdot 10\,\mu\text{s} = 2\,000\,\mu\text{s} = 2\,\text{ms}$,
- prostřední smyčka (`R6 = 250`): $250 \cdot 2\,\text{ms} = 500\,\text{ms}$,
- vnější smyčka (`R5 = 2`): $2 \cdot 500\,\text{ms} = 1\,000\,\text{ms} = 1\,\text{s}$.

![Schéma zapojení mikropočítače AT89C52 s 8 LED a 3 tlačítky](obrazky/protokol-02-atmel-schema.png)

## Postup měření

1. Zapojíme mikrokontrolér AT89C52 na nepájivém poli podle schématu včetně krystalu $12\,\text{MHz}$, resetovacího obvodu, blokovacího kondenzátoru $100\,\text{nF}$, 8 LED s omezovacími rezistory na bráně `P0` a 3 tlačítek na pinech `P1.0`–`P1.2`.
2. Navrhneme vývojový diagram a zapíšeme zdrojový program v jazyce ASM51.
3. Program přeložíme assemblerem **AS51** (vznikne kontrolní výpis `*.PRN` a binární obraz ve formátu Intel HEX `*.HEX`).
4. Soubor `*.HEX` nahrajeme programátorem do vnitřní FLASH paměti mikrokontroléru AT89C52.
5. Vložíme naprogramovaný mikrokontrolér do obvodu, připojíme napájení $+5\,\text{V}$ a stiskem jednotlivých tlačítek ověříme všechny tři režimy blikání i přesnost časové prodlevy $1\,\text{s}$.

## Naměřené hodnoty a výpočty

### Vývojový diagram

![Vývojový diagram programu pro výběr blikání LED](obrazky/protokol-02-atmel-vyvojovy-diagram.png)

### Výpis programu (ASM51)

```asm
; Program pro výběr tří motivů blikání 8 LED pomocí AT89C52 (f_XTAL = 12 MHz)

START:  MOV P0,#0FFH            ; zhasnutí všech 8 LED (aktivní v log. 0)
        MOV P1,#0FFH            ; nastavení brány P1 pro čtení tlačítek
SEM:    JNB P1.0,Rotace         ; tlačítko 1 -> rotace
        JNB P1.1,Tabul          ; tlačítko 2 -> tabulka
        JNB P1.2,Hodn           ; tlačítko 3 -> vlastní sekvence
        JMP SEM

Rotace: MOV A,#11H
        MOV R0,#8
blik:   MOV P0,A
        CALL CEKEJ
        RR A
        DJNZ R0,blik
        JMP START

Tabul:  MOV DPTR,#TAB
        MOV R1,#8
Tu:     CLR A
        MOVC A,@A+DPTR
        MOV P0,A
        CALL CEKEJ
        INC DPTR
        DJNZ R1,Tu
        JMP START

Hodn:   MOV R0,#5
Hodn1:  MOV P0,#00000000b
        CALL CEKEJ
        MOV P0,#10000001b
        CALL CEKEJ
        MOV P0,#11000011b
        CALL CEKEJ
        MOV P0,#11100111b
        CALL CEKEJ
        MOV P0,#11111111b
        CALL CEKEJ
        MOV P0,#11100111b
        CALL CEKEJ
        MOV P0,#11000011b
        CALL CEKEJ
        MOV P0,#10000001b
        CALL CEKEJ
        DJNZ R0,Hodn1
        JMP START

; Čekací podprogram cca 1 s při f_XTAL = 12 MHz (T_stroj = 1 us)
CEKEJ:  MOV R5,#2
CEKEJ0: MOV R6,#250
CEKEJ1: MOV R7,#200
CEKEJ2: NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        DJNZ R7,CEKEJ2          ; 200 * 10 us = 2 ms
        DJNZ R6,CEKEJ1          ; 250 * 2 ms  = 500 ms
        DJNZ R5,CEKEJ0          ; 2 * 500 ms  = 1 s
        RET

TAB:    DB 01010101b,10101010b,11001100b,00110011b
        DB 11110000b,00001111b,11011011b,00100100b
```

## Závěr

Zapojený obvod s mikrokontrolérem AT89C52 pracoval spolehlivě. Po stisku příslušného tlačítka na bráně `P1` se bezchybně spustil zvolený světelný motiv na osmi diodách LED na bráně `P0` s časovým krokem přibližně $1\,\text{s}$ a po dokončení cyklu se program vrátil do výchozího stavu čekání na další volbu.
