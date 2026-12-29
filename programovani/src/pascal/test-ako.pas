program ReseniKlopnychObvodu;

var rozhodovani:Integer;
    C1:Real;
    R1:Real;
    C2:Real;
    R2:Real;
    T:Real;
    F:Real;
    k:Real;

BEGIN
	writeln('Vypocet astabilniho klopneho obvodu:');
	writeln('1. S tranzistory');
	writeln('2. S hradly');
	write('>');
	Read(rozhodovani);
	if( rozhodovani = 1) THEN
	 begin
	        writeln('Zadejte hodnoty: S tranzistory');
	        write('C1:');
	        Readln(C1);
	        write('C2:');
	        Readln(C2);
	        write('R1:');
	        Readln(R1);
	        write('R2:');
	        Readln(R2);
                k:=1.4;
		T:=k*((R1*C1)+(R2*C2));
		F:=1/T;
	       writeln('F: ',F);
	       writeln('T= ',T);
	       readln;
	 end;

	if(rozhodovani = 2) THEN
	 begin
	        writeln('Zadejte hodnoty: S hradly');
	        write('C1:');
	        Readln(C1);
	        write('C2:');
	        Readln(C2);
	        write('R1:');
	        Readln(R1);
		if( (R1<250) or (R1>1000) ) THEN
		  begin 
		     writeln('chyba odpor je moc veliky');
		     readln;
		  end;
	        write('R2:');
	        Readln(R2);
		if( (R2<250) or (R2>1000) ) THEN
		  begin 
		     writeln('chyba odpor je moc veliky');
		     readln;
		  end;
                k:=2;
		T:=k*((R1*C1)+(R2*C2));
		F:=1/T;
	       writeln('F: ',F);
	       writeln('T= ',T);
	       readln;
	 end;
	if(rozhodovani >2) THEN halt;

END.
