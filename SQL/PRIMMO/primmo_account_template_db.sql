/*
 * 	USER DATA : No INSERTS
 * 	MASTER DATA : Inserts ..; But very little
 * 
 * IDENTIFIANTS ( PK )
 * 	USER DATA : ULID OK
 * 	MASTER DATA : SERIAL / AUTO INCCREMENT
 * 	> ! dump / imports / copy / backup / restoration ...
 * 
 * 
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
 * 		Gérer de la confidentialité ...
 * 		Interventions sur un actif / groupe physique
 * 		Outils ( = équipements ) ?
 *		Si meublé, inventaire
 *		Prise fibre et référence point de livraison fibre
 * 		Contrat_compteur ( propriétaire, locataire, gestionnaire )
 * 		Location et exclusion de période ( non chevauchement )
 * 		Gerer les date d'entre des locataire et la couverture des périodes des factures
 * 		Gestion des Charges ?
 * 		Permettre de catégoriser les types de pièces ???
 * 		Assurances ? OUI !!!
 * 		Colocation : calendrier des entrées sorties + évènements ouverts + évènements marquants + charges 
 * 		Démembrement ? ( Nom propre & société )
 * 		Comment gérer la transformation d'une pièce. Par exemple une piece en garage ? La destination peut évoluer. 
 * 		RULE : si appartient à un groupe, la date d achat est celle du groupe ? Oui, si groupe physique
 * 		RULE : si type_actif = chambre, alors la pièce est une obligatoirement une chambre
 * 		Roles ... RLS / RLS / RLS
 * 		Versionner les templates ?
 * 		Equipement / Outils : Candidat à l'héritage de table ?
 * 		Références utiles ( encens, produit nettoyage ... )
 * 		Certaines pièces peuvent se transformer en actifs ( dépendance, garage, atelier )
 *
 */	

/* TASKS - DBS
 * 	Verifier les documents à renouveler ( assurances , contrat de maintenance )
 * 	Purger les comptes non validés
 * 	Gérer les notifications ( @, SMS, appli ... multi canal )
 * 	Vérifier qu'on a un seul createur par compte
 */

\timing ON
	\echo '------------------------------------------------------------------------------'
	\echo '------------------------------------------------------------------------------'
	\echo '------------------------------------------------------------------------------'
	\echo '-- DEBUT -- CREATION DU TEMPLATE DE BDD POUR LES COMPTES UTILISATEURS'
	\echo '------------------------------------------------------------------------------'
	\echo '------------------------------------------------------------------------------'
	\echo '------------------------------------------------------------------------------'
	\echo '\n Buonggiorno Primmo ! \n'


-- 1 Test existance d'un ancien template
\echo '\n TEST : le template '' primmo_account_template_db '' existe t-il ? \n'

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


\echo '\n TEMPLATE DB CREATION \n'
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

\echo '\n DB CONNECTION \n'
\c primmo_account_template_db
	
\echo '\n EXTENSIONS CREATION '
\echo 'pgcrypto'
CREATE EXTENSION IF NOT EXISTS pgcrypto;
-- CREATE EXTENSION if not exists PLV8;

\echo '\n PROCEDURES CREATION \n'
\echo '\n generate_ulid() '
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


\echo '\n SHARED OBJECTS CREATION \n'
\echo '\n ( in public schema ) ... \n'

\echo 'TYPE : statut : ( Mr, Mme, Melle )'
CREATE TYPE public.statut_enum AS ENUM ( 'Mr', 'Mme', 'Melle' );

\echo 'TYPE : type voie : ( rue, place, avenue, boulevard, carrefour, impasse, quai )' -- à enrichir
CREATE TYPE public.type_voie_enum AS ENUM ( '', 'rue', 'place', 'avenue', 'boulevard', 'carrefour', 'impasse', 'quai' );

\echo 'TYPE : periodicite : ( jour, semaine, mois, bi-mensuel, trimestre, semestre, année, libre )'
CREATE TYPE public.periodicite_enum AS ENUM ( 'jour', 'semaine', 'mois', 'bi-mensuel', 'trimestre', 'semestre', 'année', 'libre' );

\echo 'TABLE : adresse '
CREATE TABLE IF NOT EXISTS public.adresse (
	id_adresse char( 26 ) NOT NULL DEFAULT generate_ulid() PRIMARY KEY,
	ligne_1 char( 38 ),
	ligne_2 char( 38 ),
	ligne_3 char( 38 ),
	ligne_4 char( 38 ),
	ligne_5 char( 38 ),
	code_postal integer NOT NULL,
	ville text NOT NULL,
	pays text NOT NULL DEFAULT 'France'
	-- TO DO
); 
COMMENT ON TABLE public.adresse IS 'USER DATA. Table utilisée pour toutes les références d''adresse. Dans le respect de la norme AFNOR NF Z 10-011 de mai 1997. https://www.amabis.com/regles-saisie-et-normalisation-adresse-postale';

\echo '\t\t table public.domaine :'
CREATE TABLE IF NOT EXISTS public.domaine (
	id_domaine SMALLSERIAL NOT NULL PRIMARY KEY,
	label text NOT NULL,
	description text NULL,
	note text NULL,
	xtra_data jsonb NULL,
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL
);
COMMENT ON TABLE public.domaine IS 'MASTER DATA. Cette table liste les types de domaines métier de l''application.';
INSERT INTO public.domaine ( label, description ) VALUES ( 'Groupe Physique', '' ), ( 'Groupe Logique', '' ), ( 'Actif', '' ), ( 'Locataire', '' ), ( 'Equipement', '' ), ( 'Bail', '' ), 
( 'Etat des Lieux', '' ), ( 'Inventaire', '' ), ( 'Banette', '' ), ( 'Services', '' ), ( 'Assurances', '' ), ( 'Paiement', '' ), ( 'Autres', '' );


\echo '\t\t public.periodicite :'
CREATE TABLE IF NOT EXISTS public.periodicite (
	id_periodicite integer generated by default as identity primary key,
	label text NOT NULL,
	note text NULL,
	xtra_data jsonb NULL,
	libre_1 text NULL,
	libre_2 text NULL,
	libre_3 text NULL
);
INSERT INTO public.periodicite ( id_periodicite, label ) VALUES ( 1, 'Mensuel' ), ( 2, 'Trimestre' ), ( 3, 'Semestre' ), ( 4, 'Annuel' ), ( 5, '2 ans' ), ( 6, '3 ans' ), ( 7, '4 ans' ), ( 8, '5 ans' ), ( 9, '10 ans' ),
( 10, '20 ans' ),( 11, '50 ans' ), ( 12, '100 ans' ), ( 13, 'Jamais' );
COMMENT ON TABLE public.periodicite IS 'MASTER DATA. Liste différentes periodicitées ( entretient équipement / période facturation / autres ... ) possibles pour un équipement donné';


