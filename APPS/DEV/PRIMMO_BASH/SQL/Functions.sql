-- SQL SET
set search_path to primmo_bash_dev,public;


-- pSQL SET ...
\set env primmo_bash_dev


-- relative includes 
\ir ./Functions_Helpers.sql
\ir ./Functions_Bien_Actif.sql
\ir ./Functions_Charge.sql
\ir ./Functions_Regularisation.sql
\ir ./Functions_Location.sql 
\ir ./Functions_Personas.sql
\ir ./Functions_Equipement.sql


-- ! IMPORTANT ! FOR SCRIPT  HANDLING ( Next calls only serving dev / primmo_bash_dev purposes )
\q