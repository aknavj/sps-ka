#include <stdio.h>;
#include <conio.h>;

main() {
  int okno_x,okno_y,okno_r,okno_s;
  int i,j;
  int klav;

  /* Vykresleni pozadi */
  textbackground(LIGHTGRAY);
  textcolor(BLUE);
  clrscr();
  gotoxy(1,2);
  for (i=1;i<=23*80;i++) putch('░');

  /* Zapis titulku */
  textcolor(BLACK);
  gotoxy(2,1);
  cputs("*** Pokusny program ***");

  /* Zapis do napovedneho radku */
  gotoxy(2,25);
  cputs("<Esc>Ukonci");

  /* Vykresleni okna */
  okno_x=2; okno_y=3; okno_r=5; okno_s=20;
  textbackground(BLUE);
  textcolor(WHITE);
  gotoxy(okno_x,okno_y);
  putch('┌'); for (i=1;i<=okno_s;i++) putch('─'); putch('┐');
  for (j=1;j<=okno_r;j++) {
    gotoxy(okno_x,wherey()+1);
    putch('│'); for (i=1;i<=okno_s;i++) putch(' '); putch('│');
  };
  gotoxy(okno_x,wherey()+1);
  putch('└'); for (i=1;i<=okno_s;i++) putch('─'); putch('┘');
  gotoxy(80,25);

  /* Cekani na stisk <Esc> */
  do {
    klav=getch();
    /* cprintf("%d\n\r",klav); */
  } while (klav!=27);

  /* Uklid obrazovky */
  textbackground(BLACK);
  textcolor(LIGHTGRAY);
  clrscr();
}
