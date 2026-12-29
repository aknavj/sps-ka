/* Posilani cisel na paralelni port */

#include "stdio.h";
#include "dos.h";
#include "conio.h";

blikej(pole,unsigned char pocet,unsigned int cas) {
  unsigned char i;

  i=1;
  do {
    outportb(888,pole[i]);
    i++;
    if (i>pocet) i=1;
    delay(cas);
  } while (kbhit()==0);
  outportb(888,0);
}

main {
  unsigned char hodnota1[20];
  unsigned char hodnota2[20];

  hodnota1[1]=1;
  hodnota1[2]=3;
  hodnota1[3]=7;
  hodnota1[4]=15;
  hodnota1[5]=31;
  hodnota1[6]=63;
  hodnota1[7]=127;
  hodnota1[8]=255;
  hodnota1[9]=127;
  hodnota1[10]=63;
  hodnota1[11]=31;
  hodnota1[12]=15;
  hodnota1[13]=7;
  hodnota1[14]=3;

  blikej(&hodnota1,14,20000);
}
