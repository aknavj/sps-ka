/* Otaceni krokovym motorkem */

#include "stdio.h";
#include "dos.h";
#include "conio.h";

main() {
  unsigned char hodnota[8];
  unsigned char pocet;
  unsigned char i;

  /* Naplnime pole hodnotama */
  hodnota[1]=1;
  hodnota[2]=2;
  hodnota[3]=4;
  hodnota[4]=8;
  pocet=4;

  i=1;
  do {
    outportb(888,hodnota[i]);
    printf("%d",hodnota[i]);
    i++;
    if (i>pocet) i=1;
    delay(10000);
  } while (kbhit()==0);
  outportb(888,0);
}
