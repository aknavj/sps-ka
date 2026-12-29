uses crt;

const
  BA=$378;

var
  k: char;
  r: byte;
  s: shortint;

begin
  r:=0;
  s:=1;
  repeat
    Port[BA]:=128+s*r;
    k:=ReadKey;
    if k='0' then r:=0;
    if k='1' then r:=40;
    if k='2' then r:=2*40;
    if k='3' then r:=3*40;
    if (r=0) AND (k='+') then s:=1;
    if (r=0) AND (k='-') then s:=-1;
  until k=#27;
  Port[BA]:=128;
end.
