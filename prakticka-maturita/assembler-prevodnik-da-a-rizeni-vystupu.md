# Assembler (8051 / ATMEL): Generování průběhů přes D/A převodník a řízení výstupů

> **Téma:** Generování 8 časových průběhů na 8bitovém D/A převodníku (`P0`) a řízení světelných efektů LED (`P2`) mikropočítačem řady MCS-51 (ATMEL 89C51/89C52) s volbou režimu klávesnicí na bráně `P3`.

---

## 1. Generování průběhů D/A převodníkem (`Prubehy.asm`)

Program po spuštění čeká na stisk tlačítka na klávesnici (brána `P3`, indikace stisku bitem `P3.7`, 4bitový kód klávesy na dolních bitech `P3.0`–`P3.3`) a podle zadané klávesy generuje zvolený časový průběh na 8bitový D/A převodník připojený k bráně `P0`. Stiskem libovolné jiné klávesy lze kdykoli přepnout na jiný průběh.

### Přehled volby průběhů

| Klávesa | Návěští | Generovaný průběh | Princip generování |
| :-: | :--- | :--- | :--- |
| `0` | `obdnik` | Obdélníkový signál | Střídání `00h` a `FFh` se zpožděním `CEKEJ` |
| `1` | `thlnik` | Trojúhelníkový signál | Krok `+1` od `00h` po `FFh`, poté `-1` (`+FFh`) zpět k `00h` |
| `2` | `kpila` | Kladná pila (rostoucí) | Inkrementace `INC A` (`00h` → `FFh` → přetečení na `00h`) |
| `3` | `zpila` | Záporná pila (klesající) | Dekrementace `DEC A` (`FFh` → `00h` → přetečení na `FFh`) |
| `4` | `sinus` | Sinusový průběh | Čtení 40 vzorků z tabulky `sin` pomocí `MOVC A, @A+DPTR` |
| `5` | `kschod` | Kladné schody (rostoucí) | Přičítání kroku `+16` (`ADD A, #16`) |
| `6` | `zschod` | Záporné schody (klesající) | Odčítání kroku `-16` přes doplňkový kód (`ADD A, #240`) |
| `7` | `oschod` | Obousměrné schody | Krok `+16` do `F0h`, pak `-16` (`+240`) zpět na `00h` |

### Zdrojový kód (`Prubehy.asm`)

