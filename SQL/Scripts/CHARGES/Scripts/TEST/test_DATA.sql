SET search_path TO 'test';


TRUNCATE test.colocataire cascade;
TRUNCATE test.charges cascade;
TRUNCATE TEST.REGULARISATION  cascade;
TRUNCATE TEST.LIGNE_REGULARISATION  cascade;


-- COLOCATAIRES :: REAL DATA
	INSERT INTO test.colocataire( id, prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES 
	( 1, 'Lorada', 'Pichon', 2, '[2023-12-12,2024-02-24]'::daterange, 340, 30, ''),
	( 2, 'Billy', 'Banc', 1, '[2023-12-11, 2024-03-31]', 450, 30, ''),
	( 3,  'Florentin', 'Hucault', 4, '[2024-02-03, 2024-06-06]', 340, 50, ''),
	( 4, 'Gaetan', 'Abessolo', 3, '[2024-02-03, 2024-08-26]', 330, 30, ''),
	( 5, 'Vincent', 'Marida', 2, '[2024-04-06,]'::daterange, 340, 50, ''),
	( 6, 'Denis', 'Rognat', 6, '[2024-05-01, 2024-11-15]', 300, 50, ''),
	( 7, 'Remi', 'Nallet', 4, '[2024-10-07,]'::daterange, 340, 50, ''),
	( 8, 'Brice', 'Rostal', 5, '[2024-10-26,]'::daterange, 280, 50, ''),
	( 9, 'Bernardo', 'Perrini', 3, '[2024-11-01,]'::daterange, 340, 50, ''); 

-- DML : selectionner les chambres libres
-- DML : selectionner le revenu généré par un LOCATAIRE ( loyer mensuel / total, prov. charges mensuelles / totales )
-- DML : selectionner le revenu généré pour une CHAMBRE ( loyer mensuel / total, prov. charges mensuelles / totales )
-- DML : selectionner les chambres louées
-- DML calculer les revenus pour une période donnée

-- CHARGES :: REAL DATA
    -- EAU

-- disable trigger all / bugs in neon cloud... triggers seems to be auto added to users table / security / performance issues ... ?
ALTER TABLE charges DISABLE TRIGGER trg_charges_insert;

  INSERT INTO charges ( fk_type_charge, fk_colocataire, date_emission, periode, montant, note ) VALUES 
    ( 1, null, '2023-11-21', '[2022-10-04, 2023-08-22)', 98.30, 'réelle' ),
    ( 1, null, '2024-05-10', '[2023-08-22, 2024-03-31)', 100.72, 'estimative');
    --( 1, null, '2024-05-10', '[2023-08-22, 2024-03-31]', 449.42, 'réelle' );
    -- GAZ
    INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 2, '2023-12-15', '[2023-11-04, 2023-12-04)', 246.17 ),
    ( 2, '2024-01-15', '[2023-12-04, 2024-01-04)', 395.72 ),
    ( 2, '2024-02-15', '[2024-01-04, 2024-02-04)', 532.75 ),
    ( 2, '2024-03-15', '[2024-02-04, 2024-03-04)', 373.25 ),
    ( 2, '2024-04-15', '[2024-03-04, 2024-04-04)', 273.27 ),
    ( 2, '2024-05-15', '[2024-04-04, 2024-05-04)', 197.25 ),
    ( 2, '2024-06-15', '[2024-05-04, 2024-06-04)', 113.11 ),
    ( 2, '2024-07-15', '[2024-06-04, 2024-07-04)', 65.65 ),
    ( 2, '2024-08-15', '[2024-07-04, 2024-08-04)', 48.94 ),
    ( 2, '2024-09-15', '[2024-08-04, 2024-09-04)', 46.00 ),
    ( 2, '2024-10-15', '[2024-09-04, 2024-10-04)', 83.49 ),
   	( 2, '2024-11-15', '[2024-10-04, 2024-11-04)', 196.94 );
    -- ELEC
    INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 3, '2023-12-07', '[2023-10-07, 2023-12-06)', 75.03 ),
    ( 3, '2024-02-07', '[2023-12-06, 2024-02-06)', 124.08 ),
    ( 3, '2024-04-07', '[2024-02-06, 2024-04-06)', 188.48 ),
    ( 3, '2024-06-07', '[2024-04-06, 2024-06-06)', 167.86 ),
    ( 3, '2024-08-07', '[2024-06-06, 2024-08-06)', 199.29 ),
    ( 3, '2024-10-07', '[2024-08-06, 2024-10-06)', 190.94 );
    -- EXCEPTION

ALTER TABLE charges ENABLE TRIGGER trg_charges_insert;

RESET search_path;