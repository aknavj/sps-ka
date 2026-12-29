program generovaniSchodu;
uses CRT;
const BA=888;

var sx,t,m,x:byte;
    s,i:integer;

Begin
    write('zadej X:');
    readln(x);
    write('zadej t');
    readln(t);

    i:=0;
    m:=1;

 REPEAT
    s:=(255 div x);

    PORT[BA]:=i;
    delay(t);
    if i<255 then
    begin
        m:=m+1;
        i:=(i+s);
    end;

    if(i=255) OR (i>255) THEN
    begin
        m:=1;
        i:=0;
    end;
 Until keyPressed;
End.
