#include <stdio.h>;
#include <conio.h>;

/* Vyhodnoceni vysky zaku ve tride */

main() {
  int pocet;
  int i;
  int vyska[20];
  int suma;
  int vyskamin;
  int vyskamax;

  clrscr();
  cprintf("Pocet zaku? ");
  cscanf("%d",&pocet);


  /* Naplneni pole vyskama zaku */
  clrscr();
  for (i=1;i<=pocet;i++) {
    cprintf("Vyska %d. zaka? ",i);
    cscanf("%d",&vyska[i]);
    cprintf("\n\r");
  }

  /* Vypocet prumerne, nejmensi a nejvetsi vysky */
  vyskamax=0;
  vyskamin=300;
  suma=0;
  for (i=1;i<=pocet;i++) {
    suma=suma+vyska[i];
    if (vyska[i]<vyskamin) vyskamin=vyska[i];
    if (vyska[i]>vyskamax) vyskamax=vyska[i];
  };
  cprintf("Nejmensi vyska: %d\n\r", vyskamin);
  cprintf("Prumerna vyska: %d\n\r", suma/pocet);
  cprintf("Nejvetsi vyska: %d\n\r", vyskamax);
  getch();
}
