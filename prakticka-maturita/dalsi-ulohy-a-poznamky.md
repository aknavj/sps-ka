# Další úlohy, praktické postupy a teoretické rozbory

> **Téma:** Instalace síťového serveru a pracovní stanice **Novell NetWare 4.1**, řízení 1fázových a 3fázových střídavých motorů i krokového motoru na **ATMEL 8051**, generování průběhů, maticový displej 8×10 a zvuk v **Turbo Pascalu** včetně předepsaných teoretických rozborů.

---

## 1. Instalace síťového serveru a pracovní stanice Novell NetWare 4.1

### 1.1 Teoretický rozbor: Klient–server a Novell NetWare

- **Architektura klient–server** odděluje klienta (aplikaci s uživatelským rozhraním) od serveru na vzdáleném počítači (např. webový prohlížeč vs. webový server).
  - **Server:** pasivní, čeká na požadavky od klienta, po přijetí požadavku jej obslouží.
  - **Klient:** aktivní, posílá požadavky serveru, čeká na odpověď.
- **Novell NetWare** (řady `2.x`, `3.x`, `4.x`, `5.x`):
  - Síťový operační systém typu klient–server (existuje také peer-to-peer *Novell NetWare Lite*).
  - Řada **3.x** (`3.11`, `3.12`): podporuje kooperativní multitasking, běží od procesorů 386 výše (chráněný režim, 4 MB – 4 GB RAM), licence pro 5, 10, 15, 20, 50, 100 nebo 250 uživatelů; maximální kapacita diskových pamětí až 32 TB.
  - Řada **4.x**: licence pro 5 až 1000 uživatelů (lze dokupovat po jednotlivých licencích), přibývá podpora CD-ROM a optických disků, komprimace dat, lepší zabezpečení při přihlašování (NDS).
  - Řada **5.x**: nové grafické rozhraní s lištou ve stylu Windows 95.
- **Klíčové vlastnosti Novell NetWare:**
  - Velmi rychlý a bezpečný souborový (file) i tiskový server.
  - Neumí sám nabootovat — nejprve se nastartuje jiný OS (MS-DOS, DR-DOS) a z něj se spustí příkaz `SERVER.EXE`.
  - Nepozná automaticky velikost fyzické paměti (nutno případně registrovat při spuštění).
  - Nepracuje s písmeny disků (`A:, C:, D:`), ale se **svazky (volumes)** — základní svazek je `SYS:` (může se rozkládat i přes více fyzických disků).
  - **Real-time komprimace dat:** soubory nepoužívané např. 3 dny automaticky zkomprimuje; po použití počká 10 dní a znovu zkomprimuje.
  - Celou alokační tabulku (FAT) a adresářový strom drží v **operační paměti RAM** (neswapuje na pevný disk → vysoká rychlost, vyšší nároky na RAM).
  - Moduly (NLM) se spouštějí příkazem `LOAD [jméno_modulu]`.
  - Od verze 4.0 podporuje **subalokaci bloků** (rozdělení clusteru na menší podbloky pro lepší využití kapacity disku).

### 1.2 Postup instalace serveru Novell NetWare 4.1

