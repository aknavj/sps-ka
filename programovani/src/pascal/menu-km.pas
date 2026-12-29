{$M $2000,0,0 }

uses Crt,Int16;

procedure KMRezim(Cislo:byte);
begin
  TextColor(White);
  TextBackground(Magenta);
  GotoXY(2,4);
  Write('┌─────────────────┐');
  GotoXY(2,5);
  Write('│ Rizeni ',Cislo,'-taktni │');
  GotoXY(2,6);
  Write('└─────────────────┘');
end;

procedure KMToc4(Smer:real; DobaKroku:byte);
var
  Pozice: real;
begin
  Pozice:=1;
  repeat
    {Port[$378]:=Trunc(pozice);}
    GotoXY(1,25);
    Write(Trunc(Pozice));
    Delay(20*DobaKroku);
    Pozice:=Smer*Pozice;
    if pozice>8 then pozice:=1;
    if pozice<1 then pozice:=8;
  until KeyPressed;
end;

procedure RunVolba(Cislo:byte; Nazev:string);
begin
  TextColor(Red);
  TextBackground(LightGray);
  GotoXY(40-Length(Nazev) DIV 2,1);
  WriteLn(Nazev);
  case Cislo of
    1: KMToc4(2,100);
    2: KMToc4(2,10);
    3: KMToc4(1/2,100);
    4: KMToc4(1/2,10);
    5: KMRezim(4);
    6: KMRezim(8);
  end;
  GotoXY(1,1);
  TextBackground(LightGray);
  ClrEol;
end;

var
  nabidka: array[1..22] of string;
  nabprog: array[1..22] of string;
  x,y,s,r,i,j: byte;
  k: word;

begin
  { Naplneni polozek nabidky }
  nabidka[1]:=' Otaceni pomalu vlevo ';
  nabprog[1]:='';
  nabidka[2]:=' Otaceni rychle vlevo ';
  nabprog[2]:='';
  nabidka[3]:=' Otaceni pomalu vpravo ';
  nabprog[3]:='';
  nabidka[4]:=' Otaceni rychle vpravo ';
  nabprog[4]:='';
  nabidka[5]:=' 4-taktni rizeni ';
  nabprog[5]:='';
  nabidka[6]:=' 8-mi taktni rizeni ';
  nabprog[6]:='';
  nabidka[7]:=' Ukoncit program ';
  nabprog[7]:='';
  nabprog[8]:='';

  { Vypocet poctu radku a sloupcu okna }
  r:=1;
  s:=0;
  while nabidka[r]<>'' do
  begin
    r:=r+1;
    if Length(nabidka[r])>s then s:=Length(nabidka[r]);
  end;
  r:=r+1;
  s:=s+2;

  { Centrovani }
  x:=(80-s) DIV 2 + 1;
  y:=(25-r) DIV 2 + 1;

  { Vykresleni pozadi }
  TextBackground(LightGray);
  TextColor(Blue);
  ClrScr;
  GotoXY(1,2);
  for k:=1 to 80*23 do Write(#177);

  { Vykresleni horniho radku okna }
  TextColor(White);
  TextBackground(Blue);
  GotoXY(x,y);
  Write('┌');
  for i:=1 to s-2 do Write('─');
  Write('┐');

  { Vykresleni plochy okna a vypsani polozek nabidky }
  for i:=1 to r-2 do
  begin
    GotoXY(x,y+i);
    Write('│');
    for j:=1 to s-2 do Write(' ');
    Write('│');
    GotoXY(x+1,y+i);
    Write(nabidka[i]);
  end;

  { Vykresleni dolniho radku okna }
  GotoXY(x,y+r-1);
  Write('└');
  for i:=1 to s-2 do Write('─');
  Write('┘');

  { Pohyb v nabidce }
  i:=1;
  repeat
    TextColor(Red);
    TextBackground(LightGray);
    GotoXY(40-Length('*** Hlavni nabidka ***') DIV 2,1);
    Write('*** Hlavni nabidka ***');
    TextBackground(Magenta);
    TextColor(White);
    GotoXY(x+1,y+i);
    for j:=1 to s-2 do Write(' ');
    GotoXY(x+1,y+i);
    Write(nabidka[i]);
    k:=ReadKeyExt;
    TextBackground(Blue);
    GotoXY(x+1,y+i);
    for j:=1 to s-2 do Write(' ');
    GotoXY(x+1,y+i);
    Write(nabidka[i]);
    case k of
      328: if i>1   then i:=i-1;
      336: if i<r-2 then i:=i+1;
      327: i:=1;
      335: i:=r-2;
      13:  RunVolba(i,nabidka[i]);
    end;
  until k=27;

  { Uklid obrazovky }
  TextColor(LightGray);
  TextBackground(Black);
  ClrScr;

end.
