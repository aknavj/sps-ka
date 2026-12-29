{ Priklad parametrizace 4-taktniho rizeni KM }

uses Crt;

var
  volba:   char;
  smer:    real;
  pozice:  real;
  cekani:  word;

begin
  smer:=0;
  repeat
    { Nacteni volby }
    Write('Zadej volbu [lLpPK] ');
    volba:=ReadKey;
    WriteLn('');

    { Zpracovani voleb }
    if (volba='k') OR (volba='K') then
    begin
      WriteLn('Koncim.');
      Exit;
    end;
    if volba='l' then
    begin
      smer:=2;
      cekani:=10;
    end;
    if volba='L' then
    begin
      smer:=2;
      cekani:=100;
    end;
    if volba='p' then
    begin
      smer:=1/2;
      cekani:=10;
    end;
    if volba='P' then
    begin
      smer:=1/2;
      cekani:=100;
    end;
    if smer=0 then WriteLn('Zadana chybna volba.');
  until smer<>0;

  { Vlastni toceni }
  pozice:=1;
  repeat
    Port[$378]:=Trunc(pozice);
    Delay(cekani);
    pozice:=smer*pozice;
    if pozice>8 then pozice:=1;
    if pozice<1 then pozice:=8;
  until KeyPressed;

end.
