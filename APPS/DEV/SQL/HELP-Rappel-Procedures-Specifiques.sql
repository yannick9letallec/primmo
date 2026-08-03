AJOUT COLONNE PLACEE :


1 - RENAME TABLE ( will CHANGE fk IN REFERENCING TABLES ) // will need TO be updated later
2 - CREATE NEW TABLE
3 - INSERT DATA, 
	- WITHOUT NEW COLUMN ( DEFAULT OR NULL required )
	- OVERRIDING SYSTEM value ( eventually )
4 - mettre à jour la SEQUENCE ( ALTER TABLE ... ALTER COLUMN ... RESTART WITH next_value )
5.n - suppression des contraintes fk dans les autres TABLES
6.n - recreer les contraintes 


autre OPTION - a tester : via la CATALOG pg, mettre à jour les contraintes fk pour pointer vers la nouvelle table