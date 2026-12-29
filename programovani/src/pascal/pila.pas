{ Generovani piloviteho prubehu, f = 4 Hz                                }
{ V promenne A je amplituda vyjadrena cislem od 0 do 255                 }

uses Crt;

const
  BA=$378;

var
  i,A: byte;

begin
  A:=50;
  repeat
    for i:=0 to A do
    begin
      {Port[BA]:=i;}
      WriteLn(i);
      Delay(50000);
    end;
  until KeyPressed;
  Port[BA]:=0;
end.
