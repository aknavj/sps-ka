; **************************************************************************
; ** Zobrazovani textu na 8-mi mistnem 16-ti segmentovem displeji
; ** Vylepsena verze.
; **************************************************************************


; Primitivni pokusny hlavni program
; *********************************
; Zobrazi napis AHOJ. Jednoduse a natvrdo bez dalsi tabulky.
;
	MOV P3,#8FH     ; At neotravuje . a muzeme cist z klavesnice.

DOKOLA: MOV A,#62       ; >
	MOV B,#7
	CALL Z1Z
	
	MOV A,#65       ; A
	MOV B,#5
	CALL Z1Z
	
	MOV A,#72       ; H
	MOV B,#4
	CALL Z1Z
	
	MOV A,#79       ; O
	MOV B,#3
	CALL Z1Z
	
	MOV A,#74       ; J
	MOV B,#2
	CALL Z1Z
	
	MOV A,#60       ; <
	MOV B,#0
	CALL Z1Z
 
	JB P3.7,DOKOLA  ; Zobrazujeme do blba (do stisku klavesy).
DRZI:	JNB P3.7,DRZI
; **************************************************************************    


; Zobrazovani beziciho textu
; **************************
; Zobrazujeme text ulozeny v tabulce TXT.  
; Zobrazujeme 8 po sobe jdoucich znaku textu (=okno) 200x, potom pocatek 
; okna posuneme na nasledujici znak textu.
;
ZBT:    MOV DPTR,#TXT   ; Nastavime ukazatel DPTR na pocatek textu.
ZBT1:   MOV R2,#50      ; Pocet zobrazeni okna, urcuje rychlost posuvu textu.
ZBT2:   MOV R0,#0       ; Nastavime ukazatel aktualni pozice v okne.
	MOV R1,#7       ; Nastavime ukazatel aktualni pozice na displeji.
ZBT3:   MOV A,R0        ; Ukazatel aktualni pozice v okne dame do A.
	MOVC A,@A+DPTR  ; Nacteme znak z aktualni pozice textu.
	JB ACC.7,ZBT
	MOV B,R1        ; Pozici znaku na displeji ulozime do B.
	CALL Z1Z        ; Zavolame podprogram pro zobrazeni znaku na pozici.
	INC R0          ; Posuv na dalsi pozici v okne.
	DEC R1          ; Posuv na dalsi pozici na displeji.
	CJNE R1,#0FFH,ZBT3 ; Neni ukazatel uz za poslednim znakem okna?
	DJNZ R2,ZBT2    ; Opakujeme R2 krat zobrazeni okna.
	INC DPTR        ; Posuneme okno o jeden znak textu dopradu.
	JB P3.7,ZBT1    ; Vse opakujeme s "posunutym" oknem.
	JMP DOKOLA
	
	
; Podprogram pro zobrazeni jednoho znaku na zadane pozici  displeje
; *****************************************************************
; Predavane parametry:  A: kod znaku v ASCII
;                       B: pozice znaku na displeji 7 az 0 
;                         /0 je uplne vpravo/
; Vystup:               displej
; Meni registry:        R7
;
Z1Z:    PUSH ACC        ; Ulozime registry kde podprogram zapisuje.
	PUSH DPL        ;
	PUSH DPH        ;
	CLR C           ; Tabulka znaku zacina od kodu 32,
	SUBB A,#32      ; proto musime 32 odecist.
	RL A            ; Nasobime dvema, protoze znak zabira v tabulce 2B.
	MOV R7,A        ; Zalohujeme A.
	MOV P2,#0       ; At tutove sviti jen to, co ma.
	MOV DPTR,#TGZ   ; Nastavime ukazatel na pocatek tab. generatoru znaku.
	MOVC A,@A+DPTR  ; Nacteme z tabulky vnejsich 8 segmentu znaku.
	MOV P0,A        ; Posleme na branu.
	MOV A,R7        ; Obnovime A.
	INC A           ; Pro cteni byte vnitrnich segmentu musime pricist 1. 
	MOVC A,@A+DPTR  ; Jdeme do tabulky pro 8 vnitrnich segmetu znaku.
	MOV P1,A        ; Posleme na branu.
	MOV DPTR,#T1Z8  ; Nastavime ukazatel na pocatek tab. dekoderu 1 z 8.
	MOV A,B         ; Cislo pozice znaku na displeji dame do A.
	MOVC A,@A+DPTR  ; Softwarove dekodovani 1 z 8-mi.
	MOV P2,A        ; Rozneme segmentovku na pozici zadane v B.
	MOV R7,#250     ; Budeme v cyklu cekat 250*5us, tj. 1,25ms.
Z1Z1:   NOP             ; Kazda NOP trva 1us.
	NOP             ;
	NOP             ;
	DJNZ R7,Z1Z1    ; Trva 2us.
	POP DPH         ; Obnovime registry.
	POP DPL         ;
	POP ACC         ;
	RET             ;
; **************************************************************************


; Tabulka s textem ke zobrazeni
; *****************************
; Sel zajicek ...
;
TXT:    DB 32,32,32,32,32,32,32,32
	DB 83,69,76,32,90,65,74,73,67,69,75,32,66,82,65
	DB 90,68,79,85,44,32,75,65,80,83,73,67,75,85,32
	DB 77,69,76,32,80,82,65,90,68,78,79,85,46,32,80
	DB 79,84,75,65,76,65,32,72,79,32,75,65,67,65,44
	DB 32,68,65,76,65,32,77,85,32,75,79,76,65,67,65,46
	DB 32,32,32,32,32,32,32,32,128
