{$M $400,0,0}

uses Crt,Dos;

var
  KbdInt: procedure;

{$F+}
procedure MyKbdInt; interrupt;
begin
  asm pushf end;
  WriteLn(Port[$60]);
  KbdInt;
end;

begin
  { Presmerovani preruseni klavesnice. }
  GetIntVec($09, @KbdInt);
  SetIntVec($09, Addr(MyKbdInt));
  
  repeat
  until ReadKey=#27;

  { Zruseni presmerovani }
  SetIntVec($09, Addr(KbdInt));
end.
