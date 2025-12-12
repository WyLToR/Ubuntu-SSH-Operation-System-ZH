FA63H – GPS log elemzés

Feladat:
Írj bash scriptet (run.sh), amely GPS log fájlt dolgoz fel.

Példa sor:
$GPGGA,075711.4,4653.48548,N,01941.21813,E,2,08,1.0,109.4,M

Feladat:
- csak $GPGGA sorok
- első és utolsó időpont
- abszolút legnagyobb szintkülönbség
- átlagos magasság (egész)

Eredmény:
Külön sorban:
- első idő
- utolsó idő
- max szintkülönbség
- átlag magasság

Kimenet: log.txt

Gyakorló feladatok:
1. Prefix alapú szűrés
2. Idő és magasság kinyerése
3. Min / max / átlag számolás awk-ban