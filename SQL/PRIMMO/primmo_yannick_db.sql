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

-- SCHEMA PATRIMOINE DATA 

INSERT INTO patrimoine.groupe_physique ( id_groupe_physique, fk_type_groupe_physique, label, fk_appartient_a ) VALUES 
( '01J0EVRMCNFCC883GCVRKEA2ZT', 1, 'Montlouis Foch', NULL ), 
( '01J0EVT1Y1PEMS0SWN50VN07M5', 2, 'Montlouis Atelier', '01J0EVRMCNFCC883GCVRKEA2ZT' ), 
( '01J0EVTNXCEPYBHW8CP39FVKWB', 3, 'Montlouis Colocation', '01J0EVRMCNFCC883GCVRKEA2ZT' ), 
( '01J0EVV6PGXK4WH0P983E1NFSB', 4, 'Thouars', NULL ),
( '01JJ80BG86MK9Y8ST0300WJ41Y', 4, 'Saint Gaultier', NULL ),
( '01JJ80D0QBHKZV61ZV9DWR8KF1', 4, 'Saint Gaultier / Garages', '01JJ80BG86MK9Y8ST0300WJ41Y' ),
( '01JJ80EP0JAKBXF91NC5P1K213', 4, 'Saint Gaultier / Tours', '01JJ80BG86MK9Y8ST0300WJ41Y' ),
( '01JJ80HVZFCQ9QNAPZW2TE19D2', 4, 'Saint Gaultier / Maison', '01JJ80BG86MK9Y8ST0300WJ41Y' ),
( '01JJ80T6CAWNCZSB024RZV2PBV', 4, 'Saint Gaultier Combles', '01JJ80BG86MK9Y8ST0300WJ41Y' ),
( '01JJ80YP3GQP4GNXMD3W3WEX9B', 4, 'Combles #1 ( Grande )', '01JJ80T6CAWNCZSB024RZV2PBV' ),
( '01JJ80Z5DXEPC3R80ZVS6SYCXN', 4, 'Combles #2 ( Petite )', '01JJ80T6CAWNCZSB024RZV2PBV' );


INSERT INTO patrimoine.actif ( fk_type_actif, fk_groupe_physique, label, numero_interne, surface ) VALUES 
( 3, '01J0EVV6PGXK4WH0P983E1NFSB', 'RDC Thouars', 1, 30 ), 
( 3, '01J0EVV6PGXK4WH0P983E1NFSB', '1er Et. Thouars', 2, 40 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Studio 1', 1, 35 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Studio 2', 2, 28 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Studio 3', 3, 18 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Studio 4', 4, 19 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Studio 5', 5, 35 ),
( 3, '01J0EVT1Y1PEMS0SWN50VN07M5', 'Studio 6', 6, 22 ),
( 3, '01J0EVTNXCEPYBHW8CP39FVKWB', 'Ch. 1', 1, 20 ),
( 3, '01J0EVTNXCEPYBHW8CP39FVKWB', 'Ch. 2', 2, 16 ),
( 3, '01J0EVTNXCEPYBHW8CP39FVKWB', 'Ch. 3', 3, 14 ),
( 3, '01J0EVTNXCEPYBHW8CP39FVKWB', 'Ch. 4', 4, 13 ),
( 3, '01J0EVTNXCEPYBHW8CP39FVKWB', 'Ch. 5', 5, 10 ),
( 3, '01J0EVTNXCEPYBHW8CP39FVKWB', 'Ch. 6', 6, 18 ),
( 3, '01J0EVTNXCEPYBHW8CP39FVKWB', 'Ch. 7', 7, 18 ),
( 3, '01JJ80EP0JAKBXF91NC5P1K213', 'Boutique 1 / MMA', 1, 35 ),
( 3, '01JJ80EP0JAKBXF91NC5P1K213', 'Boutique 2 / ( n*) 36 )', 2, 25 ),
( 3, '01JJ80EP0JAKBXF91NC5P1K213', 'A1 / Mme Santax ', 3, 35 ),
( 3, '01JJ80EP0JAKBXF91NC5P1K213', 'Appt B ( ex/futur B''AND''B )', 4, 29 ),
( 3, '01JJ80EP0JAKBXF91NC5P1K213', 'A2 / Mr Rose ', 5, 35 ),
( 3, '01JJ80EP0JAKBXF91NC5P1K213', 'A3 / Duplex', 6, 35 ),
( 3, '01JJ80HVZFCQ9QNAPZW2TE19D2', 'Appt 4 / G. Le Croq', 1, 30 ),
( 3, '01JJ80HVZFCQ9QNAPZW2TE19D2', 'Appt 6 / T3', 2, 39 ),
( 3, '01JJ80D0QBHKZV61ZV9DWR8KF1', 'Garage 1', 1, 20 ),
( 3, '01JJ80D0QBHKZV61ZV9DWR8KF1', 'Garage 2', 2, 20 ),
( 3, NULL, 'Libre 1', 2, 20 ),
( 3, NULL, 'Libre 2', 2, 20 );





-- SCHEMA EQUIPEMENT DATA
INSERT INTO se.equipement ( id_equipement, fk_categorie_equipement, label, marque, reference  ) VALUES
( '01J0F0VNFE0WEFZZFW0TH8K7N9', 4, 'Chauffe Eau 100L', NULL, NULL );

INSERT INTO se.lien_equipement_actif ( id_equipement, id_actif ) VALUES 
( '01J0F0VNFE0WEFZZFW0TH8K7N9',  '01J0EVT1Y1PEMS0SWN50VN07M5' );

INSERT INTO se.suivi_equipement_etat ( id_suivi, id_equipement, etat_equipement, date_observation ) VALUES
( '01J0F24S8TE48JP1J23GT5ND91', '01J0F0VNFE0WEFZZFW0TH8K7N9', 'très bon état', '2024-06-15' );


-- SCHEMA LOCATION DATA
INSERT INTO  location.locataire ( fk_locataire_situation_pro, fk_locataire_statut_interne, nom, prenom ) 
	VALUES ( 1, 1, 'Abessolo', 'Gaetan' );
INSERT INTO location.location( fk_id_locataire, fk_id_actif, fk_type_exploitation, ts_date_signature_bail, ts_date_entrée, montant_loyer_initial_ttc, montant_charges_ttc, montant_garantie ) 
	VALUES ( '01JABC8CB5X6KGB0HJYKHZJ9PH', '01J6T4SKDMCVC8XAB9EHE9HGBX', 1, '2024/05/24', '2024/05/29', 350.00, 50.00, 700.00 );
	
INSERT INTO location.depot_de_garantie_ligne_paiement( fk_location, montant_paiement, ts_date_paiement ) 
	VALUES ( '01JABJ8QQNEGPF2HA4SKTHNAH9', 300.00, now() );
INSERT INTO location.depot_de_garantie_ligne_paiement( fk_location, montant_paiement, ts_date_paiement ) 
	VALUES ( '01JABJ8QQNEGPF2HA4SKTHNAH9', 20.00, now() );