\echo '\n SCHEMAS ...'
\echo '\t SCHEMA PATRIMOINE :'
-- règles métier internes
--	Groupe Physique : 
--		propriété cumulant plusieurs actifs, voire plusieurs bâtiments ( dans ce cas le groupe physique global se constitue d'autres groupes physiques )
--		peut etre crée avant un actif ( pour pouvoir y ajouter un/des actifs )	
--	les groupes, logiques ou physiques, peuvent se créer uniquement si un actif est crée.
CREATE SCHEMA patrimoine;
	\echo '\n\t TYPES :'
	\echo '\n\t patrimoine.groupe_physique_enum :'
	\echo '\t\t table patrimoine.types_groupe_physique :'
	CREATE TABLE IF NOT EXISTS patrimoine.types_groupe_physique (
		id SMALLSERIAL NOT NULL PRIMARY KEY,
		label text NOT NULL,
		description text NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE patrimoine.types_groupe_physique IS 'MASTER DATA. Cette table liste les types de groupes physiques.';
	INSERT INTO patrimoine.types_groupe_physique ( id, label, description ) VALUES ( 1, 'Immeuble', '' ), ( 2, 'Entrepôt', '' ), ( 3, 'Colocation', '' ), ( 4, 'Grande Cave divisée', '' ), 
	( 5, 'Phalanstère', '' ), ( 6, 'Bâtiment', '' ), ( 7, 'Dépendance', '' ), ( 8, 'Habitat Léger', '' ), ( 9, 'Autre', '' );


	-- garder ?
	CREATE TYPE patrimoine.type_groupe_logique_enum AS ENUM ( 'Lieux', 'Mode détention', 'Mono Propriété', 'Copropriété', 'Type Bail', '', '', '' ); -- à enrichir

	/*
	 * !!! Les groupes logiques peuvent se former automatiquement !!!
	 */
	\echo '\n\t TABLES :'	
	\echo '\t\t groupe_logique :'
	CREATE TABLE IF NOT EXISTS patrimoine.groupe_logique (
		id_groupe_logique char(26) DEFAULT generate_ulid() PRIMARY KEY,
		label text NOT NULL UNIQUE,
		ts_creation timestamp WITH time ZONE DEFAULT current_timestamp(3),
		fk_appartient_a char(26) NULL DEFAULT NULL REFERENCES patrimoine.groupe_logique ON DELETE NO ACTION ON UPDATE CASCADE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE patrimoine.groupe_logique IS 'USER DATA. Permet de grouper les actifs de manière logique ( par ex. pour une localisation, un mode de détention ... ).';

	\echo '\t\t groupe_logique_appartenance_groupes_logiques :'
	CREATE TABLE IF NOT EXISTS patrimoine.groupe_logique_appartenance_groupes_logiques (
		id_groupe_logique char(26) NOT NULL REFERENCES patrimoine.groupe_logique ON DELETE NO ACTION ON UPDATE CASCADE,
		appartient_a char(26) NULL DEFAULT NULL REFERENCES patrimoine.groupe_logique ON DELETE NO ACTION ON UPDATE CASCADE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL,
		CONSTRAINT groupelogique_ne_s_appartient_pas CHECK ( 
			id_groupe_logique != appartient_a
		)
	);
	COMMENT ON TABLE patrimoine.groupe_logique_appartenance_groupes_logiques IS 'USER DATA. Permet de définir des appartenances entre groupes logiques. Un groupe logique peuta appartenir à un ou plusieurs groupes logiques.';
	/* 
	 * données partageables entre un bien et un groupe patrimonial physique :
	 * 		adresse
	 * 		cadastre
	 * 		type_detention
	 * 		document ( promesse vente, compromis, hypothèque, assurance PNO ....
	 */

	\echo '\t\t groupe_physique :'
	CREATE TABLE IF NOT EXISTS patrimoine.groupe_physique (
		id_groupe_physique char(26) DEFAULT generate_ulid() NOT NULL PRIMARY KEY,
		fk_type_groupe_physique SMALLINT NOT NULL DEFAULT 1 REFERENCES patrimoine.types_groupe_physique ON DELETE NO ACTION ON UPDATE CASCADE,
		label text NOT NULL UNIQUE,
		fk_appartient_a char(26) NULL DEFAULT NULL REFERENCES patrimoine.groupe_physique ON DELETE NO ACTION ON UPDATE CASCADE,
		fk_adresse char(26) NULL DEFAULT NULL REFERENCES public.adresse ON DELETE NO ACTION ON UPDATE CASCADE,
		documents text[] NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL,
		CONSTRAINT groupephysique_ne_s_appartient_pas CHECK ( 
			fk_appartient_a != id_groupe_physique
		)
	);
	COMMENT ON TABLE patrimoine.groupe_physique IS 'USER DATA. Permet de définir des groupes tangibles d''actifs( Immeuble, Phalanstère, Colocation ... ). Certains groupes ( colocations ) peuvent appartenir à un autre groupe ( immeuble ), qui peuvent à leur tour appartenir à un autre groupe ( Ensemble Immobilier ou Phalanstère ).x²';
	COMMENT ON COLUMN patrimoine.groupe_physique.fk_appartient_a IS 'FK Récursive. Permet de préciser qu''un groupe physique appartient à un ( et un seul ) autre groupe physique.';

	\echo '\t\t groupe_physique_appartenance_groupes_logiques :'
	CREATE TABLE IF NOT EXISTS patrimoine.groupe_physique_appartenance_groupes_logiques (
		fk_groupe_physique char(26) NOT NULL REFERENCES patrimoine.groupe_physique ON DELETE NO ACTION ON UPDATE CASCADE,
		fk_groupe_logique char(26) NULL DEFAULT NULL REFERENCES patrimoine.groupe_logique ON DELETE NO ACTION ON UPDATE CASCADE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL,
		CONSTRAINT groupelogique_ne_s_appartient_pas CHECK ( 
			fk_groupe_logique != fk_appartient_a
		)
	);
	COMMENT ON TABLE patrimoine.groupe_logique_appartenance_groupes_logiques IS 'USER DATA. Permet de définir les appartenances d''un groupe physique au sein de plusieurs groupes logiques. 
	Un groupe physique peut appartenir à un ou plusieurs groupes logiques.';
	

	\echo '\t\t type_actif :'
	CREATE TABLE IF NOT EXISTS patrimoine.types_actif (
		id_type_actif SMALLSERIAL PRIMARY KEY,
		label text NOT NULL,
		composable boolean NOT NULL DEFAULT FALSE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE patrimoine.types_actif IS 'MASTER DATA. Définit le type d''actif. Un actif est un centre de profit? Quelque chose qui génère de la valeur.';
	COMMENT ON COLUMN patrimoine.types_actif.label IS 'Certains types d actifs ont leur équivalents dans la table type_piece ( par ex. l actif chambre contient une pièce chambre.';
	COMMENT ON COLUMN patrimoine.types_actif.composable IS 'Indique si l''actif est composable ( principalement pour une exploitation en colocation ).';
	INSERT INTO patrimoine.types_actif ( id_type_actif, label, composable ) VALUES ( 1, 'Entrepôt', TRUE  ), ( 2, 'Maison', TRUE ), ( 3, 'Appartement', TRUE ), 
		( 4, 'Garage', FALSE ), ( 5, 'Box', FALSE ), ( 6, 'Chambre', FALSE ), ( 7 ,'Jardin', TRUE ), ( 8, 'Parcelle', FALSE ), ( 9, 'Cave', TRUE ), ( 10, 'Terrain', TRUE );
		
	
	\echo '\t\t type_piece :'
	CREATE TABLE IF NOT EXISTS patrimoine.types_piece (
		id_types_piece SMALLSERIAL PRIMARY KEY,
		label text NOT NULL,
		est_actif boolean NOT NULL DEFAULT FALSE,
		est_commun boolean NOT NULL DEFAULT FALSE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE patrimoine.types_piece IS 'MASTER DATA. Utile pour les état de lieux, les inventaires ... Par ailleurs certaines pièces peuvent se confondre avec un actif ( chambre en colocation )';
	COMMENT ON COLUMN patrimoine.types_piece.est_actif IS 'Certains types d actifs ont leur équivalents dans la table type_piece ( par ex. l actif chambre contient une pièce chambre.';
	COMMENT ON COLUMN patrimoine.types_piece.est_commun IS 'Certaines pièces sont réservées au commun ( cuisine dans colocation, couloir/entrée dans immeuble )..';
	INSERT INTO patrimoine.types_piece ( label, est_actif ) VALUES ( 'cuisine', FALSE ), ( 'cuisine + pièce(s) ( chambre, salon, salle à manger ... )', FALSE ), ( 'salon', FALSE ), 
	( 'salle à manger', FALSE ) , ( 'entrée', FALSE ), ( 'cellier', FALSE ), ( 'chambre', TRUE ), ( 'chambre et dressing', TRUE ), ( 'salle de bain', FALSE ), ( 'wc', FALSE ), ( 'salle de bain + wc', FALSE ), 
		( 'garage', TRUE ), ( 'garage & local technique', FALSE ), ( 'local technique', FALSE ), ( 'réserve', FALSE ), ( 'combles', TRUE ), ( 'cave', TRUE ), ( 'véranda', FALSE ),
		( 'mezzanine', FALSE ), ( 'surface de vente', TRUE ), ( 'escalier', FALSE ), ( 'couloir', FALSE ), ( 'open space', TRUE ), ( 'bulle', TRUE ), ( 'bureau', TRUE ), ( 'salle de jeux', FALSE ), 
		( 'cafétaria', FALSE ), ( 'atelier', TRUE ), ( 'dépendance', TRUE ), ( 'buanderie', FALSE ), ( 'salle piscine', FALSE ), ( 'salle sport', FALSE ), ( 'salle de jeux', FALSE ) ( 'Cinéma', FALSE );;

	
	\echo '\t\t type_destination :'
	CREATE TABLE IF NOT EXISTS patrimoine.type_exploitation (
		id_type_exploitation SMALLSERIAL PRIMARY KEY,
		label text NOT NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE patrimoine.type_exploitation IS 'MASTER DATA. Le type de bail / mode d''exploitation utilisé pour un bail.'; 
	INSERT INTO patrimoine.type_exploitation ( label ) VALUES ( 'Bail Location Nue' ), ( 'Bail Location Meublée' ), ( 'Bail Commercial' ), 
	( 'Location Courte Durée' ), ( 'Bail Mobilité' ), ( 'Bail 1948' ), ( 'Bail Pinel' ); -- baux conventionnés


	\echo '\t\t type_detention :'
	CREATE TABLE IF NOT EXISTS patrimoine.type_detention (
		id_type_detention SMALLSERIAL PRIMARY KEY,
		label text NOT NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE patrimoine.type_detention IS 'MASTER DATA. Définit les différents modes de détention possibles d''un bien'; 
	INSERT INTO patrimoine.type_detention ( label ) VALUES ( 'Nom Propre' ), ( 'SCI IR' ), ( 'SCI IS' ), ( 'SARL' ), ( 'EURL' ), ( 'SAS' ), ( 'SASU' ), ( 'SA' ), ( 'SC' ), ( 'SCP' );


	\echo '\t\t actif :'
	
	CREATE TABLE IF NOT EXISTS patrimoine.actif (
		id_actif char( 26 ) DEFAULT generate_ulid() PRIMARY KEY,
		label text NOT NULL,
		fk_type_actif SMALLINT NOT NULL REFERENCES patrimoine.types_actif ON DELETE NO ACTION ON UPDATE CASCADE,
		fk_groupe_physique char(26) NULL DEFAULT NULL REFERENCES patrimoine.groupe_physique ON DELETE SET NULL ON UPDATE CASCADE,
		numero_interne text NULL DEFAULT NULL,
		adresse char(26) NULL DEFAULT NULL REFERENCES public.adresse ON DELETE NO ACTION ON UPDATE CASCADE,
		surface SMALLINT NULL DEFAULT NULL,
		surface_carrez SMALLINT NULL DEFAULT NULL,
		est_disponible BOOLEAN NOT NULL DEFAULT TRUE,
		est_en_demembrement BOOLEAN NOT NULL DEFAULT FALSE, -- ? Quel TYPE de démembrement
		est_copropriete BOOLEAN NOT NULL DEFAULT FALSE,
		est_monument_historique BOOLEAN NOT NULL DEFAULT FALSE,
		a_permis_de_louer BOOLEAN NOT NULL DEFAULT FALSE,
		compte_caf_bailleur jsonb NULL DEFAULT NULL, 
		ts_date_achat TIMESTAMP WITH TIME ZONE NULL DEFAULT NULL,
		reference_cadastrale text[] NULL, -- array ? CHECK IF appartient à un groupe physique qui dispose déjà de parcelles cadastrale
		numero_fiscal text NULL DEFAULT NULL,
		documents text[] NULL DEFAULT NULL,
		note text NULL DEFAULT NULL,
		xtra_data jsonb NULL DEFAULT NULL,
		libre_1 text NULL DEFAULT NULL,
		libre_2 text NULL DEFAULT NULL,
		libre_3 text NULL DEFAULT NULL,
		CONSTRAINT numero_interne_si_groupe_physique CHECK ( 
			CASE 
				WHEN fk_groupe_physique IS NOT NULL
				THEN numero_interne IS NOT NULL
			END
		),
		CONSTRAINT adresse_si_groupe_physique_null CHECK ( 
			CASE 
				WHEN fk_groupe_physique IS NOT NULL
				THEN adresse IS NULL
			END
		)
	);
	COMMENT ON TABLE patrimoine.actif IS 'USER DATA. Permet à un utilisateur de éfinir un actif.';
	COMMENT ON COLUMN patrimoine.actif.numero_interne IS 'NOT NULL seulement si fk_id_groupe_physique NOT NULL.';
	-- COMMENT ON COLUMN patrimoine.actif.acitf IS 'Cette colonne indique si le lot est actif. Permet de distinguer entre une vacance ( le lot est actif et non loué ) et une sortie de location pour travaux par exemple ( le lot est non actif )';

	-- TRIGGER sur INSERT on Actif
	-- si groupe physique, proposer une numérotation par défaut
	-- autrement dit, proposer une numérotation interne par défaut

	\echo '\t\t map_type_detention_actif :'
	CREATE TABLE IF NOT EXISTS patrimoine.map_type_exploitation_actif (
		id_type_exploitation SMALLSERIAL NOT NULL REFERENCES patrimoine.type_exploitation ON DELETE NO ACTION ON UPDATE CASCADE,
		id_actif char( 26 ) NOT NULL REFERENCES patrimoine.actif ON DELETE NO ACTION ON UPDATE CASCADE, 
		ts_date_debut TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT current_timestamp(3),
		ts_date_fin TIMESTAMP WITH TIME ZONE NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL,
		CONSTRAINT pk_map_type_detention_actif PRIMARY KEY( id_type_exploitation, id_actif )
	);
	COMMENT ON TABLE patrimoine.map_type_exploitation_actif IS 'MAPPING DATA. Actif / Mode d''exploitation d''un bien.( Bail Nu ou meublé par ex. ).'; 

	 
	\echo '\t\t map_type_destination_actif :'
	CREATE TABLE IF NOT EXISTS patrimoine.map_type_detention_actif (
		id_type_detention SMALLSERIAL NOT NULL REFERENCES patrimoine.type_detention ON DELETE NO ACTION ON UPDATE CASCADE,
		id_actif char( 26 ) NOT NULL REFERENCES patrimoine.actif ON DELETE NO ACTION ON UPDATE CASCADE, 
		ts_date_debut TIMESTAMP WITH TIME ZONE NULL DEFAULT current_timestamp(3),
		ts_date_fin TIMESTAMP WITH TIME ZONE NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL,
		CONSTRAINT pk_map_type_detention_actif PRIMARY KEY( id_type_detention, id_actif )
	);
	COMMENT ON TABLE patrimoine.map_type_detention_actif IS 'MAPPING DATA. Actif / Type de detention. Permet de suivre des évolutions quand à la destination d''un bien qui peut passer de nom propre à SCI par ex.';


	\echo '\t\t statut :'
	CREATE TABLE IF NOT EXISTS patrimoine.types_statut (
		id_types_statut char( 26 ) DEFAULT generate_ulid() PRIMARY KEY,
		label text NOT NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE patrimoine.types_statut IS 'MASTER DATA. Définit les différents status d''un bien. Attention, les périodes sont cumulables. Un bien peut être loué et pour autant générer des travaux pendant 15jours par ex.'; 
	INSERT INTO patrimoine.types_statut ( id_type_detention, label ) VALUES ( 1, 'Travaux' ), ( 2, 'Vacance Locative' ), ( 3, 'Location' ), ( 4, 'Squat' ), ( 5, 'Occupé Titre Personnel' ), 
	( 6, 'Mis à disposition Gracieuse' ), ( 7, 'Saisie Judiciaire' ), ( 8, 'Succession en cours' ), ( 9, 'Arreté de péril' ), ( 10, '' );
	

	\echo '\t\t activite_actif :'
	CREATE TABLE IF NOT EXISTS patrimoine.statut_actif_periode (
		id_statut_actif_periode char( 26 ) DEFAULT generate_ulid() PRIMARY KEY,
		fk_actif char( 26 ) NOT NULL REFERENCES patrimoine.actif ON DELETE NO ACTION ON UPDATE CASCADE,
		fk_type_statut  NOT NULL REFERENCES patrimoine.types_statut ON DELETE NO ACTION ON UPDATE CASCADE,
		ts_debut_periode TIMESTAMP WITH TIME ZONE NOT NULL,
		ts_fin_periode TIMESTAMP WITH TIME ZONE NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE patrimoine.statut_actif_periode IS 'USER DATA. Permet à un utilisateur de définir un statut sur un actif ( location, travaux ... ).';


	\echo '\t\t bien_groupes_logique :'
	CREATE TABLE IF NOT EXISTS patrimoine.map_groupe_logique_actifs (
		fk_id_groupe_logique char(26) NULL REFERENCES patrimoine.groupe_logique ON DELETE NO ACTION ON UPDATE CASCADE,
		fk_id_actif char(26) NULL REFERENCES patrimoine.actif ON DELETE NO ACTION ON UPDATE CASCADE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE patrimoine.map_groupe_logique_actifs IS 'USER DATA. Permet de lier un groupe logique à des actifs. Un groupe logique pouvant appartenir à un autre groupe logique, un actif ne peut appartenir qu''à un des groupes de la hiérarchie.';
		

	\echo '\t\t piece_bien :'
	CREATE TABLE IF NOT EXISTS patrimoine.map_actif_pieces (
		fk_id_actif char( 26 ) NOT NULL REFERENCES patrimoine.actif ON DELETE NO ACTION ON UPDATE CASCADE,
		fk_id_groupe_logique char( 26 ) NOT NULL REFERENCES patrimoine.groupe_logique ON DELETE NO ACTION ON UPDATE CASCADE,
		fk_id_type_piece SMALLINT NOT NULL REFERENCES patrimoine.types_piece ON DELETE NO ACTION ON UPDATE CASCADE,
		ordinal SMALLINT NOT NULL CHECK ( ordinal > 0 ),
		surface SMALLINT NOT NULL CHECK ( surface > 0 ),
		volume  SMALLINT NOT NULL CHECK ( volume > 0 ),
		label text NOT NULL,
		porte SMALLINT NOT NULL DEFAULT 1 CHECK ( porte >= 0 ),
		menuiserie SMALLINT NOT NULL DEFAULT 1 CHECK ( menuiserie >= 0 ),
		velux SMALLINT NOT NULL DEFAULT 0 CHECK ( velux >= 0 ),
--		est_commun BOOLEAN NOT NULL DEFAULT FALSE,
		note text NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL,
		xtra_data jsonb NULL,
		CONSTRAINT PK_piece_actif PRIMARY KEY ( fk_id_actif, fk_id_type_piece, fk_id_groupe_logique )
	);
	COMMENT ON TABLE patrimoine.map_actif_pieces IS 'USER DATA. Permet à un utilisateur d''associer une pièce à un actif ( et un espace commun à un groupe physique ).';
	-- c'est cette table qui sert de référence pour l'état des lieux ?

	\echo '\t\t type: patrimoine.type_compteur_enum :'
	CREATE TYPE patrimoine.type_compteur_enum AS ENUM( 'eau' , 'éléctricité', 'gaz' );
	\echo '\t\t type: patrimoine.type_reference_enum :'
	CREATE TYPE patrimoine.type_reference_enum AS ENUM( 'PDL ( Point de Livraison )' , 'PDR ( Point de Raccordement )', 'Index ( eau )' );

	-- sous divisionnaire
	\echo '\t\t table patrimoine.compteur :'
	CREATE TABLE IF NOT EXISTS patrimoine.compteur (
		id_compteur char( 26 ) DEFAULT generate_ulid() NOT NULL PRIMARY KEY,
		fk_actif char(26) DEFAULT NULL REFERENCES patrimoine.actif( id_actif ) ON DELETE RESTRICT ON UPDATE CASCADE NULL,
		fk_groupe_physique char(26) DEFAULT NULL REFERENCES patrimoine.groupe_physique( id_groupe_physique ) ON DELETE RESTRICT ON UPDATE CASCADE NULL,
		type_compteur patrimoine.type_compteur_enum NOT NULL,
		numero_serie text NULL, -- NULL si divisionnaire
		type_reference patrimoine.type_reference_enum NOT NULL,
		reference_compteur text NOT NULL,
		fk_compteur_principal char(26) DEFAULT NULL REFERENCES patrimoine.compteur( id_compteur ) ON DELETE NO ACTION ON UPDATE CASCADE, -- CHECK référence obligatoire si divisionnaire / recursif ( la chaîne de compteur divisionnaire est illimitée )
		divisionnaire BOOLEAN DEFAULT FALSE, -- ne dépend pas directement d'un abonnement. Mais dépend bien d'un principal
		est_accessible_par_le_locataire BOOLEAN DEFAULT FALSE,
		note text NULL,
		a_documents BOOLEAN NOT NULL DEFAULT FALSE, -- photos / rcelevés / 
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL,
		CONSTRAINT soit_actif_soit_groupe_physique CHECK (
			CASE
				WHEN fk_actif IS NOT NULL 
				THEN fk_groupe_physique IS NULL
				WHEN fk_groupe_physique IS NOT NULL 
				THEN fk_actif IS NULL
			END
		) 
	);
	COMMENT ON TABLE patrimoine.compteur IS 'USER DATA. Cette table enregistre les compteurs ( eau, edf, gaz ).'; 

	\echo '\t\t table se.releve_compteur :'
	CREATE TABLE IF NOT EXISTS patrimoine.releve_compteur (
		id_releve SERIAL NOT NULL PRIMARY KEY,
		id_compteur SERIAL REFERENCES patrimoine.compteur ( id_compteur ) ON DELETE NO ACTION ON CASCADE UPDATE,
		ts_date_releve timestamp WITH time ZONE NOT NULL DEFAULT current_timestamp(3),
		valeur_releve text NOT NULL,
		document text[] NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	); 	

	-- judicieux ?
	/*
	\echo '\t\t table patrimoine.factures_compteur :'
	CREATE TABLE IF NOT EXISTS patrimoine.factures_compteur (
		id_facture char( 26 ) DEFAULT generate_ulid() NOT NULL PRIMARY KEY,
		fk_id_compteur char(26) REFERENCES patrimoine.compteur ( id_compteur ) ON DELETE NO ACTION ON UPDATE CASCADE,
		ts_date_debut timestamp WITH time ZONE NOT NULL DEFAULT current_timestamp(3),
		ts_date_fin timestamp WITH time ZONE NOT NULL DEFAULT current_timestamp(3),
		montant_facture REAL NOT NULL,
		a_documents BOOLEAN NOT NULL DEFAULT FALSE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	); 	
	COMMENT ON TABLE patrimoine.factures_compteur IS 'USER DATA. Cette table enregistre les factures liées aux différents compteurs ( eau, edf, gaz ). Elle sert pour le calcul des charges notament. +fiscalité et comptabilité à venir.';
	*/

	\echo '\t\t table equipement.association_compteur_bien :'
	CREATE TABLE IF NOT EXISTS patrimoine.map_compteur_bien( 
		fk_id_compteur char(26) REFERENCES patrimoine.compteur ( id_compteur ) ON DELETE NO ACTION ON UPDATE CASCADE,
		fk_id_actif char( 26 ) NOT NULL REFERENCES patrimoine.actif ON DELETE NO ACTION ON UPDATE CASCADE, -- may be an actif WITHOUT contract ( cas d'un compteur divisionnaire ), ou avec contrat
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL,
		PRIMARY KEY ( fk_id_compteur, fk_id_actif ) 
	);
	COMMENT ON TABLE patrimoine.map_compteur_bien IS 'USER DATA. Cette table lie un bien / actif et un compteur.';


-- lie entre un bien, un locataite et un état des lieux
-- à quel point un inventaire dépend de l'état des lieux
-- ?????
\echo '\t SCHEMA INVENTAIRE :'
CREATE SCHEMA inventaire;


\echo '\t SCHEMA EQUIPEMENT ):'
CREATE SCHEMA equipement;
	/* A intégrer librement puis à associer. Un équipement pouvant appartenir à un lot/immeuble et concerner une partie seulement des actifs de ce lot, ou aucun. */
	COMMENT ON SCHEMA equipement IS 'Services et Equipements. Contient les équipements constitutifs d''un logement mais aussi d''un immuble, lot ... On pourra donc les insérer librement et/ou les associer à un bien, voire n groupe logique';

	\echo '\t\t equipement.etat_equipement :'
	CREATE TABLE IF NOT EXISTS equipement.etat_equipement (
		id_etat integer generated by default as identity primary key,
		label text NOT NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	INSERT INTO equipement.etat_equipement ( label ) VALUES ( 'Neuf' ), ( 'Très Bon Etat' ), ( 'Bon Etat' ), ( 'Etat d''usage' ), ( 'Dégradé' ), ( 'Vétuste' ), ( 'A remplacer' ), ( 'Hors Service' );
	COMMENT ON TABLE equipement.etat_equipement IS 'MASTER DATA. Liste les états possibles d''un équipement';

	\echo '\t\t table equipement.categorie_equipement :'
	CREATE TABLE IF NOT EXISTS equipement.categories_equipement (
		id_categorie integer generated by default as identity primary key,
		label text NOT NULL,
		description text NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE equipement.categories_equipement IS 'MASTER DATA. Cette table liste les catégories servant à classer les équipements.';
	INSERT INTO equipement.categories_equipement ( id_categorie, label, description ) VALUES ( 1, 'Meubles', '' ), ( 2, 'Outillage', '' ), ( 3, 'Eléctroménager', '' ),
	( 4, 'Confort', 'Concerne le chauffe-eau, les radiateurs, une VMC  ...' ), ( 5, 'Huisserie', 'Portes / Fenêtres / Velux ... ' ), ( 6, 'Hygiène', 'WC, éviers, douche ...' ), 
	( 7, 'Sol', 'Parquet, Sous Couche ...' ), ( 8, 'Mur', 'Papier peint / Sous Couche / Toile Verre / Peinture ...' ), ( 9, 'Luxe', 'Sauna / Hammam / Jacuzzy, Fauteuil Massant, Piscine ...' ), 
	( 10, 'Autres', '' ), ( 11, 'Toiture', 'Couverture / Charpente' ), ( 12, 'Sécurité', 'Alarme, détecteur incendie, Extincteur ...' ), 
	( 13, 'Domotique', 'Caméra, Détecteur présence, objets Connectés ...' ), ( 14, 'Electricité', 'Tableau, disjoncteur ...' ), ( 15, 'Plomberie', '' );

	\echo '\t\t table equipement.equipement :'
	CREATE TABLE IF NOT EXISTS equipement.equipement (
		id_equipement char( 26 ) DEFAULT generate_ulid() NOT NULL PRIMARY KEY,
		fk_categorie_equipement integer NULL REFERENCES equipement.categories_equipement ON DELETE SET NULL ON UPDATE CASCADE DEFAULT NULL, 
		fk_periodicite integer NULL REFERENCES public.periodicite ON DELETE SET NULL ON UPDATE CASCADE DEFAULT NULL,
		label text NOT NULL,
		vendu_par text NULL DEFAULT NULL,
		site_web_vendeur text DEFAULT NULL,
		marque text NULL DEFAULT NULL,
		reference text NULL DEFAULT NULL,
		numero_serie text NULL DEFAULT NULL,
		page_web_produit text DEFAULT NULL,
		page_web_vendeur text DEFAULT NULL,
		prix_achat REAL NULL DEFAULT NULL,
		date_achat timestamp WITH time ZONE NULL DEFAULT NULL,
		date_mise_en_service timestamp WITH time ZONE NULL DEFAULT NULL,
		-- a_documents BOOLEAN NOT NULL DEFAULT FALSE,
		est_neuf boolean NOT NULL DEFAULT FALSE, 
		est_entretient_obligatoire BOOLEAN DEFAULT FALSE,
		est_disponible BOOLEAN DEFAULT FALSE, -- dans ce cas, association specifique ?
		note text NULL DEFAULT NULL,
		xtra_data jsonb NULL DEFAULT NULL,
		libre_1 text NULL DEFAULT NULL,
		libre_2 text NULL DEFAULT NULL,
		libre_3 text NULL DEFAULT NULL,
		CONSTRAINT equipement_verifier_dates CHECK (
			CASE
				WHEN date_achat IS NOT NULL  AND date_mise_en_service IS NOT NULL
				THEN date_mise_en_service >= date_achat
			END
		)
	);
	COMMENT ON TABLE equipement.equipement IS 'USER DATA. Cette table répertorie les équipements matériels du parc/patrimoine immobilier. Equipements qui pourrons, ou pas, faire partie d''un inventaire.';
	CREATE TRIGGER trigger_has_document
	BEFORE INSERT OR UPDATE ON equipement.equipement
	FOR EACH ROW EXECUTE FUNCTION has_document();

	\echo '\t\t table equipement.suivi_equipement_etat :'
	CREATE TABLE IF NOT EXISTS equipement.suivi_equipement_etat (
		id_suivi char( 26 ) DEFAULT generate_ulid() NOT NULL PRIMARY KEY,
		fk_id_equipement char( 26 ) NOT NULL REFERENCES equipement.equipement ON DELETE NO ACTION ON UPDATE CASCADE,
		fk_etat_equipement integer NOT NULL REFERENCES equipement.etat_equipement ON DELETE NO ACTION ON UPDATE CASCADE DEFAULT 1,
		date_observation timestamp WITH time ZONE NOT NULL DEFAULT now(),
		a_documents BOOLEAN NOT NULL DEFAULT FALSE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE equipement.suivi_equipement_etat IS 'MAPPING DATA. Equipement / Etat. Permet de suivre l''état d''un équipement.';

	\echo '\t\t table equipement.entretient :'
	CREATE TABLE equipement.entretient (
		id_entretient char( 26 ) DEFAULT generate_ulid() NOT NULL PRIMARY KEY,
		label text NOT NULL,
		fk_id_equipement char(26) NOT NULL REFERENCES equipement.equipement ( id_equipement ) ON DELETE NO ACTION ON UPDATE CASCADE,
		ts_date_entretient timestamp WITH time ZONE NOT NULL,
		est_entretient_professionnel BOOLEAN DEFAULT FALSE,
		a_documents BOOLEAN NOT NULL DEFAULT FALSE, --  notice utilisation, média ( photos / vidéos ), factures )
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE equipement.entretient IS 'USER DATA. Cette table liste les entretients apportés au matériel.';
	
	\echo '\t\t table equipement.map_equipement_appartenance :'
	CREATE TABLE IF NOT EXISTS equipement.map_equipement_appartenance (
		fk_id_equipement char( 26 ) NOT NULL REFERENCES equipement.equipement ON DELETE CASCADE ON UPDATE CASCADE,
		fk_id_appartient_a char( 26 ) NOT NULL,
		fk_id_appartient_a_hint text NOT NULL CHECK ( fk_id_appartient_a_hint IN ( 'patrimoine.actif', 'patrimone.groupe_physique' ) ) DEFAULT 'patrimoine.actif',
		ts_date_debut timestamp WITH time ZONE NOT NULL DEFAULT now(),
		ts_date_fin timestamp WITH time ZONE NULL,
		a_documents BOOLEAN NOT NULL DEFAULT FALSE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL,
		CONSTRAINT pk_map_equipement_appartenance PRIMARY KEY ( fk_id_equipement, fk_id_appartient_a )
	);
	COMMENT ON TABLE equipement.map_equipement_actif IS 'MAPPING DATA. Equipement / Actif. Lie les équipements aux actifs.';

	\echo '\t\t table equipement.inventaire :'
	CREATE TABLE IF NOT EXISTS equipement.inventaire (
		id_inventaire char( 26 ) DEFAULT generate_ulid() NOT NULL PRIMARY KEY,
		fk_id_actif char( 26 ) NOT NULL REFERENCES patrimoine.actif ( id_actif ) ON DELETE NO ACTION ON UPDATE CASCADE,
		ts_date_inventaire timestamp WITH time ZONE NOT NULL,
		label text NOT NULL,
		a_documents BOOLEAN NOT NULL DEFAULT FALSE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE equipement.entretient IS 'USER DATA. Cette table répertorie les inventaires effectués.';
 
	\echo '\t\t table equipement.lignes_inventaire :'
	CREATE TABLE IF NOT EXISTS equipement.lignes_inventaire (
		fk_id_inventaire char( 26 ) DEFAULT generate_ulid() NOT NULL REFERENCES equipement.inventaire( id_inventaire ) ON DELETE NO ACTION ON UPDATE CASCADE,
		fk_id_equipement char(26) NOT NULL REFERENCES equipement.equipement( id_equipement ) ON DELETE NO ACTION ON UPDATE CASCADE,
		etat_equipement equipement.etat_equipement_enum NOT NULL,
		quantite INT NOT NULL DEFAULT 1,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL,
		CONSTRAINT PK_lignes_inventaire PRIMARY KEY ( fk_id_inventaire, fk_id_equipement )
	);
	COMMENT ON TABLE equipement.lignes_inventaire IS 'USER DATA. Cette table lie une location via un bail meublé, un actif ( logement ) et du matériel.';


\echo '\t SCHEMA SERVICES :'
CREATE SCHEMA service;

	\echo '\t\t type: service.type_service_enum  :'
	CREATE TYPE service.type_service_enum AS ENUM( 'Eau', 'Eléctricité', 'Gaz', 'Internet', 'Assurance' );

	-- grouper les abonnements avec des services virtuels / physique ...
	-- reseau physique
	\echo '\t\t table service.service :'
	CREATE TABLE IF NOT EXISTS service.service ( -- eau / elec / gaz  ... )
		id_service char( 26 ) DEFAULT generate_ulid() NOT NULL PRIMARY KEY,
		fk_compteur_associe char(26) REFERENCES patrimoine.compteur( id_compteur ) ON DELETE RESTRICT ON UPDATE CASCADE NULL DEFAULT NULL, -- NOT NULL si type_abonneent != internet
		type_service service.type_service_enum NOT NULL,
		label text NOT NULL,
		numero_client text NULL,
		numero_contrat text NOT NULL,
		fournisseur text NOT NULL,
		est_periodique BOOLEAN DEFAULT FALSE,
		fk_periodicite char(26) REFERENCES public.periodicite( id_periodicite ) ON DELETE RESTRICT ON UPDATE CASCADE NULL DEFAULT NULL,
		date_debut timestamp WITH time ZONE NOT NULL,
		a_documents BOOLEAN NOT NULL DEFAULT FALSE, -- contrat, factures ...
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE service.service IS 'USER DATA. Cette table enregistre les abonnements.';


	
\echo '\t SCHEMA LOCATAIRE :'
CREATE SCHEMA location;
	\echo '\t\t ENUM type charge :'
	CREATE TYPE location.type_charge AS ENUM( 'Provision', 'Forfait' );

	\echo '\t\t ENUM location.traitement_arrhes_reservation :'
	CREATE TYPE location.traitement_arrhes_reservation_enum AS ENUM ( 'Remboursé', 'Conservé', 'Déduit' );

	\echo '\t\t ENUM location.origine_paiement_enum :'
	CREATE TYPE location.origine_paiement_enum AS ENUM ( 'Locataire', 'Bailleur', 'Tiers' );

	\echo '\t\t table location.locataire_situation_pro :'
	
	CREATE TABLE IF NOT EXISTS location.locataire_situation_pro (
		id_locataire_situation_pro SMALLSERIAL NOT NULL PRIMARY KEY,
		label text NOT NULL,
		description text NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE location.locataire_situation_pro IS 'MASTER DATA. Cette table liste les types de locataires.';
	INSERT INTO location.locataire_situation_pro ( label, description ) VALUES ( 'Etudiant', '' ), ( 'Actif', '' ), ( 'Chômage', '' ), ( 'Indépendant', '' ), ( 'Retraité', '' ), ( 'RSA', '' ), ( 'Adulte Handicapé', '' );


	\echo '\t\t table location.statut_locataire :'
	
	CREATE TABLE IF NOT EXISTS location.locataire_statut_interne (
		id_locataire_statut_interne SMALLSERIAL NOT NULL PRIMARY KEY,
		label text NOT NULL,
		description text NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE location.locataire_statut_interne IS 'MASTER DATA. Cette table liste les statuts possibles d''un locataire, au cours de son cycle de vie.';
	INSERT INTO location.locataire_statut_interne ( label, description ) VALUES ( 'Ouverture Dossier', '' ), ( 'Réservataire', '' ), ( 'Actif', '' ), ( 'Litige', '.' ), 
	( 'Passif', '' );

	\echo '\t\t table location.locataire :'
	
	CREATE TABLE IF NOT EXISTS location.locataire (
		id_locataire char( 26 ) NOT NULL DEFAULT generate_ulid() PRIMARY KEY,
		fk_locataire_situation_pro SMALLSERIAL NOT NULL REFERENCES location.locataire_situation_pro ON DELETE NO ACTION ON UPDATE CASCADE, 
		fk_locataire_statut_interne SMALLSERIAL NOT NULL REFERENCES location.locataire_statut_interne ON DELETE NO ACTION ON UPDATE CASCADE,
		nom text NOT NULL,
		prenom text NOT NULL,
		date_naissance TIMESTAMP WITH TIME ZONE NULL,
		visa_visale text NULL DEFAULT NULL,
		identifiant_caf text NULL DEFAULT NULL,
		a_tutelle BOOLEAN DEFAULT FALSE,
		a_curatelle BOOLEAN DEFAULT FALSE,
		a_caution_personnelle BOOLEAN DEFAULT FALSE,
		est_reservataire BOOLEAN DEFAULT FALSE,
		montant_reservation float NULL DEFAULT NULL,
		date_reservation TIMESTAMP WITH TIME ZONE NULL DEFAULT NULL,
		duree_reservation SMALLINT NULL,
		actif_cible char(26) NULL,
		label text NULL DEFAULT NULL,
		description text NULL DEFAULT NULL,
		note text NULL DEFAULT NULL,
		xtra_data jsonb NULL DEFAULT NULL,
		libre_1 text NULL DEFAULT NULL,
		libre_2 text NULL DEFAULT NULL,
		libre_3 text NULL DEFAULT NULL,
		CONSTRAINT check_visale_ou_garant CHECK (
			CASE 
				WHEN visa_visale IS NOT NULL
				THEN a_caution_personnelle IS FALSE
				WHEN  a_caution_personnelle IS NOT NULL
				THEN visa_visale IS NULL
			END
		)
	);
	COMMENT ON TABLE location.locataire IS 'USER DATA. Cette table liste les locataires.';
	COMMENT ON COLUMN location.locataire.duree_reservation IS '... en jours';

-- statut ( prospect, ras, pb_paiement, dossier incomplet, document à renouveller, inactif )
-- a_une_aide_speciale boolean default false // FSL / Action Logement / ... )
	\echo '\t\t table location.location :'
	
	CREATE TABLE IF NOT EXISTS location.location (
 		id_location char( 26 ) NOT NULL DEFAULT generate_ulid() PRIMARY KEY,
 		fk_id_locataire char(26) NOT NULL REFERENCES location.locataire ON DELETE NO ACTION ON UPDATE CASCADE,
 		fk_id_actif char(26) NOT NULL REFERENCES patrimoine.actif ON DELETE NO ACTION ON UPDATE CASCADE,
 		fk_type_exploitation SMALLINT REFERENCES patrimoine.type_exploitation ON DELETE NO ACTION ON UPDATE CASCADE,
 		ts_date_signature_bail TIMESTAMP WITH TIME ZONE NOT NULL,
 		ts_date_debut_bail TIMESTAMP WITH TIME ZONE NOT NULL,
 		ts_date_fin_bail TIMESTAMP WITH TIME ZONE NOT NULL,
		ts_date_entree_effective TIMESTAMP WITH TIME ZONE NOT NULL,
		ts_date_sortie_effective TIMESTAMP WITH TIME ZONE NULL DEFAULT NULL,
		ts_date_revision_loyer TIMESTAMP WITH TIME ZONE NULL DEFAULT NULL,
		ts_date_reference_irl TIMESTAMP WITH TIME ZONE NULL DEFAULT NULL,
		ts_duree_initiale_en_annee TIMESTAMP WITH TIME ZONE NULL DEFAULT NULL,
		paiement_loyer_avant_le SMALLINT CHECK( paiement_loyer_avant_le <= 15 ) DEFAULT 12,
		montant_loyer_initial_ttc money NOT NULL,
		montant_charges_ttc money NOT NULL,
		montant_total_ttc money NOT NULL GENERATED ALWAYS AS ( montant_loyer_initial_ttc + montant_charges_ttc ) STORED,
		montant_garantie money NOT NULL, -- doublon - à conserver ?
		reliquat_garantie money NOT NULL DEFAULT 0,
		reliquat_loyer money NOT NULL DEFAULT 0,
		type_charge location.type_charge NOT NULL DEFAULT 'Provision', 
		est_bail_notarie BOOLEAN NOT NULL DEFAULT FALSE,  
		est_loyer_plafonne BOOLEAN NOT NULL DEFAULT FALSE,  
		est_garantie_versee_integralement BOOLEAN NOT NULL DEFAULT FALSE, -- reliquat_caution ( si <> 0 impayé )
		est_loyer_a_jour BOOLEAN NOT NULL DEFAULT FALSE, -- reliquat_loyer ( si <> 0 impayé )
		est_charges_a_jour BOOLEAN NOT NULL DEFAULT FALSE, -- reliquat_charges ( si <> 0 impayé )
		est_dossier_a_jour BOOLEAN NOT NULL DEFAULT FALSE,
		est_en_litige BOOLEAN NOT NULL DEFAULT FALSE,  
		est_bail_sous_location BOOLEAN NOT NULL DEFAULT FALSE,  -- le sous loueur dispose à nouveau d'un actif et d''un locataire // question, un sous loueur peut il utiliser l''appli ? Oui
		est_bail_glissant BOOLEAN NOT NULL DEFAULT FALSE,  
		est_bail_mobilite BOOLEAN NOT NULL DEFAULT FALSE,
		est_bail_rehabilitation BOOLEAN NOT NULL DEFAULT FALSE,
		est_bail_emphytheotique BOOLEAN NOT NULL DEFAULT FALSE,
		est_titulaire_contrat_eau BOOLEAN NOT NULL DEFAULT FALSE,
		est_titulaire_contrat_elec BOOLEAN NOT NULL DEFAULT FALSE,
		est_titulaire_contrat_gaz BOOLEAN NOT NULL DEFAULT FALSE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE location.locatation IS 'USER DATA. Cette table liste les locations.';
	COMMENT ON COLUMN location.location.ts_date_sortie_effective IS 'Cette date permet de gérer les cas ou un appartement est disponible avant la fin du bail. Ou en cas de locataire indéliquat, si le locataire reste en place.';

	\echo '\t\t table location.type_paiement :'
	
	CREATE TABLE IF NOT EXISTS location.type_paiement (
		id_type_paiement SMALLSERIAL NOT NULL PRIMARY KEY,
		label text NOT NULL,
		description text NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE location.type_paiement IS 'MASTER DATA. Cette table liste les types de paiement.';
	INSERT INTO location.type_paiement ( label, description ) VALUES ( 'Réservation', '' ), ( 'Garantie', '' ), ( 'Loyer', '' ), ( 'Charges', '' ), ( 'Retraité', '' );

	\echo '\t\t table location.paiement :'

	CREATE TABLE IF NOT EXISTS location.paiement (
		id_paiement char( 26 ) NOT NULL DEFAULT generate_ulid() PRIMARY KEY,
		fk_type_paiement char( 26 ) REFERENCES location.type_paiement ON DELETE SET NULL ON UPDATE CASCADE,
		montant_verse money NULL DEFAULT NULL,
		ts_date_paiement TIMESTAMP WITH TIME ZONE NULL DEFAULT NULL, 
		origine_paiement location.origine_paiement_enum NOT NULL DEFAULT NULL, 
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE location.paiement IS 'USER DATA. Cette table liste les paiements. Elle démarre un système d''héritage de tables qui comprend ( réservation, loyer, charges, caution, regularisation ).';

/*
	\echo '\t\t table location.ligne_paiement :'
	
	CREATE TABLE IF NOT EXISTS location.ligne_paiement (
		id_ligne_paiement char( 26 ) NOT NULL DEFAULT generate_ulid() PRIMARY KEY,
		fk_paiement char( 26 ) REFERENCES location.paiement ON DELETE NO ACTION ON UPDATE CASCADE,
		montant_paiement money NOT NULL,
		reliquat money NOT NULL DEFAULT 0,
		ts_date_paiement TIMESTAMP WITH TIME ZONE NULL DEFAULT NULL DEFAULT now(),
		est_paiement_complet BOOLEAN NOT NULL DEFAULT FALSE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE location.ligne_paiement IS 'USER DATA. Cette table est la table mère des lignes de paiements ( réservation, loyer, charge, facture, clôture de charge ).';
*/
	\echo '\t\t table location.ligne_paiement_reservation :'

	CREATE TABLE IF NOT EXISTS location.ligne_paiement_reservation (
		id_reservation  char( 26 ) NOT NULL DEFAULT generate_ulid(),
		fk_actif char( 26 ) REFERENCES patrimoine.actif ON DELETE NO ACTION ON UPDATE CASCADE,
		ts_date_creation TIMESTAMP WITH TIME ZONE NULL DEFAULT now(),
		ts_date_validite TIMESTAMP WITH TIME ZONE NULL DEFAULT now() + INTERVAL '1 month',
		montant_prevu money NOT NULL,
		reliquat money NOT NULL DEFAULT 0,
		traitement location.traitement_arrhes_reservation_enum NOT NULL DEFAULT 'Déduit',
		origine_paiement location.origine_paiement_enum NOT NULL DEFAULT 'Locataire',
		est_validee BOOLEAN NOT NULL DEFAULT FALSE,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	) INHERITS ( location.paiement );
	COMMENT ON TABLE location.ligne_paiement_reservation IS 'USER DATA. INHERITS paiement. Cette table liste les paiements liés à la réservation d''un actif'.;

	\echo '\t\t table location.ligne_paiement_caution :'

	CREATE TABLE IF NOT EXISTS location.ligne_paiement_caution (
		id_paiement_caution  char( 26 ) NOT NULL DEFAULT generate_ulid(),
		fk_location char( 26 ) REFERENCES location.location ON DELETE NO ACTION ON UPDATE CASCADE,
		reliquat money NOT NULL DEFAULT 0,
		origine_paiement location.origine_paiement_enum NOT NULL DEFAULT 'Locataire',
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	) INHERITS ( location.paiement );
	COMMENT ON TABLE location.ligne_paiement_caution IS 'USER DATA. INHERITS paiement. Cette table liste les paiements effectifs liés au(x) versement(s) de la caution ... et de son remboursement.';


	\echo '\t\t table location.ligne_paiement_loyer :'

	CREATE TABLE IF NOT EXISTS location.ligne_paiement_loyer (
		id_paiement_loyer  char( 26 ) NOT NULL DEFAULT generate_ulid(),
		fk_location char( 26 ) REFERENCES location.location ON DELETE NO ACTION ON UPDATE CASCADE,
		periode_couverte tsrange NOT NULL,
		mensualite money NOT NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	) INHERITS ( location.paiement );
	COMMENT ON TABLE location.charge IS 'USER DATA. INHERITS paiement. Cette table liste les paiements effectifs liés au loyer. Un paiement peu couvrir moins qu'' un loyer complet. Et également plus dans le cas d''un rattrapage / décalage de paiement'.;

	\echo '\t\t table location.ligne_paiement_charges :'
	
	CREATE TABLE IF NOT EXISTS location.ligne_paiement_charges (
		id_paiement_charge  char( 26 ) NOT NULL DEFAULT generate_ulid(),
		fk_location char( 26 ) REFERENCES location.location ON DELETE NO ACTION ON UPDATE CASCADE,
		periode_couverte tsrange NOT NULL,
		mensualite money NOT NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	) INHERITS ( location.paiement );
	COMMENT ON TABLE location.charge IS 'USER DATA. INHERITS paiement. Cette table liste les paiements effectifs liés aux charges.';

	\echo '\t\t table location.ligne_paiement_regularisation  :'
	
	CREATE TABLE IF NOT EXISTS location.ligne_paiement_regularisation (
		id_paiement_regularisation  char( 26 ) NOT NULL DEFAULT generate_ulid(),
		fk_location char( 26 ) REFERENCES location.location ON DELETE NO ACTION ON UPDATE CASCADE,
		origine_paiement location.origine_paiement_enum NOT NULL DEFAULT 'Locataire',
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	) INHERITS ( location.paiement );
	COMMENT ON TABLE location.ligne_paiement_garantie IS 'USER DATA. INHERITS paiement. Cette table liste les paiements liés à la fin du bail. Dédiées aux régularisation des charges provisionnées.';

	\echo '\t\t FUNCTION location.update_depot_de_garantie :'
	
	CREATE OR REPLACE FUNCTION update_depot_de_garantie()
	RETURNS TRIGGER AS $$
	BEGIN
		-- s = select sum of montant paiement where id_depot_de_garantie_ligne_paiement 
		-- if s = montant_garantie
		-- update table location set est_garantie_versee_integralement is true
		-- else 
		-- update montant restant
		RAISE NOTICE '1: %', 'Update Table Location ( est_garantie_versee_integralement )';
		RAISE NOTICE '1: %', 'Update Table Location ( est_garantie_versee_integralement )';
		
		RETURN NEW;
	END
	$$ LANGUAGE plpgsql;

	CREATE TRIGGER trigger_insert_depot_de_garantie_paiement AFTER INSERT
	ON location.depot_de_garantie_ligne_paiement
	FOR EACH ROW
	EXECUTE FUNCTION update_depot_de_garantie();
	
	
 


/* Table PAIEMENT_LOYERS_HC
 * id_paiement_loyer_hc
 * fk_id_location
 * numerotation_periode ( start at 1 then increment, maybe full or partial month  )
 * ts_debut_periode 
 * ts_fin_periode
 * montant_attendu
 * montant_verse
 * est_a_jour -- virtuel ( montant attendu - montant verse )
 * reliquat -- si est_a_jour = false
 + champs libres
 * 
 * TRIGGER on insert : 
 * 		delta = montant_attendu - montant_verse
 * 		si delta = 0 est_a_jour = true
 * 		else 
 * 			est_a_jour = false
 * 			reliquat = delta
 * 
 * 		si montant_versé > montant_attendu 
 * 			allongement de la période en prorata
 * 			 
 * 
 * L'application permettra d'ajouter un paiement, pour une période standart - 1 mois avec loyer et charges )
 * Il faudra dispatcher le loyer des charges 
 * 	ok si paiement anticipé ou plusieurs mois d'un coup ( rare )
 * 	 
 * Si paiement partiel, affecte la somme au loyer et on calculera un prorata
 */


/* Table PAIEMENT_CHARGES
 * id_paiement_charges
 * fk_id_paiement_loyer_hc
 * montant_attendu
 * montant_verse
 * est_a_jour -- virtuel ( montant attendu - montant verse )
 * reliquat -- si est_a_jour = false
 + champs libres
 * 
 * TRIGGER on insert : 
 * 		delta = montant_attendu - montant_verse
 * 		si delta = 0 est_a_jour = true
 * 		else 
 * 			est_a_jour = false
 * 			reliquat = delta
 * 			 
 */


/* Table REGULARISATION_CHARGES
 * id_regularisation_charges
 * fk_id_location
 * fk_etat_des_lieux_sortie // dans ce cas cloture de bail et de situation
 * numerotation_reularisation ( start at 1 then increment, maybe full or partial month  )
 * type_regularisation ( finale ou périodique )
 * ts_debut_periode -- sans objet si finale ( iso aux dates du bail ) 
 * ts_fin_periode -- sans objet si finale ( iso aux dates du bail )
 * montant_deja_verse
 * total_des_charges
 * est_regularise
 * + champs libres
 */


-- charges sur facture ( à régler en totalité ou partiellement par le locataire )
-- charges sur compteur ( à calculer suivant un tarif unitaire )
-- 
/* Table REGULARISATION_CHARGES_LIGNES
 * id_ligne
 * fk_id_regularisation_charges 
 * type_charge ( eau, elec, gaz, entretient, divers, facture ... )
 * 
 * montant ( a proratiser eventuellement )
 * document
 * relevé compteur
 * montant_unitaire
 * total_sous_consommation
 + champs libres
 * 
 * montant_du jsonb ( 
 * 
 * est_a_jour -- virtuel ( montant attendu - montant verse )
 * reliquat -- si est_a_jour = false
 * 
 * TRIGGER on insert : 
 * 		delta = montant_attendu - montant_verse
 * 		si delta = 0 est_a_jour = true
 * 		else 
 * 			est_a_jour = false
 * 			reliquat = delta
 *
 *  			 
 */

/* Table ETAT_DES_LIEUX
 * id_edl
 * fk_id_location
 * type_edl ( entrée, sortie )
 * releve_compteur_eau
 * releve_compteur_elec
 * releve_compteur_gaz
 * ts_date_edl
 * est_huissier boolean not null default false 
 * cout_prestation_huissier
 * document ( photos / videos / rapport / factures huissier ... )
 * note text NULL,
 * xtra_data jsonb NULL,
 * libre_1 text NULL,
 * libre_2 text NULL,
 * libre_3 text NULL
 * releve_compteur ?
 * 
 * COMMENT ON TABLE --- IS 'En cas d''état des lieux par huissier, le champs note permettra d''indiquer les informations relatives à l''étude par ex. ';
 */


/* Table LIEN_ETAT_DES_LIEUX_PIECES
 * id
 * fk_id_edl
 * 
 */

/* Table ETAT_DES_LIEUX_PIECES_ITEMS
 * id
 * label
 * note text NULL,
 * xtra_data jsonb NULL,
 * libre_1 text NULL,
 * libre_2 text NULL,
 * libre_3 text NULL
 * 
 * -- murs / plafond / sol / radiateurs / fenêtres / portes / meuble / plomberie / 
 */

\echo '\t SCHEMA ESPACE_LOCATAIRE :'
CREATE SCHEMA vues_espace_locataire;
/* constitué de VUES MATERIALISEES
 * mais le locataire doit insérer des données ( releé compteur, documents, recevoir des notifications )
 * 
 */



\echo '\t SCHEMA ESPACE_PROPRIETAIRE :'
CREATE SCHEMA vues_espace_proprietaire;
/* constitué de VUES MATERIALISEES
 * 
 * utile uniquement dans le cas d'un compte crée par un superviseur. 
 * dans ce cas, le propriétaire paye une prestation au gestionnaire et ne fait rien.
 * Si ce n'est :
 * 	accéder aux informations utiles pour lui :
 * 		etat locatif
 * 		etat financier
 * 		ajouter des documents ( assurance ... )
 */
 



\echo '\t SCHEMA NOTIFICATION :'
CREATE SCHEMA notification;
-- CREATE TYPE statut_notification AS ENUM ( 'en_a_envoyer', 'envoyée' );
-- 'libre' signifie au souhait de l'utilisateur
-- CREATE TABLE notification ( id, statut, recurence ( boolean ), periodicite ( si recurence = T ), destinataire( email ), sujet, contenu, date_souhaitee timestamp with time zone null ( not null si periodicité == libre  )



\echo '\t SCHEMA LOG :'
CREATE SCHEMA log;



\echo '\t SCHEMA COMPTABILITE :'
CREATE SCHEMA comptabilite;



\echo '\t SCHEMA FINANCE :'
CREATE SCHEMA finance;



\echo '\t SCHEMA FISCALITE :'
CREATE SCHEMA fiscalite;



\echo '\t SCHEMA INVESTISSEMENT :'
CREATE SCHEMA investissement;



\echo '\t SCHEMA COPROPRIETE :'
CREATE SCHEMA copropriete;
-- tantieme SMALLINT NULL, 
-- syndic
-- charges ...



\echo '\t SCHEMA TRAVAUX :'
CREATE SCHEMA travaux;


\echo '\t SCHEMA DOCUMENTS :'
CREATE SCHEMA document;

	\echo 'table document.type_document :'
	CREATE TABLE IF NOT EXISTS document.types_document (
		id_type_document SMALLSERIAL NOT NULL PRIMARY KEY,
		label text NOT NULL,
		fk_domaine SMALLINT NULL DEFAULT NULL REFERENCES public.domaine ON UPDATE CASCADE ON DELETE NO ACTION,
		description text NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE document.types_document IS 'MASTER DATA. Cette table liste les types de documents.';
	COMMENT ON COLUMN document.types_document.fk_domaine IS 'Cette colonne permet de spécifier des type de document propres à un objet métier. NULL précisant des types commun à tous les objet métiers ';
	-- valeurs communes ( début )
	INSERT INTO document.types_document ( label, fk_domaine, description ) VALUES ( 'Image', NULL, '' ), ( 'Vidéo', NULL, '' ), ( 'Audio', NULL, '' ) ;
	-- objet métier : ACTIF ( 3 )
	INSERT INTO document.types_document ( label, fk_domaine, description ) VALUES ( 'Diagnostique', 3, '' ), ( 'Bancaire', 3, '' ), ( 'Administratif', 3, '' ), ( 'Authentique', 3, '' );
	-- objet métier : LOCATAIRE ( 4 )
	INSERT INTO document.types_document ( label, fk_domaine, description ) VALUES ( 'Carte Identité', 4, '' ), ( 'Passeport', 4, '' ), ( 'Permis de conduire', 4, '' ), ( 'Titre de Séjour', 4, '' ), ( 'Justificatif Domicile', 4, '' ), ( 'Justificatif Revenu', 4, 'BS / Contrat Travail / Retraite / Attestation Assedic' ), 
	( 'Justificatif Bancaire', 4, '' ), ( 'Justificatif Administratif', 4, 'CAF / Avis Imposition ...' ), ( 'Assurance', 4, '' ), ( 'Facture', 4, '' ), ( 'Bail', 4, '' ), ( 'EDL E', 4, '' ), ( 'EDL S', 4, '' ), 
	( 'Réglement Intérieur', 4, '' ), ( 'Quittance', 4, '' );
	-- objet métier : EQUIPEMENT ( 5 )
	INSERT INTO document.types_document ( label, fk_domaine, description ) VALUES ( 'Notice', 5, '' ), ( 'Plan', 5, '' ), ( 'Garantie', 5, '' ), ( 'Assurance', 5, '' ), ( 'Facture', 5, '' ), ( 'Devis', 5, '' );
	-- objet métier : BAIL ( 6 )
	INSERT INTO document.types_document ( label, fk_domaine, description ) VALUES ( 'Règlement', 6, '' ), ( 'Congé origine bailleur', 6, '' ), ( 'Congé origine locataire', 6, '' ), ( 'Quittance', 6, '' );;
	-- objet métier : BAIL ( 7 )
	-- objet métier : BAIL ( 8 )
	-- objet métier : BAIL ( 9 )
	-- objet métier : BAIL ( 10 )
	-- objet métier : BAIL ( 11 )
	-- objet métier : BAIL ( 12 )
	-- valeurs communes ( début )
	INSERT INTO document.types_document ( label, fk_domaine, description ) VALUES ( 'Autre', NULL, '' );


/*
Justificatifs :
	- identité
		- pièce identité
		- titre séjour
		- permis conduire
		- passeport
		- autre
	- domicile 
		-	EDF
		- gaz
		- internet
		- autre
	- bancaire :
		- RIB
		- IBAN
		- BIC
	- ressources financières :
		- contrat travail
		- bulletins de salaire
		- avis imposition
		- simulation CAF
Attestations :
	- Assurance Habitation
	- VISALE
Gestion Locative : 
	- bail
	- quittance
	- edl e
	- edl s
	- congé locataire ( courrier, photo AR )
	- congé bailleur ( courrier, photo AR )
	- Inventaire
	- Règlement Intérieur
Technique :
	- Diagnostique
	- Notice
	- Garantie
*/

	-- Partition ? Sub-Partition
	-- Partition Key Candidates :	
		-- fk_domaine
		-- fk_type_document
		-- extension

	\echo '\t\t PARTITION TABLES \n
		CASCADING & BUILDING THE TABLE TREE \n
		main key partition : public.domaine list ( to avoid skew and equal repartition of data )
		secondary : ts_date_creation : allow to define a stale state... this allow to change the storage support ( and performance ) for old documents \n 
		tertiary : file extension : jus to split the data one more time and make tables smaller'
	
	\echo '\t\t table document.document :'
	CREATE TABLE IF NOT EXISTS document.document (
		id_document char(26) NOT NULL DEFAULT generate_ulid(),
		label text NOT NULL,
		fk_domaine SMALLINT NOT NULL DEFAULT 1 REFERENCES public.domaine ON UPDATE CASCADE ON DELETE NO ACTION,
		fk_type_document SMALLINT NOT NULL DEFAULT 11 REFERENCES document.types_document ON UPDATE CASCADE ON DELETE NO ACTION,
		fk_libre char(26) NOT NULL,
		fk_renouvelle char(26) NULL DEFAULT NULL ,
		chemin text NOT NULL,
		basename text NOT NULL DEFAULT 'basename',
		extension text NOT NULL DEFAULT 'ext', 
		poid INT NULL DEFAULT NULL, 
		ts_date_creation timestamp WITH time ZONE NOT NULL DEFAULT current_date, 
		ts_date_emission timestamp WITH time ZONE NULL DEFAULT NULL, 
		ts_date_debut_validite timestamp WITH time ZONE NULL DEFAULT NULL, 
		ts_date_fin_validite timestamp WITH time ZONE NULL DEFAULT NULL, 
		est_officiel BOOLEAN DEFAULT FALSE, 
		est_authentique BOOLEAN DEFAULT FALSE, 
		est_a_renouveller BOOLEAN DEFAULT FALSE,
		est_a_classer BOOLEAN DEFAULT FALSE,
		description text NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL,
		PRIMARY KEY( id_document, fk_domaine, ts_date_creation ),
		FOREIGN KEY( fk_renouvelle, fk_domaine, ts_date_creation ) REFERENCES document.document (id_document, fk_domaine, ts_date_creation ) ON UPDATE CASCADE ON DELETE NO ACTION
	) PARTITION BY LIST ( fk_domaine );
	-- rules pour est_officiel ( automatique pour certains types de documents ( pi, passeport ... )
	COMMENT ON TABLE document.document IS 'USER DATA. Cette table liste les documents, et les associe à un objet du domaine métier.';
	COMMENT ON COLUMN document.document.est_officiel IS 'Cette colonne précise si un document est officiel / institutionnel.';
	COMMENT ON COLUMN document.document.est_authentique IS 'Cette colonne précise si un document est authentique ( cad émis par un notaire ).';
	COMMENT ON COLUMN document.document.fk_renouvelle IS 'Cette colonne indique, so le document est ''a_renouveller'', quel document est renouvellé.';

	\echo '\t\t : premier niveau de partitionnement : ( par objet métier )'
	\echo 'Objet Metier 1 : Groupe Physique'
	CREATE TABLE document.document_domaine_1 PARTITION OF document.document FOR VALUES IN ( 1 )
	PARTITION BY RANGE ( ts_date_creation );
	\echo 'Objet Metier 2 : Groupe Logique'
	CREATE TABLE document.document_domaine_2 PARTITION OF document.document FOR VALUES IN ( 2 )
	PARTITION BY RANGE ( ts_date_creation );
	\echo 'Objet Metier 3 : Actif'
	CREATE TABLE document.document_domaine_3 PARTITION OF document.document FOR VALUES IN ( 3 )
	PARTITION BY RANGE ( ts_date_creation );
	\echo 'Objet Metier 4 : Locataire'
	CREATE TABLE document.document_domaine_4 PARTITION OF document.document FOR VALUES IN ( 4 )
	PARTITION BY RANGE ( ts_date_creation );
	\echo 'Objet Metier 5 : Equipement'
	CREATE TABLE document.document_domaine_5 PARTITION OF document.document FOR VALUES IN ( 5 )
	PARTITION BY RANGE ( ts_date_creation );
	\echo 'Objet Metier 6 : Bail'
	CREATE TABLE document.document_domaine_6 PARTITION OF document.document FOR VALUES IN ( 6 )
	PARTITION BY RANGE ( ts_date_creation );
	\echo 'Objet Metier 7 : Etat Des Lieux'
	CREATE TABLE document.document_domaine_7 PARTITION OF document.document FOR VALUES IN ( 7 )
	PARTITION BY RANGE ( ts_date_creation );
	\echo 'Objet Metier 8 : Inventaire'
	CREATE TABLE document.document_domaine_8 PARTITION OF document.document FOR VALUES IN ( 8 )
	PARTITION BY RANGE ( ts_date_creation );
	\echo 'Objet Metier 8 : Banette'
	CREATE TABLE document.document_domaine_9 PARTITION OF document.document FOR VALUES IN ( 9 )
	PARTITION BY RANGE ( ts_date_creation );
	\echo 'Objet Metier 10 : Services'
	CREATE TABLE document.document_domaine_10 PARTITION OF document.document FOR VALUES IN ( 10 )
	PARTITION BY RANGE ( ts_date_creation );
	\echo 'Objet Metier 11 : Assurances'
	CREATE TABLE document.document_domaine_11 PARTITION OF document.document FOR VALUES IN ( 11 )
	PARTITION BY RANGE ( ts_date_creation );
	\echo 'Objet Metier 12 : Paiement'
	CREATE TABLE document.document_domaine_12 PARTITION OF document.document FOR VALUES IN ( 12 )
	PARTITION BY RANGE ( ts_date_creation );
	\echo 'Objet Metier 13 : Autres'
	CREATE TABLE document.document_domaine_13 PARTITION OF document.document FOR VALUES IN ( 13 )
	PARTITION BY RANGE ( ts_date_creation );	

		\echo '\t\t : second niveau de partitionnement : ( par date ) // nécessite une maintenance régulière ... annuelle ?'
		\echo 'Groupe Physique'
		CREATE TABLE document.document_domaine_1_ancien PARTITION OF document.document_domaine_1 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_1_recent PARTITION OF document.document_domaine_1 DEFAULT;
	
		\echo 'Groupe Logique'
		CREATE TABLE document.document_domaine_2_ancien PARTITION OF document.document_domaine_2 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_2_recent PARTITION OF document.document_domaine_2 DEFAULT;
	
		\echo 'Actif'
		CREATE TABLE document.document_domaine_3_ancien PARTITION OF document.document_domaine_3 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_3_recent PARTITION OF document.document_domaine_3 DEFAULT;
	
		\echo 'Locataire'
		CREATE TABLE document.document_domaine_4_ancien PARTITION OF document.document_domaine_4 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_4_recent PARTITION OF document.document_domaine_4 DEFAULT;
	
		\echo 'Equipement'
		CREATE TABLE document.document_domaine_5_ancien PARTITION OF document.document_domaine_5 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_5_recent PARTITION OF document.document_domaine_5 DEFAULT;
	
		\echo 'Bail'
		CREATE TABLE document.document_domaine_6_ancien PARTITION OF document.document_domaine_6 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_6_recent PARTITION OF document.document_domaine_6 DEFAULT;
	
		\echo 'Etat Des Lieux'
		CREATE TABLE document.document_domaine_7_ancien PARTITION OF document.document_domaine_7 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_7_recent PARTITION OF document.document_domaine_7 DEFAULT;
	
		\echo 'Inventaire'
		CREATE TABLE document.document_domaine_8_ancien PARTITION OF document.document_domaine_8 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_8_recent PARTITION OF document.document_domaine_8 DEFAULT;
		
		\echo 'Banette'
		CREATE TABLE document.document_domaine_9_ancien PARTITION OF document.document_domaine_9 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_9_recent PARTITION OF document.document_domaine_9 DEFAULT;
	
		\echo 'Services'
		CREATE TABLE document.document_domaine_10_ancien PARTITION OF document.document_domaine_10 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_10_recent PARTITION OF document.document_domaine_10 DEFAULT;
	
		/echo 'Assurances'
		CREATE TABLE document.document_domaine_11_ancien PARTITION OF document.document_domaine_11 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_11_recent PARTITION OF document.document_domaine_11 DEFAULT;

		/echo 'Paiement'
		CREATE TABLE document.document_domaine_12_ancien PARTITION OF document.document_domaine_12 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_12_recent PARTITION OF document.document_domaine_12 DEFAULT;

		/echo 'Autres'
		CREATE TABLE document.document_domaine_13_ancien PARTITION OF document.document_domaine_13 FOR VALUES FROM ( '1900-01-01' ) TO  ( '2020-01-01' );
		CREATE TABLE document.document_domaine_13_recent PARTITION OF document.document_domaine_13 DEFAULT;

	
\echo '\t SCHEMA CONFIGURATION : ( empty for now )'
CREATE SCHEMA configuration;


\echo '\t SCHEMA ROLES :'
CREATE SCHEMA roles;

	\echo '\t\t table roles.role :'
	CREATE TABLE IF NOT EXISTS roles.role (
		id_role char(26) NOT NULL DEFAULT generate_ulid() PRIMARY KEY,
		label text NOT NULL,
		description text NULL,
		note text NULL,
		xtra_data jsonb NULL,
		libre_1 text NULL,
		libre_2 text NULL,
		libre_3 text NULL
	);
	COMMENT ON TABLE roles.role IS 'USER DATA. Cette table permet de gérer les rôles, et répond à la question qui gère quoi ? Elle est indispensable pour la mise en place du RLS, dont les règles interrogent la présente table.';
	/* 
	 * 1 - App créee par un propriétaire. 
	 * 	standard : Pas de contraintes. Il est assimilé admin / superuser
	 * 				Accès 100%. Tous droits et privileges. Bypass RLS
	 * 	> évolutif 1 :
	 * 	Le propriétaire ajoute un ou des gestionnaires, éventuellement un ou des super-gestionaiires ( auxquels sont affectés des gestionnaires ).
	 *  > évolutif 2 :
	 * 	Le propriétaire ajoute un superviseur, qui se subsitue au propriétaire.
	 * 				Accès 100%. Tous droits et privileges. Bypass RLS
	 * 	 	
	 * 	Dans ce cas, le propriétaire et le superviseur partagent les mêmes droits.
	 *   
	 * 
	 * 2 - App crée par un superviseur.
	 * 	standart : Comme le propriétaire, le superviseur est assimilé admin / superuser.
	 * 				Mais, il doit pouvoir ajouter des propriétaires -> Dans ce cas, espace propriétaire ?
	 */

\echo '\n Ciao Primmo ! \n'
\echo '------------------------------------------------------------------------------'
\echo '------------------------------------------------------------------------------'
\echo '------------------------------------------------------------------------------'
\echo '-- FIN -- DE CREATION DU TEMPLATE DE BDD POUR LES COMPTES UTILISATEURS'
\echo '------------------------------------------------------------------------------'
\echo '------------------------------------------------------------------------------'
\echo '------------------------------------------------------------------------------'

\timing off
\q
