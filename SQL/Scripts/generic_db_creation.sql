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
$$
LANGUAGE plpgsql
VOLATILE;

-- CREATE EXTENSION PLV8;

------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
CREATE TABLE statut_compte IF NOT EXISTS (
	id_statut_compte smallserial PRIMARY KEY,
	label varchar( 30 ) NOT NULL UNIQUE
	code smalltext DEFAULT NULL,
);
INSERT INTO statut_compte ( label ) VALUES ( 'en_attente_validation' ), ( 'valide' ), ( 'invalide' ), ( 'suspendu' ), ( 'archive' ), ( 'restreint' ) ON CONFLICT DO NOTHING;
COMMENT ON role_compte IS 'MASTER DATA. Contient les différents status de comptes Si email et sms valides, alors le compte passe en status valide.'


CREATE TABLE type_compte IF NOT EXISTS (
	id_type_compte SMALLSERIAL PRIMARY KEY,
	label varchar( 30 ) NOT NULL UNIQUE
);
INSERT INTO type_compte ( label ) VALUES ( 'particulier' ), ( 'professionnel' ), ( 'administrateur' ), ( 'testeur' ), ( 'découverte' ), ( 'développeur' ), ( 'partenaire' ) ;
COMMENT ON type_compte IS 'MASTER DATA. Contient les différents types de comptes, fonctionnels : ( particulier, professionnel ), non fonctionnels : ( administrateur, testeur, découverte, développeur ) ' 


CREATE TABLE role_compte IF NOT EXISTS (
	id_role_compte SMALLSERIAL PRIMARY KEY,
	label varchar( 30 ) NOT NULL UNIQUE
);
INSERT INTO role_compte ( label ) VALUES ( 'locataire' ), ( 'administrateur' ), ( 'caution' ), ( 'superviseur' ), ( 'gestionnaire' ), ( 'propriétaire' ), ( 'artisan' ) ON CONFLICT DO NOTHING;
COMMENT ON role_compte IS 'MASTER DATA. Contient les différents roles possibles qu''un utilisateur peut éxercer sur un compte.'
 

CREATE TABLE compte IF NOT EXISTS (
	id_compte char( 26 ) DEFAULT generate_ulid() PRIMARY KEY,
	label_compte text NULL, -- can be NULL IF status IS 'en_attente_de_validation', NOT NULL sinon
	fk_type_compte smallint NOT NULL REFERENCES type_compte ON DELETE DO NOTHING ON UPDATE CASCADE,
	fk_statut_compte smallint NOT NULL REFERENCES statut_compte ON DELETE DO NOTHING ON UPDATE CASCADE,
	ts_creation timestamp WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP(3),
	note text NULL,
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL,
	xtra_data jsonb NULL	
);
COMMENT ON compte IS 'Contient les différents comptes crées. Label peut être null si le statut est en_attente_validation. Si le statut reste trop longtemps en_attente_validation, supprimer le compte'


CREATE TABLE utilisateur IF NOT EXISTS (
	id_utilisateur char( 26 ) DEFAULT generate_ulid() PRIMARY KEY,
	login text NOT NULL,
	password text NOT NULL,
	email text NOT NULL UNIQUE,
	est_super_admin boolean DEFAULT FALSE,
	est_developpeur boolean DEFAULT FALSE,
	est_testeur boolean DEFAULT FALSE,
	est_createur boolean DEFAULT FALSE,
	fk_compte char( 26 )  NOT NULL REFERENCES compte ON DELETE DO NOTHING ON UPDATE CASCADE,
	fk_role_compte smallint  NOT NULL REFERENCES role_compte ON DELETE DO NOTHING ON UPDATE CASCADE,
	ts_creation timestamp WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP(3),
	note text NULL,
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL,
	xtra_data jsonb NULL	
);
COMMENT ON utilisateur IS 'Contient les utilisatqeurs. Si un super administrateur se connecte, alors le choix du compte à accéder lui sera proposé dans l''interface. Le choix du compte ''admin'' lui présente un reporting, notification, actions spécifiques.'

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