{ Generovani sinusoveho prubehu }

uses Crt;

const
  BA = $378;

var
  PocetVzorku: word;
  ErrKod:      integer;
  DeltaFi:     Real;
  DeltaT:      word;
  i:           word;
begin
  If ParamStr(1)='' then
  begin
    WriteLn('Pouziti: GENSIN10 pocet_vzorku');
    Halt;
  end;
  Val(ParamStr(1),PocetVzorku,ErrKod);
  if ErrKod<>0 then
  begin
    WriteLn('Pocet vzorku musi byt cele cislo.');
    Halt;
  end;
  DeltaFi:=PI/PocetVzorku;
  DeltaT:=100 DIV PocetVzorku;
  i:=0;
  WriteLn('Generuji sinus f = 10 Hz se ',PocetVzorku,' vzorky na periodu.');
  WriteLn('Ukonceni stiskem klavesy.');
  repeat
    Port[BA]:=Trunc(127+127*sin(i+DeltaFi));
    Delay(DeltaT);
    if i<PocetVzorku then i:=i+1 else i:=0;
  until KeyPressed;
  Port[BA]:=127;
end.
