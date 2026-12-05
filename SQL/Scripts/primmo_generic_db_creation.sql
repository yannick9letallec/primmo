-- RULES & CODE POLITICS
	-- WE separate MASTER to !MASTER DATA
	-- WE CARE ABOUT DETAILS, so '' is important ( single quote excape in pg )
	-- WE DON'T WANT ENUMS. May be with specific TYPE creation ?
	-- WE WANT LOOK UP TABLES
	-- WE WANT ONE SCHEMA PER BUSINESS DOMAIN :
		-- gives several leverages :
			-- authorization
			-- clear scope
			-- avoid name collision in the same db
			-- search path ? 
------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
-- FOR ULIDs :
-- 1 - Create pg extension
create extension if not exists pgcrypto;

-- 2 - Import procedure ( per database )
-- from : https://github.com/geckoboard/pgulid/blob/master/pgulid.sql
CREATE FUNCTION generate_ulid()
RETURNS TEXT
AS $$
DECLARE
  -- Crockford's Base32
  encoding   BYTEA = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';
  timestamp  BYTEA = E'\\000\\000\\000\\000\\000\\000';
  output     TEXT = '';

  unix_time  BIGINT;
  ulid       BYTEA;
BEGIN
  -- 6 timestamp bytes
  unix_time = (EXTRACT(EPOCH FROM CLOCK_TIMESTAMP()) * 1000)::BIGINT;
  timestamp = SET_BYTE(timestamp, 0, (unix_time >> 40)::BIT(8)::INTEGER);
  timestamp = SET_BYTE(timestamp, 1, (unix_time >> 32)::BIT(8)::INTEGER);
  timestamp = SET_BYTE(timestamp, 2, (unix_time >> 24)::BIT(8)::INTEGER);
  timestamp = SET_BYTE(timestamp, 3, (unix_time >> 16)::BIT(8)::INTEGER);
  timestamp = SET_BYTE(timestamp, 4, (unix_time >> 8)::BIT(8)::INTEGER);
  timestamp = SET_BYTE(timestamp, 5, unix_time::BIT(8)::INTEGER);

  -- 10 entropy bytes
  ulid = timestamp || gen_random_bytes(10);

  -- Encode the timestamp
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 0) & 224) >> 5));
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 0) & 31)));
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 1) & 248) >> 3));
  output = output || CHR(GET_BYTE(encoding, ((GET_BYTE(ulid, 1) & 7) << 2) | ((GET_BYTE(ulid, 2) & 192) >> 6)));
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 2) & 62) >> 1));
  output = output || CHR(GET_BYTE(encoding, ((GET_BYTE(ulid, 2) & 1) << 4) | ((GET_BYTE(ulid, 3) & 240) >> 4)));
  output = output || CHR(GET_BYTE(encoding, ((GET_BYTE(ulid, 3) & 15) << 1) | ((GET_BYTE(ulid, 4) & 128) >> 7)));
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 4) & 124) >> 2));
  output = output || CHR(GET_BYTE(encoding, ((GET_BYTE(ulid, 4) & 3) << 3) | ((GET_BYTE(ulid, 5) & 224) >> 5)));
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 5) & 31)));

  -- Encode the entropy
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 6) & 248) >> 3));
  output = output || CHR(GET_BYTE(encoding, ((GET_BYTE(ulid, 6) & 7) << 2) | ((GET_BYTE(ulid, 7) & 192) >> 6)));
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 7) & 62) >> 1));
  output = output || CHR(GET_BYTE(encoding, ((GET_BYTE(ulid, 7) & 1) << 4) | ((GET_BYTE(ulid, 8) & 240) >> 4)));
  output = output || CHR(GET_BYTE(encoding, ((GET_BYTE(ulid, 8) & 15) << 1) | ((GET_BYTE(ulid, 9) & 128) >> 7)));
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 9) & 124) >> 2));
  output = output || CHR(GET_BYTE(encoding, ((GET_BYTE(ulid, 9) & 3) << 3) | ((GET_BYTE(ulid, 10) & 224) >> 5)));
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 10) & 31)));
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 11) & 248) >> 3));
  output = output || CHR(GET_BYTE(encoding, ((GET_BYTE(ulid, 11) & 7) << 2) | ((GET_BYTE(ulid, 12) & 192) >> 6)));
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 12) & 62) >> 1));
  output = output || CHR(GET_BYTE(encoding, ((GET_BYTE(ulid, 12) & 1) << 4) | ((GET_BYTE(ulid, 13) & 240) >> 4)));
  output = output || CHR(GET_BYTE(encoding, ((GET_BYTE(ulid, 13) & 15) << 1) | ((GET_BYTE(ulid, 14) & 128) >> 7)));
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 14) & 124) >> 2));
  output = output || CHR(GET_BYTE(encoding, ((GET_BYTE(ulid, 14) & 3) << 3) | ((GET_BYTE(ulid, 15) & 224) >> 5)));
  output = output || CHR(GET_BYTE(encoding, (GET_BYTE(ulid, 15) & 31)));

  RETURN output;
