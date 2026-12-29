;PROGRAM 16x16 disp

;-------<Resetovani bran>---------
rest:	mov p0,#0;
	mov p1,#0;
	mov p2,#0;	
	mov r1,#0;
	mov r6,#34;	POCET radku V SEKVENCI 

;-----------<Start>--------------	
start:  mov r7,#10;
zac:	mov p3,#80;
	mov dptr,#tab;  
posp3:	clr c;
	mov p2,#0;
	mov p3,#80h;
posppm3:acall cti;
	mov a,p3;
	acall cekej
	rrc a;
	mov p3,a;
	jc posp2;
	jmp posppm3;
posp2:	clr c;
	mov p3,#0;
	mov p2,#80h;
posppm2:acall cti;
	mov a,p2;
	acall cekej;
	rrc a;
	mov p2,a;
	jc strt;
	jmp posppm2;
strt:   djnz r7,zac;
	inc r1;
	inc r1;
	djnz r6,start;
	jmp rest;
	
;---<Podprogram pro cteni 2B>----
cti:    mov a,r1;
	movc a, @a+dptr;
	mov p1,a;
	inc dptr;
	mov a,r1;
	movc a, @a+dptr;
	mov p0,a;
	inc dptr;
	ret;
	
;-----------<CEKEJ>--------------
cekej:	mov r3,#1;
cas3:	mov r4,#2;
cas2:	mov r5,#0FFh;
cas1:	djnz r5,cas1;
	djnz r4,cas2;
	djnz r3,cas3;
	ret;
	
;--<tabulka symbolu radek vzdy po 16B>--
tab:	
db 00h,00h, 00h,00h, 80h,01h, 80h,01h, 80h,01h, 80h,01h, 40h,02h, 40h,02h;
db 40h,02h, 40h,02h, 20h,04h, 20h,04h, 20h,04h, 20h,04h, 10h,08h, 10h,08h;
db 10h,08h, 10h,08h, 08h,10h, 08h,10h, 08h,10h, 08h,10h, 04h,20h, 04h,20h;
db 04h,20h, 04h,20h, 02h,40h, 02h,40h, 02h,40h, 02h,40h, 01h,80h, 01h,80h;
db 01h,80h, 01h,80h,  0 , 0 ,  0 , 0 ,  0 , 0 ,  0 , 0 ,  0 , 0 ,  0 , 0 ;
db  0 , 0 ,  0 , 0 ,  0 , 0 ,  0 , 0 ,  0 , 0 ,  0 , 0 ,  0 , 0 ,  0 , 0 ;
db  0 , 0 ,  0 , 0 ,  0 , 0 ,  0 , 0 ; 
end;
