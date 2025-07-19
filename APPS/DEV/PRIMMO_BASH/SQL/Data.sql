-- TODO 
	-- DML : SITUATION LOCATIVE A DATE
		-- selectionner les chambres libres
		-- selectionner les chambres louées
	-- DML : selectionner le revenu généré par un LOCATAIRE ( loyer mensuel / total, prov. charges mensuelles / totales )
	-- DML : selectionner le revenu généré pour une CHAMBRE ( loyer mensuel / total, prov. charges mensuelles / totales )
	-- DML calculer les revenus pour une période donnée


SET search_path TO primmo_bash_dev, public;


\i Data_Initialisation.sql
\i Data_Equipement.sql
\i Data_Reservations_Relances.sql
\i Data_Infos_Bail.sql
\i Data_Regularisation.sql


-- REGULARISATIONS
-- \copy primmo_bash_dev.regularisation from '/home/yannickletallec/Documents/IMMO-APP/CODE/SQL/CHARGES/Scripts/TEST/Files/LIVE_DATA/regularisation_montlouis.csv' delimiter ';';
-- \copy primmo_bash_dev.ligne_regularisation from '/home/yannickletallec/Documents/IMMO-APP/CODE/SQL/CHARGES/Scripts/TEST/Files/LIVE_DATA/ligne_regularisation_montlouis.csv' delimiter ';';    

RESET search_path;


\q


-----------------------------------------------------------
-----------------------------------------------------------
TABLE primmo_bash_dev.bien;
TABLE primmo_bash_dev.actif;
TABLE primmo_bash_dev.type_charge;
TABLE primmo_bash_dev.charges;
TABLE primmo_bash_dev.locataire;
TABLE primmo_bash_dev.regularisation;
TABLE primmo_bash_dev.ligne_regularisation;
TABLE primmo_bash_dev.ligne_regularisation_type;


-----------------------------------------------------------
-- ===================================================== --
-----------------------------------------------------------

TRUNCATE primmo_bash_dev.bien cascade;
TRUNCATE primmo_bash_dev.actif cascade;
TRUNCATE primmo_bash_dev.personas cascade;
TRUNCATE primmo_bash_dev.location cascade;
TRUNCATE primmo_bash_dev.charges RESTART identity CASCADE;
TRUNCATE TEST.REGULARISATION   CASCADE;
TRUNCATE TEST.LIGNE_REGULARISATION RESTART identity cascade;

-----------------------------------------------------------
-----------------------------------------------------------
