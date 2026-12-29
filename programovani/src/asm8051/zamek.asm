; Predmet : EPO
; Uloha   : Pisemna prace - Kodovy zamek
;--------------------


;PRVNI CAST PROGRAMU
;====================

;v prvni casti programu je treba vynulovat porty. nevynulujeme pouze porty ze kterYch budeme cist hodnoty.
;V tomhle pripade je to port c.3 na ktery je pripojena klavesnice kterou chceme cist.
;abychom mohli z portu cist je treba na bity ktere chceme precist poslat logicke jednicky.
;v tomhle pripade staci pouze poslat 10000000 v binarni soustave protoze bit ktery budeme cist je p3.7.
;na nem se indikuje ze je na klavesnici stistene tlacitko. priprava na cteni stistene klavesy bude az ve druhe casti programu a bude se opakovat 4x.

zacatek:	mov p0,#0;posle na branu p0 konstantu 0
			mov p1,#0;posle na branu p1 konstantu 0
			mov p2,#0;posle na branu p2 kontantu 0
			mov p3,#80h;posle na branu p3 10000000B aby se mohlo skoumat zda je stistene prvni tlacitko
;_____________________________________________________________________________________________________________

;DRUHA CAST PROGRAMU
;====================

;Ve druhe casti je treba nacist kod z klavesnice a ulozit jej do registru r0 az r4.
;kazda klavesa se ulozi do jednoho registru.

;NACITA A UKLADA SE PRVNI KLAVESA
;==================================

stisk:		jb p3.7,stisk;		ceka dokud nebude na p3.7 log jednicka kdyz je jde dale, kdyz ne ceka(tzn ceka na stisk klavesy)
nstisk: 	jnb p3.7, nstisk;	ceka dokud nebude na p3.7 logicka nula(tzn nez se pusti klavesa)
			mov p3,#0Fh;		posle na branu p3 00001111B aby se mohla hodnota stistene klavesy nacist z brany do akumulatoru
			mov A,p3;			nacte data z brany p3 do akumulatoru
			mov r0,A;			posle data akumulatoru do R0
			mov p3,#80h;		posle na branu p3 10000000B aby se mohlo Zkoumat zda je stistene druhe tlacitko

;NACITA A UKLADA SE DRUHA KLAVESA
;=================================
stisk2:		jb p3.7,stisk2;		ceka dokud nebude na p3.7 log jednicka kdyz je jde dale, kdyz ne ceka(tzn ceka na stisk klavesy)
nstisk2:	jnb p3.7,nstisk2;	ceka dokud nebude na p3.7 logicka nula(tzn nez se pusti klavesa)
			mov p3,#0Fh;		posle na branu p3 00001111B aby se mohla hodnota stistene klavesy nacist z brany do akumulatoru
			mov A,p3;			nacte data z brany p3 do akumulatoru
			mov r1,A;			posle data akumulatoru do R1
			mov p3,#80h;		posle na branu p3 10000000B aby se mohlo Zkoumat zda je stistene treti tlacitko
;NACITA A UKLADA SE TREI KLAVESA
;=================================
stisk3:		jb p3.7,stisk3;		ceka dokud nebude na p3.7 log jednicka kdyz je jde dale, kdyz ne ceka(tzn ceka na stisk klavesy)
nstisk3:	jnb p3.7,nstisk3;	ceka dokud nebude na p3.7 logicka nula(tzn nez se pusti klavesa)
			mov p3,#0Fh;		posle na branu p3 00001111B aby se mohla hodnota stistene klavesy nacist z brany do akumulatoru
			mov A,p3;			nacte data z brany p3 do akumulatoru
			mov r2,A;			posle data akumulatoru do R2
			mov p3,#80h;		posle na branu p3 10000000B aby se mohlo Zkoumat zda je stistene ctvrte tlacitko
;NACITA A UKLADA SE CTVRTA KLAVESA
;==================================

stisk4:		jb p3.7,stisk4;		ceka dokud nebude na p3.7 log jednicka kdyz je jde dale, kdyz ne ceka(tzn ceka na stisk klavesy)
nstisk4:	jnb p3.7,nstisk4;	ceka dokud nebude na p3.7 logicka nula(tzn nez se pusti klavesa)
			mov p3,#0Fh;		posle na branu p3 00001111B aby se mohla hodnota stistene klavesy nacist z brany do akumulatoru
			mov A,p3;			nacte data z brany p3 do akumulatoru
			mov r3,A;			posle data akumulatoru do R3
			mov p3,#80h;		posle na branu p3 10000000B aby se mohlo Zkoumat zda je stistene prvni tlacitko
