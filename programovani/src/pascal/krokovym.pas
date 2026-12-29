{
Napiste program tak abyste mohli zjistit pocet mechanickych otacek
na elektrickou otacku
}
program toceniKrokMotorem;
uses    crt;
const   BA=888;
        F0=1;F1=3; F2=2;F3=6;
        F4=4;F5=12;F6=8;F7=9;
var     FazeMotoru:Array [0..7] of Byte;
        PolozkaMenu:Array[0..4] of Byte;
        klavesa:Byte;
        cas:Byte;
        i:Byte;
        j:Byte;
        k:Byte;
        l:Byte;
{-----------------------------------------------------------------------------}
procedure InicializaceFazi;
begin
     clrscr;
     FazeMotoru[0]:=F0; FazeMotoru[1]:=F1;
     FazeMotoru[2]:=F2; FazeMotoru[3]:=F3;
     FazeMotoru[4]:=F4; FazeMotoru[5]:=F5;
     FazeMotoru[6]:=F6; FazeMotoru[7]:=F7;
end;
{------------------------------------------------------------------------------}
procedure GUI_HEADER;
begin
  GotoXY(0,0);
  TextBackground(0);
  for l:=0 to 3 do
  begin
    for k:=0 to 79 do
    begin
       TextBackground(4);
       write(' ');
    end;
  end;
  writeln;
  TextColor(15);
  GotoXY(30,2);
  write('Krokovy Motorek');
  TextBackground(0);
  GotoXY(1,5);
end;
{------------------------------------------------------------------------------}
procedure GUI_MENU;
begin
  GotoXY(1,0);
  writeln;
  TextBackground(15);
  for l:=0 to 10 do
  begin
     for k:=0 to 20 do
     begin
         {GotoXY(k+1,0);}
         write(' ');
     end;
     writeln(' ');
     {GotoXY(l+1,0);}
  end;
  TextBackground(0);
end;
{------------------------------------------------------------------------------}
procedure motorStop;
begin
     Port[BA]:=0;
end;
procedure PrvniUloha;
begin
   InicializaceFazi;
   cas:=50;
   j:=0;
   GUI_HEADER;
   GUI_MENU;
   repeat
     for i:=0 to 8 do
      begin
           Port[BA]:=16*FazeMotoru[i];
           Delay(cas);
      end;
      j:=j+1;
      write(j);
      if j=100 then
      begin
           j:=0;
           clrscr;
           GUI_HEADER;
           GUI_MENU;
           motorStop;
           writeln('motor zastaven <pro pokracovani zmackni libovolnou klavesu>');
           readln;
      end
   until keypressed;
   TextColor(15);
   TextBackground(0);
   clrscr;
   halt;
end;
{------------------------------------------------------------------------------}
function HodnotaKlavesy(var klavesa:Byte) : byte;
begin
    klavesa := 5;
    HodnotaKlavesy:=klavesa;
end;
{------------------------------------------------------------------------------}
procedure DruhaUloha;
begin
   InicializaceFazi;
   cas:=50;
   j:=0;
   { Kresleni GUI }
   GUI_HEADER;
   GUI_MENU;
   {
   repeat
     for i:=0 to 8 do
     begin
         PORT[BA]:= 16*FazeMotoru[i];
         delay(cas);
     end;

   until keypressed;
   }
   i:=0;
   while(klavesa=0) do
   begin
       i:=i+1;
       PORT[BA]:= 16*FazeMotoru[i];
       delay(cas);
       if keypressed then
       begin
          read(klavesa);
          if klavesa > 0 then
          begin
           for klavesa:=klavesa to 8 do
             begin
               cas:=cas+1;
             end;
          end
          else
            begin

            end;
       end;
   end;
   clrscr;
   halt;
end;
{---------------------------------- Main --------------------------------------}
BEGIN
   DruhaUloha;
END.