```asm
; Generovani prubehu D/A prevodnikem

start:  MOV  P0, #00h          ; vynulujem branu P0
        MOV  P1, #00h          ; vynulujem branu P1
        MOV  P2, #00h          ; vynulujem branu P2
        MOV  P3, #80h          ; pripravime P3 na cteni z klavesnice

jbit:   JB   P3.7, jbit        ; cekame dokud neni stisknuta klavesa
nbit:   JNB  P3.7, nbit        ; cekame dokud neni uvolnena klavesa
        MOV  P3, #0Fh          ; uvolnime ctyri nizsi bity brany
        MOV  A, P3             ; do A ulozime hodnotu stisknute klavesy

        MOV  P3, #80h          ; opet pripravime P3 na cteni z klavesnice

        CJNE A, #00, dal0      ; neni-li stisknuta klavesa 0, skocime na "dal0"
        SJMP obdnik            ; jinak zacneme generovat obdelnik
dal0:   CJNE A, #01, dal1      ; neni-li stisknuta klavesa 1, skocime na "dal1"
        SJMP thlnik            ; jinak zacneme generovat trojuhelnik
dal1:   CJNE A, #02, dal2      ; neni-li stisknuta klavesa 2, skocime na "dal2"
        SJMP kpila             ; jinak zacneme generovat kladnou pilu
dal2:   CJNE A, #03, dal3      ; neni-li stisknuta klavesa 3, skocime na "dal3"
        SJMP zpila             ; jinak zacneme generovat zapornou pilu
dal3:   CJNE A, #04, dal4      ; neni-li stisknuta klavesa 4, skocime na "dal4"
        SJMP sinus             ; jinak zacneme generovat sinusovku
dal4:   CJNE A, #05, dal5      ; neni-li stisknuta klavesa 5, skocime na "dal5"
        SJMP kschod            ; jinak zacneme generovat kladne schody
dal5:   CJNE A, #06, dal6      ; neni-li stisknuta klavesa 6, skocime na "dal6"
        SJMP zschod            ; jinak zacneme generovat zaporne schody
dal6:   CJNE A, #07, start     ; neni-li stisknuta klavesa 7, skocime zpet na "start"
        SJMP oschod            ; jinak zacneme generovat obousmerne schody

; generovani obdelniku
obdnik: MOV  P0, #00h          ; na branu P0 posleme 0, nizka uroven
        ACALL CEKEJ            ; pockame
        MOV  P0, #0FFh         ; na branu P0 posleme FFh, vysoka uroven
        ACALL CEKEJ            ; pockame
        JB   P3.7, obdnik      ; pokud neni stisknuta klavesa, obdelnik opakujeme
        SJMP nbit              ; jinak skocime na zacatek

; generovani trojuhelniku
thlnik: MOV  A, #00h           ; do A ulozime 0
        MOV  R1, #01h          ; do R1 ulozime 1
cykl2:  MOV  P0, A             ; vysleme A na branu P0
        ADD  A, R1             ; pridame k A hodnotu R1
        CJNE A, #0FFh, ok0     ; nejsme-li na konci, pokracujeme na "ok0"
        MOV  R1, #0FFh         ; jinak ulozime do R1 FFh, tedy -1
        SJMP ok1               ; pokracujem na "ok1"
ok0:    CJNE A, #00h, ok1      ; nejsme-li na zacatku, pokracujeme na "ok1"
        MOV  R1, #01h          ; do R1 ulozime +1
ok1:    JB   P3.7, cykl2       ; pokud neni stisknuta klavesa, pokracujeme v generovani
        SJMP nbit              ; jinak skocime na zacatek

; generovani kladne pily
kpila:  MOV  A, #00h           ; do A ulozime 0
cykl0:  MOV  P0, A             ; posleme A na branu P0
        INC  A                 ; pricteme 1
        JB   P3.7, cykl0       ; pokud neni stisknuta klavesa, pokracujeme v generovani
        SJMP nbit              ; jinak skocime na zacatek

; generovani zaporne pily
zpila:  MOV  A, #0FFh          ; do A ulozime FFh
cykl1:  MOV  P0, A             ; posleme A na branu P0
        DEC  A                 ; odecteme 1
        JB   P3.7, cykl1       ; pokud neni stisknuta klavesa, pokracujeme v generovani
        SJMP nbit              ; jinak skocime na zacatek

; generovani kladnych schodu
kschod: MOV  A, #00h           ; do A ulozime 0
cykl3:  MOV  P0, A             ; posleme A na branu P0
        ADD  A, #16            ; pricteme schod, tedy 16d
        JB   P3.7, cykl3       ; pokud neni stisknuta klavesa, pokracujeme v generovani
        SJMP nbit              ; jinak skocime na zacatek

; generovani zapornych schodu
zschod: MOV  A, #0FFh          ; do A ulozime FFh
cykl4:  MOV  P0, A             ; posleme A na branu P0
        ADD  A, #240           ; odecteme schod tak, ze pricteme 240d, tedy -16d
        JB   P3.7, cykl4       ; pokud neni stisknuta klavesa, pokracujeme v generovani
        JMP  nbit              ; jinak skocime na zacatek

; generovani sinusovky
sinus:  MOV  DPTR, #sin        ; nacteme do DPTR adresu tabulky "sin"
        MOV  R6, #40           ; pro 40 vzorku...
cykl6:  CLR  A                 ; vynulujem A
        MOVC A, @A+DPTR        ; nacteme do A hodnotu z tabulky
        MOV  P0, A             ; vysleme hodnotu na branu P0
        INC  DPTR              ; posuneme ukazatel v tabulce o 1
        DJNZ R6, cykl6         ; opakujem cykl dokud neni R6 rovno 0
        JB   P3.7, sinus       ; pokud neni stisknuta klavesa, vygenerujem dalsi sinusovku
        JMP  nbit              ; jinak skocime na zacatek

; generovani obousmernych schodu
oschod: MOV  A, #00h           ; ulozime do A hodnotu 0
        MOV  R1, #16           ; do R1 ulozime krok +16d
cykl5:  MOV  P0, A             ; vysleme hodnotu na branu P0
        ADD  A, R1             ; pricteme krok k A
        CJNE A, #0F0h, ok2     ; neni-li A na F0h, tedy na konci, pokracujem na "ok2"
        MOV  R1, #240          ; jinak do R1 ulozime krok +240d, tedy -16d
        SJMP ok3               ; pokracujeme na "ok3"
ok2:    CJNE A, #00h, ok3      ; neni-li A na 00h, tedy na zacatku, pokracujem na "ok3"
        MOV  R1, #16           ; jinak do R1 ulozime krok +16d
ok3:    JB   P3.7, cykl5       ; pokud neni stisknuta klavesa, pokracujeme v generovani
        JMP  nbit              ; jinak skocime na zacatek

; Tabulka pro sinus
sin:    DB 128, 148, 168, 186, 203, 219, 232, 242, 250, 254, 255
        DB 255, 254, 250, 242, 232, 219, 203, 186, 168, 148, 128
        DB 128, 108,  88,  70,  53,  37,  24,  14,   6,   2,   0
        DB   0,   2,   6,  14,  24,  37,  53,  70,  88, 108, 128

; Podprogram CEKEJ
CEKEJ:  MOV  R7, #0FFh
cykl:   DJNZ R7, cykl
        RET

        END
```

