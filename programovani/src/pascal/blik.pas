{ Blikani tremi motivy }

uses crt;

var
  motivy:  array[1..21,1..3] of byte;
  motiv,i: byte;
  k: char;

begin
  { Ulozime motivy blikani do pole }
  motivy[1,1]:=4;
  motivy[2,1]:=1;
  motivy[3,1]:=4;
  motivy[4,1]:=16;
  motivy[5,1]:=64;
  motivy[1,2]:=2;
  motivy[2,2]:=15;
  motivy[3,2]:=240;
  motivy[4,2]:=0;
  motivy[5,2]:=0;

  { Priklad blikani s jednim cyklem }
  ClrScr;
  WriteLn('Ukonceni stiskem klavesy <Esc>');
  motiv:=1;
  i:=2;
  repeat
    Port[$378]:=motivy[i,motiv];
    WriteLn(i);
    Delay(1000);
    if i>motivy[1,motiv] then i:=2 else i:=i+1;
  until KeyPressed;
  k:=ReadKey;
  Port[$378]:=0;

  { Priklad blikani s vnorenym cyklem }
  ClrScr;
  WriteLn('Ukonceni stiskem klavesy <Esc>');
  motiv:=2;
  repeat
    for i:=2 to motivy[1,motiv]+1 do
    begin
      Port[$378]:=motivy[i,motiv];
      WriteLn(i);
      Delay(1000);
    end;
  until KeyPressed;
  Port[$378]:=0;

end.
