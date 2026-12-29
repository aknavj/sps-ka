
/* Generovani obdelniku A/D prevodnikem */

#include "stdio.h";
#include "dos.h";

main() {
  unsigned char i;

  i=0;
  do {
    outp(888,i);
    delay(190);
    i++;
  } while (kbhit()==0);
}
