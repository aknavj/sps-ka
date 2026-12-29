program RizeniKLAVESNICE;
uses crt;
const
     BA = 888;
     SEG0 = $3F;SEG1 = $06;SEG2 = $5B;SEG3 = $4F;SEG4 = $64;
     SEG5 = $6C;SEG6 = $7C;SEG7 = $07;SEG8 = $7F;SEG9 = $0F;
     SEGA = $77;SEGB = $7C;SEGC = $39;SEGD = $5E;SEGE = $59;
     SEGF = $71;

var  Segmentovka:array[0..15] of byte;
     klavesa:Byte;
     hodnota:Byte;
     i:Byte;

procedure klavesnice;
begin
    Segmentovka[0]:=SEG0;  Segmentovka[1]:=SEG1;
    Segmentovka[2]:=SEG2;  Segmentovka[3]:=SEG3;
    Segmentovka[4]:=SEG4;  Segmentovka[5]:=SEG5;
    Segmentovka[6]:=SEG6;  Segmentovka[7]:=SEG7;
    Segmentovka[8]:=SEG8;  Segmentovka[9]:=SEG9;
    Segmentovka[10]:=SEGA; Segmentovka[11]:=SEGB;
    Segmentovka[12]:=SEGC; Segmentovka[13]:=SEGD;
    Segmentovka[14]:=SEGE; Segmentovka[15]:=SEGF;
end;

BEGIN
    repeat
      ClrScr;
      klavesnice;
      writeln('Zadej cisla od 0 do 15. Pro ukonceni napis cislo vetsi nez 15');
      readln(klavesa);
       if klavesa>15 then HALT;
      Port[BA]:= Segmentovka[klavesa];
    until (klavesa = 16 );
END.