> **Technická poznámka:** Tabulka `sin:` obsahuje celkem 44 bajtů (4 řádky × 11 hodnot), zatímco smyčka čte `R6 = 40` vzorků — při ladění na osciloskopu lze buď zvýšit `MOV R6, #44`, nebo vynechat duplicitní uzlové hodnoty (`255`, `128`, `0`, `128`).

---

## 2. Řízení výstupů – 8 LED efektů (`8led`)

Program čeká na stisk tlačítka z rozsahu **`8` až `F`** (klávesy `0`–`7` ignoruje a vrací se na `start`). Hodnotu zmenší o 8 (získá index `0..7`), vynásobí ji 8 (`MUL AB`, protože každý světelný efekt má 8 kroků) a postupně odešle všech 8 bajtů vybraného řádku tabulky `tab:` na výstupní bránu `P2` s prodlevou cca $0{,}25\text{ s}$ mezi kroky.

### Přehled světelných efektů v tabulce `tab`

| Klávesa | Index | Bajty v tabulce (`P2`) | Popis světelného efektu |
| :-: | :-: | :--- | :--- |
| `8` | 0 | `80h, 40h, 20h, 10h, 08h, 04h, 02h, 01h` | Běžící bod zleva doprava |
| `9` | 1 | `01h, 02h, 04h, 08h, 10h, 20h, 40h, 80h` | Běžící bod zprava doleva |
| `A` | 2 | `81h, 42h, 24h, 18h, 18h, 24h, 42h, 81h` | Dva body od krajů ke středu a zpět |
| `B` | 3 | `18h, 24h, 42h, 81h, 81h, 42h, 24h, 18h` | Dva body od středu ke krajům a zpět |
| `C` | 4 | `C0h, 60h, 30h, 18h, 0Ch, 06h, 03h, 01h` | Dvojice LED běžící zleva doprava |
| `D` | 5 | `01h, 03h, 06h, 0Ch, 18h, 30h, 60h, C0h` | Dvojice LED běžící zprava doleva |
| `E` | 6 | `A0h, 50h, 28h, 14h, 0Ah, 05h, 02h, 01h` | Dvě LED s mezerou běžící zleva doprava |
| `F` | 7 | `05h, 0Ah, 14h, 28h, 50h, A0h, 40h, 80h` | Dvě LED s mezerou běžící zprava doleva |

### Zdrojový kód (`8led`)

