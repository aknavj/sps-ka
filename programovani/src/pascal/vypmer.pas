{ Mereni 1.f spotrebice }

uses Crt;

var
  U:     array[1..20] of real;
  I:     array[1..20] of real;
  P:     array[1..20] of real;
  S:     array[1..20] of real;
  Q:     array[1..20] of real;
  CosFi: array[1..20] of real;
  j,n:   byte;
  odp:   char;

begin
  ClrScr;
  WriteLn('MERENI JEDNOFAZOVEHO ASM');
  WriteLn('========================');
  { Vstup namerenych hodnot }
  j:=0;
  WriteLn('Zadavani namerenych hodnot:');
  repeat
    j:=j+1;
    WriteLn('Zadavame ',j,' radek.');
    Write('U[',j,']= ');
    ReadLn(U[j]);
    Write('I[',j,']= ');
    ReadLn(I[j]);
    Write('P[',j,']= ');
    ReadLn(P[j]);
    WriteLn('');
    Write('Zadat dalsi radek (A|N) ');
    ReadLn(odp);
  until (odp='N') or (odp='n');
  n:=j;

  { Vypocet }
  for j:=1 to n do
  begin
    S[j]:=U[j]*I[j];
    Q[j]:=SQRT(SQR(S[j])-SQR(P[j]));
    CosFi[j]:=P[j]/S[j];
  end;

  { Tisk vysledku }
  ClrScr;
  WriteLn('    U[V]    I[A]    P[W]   S[VA]  Q[VAr] cos(fi)');
  WriteLn('================================================');
  for j:=1 to n do
  begin
    Write(U[j]:8:2,I[j]:8:2,P[j]:8:2,S[j]:8:2,Q[j]:8:2,CosFi[j]:8:2);
    WriteLn('');
  end;
  WriteLn('================================================');
  ReadLn;
end.