END
$$ LANGUAGE plpgsql VOLATILE;

/*
CREATE OR REPLACE PROCEDURE creer_compte( id text, PATH text )
LANGUAGE SQL
SECURITY DEFINER
BEGIN ATOMIC
	CREATE TABLESPACE id location 'path';
END;
*/

-- ROLES ---------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
-- PARTENAIRES :
---------- Notaires ?
---------- Gestionnaires Pro ?
-- USERS / ROLES Multicompte
CREATE USER PRIMMO_UNLOGGED_USER WITH NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT LOGIN PASSWORD '^X$P4BImz3JZV$#%2yau';
CREATE COMMENT ON ROLE PRIMMO_UNLOGGED_USER IS 'PRIMMO_UNLOGGED_USER est le user par défault de l''app. PRIMMO. .'

CREATE USER PRIMMO_ACCOUNT_HANDLING_USER WITH SUPERUSER PASSWORD 'c9C6M9R98EKXFsd!ALFq';
CREATE COMMENT ON ROLE PRIMMO_ACCOUNT_HANDLING_USER IS 'PRIMMO_ACCOUNT_HANDLING_USER est un superuser, qui crée les objets niveau cluster pour la mise en place des nouveaux comptes. A savoir : roles, tablespaces et bases de données.'

CREATE ROLE PRIMMO_SUPERADMIN_USER WITH CREATEROLE NOSUPERUSER NOCREATEDB NOBYPASSRLS NOREPLICATION NOINHERIT LOGIN PASSWORD 'QK5ya3c!8M76M4oTJ3@i'; 
COMMENT ON ROLE PRIMMO_SUPERADMIN_USER IS 'Ce rôle dispose de tous les droits PG sur tous les comptes PRIMMO'.

-- USERS / ROLES avec un accès total au compte et seulement au compte qui leur est dédié
CREATE ROLE PRIMMO_ADMIN_USER WITH CREATEROLE NOSUPERUSER NOCREATEDB NOBYPASSRLS NOREPLICATION NOINHERIT NOLOGIN PASSWORD 'ycF7&4oR9Q9i7@JY$@Ni';
COMMENT ON ROLE PRIMMO_ADMIN_USER IS 'Ce rôle dispose de tous les droits PG sur un compte PRIMMO spécifique'.

CREATE ROLE PRIMMO_PROPRIETAIRE_USER WITH CREATEROLE NOSUPERUSER NOCREATEDB NOBYPASSRLS NOREPLICATION NOINHERIT NOLOGIN PASSWORD '8N4XQ5iG7k3krMiB8X!s';
COMMENT ON ROLE PRIMMO_PROPRIETAIRE_USER IS 'Ce rôle dispose de droits PG spécifiques sur un compte PRIMMO donné'.

CREATE ROLE PRIMMO_CREATEUR_COMPTE_USER WITH CREATEROLE NOSUPERUSER NOCREATEDB NOBYPASSRLS NOREPLICATION NOINHERIT NOLOGIN;
COMMENT ON ROLE PRIMMO_CREATEUR_COMPTE_USER IS 'Ce rôle dispose de droits PG spécifiques sur un compte PRIMMO donné'.

-- USERS / ROLES avec un accès à une partie limitée du compte  
CREATE ROLE PRIMMO_SUPERVISEUR_USER WITH CREATEROLE NOSUPERUSER NOCREATEDB NOBYPASSRLS NOREPLICATION NOINHERIT NOLOGIN PASSWORD '5ePxxzYQa&9EyJM@gf&o';
COMMENT ON ROLE PRIMMO_SUPERVISEUR_USER IS 'Ce rôle dispose de droits PG spécifiques sur un compte PRIMMO donné. Notament la possibilit" de créer d''autres rôles'.

