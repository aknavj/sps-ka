{ Rizeni krokoveho motorku, otoceni o zadany pocet kroku, 4-takt }

uses Crt;

const
  BA=$378;

var
  A:     array[1..8] of byte;
  i:     byte;
  k,j,s: integer;

begin
  { Naplneni pole daty }
  A[1]:=3;
  A[2]:=6;
  A[3]:=12;
  A[4]:=9;

  { Nastaveni pocatecnich hodnot }
  Port[BA]:=0;
  i:=1;
  s:=1;
  k:=4;

  repeat
    { Vlastni otoceni o zadany pocet kroku }
    for j:=1 to k do
    begin
      i:=i+s;
      if i=0 then i:=4;
      if i=5 then i:=1;
      Port[BA]:=A[i];
  vb      Delay(10000);
    end;

    { Zadani poctu kroku z klavesnice }
    Write('Zadej pocet kroku, +/-cislo = vpravo/vlevo, 0 = konec programu ');
    ReadLn(k);
    if k<0 then s:=-1 else s:=1;
    k:=Abs(k);

  until k=0;
  Port[BA]:=0;
end.
