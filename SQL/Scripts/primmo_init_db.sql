-- this script initiates the DB for/after an account creation
-- public role must be REVOKED from his rights
-- schema public must be deactivated


-- TABLESPACE CREATION
CREATE TABLESPAEC primmo_XXXX
	OWNER primmo_app_user
	LOCATION ''
	-- WITH tablespace options ...

-- DB CREATION
CREATE database primmo_XXXX WITH 
	OWNER primmo_app_user -- DEFAULT TO active ROLE AT creation timem
	TEMPLATE primmo_tpl
	LOCALE_PROVIDER icu
	ENCODING UTF8
	locale fr_FR.UTF8
	STRATEGY WAL_LOG
	TABLESPACE 'path/to/tablespace'
	IS_TEMPLATE FALSE
	
-- DB SCHEMA
CREATE SCHEMA AUTHORIZATION primmo_XXXX 
-- SQL CODE IS BY DOMAIN

	
-- SCHEMA CRFEATION
-- PATRIMOINE
CREATE TABLE groupe_patrimonial