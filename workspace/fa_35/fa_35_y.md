FA35Y – CSV log feldolgozás

Feladat:
Írj bash scriptet (run.sh), amely CSV formátumú log fájlt dolgoz fel.

Példa sor:
161.80.12.151,Lorena,Perfili,2018-08-09,lperfili@x.com,Female,0874

Feladat:
- dátum 2018 március–szeptember között
- IP első oktett <= 100
- számold meg az ilyen bejegyzéseket
- határozd meg a minimum utcaszámot (utolsó oszlop)

Eredmény:
Külön sorban a darabszám és a minimum utcaszám.

Kimenet: log.txt

Gyakorló feladatok:
1. CSV oszlopok kezelése cut-tal
2. Dátum szűrés regex-szel
3. Minimum érték keresése awk-ban