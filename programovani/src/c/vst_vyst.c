/* Nacteni a tisk znaku a retezce */

#include "stdio.h";
#include "conio.h";

main() {
  int pocet_kraliku;
  unsigned char a;
  unsigned char b[10];

  clrscr();

  /* Vystup na obrazovku */

  /* Tisk jednoho znaku */
  putchar('+');              /* Tisk konstanty */
  a='@';
  putchar(a);                /* Tisk obsahu promenne */
  putchar('\n');             /* Prechod na novy radek */

  /* Tisk retezce */
  puts("!!! POZOR !!!");     /* Tisk konstanty */
  strcpy(b,"   ZLY PES");
  puts(b);                   /* Tisk obsahu promenne */






  /* Formatovany vstup z klavesnice - nacte hodnotu do promenne */
  scanf("%d",&pocet_kraliku);
	 |    |
	 |    |--- ukazatel na promennou
	 |
	 |-------- specifikace formatu

  /* Formatovany vystup na obrazovku */
  printf("V kotci je %d kraliku.\n",pocet_kraliku);
	  |                          |
	  |                          |--- promenna nebo seznam promennych
	  |
	  |-------- textovy retezec se specifikaci formatu


}
