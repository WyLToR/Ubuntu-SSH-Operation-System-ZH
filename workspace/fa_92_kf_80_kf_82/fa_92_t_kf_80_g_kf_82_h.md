FA92T / KF80G / KF82H – POST és JPG kérések elemzése

Feladat:
Írj bash scriptet (run.sh), amely Apache access log fájlt dolgoz fel.

POST feladat:
- csak POST kérések
- átlagos óra
- első és utolsó dátum
- összes POST kérés

JPG feladat:
- csak .jpg kérések
- IP címek osztályba sorolása (A/B/C)

Eredmény:
POST esetén:
ido=XX
ELSO_DATUM
UTOLSO_DATUM
OSSZES

JPG esetén:
A=XX
B=YY
C=ZZ

Kimenet: log.txt

Gyakorló feladatok:
1. POST és JPG szűrés regex-szel
2. Dátum és óra kinyerése
3. Átlag számítás
4. IP osztály meghatározása