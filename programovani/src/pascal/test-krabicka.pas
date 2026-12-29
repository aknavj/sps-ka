{ Test pripravku "cerna krabicka" }

uses crt;

const
  BA=$378;

var
  k: char;
  i: byte;

begin
  ClrScr;
  WriteLn('Test LED:');
  WriteLn('00h');
  Port[BA]:=0;
  k:=ReadKey;
  WriteLn('FFh');
  Port[BA]:=255;
  k:=ReadKey;
  WriteLn('88h');
  Port[BA]:=136;
  k:=ReadKey;
  WriteLn('');

  WriteLn('Test budice KM - pripoj KM do leve diry');
  i:=1;
  repeat
    Port[BA]:=i*16;
    Delay(50);
    if i=8 then i:=1 else i:=i*2;
  until KeyPressed;
  k:=ReadKey;
  WriteLn('');

  WriteLn('Test budice KM - pripoj KM do prave diry');
  i:=1;
  repeat
    Port[BA]:=i;
    Delay(50);
    if i=8 then i:=1 else i:=i*2;
  until KeyPressed;
  k:=ReadKey;
  WriteLn('');

  WriteLn('Test DAC - velke schody');
  i:=0;
  repeat
    Port[BA]:=16*i;
    Delay(1);
    if i=15 then i:=0 else Inc(i);
  until KeyPressed;
  k:=ReadKey;
  WriteLn('');

  WriteLn('Test DAC - male schody');
  i:=0;
  repeat
    Port[BA]:=i;
    Delay(1);
    if i=15 then i:=0 else Inc(i);
  until KeyPressed;
  k:=ReadKey;
  WriteLn('');

end.
