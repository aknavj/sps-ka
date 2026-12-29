program odpory;     { nazev programu, nemusi se psat }

uses crt;           { pouziti knihovny pro praci s obrazovkou a klavesnici }

var                 { zde uvedeme nazvy a typy promennych }
  R1,R2: real;
  Rvysl: real;

{ takhle piseme komentar **** dfg*dfgfd* }

begin               { povinne, zacatek vlastniho programu }
  ClrScr;
  WriteLn('Vypocet vysledneho odporu dvou paralelne spojenych odporu.');
  Write('Zadej hodnotu prvniho odporu ');
  ReadLn(R1);
  Write('Zadej hodnotu druheho odporu ');
  ReadLn(R2);
  if R1+R2<>0 then Rvysl:=R1*R2/(R1+R2) else Rvysl:=0;
  WriteLn('');
  WriteLn('Vysledny odpor je ',Rvysl,' Ohm.');
  ReadLn;
end.                { povinne, konec hlavniho programu }