; ************************************************************************** 

; Tabulka dekoderu 1 z 8-mi
; *************************     
;
T1Z8:   DB 00000001B
	DB 00000010B
	DB 00000100B
	DB 00001000B
	DB 00010000B
	DB 00100000B
	DB 01000000B
	DB 10000000B
; **************************************************************************


; Tabulka generatoru znaku
; ************************
;
TGZ:

;ZNAKY 16 SEGMENTOVKA
;
; na nizsich adresach jsou ulozeny vnejsi segmenty
; na vyssich adresach jsou ulozeny vnejsi segmenty
;
; prime znaky
dw 0000h;       prazdny znak
dw 2103h;
dw 8002h;       uvozovky
dw 03CAAh;
dw 0BBAAh;
dw 99EEh;       % procento
dw 7993h;       & ampersand
dw 0004h;       , horni carka

dw 0014h;       ( leva kulata zavorka
dw 0041h;       ) prava kulata zavorka
dw 00FFh;       * hvezdicka
dw 00AAh;       + plus
dw 0040h;       , dolni carka
dw 0088h;       - minus
dw 2000h;       . tecka
dw 0044h;       / lomitko

dw 0E122h;      0 nula
dw 0022h;       1 jednicka
dw 6182h;       2 dvojka
dw 21A2h;       3 trojka
dw 80A2h;       4 ctyrka
dw 0A1A0h;      5 petka
dw 0E1A0h;      6 sestka
dw 0122h;       7 sedmicka

dw 0E1A2h;      8 osmicka
dw 0A1A2h;      9 devitka
dw 2100h;       : dvojtecka
dw 0140h;       ; strednik
dw 3044h;       < znak mensi
dw 3088h;       = znak rovno
dw 3011h;       > znak vetsi
dw 0728h;       ? otaznik

dw 7FA0h;       @ zavinac
dw 0CF88h;      A acko
dw 3F2Ah;       B becko
dw 0F300h;      C cecko
dw 3F22h;       D decko
dw 0F380h;      E ecko
dw 0C380h;      F efko
dw 0FB08h;      G gecko

dw 0CC88h;      H hacko
dw 3322h;       I icko
dw 6322h;       J jecko
dw 0C094h;      K kacko
dw 0F000h;      L elko
dw 0CC05h;      M emko
dw 0CC11h;      N enko
dw 0FF00h;      O ocko

dw 0C788h;      P pecko
dw 0FF10h;      Q qecko
dw 0C798h;      R erko
dw 0BB88h;      S esko
dw 0322h;       T tecko
dw 0FC00h;      U ucko
dw 0C044h;      V vecko
dw 0CC50h;      W wecko

dw 0055h;       X exko
dw 0025h;       Y ypsilon
dw 3344h;       Z zedko
dw 0E100h;      [ leva hranata zavorka
dw 0011h;       \ zpetne lomitko
dw 1E00h;       ] prava hranata zavorka
dw 0050h;       znak kuri nozky
dw 3000h;       _ podtrzitko

;inverzni znaky
dw 0FFFFh;      plny znak
dw 0DEFCh;
dw 7FFDh;       uvozovky
dw 0C355h;
dw 4455h;
dw 6611h;       %
dw 866Ch;       &
dw 0FFFBh;      `

dw 0FFEBh;      (
dw 0FFBEh;      )
dw 0FF00h;      *
dw 0FF55h;      +
dw 0FFBFh;      ,
dw 0FF77h;      -
dw 0DFFFh;      .
dw 0FFBBh;      /

dw 1EDDh;       0
dw 0FFDDh;      1
dw 9E7Dh;       2
dw 0DE5Dh;      3
dw 7F5Dh;       4
dw 5E5Fh;       5
dw 1E5Fh;       6
dw 0FEDDh;      7

dw 1E5Dh;       8
dw 5E5Dh;       9
dw 0DEFFh;      :
dw 0FEBFh;      ;
dw 0CFBBh;      <
dw 0CF77h;      =
dw 0CFEEh;      >
dw 0F8D7h;      ?

dw 805Fh;       @
dw 3077h;       A
dw 0C0D5h;      B
dw 0CFFh;       C
dw 0C0DDh;      D
dw 0C7Fh;       E
dw 3C7Fh;       F
dw 04F7h;       G

dw 3377h;       H
dw 0CCDDh;      I
dw 9CDDh;       J
dw 3F6Bh;       K
dw 0FFFh;       L
dw 33FAh;       M
dw 33EEh;       N
dw 00FFh;       O

dw 3877h;       P
dw 00EFh;       Q
dw 3867h;       R
dw 4477h;       S
dw 0FCDDh;      T
dw 03FFh;       U
dw 3FBBh;       V
dw 33AFh;       W

dw 0FFAAh;      X
dw 0FFDAh;      Y
dw 0CCBBh;      Z
dw 1EFFh;       [
dw 0FFEEh;      \
dw 0E1FFh;      ]
dw 0FFAFh;      znak kuri nozky
dw 0CFFFh;      _

;***************************************************************************

end
