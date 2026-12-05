-- Une fois le compte crée, avec sa bd dédiée, on ne doit trouver que des requetes CRUD.
-- Le DDL est exclu. Ainsi que toute création d'objet de bdd.

DROP DATABASE IF EXISTS primmo_yannick_db; 

CREATE DATABASE primmo_yannick_db
	owner primmo_superadmin_user
	TEMPLATE primmo_account_template_db
	IS_TEMPLATE false
	TABLESPACE primmo_yannick
	STRATEGY WAL_LOG;

\c primmo_yannick_db

INSERT INTO patrimoine.groupe_physique ( id_groupe_physique, type_groupe_physique, label, fk_appartient_a ) VALUES 
( '01J0EVRMCNFCC883GCVRKEA2ZT', 'Phalanstère', 'Montlouis Foch', NULL ), 
( '01J0EVT1Y1PEMS0SWN50VN07M5', 'Immeuble', 'Montlouis Atelier', '01J0EVRMCNFCC883GCVRKEA2ZT' ), 
( '01J0EVTNXCEPYBHW8CP39FVKWB', 'Colocation', 'Montlouis Colocation', '01J0EVRMCNFCC883GCVRKEA2ZT' ), 
( '01J0EVTX66J4W8CAMHDHAKBVZ7',  'Phalanstère', 'Saint Gaultier', NULL ), 
( '01J0EVV6PGXK4WH0P983E1NFSB', 'Immeuble', 'Thouars', NULL );


INSERT INTO patrimoine.actif ( fk_id_type_actif, fk_id_groupe_physique, label, numero_interne, surface ) VALUES 
( 3, '01J0EVV6PGXK4WH0P983E1NFSB', 'RDC Thouars', 1, 30 ), 
( 3, '01J0EVV6PGXK4WH0P983E1NFSB', '1er Et. Thouars', 2, 40 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Studio 1', 1, 35 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Studio 2', 2, 28 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Studio 3', 3, 18 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Studio 4', 4, 19 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Studio 5', 5, 35 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Studio 6', 6, 22 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Ch. 1', 1, 20 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Ch. 2', 2, 16 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Ch. 3', 3, 14 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Ch. 4', 4, 13 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Ch. 5', 5, 10 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Ch. 6', 6, 18 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Ch. 7', 7, 18 );


INSERT INTO se.equipement ( id_equipement, fk_categorie_equipement, label, marque, reference  ) VALUES
( '01J0F0VNFE0WEFZZFW0TH8K7N9', 4, 'Chauffe Eau 100L', NULL, NULL );

INSERT INTO se.lien_equipement_actif ( id_equipement, id_actif ) VALUES 
( '01J0F0VNFE0WEFZZFW0TH8K7N9',  '01J0EVT1Y1PEMS0SWN50VN07M5' );

INSERT INTO se.suivi_equipement_etat ( id_suivi, id_equipement, etat_equipement, date_observation ) VALUES
( '01J0F24S8TE48JP1J23GT5ND91', '01J0F0VNFE0WEFZZFW0TH8K7N9', 'très bon état', '2024-06-15' );