```asm
; Rizeni vystupu

start:  MOV  P0, #00h          ; vynulujem branu P0
        MOV  P1, #00h          ; vynulujem branu P1
        MOV  P2, #00h          ; vynulujem branu P2
        MOV  P3, #80h          ; branu P3 nachystame pro cteni

jbit:   JB   P3.7, jbit        ; cekame dokud neni stisknuta klavesa
nbit:   JNB  P3.7, nbit        ; cekame dokud neni klavesa uvolnena
        MOV  P3, #0Fh          ; uvolnime 4 nizsi bity klavesnice
        MOV  A, P3             ; ulozime si kod stisknute klavesy do registru A

; Dle zadani mame vybirat tlacitky 8-F, nacitame cisla od 8 do F.
; My chceme z toho udelat cisla 0 az 7, proto 8x odecteme 1.
; Kdyby cislo z klavesnice bylo nizsi nez 8, tak se drive nebo pozdeji
; pri odecitani dostane hodnota registru A pod nulu na FFh; stane-li
; se tak, vratime se na "start".

        MOV  R0, #08h          ; do registru R0 ulozime 08h
zpet:   DEC  A                 ; snizime hodnotu v registru A o 1
        CJNE A, #0FFh, dal     ; pokud neni hodnota v A rovna FFh, pokracujem na "dal"...
        SJMP start             ; ...jinak skocime zpet na "start"
dal:    DJNZ R0, zpet          ; snizime hodnotu v R0 a porovname s 0,
                               ; pokud neni 0, skocime na "zpet"

; Nyni mame v A ulozene cislo v rozmezi 0 az 7, toto cislo vynasobime 8,
; protoze v kazde tabulce je 8 kroku.
; Budeme-li chtit tabulku 0 .. pak 0x8 je prvni hodnota 0. byte,
; pri 1 -> 1x8 je prvni byte na adrese 8 ... atd.
; Vysledny zacatek tabulky ulozime do registru R1.

        MOV  B, #08h           ; do registru B ulozime 08h
        MUL  AB                ; vynasobime registry A a B
        MOV  R1, A             ; vysledek nasobeni ulozime do R1

; Do Acka presuneme zacatek tabulky, vycucneme z nej cislo, posleme na P2,
; chvili pockame, zvetsime adresu o 1 (tim se presuneme v tabulce na dalsi byte).
; Cely cyklus probehne 8x, v kazde tabulce je 8 kroku.

        MOV  R0, #08h          ; do registru R0 ulozime 08h
        MOV  DPTR, #tab        ; ulozime adresu "tab" do DPTR

smycka: MOV  A, R1             ; presuneme hodnotu R1 (offset tabulky) do A
        MOVC A, @A+DPTR        ; z tabulky vycucneme hodnotu na adrese @A+DPTR
        MOV  P2, A             ; tuto hodnotu vysleme na vystupni branu P2
        ACALL CEKEJ            ; zavolame podprogram CEKEJ
        INC  DPTR              ; zvetsime adresu v DPTR o 1
        DJNZ R0, smycka        ; snizime hodnotu v R0 a porovname s 0,
                               ; pokud neni 0, skocime na "smycka"

        SJMP start             ; skocime zpet na "start"

; podprogram CEKEJ, ceka cca 0.25s
CEKEJ:  MOV  R7, #02h
cekej3: MOV  R6, #0FFh
cekej2: MOV  R5, #0FFh
cekej1: DJNZ R5, cekej1
        DJNZ R6, cekej2
        DJNZ R7, cekej3
        RET

; tabulka hodnot
tab:    DB 80h, 40h, 20h, 10h, 08h, 04h, 02h, 01h
        DB 01h, 02h, 04h, 08h, 10h, 20h, 40h, 80h
        DB 81h, 42h, 24h, 18h, 18h, 24h, 42h, 81h
        DB 18h, 24h, 42h, 81h, 81h, 42h, 24h, 18h
        DB 0C0h, 60h, 30h, 18h, 0Ch, 06h, 03h, 01h
        DB 01h, 03h, 06h, 0Ch, 18h, 30h, 60h, 0C0h
        DB 0A0h, 50h, 28h, 14h, 0Ah, 05h, 02h, 01h
        DB 05h, 0Ah, 14h, 28h, 50h, 0A0h, 40h, 80h

        END
```
