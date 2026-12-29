program         rizeniPripravku;
uses  crt;
const
     BA=888;
     H0=$3F;  H1=$06; H2=$5B; H3=$4F;
     H4=$66;  H5=$6D; H6=$7D; H7=$07;
     H8=$FF;

var
    i,cislo, volba, rychlost: Byte;
    segmentovka: array[0..8] of byte;
    motor: array[0..7] of byte;
    keyboard: byte;
    a,b,c,stopky,stopkycykl: byte;
    otacka:WORD;

procedure pocitej;
begin
     clrscr;
     rychlost:=100;
     write('Uz umim pocitat od 0 do 8: GOGOGO');
     writeln('napis rychlost');
     read(rychlost);
     repeat
       i:=i+1;
       Port[BA]:=segmentovka[i];
       delay(rychlost);
       IF i=8 THEN i:=0;
     until keypressed;
end;

procedure napiscislo;
begin
   clrscr;
   write('zmackni klavesu na numerice');
   repeat
      readln(keyboard);
      Port[BA]:=segmentovka[keyboard];
      delay(500);
   until keyboard=9;
end;

procedure secti;
begin
   clrscr;
   write('napis cisla tak aby v souctu nepresahla hodnotu 8 vic ne neni to doresene ;)');
   writeln;
   write('napis cislo1: ');
   readln(a);
   PORT[BA]:=segmentovka[a];
   write('napis cislo2: ');
   readln(b);
   PORT[BA]:=segmentovka[b];
   c:= a+b;
   PORT[BA]:=segmentovka[c];
   halt;
end;

{BUGNUTE  dalsi hodinu opravit}
procedure testovaci_stopky;
begin
    write('Nadefinuj DELAY:');
    readln(rychlost);
    repeat
      i:=0;
      stopky:=0;
      for stopkycykl:=0 to 59 do
      begin
           stopky:=stopky+1;
           i:=i+1;
           if i=10 then
           begin
              stopky:=stopky*15;
              i:=0;
           end;

           PORT[BA]:=stopky;
             clrscr;
             write('DEBUG:');
             writeln;
             writeln(stopky);
           if keypressed then
           begin
             read;
             halt;
           end;
           delay(rychlost);
      end;
    until keyboard=9;
end;

procedure KrokMotor;
Begin
     motor[0]:=1;
     motor[1]:=3;
     motor[2]:=2;
     motor[3]:=6;
     motor[4]:=4;
     motor[5]:=12;
     motor[6]:=8;
     motor[7]:=9;
     {
     otacka:=0;
     repeat
       for i:=1 to 8 do
       begin
          PORT[BA]:=motor[i];
          delay(2);
       end;
     until keypressed;
     }


end;

{MAIN smycka}
BEGIN
    segmentovka[0]:=H0;
    segmentovka[1]:=H1;
    segmentovka[2]:=H2;
    segmentovka[3]:=H3;
    segmentovka[4]:=H4;
    segmentovka[5]:=H5;
    segmentovka[6]:=H6;
    segmentovka[7]:=H7;
    segmentovka[8]:=H8;

    clrscr;
    writeln('1.inkrementuj segmentovku');
    writeln('2.napis cislo');
    writeln('3.secti dve cisla');
    writeln('4.stopky');
    writeln('5.krok motor');
    writeln;
    write('> ');
    read(volba);

    CASE volba OF
         1: pocitej;
         2: napiscislo;
         3: secti;
         4: testovaci_stopky;
         5: KrokMotor;
    end;
    halt;
end.
