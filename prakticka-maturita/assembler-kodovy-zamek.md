# Assembler (8051 / ATMEL): Kódový zámek (včetně verze s přerušením)

> **Téma:** Tři varianty implementace kódového zámku pro jednočipový mikropočítač řady MCS-51 (ATMEL 89C51/89C52) s klávesnicí na bráně `P3` a LED indikací na `P0`, `P1`, `P2` – včetně varianty s příznakem `F0` a časovým limitem přes přerušení časovače `T1`.

---

## Přehled tří variant řešení

| Varianta | Kód pro odemčení | Chování při chybě | Počet pokusů / timeout |
| :--- | :---: | :--- | :--- |
| **1. Zámek (`Zamek`)** | `4, 3, 2, 1` | Okamžitý skok na `chyba` při první špatné číslici | 3 pokusy → blikání `P2 = 18h` (20×), pak návrat na `start` |
| **2. Jiný zámek (`ZAMEK.ASM`)** | `1, 2, 3, 4` | Vždy načte všechny 4 číslice, chybu si zapamatuje v bitu `F0` | 3 pokusy → blikání `P2 = FFh` (5×) a zablokování (`nic: jmp nic`) |
| **3. Zámek s přerušením** | `1, 2, 3, 4` | Vždy načte všechny 4 číslice (příznak `F0`), navíc hlídá časový limit zadání | **Timeout přes přerušení časovače T1 (`ORG 1Bh`)** → zahodí rozdělaný kód |

---

## 1. Kódový zámek – základní varianta (`Zamek`)

Čtyřmístný kód je uložen v tabulce `kod: DB 04h, 03h, 02h, 01h`. Počet dosud zadaných číslic se zobrazuje binárně na `P0`. Při správném zadání celého kódu se rozsvítí krajní LED na `P1` (`#81h`) po dobu cca $3\text{ s}$ ($12 \times 0{,}25\text{ s}$). Po 3 chybných pokusech se spustí poplach — 20× zablikají vnitřní LED na `P2` (`#18h`).

```asm
; Zamek

start:  MOV  R2, #00h          ; do registru R2 ulozime 0 (nulty pokus)

znovu:  MOV  P0, #00h          ; vynulujem branu P0
        MOV  P1, #00h          ; vynulujem branu P1
        MOV  P2, #00h          ; vynulujem branu P2

        MOV  DPTR, #kod        ; do DPTR ulozime adresu tabulky "kod"
        MOV  R0, #00h          ; do R0 ulozime 0 (bylo stisknuto 0 cislic)
        MOV  R1, #04h          ; do R1 ulozime 4 (4 cisla v kodu)

dalsi:  CLR  A                 ; vynulujem A
        MOVC A, @A+DPTR        ; nacteme cislo z tabulky "kod"
        MOV  B, A              ; cislo z kodu ulozime do registru B
        ACALL KLAV             ; zavolame podprogram KLAV
        ACALL CEKEJ            ; chvilku pockame
        INC  R0                ; zvetsime R0 o 1 (byla stisknuta dalsi cislice)
        INC  DPTR              ; posuneme ukazatel o 1 (na dalsi cislo v kodu)
        MOV  P0, R0            ; zobrazime na P0 pocet stisknutych cislic
        CJNE A, B, chyba       ; nesouhlasi-li hodnota nactena z tabulky s hodnotou
                               ; stisknutou na klavesnici, skocime na "chyba"
        DJNZ R1, dalsi         ; probehlo-li vse ok, vratime se na "dalsi"

        MOV  P1, #81h          ; zobrazime na brane P1: "ok, kod prijat"
        MOV  R1, #12           ; pockame...
svit:   ACALL CEKEJ
        DJNZ R1, svit

        SJMP start             ; vratime se na "start"

chyba:  INC  R2                ; pripocteme chybne zadani
        CJNE R2, #03h, znovu   ; nebyla-li to treti chyba, vratime se na "znovu"
        MOV  R1, #20           ; dvacetkrat za sebou...
blikej: MOV  P2, #18h          ; rozsvitime vnitrni ledky na P2
        ACALL CEKEJ            ; pockame
        MOV  P2, #00h          ; zhasneme ledky na P2
        ACALL CEKEJ            ; pockame
        DJNZ R1, blikej

        SJMP start             ; vratime se zpet

; Tabulka s kodem
kod:    DB 04h, 03h, 02h, 01h

; Podprogram KLAVESA, kod stisknute klavesy vrati v registru A
KLAV:   MOV  P3, #80h
jbit:   JB   P3.7, jbit
nbit:   JNB  P3.7, nbit
        MOV  P3, #0Fh
        MOV  A, P3
        RET

; Podprogram CEKEJ, ceka cca 0.25s
CEKEJ:  MOV  R7, #02h
cykl3:  MOV  R6, #0FFh
cykl2:  MOV  R5, #0FFh
cykl1:  DJNZ R5, cykl1
        DJNZ R6, cykl2
        DJNZ R7, cykl3
        RET

        END
```

