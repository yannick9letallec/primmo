/*
 * PRIMMO TEMPLATE GENERATION
 * 			STEP 1 : update via a DENO task
 * 			STEP 2 : TODO : track versionning of the db :
 * 				- store parameters in dedicated table
 * 				- a persistant variable ( DB Side )
 * 				- a persistant variable ( system side )
 * 				- git mecanism  ( via a versionning branch ? )
 * 
 * for account specific  creation
 * this file is divided in sections
 * 	1 section per module
 * --- 
 * We make of use and abuse of psql scripting capabilities. Mixing sql / metacommands & eventually shell via the escape mechanism.
 * ---
 * Called via a deno task. Password is handled by .pgpass
 */

/*
 * OPEN QUESTIONS
 * 		Gestion des pièces fusionnées ( studio ) au niveau SGBD ?
 * 		Permettre de catégoriser les types de pièces
 */	


\timing ON
\echo $0
\echo 'Buonggiorno Primmo !'
\echo '>> Création du nouveau template à utiliser lors de la création de BDD pour un compte dédié.'


-- 1 Test existance d'un ancien template
\echo 'TEST : le template existe t-il ? ( primmo_account_template_db )'

select exists ( select * from pg_catalog.pg_database where datname = 'primmo_account_template_db' ) as does_account_template_db_exists
\gset

\if :does_account_template_db_exists 
	\echo 'OUI - Template trouvé ... suppression :'
	ALTER DATABASE primmo_account_template_db IS_TEMPLATE FALSE;
	DROP DATABASE IF EXISTS primmo_account_template_db;
	\echo $?
\else
	-- cas initial - aucun template crée
	\echo 'NON - Aucun template trouvé.'
\endif


/*
 * DB CREATION
 */
CREATE database primmo_account_template_db 
owner primmo_maintenance_user
is_template TRUE
template template0
encoding 'UTF8'
locale_provider 'icu'
icu_locale 'fr_FR'
strategy wal_log
tablespace tblspc_primmo;
COMMENT ON DATABASE primmo_account_template_db IS 'BDD qui sert de base pour les autres. Hébérgées sur le tablespace par défault ( les bdds générées auront leur propre tablespace ). \
Personne ne devrait s''y connecter directement \
Questions ? \
Mettre à jour la bdd générée depuis un template qui a évolué ? ( pour en intéggrer les évolutions ) \
La stratégie WAL_LOG est suffisante, la bdd étant légère';


\c primmo_account_template_db
	
/*
 * EXTENSIONS in templates
 */
CREATE EXTENSION IF NOT EXISTS pgcrypto;
-- CREATE EXTENSION if not exists PLV8;

CREATE SCHEMA IF NOT EXISTS patrimoine;

\echo 'FIN. BYE. I QUIT.'
\timing off
\q

/*
 * PROCEDURES
 */
CREATE FUNCTION generate_ulid()
RETURNS TEXT
AS $$
DECLARE
  -- https://github.com/geckoboard/pgulid/blob/master/pgulid.sql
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

/*
 * MODULE PATRIMOINE
 * TABLES 
*/
CREATE SCHEMA IF NOT EXISTS patrimoine;

\echo 'FIN. BYE. I QUIT.'
\timing off
\q

CREATE TABLE IF NOT EXISTS patrimoine.groupe_patrimonial (
	id_groupe_patrimonial SMALLSERIAL PRIMARY KEY,
	label text NOT NULL,
	ts_creation timestamp WITH time ZONE DEFAULT current_timestamp(3),
	note text NULL,
	xtra_data jsonb NULL
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL,
);
-- no master data // only live data
/*
 */
