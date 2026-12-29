;program na toceni motorku

ZACATEK: MOV P0,#11111111b
	 MOV P1,#00h
	 MOV P2,#00h
	 MOV P3,#8Fh
	 MOV TMOD,#00000001B
	 JMP TOCENI
  	
  	 
TOCENI:  MOV  DPTR,#TAB
	 MOV  R2,#8
	 
TOCENI1: CLR  A
	 MOVC A,@A+DPTR
	 MOV  P0,A
	 CALL CEKEJ
	 INC  DPTR
	 DJNZ R2,TOCENI1
	 
	 
CEKEJ:  CLR  TF0
        CLR  TR0
        MOV  TH0,#216
        MOV  TL0,#17
        SETB TR0
CEKEJ1: JNB  TF0,CEKEJ
	CLR  TR0
	RET
	 
TAB: DB 1110b
     DB 1100b
     DB 1101b
     DB 1001b
     DB 1011b
     DB 0011b
     DB 0111b
     DB 0110b
     
    END;
