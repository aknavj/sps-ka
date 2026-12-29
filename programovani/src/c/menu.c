#include <stdio.h>;
#include <conio.h>;
#include <dos.h>;


main() {
  unsigned char klav;

  do {
    textbackground(BLUE);
    clrscr();

    /* Zobrazeni titulku do 1. radku */
    textbackground(LIGHTGRAY);
    textcolor(BLACK);
    gotoxy(1,1);
    clreol();
    gotoxy(2,1);
    cputs("*** Rizeni krokoveho motorku ***");
    gotoxy(67,1);
    cputs("SPS Karvina");

    /* Zobrazeni napovedy do 25. radku */
    gotoxy(1,25);
    clreol();
    gotoxy(2,25);
    cputs("Stiskni klavesu volby:");

    /* Zobrazeni polozek nabidky */
    textbackground(BLUE);
    textcolor(YELLOW);
    gotoxy(30,8);  cputs("H L A V N I   N A B I D K A");
    gotoxy(30,9);  cputs("===========================");
    gotoxy(30,10); cputs("[1]   Tocit vlevo pomalu");
    gotoxy(30,11); cputs("[2]   Tocit vlevo rychle");
    gotoxy(30,12); cputs("[3]   Tocit vpravo pomalu");
    gotoxy(30,13); cputs("[4]   Tocit vpravo rychle");
    gotoxy(30,15); cputs("[0]   Ukoncit program");
    gotoxy(25,25);

    /* Nacteni a vyhodnoceni klavesy volby */
    klav=getch();
    switch (klav) {
      case '1': smer=1;  cas=200; break;
      case '2': smer=1;  cas=20;  break;
      case '3': smer=-1; cas=200; break;
      case '4': smer=-1; cas=20;  break;
      case '0': break;
      default:  gotoxy(1,25);
		textbackground(RED);
		textcolor(YELLOW);
		clreol();
		gotoxy(2,25);
		cputs("Chybna volba!!!");
		sound(200);
		sleep(1);
		nosound();
    };
  } while (klav!='0');

  /* Uklid obrazovky */
  textbackground(BLACK);
  textcolor(LIGHTGRAY);
  clrscr();
}
