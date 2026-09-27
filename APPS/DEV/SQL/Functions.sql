-- SQL SET
set search_path to primmo,public;


-- pSQL SET ...
\set env primmo


-- relative includes 
\ir ./Functions_Helpers.sql
\ir ./Functions_Bien_Actif.sql
\ir ./Functions_Charge.sql
\ir ./Functions_Regularisation.sql
\ir ./Functions_Loyers_Et_Paiements.sql
\ir ./Functions_Location.sql 
\ir ./Functions_Quittance.sql
\ir ./Functions_Personas.sql
\ir ./Functions_Equipement.sql
\ir ./Functions_Reporting.sql


-- ! IMPORTANT ! FOR SCRIPT  HANDLING ( Next calls only serving dev / primmo purposes )
\q