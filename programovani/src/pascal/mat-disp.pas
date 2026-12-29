{ Zobrazovani symbolu na maticovem displeji 8x10 }

uses Crt;

const
  BA=$378;

var
  volba: char;
  disp:  array[0..9] of byte;
  i:     byte;

procedure Zobraz;
begin
  WriteLn('Pro navrat do hlavni nabidky stiskni cokoliv.');
  i:=0;
  repeat
    Port[BA]:=disp[i];
    Port[BA+2]:=i;
    Delay(500);
    if i=9 then i:=0 else i:=i+1;
  until KeyPressed;
  volba:=ReadKey;
  volba:=' ';
  Port[BA]:=0;
  Port[BA+2]:=0;
end;

begin
  repeat
    ClrScr;
    WriteLn('Zobrazovani symbolu na maticovem displeji');
    GotoXY(1,5);
    WriteLn('Hlavni nabidka');
    WriteLn('=========================');
    WriteLn('1 - Kara');
    WriteLn('2 - Piky');
    WriteLn('3 - Krize');
    WriteLn('4 - Herce');
    WriteLn('-------------------------');
    WriteLn('T - Test displeje');
    WriteLn('0 - Zhasnuti displeje');
    WriteLn('K - Konec programu');
    GotoXY(1,24);
    Write('Stiskni klavesu volby: ');
    volba:=UpCase(ReadKey);
    ClrScr;
    if volba='1' then
    begin
      WriteLn('Zobrazuji kara');
      WriteLn('==============');
      WriteLn('');
      disp[0]:={00000000}  0;
      disp[1]:={00001000}  8;
      disp[2]:={00010100} 20;
      disp[3]:={00100010} 34;
      disp[4]:={01000001} 65;
      disp[5]:={00100010} 34;
      disp[6]:={00010100} 20;
      disp[7]:={00001000}  8;
      disp[8]:={00000000}  0;
      disp[9]:={00000000}  0;
      Zobraz;
    end;
    if volba='2' then
    begin
      WriteLn('Zobrazuji piky');
      WriteLn('==============');
    end;
    if volba='3' then
    begin
      WriteLn('Zobrazuji krize');
      WriteLn('===============');
    end;
    if volba='4' then
    begin
      WriteLn('Zobrazuji herce');
      WriteLn('===============');
    end;
    if volba='T' then
    begin
      WriteLn('Test displeje');
      WriteLn('=============');
      WriteLn('');
      for i:=0 to 9 do disp[i]:=255;
      Zobraz;
    end;
    if volba='0' then
    begin
      WriteLn('Displej zhasnut');
      WriteLn('===============');
      Port[BA]:=0;
      Delay(65000);
    end;
  until volba='K';
  Port[BA]:=0;
  ClrScr;
end.
