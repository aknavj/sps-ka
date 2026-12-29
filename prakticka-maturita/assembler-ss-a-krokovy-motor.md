# Assembler (8051 / ATMEL): Stejnosměrný (SS) a krokový motor

> **Téma:** Řízení stejnosměrného a krokového motoru mikropočítačem řady MCS-51 (ATMEL 89C51/89C52) – klávesnice na bráně `P3`, výstup na D/A převodník nebo budič motorů na `P0`, indikační LED na `P1` a `P2`.

---

## 1. Řízení stejnosměrného (SS) motoru (`Motor`)

Stejnosměrný motorek je napájen přes bipolární D/A převodník připojený na bránu `P0` (`80h` = $0\text{ V}$ = stop, `00h` = maximální otáčky vpravo, `FFh` = maximální otáčky vlevo).

Po spuštění si uživatel vybere režim:
- **Klávesa `0` — přímé řízení** (rozsvítí se indikační brána `P1 = FFh`): každá další stisknutá klávesa `0`–`F` se vynásobí `16` (`MUL AB`) a pošle přímo na `P0` (`00h, 10h, ..., 80h [stop], ..., F0h`).
- **Klávesa `1` — programové řízení** (rozsvítí se brána `P2 = FFh`): cyklicky provádí pevně naprogramovanou sekvenci otáček a zastavení:
  1. Poloviční otáčky vpravo (`P0 = 40h`) po dobu $2\text{ s}$ (`4 × 0,5 s`),
  2. Stop (`P0 = 80h`) na $1{,}5\text{ s}$ (`3 × 0,5 s`),
  3. Plné otáčky vlevo (`P0 = FFh`) po dobu $4\text{ s}$ (`8 × 0,5 s`),
  4. Poloviční otáčky vlevo (`P0 = A0h`) po dobu $3\text{ s}$ (`6 × 0,5 s`),
  5. Stop (`P0 = 80h`) na $1\text{ s}$ (`2 × 0,5 s`),
  6. Plné otáčky vpravo (`P0 = 00h`) po dobu $3\text{ s}$ (`6 × 0,5 s`),
  7. Stop (`P0 = 80h`) na $2{,}5\text{ s}$ (`5 × 0,5 s`) a opakování od začátku.

```asm
; Rizeni SS motorku pomoci mikropocitace
;
; Ovladani: ze zacatku si uzivatel vybere mezi primym rizenim ci
; rizenim ovladanym programem:
;   pro prime rizeni stiskni 0 - rozsviti se brana P1
;   pro programove rizeni stiskni 1 - rozsviti se brana P2

start:  MOV  P0, #80h          ; nastavime branu P0 na 0V
        MOV  P1, #00h          ; vynulujeme branu P1
        MOV  P2, #00h          ; vynulujeme branu P2
        MOV  P3, #80h          ; pripravime branu P3 na cteni z klavesnice

jbit:   JB   P3.7, jbit        ; cekame dokud neni klavesa stisknuta
nbit:   JNB  P3.7, nbit        ; cekame dokud neni klavesa uvolnena
        MOV  P3, #0Fh          ; uvolnime 4 nizsi bity na klavesnici
        MOV  A, P3             ; nacteme hodnotu stisknute klavesy do A

        CJNE A, #0, dal0       ; neni-li hodnota klavesy 0, pokracujeme na "dal0"
        SJMP prime             ; jinak spustime prime rizeni
dal0:   CJNE A, #1, start      ; neni-li hodnota klavesy ani 1, vracime se na "start"
        SJMP prgrm             ; jinak spustime programove rizeni

; prime rizeni
prime:  MOV  P1, #0FFh         ; rozsvitime branu P1
zpet:   MOV  P3, #80h          ; pripravime branu P3 na cteni z klavesnice
jbit2:  JB   P3.7, jbit2       ; cekame dokud neni klavesa stisknuta
nbit2:  JNB  P3.7, nbit2       ; cekame dokud neni klavesa uvolnena
        MOV  P3, #0Fh          ; uvolnime 4 nizsi bity na klavesnici
        MOV  A, P3             ; nacteme hodnotu stisknute klavesy do A

        MOV  B, #16d           ; do B ulozime 16 dekadicky
        MUL  AB                ; vynasobime 16 s hodnotou z klavesnice
        MOV  P0, A             ; a vysleme na branu P0
        SJMP zpet              ; skocime "zpet"

; programove rizeni
prgrm:  MOV  P2, #0FFh         ; rozsvitime branu P2

        MOV  P0, #40h          ; polovicni otacky vpravo po 2s
        MOV  R0, #4
krok1:  ACALL CEKEJ
        DJNZ R0, krok1

        MOV  P0, #80h          ; stop na 1.5s
        MOV  R0, #3
krok2:  ACALL CEKEJ
        DJNZ R0, krok2

        MOV  P0, #0FFh         ; plne otacky vlevo po 4s
        MOV  R0, #8
krok3:  ACALL CEKEJ
        DJNZ R0, krok3

        MOV  P0, #0A0h         ; polovicni otacky vlevo po 3s
        MOV  R0, #6
krok4:  ACALL CEKEJ
        DJNZ R0, krok4

        MOV  P0, #80h          ; stop na 1s
        ACALL CEKEJ
        ACALL CEKEJ

        MOV  P0, #00h          ; plne otacky vpravo po 3s
        MOV  R0, #6
krok5:  ACALL CEKEJ
        DJNZ R0, krok5

        MOV  P0, #80h          ; stop na 2.5s
        MOV  R0, #5
krok6:  ACALL CEKEJ
        DJNZ R0, krok6

        SJMP prgrm             ; cele to opakujeme

; podprogram CEKEJ, ceka cca 0.5s
CEKEJ:  MOV  R7, #04h
cykl3:  MOV  R6, #0FFh
cykl2:  MOV  R5, #0FFh
cykl1:  DJNZ R5, cykl1
        DJNZ R6, cykl2
        DJNZ R7, cykl3
        RET

        END
```

