#include "stdio.h";
#include "conio.h";
#include "math.h";

main() {
  double a;
  double b;
  double obvod;
  double obsah;
  double uhlopricka;

  clrscr();
  puts("Program pro vypocet obsahu a obvodu obdelnika.\n" );
  printf("Zadejte delku strany a ");
  scanf("%lf",&a);
  printf("Zadejte delku strany b ");
  scanf("%lf",&b);
  obsah=a*b;
  obvod=2*a+2*b;
  uhlopricka=floor(sqrt(pow(a,2)+pow(b,2))+0.5);

  printf("Obsah      = %8.2lf\n",obsah);
  printf("Obvod      = %8.2lf\n",obvod);
  printf("Uhlopricka = %8.2lf\n",uhlopricka);
  printf("\nPro pokracovani stiskni cokoliv. ");
  getch();
}