> **Technická poznámka:** Návěští `blikej:` musí stát až na řádku `MOV P2, #18h` (nikoli před `MOV R1, #20`, jinak by se počitadlo v každém průchodu znovu nastavilo na 20). Instrukce `CJNE A, B, chyba` používá přímou adresu `B` (`0F0h`), což je v MCS-51 validní (`CJNE A, direct, rel`).

---

## 2. Kódový zámek s příznakem chyby `F0` (`ZAMEK.ASM`)

Bezpečnější varianta: při zadání chybné číslice neprozradí chybu okamžitě, ale nastaví uživatelský příznak `F0` (`setb f0`) a nechá uživatele dopsat všechny 4 číslice. Teprve po zadání čtvrté číslice vyhodnotí `jb f0, popl`. Po 3 chybných pokusech 5× zabliká celá brána `P2` a zámek se trvale zablokuje (`nic: jmp nic`).

```asm
; ZAMEK.ASM

start:  mov  r2, #00h
start1: mov  p0, #00h
        mov  p1, #00h
        mov  p2, #00h
        mov  p3, #0fh
        mov  dptr, #kod
        mov  r0, #00h
        mov  r1, #04h          ; 4 pruchody cyklem - 4 cifry
        clr  f0

dalsi:  clr  a
        movc a, @a+dptr
        mov  b, a
        call klav
        mov  r7, #1
        call cek1ms
        inc  r0
        inc  dptr
        mov  p0, r0
        cjne a, b, chyba
        jmp  nchyb
chyba:  setb f0
nchyb:  djnz r1, dalsi
        jb   f0, popl

        mov  p1, #10000001b
        mov  r6, #30
        call cekejs
        jmp  start

popl:   inc  r2
        cjne r2, #03h, start1

        mov  r1, #5
blikej: mov  p2, #11111111b
        mov  r6, #10
        call cekejs
        mov  p2, #00h
        mov  r6, #10
        call cekejs
        djnz r1, blikej
nic:    jmp  nic

klav:   mov  p3, #8fh
jbit:   jb   p3.7, jbit
        mov  a, p3
nbit:   jnb  p3.7, nbit
        ret

cekejs: mov  r7, #100
        call cek1ms
        djnz r6, cekejs
        ret

cek1ms: mov  r5, #250
cekej:  nop
        nop
        djnz r5, cekej
        djnz r7, cek1ms
        ret

kod:    db   01h, 02h, 03h, 04h
        end
```

---

## 3. Kódový zámek s timeoutem pomocí přerušení

Pokročilé řešení využívající oba hardwarové časovače mikropočítače 8051 (oba v 16bitovém režimu 1, `TMOD = #11h`):

- **Časovač 1 (`T1`, vektor přerušení `ORG 1Bh`):** hlídá časový limit (`TOUT EQU 100`) mezi stisky kláves. Pokud uživatel nestiskne další klávesu včas, přerušení vynuluje počitadlo načtených znaků (`R2`), zhasne indikaci na `P1` i příznak chyby `F0` — rozpracovaný kód se zahodí.
- **Časovač 0 (`T0`):** realizuje přesnou čekací smyčku `CEKEJ` (jeden průchod = $0{,}1\text{ s}$, počet desetin sekundy se předává v registru `A`).
- **Indikace zadaných číslic:** postupné rozsvěcení LED na `P1` zleva doprava pomocí bitové rotace `RR A` a `ORL A, #80h`.
- **Odemčení:** `P0 = #81h` po dobu $2\text{ s}$ (`A = #20`).
- **Poplach:** 4× zablikání `P0 = #7Eh` s periodou $1\text{ s}$ ($0{,}5\text{ s}$ svítí, $0{,}5\text{ s}$ zhasnuto).

