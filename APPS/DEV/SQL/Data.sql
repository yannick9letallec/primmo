-- TODO 
	-- DML : SITUATION LOCATIVE A DATE
		-- selectionner les chambres libres
		-- selectionner les chambres louées
	-- DML : selectionner le revenu généré par un LOCATAIRE ( loyer mensuel / total, prov. charges mensuelles / totales )
	-- DML : selectionner le revenu généré pour une CHAMBRE ( loyer mensuel / total, prov. charges mensuelles / totales )
	-- DML calculer les revenus pour une période donnée


SET search_path TO primmo, public;



\i Data_Initialisation.sql
\i Data_Equipement.sql
\i Data_Reservations_Relances.sql
\i Data_Infos_Bail.sql
\i Data_Loyers_Et_Paiements.sql



copy primmo.regularisation FROM 'Data_Regularisation.sql';
select max ( id ) as seq_regul from primmo.regularisation \gset
SELECT pg_catalog.setval('primmo.regularisation_id_seq', :seq_regul, true );  

copy primmo.ligne_regularisation FROM 'Data_Ligne_Regularisation.sql';
select max ( id ) as seq_ligne_regul from primmo.ligne_regularisation \gset
SELECT pg_catalog.setval('primmo.ligne_regularisation_id_seq', :seq_ligne_regul, true );

-- maj des sequences



-- REGULARISATIONS
-- \copy primmo.regularisation from '/home/yannickletallec/Documents/IMMO-APP/CODE/SQL/CHARGES/Scripts/TEST/Files/LIVE_DATA/regularisation_montlouis.csv' delimiter ';';
-- \copy primmo.ligne_regularisation from '/home/yannickletallec/Documents/IMMO-APP/CODE/SQL/CHARGES/Scripts/TEST/Files/LIVE_DATA/ligne_regularisation_montlouis.csv' delimiter ';';    

RESET search_path;


\q


-----------------------------------------------------------
-----------------------------------------------------------
TABLE primmo.bien;
TABLE primmo.actif;
TABLE primmo.type_charge;
TABLE primmo.charges;
TABLE primmo.locataire;
TABLE primmo.regularisation;
TABLE primmo.ligne_regularisation;
TABLE primmo.ligne_regularisation_type;


-----------------------------------------------------------
-- ===================================================== --
-----------------------------------------------------------

TRUNCATE primmo.bien cascade;
TRUNCATE primmo.actif cascade;
TRUNCATE primmo.personas cascade;
TRUNCATE primmo.location cascade;
TRUNCATE primmo.charges RESTART identity CASCADE;
TRUNCATE TEST.REGULARISATION   CASCADE;
TRUNCATE TEST.LIGNE_REGULARISATION RESTART identity cascade;

-----------------------------------------------------------
-----------------------------------------------------------
