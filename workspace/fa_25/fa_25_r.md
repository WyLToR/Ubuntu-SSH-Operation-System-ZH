FA25R – JPG kérések IP osztály szerint

Feladat:
Írj bash scriptet (run.sh), amely egy access log fájlt dolgoz fel.

Feladatleírás:
A log fájl HTTP kéréseket tartalmaz.
Példa sor:
31.13.109.118 - - [10/Nov/2015:17:02:14 +0100] "GET /img/test.jpg HTTP/1.1" 200

Feladat:
- csak .jpg fájlokra érkező kérések
- IP cím az első oszlopban

IP osztályok:
A: 1–127
B: 128–191
C: 192–223

Eredmény:
Külön sorban az osztály és a darabszám.

Kimenet: log.txt

Gyakorló feladatok:
1. JPG fájlok szűrése regex-szel
2. IP első oktett kinyerése
3. IP osztály meghatározása
4. Darabszám összesítés