---

## 2. Krokový motor – jednoduchý osmitakt (`Kro_moto`)

Plynulé otáčení čtyřfázového krokového motoru v osmitaktním režimu (půlkrok) na dolních 4 bitech brány `P0` (`01h → 03h → 02h → 06h → 04h → 0Ch → 08h → 09h`) s periodou kroku $20\text{ ms}$ (podprogram `cek_ms`).

```asm
; Kro_moto - jednoduche osmitaktni rizeni krokoveho motoru

        mov  P0, #0h
        mov  P1, #0h
        mov  P2, #0h
        mov  P3, #0h

dokola: mov  P0, #01h
        mov  R7, #20
        call cek_ms
        mov  P0, #03h
        mov  R7, #20
        call cek_ms
        mov  P0, #02h
        mov  R7, #20
        call cek_ms
        mov  P0, #06h
        mov  R7, #20
        call cek_ms
        mov  P0, #04h
        mov  R7, #20
        call cek_ms
        mov  P0, #0Ch
        mov  R7, #20
        call cek_ms
        mov  P0, #08h
        mov  R7, #20
        call cek_ms
        mov  P0, #09h
        mov  R7, #20
        call cek_ms
        jmp  dokola

; zpozdeni (R7 * cca 1 ms pri 12 MHz)
cek_ms:  mov  A, R7
cek_ms2: mov  R6, #250
cek_ms1: nop
         nop
         djnz R6, cek_ms1
         djnz R7, cek_ms2
         mov  R7, A
         ret
```

---

## 3. Krokový motor – koncept s tabulkami `tab1`/`tab2` (`Kr_motor`)

Studentský koncept pro řízení krokového motoru s přepínáním směru otáčení přes dvě tabulky (`tab1: 09h, 0Ch, 06h, 03h` a `tab2: 03h, 06h, 0Ch, 09h`) spouštěný klávesou `4`.

```asm
; Kr_motor - koncept rizeni s tabulkami smeru

        mov  P0, #00h
        mov  P1, #00h
        mov  P2, #00h
        mov  P3, #80h

jbit:   jb   P3.7, jbit
nbit:   jnb  P3.7, nbit
        mov  P3, #0Fh
        mov  A, P3
tam:    cjne A, #4, tam        ; pozn.: pri stisku jine klavesy by se zde zacyklil (ma skakat na jbit)

prgrm:  mov  R0, #25
krok1:  mov  dptr, #tab1       ; pozn.: chybi cteni z tabulky (MOVC A,@A+DPTR) a zapis na P0
        call cekej
        djnz R0, krok1

        mov  R0, #4
krok2:  call cekej
        djnz R0, krok2

        mov  R0, #14
krok3:  mov  dptr, #tab2
        call cekej
        djnz R0, krok3

        mov  R0, #6
krok4:  call cekej
        djnz R0, krok4
        sjmp prgrm

cekej:  mov  R7, #04h
cykl3:  mov  R6, #0FFh
cykl2:  mov  R5, #0FFh
cykl1:  djnz R5, cykl1
        djnz R6, cykl2
        djnz R7, cykl3
        ret

tab1:   db   09h, 0Ch, 06h, 03h
tab2:   db   03h, 06h, 0Ch, 09h

        end
```

> **Upozornění:** Tento koncept není kompletní — v cyklech `krok1` a `krok3` pouze nastavuje `DPTR`, ale chybí vlastní čtení bajtů přes `MOVC A, @A+DPTR`, jejich posílání na `P0` a cyklický posun indexu `0..3`. Rovněž na řádku `tam: cjne A, #4, tam` je nutné skákat zpět na `jbit` (po opětovném nastavení `P3, #80h`), jinak program při stisku jiné klávesy zamrzne. Kompletní funkční variantu pro 4-takt i 8-takt viz níže (`krokacicek`).

---

## 4. Krokový motor – 4-takt i 8-takt s přepínáním směru (`krokacicek`)

