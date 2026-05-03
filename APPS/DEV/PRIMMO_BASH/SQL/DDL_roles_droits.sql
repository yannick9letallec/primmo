-- DROIT PRIMMO

-- RESET
REVOKE ALL privileges ON DATABASE primmo_hub FROM PUBLIC;
/* TODO :  ADAPT ( schema )
REVOKE ALL privileges ON DATABASE primmo_* FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public, primmo_dev, primmo_prod, primmo FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA your_schema FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL FUNCTIONS IN SCHEMA menage FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TYPES IN SCHEMA menage FROM PUBLIC;

*/
REVOKE all ON SCHEMA public FROM PUBLIC;

-- HUB User : primmo_hub_user
\c :non_target_db

select exists( select 1 from pg_roles where rolname = 'primmo_hub_user' ) as primmo_hub_user \gset
\if :primmo_hub_user
	\echo '[ ROLE ] primmo_hub_user already created ... SKIPPING'
\else	
	create role primmo_hub_user with password '=;nJt`~L5Lz8<4B' login;

	grant connect on database primmo_hub to primmo_hub_user;
	grant usage on schema public to primmo_hub_user;
	grant select, trigger, references on table public.utilisateur to primmo_hub_user;
\endif




-- APP USER : primmo_menage_user
\c :target_db

select exists( select 1 from pg_roles where rolname = 'primmo_menage_user' ) as primmo_menage_user \gset
\if :primmo_menage_user
	\echo '[ ROLE ] primmo_menage_user already created ... SKIPPING'
\else	
	create role primmo_menage_user nologin inherit;
\endif

-- grant usage ON ALL TYPES IN SCHEMA menage to primmo_menage_user; -- KO, no working SQL statement on ALL types ( specify unitary )
grant connect on database :target_db to primmo_menage_user;
grant usage on schema menage to primmo_menage_user;
grant select, update, delete, insert, trigger, references on all tables in schema menage to primmo_menage_user;
grant execute on all functions in schema menage to primmo_menage_user;
grant ALL privileges ON ALL SEQUENCES IN SCHEMA menage to primmo_menage_user;

-- ALTERING DEFAULT ( FUTURE PROOF )
alter default privileges in schema menage grant all on tables to primmo_menage_user;
alter default privileges in schema menage grant all on sequences to primmo_menage_user;
alter default privileges in schema menage grant all on types to primmo_menage_user;
alter default privileges in schema menage grant all on routines to primmo_menage_user;



-- REAL USER :
-- create role {{ USER_NAME }} login password {{ password }} in role primmo_menage_user