1. **Příprava disku v DOSu:**
   - Vložit spouštěcí disketu `DOS-NW`, rozdělit disk pomocí `FDISK` a naformátovat systémově:
     ```bat
     FORMAT C: /S
     ```
   - Restartovat bez diskety a zkopírovat z diskety `A:` potřebné soubory (`EDIT.COM`, `MM.COM` / manažer, ovladače CD-ROM z `A:\CD\` resp. `A:\MTM\*.*`).
   - Vytvořit konfigurační soubory na `C:` pomocí `EDIT.COM`:
     - `C:\CONFIG.SYS`:
       ```ini
       LASTDRIVE=Z
       DEVICE=C:\MTMCDAI.SYS /D:007
       ```
       *(nebo dle použitého řadiče CD-ROM např. `DEVICE=C:\CYBIDE.SYS /D:007`)*
     - `C:\AUTOEXEC.BAT`:
       ```bat
       C:\MSCDEX.EXE /D:007
       ```
   - Restartovat bez diskety, vložit instalační CD a spustit instalátor:
     ```bat
     D:\NW41\INSTALL\ENGLISH\INSTALL.EXE
     ```
2. **Konfigurace NetWare 4.1 (`Custom installation`):**
   - Zvolit `NetWare Server Installation` → `NetWare 4.1` → `Custom Installation`.
   - Zadat `Server name` a číslo interní sítě **IPX** dle zadání (např. `15`, případně automaticky vygenerované).
   - Nastavit čas a lokaci (`DOS file name format` → Enter → `No`).
   - Nainstalovat ovladače pevných disků (1. HDD beze změn, 2. HDD dle zadání např. `Interrupt F, Port 170`) a síťových karet (**NE2000** LAN, např. `Ethernet_802.3`, případně 2 síťové karty dle zadání).
   - `Continue` → přechod z DOSu do manuálního nastavení oddílů:
     - `NetWare partitions` — přidat logické oddíly klávesou `Insert` a nastavit velikost oblasti **Hot Fix** dle zadání.
     - `Modify Volume` — pomocí `Insert` nastavit svazky (volumes) a potvrdit `F10`.
   - `F10` → potvrdit instalaci základních souborů (`Continue Install`).

### 1.3 Pracovní stanice – diskový klient Novell

1. Vytvořit aktivní DOS oddíl (`FDISK`, status `A`), naformátovat `FORMAT C: /S` a restartovat.
2. Zkopírovat systémové soubory `A:\DOS\*.*` na `C:` (**nepřepisovat `COMMAND.COM`!**) a ovladače CD-ROM (`MSCDEX.EXE`, `CYBIDE.SYS`).
3. Vytvořit `C:\AUTOEXEC.BAT` (`MSCDEX.EXE /D:007`) a `C:\CONFIG.SYS` (`LASTDRIVE=Z`, `DEVICE=CYBIDE.SYS /D:007`), restartovat.
4. Zkopírovat instalační soubory klienta ze složek `D:\NW\CLIENT\1..4` na `C:` do jednoho adresáře (případně i `D:\NC4CZ` — Norton Commander) a spustit `INSTALL.EXE`.
5. V 5. řádku instalátoru nastavit ovladač síťové karty (`Novell Ethernet 2000`, `IRQ 3`, rámec `Ethernet_802.3`), nainstalovat a restartovat.
6. Upravit soubor `C:\NWCLIENT\NET.CFG`:
   ```ini
   FIRST NETWORK DRIVE = L
   NAME CONTEXT = "sps"
   ```
7. Přihlášení do sítě:
   ```bat
   L:LOGIN
   CX STRED.SPS
   ```
   *(zadat přihlašovací jméno a heslo).*

### 1.4 Pracovní stanice – bezdiskový klient (BOOTROM)

1. Vychází se z diskové instalace — soubory klienta se překopírují na spouštěcí disketu `A:` (přímo do kořenového adresáře bez podadresářů).
2. Přidají se soubory `AUTOEXEC.BAT` a `CONFIG.SYS`, z nichž se odstraní všechny odkazy na pevný disk `C:`.
3. Do `AUTOEXEC.BAT` se postupně zapíší příkazy:
   ```bat
   LSL
   NE2000
   IPXODI
   VLM
   ```
4. Ověří se start stanice z diskety.
5. Přihlásit se jako správce (`ADMIN`) a pomocí programu **`DOSGEN`** (umístěného na svazku `SYS:\SYSTEM`) vytvořit bootovací obraz diskety:
   ```bat
   DOSGEN NET$DOS.SYS A:
   ```
6. Vzniklý soubor `NET$DOS.SYS` se zkopíruje do složky `SYS:\LOGIN`.
7. Do souboru `BOOTCONF.SYS` (v `SYS:\LOGIN`) se zapíše číslo síťového segmentu a MAC adresa síťové karty s odkazem na obraz disku, např.:
   ```ini
   0x1,C06C361874=NET$DOS.SYS
   ```
8. Na síťové kartě pracovní stanice musí být osazena paměť **BOOTROM** (pro vzdálený start po síti).
9. V programu **`NETADMIN`** se vytvoří uživatel a v jeho login skriptu se namapují síťové disky, např.:
   ```text
   MAP ROOT <pismenoDisku>:=<jmeno_svazku>:\<jmeno_adresare>
   ```

---

## 2. ATMEL 8051 – Řízení střídavých motorů (1f a 3f) a teoretický rozbor JSA

### 2.1 Řízení jednofázového střídavého motoru (1f)

Střídavé přepínání polarity výstupu na `P0` (`#90h` ↔ `#09h`) časované 16bitovým časovačem `T0` (`TMOD = #11h`, přednastavení `TH0 = #0E7h`, `TL0 = #95h`).

```asm
; Rizeni stridavych motoru - ATMEL (1faz)

Prip:   mov  p0, #0h
        mov  p1, #0h
        mov  p2, #0h
        mov  p3, #80h

Start:  mov  p0, #90h
        acall cekej
        mov  p0, #09h
        acall cekej
        sjmp start

Cekej:  mov  tmod, #11h        ; rezim s casovacem (16bit)
        mov  tl0, #95h         ; dolni bity
        mov  th0, #0e7h        ; horni bity
        setb tr0               ; spusteni T0
Cas:    jnb  tf0, cas          ; test preteceni casovace
        mov  tl0, #95h
        mov  th0, #0e7h        ; znovu nastaveni casovace
        clr  tf0               ; nulovani priznaku preteceni
        clr  tr0               ; zastaveni casovace
        ret
        end
```

### 2.2 Řízení třífázového střídavého motoru (3f) s plynulou změnou rychlosti a reverzací

Po stisku klávesy `6` na klávesnici (`P3`) vysílá šestitaktní třífázové spínací sekvence na `P0` z tabulky `Tab` (směr vpřed: `8Ah, 4Ah, 52h, 51h, 91h, 89h`) se změnou kmitočtu (rozběh / zpomalení přes registr `R5` od `13` do `33`), poté motor zastaví (`P0 = #00`, pauza `cekej1`) a totéž zopakuje v opačném směru s tabulkou `Tab2` (`89h, 91h, 51h, 52h, 4Ah, 8Ah`).

```asm
; Rizeni 3fazoveho stridaveho motoru - ATMEL

Prip:   mov  p0, #0h
        mov  p1, #0h
        mov  p2, #0h
        mov  p3, #80h

Stisk:  jb   p3.7, stisk
Nestisk: jnb p3.7, nestisk
        mov  p3, #0fh
        mov  a, p3
Kl6:    cjne a, #06h, prip
        sjmp sest

Sest:   mov  r5, #13
        mov  r4, #80
Cykl:   mov  r3, #6
        mov  dptr, #tab
Krok:   clr  a
        movc a, @a+dptr
        mov  p0, a
        acall cekej
        inc  dptr
        djnz r3, krok
        djnz r4, cykl

        mov  r5, #13
Pridej1: mov r4, #25
Cykl1:  mov  r3, #6
        mov  dptr, #tab
Krok1:  clr  a
        movc a, @a+dptr
        mov  p0, a
        acall cekej
        inc  dptr
        djnz r3, krok1
        djnz r4, cykl1
        inc  r5
        cjne r5, #33, pridej1

        mov  r5, #33
        mov  r4, #50
Cykl2:  mov  r3, #6
        mov  dptr, #tab
Krok2:  clr  a
        movc a, @a+dptr
        mov  p0, a
        acall cekej
        inc  dptr
        djnz r3, krok2
        djnz r4, cykl2

        mov  p0, #00
        acall cekej1

Zpet:   mov  r5, #13           ; pokracuje stejne jako na zacatku, ale s tab2

Cekej:  mov  a, r5
        mov  r2, a
Cas3:   mov  r6, #16
Cas2:   mov  r7, #16
Cas1:   djnz r7, cas1
        djnz r6, cas2
        djnz r2, cas3
        ret

Cekej1: mov  r5, #80
Cas4:   mov  r6, #0ffh
Cas5:   mov  r7, #0ffh
Cas6:   djnz r7, cas6
        djnz r6, cas5
        djnz r5, cas4
        ret

Tab:    db   8ah, 4ah, 52h, 51h, 91h, 89h
Tab2:   db   89h, 91h, 51h, 52h, 4ah, 8ah
        end
```

### 2.3 Teoretický rozbor – Assembler (JSA)

Assembler (oficiálně česky *jazyk symbolických adres*) patří mezi nižší, strojově orientované programovací jazyky. Jednotlivé mnemotechnické instrukce přímo odpovídají instrukcím strojového kódu, ale jsou pro člověka snáze zapamatovatelné. Výhodou je jednoduchost překladače a vysoká rychlost překladu i výsledného programu. Řádek programu má strukturu: nepovinné **návěští**, povinný **operační znak** (např. `MOV`, `INC`) a **operandy** (např. `#80h` = přímá konstanta, `80h` = přímá adresa). Při překladu (např. `ASM51`) vznikají 4 soubory: `.asm` (zdrojový kód), `.bak` (záloha), `.hex` (přeložený strojový kód pro nahrání do mikropočítače) a `.prn` / `.lst` (protokol o překladu).

---

## 3. PASCAL – Generování průběhů, krokový motor, displej a zvuk

### 3.1 Generování průběhů (pila, schody, trojúhelník)

```pascal
{ Pila }
uses crt;

const
  BA = 888;

var
  cislo : Byte;
  i     : LongInt;

begin
  repeat
    Port[BA] := 0;
    for i := 1 to 100 do
    begin
      Port[BA] := 128 + i;
      Delay(1);
    end;
  until KeyPressed;
end.
```

```pascal
{ Prubehy - schody / pila / trojuhelnik }
uses crt;

var
  i, n, v, t : Byte;

const
  BA = 888;

begin
  ClrScr;
  write('Zadej pocet schodu: ');
  readln(n);
  write('Zadej sirku schodu: ');
  readln(t);
  v := 128 div n;
  repeat
    for i := 1 to n do          { rostouci cast (pila) }
    begin
      Port[BA] := 127 + v * i;
      Delay(t);
    end;
    { dodatek pro trojuhelnik: }
    for i := 1 to n do
    begin
      Port[BA] := 255 - v * i;
      Delay(t);
    end;
  until KeyPressed;
end.
```

### 3.2 Krokový motor v Pascalu (4-takt s tabulkou)

```pascal
uses crt;

const
  BA = 888;

var
  takt4  : array[1..4] of Byte;
  i, cas : Byte;

begin
  takt4[1] := $03;
  takt4[2] := $06;
  takt4[3] := $0C;
  takt4[4] := $09;
  WriteLn('Zadej trvani kroku v ms:');
  ReadLn(cas);
  i := 1;
  while not KeyPressed do
  begin
    Port[BA] := takt4[i];
    Delay(cas);
    Inc(i);
    if i = 5 then i := 1;
  end;
  Port[BA] := 0;
end.
```

### 3.3 Buzení maticového displeje 8×10 v Pascalu

```pascal
uses crt;

const
  BA = 888;

begin
  Port[BA + 2] := 0;            { prvni radek ... 0..9 }
  Port[BA]     := 0;            { cislo sloupcu v binaru }
  Delay(10);                    { cas trvani bliku; cim vyssi cislo, tim mene blika }
  Port[BA + 2] := 1;
  Port[BA]     := 0;
  Delay(10);
  Port[BA + 2] := 2;
  Port[BA]     := 16;
  { ... dalsi radky 3..9 ... }
end.
```

### 3.4 Generování zvuku v Pascalu (PC speaker)

```pascal
uses crt;

var
  a, b : Integer;

begin
  WriteLn('Frekvence [Hz]:');
  ReadLn(a);
  WriteLn('Delka v ms:');
  ReadLn(b);
  Sound(a);
  Delay(b);
  NoSound;
end.
```

### 3.5 Souhrn teoretických rozborů

- **Jazyk Pascal:** navrhl začátkem 70. let prof. Niklaus Wirth z ETH Curych jako strukturovaný jazyk vhodný pro výuku programování s omezeným počtem srozumitelných konstrukcí a snadnou implementací.
- **Převodníky D/A a A/D:** D/A převodník převádí číslicové údaje na analogové napětí či proud (váhová odporová síť + sčítací operační zesilovač, zpravidla v integrované podobě). U A/D převodníků jsou klíčovými parametry **rozlišení** (počet bitů) a **doba převodu** (opakovací perioda); ve videotechnice se používají paralelní A/D převodníky okamžitých hodnot (flash).
- **Krokové motory:** elektrické točivé stroje vykonávající nespojitý pohyb po diskrétních krocích. Rozdělení podle počtu fází: jednofázové, dvoufázové a nejčastější čtyřfázové (stator s 8 vyjádřenými póly, rotor se 6 zuby – reakční nebo s permanentním magnetem). Podle zapojení vinutí se dělí na **bipolární** a **unipolární** (unipolární se ovládají nejjednodušeji). Použití: robotika, polohování, tiskárny, diskové mechaniky.
- **Paralelní port LPT a maticový displej 8×10:** shodný text jako v kapitolách 1 a 4.3 [Metodické příručky LPT](prirucka-paralelni-port-lpt.md).

---

## 4. ATMEL 8051 – Přehledové rutiny pro krokový motor a generování průběhů

### 4.1 Řízení krokového motoru – ATMEL (4-takt a kódy pro 8-takt)

```asm
; Rizeni krokoveho motoru - ATMEL
; hodnoty pro ctyrtakt: 0Ch, 09h, 03h, 06h
; pro osmitakt:         0Eh, 0Ch, 0Dh, 09h, 0Bh, 03h, 07h, 06h

krok:   mov  p0, #0Ch
        inc  r1
        acall cekej
        mov  p0, #09h
        inc  r1
        acall cekej
        cjne r1, #30d, dale
        sjmp krok2
dale:   mov  p0, #03h
        acall cekej
        inc  r1
        mov  p0, #06h
        inc  r1
        acall cekej
        sjmp krok

; zpozdeni 0.5 s (pro 0.7 s pouzit mov r3, #07h)
cekej05: mov r3, #05h
nav09:   mov r4, #0ffh
nav10:   mov r5, #0ffh
nav11:   djnz r5, nav11
         djnz r4, nav10
         djnz r3, nav09
         ret
         end
```

### 4.2 Generování průběhů – ATMEL (zkrácené rutiny)

```asm
; Obdelnik (MUL AB slouzi jako kratke zpozdeni 4 strojove cykly)
Obdelnik:
        mov  p0, #255
        mul  ab
        mov  p0, #0
        mul  ab
        sjmp obdelnik

; Trojuhelnik
Trojuhelnik:
        mov  p0, r5
        inc  r5
        cjne r5, #0ffh, trojuhelnik
Troj2:  mov  p0, r5
        dec  r5
        cjne r5, #00h, troj2
        sjmp trojuhelnik

; Pila kladna
Pila:   mov  p0, r5
        inc  r5
        sjmp pila

; Pila zaporna (255 -> 0)
Pilad:  dec  r1
        mov  p0, r1
        sjmp pilad

; Obousmerne schody (krok 8)
Schody1:
        add  a, #08h
        mov  p0, a
        push acc
        pop  acc
        cjne a, #248d, schody1
Schodyd:
        subb a, #08h
        mov  p0, a
        push acc
        pop  acc
        cjne a, #00h, schodyd
        sjmp schody1

; Sinus (40 vzorku)
Sinus:  mov  dptr, #tab
        mov  r6, #40
Krok:   clr  a
        movc a, @a+dptr
        mov  p0, a
        inc  dptr
        djnz r6, krok
        sjmp sinus

Tab:    db   127, 147, 167, 185
        db   202, 218, 231, 241
        db   249, 253, 255, 253
        db   249, 241, 231, 218
        db   202, 185, 167, 147
        db   127, 108,  88,  70
        db    53,  37,  24,  14
        db     6,   2,   0,   2
        db     6,  14,  24,  37
        db    53,  70,  88, 108
```