Kompletní úloha řídící krokový motor na `P0` s výběrem režimu klávesnicí:
- **Klávesa `4` (4-takt):** 30 kroků vpřed (`0Ch → 09h → 03h → 06h`, zpoždění `cekej` = $0{,}5\text{ s}$), pauza $3\text{ s}$ ($6 \times 0{,}5\text{ s}$), poté 15 kroků vzad (`0Ch → 06h → 03h → 09h`, zpoždění `cekej2` = $0{,}75\text{ s}$), pauza $2\text{ s}$ ($4 \times 0{,}5\text{ s}$) a opakování.
- **Klávesa `8` (8-takt, inverzní logika výstupu):** 30 kroků vpřed (`0Eh → 0Ch → 0Dh → 09h → 0Bh → 03h → 07h → 06h`), pauza $3\text{ s}$, poté 15 kroků vzad (`0Bh → 09h → 0Dh → 0Ch → 0Eh → 06h → 07h → 03h`), pauza $2\text{ s}$.

```asm
; krokacicek

prip:   mov  p0, #0fh
        mov  p1, #00h
        mov  p2, #00h
        mov  p3, #80h

stisk1:  jb   p3.7, stisk1
nstisk1: jnb  p3.7, nstisk1
         mov  p3, #0fh
         mov  a, P3

test1:  cjne a, #04h, test2    ; testuje jestli nebyla zmacknuta klavesa 4
        sjmp vynul             ; jestli jo, jde na vynul

test2:  cjne a, #08h, prip     ; testuje jestli nebyla zmacknuta klavesa 8
        sjmp vynul3            ; jestli jo, jde na vynul3

; --- 4-TAKT (klavesa 4) ---
vynul:  mov  r6, #00h          ; nuluje si r6
krok1:  mov  P0, #0Ch          ; posilani vypoctenych cisel na branu
        acall cekej            ; volani zpozdeni 0.5s
        inc  r6                ; pricte 1 do r6
        mov  P0, #09h
        acall cekej
        inc  r6
        cjne r6, #30, dale     ; srovnava jestli uz udelal 30 kroku, jestli ne jde na dale
        sjmp krok2             ; jestli jo, jde na krok2
dale:   mov  P0, #03h
        acall cekej
        inc  r6
        mov  P0, #06h
        acall cekej
        inc  r6
        sjmp krok1

krok2:  acall cekej            ; 6x zpozdeni 0.5s = 3s
        acall cekej
        acall cekej
        acall cekej
        acall cekej
        acall cekej

vynul2: mov  r7, #00h          ; nuluju si r7
krok3:  mov  p0, #0Ch
        acall cekej2           ; cekej2 je 0.75s = 2 kroky za 1.5s
        inc  r7                ; zase pricita 1
        mov  p0, #06h
        acall cekej2
        inc  r7
        mov  p0, #03h
        acall cekej2
        inc  r7
        cjne r7, #15, dale2
        sjmp krok4
dale2:  mov  p0, #09h
        acall cekej2
        inc  r7
        sjmp krok3

krok4:  acall cekej            ; 4x 0.5s = 2s
        acall cekej
        acall cekej
        acall cekej
        jmp  vynul             ; az to dojede az sem, vraci se zpatky na zacatek 4taktu

; --- 8-TAKT (klavesa 8) ---
vynul3: mov  r6, #00h          ; nuluju r6
takt8:  mov  P0, #0Eh
        acall cekej
        mov  P0, #0Ch
        acall cekej
        mov  P0, #0Dh
        acall cekej
        mov  P0, #09h
        acall cekej
        mov  P0, #0Bh
        acall cekej
        mov  P0, #03h
        acall cekej
        inc  r6
        cjne r6, #4, dale3     ; 3*8 + 6 = 30 kroku
        sjmp krok82            ; pokud bylo 30 kroku, skace na 3s cekani
dale3:  mov  P0, #07h
        acall cekej
        mov  P0, #06h
        acall cekej
        sjmp takt8

krok82: acall cekej            ; 6x 0.5s = 3s
        acall cekej
        acall cekej
        acall cekej
        acall cekej
        acall cekej

vynul4: mov  r7, #00h
krok83: mov  P0, #0Bh
        acall cekej2
        inc  r7
        mov  P0, #09h
        acall cekej2
        mov  P0, #0Dh
        acall cekej2
        mov  P0, #0Ch
        acall cekej2
        mov  P0, #0Eh
        acall cekej2
        mov  P0, #06h
        acall cekej2
        mov  P0, #07h
        cjne r7, #2, dale83    ; 1*8 + 7 = 15 kroku
        sjmp krok84
dale83: acall cekej2
        mov  P0, #03h
        acall cekej2
        sjmp krok83

krok84: acall cekej            ; 4x 0.5s = 2s
        acall cekej
        acall cekej
        acall cekej
        jmp  vynul3            ; opakovani cyklu 8-taktu
        ; (doplnit podprogramy cekej [0.5s] a cekej2 [0.75s])
```
