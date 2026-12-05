SET search_path TO primmo;


DROP DOMAIN IF EXISTS periode_locative CASCADE;
DROP TYPE IF EXISTS regularisation_out_type CASCADE;
DROP TYPE IF EXISTS type_paiement_terme CASCADE;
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

CREATE DOMAIN periode_locative AS text CHECK ( VALUE ~ '^[0-9]{4}_(0[1-9]|1[0-2])$' ); -- 'YYYY_MM'
DROP FUNCTION IF EXISTS f_periode_locative_add( periode_locative , int );
CREATE OR replace FUNCTION f_periode_locative_add( p_periode periode_locative, n int )
RETURNS periode_locative AS 
$$
DECLARE 
	v_periode periode_locative;
	v_stack text;
BEGIN
	raise notice E'\[ FUNCTION ] f_periode_locative_add';

GET DIAGNOSTICS v_stack = PG_CONTEXT;
RAISE NOTICE E'Call stack:\n%', v_stack;

	v_periode = to_char(
    	to_date( p_periode, 'YYYY_MM') + format('%s months', n)::interval, 'YYYY_MM'
	);

	raise notice E'\t [ WORK END ] % ', v_periode ; 
	RETURN v_periode ;
END
$$ LANGUAGE plpgsql SET search_path TO primmo immutable security DEFINER;
comment ON FUNCTION f_periode_locative_add IS '[ OPERATEUR FUNCTION ] Permet d''ajouter des mois ( int ) à un periode ( periode_locative )';

DROP FUNCTION IF EXISTS f_periode_locative_minus( periode_locative , int );
CREATE OR replace FUNCTION f_periode_locative_minus ( p_periode periode_locative, n int )
RETURNS periode_locative AS 
$$
DECLARE 
	v_periode periode_locative;
BEGIN
	raise notice E'\[ FUNCTION ] f_periode_locative_minus';

	v_periode = to_char(
    	to_date( p_periode, 'YYYY_MM') - format('%s months', n)::interval, 'YYYY_MM'
	);

	raise notice E'\t [ WORK END ] % ', v_periode ; 
	RETURN v_periode ;
END
$$ LANGUAGE plpgsql SET search_path TO primmo immutable security DEFINER;
comment ON FUNCTION f_periode_locative_minus IS '[ OPERATEUR FUNCTION ] Permet d''ajouter des mois ( int ) à un periode ( periode_locative )';

DROP FUNCTION IF EXISTS f_periode_locative_diff( periode_locative , periode_locative ) cascade;
CREATE OR replace FUNCTION f_periode_locative_diff ( p_1 periode_locative, p_2 periode_locative )
RETURNS int AS 
$$
DECLARE 
	v_delta int;
BEGIN
	raise notice E'\[ FUNCTION ] f_periode_locative_diff';

	v_delta = (
        split_part(p_1, '_', 1)::int * 12
        + split_part(p_1, '_', 2)::int
    )
    -
    (
        split_part(p_2, '_', 1)::int * 12
        + split_part(p_2, '_', 2)::int
    ); 

	raise notice E'\t [ WORK END ] % ', v_delta ; 
	RETURN abs( v_delta );
END
$$ LANGUAGE plpgsql SET search_path TO primmo immutable security DEFINER;
comment ON FUNCTION f_periode_locative_diff IS '[ OPERATEUR FUNCTION ] Permet de soustraire 2 periode pour obtenir le nb de mois';



CREATE OPERATOR + (
    FUNCTION = f_periode_locative_add,
    LEFTARG = periode_locative, 
    RIGHTARG = int
);

CREATE OPERATOR - (
    FUNCTION = f_periode_locative_minus,
    LEFTARG = periode_locative, 
    RIGHTARG = int
);

CREATE OPERATOR - (
    FUNCTION = f_periode_locative_diff,
    LEFTARG = periode_locative, 
    RIGHTARG = periode_locative,
    COMMUTATOR = -
);


---
---
---
CREATE TYPE regularisation_out_type AS (
    msg text,
    value text
);

CREATE TYPE type_paiement_terme AS enum ( 'ECHOIR', 'ECHU' );
CREATE TYPE prorata_mode_calcul AS enum ( 'lower', 'upper', 'natural' );

CREATE TYPE type_paiement AS ENUM ( 'V', 'E', 'C', 'N', 'S', 'W', 'A' );
comment ON TYPE type_paiement IS 'V : Virement, E : Especes, C : Chéque, N : Numérique, S : SEPA, W : WERO, A: Autre ( Travaux / Nature / Don / Autres / etc ... )';

CREATE TYPE type_compte AS ENUM ( 'Propriétaire', 'Gestionnaire' );
CREATE TYPE type_stockage AS ENUM ( 'Economique', 'Standard', 'Performant', 'Premium' );
CREATE TYPE type_provisionnement AS ENUM ( 'a_priori', 'a_posteriori', 'arriere' );
CREATE TYPE denomination AS ENUM ( 'Mr', 'Melle', 'Mme', 'Org', 'Sté', 'SAS', 'SASU', 'SARL', 'EURL', 'SCI' );
-- ENUM Limit : note ?
CREATE TYPE app_role AS ENUM ( 'locataire', 'proprietaire', 'caution', 'gestionnaire', 'tutorat', 'curatorat', 'prestataire', 'commercial', 'autre', 'UDAF', 'CAF', 'VISALE', 'FSI', 'GLI' );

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

