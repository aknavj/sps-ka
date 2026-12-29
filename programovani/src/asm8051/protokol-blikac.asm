; EPO PROTOKOL ULOHA 3.  BLIKAC S TACITKY A MOTIVY

;--------------------------------
; Hlavni program s hlavni smyckou
;--------------------------------
BLIKAC:	  MOV	P2,#00h		;Vynulovani diod
	  MOV	P0,#11110000b   ;Nastaveni tlacitek na hodnotu f0 Hex

DOKOLA:   JNB	P0.5,BLIKEJ1	;pokud je tlacitko na P0.5 v log.0 skoc na blikej1
	  JNB	P0.6,BLIKEJ2	;pokud je tlacitko na P0.6 v log.0 skoc na blikej2
	  JNB	P0.7,BLIKEJ3    ;pokud je tlacitko na P0.7 v log.0 skoc na blikej3
	  JMP	DOKOLA	  	;smycka s DOKOLA

;-------------------------------
; Blikaci MOTIV 1
;-------------------------------	  
BLIKEJ1:  MOV	A,#10101010b	;uloz do Akumulatoru konstantu
PODBLIK1: MOV 	P2,A		;presun hodnotu z Acc na branu P2 - rozsvit diody
	  CALL	CEKEJ		;zavolej CEKEJ
	  JC	BLIKAC		;pokud Carry je v log.1 tak skoc na BLIKAC
	  CPL	A		;negace hodnoty v Acc
	  JMP	PODBLIK1	;smycka s PODBLIK1

;-------------------------------
; Blikaci MOTIV 2
;-------------------------------
BLIKEJ2:  MOV	A,#0000001b	;uloz do Akumulatoru konstantu
PODBLIK2: MOV	P2,A		;presun hodnotu z Acc na branu P2 - rozsvit diody
	  CALL 	CEKEJ		;zavolej CEKEJ
	  JC	BLIKAC		;pokud Carry je v log.1 tak skoc na BLIKAC
	  RR	A		;rotace s hodnotou v Akumulaturu
	  JMP	PODBLIK2	;smycka s PODBLIK2

;-------------------------------
;Blikaci MOTIV 3
;-------------------------------	  
BLIKEJ3:  MOV   DPTR,#TAB	;presun hodnotu z tabulky do DPTR		
	  MOV   R4,#6		;do R4 uloz 6 kvuli 6-ti hodnotam v tabulce
PODBLIK3: CLR	A		;vycisti Acc
	  MOVC  A,@A+DPTR	;presunuti do ACC hodnotu souctu obsahu stradace
	                        ;a ukazatele dat DPTR
	  MOV   P2,A		;presun hodnotu z Acc na branu P2 - rozsvit diodu
	  CALL	CEKEJ		;zavolej CEKEJ
	  JC 	BLIKAC		;pokud Carry je v log.1 tak skoc na BLIKAC
	  INC	DPTR		;inkrementuj DPTR
	  DJNZ  R4,PODBLIK3	;odecti y R4 jednicku tak dlouho dokud 
	                        ;nebude hodnota v R4 rovna 0 jinak skakej na Podblik3
	  JMP	BLIKEJ3		;smycka s Blikej3
	  	
;-------------------------------
; Podprogram CEKEJ ceka 1s
;-------------------------------
;
;vypocitani cekej... 250*200= 500 takze vynasobim 2 
;takze ziskam 250*200*2= 100 000 coz je 1 sec
;

CEKEJ:	  MOV   R0,#200		;presun do registru R0 konstantu 200
CEKEJ3:	  MOV	R1,#250	        ;presun do registru R1 konstantu 250
CEKEJ2:	  MOV	R2,#2		;presun do registru R2 konstantu 2
CEKEJ1:	  NOP
	  JNB	P0.4,CEKEJ4	;Pokud ctvrty bit na Portu 0 je rovnen
	                        ;log.0 skoc na cekej4  
	  DJNZ  R2,CEKEJ1	;pokud R2 neni 0 tak skoc na CEKEJ1
	  DJNZ  R1,CEKEJ2       ;pokud R1 neni 0 tak skoc na CEKEJ2
	  DJNZ	R0,CEKEJ3     	;pokud R0 neni 0 tak skoc na CEKEJ3	  
 
	  CLR   C             	;vycisti Carry
	  RET                 	;navrat se z podprogramu	     

CEKEJ4:	  SETB	C               ;nastaveni log.1 do Carry
	  RET                   ;navrat se z podprogramu
	  		  
;------------------------------
;Tabulka
;------------------------------
;definuji tabulku

TAB:	  DB 00011000b,00100100b,01000010b
	  DB 10000001b,01000010b,00100100b
	 
	  END
