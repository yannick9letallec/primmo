SET search_path TO primmo;


DROP DOMAIN IF EXISTS domain_periode_loyer CASCADE;
DROP TYPE IF EXISTS regularisation_out_type CASCADE;
DROP TYPE IF EXISTS prorata_mode_calcul CASCADE;
---
---
---
DROP TYPE IF EXISTS personas_small cascade;
DROP TYPE IF EXISTS location_small cascade;

DROP TYPE IF EXISTS denomination cascade;
DROP TYPE IF EXISTS app_role cascade;

DROP TYPE IF EXISTS type_paiement cascade;
DROP TYPE IF EXISTS type_compte cascade;
DROP TYPE IF EXISTS type_stockage cascade;
DROP TYPE IF EXISTS  type_provisionnement cascade;

DROP TYPE IF EXISTS entretient_statut cascade;
drop type IF EXISTS type_assurance_relance cascade;

drop type IF EXISTS regularisation_type_synthetisation cascade;
drop type IF EXISTS regularisation_mode_cloture cascade;
drop type IF EXISTS type_locataire_info cascade;

---
---
---


CREATE DOMAIN domain_periode_loyer AS text CHECK ( VALUE ~ '^[0-9]{4}_(0[1-9]|1[0-2])$' ); -- 'YYYY_MM'

---
---
---
CREATE TYPE regularisation_out_type AS (
    msg text,
    value text
);

CREATE TYPE prorata_mode_calcul AS enum ( 'lower', 'upper', 'natural' );

CREATE TYPE type_paiement AS ENUM ( 'V', 'E', 'C', 'N' );
comment ON TYPE type_paiement IS 'V : Virement, E : Especes, C : Chéque, N : Numérique';

CREATE TYPE type_compte AS ENUM ( 'Propriétaire', 'Gestionnaire' );
CREATE TYPE type_stockage AS ENUM ( 'Economique', 'Standard', 'Performant', 'Premium' );
CREATE TYPE type_provisionnement AS ENUM ( 'a_priori', 'a_posteriori', 'arriere' );
CREATE TYPE denomination AS ENUM ( 'Mr', 'Melle', 'Mme', 'Org', 'Sté', 'SAS', 'SASU', 'SARL', 'EURL', 'SCI' );
-- ENUM Limit : note ?
CREATE TYPE app_role AS ENUM ( 'locataire', 'proprietaire', 'caution', 'gestionnaire', 'tutorat', 'curatorat', 'prestataire', 'commercial' );

CREATE TYPE personas_small AS (
	denomination denomination, 
	ROLE app_role,
	activite text,
	prenom text,
	nom text,
	email text,
	note text
);

CREATE TYPE location_small AS (
	id_personas int, 
	id_actif int, 
	id_resa int, 
	type_bail int, 
	date_debut_bail date, 
	loyer_hc numeric, 
	caution NUMERIC, 
	charges NUMERIC, 
	caution_n_fois int,
	note text
);

CREATE TYPE type_locataire_info AS (
	id_location int, 
	nom TEXT,
	prenom TEXT,
	debut_bail date,
	label_actif text
);

create type type_assurance_relance as enum ( 'D', 'A', 'P' ); -- Défault / Périmée / Alerte
COMMENT ON TYPE type_assurance_relance  IS 'D = Defaut ( Absence de document ). A = Alerte ( 1 mois avant péremption ). P = Périmée.';

CREATE TYPE regularisation_mode_cloture AS ENUM ( 'sur_provision', 'hors_provision' );
CREATE TYPE regularisation_type_synthetisation AS ENUM ( 'moyenne', 'forfaitaire', 'n-1' );

CREATE TYPE entretient_statut AS ENUM ( 'A FAIRE', 'EN COURS', 'FAIT' );

