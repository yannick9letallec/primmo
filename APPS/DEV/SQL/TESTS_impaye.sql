	-- OK
	-- CAS 0 - DATE RCP = DEBUT DU BAIL
	-- CAS 0.1 - DEBUT DU BAIL en periode defaut et delta > 0
	BEGIN;
		insert into caution_percues ( montant_percu, fk_location ) values ( 360, 3 );
		insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2025-02-26', 10, 3 );
-- CAS 0.2 - DEBUT DU BAIL en periode defaut et delta = 0
BEGIN;
	insert into caution_percues ( montant_percu, fk_location ) values ( 360, 3 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2025-02-26', 40, 3 );
-- CAS 0.3 - DEBUT DU BAIL en periode defaut et delta > 0 ... pas de defaut cree mais devra etre crée pour un insert ulterieur

BEGIN;
	insert into caution_percues ( montant_percu, fk_location ) values ( 360, 3 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2025-02-27', 10, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2025-02-26', 10, 9 );



	-- OK
	-- CAS 0.4.1 - DEBUT DU BAIL hors periode defaut, et date rcp hors periode defaut et delta = 0
	BEGIN;
		insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
		insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-16', 219, 9 );
	
	-- CAS 0.4.2 - DEBUT DU BAIL hors periode defaut, et date rcp hors periode defaut et delta > 0
	BEGIN;
		insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
		insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-16', 119, 9 );
	-- CAS 0.4.3 - DEBUT DU BAIL hors periode defaut, et date rcp en periode defaut et delta = 0
	BEGIN;
		insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
		insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-26', 219, 9 );
	
	-- CAS 0.4.3 - DEBUT DU BAIL hors periode defaut, et date rcp en periode defaut et delta > 0
	BEGIN;
		insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
		insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-26', 119, 9 );
		-- test maj encours / cloture defaut par le trigger after


begin;
table paiement_defaut;     
select * from loyers_periodes_reference where fk_location = 9 order by id;
table loyers_percus ;
rollback;

-- CAS 1 - Pas d'impayé.
-- CAS 1.0 - plusieurs paiements partiel ( jusqu'à réglement de la période ), puis paiement partiel 3 mois + tard, avant la date impayé
-- Autres Cas d'ouverture ?
-- cas décalé avec premiers paiements fragmentés
BEGIN;
	insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-10', 119, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-23', 100, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-08-20', 400, 9 );
ROLLBACK;

-- cas décalé avec premier paiement non fragmentés
BEGIN;
	insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-10', 219, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-08-20', 400, 9 );
ROLLBACK;

-- cas dès le démarrage
BEGIN;
	insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-30', 119, 9 );
ROLLBACK;

-- cas ou le debut du bail est ds la periode considérée en impayée AVEC impayé
-- cas ou le debut du bail est ds la periode considérée en impayée SANS impayé


-- CAS 2 - Impayé en cours ( gestion du cycle de vie )
-- CAS 2.0 - 
BEGIN;	
	insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-10', 119, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-23', 100, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-08-20', 400, 9 );
ROLLBACK;


-- CAS 3.0 - Recherche de la clôture
BEGIN;
	insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-10', 119, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-23', 100, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-08-20', 400, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-09-05', 1200, 9 );
ROLLBACK;



-- cas OK
BEGIN;
	insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-10', 219, 9 );
	insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-06-20', 400, 9 );


