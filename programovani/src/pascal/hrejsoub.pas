program hudba;

uses crt;

procedure Pipni(ton: word; trvani: word);
begin
  Sound(ton);
  Delay(trvani);
  NoSound;
end;

var
  f: text;
  data:  array[1..100,1..2] of word;
  i:     word;
  ton:   word;
  delka: word;

begin
   { Nacteni dat ze souboru }
   Assign(f,ParamStr(1));
   Reset(f);
   i:=1;
   while not Eof(f) do
   begin
     ReadLn(f,ton,delka);
     data[i,1]:=ton; data[i,2]:=delka;
     i:=i+1;
   end;
   Close(f);

   { prehrani obsahu pole }
   i:=1;
   while (data[i,1]<>0)AND(data[i,2]<>0) do
   begin
     Pipni(data[i,1],data[i,2]);
     Delay(50);
     i:=i+1;
   end;
end.