CREATE ROLE PRIMMO_GESTIONNAIRE_USER WITH CREATEROLE NOSUPERUSER NOCREATEDB NOBYPASSRLS NOREPLICATION NOINHERIT NOLOGIN PASSWORD 'hF4$ePHQb!zESFAJBTJ8';
COMMENT ON ROLE PRIMMO_GESTIONNAIRE_USER IS 'Ce rôle dispose de droits PG spécifiques sur un compte PRIMMO donné'.

CREATE ROLE PRIMMO_LOCATAIRE_USER NOSUPERUSER CREATEROLE NOCREATEDB NOBYPASSRLS NOREPLICATION NOINHERIT NOLOGIN PASSWORD 'a9rPP&Ch6KJhK&cA7?5a';
COMMENT ON ROLE PRIMMO_LOCATAIRE_USER IS 'Ce rôle dispose de droits PG spécifiques sur un compte PRIMMO donné. Ses privilèges se limitent à un espace locataire et à la création éventuelle d''un role CAUTION.'.

CREATE ROLE PRIMMO_CAUTION_USER WITH NOSUPERUSER NOCREATEROLE NOCREATEDB NOBYOPASSRLS NOREPLICATION NOINHERIT LOGIN PASSWORD 'zzn$?p!Hfomt5No5KnsP';
COMMENT ON ROLE PRIMMO_CAUTION_USER IS 'Ce rôle dispose de droits PG spécifiques sur un compte PRIMMO donné. Privilèges limités à un sous espace du role PRIMMO_LOCATAIRE. LOGIN en place en prévision d''un espace dédié à la caution ( Gestion d''un Mandat SEPA par ex ... )'.

CREATE ROLE PRIMMO_REPLICATION_USER WITH REPLICATION NOSUPERUSER NOCREATEROLE NOCREATEDB NOBYPASSRLS NOINHERIT NOLOGIN PASSWORD 'gkypsb93pzR$fg3P6@5S';
COMMENT ON ROLE PRIMMO_PROPRIETAIRE_USER IS 'Ce rôle dispose des droits de REPLICATION spécifiques sur l''application PRIMMO'.


-- DB ------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
CREATE DATABASE primmo_generic_db WITH TEMPLATE template0 IS_TEMPLATE FALSE  ENCODING 'utf8' LOCALE_PROVIDER icu ICU_LOCALE 'fr_FR' ;  


-- TABLES --------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS statut_compte (
	id_statut_compte smallserial PRIMARY KEY,
	label varchar( 30 ) NOT NULL UNIQUE,
	code text DEFAULT NULL,
	note text NULL,
	xtra_data jsonb NULL,
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL
);
INSERT INTO statut_compte ( label ) VALUES ( 'en_attente_validation' ), ( 'valide' ), ( 'invalide' ), ( 'suspendu' ), ( 'archive' ), ( 'restreint' ) ON CONFLICT DO NOTHING;
COMMENT ON TABLE role_compte IS 'MASTER DATA. Contient les différents status de comptes Si email et sms valides, alors le compte passe en status valide.';


CREATE TABLE IF NOT EXISTS type_compte (
	id_type_compte SMALLSERIAL PRIMARY KEY,
	label varchar( 30 ) NOT NULL UNIQUE
);
INSERT INTO type_compte ( label ) VALUES ( 'particulier' ), ( 'professionnel' ), ( 'administrateur' ), ( 'test' ), ( 'découverte' ), ( 'développeur' ), ( 'partenaire' ) ;
COMMENT ON TABLE type_compte IS 'MASTER DATA. Contient les différents types de comptes, fonctionnels : ( particulier, professionnel ), non fonctionnels : ( administrateur, testeur, découverte, développeur ) '; 


CREATE TABLE IF NOT EXISTS role_compte (
	id_role_compte SMALLSERIAL PRIMARY KEY,
	label varchar( 30 ) NOT NULL UNIQUE
);
INSERT INTO role_compte ( label ) VALUES ( 'locataire' ), ( 'administrateur' ), ( 'administrateur' ), ( 'caution' ), ( 'superviseur' ), ( 'superviseur-admin' ), ( 'gestionnaire' ), ( 'propriétaire' ), ( 'artisan' ) ON CONFLICT DO NOTHING;
COMMENT ON TABLE role_compte IS 'MASTER DATA. Contient les différents roles possibles qu''un utilisateur peut éxercer sur un compte.';
 