;___________________________________________________________________________________________________________________________________________
;TRETI CAST PROGRAMU
;====================
;Ve treti casti programu se porovnavaji data ulozene do registru r0 - r4 s konstantami (tj srovnava se kod zadany na klavesnici s kodem ulozenym v programu)
;kod je pro tento program  1 2 3 4 když se konstanty za příkazem cjne zmeni zmeni se i kod.
	    cjne r0,#1,poplach;	porovnava prvni cislo nactene z klavesnice a ulozene do r0 s prvni cislici kodu (v tomto pripade 1) kdyz je shodné, pokračuje program dale a když ne tak se spusti poplach
		cjne r1,#2,poplach;	porovnava druhe cislo nactene z klavesnice a ulozene do r1 s druhou cislici kodu (v tomto pripade 2) kdyz je shodné, pokračuje program dale a když ne tak se spusti poplach
		cjne r2,#3,poplach;	porovnava treti cislo nactene z klavesnice a ulozene do r2 s treti cislici kodu (v tomto pripade 3) kdyz je shodné, pokračuje program dale a když ne tak se spusti poplach
		cjne r3,#4,poplach;	porovnava ctvrte cislo nactene z klavesnice a ulozene do r3 se 4 cislici kodu (v tomto pripade 4) kdyz je shodné, pokračuje program dale a když ne tak se spusti poplach

;____________________________________________________________________________________________________________________________________________
;CTVRTA CAST PROGRAMU 
;======================

;kdyz probehlo srovnani klaves s ulozenym kodem a kod byl napsan spravne, pak se program dostal sem a nastava signalizace spravneho zadani.
		mov p2,#81h;		posle na branu p2 10000001 (signalizace spravneho zadani kodu)
		call cekej;			vola se cekaci podprogram
		jmp zacatek;		skoci na zacatek a program se opakuje

;_____________________________________________________________________________________________________________________________________________
;PATA CAST PROGRAMU
;=====================
;Do teto casti programu se program dostane pouze kdyz se neshoduje stistena klavesa s danym cislem kodu (viz. treti cast programu)
poplach:	mov r5,#10;			ulozi do registru r5 konstantu 10 (tzn. bude se cyklus opakovat 10x) 

cyklus:		mov p1,#FFh;		posle na branu p1 konstantu 11111111B (tzn. budou svitit vsechny led)
			call cekej;			vyvolani cekaciho podprogramu;
			mov p1,#0;			posle na branu p1 konstantu 0;
			call cekej;			vyvolani cekaciho podprogramu;
			djnz r5,cyklus;		odecte z registru r5 jednicku a zkouma zda neni nula, kdyz je prejde na dalsi radek, kdyz neni tak jde na navesti cyklus.
			jmp zacatek;		skoci na zacatek programu a znovu se zadava kod... 				
;---------------------------------------------------------------------------------------------------------------------------------------------
;_____________________________________________________________________________________________________________________________________________

;=================================
;========CEKACI PODPROGRAM========
;=================================

;cekaci podprogram je u vetsiny skolnich uloh stejny tudiz se jen prekopiruje....  
;podprogram se vyvolava prikazem call. 

;podprogram
cekej:			mov r3,#4;  		ulozi se na registr r3 konstanta 4
cas3:			mov r4,#0FFh;		ulozi se na registr r4 konstanta 255
cas2:			mov r5,#0FFh;		ulozi se na registr r5 konstanta 255
cas1:			djnz r5,cas1;		odecte z registru r5 jedna a porovnava zda je nula. Kdyz je nula tak prejde na dalsi radek, kdyz ne tak jde na navesti cas1.
				djnz r4,cas2;		odecte z registru r4 jedna a porovnava zda je nula. Kdyz je nula tak prejde na dalsi radek, kdyz ne tak jde na navesti cas2.
				djnz r3,cas3;		odecte z registru r3 jedna a porovnava zda je nula. Kdyz je nula tak prejde na dalsi radek, kdyz ne tak jde na navesti cas3.
				ret;				navrat z podprogramu
;=================================
;=============KONEC===============
;=================================
end		