CREATE TABLE IF NOT EXISTS patrimoine.type_actif (
	id_type_actif SMALLSERIAL PRIMARY KEY,
	label text NOT NULL,
	composable boolean NOT NULL DEFAULT FALSE,
	note text NULL,
	xtra_data jsonb NULL 
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL,
);
COMMENT ON COLUMN patrimoine.type_actif.composable IS 'Si vrai, un actif peut contenir d autres actifs ( colocation, entrepot ... ).';
COMMENT ON COLUMN patrimoine.type_actif.label IS 'Certains types d actifs ont leur équivalents dans la table type_piece ( par ex. l actif chambre contient une pièce chambre.';
INSERT INTO patrimoine.type_actif ( label, composable ) VALUES ( 'Immeuble', TRUE  ), ( 'Colocation Maison', TRUE ), ( 'Colocation Appartement', TRUE ), ( 'Entrepôt', TRUE  ), 
	( 'Maison', FALSE ), ( 'Appartement', FALSE ), ( 'Garage', FALSE ), ( 'Box', FALSE ), ( 'Chambre', FALSE ), ( 'Jardin', TRUE ), ( 'Parcelle', FALSE ), 
	( 'Cave', TRUE ), ( 'Terrain', TRUE ) ;

/*
 */
CREATE TABLE IF NOT EXISTS patrimoine.type_piece (
	id_type_piece SMALLSERIAL PRIMARY KEY,
	label text NOT NULL,
	actif boolean NOT NULL DEFAULT FALSE,
	note text NULL,
	xtra_data jsonb NULL
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL,
);
COMMENT ON COLUMN patrimoine.type_piece.actif IS 'Certains types d actifs ont leur équivalents dans la table type_piece ( par ex. l actif chambre contient une pièce chambre.';
INSERT INTO type_piece ( label, actif ) VALUES ( 'cuisine',  ), ( 'salon',  ), ( 'salle à manger',  ) ,( 'entrée',  ), ( 'cellier',  ),	( 'chambre',  ), 
	( 'salle de bain',  ), ( 'wc',  ), ( 'garage',  ), ( 'local technique',  ), ( 'réserve',  ), ( 'combles',  ), ( 'cave',  ), ( 'véranda',  ), ( 'couloir',  ),
	( 'mezzanine',  ), ( 'surface de vente',  ), ( 'open space',  ), ( 'bulle',  ), ( 'bureau',  ), ( 'cafétaria',  ), ( 'atelier',  );

/*
 */
CREATE TABLE IF NOT EXISTS patrimoine.type_destination (
	id_type_destination SMALLSERIAL PRIMARY KEY,
	label text NOT NULL,
	note text NULL,
	xtra_data jsonb NULL
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL,
);
INSERT INTO patrimoine.type_destination ( label ) VALUES ( 'Location Nue' ), ( 'Location Meublée' ), ( 'Commerce' ), ( 'Bureaux' ), ( 'Air B''n''B' );

/*
 */
CREATE TABLE IF NOT EXISTS patrimoine.type_detention (
	id_type_detention SMALLSERIAL PRIMARY KEY,
	label text NOT NULL,
	note text NULL,
	xtra_data jsonb NULL
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL,
);
INSERT INTO patrimoine.type_detention ( label ) VALUES ( 'Nom Propre' ), ( 'SCI IR' ), ( 'SCI IS' ), ( 'SARL' ), ( 'EURL' ), ( 'SAS' ), ( 'SASU' ), ( 'SA' );

/*
 */
