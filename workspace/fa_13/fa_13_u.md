FA13U – Apache error log elemzés

Feladat:
Írj bash scriptet (run.sh), amely egy .log fájlt dolgoz fel.

Ellenőrzések:
- pontosan 1 paraméter
- a paraméter .log végződésű
- a fájl létezik és olvasható

Feladatleírás:
A log fájl Apache error bejegyzéseket tartalmaz.
Példa sor:
[Wed Feb 08 21:05:07 2006] [error] [client 61.84.135.157] File does not exist

Feladat:
- csak az [error] típusú bejegyzések
- 2005 szeptember és 2006 február közötti dátumok
- hónaponként számold az egyedi error bejegyzéseket

Eredmény:
A legtöbb bejegyzést tartalmazó hónap neve és darabszáma.

Kimenet: log.txt

Gyakorló feladatok:
1. Regex készítése [error] sorokra
2. Dátum szűrés év és hónap alapján
3. Hónapok szerinti csoportosítás
4. Maximum kiválasztása