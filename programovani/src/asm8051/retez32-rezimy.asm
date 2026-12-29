;Program řízení 32 bitového řetězu
; Verze 1.0
;---------------------------------

start:	mov p0,#00h
		mov p1,#00h
		mov p2,#00h
		mov p3,#80h
stisk:	jb p3.7,stisk
nstisk:	jnb p3.7,nstisk
		mov p3,#0fh
		mov r1,p3
		
		cjne r1,#01h,dal
		jmp posuv
dal:	cjne r1,#02h,dal2
		jmp retez
dal2:	cjne r1,#03h,start
		jmp sviti

;-------------POSUV----------------
		
posuv:	mov p0,#00000001b
pos:	clr a
		mov a,p0
		rl a
		mov p0,a
		call cekej
		mov r2,p0
		cjne r2,#10000000b,pos
		mov p0,#00h
		mov p1,#00000001b
pos2:	clr a
		mov a,p1
		rl a
		mov p1,a
		call cekej
		mov r2,p1
		cjne r2,#10000000b,pos2
		mov p1,#00h
		mov p2,#00000001b
pos3:	clr a
		mov a,p2
		rl a
		mov p2,a
		call cekej
		mov r2,p2
		cjne r2,#10000000b,pos3
		mov p2,#00h
		mov p3,#00000001b
pos4:	clr a
		mov a,p3
		rl a
		mov p3,a
		call cekej
		mov r2,p3
		cjne r2,#10000000b,pos4
		mov p3,#00h
		mov p3,#80h
tik:	jb p3.7,tik
tak:	jnb p3.7,tak
		mov p3,#0fh
		mov r2,p3
		cjne r2,#0fh,posuv
		jmp start
;_________________________________

;-------------RETEZ---------------

retez:	mov p3,#80h
here:	jb p3.7,here
here2:	jnb p3.7,here2
		mov p3,#0fh
		mov r1,p3
		
		cjne r1,#00h,here3
tady2:	mov p3,#01111111b
		jmp here4
here3:	cjne r1,#01h,retez
		
tady:	mov p3,#10000000b

here4:	mov r5,p3
here5:	clr a
		mov a,r5
		rr a
		mov r5,a
		call cekej
		call button
		cjne r2,#0fh,jedu1
		jmp start
jedu1:	cjne r5,#00000001b,here6
		
		mov p3,#00h
		mov p2,#10000000b
		mov r5,p2
her:	clr a
		mov a,r5
		rr a
		mov r5,a
		call cekej
		call button
		cjne r2,#0fh,jedu2
		jmp start
jedu2:	cjne r5,#00000001b,here7
		
		mov p2,#00h
		mov p1,#10000000b
		mov r5,p1
her2:	clr a
		mov a,r5
		rr a
		mov r5,a
		call cekej
		call button
		cjne r2,#0fh,jedu3
		jmp start

jedu3:	cjne r5,#00000001b,here8
		mov p1,#00h
		mov p0,#10000000b
		mov r5,p0
her3:	clr a
		mov a,r5
		rr a
		mov r5,a
		call cekej
		call button
		cjne r2,#0fh,jedu
		jmp start
jedu:	cjne r5,#00000001b,here9
		mov p0,#00h
		jmp tady 
		
here6:	cjne r5,#11111110b,here5
		mov p3,#0ffh
		mov p2,#01111111b
		mov r5,p2
		jmp her

here7:	cjne r5,#11111110b,her
		mov p2,#0ffh
		mov p1,#01111111b
		mov r5,p1
		jmp her2

here8:	cjne r5,#11111110b,her2
		mov p1,#0ffh
		mov p0,#01111111b
		mov r5,p0
		jmp her3
		
here9:	cjne r5,#11111110b,her3
		mov p0,#0ffh
		call button
		
		jmp start
		
;__________________________________

;--------------SVITI---------------

svit:	mov p3,#80h
stlac:	jb p3.7,stlac
nstlac:	jnb p3.7,nstlac
		mov p3,#0fh
		mov p3,r3
		
		cjne r3,#01h,tu
		clr p2.0
		jmp svit
tu:		cjne r3,#02h,tu2
		clr p2.1
		jmp svit
tu2:	cjne r3,#03h,tu3
		clr p2.3
		jmp svit
tu3:	cjne r3,#04h,tu4
		clr p2.2
		jmp svit
tu4:	cjne r3,#05h,tu5
		clr p2.5
		jmp svit
tu5:	cjne r3,#06h,tu6
		clr p2.6
		jmp svit
tu6:	cjne r3,#07h,tu7
		clr p2.7
		jmp svit
tu7:	cjne r3,#0fh,start
		jmp svit
;_________________________________

;------------CEKEJ----------------
cekej:	mov r6,#250
cekej2:	mov r7,#125
cekej1:	djnz r7,cekej1
		djnz r6,cekej2
		ret;
;_________________________________

;-------------STISK---------------

button:	mov a,r5
		mov p3,#80h
hop:	jb p3.7,hop
hup:	jnb p3.7,hup
		mov p3,#0fh
		mov r1,p3
		
		cjne r1,#00h,hop2
		crl a	;neguje a
		mov r5,a
		
hop2:	cjne r1,#01h,hup2
		mov r5,a
		
hup2:	cjne r1,#0fh,zde
		mov r2,r1
zde:	ret;
;_________________________________
		
