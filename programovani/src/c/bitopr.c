#include "stdio.h";
#include "conio.h";

main() {
  unsigned char a,b,y1,y2,y3;

  clrscr();
  printf("Zadej a ");
  scanf("%d",&a);
  printf("Zadej b ");
  scanf("%d",&b);
  y1=a & b;
  y2=a | b;
  y3=~a;
  printf("Bitovy a AND b = %d\n", y1);
  printf("Bitovy a OR  b = %d\n", y2);
  printf("1-doplnek a    = %d\n", y3);
}

