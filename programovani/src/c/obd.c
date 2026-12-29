
/* Generovani obdelniku A/D prevodnikem */

#include "stdio.h";
#include "dos.h";

main() {
  unsigned int t;

  printf("Zadej periodu ");
  scanf("%d",&t);
  printf("%d",t);
  t=t/2;
  do {
    outp(888,0);
    delay(t);
    outp(888,255);
    delay(t);
  } while (kbhit()==0);
}