CREATE TABLE IF NOT EXISTS patrimoine.actif (
	id_actif char( 26 ) DEFAULT generate_ulid() PRIMARY KEY,
	fk_id_type_actif smallint NOT NULL REFERENCES patrimoine.type_actif ON DELETE NO ACTION ON UPDATE CASCADE,
	fk_id_groupe_patrimonial SMALLINT NULL REFERENCES patrimoine.groupe_patrimonial ON DELETE NO ACTION ON UPDATE CASCADE,
	fk_destination SMALLINT REFERENCES patrimoine.type_destination ON DELETE NO ACTION ON UPDATE CASCADE,
	fk_detention SMALLINT REFERENCES patrimoine.type_detention ON DELETE NO ACTION ON UPDATE CASCADE,
	label text NOT NULL,
	nb_pieces SMALLINT CHECK ( nb_pieces > 0 ),
	numero_interne SMALLINT NULL DEFAULT NULL,
	surface SMALLINT,
	surface_carrez SMALLINT DEFAULT NULL,
	monopropriete boolean NOT NULL DEFAULT TRUE,
	tantieme SMALLINT NULL, 
	monument_historique boolean NOT NULL DEFAULT TRUE,
	compte_caf_bailleur jsonb NULL, 
	date_achat timestamp WITH time ZONE NULL,
	electricite_PDL text NULL UNIQUE,
	electricite_no_serie text NULL UNIQUE,
	gaz_PDR text NULL UNIQUE,
	eau_no_compteur text,
	actif boolean DEFAULT TRUE,
	note text NULL,
	xtra_data jsonb NULL,
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL,
	CONSTRAINT numero_interne_si_groupe_patrimonial CHECK ( 
		CASE 
			WHEN fk_id_groupe_patrimonial IS NOT NULL
			THEN numero_interne IS NOT NULL
		END
	)
);
COMMENT ON COLUMN patrimoine.actif.numero_interne IS 'NOT NULL seulement si fk_id_groupe_patrimonial NOT NULL.';
COMMENT ON COLUMN patrimoine.actif.acitf IS "Cette colonne indique si le lot est acitf. Permet de distinguer entre une vacance ( le lot est actif et non loué ) et une sortie de location pour travaux par exemple ( le lot est non actif )";

-- RULE : si appartient à un groupe, la date d achat est celle du groupe ?
-- RULE : si type_actif = chambre, alors la pièce est une obligatoirement une chambre

/*
 */
CREATE TABLE IF NOT EXISTS patrimoine.piece_bien (
	fk_id_actif char( 26 ) NOT NULL REFERENCES patrimoine.actif ON DELETE NO ACTION ON UPDATE CASCADE,
	fk_id_type_piece SMALLINT NOT NULL REFERENCES patrimoine.type_piece ON DELETE NO ACTION ON UPDATE CASCADE,
	ordinal SMALLINT NOT NULL CHECK ( ordinal > 0 ),
	surface SMALLINT NOT NULL CHECK ( surface > 0 ),
	volume  SMALLINT NOT NULL CHECK ( volume > 0 ),
	label text NOT NULL,
	porte SMALLINT NOT NULL DEFAULT 1 CHECK ( porte >= 0 ),
	menuiserie SMALLINT NOT NULL DEFAULT 1 CHECK ( menuiserie >= 0 ),
	velux SMALLINT NOT NULL DEFAULT 0 CHECK ( velux >= 0 ),
	note text NULL,
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL,
	xtra_data jsonb NULL,
	CONSTRAINT PK_piece_bien PRIMARY KEY ( fk_id_actif, fk_id_type_piece )
);
-- no master data // only live data

CREATE TABLE IF NOT EXISTS patrimoine.periode_inactivite (
	id_periode_inactivite SMALLSERIAL PRIMARY KEY,
	fk_id_actif SMALLINT NOT NULL REFERENCES patrimoine.actif ON DELETE NO ACTION ON UPDATE CASCADE,
	date_debut timestamp WITH TIME ZONE NOT NULL DEFAULT current_timestamp(3),
	date_fin timestamp WITH TIME ZONE NULL DEFAULT NULL,
	note text NULL,
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL,
	xtra_data jsonb NULL,
);


\timing off
\q
-- no master data // only live data

/* FROM ChatGPT // Complex Check Constraint Exemple
CREATE TABLE library_books (
    book_id serial PRIMARY KEY,
    title VARCHAR(255),
    publication_year INTEGER,
    genre VARCHAR(50),
    copies_available INTEGER,
    total_copies INTEGER,
    CHECK (
        (publication_year >= 1800 AND publication_year <= EXTRACT(YEAR FROM CURRENT_DATE)) AND
        (genre IN ('Fiction', 'Non-Fiction', 'Science Fiction', 'Mystery')) AND
        (copies_available >= 0 AND copies_available <= total_copies) AND
        (
            (genre = 'Science Fiction' AND publication_year >= 1950) OR
            (genre = 'Mystery' AND total_copies >= 10) OR
            (genre IN ('Fiction', 'Non-Fiction'))
        )
    )
);
*/