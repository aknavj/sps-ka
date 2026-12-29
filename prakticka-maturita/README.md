# Praktická maturitní zkouška

> **Téma:** Referenční metodické příručky a vzorová řešení praktických maturitních úloh oboru Elektronické počítačové systémy (paralelní port LPT, Turbo Pascal, Assembler 8051 / Atmel AT89C51 a síťový systém Novell NetWare 4.1).

---

## Referenční příručky

| Soubor | Obsah |
| :--- | :--- |
| [prirucka-paralelni-port-lpt.md](prirucka-paralelni-port-lpt.md) | **Metodická příručka: Řízení přípravků pomocí paralelního portu LPT** – registry, displeje 7seg / 16seg / matice 5×7 a 8×10, klávesnice, D/A převodník, krokové motory, světelná křižovatka, paralelní kabely, měřicí systém ETC Žilina a příklady v Pascalu. |
| [manual-jazyka-pascal.md](manual-jazyka-pascal.md) | **Manuál jazyka PASCAL** – struktura programu, datové typy, operátory, vstup/výstup, podmínky a cykly, knihovna `CRT`, tóny, barvy a matematické funkce. |

---

## Vypracované praktické úlohy

| Soubor | Obsah |
| :--- | :--- |
| [assembler-ss-a-krokovy-motor.md](assembler-ss-a-krokovy-motor.md) | **Assembler 8051 – SS a krokový motor** – přímé a programové řízení stejnosměrného motoru (`Motor`), osmitaktní krokový motor (`Kro_moto`), koncept s tabulkami (`Kr_motor`), 4-takt i 8-takt s přepínáním směru (`krokacicek`). |
| [assembler-prevodnik-da-a-rizeni-vystupu.md](assembler-prevodnik-da-a-rizeni-vystupu.md) | **Assembler 8051 – D/A převodník a řízení výstupů** – generátor 8 průběhů na D/A (`Prubehy.asm` – obdélník, trojúhelník, pily, sinus, schody) a řízení 8 světelných efektů LED (`8led`). |
| [assembler-kodovy-zamek.md](assembler-kodovy-zamek.md) | **Assembler 8051 – Kódový zámek** – základní varianta (`Zamek`), varianta s příznakem chyby `F0` a trvalým zablokováním (`ZAMEK.ASM`), pokročilá varianta s timeoutem přes přerušení časovače `T1` (`ORG 1Bh`). |
| [pascal-motory-a-prevodnik-da.md](pascal-motory-a-prevodnik-da.md) | **Turbo Pascal (LPT) – Motory a D/A převodník** – SS motor přes D/A (`Motor`), jednoduchý 4-takt (`km01.pas`), krokový motor s regulací rychlosti (`Motorekk`), generování obdélníku a test `Delay` (`Prubehy`). |
| [dalsi-ulohy-a-poznamky.md](dalsi-ulohy-a-poznamky.md) | **Další úlohy, sítě a teoretické rozbory** – instalace serveru **Novell NetWare 4.1** a diskového/bezdiskového klienta, řízení 1f a 3f střídavých motorů na ATMEL 8051, přehled úloh pro Pascal (průběhy, krokový motor, matice 8×10, zvuk) a ATMEL včetně teoretických rozborů. |