```asm
; Zamek na kod s timeoutem pomoci preruseni

TOUT    EQU  100               ; timeout pri cekani na stisk klavesy
                               ; po jeho uplynuti se nactene kody zahodi

        SJMP START             ; skocim na teply start programu

        ORG  1Bh               ; vektor preruseni od casovace 1

; vlastni obsluha preruseni od casovace
        DJNZ R4, PCAS
        MOV  P1, #0            ; nuluji signalizaci poctu nactenych znaku
        MOV  R2, #0            ; nuluji pocitadlo nactenych znaku
        MOV  R4, #TOUT         ; nastavim delku timeoutu
        CLR  F0                ; nuluji priznak chyby
PCAS:   RETI

; nastaveni ridicich registru, bran a promennych
START:  MOV  TMOD, #11h        ; nachystam casovace (T0 i T1 v modu 1 - 16bit)
        MOV  TCON, #40h        ; spustim casovac 1 (TR1 = 1)
        MOV  IE, #80h          ; globalne povolim preruseni (EA = 1)

DOKOLA: MOV  P0, #0            ; zhasnu LED na branach P0-P2
        MOV  P1, #0
        MOV  P2, #0
        MOV  P3, #80h          ; nachystam branu P3 na cteni z klavesnice
        MOV  DPTR, #TAB        ; zacatek tabulky s kodem
        MOV  R2, #0            ; vynuluji pocitadlo nactenych znaku
        CLR  F0                ; vynuluji priznak chyby

; smycka pro nacitani z klavesnice
DALSIKL:
        MOV  R4, #TOUT         ; nastavim delku timeoutu
        SETB ET1               ; povolim preruseni od casovace 1
NESTISK:
        JB   P3.7, NESTISK     ; cekam na stisk klavesy
        CLR  ET1               ; zakazu preruseni od casovace 1
        MOV  P3, #0Fh          ; stisknuta klavesa, nactu jeji kod
        MOV  R3, P3            ; kod stisknute klavesy do R3
        MOV  P3, #80h
        MOV  A, P1             ; postupnym rozsvicovanim LED na brane P1
        RR   A                 ; signalizuji pocet stisknutych klaves
        ORL  A, #80h
        MOV  P1, A
STISK:  JNB  P3.7, STISK       ; cekam az bude klavesa uvolnena
        MOV  A, R2
        MOVC A, @A+DPTR        ; nactu kod z tabulky kodu
        INC  R2                ; zvysim pocitadlo nactenych znaku
        XRL  A, R3             ; porovnam stisknutou klavesu s kodem
        JZ   SPRAVNY           ; skocim pri spravne klavese
        SETB F0                ; nastavim priznak chyby
SPRAVNY:
        CJNE R2, #4, DALSIKL   ; jdeme cekat na dalsi klavesu
        JB   F0, POPLACH       ; byla-li aspon jedna chyba, signalizuji poplach
                               ; nejsou-li chyby, signalizuji odemceni

; signalizace odemceni
        MOV  P0, #81h          ; rozsvitim LED
        MOV  A, #20
        ACALL CEKEJ            ; cekam 2s
        MOV  P0, #0            ; zhasnu LED
        SJMP DOKOLA

; signalizace poplachu
POPLACH:
        MOV  R3, #4            ; blikam 4 krat
POPL1:  MOV  P0, #7Eh          ; rozsvitim LED
        MOV  A, #5
        ACALL CEKEJ            ; cekam 0,5s
        MOV  P0, #0            ; zhasnu LED
        MOV  A, #5
        ACALL CEKEJ            ; cekam 0,5s
        DJNZ R3, POPL1
        SJMP DOKOLA

; podprogram pro cekani 0.1s (pocet * 0.1s v akumulatoru A)
CEKEJ:  CLR  TR0
        CLR  TF0
        MOV  TH0, #79h
        MOV  TL0, #60h
        SETB TR0
CEKEJ1: JNB  TF0, CEKEJ1
        CLR  TF0
CEKEJ2: JNB  TF0, CEKEJ2
        DEC  A
        JNZ  CEKEJ
        RET

; kod pro odemceni
TAB:    DB   01, 02
        DB   03, 04

        END
```