CREATE TABLE IF NOT EXISTS compte (
	id_compte char( 26 ) DEFAULT generate_ulid() PRIMARY KEY,
	label text NULL, -- can be NULL IF status IS 'en_attente_de_validation', NOT NULL sinon
	fk_type_compte smallint NOT NULL REFERENCES type_compte ON DELETE NO ACTION ON UPDATE CASCADE,
	fk_statut_compte smallint NOT NULL REFERENCES statut_compte ON DELETE NO ACTION ON UPDATE CASCADE,
	ts_creation timestamp WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP(3),
	note text NULL,
	xtra_data jsonb NULL,
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL
);
COMMENT ON TABLE compte IS 'USER DATA. Contient les différents comptes crées. Label peut être null si le statut est en_attente_validation. Si le statut reste trop longtemps en_attente_validation, supprimer le compte';


CREATE TABLE IF NOT EXISTS utilisateur (
	id_utilisateur char( 26 ) DEFAULT generate_ulid() PRIMARY KEY,
	login text NOT NULL,
	password text NOT NULL,
	email char ( 254 ) NOT NULL UNIQUE, -- CHECK regexp ?
	telephone char ( 254 ) NULL UNIQUE DEFAULT NULL, -- CHECK REGEXP ?
	nom text NOT NULL,
	prenom text NOT NULL,
	est_verifie boolean DEFAULT FALSE, -- si u'utilisateur n'est pas créateur ON doit verifier ses informations
	est_super_admin boolean DEFAULT FALSE,
	est_developpeur boolean DEFAULT FALSE,
	est_testeur boolean DEFAULT FALSE,
	est_createur boolean DEFAULT FALSE, -- ONLY 1 per compte
	fk_compte char( 26 )  NOT NULL REFERENCES compte ON DELETE NO ACTION ON UPDATE CASCADE,
	fk_role_compte smallint  NOT NULL REFERENCES role_compte ON DELETE NO ACTION ON UPDATE CASCADE,
	ts_creation timestamp WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP(3),
	note text NULL,
	xtra_data jsonb NULL,	
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL
);
COMMENT ON TABLE utilisateur IS 'USER DATA. Contient les utilisateurs. Si un super administrateur se connecte, alors le choix du compte à accéder lui sera proposé dans l''interface. Le choix du compte ''admin'' lui présente un reporting, notification, actions spécifiques.';


create table IF NOT EXISTS validation_email  ( 
	email char( 254 ) not null REFERENCES utilisateur( email ) ON DELETE NO ACTION ON UPDATE CASCADE, 
	uuid uuid not null, 
	ts_creation timestamptz( 3) not null default now(),
	ts_delai timestamptz (3) default CURRENT_DATE + 7,
	is_valid boolean DEFAULT FALSE,
	note text NULL,
	xtra_data jsonb NULL,	
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL
);
COMMENT ON TABLE validation_email IS 'USER DATA. Sert à définir un token pour la validation des emails et affecte une durée de validité de ce token. Un email validé est une étape de la validation de compte, parmis le téléphone et ou la validation d''identité';



ROLE :
	Un profil administrateur dispose de tous les droits sur tous les comptes
	compte pro :
		superviseur : créateur du compte. Il peut créer des nouveaux roles
		locataire / caution : idem compte particulier
		
	compte particulier :
		propriétaire :


		SERIAL IS a pseudo TYPE FOR PK. It generates an integer SEQUENCE, valid FOR PK. Postgres steps :
			1 - CREATE SEQUANCE one_sequence;
			    CREATE a SEQUENCE
			
			2 - id int NOT NULL DEFAULT next_val( one_sequence ) PK
				PK field declaration
				
			3 -ALTER SEQUENCE one_sequence OWNED BY 'user';
			
		BIG SERIAL : 8 bytes ( 64 bits )
		SERIAL : 4 bytes ( 32 bits )
		SMALL SERIAL : 2 bytes ( 16 bits )
		
		PK 
			IS the sum OF UNIQUE AND NOT NULL CONSTRAINTS
			auto generate an index