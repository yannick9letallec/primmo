--
-- PostgreSQL database dump
--

-- Dumped from database version 15.4
-- Dumped by pg_dump version 15.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY primmo_bash_prod.users DROP CONSTRAINT IF EXISTS users_fk_compte_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.reservation DROP CONSTRAINT IF EXISTS reservation_fk_actif_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.regularisation DROP CONSTRAINT IF EXISTS regularisation_fk_locataire_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.quittance DROP CONSTRAINT IF EXISTS quittance_fk_locataire_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.locataire DROP CONSTRAINT IF EXISTS locataire_fk_actif_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.ligne_regularisation DROP CONSTRAINT IF EXISTS ligne_regularisation_fk_type_charge_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.ligne_regularisation DROP CONSTRAINT IF EXISTS ligne_regularisation_fk_regularisation_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.ligne_regularisation DROP CONSTRAINT IF EXISTS ligne_regularisation_fk_ligne_regularisation_type_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.compte DROP CONSTRAINT IF EXISTS compte_fk_created_by_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.charges DROP CONSTRAINT IF EXISTS charges_fk_type_charge_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.charges DROP CONSTRAINT IF EXISTS charges_fk_locataire_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.charges DROP CONSTRAINT IF EXISTS charges_fk_bien_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.bien DROP CONSTRAINT IF EXISTS bien_fk_compte_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.assurance_resp_civ_relance DROP CONSTRAINT IF EXISTS assurance_resp_civ_relance_fk_locataire_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.assurance_resp_civ DROP CONSTRAINT IF EXISTS assurance_resp_civ_fk_locataire_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.actif DROP CONSTRAINT IF EXISTS actif_fk_bien_fkey;
DROP TRIGGER IF EXISTS trg_charges_lo_insert ON primmo_bash_prod.charges;
DROP TRIGGER IF EXISTS trg_charges_before_insert ON primmo_bash_prod.charges;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.type_charge DROP CONSTRAINT IF EXISTS type_charge_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.reservation DROP CONSTRAINT IF EXISTS reservation_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.regularisation_statut DROP CONSTRAINT IF EXISTS regularisation_statut_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.regularisation DROP CONSTRAINT IF EXISTS regularisation_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.quittance DROP CONSTRAINT IF EXISTS quittance_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.personas DROP CONSTRAINT IF EXISTS personas_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.location DROP CONSTRAINT IF EXISTS location_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.locataire DROP CONSTRAINT IF EXISTS locataire_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.locataire_loue_actif DROP CONSTRAINT IF EXISTS locataire_loue_actif_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.locataire DROP CONSTRAINT IF EXISTS locataire_fk_actif_periode_occupation_excl;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.ligne_regularisation_type DROP CONSTRAINT IF EXISTS ligne_regularisation_type_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.ligne_regularisation DROP CONSTRAINT IF EXISTS ligne_regularisation_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.compte DROP CONSTRAINT IF EXISTS compte_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.charges DROP CONSTRAINT IF EXISTS charges_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.charges DROP CONSTRAINT IF EXISTS charges_fk_type_charge_periode_excl;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.bien DROP CONSTRAINT IF EXISTS bien_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.assurance_resp_civ_relance DROP CONSTRAINT IF EXISTS assurance_resp_civ_relance_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.assurance_resp_civ DROP CONSTRAINT IF EXISTS assurance_resp_civ_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.actif DROP CONSTRAINT IF EXISTS actif_pkey;
ALTER TABLE IF EXISTS primmo_bash_prod.regularisation ALTER COLUMN fk_locataire DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.quittance ALTER COLUMN numero_quittance DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.ligne_regularisation_type ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.ligne_regularisation ALTER COLUMN fk_ligne_regularisation_type DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.ligne_regularisation ALTER COLUMN fk_type_charge DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.ligne_regularisation ALTER COLUMN fk_regularisation DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.charges ALTER COLUMN fk_type_charge DROP DEFAULT;
DROP TABLE IF EXISTS primmo_bash_prod.users;
DROP TABLE IF EXISTS primmo_bash_prod.type_charge;
DROP TABLE IF EXISTS primmo_bash_prod.reservation;
DROP TABLE IF EXISTS primmo_bash_prod.regularisation_statut;
DROP SEQUENCE IF EXISTS primmo_bash_prod.regularisation_fk_locataire_seq;
DROP TABLE IF EXISTS primmo_bash_prod.regularisation;
DROP SEQUENCE IF EXISTS primmo_bash_prod.quittance_numero_quittance_seq;
DROP TABLE IF EXISTS primmo_bash_prod.quittance;
DROP TABLE IF EXISTS primmo_bash_prod.personas;
DROP TABLE IF EXISTS primmo_bash_prod.location;
DROP TABLE IF EXISTS primmo_bash_prod.locataire_loue_actif;
DROP TABLE IF EXISTS primmo_bash_prod.locataire;
DROP SEQUENCE IF EXISTS primmo_bash_prod.ligne_regularisation_type_id_seq;
DROP TABLE IF EXISTS primmo_bash_prod.ligne_regularisation_type;
DROP SEQUENCE IF EXISTS primmo_bash_prod.ligne_regularisation_fk_type_charge_seq;
DROP SEQUENCE IF EXISTS primmo_bash_prod.ligne_regularisation_fk_regularisation_seq;
DROP SEQUENCE IF EXISTS primmo_bash_prod.ligne_regularisation_fk_ligne_regularisation_type_seq;
DROP TABLE IF EXISTS primmo_bash_prod.compte;
DROP SEQUENCE IF EXISTS primmo_bash_prod.charges_fk_type_charge_seq;
DROP TABLE IF EXISTS primmo_bash_prod.charges;
DROP TABLE IF EXISTS primmo_bash_prod.bien;
DROP TABLE IF EXISTS primmo_bash_prod.assurance_resp_civ_relance;
DROP TABLE IF EXISTS primmo_bash_prod.assurance_resp_civ;
DROP TABLE IF EXISTS primmo_bash_prod.actif;
DROP FUNCTION IF EXISTS primmo_bash_prod.verifier_factures_sont_adjacentes();
DROP FUNCTION IF EXISTS primmo_bash_prod.verbose_duration_bail(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.total_provisions_payees_a_date(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.total_loyer_payes_hc_a_date(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.remplir_quittance(quittance_fmt text, bailleur_denomination text, adresse_bailleur text, locataire_denomination text, adresse_locataire text, date_debut_quittance text, date_fin_quittance text, date_paiement_quittance text, date_emission_quittance text, lieux_quittance text, loyer_hc text, provision_charges text, montant_total text, montant_total_lettre text);
DROP FUNCTION IF EXISTS primmo_bash_prod.regularisations_pertinentes();
DROP FUNCTION IF EXISTS primmo_bash_prod.regularisation_precondition_calcul(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.regularisation_moteur_de_calcul(locataire_id integer, algo_type text, d date);
DROP FUNCTION IF EXISTS primmo_bash_prod.regularisation_est_presente(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.regularisation_est_pertinente(id_locataire integer, date_regul text);
DROP FUNCTION IF EXISTS primmo_bash_prod.regularisation_creer_pour_locataire(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.quittance_statut_from_gum();
DROP FUNCTION IF EXISTS primmo_bash_prod.quittance_remplir(quittance_fmt text, bailleur_denomination text, adresse_bailleur text, locataire_denomination text, adresse_locataire text, date_debut_quittance text, date_fin_quittance text, date_paiement_quittance text, date_emission_quittance text, lieux_quittance text, loyer_hc text, provision_charges text, montant_total text, montant_total_lettre text, periode_couverte text);
DROP FUNCTION IF EXISTS primmo_bash_prod.quittance_periode_arret(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.quittance_generer(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.periode_arret_quittance(fin date, deb date);
DROP FUNCTION IF EXISTS primmo_bash_prod.num_to_words_lang(numeric, text, text);
DROP FUNCTION IF EXISTS primmo_bash_prod.nb_locataires_present(d date);
DROP FUNCTION IF EXISTS primmo_bash_prod.locataire_lire_regularisation(id_locataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.locataire_lire_lignes_regularisations(id_regularisation integer);
DROP TABLE IF EXISTS primmo_bash_prod.ligne_regularisation;
DROP FUNCTION IF EXISTS primmo_bash_prod.locataire_lire_basique_info(id_locataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.locataire_existe(id_locataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.lister_locataires_presents(id_bien integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.lister_locataires_anciens(id_bien integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.lister_locataires(id_bien integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.lire_derniere_date_regul(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.lire_dernier_jour_du_mois(d date);
DROP FUNCTION IF EXISTS primmo_bash_prod.f_trg_locataire_update();
DROP FUNCTION IF EXISTS primmo_bash_prod.f_trg_locataire_insert_or_update();
DROP FUNCTION IF EXISTS primmo_bash_prod.f_trg_colocataire_update();
DROP FUNCTION IF EXISTS primmo_bash_prod.f_trg_colocataire_insert_or_update();
DROP FUNCTION IF EXISTS primmo_bash_prod.f_trg_charges_map_lo();
DROP FUNCTION IF EXISTS primmo_bash_prod.f_trg_charges_insert();
DROP FUNCTION IF EXISTS primmo_bash_prod.date_fin_bail(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.colocation_calculer_taux_occupation_annuel(id_actif integer, net boolean);
DROP FUNCTION IF EXISTS primmo_bash_prod.colocataire_lire_regularisation(id_colocataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.colocataire_lire_basique_info(id_colocataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.colocataire_existe(id_colocataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.charges_sont_periodes_fusionnables(type_facture integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.charges_sont_facturees_sur_annee(arg_type_charge integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.charges_sont_cloturees(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.charges_sont_cloturables(id_locataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.charge_point_de_situation(locataire_id integer, est_forcee boolean, montant integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.charge_est_facturee_sur_annee(arg_type_charge integer, annee numeric);
DROP FUNCTION IF EXISTS primmo_bash_prod.calcul_provisions_payees(locataire_id integer, date_nouvelle_regul date);
DROP FUNCTION IF EXISTS primmo_bash_prod.calcul_nb_jours_prorata(fin date, deb date);
DROP FUNCTION IF EXISTS primmo_bash_prod.bilan_occupation_actif(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.bilan_occupation(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.assurance_habitation_situation();
DROP PROCEDURE IF EXISTS primmo_bash_prod.assurance_habitation_generer_relance(IN locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.assurance_attestation_email_remplir(email_fmt text, bailleur_denomination text, locataire_denomination text, actif_adresse text, assurance_emetteur text, date_emission text, date_expiration text, statut_text text);
DROP FUNCTION IF EXISTS primmo_bash_prod.assurance_attestaion_generer_corp_email(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.actif_periodes_vacance(id_bien integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.actif_nb_baux(id_bien integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.actif_lister_reservation();
DROP FUNCTION IF EXISTS primmo_bash_prod.actif_ajouter_reservation(id_actif integer, denomination_reservataire text, montant_arrhes numeric, ts_date_creation timestamp without time zone, delais_validite_j integer, note text);
DROP PROCEDURE IF EXISTS primmo_bash_prod.a_virer();
DROP TYPE IF EXISTS primmo_bash_prod.type_assurance_relance;
DROP TYPE IF EXISTS primmo_bash_prod.regularisation_out_type;
DROP TYPE IF EXISTS primmo_bash_prod.denomination;
DROP TYPE IF EXISTS primmo_bash_prod.app_role;
DROP SCHEMA IF EXISTS primmo_bash_prod;
--
-- Name: primmo_bash_prod; Type: SCHEMA; Schema: -; Owner: yannick
--

CREATE SCHEMA primmo_bash_prod;


ALTER SCHEMA primmo_bash_prod OWNER TO yannick;

--
-- Name: app_role; Type: TYPE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TYPE primmo_bash_prod.app_role AS ENUM (
    'locataire',
    'bailleur',
    'caution',
    'gestionnaire',
    'tuteur / tutelle',
    'curateur / curatelle',
    'prestataire'
);


ALTER TYPE primmo_bash_prod.app_role OWNER TO yannick;

--
-- Name: denomination; Type: TYPE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TYPE primmo_bash_prod.denomination AS ENUM (
    'Mr',
    'Melle',
    'Mme',
    'Org',
    'Sté',
    'SAS',
    'SASU',
    'SARL',
    'EURL',
    'SCI'
);


ALTER TYPE primmo_bash_prod.denomination OWNER TO yannick;

--
-- Name: regularisation_out_type; Type: TYPE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TYPE primmo_bash_prod.regularisation_out_type AS (
	msg text,
	value numeric
);


ALTER TYPE primmo_bash_prod.regularisation_out_type OWNER TO yannick;

--
-- Name: type_assurance_relance; Type: TYPE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TYPE primmo_bash_prod.type_assurance_relance AS ENUM (
    'D',
    'A',
    'P'
);


ALTER TYPE primmo_bash_prod.type_assurance_relance OWNER TO yannick;

--
-- Name: a_virer(); Type: PROCEDURE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE PROCEDURE primmo_bash_prod.a_virer()
    LANGUAGE plpgsql
    AS $$
declare 
	a text;
	b text;
	c text;
begin
	select config -> 'bailleur_adresse' as ad,
	config -> 'quittance_lieux' as ql,
	config -> 'bailleur_denomination_sociale' as db
	into a, b, c
	from test.locataire l
	inner join test.actif a on l.fk_actif = a.id
	inner join test.bien b on a.fk_bien = b.id
	where l.id = 10;  
	
	raise notice '%, %, %', a, b, c;
END 
$$;


ALTER PROCEDURE primmo_bash_prod.a_virer() OWNER TO yannick;

--
-- Name: actif_ajouter_reservation(integer, text, numeric, timestamp without time zone, integer, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.actif_ajouter_reservation(id_actif integer, denomination_reservataire text, montant_arrhes numeric DEFAULT 100.00, ts_date_creation timestamp without time zone DEFAULT now(), delais_validite_j integer DEFAULT 30, note text DEFAULT ''::text) RETURNS void
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$

		insert into reservation ( fk_actif, denomination_reservataire, montant_arrhes, ts_date_creation, delais_validite_j, note ) values 
		( id_actif, denomination_reservataire, montant_arrhes , ts_date_creation, delais_validite_j, note );

$$;


ALTER FUNCTION primmo_bash_prod.actif_ajouter_reservation(id_actif integer, denomination_reservataire text, montant_arrhes numeric, ts_date_creation timestamp without time zone, delais_validite_j integer, note text) OWNER TO yannick;

--
-- Name: actif_lister_reservation(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.actif_lister_reservation() RETURNS TABLE(denomination_reservataire text, date_creation date, date_peremption date, montant_arrhes numeric, note text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$

		select 
			denomination_reservataire,
			ts_date_creation as date_creation,
			ts_date_creation + delais_validite_j as date_peremption,
			montant_arrhes as arrhes,
			note
		from reservation;

$$;


ALTER FUNCTION primmo_bash_prod.actif_lister_reservation() OWNER TO yannick;

--
-- Name: actif_nb_baux(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.actif_nb_baux(id_bien integer DEFAULT 1) RETURNS TABLE(id_bien integer, id_actif integer, label text, nb_baux integer)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	select 
		distinct id_bien as id_bien,
		a.id as id_actif, 
		a.label,
		count( periode_occupation ) over ( partition by a.id ) as nb_baux
	from primmo_bash_prod.locataire c
	right outer join primmo_bash_prod.actif a on c.fk_actif = a.id
	where a.fk_bien = id_bien
	order by a.id asc, nb_baux desc;
$$;


ALTER FUNCTION primmo_bash_prod.actif_nb_baux(id_bien integer) OWNER TO yannick;

--
-- Name: actif_periodes_vacance(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.actif_periodes_vacance(id_bien integer DEFAULT 1) RETURNS TABLE(chambre_id integer, vacances datemultirange)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
	r record;
	u record;
	return_row record;
	mise_en_service date;
	borne_superieure date;
	periode_activite datemultirange;
 begin
	raise notice 'FONCTION : periodes_vacance';
	
	mise_en_service = ( select t.mise_en_service from primmo_bash_prod.bien t where t.id = 1 );
	borne_superieure = date( '9999-12-31' );
	periode_activite = datemultirange( daterange( mise_en_service, borne_superieure, '[)' ));
	raise notice 'periode activite: %', periode_activite;	

	<<num_actif>>
	for r in 
		with periodes_locatives_par_chambre as (
			select 
				a.id, 
				case when ( upper_inf( periode_occupation ) ) then
					daterange( lower( periode_occupation ), '9999-12-31' )
				else 
					periode_occupation
				end as po
			from primmo_bash_prod.locataire c
			right outer join primmo_bash_prod.actif a on c.fk_actif = a.id
			where a.fk_bien = id_bien
			order by a.id
		) select
				p.id,
				range_agg( p.po ) as baux_agg
			from primmo_bash_prod.locataire c 
			right outer join periodes_locatives_par_chambre p on p.id = c.fk_actif
			group by ( p.id )
			order by baux_agg
	loop
		raise notice 'Chambre N° : %', r.id;	
		raise notice 'Val: %', r.baux_agg;

		chambre_id = r.id;

		if r.baux_agg is not null then
			vacances = periode_activite - r.baux_agg;
		else
			vacances = periode_activite;
		end if;

		return next;
	end loop;

	return;
 end
$$;


ALTER FUNCTION primmo_bash_prod.actif_periodes_vacance(id_bien integer) OWNER TO yannick;

--
-- Name: assurance_attestaion_generer_corp_email(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.assurance_attestaion_generer_corp_email(locataire_id integer DEFAULT 0) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod', 'public'
    AS $$
 declare
	assurance_type_relance char;
	assurance_relance_tpl text;
	assurance_relance_fmt text;
	bailleur_denomination text;
	actif_adresse text;
	locataire_denomination text;
	assurance_emetteur text = '';
	date_emission text = '';
	date_expiration text = '';
	statut_text text;
 begin
	-- 0 - on recupere le type de relance à effectuer
	assurance_type_relance=( select type_relance from assurance_habitation_situation() where loc_id = locataire_id );

	case 
		when assurance_type_relance = 'D' then
			assurance_relance_tpl='assurance_email_default_tpl';
		when assurance_type_relance = 'P' then
			assurance_relance_tpl='assurance_email_perime_tpl';
		when assurance_type_relance = 'A' then
			assurance_relance_tpl='assurance_email_alerte_tpl';
		else
			assurance_relance_tpl='CAS NON GERE';
	end case;

	-- 1 - on recupere le tpl
	select 
		config -> assurance_relance_tpl,
		config -> 'bailleur_denomination_sociale'
	into
		assurance_relance_tpl,
		bailleur_denomination
	from primmo_bash_prod.bien limit 1;

	select 
		concat_ws( ' ', denomination, nom, prenom ), 
		a.adresse
	into 
		locataire_denomination, 
		actif_adresse 
	from locataire l		
	inner join actif a on l.fk_actif = a.id
	where l.id = locataire_id;
	

	-- doit prendre la dernière attestation fournie
	-- et gérer les cas de reconction tacite ( upper( periode_assure ) is null )
	select 
		max( concat( emetteur )),
		max( ts_date_emission ),
		case
			when max( upper( periode_assuree )) is not null then
				max( upper( periode_assuree ))
			when max( upper( periode_assuree )) is null then
				( max( lower( periode_assuree )) + interval '12 month' )::date
		end as date_expir
	into assurance_emetteur, date_emission, date_expiration
	from 
		primmo_bash_prod.assurance_resp_civ
	where fk_locataire = locataire_id;

	assurance_relance_fmt = ( select assurance_attestation_email_remplir( 
		assurance_relance_tpl, bailleur_denomination, locataire_denomination, actif_adresse, 
		coalesce( assurance_emetteur, '' ), coalesce( date_emission, '' ), coalesce( date_expiration, '' ), 
		'TMP STATUT TEXT' ) ); 


	raise notice 'Assurance Email TPL: %', assurance_relance_tpl;
	raise notice '	locataire_denomination : %. assurance_emetteur : %. date_emisison : %.', locataire_denomination , assurance_emetteur, date_emission;
 	return assurance_relance_fmt;
end
$$;


ALTER FUNCTION primmo_bash_prod.assurance_attestaion_generer_corp_email(locataire_id integer) OWNER TO yannick;

--
-- Name: assurance_attestation_email_remplir(text, text, text, text, text, text, text, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.assurance_attestation_email_remplir(email_fmt text, bailleur_denomination text, locataire_denomination text, actif_adresse text, assurance_emetteur text DEFAULT ''::text, date_emission text DEFAULT ''::text, date_expiration text DEFAULT ''::text, statut_text text DEFAULT ''::text) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
begin
		-- substitution des variables et enregistrement
		select replace( email_fmt, '{{ bailleur_denomination }}', bailleur_denomination ) into email_fmt;
		select replace( email_fmt, '{{ locataire_denomination }}', locataire_denomination ) into email_fmt;
		select replace( email_fmt, '{{ actif_adresse }}', actif_adresse ) into email_fmt;
		select replace( email_fmt, '{{ assurance_emetteur }}', assurance_emetteur ) into email_fmt;
		
		select replace( email_fmt, '{{ date_emission }}', date_emission ) into email_fmt;
		select replace( email_fmt, '{{ date_expiration }}', date_expiration ) into email_fmt;
		select replace( email_fmt, '{{ statut_text }}', statut_text ) into email_fmt;

		raise notice 'EMAIL FMT: %', email_fmt;
		return email_fmt;
	END;
$$;


ALTER FUNCTION primmo_bash_prod.assurance_attestation_email_remplir(email_fmt text, bailleur_denomination text, locataire_denomination text, actif_adresse text, assurance_emetteur text, date_emission text, date_expiration text, statut_text text) OWNER TO yannick;

--
-- Name: assurance_habitation_generer_relance(integer); Type: PROCEDURE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE PROCEDURE primmo_bash_prod.assurance_habitation_generer_relance(IN locataire_id integer DEFAULT 0)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod', 'public'
    AS $$
 	declare
		msg text;
	begin
		msg=( select assurance_attestaion_generer_corp_email( locataire_id ) );

		insert into assurance_resp_civ_relance ( fk_locataire, email_corps ) values ( locataire_id, msg );
	end
$$;


ALTER PROCEDURE primmo_bash_prod.assurance_habitation_generer_relance(IN locataire_id integer) OWNER TO yannick;

--
-- Name: assurance_habitation_situation(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.assurance_habitation_situation() RETURNS TABLE(loc_id integer, denomination text, nom text, statut text, id_assurance integer, statut_relance text, info_locataire text, type_relance primmo_bash_prod.type_assurance_relance)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
		-- upper( periode_assuree ) is null = reconduction tacite
		-- todo : add actif assuré ( adresse )?
		-- cas : assurance sans limite de temps ( reconduction tacite )
		-- sub query join required for the specific case when a locataire has several contracts, to keep only one ( the most recent )
		with contrat_reconduction_tacite as (
			-- returns max( lower ( periode_assuree ) ) pour les contrat d'assurance en reconduction tacite ( soit la derniere attestation )
			select 
				l.id,
				max( lower( a.periode_assuree )::date ) filter ( where upper( a.periode_assuree ) is null ) as periode
			from primmo_bash_prod.locataire l
			inner join primmo_bash_prod.assurance_resp_civ a on a.fk_locataire = l.id
			where upper( a.periode_assuree ) is null
			group by grouping sets ( l.id ) 
		), contrat_annuel_classique as (
			select 
				max( id ) as id,
				fk_locataire,
				-- max( ts_date_emission ) as date_emission,
				max( upper( periode_assuree ) )::date as periode
			from primmo_bash_prod.assurance_resp_civ
			where fk_locataire not in ( select id from contrat_reconduction_tacite )
			group by grouping sets ( fk_locataire )
			order by fk_locataire
		), relances as (
			select 
				l.id as loc_id,
				count( r.id ) as nb_relances,
				max( ts_date_relance )::date as d
			from primmo_bash_prod.locataire l
			left outer join primmo_bash_prod.assurance_resp_civ_relance r on r.fk_locataire = l.id
			group by l.id
		) select
			l.id,
			l.denomination,
			l.nom,
			case 
				when c.id is null and rt.id is null then
					'[ KO ] Aucun Document.'
				-- assurance présente
				when c.id is not null then
					case 
						-- contrat périodique
						when c.periode is not null then
							case 
								-- périme sous 1 mois
								when ( c.periode > current_date ) and ( c.periode < ( current_date + interval '1 month' ) ) then
									concat_ws( ' ', '[ KO ] ALERTE. Expir dans',
										c.periode - current_date,
										'jour(s)' )
								-- périme 
								when c.periode < current_date then
									'[ KO ] Périmé Depuis le ' || c.periode
								-- periode couverte
								when c.periode > current_date then
									E'\t [ OK ] Expir dans ' || age( c.periode, current_date ) 
							end
	
					end 
					-- Contrat Reconductions Tacites ( pas de date de fin ) / en absence de date limite, on renvoi la date minimum 
					when rt.id is not null then
						 case
								-- periode couverte 
								when ( rt.periode + interval '1 years' ) > current_date then
									concat_ws( ' ', E'\t [ OK ] RT. Jusque', ( rt.periode + interval '1 year' )::date )
								-- périme sous 1 mois
								when ( (  ( rt.periode  + interval '1 year' ) < current_date ) and 
									 ( rt.periode  + interval '1 year' ) > ( current_date - interval '1 month' ) ) then
										concat_ws( ' ', '[ KO ] RT. Alerte ! Expir dans', 
											( select ( current_date - ( rt.periode + interval '1 year' )::date ) ),
											'jour(s)' )
								-- périme 
								when  ( rt.periode + interval '1 year' ) < current_date then
									concat_ws( ' ', '[ KO ] RT. Périmée depuis', rt.periode  ) 
							end
				end as statut,
			c.id,
			case 
				when r.nb_relances = 0 then
					E'\t 0 Relance.'
				when r.nb_relances > 0 THEN
					r.nb_relances || ' Relance(s). Dernière le ' || r.d::date
			end as statut_relance,
			case 
				WHEN lower( l.periode_occupation ) IS NOT NULL AND lower( l.periode_occupation ) > current_date then
					E'Entrée proche ( ' || lower( l.periode_occupation ) || ' )'
				WHEN upper( l.periode_occupation ) IS NOT NULL AND upper( l.periode_occupation ) + interval '1 month' > current_date then
					E'Sortie proche ( ' || upper( l.periode_occupation ) || ' )'
				else
					'-'
			end as info_locataire,
			case 
				when c.id is null then
					'D'::type_assurance_relance
				-- assurance présente
				when c.id is not null then
					case 
						-- contrat périodique
						when c.periode <> '9999-12-31' then
							case 
								-- périme sous 1 mois
								when ( c.periode > current_date ) and ( c.periode < ( current_date + interval '1 month' ) ) then
									'A'::type_assurance_relance
								-- périme 
								when c.periode < current_date then
									'P'::type_assurance_relance
							end
						-- Reconductions Tacites ( pas de date de fin ) :
						else
							case
								-- périme sous 1 mois
								when ( ( ( rt.periode + interval '1 year' ) < current_date ) and 
									( ( rt.periode + interval '1 year' ) > ( current_date - interval '1 month' ) ) ) then
									'A'::type_assurance_relance
								-- périme 
								when  ( rt.periode ) < current_date then
									'P'::type_assurance_relance
							end 
					end 
				end as type_relance -- D( Défault ) / P( périmé ) / A ( Alerte )
		from locataire l
		inner join actif act on act.id = l.fk_actif
		left outer join relances r on r.loc_id = l.id
		left outer join contrat_annuel_classique as c on l.id = c.fk_locataire
		left outer join contrat_reconduction_tacite as rt on l.id = rt.id 
		where 
			act.est_a_assurer 
		and
		( 
			upper( l.periode_occupation ) is null 
			or 
			current_date < upper( l.periode_occupation )
		)
		order by statut, l.id;

		-- where c.id = id_locataire
$$;


ALTER FUNCTION primmo_bash_prod.assurance_habitation_situation() OWNER TO yannick;

--
-- Name: bilan_occupation(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.bilan_occupation(locataire_id integer) RETURNS SETOF record
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
  n int = 1;
  NB_jours_total int;
  NB_jours_commun int = 0;
  effectif int = 0;
  effectif_max int;
  d_current date;
  date_fin_calcul date;
  date_debut_bail date;
  date_fin_bail date;
  res record;
  m numeric;
 BEGIN
	 raise notice 'FONCTION : presence_moyenne.';

	if not locataire_existe( locataire_id ) then
		raise exception 'Aucun locataire trouvé avec l''id fourni : %.', locataire_id;
	end if;

	effectif_max = ( select count( id ) from actif a where fk_bien = (
		select fk_bien from actif a inner join locataire c on c.fk_actif = a.id and c.id = locataire_id ) 
	);

	date_debut_bail = ( select lower( periode_occupation ) from locataire where id = locataire_id );

	date_fin_bail = ( select date_fin_bail( locataire_id ) );
	if date_fin_bail is not null then
		date_fin_calcul = date_fin_bail;
	else
		date_fin_calcul = current_date;
	end if;

	NB_jours_total = ( select ( date( date_fin_calcul ) - date( date_debut_bail ) +1 ) );
 	-- raise notice 'NB_jours_total : %', NB_jours_total;

	<<actif>>
	LOOP
		raise notice '-------------> n : %', n;
		d_current = date_debut_bail;

		<<periode>>
		LOOP 
			raise notice 'Date : %', d_current;

			if( nb_locataires_present( d_current ) = effectif ) then 
				NB_jours_commun = NB_jours_commun  + 1;
				raise notice '///////////////////////////////////';		
				raise notice '///////////////////////////////////';		
			end if;
			
			if d_current = date_fin_calcul then
				exit periode;
			end if;
			d_current = d_current + 1;

		END LOOP;

		raise notice 'NB_jours_total : % --- Effectif : % --- NB_jours_commun : %', NB_jours_total, effectif, NB_jours_commun;
		
		res = row( NB_jours_total, effectif, NB_jours_commun );
		return next res; 
		-- res.NB_jours_total, n, res.NB_locataires_presents;
 
		if effectif = effectif_max then 
			exit actif;
		end if;

		effectif = effectif + 1;
		NB_jours_commun = 0;
		raise notice '///////////////////////////////////';		
	END LOOP;

	return;
 end
$$;


ALTER FUNCTION primmo_bash_prod.bilan_occupation(locataire_id integer) OWNER TO yannick;

--
-- Name: bilan_occupation_actif(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.bilan_occupation_actif(locataire_id integer) RETURNS SETOF record
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'test'
    AS $$
 declare
  n int = 1;
  NB_jours_total int;
  NB_jours_commun int = 0;
  effectif int = 0;
  effectif_max int;
  d_current date;
  date_fin_calcul date;
  date_debut_bail date;
  date_fin_bail date;
  res record;
  m numeric;
 BEGIN
	 raise notice 'FONCTION : presence_moyenne.';

	if not locataire_existe( locataire_id ) then
		raise exception 'Aucun locataire trouvé avec l''id fourni : %.', locataire_id;
	end if;

	effectif_max = ( select count( id ) from actif a where fk_bien = (
		select fk_bien from actif a inner join locataire c on c.fk_actif = a.id and c.id = locataire_id ) 
	);

	date_debut_bail = ( select lower( periode_occupation ) from locataire where id = locataire_id );

	date_fin_bail = ( select date_fin_bail( locataire_id ) );
	if date_fin_bail is not null then
		date_fin_calcul = date_fin_bail;
	else
		date_fin_calcul = current_date;
	end if;

	NB_jours_total = ( select ( date( date_fin_calcul ) - date( date_debut_bail ) +1 ) );
 	-- raise notice 'NB_jours_total : %', NB_jours_total;

	<<actif>>
	LOOP
		raise notice '-------------> n : %', n;
		d_current = date_debut_bail;

		<<periode>>
		LOOP 
			raise notice 'Date : %', d_current;

			if( nb_locataires_present( d_current ) = effectif ) then 
				NB_jours_commun = NB_jours_commun  + 1;
				raise notice '///////////////////////////////////';		
				raise notice '///////////////////////////////////';		
			end if;
			
			if d_current = date_fin_calcul then
				exit periode;
			end if;
			d_current = d_current + 1;

		END LOOP;

		raise notice 'NB_jours_total : % --- Effectif : % --- NB_jours_commun : %', NB_jours_total, effectif, NB_jours_commun;
		
		res = row( NB_jours_total, effectif, NB_jours_commun );
		return next res; 
		-- res.NB_jours_total, n, res.NB_locataires_presents;
 
		if effectif = effectif_max then 
			exit actif;
		end if;

		effectif = effectif + 1;
		NB_jours_commun = 0;
		raise notice '///////////////////////////////////';		
	END LOOP;

	return;
 end
$$;


ALTER FUNCTION primmo_bash_prod.bilan_occupation_actif(locataire_id integer) OWNER TO yannick;

--
-- Name: calcul_nb_jours_prorata(date, date); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.calcul_nb_jours_prorata(fin date, deb date) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	declare 
		nb_jours int;
	BEGIN
		nb_jours = ( select fin - deb );
		if nb_jours = 0 then
			nb_jours = 1;
		end if;

		return nb_jours;
	END
$$;


ALTER FUNCTION primmo_bash_prod.calcul_nb_jours_prorata(fin date, deb date) OWNER TO yannick;

--
-- Name: FUNCTION calcul_nb_jours_prorata(fin date, deb date); Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON FUNCTION primmo_bash_prod.calcul_nb_jours_prorata(fin date, deb date) IS 'HELPER FUNCTION. Renvoi le nombre de jours ''consommés'' dans le mois. Utile pour les mois d''arrivée et de sortie. En cas d''entrée le 01 et/ou de sortie le 30/31 ( dernier jour du mois ), force un nb jour mini à 1 au lieu de 0.';


--
-- Name: calcul_provisions_payees(integer, date); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.calcul_provisions_payees(locataire_id integer, date_nouvelle_regul date DEFAULT now()) RETURNS numeric
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
  date_debut_calcul date;
  date_fin_calcul date;
  date_fin_bail date;
  m numeric;
 BEGIN
	 raise notice 'FONCTION : calcul charges provisionnées';
	 /* REPRISE 
	  * 
	  * On cherche les dates limites, les bornes de la période à calculer.... RECHERCHE DE BORNES
	  *  CAS :
	  * 	date_debut =
	  * 		régul absente  : date_debut_bail
	  * 		regul presente : date_dernière_regul
	  * 	date_fin =
	  * 		date_nouvelle_regul : si nouvelle régul et bail en cours
	  * 		date_fin_bail 		: si nouvelle régul et bail terminé 
	  * */
	 
	 -- date_debut_periode
	 date_fin_bail = date_fin_bail( locataire_id );
	
	 IF regularisation_est_presente( locataire_id ) THEN
	 	raise notice 'Régularisation présente : date debut = dernière date de regul';
	 
	 	IF date_fin_bail IS NULL THEN
	 		date_debut_calcul = lire_derniere_date_regul( locataire_id ) + 1;
	 	ELSE	 	
	 		IF date_nouvelle_regul >= date_fin_bail THEN  
	 			date_debut_calcul = date_fin_bail;
	 		ELSE
	 			date_debut_calcul = lire_derniere_date_regul( locataire_id ) + 1;
	 		END IF;
	 	END IF;
	 ELSE
	 	raise notice 'Régularisation absente : date debut = date début de bail du (co)locataire';
	 	date_debut_calcul = ( select lower( periode_occupation ) from locataire where id = locataire_id );
	 END IF;
	
	select upper( periode_occupation ) INTO date_fin_bail from locataire where id = locataire_id;
	
	-- date_fin_periode
	IF date_fin_bail IS NULL THEN
		raise notice 'Bail en cours : date fin = date nouvelle regul ( default to now() )';
		date_fin_calcul = date_nouvelle_regul;
 	ELSE
 		raise notice 'Bail terminé : ';
/*
 		IF date_nouvelle_regul >= date_fin_bail THEN
	 		raise notice '\t date de régul demandée postérieure à la date de fin du bail : date fin = date fin de bail';
  			date_fin_calcul = date_fin_bail;
  		ELSE
  			date_fin_calcul = date_nouvelle_regul;
	 	END IF;
*/
		date_fin_calcul = date_fin_bail;
	 END IF;
     	
 	raise notice 'date debut calcul : %, date fin calcul : %', date_debut_calcul, date_fin_calcul;
 
	select provision_charge_mensuelle * ( extract( years from age (date_fin_calcul, date_debut_calcul ) ) * 12 )
	    +
    ( provision_charge_mensuelle * extract( month from age ( date_fin_calcul, date_debut_calcul ) ) )
    	+
    ( ( provision_charge_mensuelle / 30.5 ) * extract( day from age( date_fin_calcul, date_debut_calcul ) ) ) 
		into m
	from locataire  
	where id = locataire_id;
       
   return m;
 end
$$;


ALTER FUNCTION primmo_bash_prod.calcul_provisions_payees(locataire_id integer, date_nouvelle_regul date) OWNER TO yannick;

--
-- Name: charge_est_facturee_sur_annee(integer, numeric); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.charge_est_facturee_sur_annee(arg_type_charge integer, annee numeric) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER PARALLEL SAFE
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
   start_work_year date;
   end_work_year date;
   work_year_range daterange; 
   type_charge_existe boolean;
   est_couverture_ok boolean;
 begin
	raise notice 'FONCTION : charge_est_facturee_sur_annee : arg 1 : type_charge : %, arg 2 : % ', arg_type_charge, annee;

	type_charge_existe = ( select id::boolean from type_charge where id = arg_type_charge ); 
	raise notice '%', type_charge_existe;

	if type_charge_existe is null then
		raise exception 'Le type de charge demandé est inexistant.';  
	end if;

	start_work_year = date( annee || '-01-01' );
	end_work_year = date( annee || '-12-31' );

	work_year_range = daterange( start_work_year, end_work_year, '[]' );

	est_couverture_ok = ( select coalesce( range_agg( periode ) @> work_year_range, false )
	from primmo_bash_prod.charges 
	where 
		fk_type_charge = arg_type_charge
		and ( 
			annee = extract ( year from lower( periode ) )::numeric 
			OR 
			annee = extract ( year from upper( periode ) )::numeric 
			)
	);  
	return est_couverture_ok;
 end
$$;


ALTER FUNCTION primmo_bash_prod.charge_est_facturee_sur_annee(arg_type_charge integer, annee numeric) OWNER TO yannick;

--
-- Name: charge_point_de_situation(integer, boolean, integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.charge_point_de_situation(locataire_id integer DEFAULT NULL::integer, est_forcee boolean DEFAULT false, montant integer DEFAULT 0) RETURNS numeric
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	DECLARE 	
	BEGIN 
		raise notice 'FONCTION : charge_point_de_situation';
		-- obtenir un apercu de la situation globale du delta entre l'encours de charges réelles et les charges provisionnées
		-- loop locataires
			-- calculer les provisions payées par chacun ( suivant les cas, regul ou pas ... fin de bail ou pas )
			-- etat réel des charges 
				-- par type récurrents
				-- par type exceptionnel
		-- pp : additionner les provisions payées
		-- cp : additionner les charges payées
		-- delta : cp - pp
	end
$$;


ALTER FUNCTION primmo_bash_prod.charge_point_de_situation(locataire_id integer, est_forcee boolean, montant integer) OWNER TO yannick;

--
-- Name: charges_sont_cloturables(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.charges_sont_cloturables(id_locataire integer) RETURNS boolean
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
   tab_char TEXT := E'\t';
   cloturable boolean;
   est_cloture boolean;
   date_fin_bail date;
   type_charge_requis int [] := ARRAY[1,2,3];
   nb_type_charge_requis int = cardinality( type_charge_requis ); 
 begin
	 raise notice 'FONCTION : Charges sont cloturables';
  
	 est_cloture = ( SELECT est_charge_cloture FROM locataire AS c WHERE id = id_locataire );
	 if est_cloture then 
	 	raise notice '% Charges déjà cloturée pour le locataire id : %', tab_char,  id_locataire;
		return false;
	 end if;

    date_fin_bail = ( select upper( periode_occupation) from locataire where id = id_locataire );
   
  -- la date de fin de bail doit etre incluse dans au moins une période, pour tout type de factures ;
  if date_fin_bail is null then 
		raise notice '% Bail en cours pour le locataire : %', tab_char, id_locataire; 
		return false;
  else 
		raise notice '% Bail Terminé pour le locataire : %. Fin bail : %', tab_char, id_locataire, date_fin_bail; 
	if ( select exists( 
	      select 
			count(*) 
		  from charges 
	      where date_fin_bail::date <@ periode::daterange 
	      	and fk_type_charge IN ( select unnest( type_charge_requis ) )
			-- and fk_type_charge = ANY ( type_charge_requis )
	      	having count(*) = nb_type_charge_requis )
   ) then
 		raise notice '% Toutes les factures sont disponibles pour le locataire id : %', tab_char, id_locataire;
		return true;
    else
		raise notice '% Factures manquantes pour le locataire id : %', tab_char, id_locataire; 
		return false;
  	end if;
  end if;
    
 end
$$;


ALTER FUNCTION primmo_bash_prod.charges_sont_cloturables(id_locataire integer) OWNER TO yannick;

--
-- Name: charges_sont_cloturees(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.charges_sont_cloturees(locataire_id integer) RETURNS boolean
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 	select EST_CHARGE_CLOTURE from primmo_bash_prod.LOCATAIRE C where id = locataire_id;
$$;


ALTER FUNCTION primmo_bash_prod.charges_sont_cloturees(locataire_id integer) OWNER TO yannick;

--
-- Name: charges_sont_facturees_sur_annee(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.charges_sont_facturees_sur_annee(arg_type_charge integer DEFAULT 999999) RETURNS TABLE(annee integer, type_charge integer, label text, est_completude_annuelle boolean, periode_annuelle daterange)
    LANGUAGE plpgsql SECURITY DEFINER PARALLEL SAFE
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
   work_year integer;
   start_work_year date;
   end_work_year date;
   work_year_range daterange; 
   actual_year integer;
   tc int;
   label text;
   est_couverture_ok boolean;
   type_charge_requis int [] := ARRAY[1,2,3];
 begin
    raise notice 'FONCTION : charges_sont_facturees_sur_annee: arg 1 : type_charge : % ( 999999 is default )', arg_type_charge;

	SELECT EXTRACT( YEAR FROM current_date ) into actual_year;
    select min ( extract ( year from ( lower( periode ) ) ) ) into work_year from primmo_bash_prod.charges;
	
	-- renvoyer un resultat du type ( ' annee ', ' type charge ', ' est_complet ' )
	<<year_loop>>
	LOOP
		-- en l'absence de type_charge fourni on boucle sur tous les types charges requis ...
		if arg_type_charge = 999999 then 
			raise notice 'Type Charge par défaut, boucle sur tous les types charges requis.%', type_charge_requis;
			<<type_charge_loop>>
			foreach tc in array type_charge_requis loop
				raise notice 'Année en cours : %', work_year;
				raise notice 'Type Charge en cours : %', tc;
	
				-- 1 - selection des eligible sur la periode
				-- 2 - vérification de l''adjacence des factures, on cherche à ce qu'il ne manque pas de factures sur la période
				-- 3 - recherche de la couverture annuelle
				start_work_year = date( work_year || '-01-01' );
				end_work_year = date( work_year || '-12-31' );
				work_year_range = daterange( start_work_year, end_work_year, '[)' );  
 
				with couverture_factures_annuelle as (
					select * from primmo_bash_prod.charges where fk_type_charge = 2 and 2024 = extract ( year from ( lower( periode ) ) )
						UNION
					select * from primmo_bash_prod.charges where fk_type_charge = 2 and 2024 = extract ( year from ( upper( periode ) ) )
					order by id
				) select range_agg( periode ) @> work_year_range into est_couverture_ok from couverture_factures_annuelle;
	
				raise notice 'EST COUVERTURE OK : %', est_couverture_ok ;
				annee = work_year;
				type_charge = tc;
				label = 'TMP LABEL';
				est_completude_annuelle = est_couverture_ok; 
				return next;
			end loop;
		else
			raise notice 'Type Charge fourni, on limite au type charge demandé : %', type_charge;
		end if;

		if work_year = actual_year then
			raise notice 'L''année de travail est égale à l''année en cours'; 
			exit;
		end if;

		work_year := work_year + 1;

	END LOOP;
   return;
 end
$$;


ALTER FUNCTION primmo_bash_prod.charges_sont_facturees_sur_annee(arg_type_charge integer) OWNER TO yannick;

--
-- Name: charges_sont_periodes_fusionnables(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.charges_sont_periodes_fusionnables(type_facture integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
   sont_adjacentes boolean = false;
   n integer;
 begin
  
	with p as (
		select unnest( range_agg( periode ) ) from charges group by fk_type_charge having FK_TYPE_CHARGE in ( type_facture )
	) select 
		case when count(*) = 1 then
			true
		else 
			false
		end case
		into sont_adjacentes 
		from p;

   return sont_adjacentes;
 end
$$;


ALTER FUNCTION primmo_bash_prod.charges_sont_periodes_fusionnables(type_facture integer) OWNER TO yannick;

--
-- Name: colocataire_existe(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.colocataire_existe(id_colocataire integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'test'
    AS $$
	declare 
		id_loc int;
	begin
		id_loc = ( select id from colocataire where id = id_colocataire );

		if id_loc is not null then
			return true;
		else
			return false;
		end if;
 end
$$;


ALTER FUNCTION primmo_bash_prod.colocataire_existe(id_colocataire integer) OWNER TO yannick;

--
-- Name: colocataire_lire_basique_info(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.colocataire_lire_basique_info(id_colocataire integer) RETURNS TABLE(lieu text, nom text, prenom text, id_actif integer, date_entree date, label_actif text, total_provisions_reglees numeric, nb_regul integer)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'test'
    AS $$
		select
			b.label as lieu,
			nom,
			prenom, 
			fk_actif as id_actif,
			lower( periode_occupation ) as date_entree,
			a.label as label_,
			test.total_provisions_payees_a_date( id_colocataire )::numeric( 10, 2 ) as total_provisions_reglees,
			( select count( id ) from  test.regularisation where fk_colocataire = id_colocataire ) as nb_regul -- avoid the aggregate constraint ( group by all projected columns )
		from test.colocataire c
		inner join test.actif a on c.fk_actif = a.id
		inner join test.bien b on b.id = a.fk_bien  
		where c.id = id_colocataire;
$$;


ALTER FUNCTION primmo_bash_prod.colocataire_lire_basique_info(id_colocataire integer) OWNER TO yannick;

--
-- Name: colocataire_lire_regularisation(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.colocataire_lire_regularisation(id_colocataire integer) RETURNS text
    LANGUAGE plpgsql IMMUTABLE SECURITY DEFINER
    SET search_path TO 'test'
    AS $$
	declare
		rec record;
	begin
			raise notice 'FO?CTION : colocataire_lire_regularisation';
			return 'zoooom';
	end;
$$;


ALTER FUNCTION primmo_bash_prod.colocataire_lire_regularisation(id_colocataire integer) OWNER TO yannick;

--
-- Name: colocation_calculer_taux_occupation_annuel(integer, boolean); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.colocation_calculer_taux_occupation_annuel(id_actif integer, net boolean DEFAULT false) RETURNS TABLE(annee text, tx_occupation numeric)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
	r record;
	annee_min integer;
	annee_max integer;
	annee_en_cours integer;	
	jours_en_cours date;
	jour_actuel date;
	date_debut_annee date;
	date_fin_annee date;
	nb_colocataires_jour integer;
	nb_colocataire_reel_sur_annee integer = 0;
	nb_colocataire_max_sur_annee integer = 0;
	taux_occupation numeric( 10, 2 );
	nb_actifs numeric = 7;
 begin
	raise notice 'FONCTION : calculer_taux_occupation';

	jour_actuel = current_date;
	annee_min = ( select extract( year from ( min( lower( periode_occupation )))) from primmo_bash_prod.locataire );
	
	-- preferer today / current_date ?
		-- annee_max = ( select extract( year from ( max( upper( periode_occupation )))) from locataire );
	annee_max = extract( year from ( current_date ) );

	annee_en_cours = annee_min;
    
	<<annees>>
	loop 
		raise notice 'Année en cours : %', annee_en_cours;
		-- nieme_jour = 1;

		date_debut_annee = date( annee_en_cours || '-01-01' );
		jours_en_cours = date_debut_annee;

		date_fin_annee = date( annee_en_cours || '-12-31' );
		raise notice 'Année en cours : %, %', date_debut_annee, date_fin_annee;

		nb_colocataire_reel_sur_annee = 0;
		nb_colocataire_max_sur_annee = 0;

		<<jours>>
		loop 
			nb_colocataires_jour = ( select count(*) from locataire where jours_en_cours <@ periode_occupation::daterange );
			raise notice 'Jours en cours : %,  NB Colocataires Jours : %, NB Colocataires Réels : %, NB Colocaaires Max : %', jours_en_cours, nb_colocataires_jour, nb_colocataire_reel_sur_annee, nb_colocataire_max_sur_annee;

			nb_colocataire_reel_sur_annee = ( nb_colocataire_reel_sur_annee + primmo_bash_prod.nb_colocataires_present( jours_en_cours ));
 			nb_colocataire_max_sur_annee = ( nb_colocataire_max_sur_annee + nb_actifs );

			taux_occupation = ( nb_colocataire_reel_sur_annee::numeric / nb_colocataire_max_sur_annee::numeric ) * 100;

			raise notice 'NB Colocataires REEL : %', nb_colocataire_reel_sur_annee;
			raise notice 'NB Colocataires MAX : %', nb_colocataire_max_sur_annee;
			raise notice 'Taux Occupation : %', taux_occupation;

			if jours_en_cours = current_date then
				exit jours;
			end if;

			if jours_en_cours = date_fin_annee then
				exit jours;
			end if;

			jours_en_cours = jours_en_cours + 1;
		end loop;

			if annee_en_cours = extract( year from ( current_date ) ) then
				raise debug '*************************';
				annee = annee_en_cours::text || '*';
			else
				annee = annee_en_cours;
			end if;

			tx_occupation = taux_occupation;
			return next;

		if annee_en_cours = annee_max then
			exit annees;
		end if;
		annee_en_cours = annee_en_cours + 1;
	end loop;

	return;
 end
$$;


ALTER FUNCTION primmo_bash_prod.colocation_calculer_taux_occupation_annuel(id_actif integer, net boolean) OWNER TO yannick;

--
-- Name: date_fin_bail(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.date_fin_bail(locataire_id integer) RETURNS date
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
   select upper( periode_occupation ) from locataire where id = locataire_id;
$$;


ALTER FUNCTION primmo_bash_prod.date_fin_bail(locataire_id integer) OWNER TO yannick;

--
-- Name: f_trg_charges_insert(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.f_trg_charges_insert() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 DECLARE
  r locataire%rowtype;
  counter int = 0;
  rid integer;
  periode_charge daterange;
 BEGIN
  raise notice 'FUNCTION : f_trg_charges_insert WKS ! ';
  raise notice 'Type charge : %', NEW.fk_type_charge;
  -- TODO : on vérifie que les dates sont bien adjacentes
 SELECT id, periode INTO rid, periode_charge FROM charges WHERE fk_type_charge = NEW.fk_type_charge AND id != NEW.id ORDER BY id DESC LIMIT 1;

 IF FOUND THEN  
	raise notice 'FUND :) ';
 	IF NOT NEW.periode -|- periode_charge THEN
	  if new.fk_type_charge = 1 then
			raise notice 'EAU / Traitement spécifique ( facture estimative et réelles sur la même période ) ';
	  else
 	  	raise exception 'Last ID : %, nouvel id : %, Périodes non adjacentes ... ancienne : %, nouvelle : %, inexistante : %', 
			rid, NEW.id, periode_charge, NEW.periode, OLD.periode;
	  end if;
 	 ELSE
 	  raise NOTICE 'Adjacente OK ( % ) avec la dernière période ( % ) présédente pour le même type de charges ... Continuation.', 
		NEW.periode, periode_charge;  
 	END IF;

 ELSE
	raise notice 'NOT FUND :( ';
 END IF;

  -- recherche des charges cloturables
  FOR r IN
    select * from locataire where not est_charge_cloture and not est_charge_cloturable
  LOOP
    -- si date fin bail ...  les charges deviennent cloturables ... et on cherche à les marquer ainsi
    IF upper( r.periode_occupation ) IS NOT NULL THEN
      raise notice 'Fin de bail trouvée : %, %', upper( r.periode_occupation ), r.prenom;
      
      update locataire set est_charge_cloturable = charges_sont_cloturables( r.id ) where id = r.id;
    END IF;

	-- !! clôture standart ( sans la TEOM, sans facture spécifique ...
	-- A GARDER ? Utilité à automatiser ?  
	-- NOTIFY / LISTEN sur le nb / l'identité des locataires 'clôturables'
    -- perform cloturer_charges( r.id );
  END LOOP;

    -- ceci fait, on va lancer la cloture de charge
    -- cette fonctoin s'occupe de cloturer pour les charges pour les locataires / locataires éligibles.
  -- avec ce resultat, pour chaque locataire id, on cherche si les charges sont clotirables.
  -- date fin de bail <@ dans chaque periode de facture base
  
  -- pour chaque nouvelle charge insérée 
   
   RETURN NEW;
 END
$$;


ALTER FUNCTION primmo_bash_prod.f_trg_charges_insert() OWNER TO yannick;

--
-- Name: FUNCTION f_trg_charges_insert(); Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON FUNCTION primmo_bash_prod.f_trg_charges_insert() IS 'TRIGGER qui s''assure de la bonne adjacence des périodes de factures lors de l''ajout d''une nouvelle charge. ET qui s''occupe de mettre à jour l''aspect CLOTURABILITE des charges du locataire';


--
-- Name: f_trg_charges_map_lo(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.f_trg_charges_map_lo() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 DECLARE
  base_path text := 'CHARGES/Scripts/TEST/Files/FACTURES/';
  type_path text;
  final_path text;
  periode_charge daterange;
  oid int;
 BEGIN
  raise notice 'FUNCTION : f_trg_charges_map_lo WKS ! ';
  raise notice 'Type charge : %', NEW.fk_type_charge;

	if new.file_name is not null then 
		raise notice 'File Name : %', NEW.file_name;

		case 
			when new.fk_type_charge = 1 then
				type_path := 'EAU/';
			when new.fk_type_charge = 2 then
				type_path := 'GAZ/';
			when new.fk_type_charge = 3 then
				type_path := 'ELEC/';
			when new.fk_type_charge = 4 then
				type_path := 'PETROL/';
			when new.fk_type_charge = 5 then
				type_path := 'PELLET/';
			when new.fk_type_charge = 6 then
				type_path := 'BOIS/';
			when new.fk_type_charge = 7 then
				type_path := 'FIOUL/';
			when new.fk_type_charge = 8888 then
				type_path := 'TEOM/';
			when new.fk_type_charge = 9999 then
				type_path := 'EXCEPT/';
		end case;

		final_path := base_path || type_path || new.file_name;
		raise notice 'Full Path : %', final_path;
		
		select lo_import( final_path ) into oid;

		raise notice 'OID : %', oid;

		raise notice 'NEW : %', new;
		new.loid := oid;
		raise notice 'NEW : %', new;
 		-- SQL side : 
			-- importer le lo en fonction du 'file_name' ( fichier => OLD )
			-- recupérer et enregistrer l'OID
	end if;

  -- determiner le base_path en fonction du type de charges
  -- importer le lo en fonction du 'file_name' ( fichier => OLD )
  -- stocker l'OID correspondant
   
   RETURN new;
 END
$$;


ALTER FUNCTION primmo_bash_prod.f_trg_charges_map_lo() OWNER TO yannick;

--
-- Name: FUNCTION f_trg_charges_map_lo(); Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON FUNCTION primmo_bash_prod.f_trg_charges_map_lo() IS 'TRIGGER qui (auto) upload le fichier d''une facture dans un lo;';


--
-- Name: f_trg_colocataire_insert_or_update(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.f_trg_colocataire_insert_or_update() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'test'
    AS $$
 DECLARE

 BEGIN
/*
	 SELECT 
  	( provision_charge_mensuelle * ( EXTRACT ( YEAR FROM age(  now(), lower( periode_occupation ) ) ) *12 ) ) 
  	+ 
  	( provision_charge_mensuelle * ( EXTRACT ( MONTH FROM age(  now(), lower( periode_occupation ) ) ) ) )
  	+
  	( provision_charge_mensuelle / 30.5 * ( EXTRACT( DAY FROM age(  now(), lower( periode_occupation ) ) ) ) ) 
  		FROM colocataire
  		WHERE 
*/
	END
$$;


ALTER FUNCTION primmo_bash_prod.f_trg_colocataire_insert_or_update() OWNER TO yannick;

--
-- Name: FUNCTION f_trg_colocataire_insert_or_update(); Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON FUNCTION primmo_bash_prod.f_trg_colocataire_insert_or_update() IS 'TODO ';


--
-- Name: f_trg_colocataire_update(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.f_trg_colocataire_update() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'test'
    AS $$
 DECLARE
--  
 BEGIN
	if upper( new.periode_occupation ) is not null then

		if upper( new.periode_occupation )::date < current_date then
			new.periode_occupation = daterange( lower( old.periode_occupation ), null, '[)' );
			raise exception 'La date rentrée est antérieure à la date courante';
			-- new.note='1 -LOGIC OK --------------------------------' || upper( new.periode_occupation ) || '----' || current_date || '----' ;
		end if;

	else

		new.periode_occupation = daterange( lower( old.periode_occupation ), null, '[)' );
		-- new.note='2 - LOGIC KO ########################################';
	end if;

		return new;


 END
$$;


ALTER FUNCTION primmo_bash_prod.f_trg_colocataire_update() OWNER TO yannick;

--
-- Name: f_trg_locataire_insert_or_update(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.f_trg_locataire_insert_or_update() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 DECLARE

 BEGIN
/*
	 SELECT 
  	( provision_charge_mensuelle * ( EXTRACT ( YEAR FROM age(  now(), lower( periode_occupation ) ) ) *12 ) ) 
  	+ 
  	( provision_charge_mensuelle * ( EXTRACT ( MONTH FROM age(  now(), lower( periode_occupation ) ) ) ) )
  	+
  	( provision_charge_mensuelle / 30.5 * ( EXTRACT( DAY FROM age(  now(), lower( periode_occupation ) ) ) ) ) 
  		FROM locataire
  		WHERE 
*/
	END
$$;


ALTER FUNCTION primmo_bash_prod.f_trg_locataire_insert_or_update() OWNER TO yannick;

--
-- Name: FUNCTION f_trg_locataire_insert_or_update(); Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON FUNCTION primmo_bash_prod.f_trg_locataire_insert_or_update() IS 'TODO ';


--
-- Name: f_trg_locataire_update(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.f_trg_locataire_update() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 DECLARE
--  
 BEGIN
	if upper( new.periode_occupation ) is not null then

		if upper( new.periode_occupation )::date < current_date then
			new.periode_occupation = daterange( lower( old.periode_occupation ), null, '[)' );
			raise exception 'La date rentrée est antérieure à la date courante';
			-- new.note='1 -LOGIC OK --------------------------------' || upper( new.periode_occupation ) || '----' || current_date || '----' ;
		end if;

	else

		new.periode_occupation = daterange( lower( old.periode_occupation ), null, '[)' );
		-- new.note='2 - LOGIC KO ########################################';
	end if;

		return new;


 END
$$;


ALTER FUNCTION primmo_bash_prod.f_trg_locataire_update() OWNER TO yannick;

--
-- Name: FUNCTION f_trg_locataire_update(); Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON FUNCTION primmo_bash_prod.f_trg_locataire_update() IS 'TODO ';


--
-- Name: lire_dernier_jour_du_mois(date); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.lire_dernier_jour_du_mois(d date) RETURNS text
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 	select extract( day from ( extract ( year from d ) || '-' || extract( month from ( d + interval '1 month' )) || '-01' )::date - interval '1 day' );   
$$;


ALTER FUNCTION primmo_bash_prod.lire_dernier_jour_du_mois(d date) OWNER TO yannick;

--
-- Name: lire_derniere_date_regul(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.lire_derniere_date_regul(locataire_id integer) RETURNS date
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
  d date;
 begin
 	raise notice 'FONCTION : lire_derniere_date_regul';

  d = ( select max( ts_date_regularisation ) from regularisation where fk_locataire = locataire_id );
  
  if d is null then
    raise warning 'Aucune Régularisation trouvée pour le locataire : %', locataire_id;
  end if;
 
  return d;
 end
$$;


ALTER FUNCTION primmo_bash_prod.lire_derniere_date_regul(locataire_id integer) OWNER TO yannick;

--
-- Name: lister_locataires(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.lister_locataires(id_bien integer) RETURNS TABLE(id integer, nom text, prenom text, debut_bail text, fin_bail text, label_actif text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	select c.id, nom, prenom, lower( periode_occupation ) as debut_bail, 
			case 
				when upper( periode_occupation ) is not null then 
					upper( periode_occupation )::text
				else
					'...'
			end as fin_bail,
			a.label
			from locataire c 
			inner join actif a on c.fk_actif = a.id 
			inner join bien b on a.fk_bien = b.id
			where b.id = id_bien 
			order by c.id;
$$;


ALTER FUNCTION primmo_bash_prod.lister_locataires(id_bien integer) OWNER TO yannick;

--
-- Name: lister_locataires_anciens(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.lister_locataires_anciens(id_bien integer) RETURNS TABLE(id integer, nom text, prenom text, debut_bail date, fin_bail date, label_actif text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
select c.id, nom, prenom, lower( periode_occupation ), upper( periode_occupation ), a.label
			from locataire c 
			inner join actif a on c.fk_actif = a.id 
			inner join bien b on a.fk_bien = b.id
			where b.id = id_bien 
			and current_date > upper( periode_occupation )  
			order by c.id; 
$$;


ALTER FUNCTION primmo_bash_prod.lister_locataires_anciens(id_bien integer) OWNER TO yannick;

--
-- Name: lister_locataires_presents(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.lister_locataires_presents(id_bien integer) RETURNS TABLE(id integer, nom text, prenom text, debut_bail date, label_actif text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
select c.id, nom, prenom, lower( periode_occupation ), a.label
			from locataire c 
			inner join actif a on c.fk_actif = a.id 
			inner join bien b on a.fk_bien = b.id
			where b.id = id_bien 
			and ( 
				upper( periode_occupation ) is null
				or 
				( upper( periode_occupation ) is not null and periode_occupation @> current_date )
			) 
			order by c.id; 
$$;


ALTER FUNCTION primmo_bash_prod.lister_locataires_presents(id_bien integer) OWNER TO yannick;

--
-- Name: locataire_existe(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.locataire_existe(id_locataire integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	declare 
		id_loc int;
	begin
		id_loc = ( select id from locataire where id = id_locataire );

		if id_loc is not null then
			return true;
		else
			return false;
		end if;
 end
$$;


ALTER FUNCTION primmo_bash_prod.locataire_existe(id_locataire integer) OWNER TO yannick;

--
-- Name: locataire_lire_basique_info(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.locataire_lire_basique_info(id_locataire integer) RETURNS TABLE(lieu text, nom text, prenom text, id_actif integer, date_entree date, label_actif text, total_provisions_reglees numeric, nb_regul integer)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
		select
			b.label as lieu,
			nom,
			prenom, 
			fk_actif as id_actif,
			lower( periode_occupation ) as date_entree,
			a.label as label_,
			primmo_bash_prod.total_provisions_payees_a_date( id_locataire )::numeric( 10, 2 ) as total_provisions_reglees,
			( select count( id ) from  primmo_bash_prod.regularisation where fk_locataire = id_locataire ) as nb_regul -- avoid the aggregate constraint ( group by all projected columns )
		from primmo_bash_prod.locataire c
		inner join primmo_bash_prod.actif a on c.fk_actif = a.id
		inner join primmo_bash_prod.bien b on b.id = a.fk_bien  
		where c.id = id_locataire;
$$;


ALTER FUNCTION primmo_bash_prod.locataire_lire_basique_info(id_locataire integer) OWNER TO yannick;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: ligne_regularisation; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.ligne_regularisation (
    id integer NOT NULL,
    fk_regularisation integer NOT NULL,
    fk_type_charge integer NOT NULL,
    fk_ligne_regularisation_type smallint NOT NULL,
    montant_total numeric NOT NULL,
    montant_individuel numeric NOT NULL,
    ts_date_arret timestamp with time zone,
    note text
);


ALTER TABLE primmo_bash_prod.ligne_regularisation OWNER TO yannick;

--
-- Name: TABLE ligne_regularisation; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TABLE primmo_bash_prod.ligne_regularisation IS 'Cette table stocke le détail d''une réguularisation de charge. Seules les lignes présentes nécessitent un rappel / clôture de charge';


--
-- Name: COLUMN ligne_regularisation.ts_date_arret; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON COLUMN primmo_bash_prod.ligne_regularisation.ts_date_arret IS 'Cette colonne stocke la date butoir jusqu a laquelle le calcul des charges a pu se faire. Si la facture est absente de la régularisation en cours, ce qui peut arriver avec l eau, la date butoir est la date de fin de periode de la dernière facture.';


--
-- Name: locataire_lire_lignes_regularisations(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.locataire_lire_lignes_regularisations(id_regularisation integer) RETURNS SETOF primmo_bash_prod.ligne_regularisation
    LANGUAGE sql IMMUTABLE SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
		select
			l.*
		from primmo_bash_prod.ligne_regularisation l 
		inner join primmo_bash_prod.regularisation r on r.id = l.fk_regularisation
		where r.id = 5;
$$;


ALTER FUNCTION primmo_bash_prod.locataire_lire_lignes_regularisations(id_regularisation integer) OWNER TO yannick;

--
-- Name: locataire_lire_regularisation(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.locataire_lire_regularisation(id_locataire integer) RETURNS text
    LANGUAGE plpgsql IMMUTABLE SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	declare
		rec record;
	begin
			raise notice 'FO?CTION : locataire_lire_regularisation';
			return 'zoooom';
	end;
$$;


ALTER FUNCTION primmo_bash_prod.locataire_lire_regularisation(id_locataire integer) OWNER TO yannick;

--
-- Name: nb_locataires_present(date); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.nb_locataires_present(d date DEFAULT CURRENT_DATE) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
   nb_locataires integer;
 begin
	raise notice 'FONCTION : nb_locataires_present ( % )', d;

    nb_locataires = ( select count(*) from locataire where d::date <@ periode_occupation::daterange );
   
  	if nb_locataires = 0 then
		nb_locataires = 1;
	end if;
   return nb_locataires;
 end
$$;


ALTER FUNCTION primmo_bash_prod.nb_locataires_present(d date) OWNER TO yannick;

--
-- Name: num_to_words_lang(numeric, text, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.num_to_words_lang(numeric, text, text DEFAULT 'currency'::text) RETURNS text
    LANGUAGE plpython3u SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
    from num2words import num2words
    return num2words(args[0], lang=args[1], to=args[2])
$$;


ALTER FUNCTION primmo_bash_prod.num_to_words_lang(numeric, text, text) OWNER TO yannick;

--
-- Name: periode_arret_quittance(date, date); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.periode_arret_quittance(fin date, deb date) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'test'
    AS $$
	declare 
		nb_jours int;
	BEGIN
		nb_jours = ( select fin - deb );
		if nb_jours = 0 then
			nb_jours = 1;
		end if;

		return nb_jours;
	END
$$;


ALTER FUNCTION primmo_bash_prod.periode_arret_quittance(fin date, deb date) OWNER TO yannick;

--
-- Name: FUNCTION periode_arret_quittance(fin date, deb date); Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON FUNCTION primmo_bash_prod.periode_arret_quittance(fin date, deb date) IS 'HELPER FUNCTION. Renvoi la période d''arret des quittances. Si fin de bail connu : la période d''arrêt est la date de fin de bail. Sinon, on s''arrete à la période courrante';


--
-- Name: quittance_generer(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.quittance_generer(locataire_id integer) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod', 'public'
    AS $$
 declare
	date_debut_bail date; 
	date_fin_bail date;
  	date_derniere_quittance date;
	date_debut_premiere_quittance date;
	date_fin_premiere_quittance date;
	date_debut_quittance date;
	date_fin_quittance date;
  	date_debut_generation_quittances date;
	date_fin_generation_quittances  date;
	mois_quittance_en_cours date;	
	annee int;
	mois int;
	nb_jours_mois int;
	prorata_nb_jours int;
	dernier_jour_du_mois int;
	date_debut_mois date; 
	date_emission_quittance date = current_date;
	date_paiement_quittance date;
	loyer_hc numeric( 10, 2 );
	prorata_loyer_hc numeric( 10, 2 );
	loyer_hc_jour numeric( 10, 2 );
	provision_charges numeric( 10, 2 );
	prorata_provision_charges numeric( 10, 2 );
	prorata_loyer_total numeric( 10, 2 );
	montant_total numeric( 10, 2 );
	montant_total_lettre text = '';
	adresse_bailleur text;
	bailleur_denomination text;
	adresse_locataire text;
	locataire_denomination text;
	locataire_nom_prenom text;
	lieux_quittance text;
	quittance_tpl text;
	quittance_fmt text;
	quittance_periode text;
	quittance_nom_fichier text;
 BEGIN
	raise notice 'FONCTION : quittance_generer';
	
	if not locataire_existe( locataire_id ) then
		raise notice 'Aucun locataire trouvé avec l''id : %.', locataire_id;
		return;
	end if;

	date_derniere_quittance = ( select concat( periode_couverte, '-01' )::date from quittance where fk_locataire = locataire_id order by id desc limit 1 );
	
	-- DATA INIT
	select loyer_mensuel_hc, provision_charge_mensuelle, loyer_total, 
		concat( denomination, ' ', nom, ' ', prenom ),
		concat( '_', nom, '_', prenom, '_'), 
		adresse
		into loyer_hc, provision_charges, montant_total, locataire_denomination, locataire_nom_prenom, adresse_locataire
	from locataire l
	inner join actif a on l.fk_actif = a.id 
	where l.id = locataire_id;
	

	select 	config -> 'bailleur_adresse',
			config -> 'bailleur_denomination_sociale',
			config -> 'quittance_lieux',
			config -> 'quittance_tpl'
			into adresse_bailleur, bailleur_denomination, lieux_quittance, quittance_tpl
			from locataire l 
			inner join actif a on l.fk_actif = a.id 
		inner join bien b on a.fk_bien = b.id 
		where l.id = locataire_id;  
	-- END DATA INIT
 
	-- si le locataire existe, on peut à minima, générer la première quittance
	if date_derniere_quittance is null then
		raise notice 'Aucune quittance trouvée.';
		raise notice 'Génération des quittances depuis le début du bail ...';

		quittance_fmt = quittance_tpl;

		date_debut_bail = ( select lower( periode_occupation ) from locataire where id = locataire_id );
		-- generer premiere quittance
		date_debut_premiere_quittance = date_debut_bail; 
		quittance_periode = TO_CHAR( date_debut_bail, 'YYYY-MM');

		nb_jours_mois = lire_dernier_jour_du_mois( date_debut_bail );
		date_fin_premiere_quittance = ( select extract( year from date_debut_bail ) || '-' || extract( month from date_debut_bail ) || '-' || nb_jours_mois );
	
		-- si entrée le premier jour, mois complet. Pas de prorata.
		if ( extract( day from date_debut_bail ) = '01' ) then
			prorata_loyer_hc = loyer_hc;
			prorata_provision_charges = provision_charges;
			prorata_loyer_total = montant_total;
		else 
			-- calcul pro rata
			prorata_nb_jours = ( select calcul_nb_jours_prorata( date_fin_premiere_quittance, date_debut_bail ) );

			prorata_loyer_hc = ( loyer_hc / nb_jours_mois ) * prorata_nb_jours;
			prorata_provision_charges = ( provision_charges / nb_jours_mois ) * prorata_nb_jours;
			prorata_loyer_total = ( montant_total / nb_jours_mois ) * prorata_nb_jours;
		end if;
 
		raise notice 'Première Quittance >> Début : %, Fin : %.', date_debut_bail, date_fin_premiere_quittance; 

		montant_total_lettre = ( select concat( num_to_words_lang( prorata_loyer_total, 'fr' ), ' euros' ) );
		date_paiement_quittance = date_debut_bail;
		date_debut_generation_quittances = date_debut_bail;
		quittance_nom_fichier = 'quittance_loc_id_' || locataire_id || locataire_nom_prenom ||quittance_periode || '.pdf';
	
		quittance_fmt = ( select quittance_remplir( 
					quittance_fmt, bailleur_denomination, adresse_bailleur, locataire_denomination, adresse_locataire, 
					date_debut_premiere_quittance::text, date_fin_premiere_quittance::text,	date_paiement_quittance::text, date_emission_quittance::text, lieux_quittance, 
					prorata_loyer_hc::text, prorata_provision_charges::text, prorata_loyer_total::text, montant_total_lettre, quittance_periode ) );

		raise notice 'Quittance TPL >> %.', quittance_fmt;

		insert into quittance ( fk_locataire, ts_date_emission, periode_couverte, contenu, nom_fichier ) values 
		( locataire_id, date_emission_quittance, quittance_periode, quittance_fmt, replace( quittance_nom_fichier, ' ', '_' ) );
	
		raise notice 'Première Quittance TEXT >>  %', quittance_fmt;

	-- quittance trouvée
	else
		raise notice 'Dernière Quittance en date >>  %', date_derniere_quittance;

		if ( current_date > date_derniere_quittance and TO_CHAR( date_derniere_quittance, 'YYYY-MM') >= TO_CHAR( current_date, 'YYYY-MM') ) then   
			raise notice 'Pas de nouvelle Quittance à générer >> date dernière quittance : %, date d''appel : %.', date_derniere_quittance, current_date;
			return;
		else
			date_debut_generation_quittances = date_derniere_quittance; 
		end if;
	end if;

	-- OK : on démarre après :
		--  soit le mois de début du bail si aucune quittance n'existe au moment t
		-- soit le mois suivant la dernière date de quittance trouvée
	if ( current_date > date_debut_generation_quittances and TO_CHAR( date_debut_generation_quittances, 'YYYY-MM') > TO_CHAR( current_date, 'YYYY-MM') ) then   
		raise notice 'Pas de nouvelle Quittance à générer >> date dernière quittance : %, date d''appel : %.', date_derniere_quittance, current_date;
		return;
	end if;

	--	sortie / terminaison spécifique si fin de bil connu ou pas.
	-- si absent, s'arrete t-on au mois en cours ? ( dépens si payé ou non )  

	mois_quittance_en_cours = date_debut_generation_quittances + interval '1 month';

	-- la fin de bail sert uniquement pour le calcul du prorata final
	date_fin_bail = ( select date_fin_bail ( locataire_id ));
	if date_fin_bail is not null then
		raise notice 'Date fin de bail trouvée : %.', date_fin_bail;

		if ( TO_CHAR( date_fin_bail, 'YYYY-MM') = TO_CHAR( date_derniere_quittance, 'YYYY-MM') ) then   
			raise notice 'Bail Achevé. Toutes Quittance Générées. ';
			return;
		end if;

		date_fin_generation_quittances = date_fin_bail;
	else
		date_fin_generation_quittances = current_date;
	end if;


	<<generation_quittances>>
	loop
			-- init variable indépendantes de la boucle
			annee = ( select extract( year from mois_quittance_en_cours ));
			mois = ( select extract( month from mois_quittance_en_cours ));

			nb_jours_mois = lire_dernier_jour_du_mois( mois_quittance_en_cours );
			dernier_jour_du_mois = nb_jours_mois;

			date_debut_quittance = ( select date( concat( annee, '-', mois, '-01' ) ) );
			quittance_fmt = quittance_tpl;

			quittance_periode =  TO_CHAR( mois_quittance_en_cours, 'YYYY-MM');

			-- on primmo_bash_prode si on arrive sur la fin de bail
			-- dernière quittance
			raise notice 'Quittance : Traitement >> Mois en cours  : %, Fin Période : %.', mois_quittance_en_cours, date_fin_bail ; 
			if TO_CHAR( mois_quittance_en_cours, 'YYYY-MM') = TO_CHAR( date_fin_bail, 'YYYY-MM') then
				raise notice 'Quittance : Traitement >> Fin de bail. Génération de la dernière quittance.';
	
				date_debut_mois = ( select date( concat( annee, '-', mois, '-01' ) ) ); -- forcée au 1er jour pour couvrir tous les jours possibles de fin de bail.
				date_paiement_quittance = date_debut_mois; 
				date_fin_quittance = date_fin_bail;

				-- calcul pro rata
				-- si départ le dernier jour, mois complet. Pas de prorata.
				if ( extract( day from date_debut_bail ) = dernier_jour_du_mois ) then
					prorata_loyer_hc = loyer_hc;
					prorata_provision_charges = provision_charges;
					prorata_loyer_total = montant_total;
				else 
					prorata_nb_jours = ( select calcul_nb_jours_prorata( date_fin_bail, date_debut_mois ) );

					prorata_loyer_hc = ( loyer_hc / nb_jours_mois ) * prorata_nb_jours;
					prorata_provision_charges = ( provision_charges / nb_jours_mois ) * prorata_nb_jours;
					prorata_loyer_total = ( montant_total / nb_jours_mois ) * prorata_nb_jours;
				end if;
		
				montant_total_lettre = ( select concat( num_to_words_lang( prorata_loyer_total, 'fr' ), ' euros' ) );
		
				quittance_fmt = ( select quittance_remplir( quittance_fmt, bailleur_denomination, adresse_bailleur, locataire_denomination, adresse_locataire, 
					date_debut_quittance::text, date_fin_quittance::text,	date_paiement_quittance::text, date_emission_quittance::text, lieux_quittance, 
					prorata_loyer_hc::text, prorata_provision_charges::text, prorata_loyer_total::text, montant_total_lettre, quittance_periode ) );
				
			-- mois plein
			else

				date_paiement_quittance = ( select date( concat( annee, '-', mois, '-', FLOOR(RANDOM() * 10 + 1)::int ) ) );
				date_fin_quittance = ( select date( concat( annee, '-', mois, '-', dernier_jour_du_mois ) ) );
				montant_total_lettre = ( select concat( num_to_words_lang( montant_total, 'fr' ), ' euros' ) );

				quittance_fmt = ( select quittance_remplir( quittance_fmt, bailleur_denomination, adresse_bailleur, locataire_denomination, adresse_locataire, 
					date_debut_quittance::text, date_fin_quittance::text, date_paiement_quittance::text, date_emission_quittance::text, lieux_quittance, 
					loyer_hc::text, provision_charges::text, montant_total::text, montant_total_lettre, quittance_periode ) );
				
			end if;
			
			-- WRITE
			quittance_nom_fichier = 'quittance_loc_id_' || locataire_id || locataire_nom_prenom ||quittance_periode || '.pdf';

			insert into quittance ( fk_locataire, ts_date_emission, periode_couverte, contenu, nom_fichier) values 
			( locataire_id, date_emission_quittance, quittance_periode, quittance_fmt, replace( quittance_nom_fichier, ' ', '_' ) );
  
		raise notice 'Quittance >> Début période : %, Fin Période : %.', date_debut_quittance , date_fin_quittance ; 
		raise notice 'Quittance >> Date Paiement : %.', date_paiement_quittance; 
		raise notice 'Quittance Periode >> %.', quittance_periode; 
		raise notice 'Quittance >> Loyer HC : %, provision charges : %, Loyer Total : %.',  loyer_hc, provision_charges, montant_total;

		mois_quittance_en_cours = ( select mois_quittance_en_cours + interval '1 month' ); 

		if TO_CHAR( mois_quittance_en_cours, 'YYYY-MM')> TO_CHAR( date_fin_generation_quittances, 'YYYY-MM') then
			exit generation_quittances;
		end if;

	end loop;
 end
$$;


ALTER FUNCTION primmo_bash_prod.quittance_generer(locataire_id integer) OWNER TO yannick;

--
-- Name: quittance_periode_arret(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.quittance_periode_arret(locataire_id integer) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	declare 
		date_fin_bail date;
		d date;
	BEGIN
		date_fin_bail = date_fin_bail( locataire_id );
		
		if date_fin_bail is not null then
			d = date_fin_bail; 
		else
			d = current_date;
		end if;

		return to_char( d, 'YYYY-MM' );
	END
$$;


ALTER FUNCTION primmo_bash_prod.quittance_periode_arret(locataire_id integer) OWNER TO yannick;

--
-- Name: FUNCTION quittance_periode_arret(locataire_id integer); Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON FUNCTION primmo_bash_prod.quittance_periode_arret(locataire_id integer) IS 'HELPER FUNCTION. Renvoi la période d''arret des quittances. Si fin de bail connu : la période d''arrêt est la date de fin de bail. Sinon, on s''arrete à la période courrante';


--
-- Name: quittance_remplir(text, text, text, text, text, text, text, text, text, text, text, text, text, text, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.quittance_remplir(quittance_fmt text, bailleur_denomination text, adresse_bailleur text, locataire_denomination text, adresse_locataire text, date_debut_quittance text, date_fin_quittance text, date_paiement_quittance text, date_emission_quittance text, lieux_quittance text, loyer_hc text, provision_charges text, montant_total text, montant_total_lettre text, periode_couverte text) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
begin
		-- substitution des variables et enregistrement
		select replace( quittance_fmt, '{{ bailleur_denomination }}', bailleur_denomination ) into quittance_fmt;
		select replace( quittance_fmt, '{{ bailleur_adresse }}', adresse_bailleur ) into quittance_fmt;
		select replace( quittance_fmt, '{{ locataire_denomination }}', locataire_denomination ) into quittance_fmt;
		select replace( quittance_fmt, '{{ locataire_adresse }}', adresse_locataire ) into quittance_fmt;

		select replace( quittance_fmt, '{{ periode_couverte }}', periode_couverte ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_debut_periode }}', date_debut_quittance ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_fin_periode }}', date_fin_quittance ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_date_paiement }}', date_paiement_quittance ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_date_emission }}', date_emission_quittance ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_lieux }}', lieux_quittance ) into quittance_fmt;

		select replace( quittance_fmt, '{{ quittance_montant_loyer_hc }}', loyer_hc ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_montant_provision_charges }}', provision_charges ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_montant_total }}', montant_total ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_montant_total_lettres }}', montant_total_lettre ) into quittance_fmt;

		return quittance_fmt;
	END;
$$;


ALTER FUNCTION primmo_bash_prod.quittance_remplir(quittance_fmt text, bailleur_denomination text, adresse_bailleur text, locataire_denomination text, adresse_locataire text, date_debut_quittance text, date_fin_quittance text, date_paiement_quittance text, date_emission_quittance text, lieux_quittance text, loyer_hc text, provision_charges text, montant_total text, montant_total_lettre text, periode_couverte text) OWNER TO yannick;

--
-- Name: quittance_statut_from_gum(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.quittance_statut_from_gum() RETURNS TABLE(statut text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod', 'public'
    AS $$
 	 WITH loc AS (
		select 
			l.id,
			nom, 
			prenom,
			count( q.id ) nb_quittance,
			max( q.periode_couverte )  derniere_quittance
		from primmo_bash_prod.locataire l
		LEFT OUTER JOIN primmo_bash_prod.quittance q
		ON q.fk_locataire = l.id
		GROUP BY l.id
		order by id
	) SELECT 
		concat( 
			'> ', l.nom, ' ', prenom, '. ',
			CASE WHEN nb_quittance = 0 THEN 
				'QUITTANCABLE ! Aucune Quittance trouvée'
			ELSE 
				CASE WHEN primmo_bash_prod.quittance_periode_arret( l.id ) = derniere_quittance THEN 
						concat( 'A jour. ', l.nb_quittance, ' Quittance(s)' )
					WHEN primmo_bash_prod.quittance_periode_arret( l.id ) > derniere_quittance THEN
						concat( 'QUITTANCABLE !. ', l.nb_quittance, ' Quittance(s). Dernière ( ', derniere_quittance, ' )' )
					ELSE
						'Functionnal Error. Improvable Business Rule  Design'
					END 
			END,
			' ',
			':', l.id
		)
	FROM loc l;
$$;


ALTER FUNCTION primmo_bash_prod.quittance_statut_from_gum() OWNER TO yannick;

--
-- Name: FUNCTION quittance_statut_from_gum(); Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON FUNCTION primmo_bash_prod.quittance_statut_from_gum() IS 'FUNCTION. Attestation Assurance Resp. Civile. Cette fonction génère l''email de relance en cas de defaut / alerte / péremption. Elle gère aussi le template à utiliser.';


--
-- Name: regularisation_creer_pour_locataire(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.regularisation_creer_pour_locataire(locataire_id integer) RETURNS primmo_bash_prod.regularisation_out_type
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
  montant_regul numeric := 0;
  oResult regularisation_out_type;
 begin
	raise notice 'FONCTION regularisation_creer_pour_locataire ( version standart - pas forfait, de moyenne ... ). ';
	-- PRE CONDITIONS & SORTIES ...


	if not regularisation_precondition_calcul( locataire_id ) then
		oResult.msg = 'KO - Les préconditions pour un appel de charge, réel ou fictif ne sont pas remplies pour le locataire : ' || locataire_id || '. ( voir notifications / logs ).';
		oResult.value = null; 
		return oResult;
	end if;
  

  -- regularisation_moteur_de_calcul = fonction en tronc commun avec est_pertinente
  PERFORM regularisation_moteur_de_calcul( locataire_id, 'calcul' );
  

  montant_regul = ( select credit_bailleur_sur_provision from regularisation where FK_COLOCATAIRE = locataire_id ORDER BY id DESC LIMIT 1 ); 

  raise notice 'A REGLER : %', montant_regul;
  
  oResult.msg = 'Nouvelle régularisation créee ';
  oResult.value = montant_regul;
  return oResult;
end
$$;


ALTER FUNCTION primmo_bash_prod.regularisation_creer_pour_locataire(locataire_id integer) OWNER TO yannick;

--
-- Name: regularisation_est_pertinente(integer, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.regularisation_est_pertinente(id_locataire integer, date_regul text DEFAULT now()) RETURNS boolean
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
	tab_char text = E'\t';
 	locataire_existe boolean;
   	est_pertinent boolean = false;
	est_cloture boolean;
    id_regul integer;
	date_debut_bail date;
	date_fin_bail date;
	periode_locataire_a_recouvrir daterange; 
	periode_charges daterange;
 BEGIN
	 RAISE notice 'FONCTION : Charges Sont Pertinentes.';
	
	-- PRECONDITIONS & SORTIES
	 SELECT EXISTS ( SELECT id FROM locataire AS c WHERE id = id_locataire ) INTO locataire_existe ;
	 IF NOT locataire_existe THEN 
	 	RAISE EXCEPTION '% Le locataire demandé n''existe pas  ...', tab_char;
	 END IF;
	
	 est_cloture = ( SELECT est_charge_cloture FROM locataire AS c WHERE id = id_locataire );
	 if est_cloture then 
	 	return false;
	 end if;
	
	 if charges_sont_cloturables( id_locataire) then 
	 	RAISE notice '% Charges cloturables, donc pertinentes.', tab_char;
	 	return true;
	 end if;
		
	-- selection de la periode la plus élargie possible des charges disponibles
	periode_charges  = ( select daterange( min( lower( periode ) ), max( upper( periode ) ) ) from charges where EST_FRACTIONNABLE );
	
	-- absence de charges
	if upper( periode_charges ) - lower( periode_charges ) is null THEN
		RAISE notice '% Aucunes charges disponibles. Régularisation non pertinente.', tab_char;
		return false;
	end if;
	
	id_regul = ( select max(id) from TEST.REGULARISATION where FK_COLOCATAIRE = id_locataire );
	IF id_regul IS NOT NULL THEN
		-- contient au moin un type de charge
		-- pour ceux absents remonter dans les regul eventuellement jusqu'au début du bail
		raise notice '% Regularisation trouvée pour le locataire : %', id_locataire, tab_char; 
		raise notice '% Lancement de l''analyse de la situation : Appel de la fonction  regularisation_moteur_de_calcul...', tab_char;
	
		RETURN regularisation_moteur_de_calcul( id_locataire, 'est_pertinent' );
	else  
		-- pas de régul. On cherche des dates de facture supérieures à la date de début de bail du locataire
		date_debut_bail = ( select lower( PERIODE_OCCUPATION  ) from TEST.COLOCATAIRE C where id = id_locataire );

		raise notice '% Regularisation non trouvée pour le locataire : %', id_locataire, tab_char;
		raise notice '% Utilisation du début de bail pour la recherche de pertinence : %', date_debut_bail, tab_char;
	
		date_fin_bail = date_fin_bail( id_locataire );

		if date_fin_bail is not null then
			periode_locataire_a_recouvrir = daterange( date_debut_bail, date_fin_bail );
		else					
			periode_locataire_a_recouvrir = daterange( date_debut_bail, current_date );
		end if;

		est_pertinent = periode_locataire_a_recouvrir && periode_charges;
		raise notice '% periode_locataire_a_recouvrir : %, periode_charges : %, est_pertinent : %.', periode_locataire_a_recouvrir, periode_charges, est_pertinent, tab_char;

		RETURN est_pertinent;
	end if;
 end 
$$;


ALTER FUNCTION primmo_bash_prod.regularisation_est_pertinente(id_locataire integer, date_regul text) OWNER TO yannick;

--
-- Name: regularisation_est_presente(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.regularisation_est_presente(locataire_id integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER PARALLEL SAFE
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
   regularisation_existe boolean;
 begin
	RAISE notice 'FONCTION : regularisation_est_presente.';

	select exists( select count(*) from regularisation where fk_locataire = locataire_id having count(*) > 0 ) into regularisation_existe;
	raise notice 'regularisation_existe : %', regularisation_existe;
   
	return regularisation_existe;
 end
$$;


ALTER FUNCTION primmo_bash_prod.regularisation_est_presente(locataire_id integer) OWNER TO yannick;

--
-- Name: regularisation_moteur_de_calcul(integer, text, date); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.regularisation_moteur_de_calcul(locataire_id integer, algo_type text, d date DEFAULT NULL::date) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	DECLARE
		c integer; -- charge / used by the foreach LOOP
  		r record;
  		row_count int = 0;
  	  	nb_loc int;
		nb_jour int = 0;
  	   	montant_j numeric;
  	    montant_ind_j numeric := 0;
  	    montant_ind_total numeric := 0;
		provisions_payees numeric;
		regularisation_existe boolean;
		regularisation_est_cloturable boolean;
	 	id_old_regularisation int;
	 	id_new_regularisation int;
		ligne_regularisation_type int = 1;
	 	date_regul date = now();
	 	date_debut_bail date;
	 	date_fin_bail date;
	 	date_debut_iteration date;
	 	date_fin_iteration date;
	 	date_arret_charge date;
	 	d_current date;
	 	date_max date = null;
	 	periode_charges daterange;
	    total_reel numeric := 0;
	    total_global numeric := 0;
	    total_global_ind numeric:= 0;
	    type_charges integer[] = ARRAY[ 1, 2, 3, 8888, 9999 ]; -- appeler la table de config // ARRAY[ 1, 2, 3, 9999 ];
	BEGIN
	raise notice 'FONCTION : regularisation_moteur_de_calcul';

	regularisation_est_cloturable = charges_sont_cloturables( locataire_id );
	regularisation_existe := regularisation_est_presente( locataire_id );

	id_old_regularisation = ( select max(id) from TEST.REGULARISATION where fk_locataire = locataire_id );
	select lower ( periode_occupation ), upper ( periode_occupation ) INTO date_debut_bail, date_fin_bail from locataire where id = locataire_id;

	IF algo_type = 'calcul' THEN 
		provisions_payees = calcul_provisions_payees( locataire_id, current_date );

		insert into regularisation ( fk_locataire, ts_date_regularisation, total_charges_provisionnees ) values
		( locataire_id, date_regul, provisions_payees ) returning id into id_new_regularisation;
	
	   	if regularisation_est_cloturable THEN 
	    	raise notice 'Regularisation Cloturables OU Date Fin Bail not null ( non cloturable mais bail terminé ): Date Fin Iteration = date_fin_bail';
	    	date_fin_iteration = date_fin_bail;	
		end if;
			 
	END IF;

	<<types_charges>>
	FOREACH c IN ARRAY type_charges
	LOOP
		select daterange( min( lower( periode ) ), max( upper( periode ) ) ) into periode_charges from charges where fk_type_charge = c AND EST_FRACTIONNABLE;
	/*
		IF date_fin_bail IS NOT NULL THEN
			periode_charges = '[ lower( periode_charges ), date_fin_bail ]'::daterange; 
		END IF;*/
	 
		IF algo_type = 'calcul' THEN
			IF NOT regularisation_est_cloturable THEN 
				date_fin_iteration = upper( periode_charges );
				
				IF date_fin_bail IS NOT NULL AND date_fin_bail <@ periode_charges THEN
					date_fin_iteration = date_fin_bail;
				END IF;
			END IF;
		
			IF NOT regularisation_est_cloturable AND date_fin_bail IS NOT NULL THEN 
				date_fin_iteration = date_fin_bail;
			END IF;
		END IF;
		
		IF regularisation_existe THEN 
			raise notice 'Regul Existe : %', id_old_regularisation;
		
			-- si un type de charge est absent
			IF NOT EXISTS ( SELECT fk_type_charge FROM ligne_regularisation WHERE fk_type_charge = c AND fk_regularisation = id_old_regularisation ) THEN 			
				raise notice 'Le type charge : % : est absent de la dernière régularisation : %', c, id_old_regularisation;
				raise notice 'Recherche dans les anciennes régularisations ...';
				-- on cherche dans les regularisation précédentes

				row_count = 0;
				FOR r IN EXECUTE format( '
					SELECT 
						r.id as id_regul, lr.id as id_lr, ( lr.ts_date_arret + INTERVAL ''1 DAY'' ) as date_arret, lr.fk_type_charge as type_charge 
					from regularisation AS r 
					INNER JOIN ligne_regularisation AS lr ON r.id = lr.fk_regularisation 
					WHERE r.fk_locataire = %s and lr.fk_type_charge = %s
					ORDER BY r.id DESC',  locataire_id, c )
				LOOP 
					--RAISE NOTICE 'REGUL ID : %, Type Charge : %, Date arrêt : %, periode_charges : %', r.id_regul, r.type_charge, r.date_arret, periode_charges;
					raise notice 'Type charge : %, trouvé dans une ancienne régularisation : %,  ligne : %', c, r.id_regul, r.id_lr;
				
					row_count = row_count + 1;
				
					IF date_fin_bail IS NULL THEN
						raise notice 'Bail en cours ...';
						IF  r.date_arret::date + 1 <@ periode_charges THEN
							raise notice 'L apériode du type charge inclus la deernière  date arret du type charge + 1  ...';
							CASE 
								WHEN algo_type = 'est_pertinent' THEN 
										RETURN TRUE;
								WHEN algo_type = 'calcul' THEN 
										date_debut_iteration = r.date_arret::date + 1;
							END CASE;
						END IF; 
					ELSE
						raise notice 'Bail terminé ...';
						IF  r.date_arret::date + 1 <@ periode_charges AND r.date_arret::date + 1 < date_fin_bail THEN 
							raise notice 'La dernière date d arret du type charge + 1 jour précède la fin du bail et est incluse dans la période élargie du type charge  ...';						
							CASE 
								WHEN algo_type = 'est_pertinent' THEN 
										RETURN TRUE;
								WHEN algo_type = 'calcul' THEN 
										date_debut_iteration = r.date_arret::date + 1;
							END CASE;
						ELSE
							raise notice 'La date arret de la période élargie de validité du type de charge est postérieure à la date de fin de bail. RAF  ';
							continue types_charges;
						END IF; 
					END IF; 	
				END LOOP;
							
				-- absence totale du type de charge dans les régularisations précédentes
				IF row_count = 0 THEN
 
					raise notice 'Aucune régularisation n''intègre ce type de charge';
					raise notice 'Type charge : %, non trouvé dans aucune régul, recherche sur date de début du bail. Periode charge : , %', c, periode_charges;
			
					IF lower_inf( periode_charges ) OR upper_inf( periode_charges ) THEN
							CASE 
								WHEN algo_type = 'est_pertinent' THEN
									CONTINUE;
								WHEN algo_type = 'calcul' THEN
									date_debut_iteration = date_debut_bail;										
							END CASE;
					ELSE 
						IF  date_debut_bail::date <@ periode_charges THEN 
							CASE 
								WHEN algo_type = 'est_pertinent' THEN
									RETURN TRUE;
								WHEN algo_type = 'calcul' THEN
									date_debut_iteration = date_debut_bail;										
							END CASE;
						END IF;
					END IF;					
				END IF;

			ELSE
				raise notice 'Le type charge : % : est présent dans la dernière régularisation : %', c, id_old_regularisation;
			
				SELECT ts_date_arret INTO date_arret_charge FROM ligne_regularisation WHERE fk_type_charge = c AND fk_regularisation = id_old_regularisation;
			
				IF date_arret_charge::date + 1 <@ periode_charges THEN 
					raise notice 'Une nouvelle facture est disponible, sur la période de charge suivante : %', periode_charges;
					CASE 
						WHEN algo_type = 'est_pertinent' THEN 
							IF date_arret_charge::date + 1 < date_fin_bail OR date_fin_bail IS NULL THEN 
								raise notice 'Bail en cours, ou date_arret_charge < date_fin_bail';
								RETURN TRUE;
							ELSE
								raise notice 'Bail Terminé ( Type de charge couvert sur la période du bail )';
								CONTINUE; -- erreur ? CONTINUE  ?
							END IF;
						WHEN algo_type = 'calcul' THEN
							IF DATE_FIN_BAIL IS NOT NULL AND date_arret_charge = date_fin_bail THEN
								raise notice 'Bail Terminé ( Type de charge couvert sur la période du bail ) ... RAF'; 
								CONTINUE;
							END IF;
						
							date_debut_iteration = date_arret_charge + 1;
						
							IF date_fin_bail IS NOT NULL THEN 
								date_fin_iteration = date_fin_bail;
							ELSE 
								date_fin_iteration = upper( periode_charges );
							END IF;
					END CASE;
				ELSE
					raise notice 'Pas de nouvelles facture disponible';
					CONTINUE;
					/*
					CASE 
						WHEN algo_type = 'est_pertinent' THEN NULL; -- ON doit laisser l'algo avancer
						WHEN algo_type = 'calcul' THEN 
							raise notice 'RAF - Continue LOOP !';
							CONTINUE;	
					END CASE;
					*/
				END IF;			
			END IF;			
		
		ELSE 
			raise notice 'Aucune Regularisation Trouvée';
			date_debut_iteration = date_debut_bail;
		END IF; 
	
	   
	    IF algo_type = 'calcul' THEN
	    	d_current = date_debut_iteration;

	    	<<periode>>
	 		LOOP -- temporelle : sur la période ( date debut --- date fin )
				-- Specifique Charges Individuelles Exceptionnelles
				if c = 9999 then
					total_reel = ( select sum( montant ) from charges c where fk_type_charge = 9999 and daterange( date_debut_iteration, date_fin_iteration ) @> c.date_emission::date );	

					if total_reel is not null then 
						insert into ligne_regularisation( fk_regularisation, fk_type_charge, fk_ligne_regularisation_type, montant_total, montant_individuel ) 
			        	values  ( id_new_regularisation, c, ligne_regularisation_type, total_reel, total_reel );
					end if;

					exit periode;
				end if; 

				nb_jour = nb_jour + 1 ;

		    	nb_loc = ( select nb_locataires_present( d_current ) );	
		        montant_j  = ( select montant_journalier from charges where d_current::date <@ periode::daterange and fk_type_charge = c );

				-- pas de facture sur la période, on base le calcul sur un montant arbitraire / forfaitaire / moyenné
				if montant_j is null then 

					raise notice '---- Pas de facture disponible';
					-- dans le cas de l'eau, montant forfaitaire individuel et journalier.
					case when c = 1 then
						raise notice '---- EAU : on se base sur un montant forfaitaire journalier & individuel';
						montant_j  = ( select montant_forfaitaire_journalier_individuel from type_charge where id = c );

						ligne_regularisation_type = 2;
						total_reel = total_reel + montant_j;
          				montant_ind_total = montant_ind_total + montant_j;
						-- calculer le montant journalier moyen sur la periode du bail
	
						

					-- ( cas initial ) on utilise le montant journalier basé sur une facturation réelle
					else
					  raise notice '---- ELEC / GAZ : on se base sur le plus haut montant journalier connu sur la période du bail. CE qui donne un certain reflet de la saisonnalité et optimise ( peu ) la valorisation.';

					  montant_j = ( select max( montant_journalier ) from charges where fk_type_charge = c and periode && ( select periode_occupation from locataire where id = locataire_id ) );

					  total_reel = total_reel + montant_j;
			          montant_ind_j = montant_j / nb_loc; -- on divise le montant de la charge par le nb de locataires du jour
			          montant_ind_total = montant_ind_total + montant_ind_j;
		     	  end case;

				else
					-- pour le cas ou le montant journalier de base est défini
					  total_reel = total_reel + montant_j;
			          montant_ind_j = montant_j / nb_loc; -- on divise le montant de la charge par le nb de locataires du jour
			          montant_ind_total = montant_ind_total + montant_ind_j;
				end if;


				--select * from charges where '2024-05-02'::date <@ periode; and fk_type_charge = 1;
		        raise notice 'NB LOCATAIRE : %, montant jour : %, type_charge : %, DATE MAX : %', nb_loc, montant_j, c, date_max;

	     	  	IF d_current = date_fin_iteration THEN
	     	  		raise notice 'd_current = date_fin_iteration';
	     	  		date_fin_iteration = d_current;
					date_max = d_current;
	     	  	END IF;
		         
		     	  raise notice 'MJ ........ %', montant_j;
		     	  raise notice 'Montant Ind J ........ %', montant_ind_j;
		      	  raise notice 'Montant Ind Total ........ %', montant_ind_total;
		       	  raise notice 'Montant Total Réel ........ %', total_reel;
		     	  raise notice 'TYPE CHARGE : %, DATE courante: %, date debut iter : %, date fin iter : %', c, d_current, date_debut_iteration, date_fin_iteration;
		          raise notice 'DATE MAX : %', date_max;      
		
        		-- si on a une date arret > date debut iteration, on peut ajouter la ligne regul
				if date_max is not null and date_max >= date_debut_iteration AND total_reel > 0.00::numeric then
			       		
	       			raise notice 'LIGNE REGUL INSERT';
		       		       		
			        insert into ligne_regularisation( fk_regularisation, fk_type_charge, fk_ligne_regularisation_type, montant_total, montant_individuel, ts_date_arret ) 
			        values  ( id_new_regularisation, c, ligne_regularisation_type, total_reel, montant_ind_total, date_max );
	
				end if;
		       
				EXIT periode when d_current = date_fin_iteration;

		        d_current = d_current + 1;
      		END LOOP; -- sur période
 		
			/* TODO : Traiter le cas des charges facturées directement au locataire */

      		raise notice 'Type charge : %, Date debut bail : %, Date fin bail : %, Debut Iteration : %, Fin Iteration : %, date courante dans la boucle : %', c, date_debut_bail, date_fin_bail, date_debut_iteration, date_fin_iteration, d_current;   
      
			ligne_regularisation_type = 1; -- on réinitialise à la valeur par défault
      		total_reel = 0;
		    montant_ind_total = 0;
		    date_max = null;
			nb_jour = 0 ;
   
			raise notice '/////////////////////////////////////////////////////////////';
			raise notice '/////////////////////////////////////////////////////////////';
 		END IF; 
	END LOOP; 

	IF algo_type = 'est_pertinent' THEN
 		-- aucune pertinence trouvée dans la boucle précédente, dédiées aux charges
 		RETURN false;
 	END IF; 

	IF algo_type = 'calcul' THEN
		-- TODO : recherche des charges INDIVIDUELLES
	end if;	

  	select sum( montant_total), sum( montant_individuel ) into total_global, total_global_ind from ligne_regularisation where fk_regularisation = id_new_regularisation;
  
	--montant_regul = total_global - total_global_ind;
	update regularisation set 
	 	total_charges_reelles_individuelles = total_global_ind,
		total_charges_reelles_globalles = total_global
  	where id = id_new_regularisation;

 	raise notice 'TOTAL GLOBAL: %', total_global; 
	raise notice 'TOTAL GLOBAL INDIVIDUALISE : %', total_global_ind; 
	raise notice 'PROVISION REGLEE : %', provisions_payees;
  	
    RETURN TRUE;
	END
$$;


ALTER FUNCTION primmo_bash_prod.regularisation_moteur_de_calcul(locataire_id integer, algo_type text, d date) OWNER TO yannick;

--
-- Name: regularisation_precondition_calcul(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.regularisation_precondition_calcul(locataire_id integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 begin
	raise notice 'FONCTION : regularisation_precondition_calcul ( commune a un appel de charge réel / fictif ).';

	if charges_sont_cloturees( locataire_id ) then
		raise notice 'CHARGES DEJA CLOTUREES. LOCATAIRE : %', locataire_id; 
		return false;
	end if;

	if not regularisation_est_pertinente( locataire_id ) then
		raise notice 'Pas de nouvelles charges à impacter au locataire : %', locataire_id; 
		return false;
	end if;

	return true;
 end
$$;


ALTER FUNCTION primmo_bash_prod.regularisation_precondition_calcul(locataire_id integer) OWNER TO yannick;

--
-- Name: regularisations_pertinentes(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.regularisations_pertinentes() RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER PARALLEL SAFE
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
 begin
	
 end
$$;


ALTER FUNCTION primmo_bash_prod.regularisations_pertinentes() OWNER TO yannick;

--
-- Name: remplir_quittance(text, text, text, text, text, text, text, text, text, text, text, text, text, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.remplir_quittance(quittance_fmt text, bailleur_denomination text, adresse_bailleur text, locataire_denomination text, adresse_locataire text, date_debut_quittance text, date_fin_quittance text, date_paiement_quittance text, date_emission_quittance text, lieux_quittance text, loyer_hc text, provision_charges text, montant_total text, montant_total_lettre text) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'test'
    AS $$
begin
		-- substitution des variables et enregistrement
		select replace( quittance_fmt, '{{ bailleur_denomination }}', bailleur_denomination ) into quittance_fmt;
		select replace( quittance_fmt, '{{ bailleur_adresse }}', adresse_bailleur ) into quittance_fmt;
		select replace( quittance_fmt, '{{ locataire_denomination }}', locataire_denomination ) into quittance_fmt;
		select replace( quittance_fmt, '{{ locataire_adresse }}', adresse_locataire ) into quittance_fmt;

		select replace( quittance_fmt, '{{ quittance_debut_periode }}', date_debut_quittance ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_fin_periode }}', date_fin_quittance ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_date_paiement }}', date_paiement_quittance ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_date_emission }}', date_emission_quittance ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_lieux }}', lieux_quittance ) into quittance_fmt;

		select replace( quittance_fmt, '{{ quittance_montant_loyer_hc }}', loyer_hc ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_montant_provision_charges }}', provision_charges ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_montant_total }}', montant_total ) into quittance_fmt;
		select replace( quittance_fmt, '{{ quittance_montant_total_lettres }}', montant_total_lettre ) into quittance_fmt;

		return quittance_fmt;
	END;
$$;


ALTER FUNCTION primmo_bash_prod.remplir_quittance(quittance_fmt text, bailleur_denomination text, adresse_bailleur text, locataire_denomination text, adresse_locataire text, date_debut_quittance text, date_fin_quittance text, date_paiement_quittance text, date_emission_quittance text, lieux_quittance text, loyer_hc text, provision_charges text, montant_total text, montant_total_lettre text) OWNER TO yannick;

--
-- Name: total_loyer_payes_hc_a_date(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.total_loyer_payes_hc_a_date(locataire_id integer) RETURNS numeric
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
  date_debut_calcul date;
  date_fin_calcul date;
  date_fin_bail date;
  m numeric;
 BEGIN
	 raise notice 'FONCTION : calcul du total des loyer hc payésà date';

	select upper( periode_occupation ) into date_fin_calcul from primmo_bash_prod.locataire where id = locataire_id;

	if date_fin_calcul is null then
		 date_fin_calcul = current_date;
	end if;

	select loyer_mensuel_hc * ( extract( years from age (date_fin_calcul, lower( periode_occupation )  ) ) * 12 )
	    +
    ( loyer_mensuel_hc * extract( month from age ( date_fin_calcul, lower( periode_occupation )  ) ) )
    	+
    ( ( loyer_mensuel_hc / 30.5 ) * extract( day from age( date_fin_calcul, lower( periode_occupation )  ) ) )
		into m
	from primmo_bash_prod.locataire  
	where id = locataire_id;

   return m;
 end
$$;


ALTER FUNCTION primmo_bash_prod.total_loyer_payes_hc_a_date(locataire_id integer) OWNER TO yannick;

--
-- Name: total_provisions_payees_a_date(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.total_provisions_payees_a_date(locataire_id integer) RETURNS numeric
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
  date_debut_calcul date;
  date_fin_calcul date;
  date_fin_bail date;
  m numeric;
 BEGIN
	 raise notice 'FONCTION : calcul du total des charges provisionnées à date';

	select upper( periode_occupation ) into date_fin_calcul from primmo_bash_prod.locataire where id = locataire_id;

	if date_fin_calcul is null then
		 date_fin_calcul = current_date;
		raise notice 'Calcul des provisions payées depuis le début du bail jusqu''à : %', date_fin_calcul;
	else
		raise notice 'Calcul des provisions payées depuis le début du bail jusqu''à la fin du bail : %', date_fin_calcul;
	end if;

	select provision_charge_mensuelle * ( extract( years from age (date_fin_calcul, lower( periode_occupation )  ) ) * 12 )
	    +
    ( provision_charge_mensuelle * extract( month from age ( date_fin_calcul, lower( periode_occupation )  ) ) )
    	+
    ( ( provision_charge_mensuelle / 30.5 ) * extract( day from age( date_fin_calcul, lower( periode_occupation )  ) ) )
		into m
	from primmo_bash_prod.locataire  
	where id = locataire_id;

   return m;
 end
$$;


ALTER FUNCTION primmo_bash_prod.total_provisions_payees_a_date(locataire_id integer) OWNER TO yannick;

--
-- Name: verbose_duration_bail(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.verbose_duration_bail(locataire_id integer) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
  date_fin_calcul date;
  prefix text = '';
  msg text;
 BEGIN
	 raise notice 'FONCTION : verbose_duration_bail';

	select upper( periode_occupation ) into date_fin_calcul from primmo_bash_prod.locataire where id = locataire_id;

	if date_fin_calcul is null then
		 date_fin_calcul = current_date;
		 prefix = 'BIP : ';
	end if;

	select 
		case when extract( years from age ( date_fin_calcul, lower( periode_occupation ) ) ) > 0 then 
			extract( years from age ( date_fin_calcul, lower( periode_occupation ) ) ) || ' Année(s), '   
		else '' end
	    ||
    	extract( month from age ( date_fin_calcul, lower( periode_occupation ) ) ) || ' Mois, '
    	||
   		extract( day from age( date_fin_calcul, lower( periode_occupation ) ) ) || ' Jour( s )'
	into msg
	from primmo_bash_prod.locataire  
	where id = locataire_id;

		--select upper( periode_occupation ) - lower( periode_occupation )as duration from primmo_bash_prod.locataire;

   return prefix || msg;
 end
$$;


ALTER FUNCTION primmo_bash_prod.verbose_duration_bail(locataire_id integer) OWNER TO yannick;

--
-- Name: verifier_factures_sont_adjacentes(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.verifier_factures_sont_adjacentes() RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER PARALLEL SAFE
    SET search_path TO 'primmo_bash_prod'
    AS $$
 DECLARE
   
 BEGIN
     RAISE NOTICE 'FUNCTION : verifier_factures_sont_adjacentes WKS !';
RETURN TRUE;
END
$$;


ALTER FUNCTION primmo_bash_prod.verifier_factures_sont_adjacentes() OWNER TO yannick;

--
-- Name: actif; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.actif (
    id integer NOT NULL,
    fk_bien integer,
    label text NOT NULL,
    surface smallint NOT NULL,
    adresse text,
    est_a_assurer boolean DEFAULT true NOT NULL,
    note text
);


ALTER TABLE primmo_bash_prod.actif OWNER TO yannick;

--
-- Name: actif_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.actif ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.actif_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: assurance_resp_civ; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.assurance_resp_civ (
    id integer NOT NULL,
    fk_locataire integer,
    ts_date_emission date DEFAULT CURRENT_DATE NOT NULL,
    periode_assuree daterange NOT NULL,
    adresse_assuree text,
    emetteur text,
    est_reconduction_tacite boolean DEFAULT false,
    note text
);


ALTER TABLE primmo_bash_prod.assurance_resp_civ OWNER TO yannick;

--
-- Name: assurance_resp_civ_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.assurance_resp_civ ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.assurance_resp_civ_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: assurance_resp_civ_relance; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.assurance_resp_civ_relance (
    id integer NOT NULL,
    fk_locataire integer,
    ts_date_relance timestamp with time zone DEFAULT now() NOT NULL,
    email_corps text NOT NULL,
    note text
);


ALTER TABLE primmo_bash_prod.assurance_resp_civ_relance OWNER TO yannick;

--
-- Name: assurance_resp_civ_relance_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.assurance_resp_civ_relance ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.assurance_resp_civ_relance_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: bien; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.bien (
    id integer NOT NULL,
    fk_compte smallint,
    label text NOT NULL,
    surface_totale smallint NOT NULL,
    mise_en_service date NOT NULL,
    teom numeric,
    config public.hstore,
    note text
);


ALTER TABLE primmo_bash_prod.bien OWNER TO yannick;

--
-- Name: bien_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.bien ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.bien_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: charges; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.charges (
    id integer NOT NULL,
    fk_type_charge smallint NOT NULL,
    fk_locataire integer,
    fk_bien integer,
    date_emission timestamp with time zone NOT NULL,
    periode daterange,
    montant numeric NOT NULL,
    nb_jours smallint GENERATED ALWAYS AS ((upper(periode) - lower(periode))) STORED,
    montant_journalier real GENERATED ALWAYS AS ((montant / ((upper(periode) - lower(periode)))::numeric)) STORED,
    reference_facture text,
    contenu public.pdf,
    file_name text,
    note text,
    CONSTRAINT periode_not_null CHECK ((((fk_type_charge = 9999) AND (periode IS NULL)) OR ((fk_type_charge <> 9999) AND (periode IS NOT NULL))))
);


ALTER TABLE primmo_bash_prod.charges OWNER TO yannick;

--
-- Name: charges_fk_type_charge_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE SEQUENCE primmo_bash_prod.charges_fk_type_charge_seq
    AS smallint
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE primmo_bash_prod.charges_fk_type_charge_seq OWNER TO yannick;

--
-- Name: charges_fk_type_charge_seq; Type: SEQUENCE OWNED BY; Schema: primmo_bash_prod; Owner: yannick
--

ALTER SEQUENCE primmo_bash_prod.charges_fk_type_charge_seq OWNED BY primmo_bash_prod.charges.fk_type_charge;


--
-- Name: charges_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.charges ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.charges_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: compte; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.compte (
    id integer NOT NULL,
    label text NOT NULL,
    ts_created_at timestamp without time zone DEFAULT now() NOT NULL,
    fk_created_by smallint,
    config public.hstore,
    note text NOT NULL
);


ALTER TABLE primmo_bash_prod.compte OWNER TO yannick;

--
-- Name: compte_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.compte ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.compte_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ligne_regularisation_fk_ligne_regularisation_type_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE SEQUENCE primmo_bash_prod.ligne_regularisation_fk_ligne_regularisation_type_seq
    AS smallint
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE primmo_bash_prod.ligne_regularisation_fk_ligne_regularisation_type_seq OWNER TO yannick;

--
-- Name: ligne_regularisation_fk_ligne_regularisation_type_seq; Type: SEQUENCE OWNED BY; Schema: primmo_bash_prod; Owner: yannick
--

ALTER SEQUENCE primmo_bash_prod.ligne_regularisation_fk_ligne_regularisation_type_seq OWNED BY primmo_bash_prod.ligne_regularisation.fk_ligne_regularisation_type;


--
-- Name: ligne_regularisation_fk_regularisation_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE SEQUENCE primmo_bash_prod.ligne_regularisation_fk_regularisation_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE primmo_bash_prod.ligne_regularisation_fk_regularisation_seq OWNER TO yannick;

--
-- Name: ligne_regularisation_fk_regularisation_seq; Type: SEQUENCE OWNED BY; Schema: primmo_bash_prod; Owner: yannick
--

ALTER SEQUENCE primmo_bash_prod.ligne_regularisation_fk_regularisation_seq OWNED BY primmo_bash_prod.ligne_regularisation.fk_regularisation;


--
-- Name: ligne_regularisation_fk_type_charge_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE SEQUENCE primmo_bash_prod.ligne_regularisation_fk_type_charge_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE primmo_bash_prod.ligne_regularisation_fk_type_charge_seq OWNER TO yannick;

--
-- Name: ligne_regularisation_fk_type_charge_seq; Type: SEQUENCE OWNED BY; Schema: primmo_bash_prod; Owner: yannick
--

ALTER SEQUENCE primmo_bash_prod.ligne_regularisation_fk_type_charge_seq OWNED BY primmo_bash_prod.ligne_regularisation.fk_type_charge;


--
-- Name: ligne_regularisation_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.ligne_regularisation ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.ligne_regularisation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ligne_regularisation_type; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.ligne_regularisation_type (
    id smallint NOT NULL,
    label text NOT NULL,
    note text
);


ALTER TABLE primmo_bash_prod.ligne_regularisation_type OWNER TO yannick;

--
-- Name: ligne_regularisation_type_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE SEQUENCE primmo_bash_prod.ligne_regularisation_type_id_seq
    AS smallint
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE primmo_bash_prod.ligne_regularisation_type_id_seq OWNER TO yannick;

--
-- Name: ligne_regularisation_type_id_seq; Type: SEQUENCE OWNED BY; Schema: primmo_bash_prod; Owner: yannick
--

ALTER SEQUENCE primmo_bash_prod.ligne_regularisation_type_id_seq OWNED BY primmo_bash_prod.ligne_regularisation_type.id;


--
-- Name: locataire; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.locataire (
    id integer NOT NULL,
    denomination primmo_bash_prod.denomination DEFAULT 'Mr'::primmo_bash_prod.denomination NOT NULL,
    prenom text NOT NULL,
    nom text NOT NULL,
    email text,
    fk_actif integer,
    periode_occupation daterange NOT NULL,
    loyer_mensuel_hc numeric NOT NULL,
    montant_caution numeric NOT NULL,
    provision_charge_mensuelle numeric NOT NULL,
    loyer_total numeric GENERATED ALWAYS AS ((loyer_mensuel_hc + provision_charge_mensuelle)) STORED,
    date_depart_reelle date,
    date_cloturabilite_effective date,
    est_entree_directe boolean DEFAULT true NOT NULL,
    est_charge_cloturable boolean DEFAULT false NOT NULL,
    est_charge_cloture boolean DEFAULT false NOT NULL,
    note text
);


ALTER TABLE primmo_bash_prod.locataire OWNER TO yannick;

--
-- Name: locataire_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.locataire ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.locataire_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: locataire_loue_actif; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.locataire_loue_actif (
    id integer NOT NULL,
    fk_locataire integer,
    fk_actif integer,
    bail public.lo,
    periode_occupation daterange NOT NULL,
    loyer_mensuel_hc numeric NOT NULL,
    montant_caution numeric NOT NULL,
    provision_charge_mensuelle numeric NOT NULL,
    loyer_total numeric GENERATED ALWAYS AS ((loyer_mensuel_hc + provision_charge_mensuelle)) STORED,
    date_depart_reelle date,
    date_cloturabilite_effective date,
    est_entree_directe boolean DEFAULT true NOT NULL,
    note text
);


ALTER TABLE primmo_bash_prod.locataire_loue_actif OWNER TO yannick;

--
-- Name: locataire_loue_actif_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.locataire_loue_actif ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.locataire_loue_actif_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: location; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.location (
    id integer NOT NULL,
    fk_locataire integer,
    fk_actif integer,
    bail public.lo,
    periode_occupation daterange NOT NULL,
    loyer_mensuel_hc numeric NOT NULL,
    montant_caution numeric NOT NULL,
    provision_charge_mensuelle numeric NOT NULL,
    loyer_total numeric GENERATED ALWAYS AS ((loyer_mensuel_hc + provision_charge_mensuelle)) STORED,
    date_depart_reelle date,
    date_cloturabilite_effective date,
    est_entree_directe boolean DEFAULT true NOT NULL,
    note text
);


ALTER TABLE primmo_bash_prod.location OWNER TO yannick;

--
-- Name: location_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.location ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.location_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: personas; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.personas (
    id integer NOT NULL,
    prenom text NOT NULL,
    nom text NOT NULL,
    email text,
    note text
);


ALTER TABLE primmo_bash_prod.personas OWNER TO yannick;

--
-- Name: personas_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.personas ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.personas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: quittance; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.quittance (
    id integer NOT NULL,
    fk_locataire integer,
    ts_date_emission date DEFAULT CURRENT_DATE NOT NULL,
    periode_couverte character(7) NOT NULL,
    numero_quittance smallint NOT NULL,
    contenu text,
    nom_fichier text,
    note text
);


ALTER TABLE primmo_bash_prod.quittance OWNER TO yannick;

--
-- Name: quittance_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.quittance ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.quittance_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: quittance_numero_quittance_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE SEQUENCE primmo_bash_prod.quittance_numero_quittance_seq
    AS smallint
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE primmo_bash_prod.quittance_numero_quittance_seq OWNER TO yannick;

--
-- Name: quittance_numero_quittance_seq; Type: SEQUENCE OWNED BY; Schema: primmo_bash_prod; Owner: yannick
--

ALTER SEQUENCE primmo_bash_prod.quittance_numero_quittance_seq OWNED BY primmo_bash_prod.quittance.numero_quittance;


--
-- Name: regularisation; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.regularisation (
    id integer NOT NULL,
    fk_locataire integer NOT NULL,
    ts_date_regularisation timestamp with time zone NOT NULL,
    credit_bailleur_sur_provision numeric GENERATED ALWAYS AS ((total_charges_reelles_individuelles - total_charges_provisionnees)) STORED,
    montant_reel_demande numeric,
    total_charges_provisionnees numeric NOT NULL,
    total_charges_reelles_individuelles numeric,
    total_charges_reelles_globalles numeric,
    est_soldee boolean DEFAULT false NOT NULL,
    note text
);


ALTER TABLE primmo_bash_prod.regularisation OWNER TO yannick;

--
-- Name: TABLE regularisation; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TABLE primmo_bash_prod.regularisation IS 'Les colonnes est_forcee_* enregistrent le fait qu''une régularisation soit forcée ( avec un calcul basée, sur une moyenne réelle, arbitraire, ou sur un forfait. Dans ce cas, un arrangement a été trouvé et le recouvrement factures / période_occupation n''est pas obligatoire. Si une régularisation est forcée, elle est à priori finale. Enfin, si une régularisation est forcée, aucune ligne_regularisation ne doit exister.';


--
-- Name: regularisation_fk_locataire_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE SEQUENCE primmo_bash_prod.regularisation_fk_locataire_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE primmo_bash_prod.regularisation_fk_locataire_seq OWNER TO yannick;

--
-- Name: regularisation_fk_locataire_seq; Type: SEQUENCE OWNED BY; Schema: primmo_bash_prod; Owner: yannick
--

ALTER SEQUENCE primmo_bash_prod.regularisation_fk_locataire_seq OWNED BY primmo_bash_prod.regularisation.fk_locataire;


--
-- Name: regularisation_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.regularisation ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.regularisation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: regularisation_statut; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.regularisation_statut (
    id integer NOT NULL,
    label text NOT NULL,
    note text
);


ALTER TABLE primmo_bash_prod.regularisation_statut OWNER TO yannick;

--
-- Name: regularisation_statut_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.regularisation_statut ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.regularisation_statut_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: reservation; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.reservation (
    id integer NOT NULL,
    fk_actif integer,
    denomination_reservataire text NOT NULL,
    ts_date_creation date DEFAULT CURRENT_DATE NOT NULL,
    delais_validite_j integer DEFAULT 30 NOT NULL,
    montant_arrhes numeric DEFAULT 100.00 NOT NULL,
    note text
);


ALTER TABLE primmo_bash_prod.reservation OWNER TO yannick;

--
-- Name: reservation_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.reservation ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.reservation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: type_charge; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.type_charge (
    id integer NOT NULL,
    label text NOT NULL,
    montant_forfaitaire_journalier_individuel numeric,
    note text
);


ALTER TABLE primmo_bash_prod.type_charge OWNER TO yannick;

--
-- Name: type_charge_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.type_charge ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.type_charge_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: users; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.users (
    id integer NOT NULL,
    fk_compte smallint,
    nom text NOT NULL,
    prenom text NOT NULL,
    email character(255) NOT NULL,
    password character(255) NOT NULL,
    note text NOT NULL
);


ALTER TABLE primmo_bash_prod.users OWNER TO yannick;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.users ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: charges fk_type_charge; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.charges ALTER COLUMN fk_type_charge SET DEFAULT nextval('primmo_bash_prod.charges_fk_type_charge_seq'::regclass);


--
-- Name: ligne_regularisation fk_regularisation; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.ligne_regularisation ALTER COLUMN fk_regularisation SET DEFAULT nextval('primmo_bash_prod.ligne_regularisation_fk_regularisation_seq'::regclass);


--
-- Name: ligne_regularisation fk_type_charge; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.ligne_regularisation ALTER COLUMN fk_type_charge SET DEFAULT nextval('primmo_bash_prod.ligne_regularisation_fk_type_charge_seq'::regclass);


--
-- Name: ligne_regularisation fk_ligne_regularisation_type; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.ligne_regularisation ALTER COLUMN fk_ligne_regularisation_type SET DEFAULT nextval('primmo_bash_prod.ligne_regularisation_fk_ligne_regularisation_type_seq'::regclass);


--
-- Name: ligne_regularisation_type id; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.ligne_regularisation_type ALTER COLUMN id SET DEFAULT nextval('primmo_bash_prod.ligne_regularisation_type_id_seq'::regclass);


--
-- Name: quittance numero_quittance; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.quittance ALTER COLUMN numero_quittance SET DEFAULT nextval('primmo_bash_prod.quittance_numero_quittance_seq'::regclass);


--
-- Name: regularisation fk_locataire; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.regularisation ALTER COLUMN fk_locataire SET DEFAULT nextval('primmo_bash_prod.regularisation_fk_locataire_seq'::regclass);


--
-- Data for Name: actif; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.actif (id, fk_bien, label, surface, adresse, est_a_assurer, note) FROM stdin;
1	1	Chambre 1	20	30 rue du Maréchal Foch, N°7, Chambre 1, 37 270 Montlouis sur Loire	t	La plus grande ( + confort, - prix ( non bloquant )). Au RDC ( facile d'accès ), proche porte entrée. Atout charme ( sol travertin, grande cheminée ornementale, mobilier qualitatif. Nég : prix, proche PE. 
2	1	Chambre 2	16	30 rue du Maréchal Foch, N°7, Chambre 2, 37 270 Montlouis sur Loire	t	Taille moyenne. 1er Et. Accès partagée avec 3 chambres. Charme : sol parquet rustique. Jolie Cheminée. Murs finition vynile. Nég : sous escalier.
3	1	Chambre 3	14	30 rue du Maréchal Foch, N°7, Chambre 3, 37 270 Montlouis sur Loire	t	Taille moyenne. 1er Et. Accès partagée avec 3 chambres. Charme : sol parquet rustique. Niche avec bureau intégré. Vue jardin. Nég : Collée SDB + cloison ch4
4	1	Chambre 4	14	30 rue du Maréchal Foch, N°7, Chambre 4, 37 270 Montlouis sur Loire	t	Taille moyenne. 1er Et. Accès partagée avec 3 chambres. Charme : sol parquet rustique. Sous bassement mûr en pierre. Vue jardin. Nég : cloison ch3
5	1	Chambre 5	10	30 rue du Maréchal Foch, N°7, Chambre 5, 37 270 Montlouis sur Loire	t	La plus petite. 2nd Et. Accès partagée avec 3 chambres. Charme : sous rampant. Grand rangement. Idéal petit budget / étudiant ( calme, prix ) / pied à terre. Nég : ?
6	1	Chambre 6	18	30 rue du Maréchal Foch, N°7, Chambre 6, 37 270 Montlouis sur Loire	t	Taille moyenne. 2nd Et. Accès partagée avec 3 chambres. Charme : sous rampant partiel, volumes intéressant, rangement, belle vue dégagée en hauteur, Nég : ?
7	1	Chambre 7	19	30 rue du Maréchal Foch, N°7, Chambre 7, 37 270 Montlouis sur Loire	t	
8	2	Studio 1	38	30 rue du Maréchal Foch, Studio 1, 37 270 Montlouis sur Loire	t	
9	2	Studio 2	30	30 rue du Maréchal Foch, Studio 2, 37 270 Montlouis sur Loire	t	
10	2	Studio 3	20	30 rue du Maréchal Foch, Studio 3, 37 270 Montlouis sur Loire	t	
11	2	Studio 4	20	30 rue du Maréchal Foch, Studio 4, 37 270 Montlouis sur Loire	t	
12	2	Studio 5	28	30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire	t	
13	2	Studio 6	22	30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire	t	
14	3	Appt 1	35	38 rue Grande, Apt 1, 36 800 Saint Gaultier	t	T2 - 1er logement situé sous les combles, côté jardin. Combles ayant servies d'atelier
15	3	Appt 2	43	38 rue Grande, Apt 2, 36 800 Saint Gaultier	t	T2 - Dans la tour, au premier palier.
16	3	Appt B	29	38 rue Grande, Apt B, 36 800 Saint Gaultier	t	T1 - Ex projet Air B'n'B. Situé au dessus de l'ancienne bouquinerie
17	3	Appt 3	36	38 rue Grande, Apt 3, 36 800 Saint Gaultier	t	DUPLEX. Dans la tour, au premier palier.
18	3	Appt 4	36	38 rue Grande, Apt 4, 36 800 Saint Gaultier	t	Au RDC, dans le bâtiment côté jardin.
19	3	Appt 6	40	38 rue Grande, Apt 6, 36 800 Saint Gaultier	t	T3 - 1er logement situé sous les combles, côté jardin. Combles ayant servies d'atelier
20	3	Commerce 1	36	38 rue Grande, MMA, 36 800 Saint Gaultier	t	MMA ...
21	3	Commerce 2	30	36 rue Grande 36 800 Saint Gaultier	t	Ex bouquinerie. Située au 36 rue Grande ...
22	3	Garage 1	20	rue du centre, Garage 1, 36 800 Saint Gaultier	f	
23	3	Garage 2	20	rue du centre, Garage 2, 36 800 Saint Gaultier	f	
24	3	Grande Comble	100		f	Potentiel.
25	3	Petite Comble	100		f	Potentiel. Actuellement Atelier.
26	3	Petit Cellier	30		f	Potentiel. Sous Appt 6. Réserve locataire Appt 4.
27	3	Grand Cellier	50		f	Potentiel. Sous Appt 1. Réserve locataire Appt 4.
28	4	Studio RDC	29		t	RDC.
29	4	Duplex 1er	60		t	Duplex...
\.


--
-- Data for Name: assurance_resp_civ; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.assurance_resp_civ (id, fk_locataire, ts_date_emission, periode_assuree, adresse_assuree, emetteur, est_reconduction_tacite, note) FROM stdin;
1	1	2025-05-09	[2025-05-09,2025-12-29)		Crédit Agricole	f	
2	2	2024-08-01	[2024-01-13,2025-04-01)		Macif	f	
3	3	2025-05-09	[2025-05-09,2025-12-29)		Crédit Agricole	f	
4	4	2024-03-13	[2024-03-15,2025-01-01)		MatMut	f	
5	5	2023-09-16	[2023-09-17,2024-09-18)		Lemonade	f	
6	6	2023-06-05	[2023-06-05,2024-06-05)		Acheel	f	
7	7	2021-12-18	[2021-12-15,2022-04-02)		Macif	f	
10	10	2021-07-06	[2021-07-08,2022-07-02)		Banque Populaire ( Val de France )	f	
11	11	2022-12-06	[2022-07-19,2023-07-20)		Crédit Mutuel	f	
12	11	2021-07-13	[2021-07-19,2022-07-20)		Crédit Mutuel	f	
13	13	2021-08-18	[2021-08-28,2022-08-28)		Allianz	f	
14	14	2023-12-15	[2023-12-14,2024-12-15)		CIC	f	
15	15	2023-12-13	[2023-12-14,2024-12-15)		Lemonade	f	
16	16	2024-02-19	[2024-02-03,2025-03-03)		Crédit Mutuel	f	
17	18	2024-04-03	[2024-04-06,)		MAIF	f	
18	19	2024-04-22	[2024-04-23,2025-04-23)		Direct Assurance	f	
19	20	2024-10-07	[2024-10-23,2025-09-11)		GMF	f	
20	21	2024-10-07	[2024-10-28,2025-10-28)		GMF	f	
21	22	2024-10-24	[2024-10-28,2025-10-28)		Cardiff IARD	f	
22	24	2025-02-24	[2025-02-24,2026-02-24)		Allianz	f	
23	27	2021-09-06	[2021-09-06,2022-09-05)		Mutuelle de Poitiers Assurance	f	
24	28	2022-07-18	[2022-07-21,2023-07-02)		AXA	f	
25	29	2022-07-18	[2022-07-21,2023-07-02)		Macif	f	
26	30	2023-05-10	[2023-05-10,2024-02-02)		GMF	f	
27	30	2025-02-27	[2025-02-27,2026-03-06)		Crédit Agricole	f	
28	31	2024-09-07	[2024-09-07,)		MACIF	f	
29	33	2025-02-28	[2025-02-28,2026-02-02)		AXA	f	
30	38	2021-07-06	[2021-07-06,2022-07-02)		Filiassur	f	
31	38	2025-01-03	[2025-02-01,2026-02-01)		La Banque Postale Assurance	f	
32	39	2023-11-20	[2023-06-01,2024-06-02)		MMA	f	
8	9	2022-02-25	[2024-05-29,2025-05-29)		MatMut	f	
9	9	2023-10-22	[2024-05-29,2025-05-29)		MatMut	f	
33	18	2025-05-22	[2025-01-01,)		MAIF	f	
34	19	2024-11-26	[2024-11-26,2026-01-01)		Banque Populaire	f	
35	32	2025-05-22	[2024-10-01,2025-10-01)		AXA	f	
36	2	2025-05-22	[2025-04-01,)		Macif	f	
37	5	2025-05-22	[2024-09-17,2025-09-17)		Lemonade	f	
38	39	2025-06-05	[2025-06-01,2026-06-02)		MMA	f	
39	25	2025-05-19	[2025-05-30,2026-05-01)		Thélem	f	
\.


--
-- Data for Name: assurance_resp_civ_relance; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.assurance_resp_civ_relance (id, fk_locataire, ts_date_relance, email_corps, note) FROM stdin;
28	23	2025-05-22 11:49:52.48847+02	Bonjour **Melle Beya Lucie**,   \n\n\n\naprès recherche, l'attestation d'assurance habitation ne figure pas dans votre dossier locatif.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement,  \n\n\nLors de votre demande, merci de bien préciser l'adresse suivante :  \n\n**30 rue du Maréchal Foch, N°7, Chambre 1, 37 270 Montlouis sur Loire**  \n\n  \n \nPour rappel, l'absence d'attestation d'assurance habitation est un *motif de résiliation du bail*.  \n\n\nMerci d'avance de votre compréhension et de votre réactivité,   \n\nCordialement    \nMr Yannick Le Tallec  	\N
29	32	2025-05-22 11:49:54.018056+02	Bonjour **Mr Gaillard Vivien**,   \n\n\n\naprès recherche, l'attestation d'assurance habitation ne figure pas dans votre dossier locatif.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement,  \n\n\nLors de votre demande, merci de bien préciser l'adresse suivante :  \n\n**38 rue Grande, Apt 2, 36 800 Saint Gaultier**  \n\n  \n \nPour rappel, l'absence d'attestation d'assurance habitation est un *motif de résiliation du bail*.  \n\n\nMerci d'avance de votre compréhension et de votre réactivité,   \n\nCordialement    \nMr Yannick Le Tallec  	\N
32	5	2025-05-22 11:49:57.751783+02	Bonjour **Mr Pigné Anthonin**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : **2023-09-16**, par  **Lemonade**.  \nest arriveé à son terme depuis le **2024-09-18**.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   \n\n\nPour votre demande, merci de bien indiquer l'adresse suivante :  \n\n**30 rue du Maréchal Foch, Studio 1, 37 270 Montlouis sur Loire**  \n\n  \n\nEn vous souhaitant une bonne réception   \nCordialement   \nMr Yannick Le Tallec  	\N
33	2	2025-05-22 11:49:59.093485+02	Bonjour **Mr Renard Jerôme**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : **2024-08-01**, par  **Macif**.  \nest arriveé à son terme depuis le **2025-04-01**.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   \n\n\nPour votre demande, merci de bien indiquer l'adresse suivante :  \n\n**30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire**  \n\n  \n\nEn vous souhaitant une bonne réception   \nCordialement   \nMr Yannick Le Tallec  	\N
34	19	2025-05-22 11:50:00.686728+02	Bonjour **Mr Rognat Denis**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : **2024-04-22**, par  **Direct Assurance**.  \nest arriveé à son terme depuis le **2025-04-23**.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   \n\n\nPour votre demande, merci de bien indiquer l'adresse suivante :  \n\n**30 rue du Maréchal Foch, N°7, Chambre 6, 37 270 Montlouis sur Loire**  \n\n  \n\nEn vous souhaitant une bonne réception   \nCordialement   \nMr Yannick Le Tallec  	\N
35	18	2025-05-22 11:50:02.360077+02	Bonjour **Mr Marida Vincent**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : **2024-04-03**, par  **MAIF**.  \nest arriveé à son terme depuis le **2025-04-06**.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   \n\n\nPour votre demande, merci de bien indiquer l'adresse suivante :  \n\n**30 rue du Maréchal Foch, N°7, Chambre 2, 37 270 Montlouis sur Loire**  \n\n  \n\nEn vous souhaitant une bonne réception   \nCordialement   \nMr Yannick Le Tallec  	\N
36	39	2025-05-22 15:31:24.416973+02	Bonjour **Mme Seve de Jardin Erika**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : **2023-11-20**, par  **MMA**.  \nest arriveé à son terme depuis le **2024-06-02**.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   \n\n\nPour votre demande, merci de bien indiquer l'adresse suivante :  \n\n**38 rue Grande, Apt 1, 36 800 Saint Gaultier**  \n\n  \n\nEn vous souhaitant une bonne réception   \nCordialement   \nMr Yannick Le Tallec  	\N
\.


--
-- Data for Name: bien; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.bien (id, fk_compte, label, surface_totale, mise_en_service, teom, config, note) FROM stdin;
4	\N	Thouars	180	2021-05-01	\N	"quittance_tpl"=>"# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : {{ periode_couverte }}  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **{{ bailleur_denomination }}**  \n\nAdresse du bailleur : *{{ bailleur_adresse }}*  \n\nNom et Prénom du locataire : **{{ locataire_denomination }}**  \n\nAdresse du locataire : *{{ locataire_adresse }}*  \n\n\n> Je soussigné,  *{{ bailleur_denomination }}*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *{{ quittance_montant_total }}* euros ( *{{ quittance_montant_total_lettres }}* ), au titre du paiement du loyer et des charges pour la période de location du *{{ quittance_debut_periode }}* au *{{ quittance_fin_periode }}*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **{{ quittance_montant_loyer_hc }}** euros\n\n+ Provisions Charges : **{{ quittance_montant_provision_charges }}** euros\n\n+ Total : **{{ quittance_montant_total }}** euros\n\n\n\nDate de réception du paiement : **{{ quittance_date_paiement }}**  \n\n*********\n\nFait à : *{{ quittance_lieux }}*\n\nLe : *{{ quittance_date_emission }}*\n\nSignature bailleur  :\n\n![](./Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}", "quittance_lieux"=>"Thouars", "bailleur_adresse"=>"30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire", "propriete_adresse"=>"25 bis rue de la Porte au µPRévost, 79 100 Thouars", "assurance_email_alerte_tpl"=>"Bonjour **{{ locataire_denomination }}**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : {{ date_emission }}, et émise par : **{{ assurance_emetteur }}**,  \narrive bientôt à son terme.  \n\n\nPour éviter toute situation délicate, merci d'anticiper et de mettre à jour votre situation rapidement ( à minima **avant le {{ date_expiration }}** ),  \n\n\nPour votre demande, merci d'indiquer l'adresse suivante :  \n\n**{{ actif_adresse }}**  \n\n  \n\n\nEn vous souhaitant une bonne réception  \nDans l'attente de votre attestation renouvellée,  \n\n\nCordialement  \n{{ bailleur_denomination }}", "assurance_email_perime_tpl"=>"Bonjour **{{ locataire_denomination }}**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : **{{ date_emission }}**, par  **{{ assurance_emetteur }}**.  \nest arriveé à son terme depuis le **{{ date_expiration }}**.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   \n\n\nPour votre demande, merci de bien indiquer l'adresse suivante :  \n\n**{{ actif_adresse }}**  \n\n  \n\nEn vous souhaitant une bonne réception   \nCordialement   \n{{ bailleur_denomination }}  ", "assurance_email_default_tpl"=>"Bonjour **{{ locataire_denomination }}**,   \n\n\n\naprès recherche, l'attestation d'assurance habitation ne figure pas dans votre dossier locatif.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement,  \n\n\nLors de votre demande, merci de bien préciser l'adresse suivante :  \n\n**{{ actif_adresse }}**  \n\n  \n \nPour rappel, l'absence d'attestation d'assurance habitation est un *motif de résiliation du bail*.  \n\n\nMerci d'avance de votre compréhension et de votre réactivité,   \n\nCordialement    \n{{ bailleur_denomination }}  ", "bailleur_denomination_sociale"=>"SCI Kolenmen. Gérant : Mr Yannick Le Tallec"	Ensemble de 2 apartements ( RDC : studio 29 m2, Et : Duplex : 63 m2 ). Cave en sous sol.
1	\N	Montlouis Maison	200	2023-12-01	911	"quittance_tpl"=>"# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : {{ periode_couverte }}  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **{{ bailleur_denomination }}**  \n\nAdresse du bailleur : *{{ bailleur_adresse }}*  \n\nNom et Prénom du locataire : **{{ locataire_denomination }}**  \n\nAdresse du locataire : *{{ locataire_adresse }}*  \n\n\n> Je soussigné,  *{{ bailleur_denomination }}*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *{{ quittance_montant_total }}* euros ( *{{ quittance_montant_total_lettres }}* ), au titre du paiement du loyer et des charges pour la période de location du *{{ quittance_debut_periode }}* au *{{ quittance_fin_periode }}*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **{{ quittance_montant_loyer_hc }}** euros\n\n+ Provisions Charges : **{{ quittance_montant_provision_charges }}** euros\n\n+ Total : **{{ quittance_montant_total }}** euros\n\n\n\nDate de réception du paiement : **{{ quittance_date_paiement }}**  \n\n*********\n\nFait à : *{{ quittance_lieux }}*\n\nLe : *{{ quittance_date_emission }}*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}", "quittance_lieux"=>"Montlouis sur Loire", "bailleur_adresse"=>"30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire", "propriete_adresse"=>"30 rue du Maréchal Foch, N°7, 37 270 Montlouis sur Loire", "quittance_email_tpl"=>"Bonjour,  \n  \n  \n  \n  \nvous trouverez en PJ les quittances demandées.  \nVous en souhaitant une bonne réception.  \n  \n  \n  \n  \nCordialement,  \n\n\n", "charges_obligatoires"=>"1,2,3", "assurance_email_alerte_tpl"=>"Bonjour **{{ locataire_denomination }}**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : {{ date_emission }}, et émise par : **{{ assurance_emetteur }}**,  \narrive bientôt à son terme.  \n\n\nPour éviter toute situation délicate, merci d'anticiper et de mettre à jour votre situation rapidement ( à minima **avant le {{ date_expiration }}** ),  \n\n\nPour votre demande, merci d'indiquer l'adresse suivante :  \n\n**{{ actif_adresse }}**  \n\n  \n\n\nEn vous souhaitant une bonne réception  \nDans l'attente de votre attestation renouvellée,  \n\n\nCordialement  \n{{ bailleur_denomination }}", "assurance_email_perime_tpl"=>"Bonjour **{{ locataire_denomination }}**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : **{{ date_emission }}**, par  **{{ assurance_emetteur }}**.  \nest arriveé à son terme depuis le **{{ date_expiration }}**.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   \n\n\nPour votre demande, merci de bien indiquer l'adresse suivante :  \n\n**{{ actif_adresse }}**  \n\n  \n\nEn vous souhaitant une bonne réception   \nCordialement   \n{{ bailleur_denomination }}  ", "assurance_email_default_tpl"=>"Bonjour **{{ locataire_denomination }}**,   \n\n\n\naprès recherche, l'attestation d'assurance habitation ne figure pas dans votre dossier locatif.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement,  \n\n\nLors de votre demande, merci de bien préciser l'adresse suivante :  \n\n**{{ actif_adresse }}**  \n\n  \n \nPour rappel, l'absence d'attestation d'assurance habitation est un *motif de résiliation du bail*.  \n\n\nMerci d'avance de votre compréhension et de votre réactivité,   \n\nCordialement    \n{{ bailleur_denomination }}  ", "bailleur_denomination_sociale"=>"Mr Yannick Le Tallec"	Colocation de 7 chambres
2	\N	Montlouis Atelier	180	2022-07-01	\N	"quittance_tpl"=>"# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : {{ periode_couverte }}  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **{{ bailleur_denomination }}**  \n\nAdresse du bailleur : *{{ bailleur_adresse }}*  \n\nNom et Prénom du locataire : **{{ locataire_denomination }}**  \n\nAdresse du locataire : *{{ locataire_adresse }}*  \n\n\n> Je soussigné,  *{{ bailleur_denomination }}*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *{{ quittance_montant_total }}* euros ( *{{ quittance_montant_total_lettres }}* ), au titre du paiement du loyer et des charges pour la période de location du *{{ quittance_debut_periode }}* au *{{ quittance_fin_periode }}*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **{{ quittance_montant_loyer_hc }}** euros\n\n+ Provisions Charges : **{{ quittance_montant_provision_charges }}** euros\n\n+ Total : **{{ quittance_montant_total }}** euros\n\n\n\nDate de réception du paiement : **{{ quittance_date_paiement }}**  \n\n*********\n\nFait à : *{{ quittance_lieux }}*\n\nLe : *{{ quittance_date_emission }}*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}", "quittance_lieux"=>"Montlouis sur Loire", "bailleur_adresse"=>"30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire", "propriete_adresse"=>"30 rue du Maréchal Foch, 37 270 Montlouis sur Loire", "quittance_email_tpl"=>"Bonjour,  \n  \n  \n  \n  \nvous trouverez en PJ les quittances demandées.  \nVous en souhaitant une bonne réception.  \n  \n  \n  \n  \nCordialement,  \n\n\n", "assurance_email_alerte_tpl"=>"Bonjour **{{ locataire_denomination }}**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : {{ date_emission }}, et émise par : **{{ assurance_emetteur }}**,  \narrive bientôt à son terme.  \n\n\nPour éviter toute situation délicate, merci d'anticiper et de mettre à jour votre situation rapidement ( à minima **avant le {{ date_expiration }}** ),  \n\n\nPour votre demande, merci d'indiquer l'adresse suivante :  \n\n**{{ actif_adresse }}**  \n\n  \n\n\nEn vous souhaitant une bonne réception  \nDans l'attente de votre attestation renouvellée,  \n\n\nCordialement  \n{{ bailleur_denomination }}", "assurance_email_perime_tpl"=>"Bonjour **{{ locataire_denomination }}**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : **{{ date_emission }}**, par  **{{ assurance_emetteur }}**.  \nest arriveé à son terme depuis le **{{ date_expiration }}**.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   \n\n\nPour votre demande, merci de bien indiquer l'adresse suivante :  \n\n**{{ actif_adresse }}**  \n\n  \n\nEn vous souhaitant une bonne réception   \nCordialement   \n{{ bailleur_denomination }}  ", "assurance_email_default_tpl"=>"Bonjour **{{ locataire_denomination }}**,   \n\n\n\naprès recherche, l'attestation d'assurance habitation ne figure pas dans votre dossier locatif.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement,  \n\n\nLors de votre demande, merci de bien préciser l'adresse suivante :  \n\n**{{ actif_adresse }}**  \n\n  \n \nPour rappel, l'absence d'attestation d'assurance habitation est un *motif de résiliation du bail*.  \n\n\nMerci d'avance de votre compréhension et de votre réactivité,   \n\nCordialement    \n{{ bailleur_denomination }}  ", "bailleur_denomination_sociale"=>"Mr Yannick Le Tallec"	Ensemble de 6 studios découpés dans ancien atelier
3	\N	Saint Gaultier	180	2022-07-01	\N	"quittance_tpl"=>"# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : {{ periode_couverte }}  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **{{ bailleur_denomination }}**  \n\nAdresse du bailleur : *{{ bailleur_adresse }}*  \n\nNom et Prénom du locataire : **{{ locataire_denomination }}**  \n\nAdresse du locataire : *{{ locataire_adresse }}*  \n\n\n> Je soussigné,  *{{ bailleur_denomination }}*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *{{ quittance_montant_total }}* euros ( *{{ quittance_montant_total_lettres }}* ), au titre du paiement du loyer et des charges pour la période de location du *{{ quittance_debut_periode }}* au *{{ quittance_fin_periode }}*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **{{ quittance_montant_loyer_hc }}** euros\n\n+ Provisions Charges : **{{ quittance_montant_provision_charges }}** euros\n\n+ Total : **{{ quittance_montant_total }}** euros\n\n\n\nDate de réception du paiement : **{{ quittance_date_paiement }}**  \n\n*********\n\nFait à : *{{ quittance_lieux }}*\n\nLe : *{{ quittance_date_emission }}*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}", "quittance_lieux"=>"Saint Gaultier", "bailleur_adresse"=>"30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire", "propriete_adresse"=>"38 rue Grande, 36 800 Saint Gaultier", "quittance_email_tpl"=>"Bonjour,  \n  \n  \n  \n  \nvous trouverez en PJ les quittances demandées.  \nVous en souhaitant une bonne réception.  \n  \n  \n  \n  \nCordialement,  \n\n\n", "assurance_email_alerte_tpl"=>"Bonjour **{{ locataire_denomination }}**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : {{ date_emission }}, et émise par : **{{ assurance_emetteur }}**,  \narrive bientôt à son terme.  \n\n\nPour éviter toute situation délicate, merci d'anticiper et de mettre à jour votre situation rapidement ( à minima **avant le {{ date_expiration }}** ),  \n\n\nPour votre demande, merci d'indiquer l'adresse suivante :  \n\n**{{ actif_adresse }}**  \n\n  \n\n\nEn vous souhaitant une bonne réception  \nDans l'attente de votre attestation renouvellée,  \n\n\nCordialement  \n{{ bailleur_denomination }}", "assurance_email_perime_tpl"=>"Bonjour **{{ locataire_denomination }}**,  \n\n\npour information, l'attestation d'assurance habitation que vous nous avez fourni le : **{{ date_emission }}**, par  **{{ assurance_emetteur }}**.  \nest arriveé à son terme depuis le **{{ date_expiration }}**.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   \n\n\nPour votre demande, merci de bien indiquer l'adresse suivante :  \n\n**{{ actif_adresse }}**  \n\n  \n\nEn vous souhaitant une bonne réception   \nCordialement   \n{{ bailleur_denomination }}  ", "assurance_email_default_tpl"=>"Bonjour **{{ locataire_denomination }}**,   \n\n\n\naprès recherche, l'attestation d'assurance habitation ne figure pas dans votre dossier locatif.  \n\n\nPour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement,  \n\n\nLors de votre demande, merci de bien préciser l'adresse suivante :  \n\n**{{ actif_adresse }}**  \n\n  \n \nPour rappel, l'absence d'attestation d'assurance habitation est un *motif de résiliation du bail*.  \n\n\nMerci d'avance de votre compréhension et de votre réactivité,   \n\nCordialement    \n{{ bailleur_denomination }}  ", "bailleur_denomination_sociale"=>"Mr Yannick Le Tallec"	Ensemble de logements ( 2 garages, 6 apartements, 2 commerces et réserve de croissance en comble de 125m2 environs.
\.


--
-- Data for Name: charges; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.charges (id, fk_type_charge, fk_locataire, fk_bien, date_emission, periode, montant, reference_facture, contenu, file_name, note) FROM stdin;
1	1	\N	1	2023-11-21 00:00:00+01	[2022-10-04,2023-08-22)	98.30	\N	\N	\N	réelle
2	1	\N	1	2024-05-10 00:00:00+02	[2023-08-22,2024-09-16)	527.80	\N	\N	\N	estimative
3	2	\N	1	2023-12-15 00:00:00+01	[2023-11-04,2023-12-04)	246.17	\N	\N	Energie - a4J3W000000mxaW.pdf	
4	2	\N	1	2024-01-15 00:00:00+01	[2023-12-04,2024-01-04)	395.72	\N	\N	Energie - a4J3W000000ndor.pdf	
5	2	\N	1	2024-02-15 00:00:00+01	[2024-01-04,2024-02-04)	532.75	\N	\N	Energie - a4J3W0000015CCJ.pdf	
6	2	\N	1	2024-03-15 00:00:00+01	[2024-02-04,2024-03-04)	373.25	\N	\N	Energie - a4J3W0000015w3z.pdf	
7	2	\N	1	2024-04-15 00:00:00+02	[2024-03-04,2024-04-04)	273.27	\N	\N	Energie - a4J3W0000016gLB.pdf	
8	2	\N	1	2024-05-15 00:00:00+02	[2024-04-04,2024-05-04)	197.25	\N	\N	Energie - a4J3W000000alry.pdf	
9	2	\N	1	2024-06-15 00:00:00+02	[2024-05-04,2024-06-04)	113.11	\N	\N	Energie - a4J3W000000bUh9.pdf	
10	2	\N	1	2024-07-15 00:00:00+02	[2024-06-04,2024-07-04)	65.65	\N	\N	Energie - a4JSm000000DfOo.pdf	
11	2	\N	1	2024-08-15 00:00:00+02	[2024-07-04,2024-08-04)	48.94	\N	\N	Energie - a4JSm000000PAig.pdf	
12	2	\N	1	2024-09-15 00:00:00+02	[2024-08-04,2024-09-04)	46.00	\N	\N	Energie - a4JSm000000c0H4.pdf	
13	2	\N	1	2024-10-15 00:00:00+02	[2024-09-04,2024-10-04)	83.49	\N	\N	Energie - a4JSm000000oku8.pdf	
14	2	\N	1	2024-11-15 00:00:00+01	[2024-10-04,2024-11-04)	196.94	\N	\N	Energie - a4JSm0000010dqT.pdf	
15	2	\N	1	2024-12-15 00:00:00+01	[2024-11-04,2024-12-04)	426.63	\N	\N	Energie - a4JSm000001ECyZ.pdf	
16	2	\N	1	2025-01-15 00:00:00+01	[2024-12-04,2025-01-04)	600.11	\N	\N	Energie - a4JSm000001UZpP.pdf	
17	2	\N	1	2025-02-15 00:00:00+01	[2025-01-04,2025-02-04)	731.59	\N	\N	Energie - a4JSm000001jNhi.pdf	
18	2	\N	1	2025-03-15 00:00:00+01	[2025-02-04,2025-03-04)	557.73	\N	\N	Energie - a4JSm000001wlr1.pdf	
19	3	\N	1	2023-12-07 00:00:00+01	[2023-10-07,2023-12-06)	75.03	\N	\N	\N	\N
20	3	\N	1	2024-02-07 00:00:00+01	[2023-12-06,2024-02-06)	124.08	\N	\N	\N	\N
21	3	\N	1	2024-04-07 00:00:00+02	[2024-02-06,2024-04-06)	188.48	\N	\N	\N	\N
22	3	\N	1	2024-06-07 00:00:00+02	[2024-04-06,2024-06-06)	167.86	\N	\N	\N	\N
23	3	\N	1	2024-08-07 00:00:00+02	[2024-06-06,2024-08-06)	199.29	\N	\N	\N	\N
24	3	\N	1	2024-10-07 00:00:00+02	[2024-08-06,2024-10-06)	190.94	\N	\N	\N	\N
25	3	\N	1	2024-12-08 00:00:00+01	[2024-10-06,2024-12-06)	246.24	\N	\N	\N	\N
26	3	\N	1	2025-02-10 00:00:00+01	[2024-12-06,2025-02-06)	324.93	\N	\N	\N	\N
27	8888	\N	1	2024-05-01 00:00:00+02	[2023-01-01,2024-01-01)	1000	\N	\N	\N	\N
28	8888	\N	1	2025-05-01 00:00:00+02	[2024-01-01,2025-01-01)	1000	\N	\N	\N	\N
29	8888	\N	1	2026-05-01 00:00:00+02	[2025-01-01,2026-01-01)	1000	\N	\N	\N	\N
30	9999	1	1	2024-03-05 00:00:00+01	\N	200	\N	\N	\N	Parquet : reprises rayures
31	9999	7	1	2025-03-10 00:00:00+01	\N	246	\N	\N	\N	LRF : Ménage : couverture poussières / particules sur les murs et plafond. Parquet rayé
\.


--
-- Data for Name: compte; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.compte (id, label, ts_created_at, fk_created_by, config, note) FROM stdin;
\.


--
-- Data for Name: ligne_regularisation; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.ligne_regularisation (id, fk_regularisation, fk_type_charge, fk_ligne_regularisation_type, montant_total, montant_individuel, ts_date_arret, note) FROM stdin;
\.


--
-- Data for Name: ligne_regularisation_type; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.ligne_regularisation_type (id, label, note) FROM stdin;
1	Naturelle	Ligne de régularisation basée intégrallement sur facture.
2	Synthétique Arbitraire	Ligne de régularisation basée sur un montant journalier arbitraire.
3	Synthétique Moyenne Facture	Ligne de régularisation dont le montant individuel de la zone aveugle repose sur une moyenne des factures connues sur la propriété à date.
4	Synthétique Moyenne Bail	Ligne de régularisation dont le montant individuel de la zone aveugle repose sur une moyenne des factures connues sur le bien à date.
\.


--
-- Data for Name: locataire; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.locataire (id, denomination, prenom, nom, email, fk_actif, periode_occupation, loyer_mensuel_hc, montant_caution, provision_charge_mensuelle, date_depart_reelle, date_cloturabilite_effective, est_entree_directe, est_charge_cloturable, est_charge_cloture, note) FROM stdin;
1	Melle	Celena	Silvera	soojinren11@gmail.com	10	[2025-05-07,)	360	360	20	\N	\N	t	f	f	
2	Mr	Jerôme	Renard	fox037@gmail.com	13	[2024-01-11,)	370	370	15	\N	\N	t	f	f	
3	Mr	Mathéo	Menguy	math.menguy49@gmail.com	11	[2025-02-26,)	360	360	20	\N	\N	t	f	f	
4	Mr	Yohan	Dion	yohan.dion46@gmail.com	11	[2024-03-15,2025-02-19)	355	355	15	\N	\N	t	f	f	
5	Mr	Anthonin	Pigné	pigne.antonin@gmail.com	8	[2023-09-16,)	455	455	15	\N	\N	t	f	f	
6	Mr	Tavarez	El Farisse	el.rachid60@hotmail.fr	11	[2023-06-03,2024-02-29)	335	335	15	\N	\N	t	f	f	
7	Mr	Stéphane	Bernardini	s.bernardini99@gmail.com	12	[2021-12-15,2022-03-23)	335	335	15	\N	\N	t	f	f	
8	Mr	Aldrick	Blot	aldrick.blot@hotmail.fr	8	[2022-08-20,2023-08-27)	435	435	15	\N	\N	t	f	f	
9	Mr	Jessy	Vacher-Rouget	jessy.vacher@gmail.com	9	[2022-05-15,2025-06-01)	385	385	15	\N	\N	t	f	f	
10	Mr	Didier	Launay	didping@orange.fr	13	[2021-07-08,2023-12-31)	335	335	15	\N	\N	t	f	f	
11	Mr	Johny	Gallois	pbouchekioua@udaf37.fr	10	[2021-07-19,2024-06-01)	310	310	15	\N	\N	t	f	f	
12	Mr	Yohan	Quantin	yohan85.quentin@gmail.com	9	[2021-07-10,2022-05-08)	380	380	15	\N	\N	t	f	f	
13	Melle	Marie	Lucas		8	[2021-09-03,2022-07-08)	435	435	15	\N	\N	t	f	f	
14	Melle	Lorada	Pichon	lorada1pichon@gmail.com	2	[2023-12-12,2024-02-25)	340	680	30	\N	\N	f	f	f	
15	Mr	Billy	Banc	darksopra@gmail.com	1	[2023-12-11,2024-04-01)	450	900	30	\N	\N	t	f	f	
16	Mr	Florentin	Hucault	florentinhucault95@gmail.com	4	[2024-02-03,2024-06-07)	340	680	50	\N	\N	t	f	f	
17	Mr	Gaetan	Abessolo	gaetan.abessolo@wabtec.com	3	[2024-02-03,2024-08-27)	330	660	30	\N	\N	f	f	f	
18	Mr	Vincent	Marida	vincentmaridat9@gmail.com	2	[2024-04-06,)	340	680	50	\N	\N	t	f	f	
20	Mr	Remi	Nallet	r.nallet8@gmail.com	4	[2024-10-07,2025-03-14)	340	680	50	\N	\N	f	f	f	
21	Mr	Brice	Rostal	brice.rosta@yahoo.fr	5	[2024-10-26,2025-02-11)	280	560	50	\N	\N	f	f	f	
22	Mr	Bernardo	Perrini	parrinibernardo@gmail.com	3	[2024-11-01,2025-03-09)	340	680	50	\N	\N	f	f	f	
23	Melle	Lucie	Beya	luciebeya.athenza@gmail.com	1	[2025-02-01,)	400	800	50	\N	\N	t	f	f	
24	Mr	Chris	Boulou	wilmailkrisboulou@gmail.com	5	[2025-02-14,)	280	560	50	\N	\N	f	f	f	
25	Melle	Noémie	Bourdeau-Venault	noemiebourdeau.v@gmail.com	4	[2025-06-01,)	340	680	50	\N	\N	f	f	f	
26	Mr	Adrien	Thomas	annunaki49300@free.fr 	29	[2019-08-01,2022-07-01)	405	405	10	\N	\N	t	f	f	
27	Mr	Etienne	Du Fay de Choisinet	edufaydechoisinet@gmail.com	28	[2021-09-05,2022-07-10)	275	290	15	\N	\N	t	f	f	
28	Melle	Chloé	Guérin	c.guerin338@laposte.net	28	[2022-07-19,2024-07-18)	295	295	15	\N	\N	t	f	f	
29	Melle	Laurene	Devaux	marc.devaux0412@orange.fr	28	[2020-08-31,2021-09-05)	275	275	15	\N	\N	t	f	f	
30	Mr	Johny	Dubien	dubienjohnny4@gmail.com	29	[2023-05-11,)	435	450	15	\N	\N	t	f	f	
32	Mr	Vivien	Gaillard	vivien.gaillard07@gmail.com	15	[2024-07-27,)	360	360	30	\N	\N	t	f	f	Elec Fournie : +50€ ( total : 440 € )
33	Melle	Selma	Pirot	selmapirot53@gmail.com	16	[2025-02-27,)	320	320	15	\N	\N	t	f	f	Elec Fournie : +65€ ( total : 400 € )
34	Mme	Laurence	Leva		22	[2024-12-01,)	41.25	50	0	\N	\N	t	f	f	
35	Mr	Bruno	Chartier		23	[2024-11-21,)	41.60	50	0	\N	\N	t	f	f	
36	Sté		CORTE	contact@events37.fr	23	[2023-12-01,2024-11-02)	45.80	50	0	\N	\N	t	f	f	
37	Mr	Abdelaziz	Zimmaro		22	[2023-11-02,2024-11-21)	45.80	50	0	\N	\N	t	f	f	
38	Mr	Gérard	Lecroq		18	[2014-10-08,)	250	250	10	\N	\N	t	f	f	
40	Sté	Guy Meunier	MMA	murielle.marechal@mma.fr	20	[1991-12-17,)	250	250	17.14	\N	\N	t	f	f	
39	Mme	Erika	Seve de Jardin	boem@live.fr	14	[2016-06-01,)	259	259	20	\N	\N	t	f	f	
31	Melle	Mathilde	Champagne	m.champagne2002@gmail.com	28	[2024-09-07,2025-08-31)	335	335	15	\N	\N	t	f	f	
19	Mr	Denis	Rognat	rognatdenis@gmail.com	6	[2024-05-01,2025-07-10)	300	600	50	\N	\N	f	f	f	
\.


--
-- Data for Name: locataire_loue_actif; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.locataire_loue_actif (id, fk_locataire, fk_actif, bail, periode_occupation, loyer_mensuel_hc, montant_caution, provision_charge_mensuelle, date_depart_reelle, date_cloturabilite_effective, est_entree_directe, note) FROM stdin;
\.


--
-- Data for Name: location; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.location (id, fk_locataire, fk_actif, bail, periode_occupation, loyer_mensuel_hc, montant_caution, provision_charge_mensuelle, date_depart_reelle, date_cloturabilite_effective, est_entree_directe, note) FROM stdin;
\.


--
-- Data for Name: personas; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.personas (id, prenom, nom, email, note) FROM stdin;
\.


--
-- Data for Name: quittance; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.quittance (id, fk_locataire, ts_date_emission, periode_couverte, numero_quittance, contenu, nom_fichier, note) FROM stdin;
1	39	2025-06-06	2016-06	1	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2016-06  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2016-06-01* au *2016-06-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2016-06-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2016-06.pdf	\N
2	39	2025-06-06	2016-07	2	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2016-07  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2016-07-01* au *2016-07-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2016-07-10**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2016-07.pdf	\N
3	39	2025-06-06	2016-08	3	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2016-08  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2016-08-01* au *2016-08-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2016-08-06**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2016-08.pdf	\N
4	39	2025-06-06	2016-09	4	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2016-09  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2016-09-01* au *2016-09-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2016-09-09**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2016-09.pdf	\N
5	39	2025-06-06	2016-10	5	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2016-10  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2016-10-01* au *2016-10-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2016-10-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2016-10.pdf	\N
6	39	2025-06-06	2016-11	6	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2016-11  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2016-11-01* au *2016-11-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2016-11-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2016-11.pdf	\N
7	39	2025-06-06	2016-12	7	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2016-12  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2016-12-01* au *2016-12-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2016-12-10**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2016-12.pdf	\N
8	39	2025-06-06	2017-01	8	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2017-01  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2017-01-01* au *2017-01-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2017-01-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2017-01.pdf	\N
9	39	2025-06-06	2017-02	9	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2017-02  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2017-02-01* au *2017-02-28*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2017-02-04**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2017-02.pdf	\N
10	39	2025-06-06	2017-03	10	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2017-03  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2017-03-01* au *2017-03-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2017-03-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2017-03.pdf	\N
11	39	2025-06-06	2017-04	11	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2017-04  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2017-04-01* au *2017-04-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2017-04-06**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2017-04.pdf	\N
12	39	2025-06-06	2017-05	12	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2017-05  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2017-05-01* au *2017-05-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2017-05-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2017-05.pdf	\N
13	39	2025-06-06	2017-06	13	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2017-06  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2017-06-01* au *2017-06-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2017-06-06**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2017-06.pdf	\N
14	39	2025-06-06	2017-07	14	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2017-07  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2017-07-01* au *2017-07-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2017-07-09**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2017-07.pdf	\N
15	39	2025-06-06	2017-08	15	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2017-08  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2017-08-01* au *2017-08-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2017-08-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2017-08.pdf	\N
16	39	2025-06-06	2017-09	16	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2017-09  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2017-09-01* au *2017-09-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2017-09-06**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2017-09.pdf	\N
17	39	2025-06-06	2017-10	17	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2017-10  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2017-10-01* au *2017-10-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2017-10-08**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2017-10.pdf	\N
18	39	2025-06-06	2017-11	18	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2017-11  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2017-11-01* au *2017-11-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2017-11-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2017-11.pdf	\N
19	39	2025-06-06	2017-12	19	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2017-12  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2017-12-01* au *2017-12-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2017-12-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2017-12.pdf	\N
20	39	2025-06-06	2018-01	20	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2018-01  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2018-01-01* au *2018-01-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2018-01-04**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2018-01.pdf	\N
21	39	2025-06-06	2018-02	21	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2018-02  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2018-02-01* au *2018-02-28*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2018-02-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2018-02.pdf	\N
22	39	2025-06-06	2018-03	22	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2018-03  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2018-03-01* au *2018-03-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2018-03-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2018-03.pdf	\N
23	39	2025-06-06	2018-04	23	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2018-04  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2018-04-01* au *2018-04-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2018-04-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2018-04.pdf	\N
24	39	2025-06-06	2018-05	24	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2018-05  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2018-05-01* au *2018-05-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2018-05-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2018-05.pdf	\N
25	39	2025-06-06	2018-06	25	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2018-06  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2018-06-01* au *2018-06-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2018-06-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2018-06.pdf	\N
26	39	2025-06-06	2018-07	26	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2018-07  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2018-07-01* au *2018-07-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2018-07-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2018-07.pdf	\N
27	39	2025-06-06	2018-08	27	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2018-08  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2018-08-01* au *2018-08-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2018-08-10**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2018-08.pdf	\N
28	39	2025-06-06	2018-09	28	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2018-09  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2018-09-01* au *2018-09-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2018-09-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2018-09.pdf	\N
29	39	2025-06-06	2018-10	29	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2018-10  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2018-10-01* au *2018-10-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2018-10-09**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2018-10.pdf	\N
30	39	2025-06-06	2018-11	30	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2018-11  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2018-11-01* au *2018-11-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2018-11-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2018-11.pdf	\N
31	39	2025-06-06	2018-12	31	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2018-12  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2018-12-01* au *2018-12-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2018-12-09**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2018-12.pdf	\N
32	39	2025-06-06	2019-01	32	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2019-01  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2019-01-01* au *2019-01-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2019-01-08**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2019-01.pdf	\N
33	39	2025-06-06	2019-02	33	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2019-02  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2019-02-01* au *2019-02-28*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2019-02-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2019-02.pdf	\N
34	39	2025-06-06	2019-03	34	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2019-03  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2019-03-01* au *2019-03-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2019-03-04**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2019-03.pdf	\N
35	39	2025-06-06	2019-04	35	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2019-04  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2019-04-01* au *2019-04-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2019-04-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2019-04.pdf	\N
36	39	2025-06-06	2019-05	36	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2019-05  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2019-05-01* au *2019-05-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2019-05-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2019-05.pdf	\N
37	39	2025-06-06	2019-06	37	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2019-06  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2019-06-01* au *2019-06-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2019-06-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2019-06.pdf	\N
38	39	2025-06-06	2019-07	38	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2019-07  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2019-07-01* au *2019-07-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2019-07-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2019-07.pdf	\N
39	39	2025-06-06	2019-08	39	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2019-08  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2019-08-01* au *2019-08-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2019-08-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2019-08.pdf	\N
40	39	2025-06-06	2019-09	40	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2019-09  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2019-09-01* au *2019-09-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2019-09-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2019-09.pdf	\N
41	39	2025-06-06	2019-10	41	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2019-10  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2019-10-01* au *2019-10-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2019-10-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2019-10.pdf	\N
42	39	2025-06-06	2019-11	42	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2019-11  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2019-11-01* au *2019-11-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2019-11-04**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2019-11.pdf	\N
43	39	2025-06-06	2019-12	43	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2019-12  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2019-12-01* au *2019-12-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2019-12-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2019-12.pdf	\N
44	39	2025-06-06	2020-01	44	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2020-01  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2020-01-01* au *2020-01-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2020-01-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2020-01.pdf	\N
45	39	2025-06-06	2020-02	45	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2020-02  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2020-02-01* au *2020-02-29*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2020-02-10**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2020-02.pdf	\N
46	39	2025-06-06	2020-03	46	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2020-03  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2020-03-01* au *2020-03-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2020-03-06**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2020-03.pdf	\N
47	39	2025-06-06	2020-04	47	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2020-04  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2020-04-01* au *2020-04-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2020-04-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2020-04.pdf	\N
48	39	2025-06-06	2020-05	48	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2020-05  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2020-05-01* au *2020-05-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2020-05-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2020-05.pdf	\N
49	39	2025-06-06	2020-06	49	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2020-06  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2020-06-01* au *2020-06-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2020-06-02**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2020-06.pdf	\N
50	39	2025-06-06	2020-07	50	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2020-07  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2020-07-01* au *2020-07-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2020-07-02**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2020-07.pdf	\N
51	39	2025-06-06	2020-08	51	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2020-08  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2020-08-01* au *2020-08-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2020-08-04**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2020-08.pdf	\N
52	39	2025-06-06	2020-09	52	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2020-09  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2020-09-01* au *2020-09-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2020-09-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2020-09.pdf	\N
53	39	2025-06-06	2020-10	53	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2020-10  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2020-10-01* au *2020-10-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2020-10-06**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2020-10.pdf	\N
54	39	2025-06-06	2020-11	54	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2020-11  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2020-11-01* au *2020-11-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2020-11-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2020-11.pdf	\N
55	39	2025-06-06	2020-12	55	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2020-12  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2020-12-01* au *2020-12-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2020-12-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2020-12.pdf	\N
56	39	2025-06-06	2021-01	56	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2021-01  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2021-01-01* au *2021-01-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2021-01-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2021-01.pdf	\N
57	39	2025-06-06	2021-02	57	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2021-02  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2021-02-01* au *2021-02-28*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2021-02-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2021-02.pdf	\N
58	39	2025-06-06	2021-03	58	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2021-03  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2021-03-01* au *2021-03-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2021-03-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2021-03.pdf	\N
59	39	2025-06-06	2021-04	59	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2021-04  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2021-04-01* au *2021-04-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2021-04-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2021-04.pdf	\N
60	39	2025-06-06	2021-05	60	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2021-05  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2021-05-01* au *2021-05-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2021-05-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2021-05.pdf	\N
61	39	2025-06-06	2021-06	61	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2021-06  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2021-06-01* au *2021-06-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2021-06-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2021-06.pdf	\N
62	39	2025-06-06	2021-07	62	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2021-07  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2021-07-01* au *2021-07-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2021-07-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2021-07.pdf	\N
63	39	2025-06-06	2021-08	63	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2021-08  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2021-08-01* au *2021-08-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2021-08-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2021-08.pdf	\N
64	39	2025-06-06	2021-09	64	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2021-09  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2021-09-01* au *2021-09-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2021-09-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2021-09.pdf	\N
65	39	2025-06-06	2021-10	65	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2021-10  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2021-10-01* au *2021-10-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2021-10-10**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2021-10.pdf	\N
66	39	2025-06-06	2021-11	66	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2021-11  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2021-11-01* au *2021-11-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2021-11-06**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2021-11.pdf	\N
67	39	2025-06-06	2021-12	67	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2021-12  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2021-12-01* au *2021-12-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2021-12-04**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2021-12.pdf	\N
68	39	2025-06-06	2022-01	68	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2022-01  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2022-01-01* au *2022-01-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2022-01-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2022-01.pdf	\N
69	39	2025-06-06	2022-02	69	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2022-02  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2022-02-01* au *2022-02-28*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2022-02-08**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2022-02.pdf	\N
70	39	2025-06-06	2022-03	70	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2022-03  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2022-03-01* au *2022-03-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2022-03-02**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2022-03.pdf	\N
71	39	2025-06-06	2022-04	71	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2022-04  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2022-04-01* au *2022-04-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2022-04-10**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2022-04.pdf	\N
72	39	2025-06-06	2022-05	72	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2022-05  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2022-05-01* au *2022-05-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2022-05-06**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2022-05.pdf	\N
73	39	2025-06-06	2022-06	73	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2022-06  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2022-06-01* au *2022-06-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2022-06-08**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2022-06.pdf	\N
74	39	2025-06-06	2022-07	74	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2022-07  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2022-07-01* au *2022-07-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2022-07-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2022-07.pdf	\N
75	39	2025-06-06	2022-08	75	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2022-08  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2022-08-01* au *2022-08-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2022-08-02**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2022-08.pdf	\N
76	39	2025-06-06	2022-09	76	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2022-09  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2022-09-01* au *2022-09-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2022-09-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2022-09.pdf	\N
77	39	2025-06-06	2022-10	77	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2022-10  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2022-10-01* au *2022-10-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2022-10-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2022-10.pdf	\N
78	39	2025-06-06	2022-11	78	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2022-11  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2022-11-01* au *2022-11-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2022-11-04**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2022-11.pdf	\N
79	39	2025-06-06	2022-12	79	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2022-12  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2022-12-01* au *2022-12-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2022-12-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2022-12.pdf	\N
80	39	2025-06-06	2023-01	80	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2023-01  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2023-01-01* au *2023-01-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2023-01-09**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2023-01.pdf	\N
81	39	2025-06-06	2023-02	81	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2023-02  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2023-02-01* au *2023-02-28*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2023-02-04**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2023-02.pdf	\N
82	39	2025-06-06	2023-03	82	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2023-03  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2023-03-01* au *2023-03-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2023-03-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2023-03.pdf	\N
83	39	2025-06-06	2023-04	83	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2023-04  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2023-04-01* au *2023-04-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2023-04-09**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2023-04.pdf	\N
84	39	2025-06-06	2023-05	84	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2023-05  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2023-05-01* au *2023-05-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2023-05-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2023-05.pdf	\N
85	39	2025-06-06	2023-06	85	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2023-06  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2023-06-01* au *2023-06-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2023-06-06**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2023-06.pdf	\N
86	39	2025-06-06	2023-07	86	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2023-07  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2023-07-01* au *2023-07-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2023-07-09**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2023-07.pdf	\N
87	39	2025-06-06	2023-08	87	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2023-08  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2023-08-01* au *2023-08-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2023-08-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2023-08.pdf	\N
88	39	2025-06-06	2023-09	88	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2023-09  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2023-09-01* au *2023-09-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2023-09-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2023-09.pdf	\N
89	39	2025-06-06	2023-10	89	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2023-10  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2023-10-01* au *2023-10-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2023-10-02**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2023-10.pdf	\N
90	39	2025-06-06	2023-11	90	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2023-11  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2023-11-01* au *2023-11-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2023-11-02**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2023-11.pdf	\N
91	39	2025-06-06	2023-12	91	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2023-12  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2023-12-01* au *2023-12-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2023-12-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2023-12.pdf	\N
92	39	2025-06-06	2024-01	92	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2024-01  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2024-01-01* au *2024-01-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2024-01-02**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2024-01.pdf	\N
93	39	2025-06-06	2024-02	93	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2024-02  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2024-02-01* au *2024-02-29*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2024-02-09**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2024-02.pdf	\N
94	39	2025-06-06	2024-03	94	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2024-03  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2024-03-01* au *2024-03-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2024-03-10**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2024-03.pdf	\N
95	39	2025-06-06	2024-04	95	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2024-04  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2024-04-01* au *2024-04-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2024-04-02**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2024-04.pdf	\N
96	39	2025-06-06	2024-05	96	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2024-05  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2024-05-01* au *2024-05-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2024-05-09**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2024-05.pdf	\N
97	39	2025-06-06	2024-06	97	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2024-06  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2024-06-01* au *2024-06-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2024-06-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2024-06.pdf	\N
98	39	2025-06-06	2024-07	98	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2024-07  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2024-07-01* au *2024-07-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2024-07-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2024-07.pdf	\N
99	39	2025-06-06	2024-08	99	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2024-08  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2024-08-01* au *2024-08-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2024-08-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2024-08.pdf	\N
100	39	2025-06-06	2024-09	100	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2024-09  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2024-09-01* au *2024-09-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2024-09-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2024-09.pdf	\N
101	39	2025-06-06	2024-10	101	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2024-10  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2024-10-01* au *2024-10-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2024-10-07**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2024-10.pdf	\N
102	39	2025-06-06	2024-11	102	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2024-11  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2024-11-01* au *2024-11-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2024-11-06**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2024-11.pdf	\N
103	39	2025-06-06	2024-12	103	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2024-12  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2024-12-01* au *2024-12-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2024-12-04**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2024-12.pdf	\N
104	39	2025-06-06	2025-01	104	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2025-01  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2025-01-01* au *2025-01-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2025-01-09**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2025-01.pdf	\N
105	39	2025-06-06	2025-02	105	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2025-02  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2025-02-01* au *2025-02-28*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2025-02-01**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2025-02.pdf	\N
106	39	2025-06-06	2025-03	106	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2025-03  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2025-03-01* au *2025-03-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2025-03-08**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2025-03.pdf	\N
107	39	2025-06-06	2025-04	107	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2025-04  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2025-04-01* au *2025-04-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2025-04-03**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2025-04.pdf	\N
108	39	2025-06-06	2025-05	108	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2025-05  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2025-05-01* au *2025-05-31*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2025-05-05**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2025-05.pdf	\N
109	39	2025-06-06	2025-06	109	# QUITTANCE DU LOYER  \n## PERIODE COUVERTE : 2025-06  \n\n*********\n\nNom / Prénom ou Dénomination sociale du Bailleur : **Mr Yannick Le Tallec**  \n\nAdresse du bailleur : *30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire*  \n\nNom et Prénom du locataire : **Mme Seve de Jardin Erika**  \n\nAdresse du locataire : *38 rue Grande, Apt 1, 36 800 Saint Gaultier*  \n\n\n> Je soussigné,  *Mr Yannick Le Tallec*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *279.00* euros ( *deux cent soixante-dix-neuf euros et zéro centimes euros* ), au titre du paiement du loyer et des charges pour la période de location du *2025-06-01* au *2025-06-30*.  \nCe paiement étant réputé à l'initiative du locataire ou de sa caution.   \nEt lui en donne quittance, sous réserve de tous mes droits.  \n\n\nDétails du règlement :\n\n+ Loyer : **259.00** euros\n\n+ Provisions Charges : **20.00** euros\n\n+ Total : **279.00** euros\n\n\n\nDate de réception du paiement : **2025-06-04**  \n\n*********\n\nFait à : *Saint Gaultier*\n\nLe : *2025-06-06*\n\nSignature bailleur  :\n\n![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}	quittance_loc_id_39_Seve_de_Jardin_Erika_2025-06.pdf	\N
\.


--
-- Data for Name: regularisation; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.regularisation (id, fk_locataire, ts_date_regularisation, montant_reel_demande, total_charges_provisionnees, total_charges_reelles_individuelles, total_charges_reelles_globalles, est_soldee, note) FROM stdin;
\.


--
-- Data for Name: regularisation_statut; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.regularisation_statut (id, label, note) FROM stdin;
1	Naturelle	Régularisation basée uniquement sur des factures ( requises )
2	Hybride	Régularisation dont une partie est naturelle et une autre est synthétique
3	Synthétique	Régularisation intégralement non basée sur des factures. Forfait. Négociation. Moyenne ...
\.


--
-- Data for Name: reservation; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.reservation (id, fk_actif, denomination_reservataire, ts_date_creation, delais_validite_j, montant_arrhes, note) FROM stdin;
3	7	Chichery Brandon, 22 ans	2025-06-10	30	100.00	Caution parentale, Décolleteur. Intéressé de travailler à Auchan ? Demander les documents ?
\.


--
-- Data for Name: type_charge; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.type_charge (id, label, montant_forfaitaire_journalier_individuel, note) FROM stdin;
9999	exception	\N	utilisé pour les facturations individuelles
8888	TEOM	\N	périodicité annuelle
1	eau	0.65	\N
2	gaz	\N	\N
3	electricité	\N	\N
4	pétrole	\N	\N
5	pellet	\N	\N
6	bois	\N	\N
7	fioul	\N	\N
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

COPY primmo_bash_prod.users (id, fk_compte, nom, prenom, email, password, note) FROM stdin;
\.


--
-- Name: actif_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.actif_id_seq', 29, true);


--
-- Name: assurance_resp_civ_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.assurance_resp_civ_id_seq', 39, true);


--
-- Name: assurance_resp_civ_relance_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.assurance_resp_civ_relance_id_seq', 40, true);


--
-- Name: bien_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.bien_id_seq', 4, true);


--
-- Name: charges_fk_type_charge_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.charges_fk_type_charge_seq', 1, false);


--
-- Name: charges_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.charges_id_seq', 31, true);


--
-- Name: compte_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.compte_id_seq', 1, false);


--
-- Name: ligne_regularisation_fk_ligne_regularisation_type_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.ligne_regularisation_fk_ligne_regularisation_type_seq', 1, false);


--
-- Name: ligne_regularisation_fk_regularisation_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.ligne_regularisation_fk_regularisation_seq', 1, false);


--
-- Name: ligne_regularisation_fk_type_charge_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.ligne_regularisation_fk_type_charge_seq', 1, false);


--
-- Name: ligne_regularisation_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.ligne_regularisation_id_seq', 1, false);


--
-- Name: ligne_regularisation_type_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.ligne_regularisation_type_id_seq', 4, true);


--
-- Name: locataire_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.locataire_id_seq', 40, true);


--
-- Name: locataire_loue_actif_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.locataire_loue_actif_id_seq', 1, false);


--
-- Name: location_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.location_id_seq', 1, false);


--
-- Name: personas_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.personas_id_seq', 1, false);


--
-- Name: quittance_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.quittance_id_seq', 109, true);


--
-- Name: quittance_numero_quittance_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.quittance_numero_quittance_seq', 109, true);


--
-- Name: regularisation_fk_locataire_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.regularisation_fk_locataire_seq', 1, false);


--
-- Name: regularisation_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.regularisation_id_seq', 1, false);


--
-- Name: regularisation_statut_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.regularisation_statut_id_seq', 3, true);


--
-- Name: reservation_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.reservation_id_seq', 3, true);


--
-- Name: type_charge_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.type_charge_id_seq', 7, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.users_id_seq', 1, false);


--
-- Name: actif actif_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.actif
    ADD CONSTRAINT actif_pkey PRIMARY KEY (id);


--
-- Name: assurance_resp_civ assurance_resp_civ_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.assurance_resp_civ
    ADD CONSTRAINT assurance_resp_civ_pkey PRIMARY KEY (id);


--
-- Name: assurance_resp_civ_relance assurance_resp_civ_relance_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.assurance_resp_civ_relance
    ADD CONSTRAINT assurance_resp_civ_relance_pkey PRIMARY KEY (id);


--
-- Name: bien bien_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.bien
    ADD CONSTRAINT bien_pkey PRIMARY KEY (id);


--
-- Name: charges charges_fk_type_charge_periode_excl; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.charges
    ADD CONSTRAINT charges_fk_type_charge_periode_excl EXCLUDE USING gist (fk_type_charge WITH =, periode WITH &&);


--
-- Name: charges charges_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.charges
    ADD CONSTRAINT charges_pkey PRIMARY KEY (id);


--
-- Name: compte compte_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.compte
    ADD CONSTRAINT compte_pkey PRIMARY KEY (id);


--
-- Name: ligne_regularisation ligne_regularisation_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.ligne_regularisation
    ADD CONSTRAINT ligne_regularisation_pkey PRIMARY KEY (id);


--
-- Name: ligne_regularisation_type ligne_regularisation_type_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.ligne_regularisation_type
    ADD CONSTRAINT ligne_regularisation_type_pkey PRIMARY KEY (id);


--
-- Name: locataire locataire_fk_actif_periode_occupation_excl; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.locataire
    ADD CONSTRAINT locataire_fk_actif_periode_occupation_excl EXCLUDE USING gist (fk_actif WITH =, periode_occupation WITH &&);


--
-- Name: locataire_loue_actif locataire_loue_actif_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.locataire_loue_actif
    ADD CONSTRAINT locataire_loue_actif_pkey PRIMARY KEY (id);


--
-- Name: locataire locataire_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.locataire
    ADD CONSTRAINT locataire_pkey PRIMARY KEY (id);


--
-- Name: location location_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.location
    ADD CONSTRAINT location_pkey PRIMARY KEY (id);


--
-- Name: personas personas_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.personas
    ADD CONSTRAINT personas_pkey PRIMARY KEY (id);


--
-- Name: quittance quittance_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.quittance
    ADD CONSTRAINT quittance_pkey PRIMARY KEY (id);


--
-- Name: regularisation regularisation_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.regularisation
    ADD CONSTRAINT regularisation_pkey PRIMARY KEY (id);


--
-- Name: regularisation_statut regularisation_statut_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.regularisation_statut
    ADD CONSTRAINT regularisation_statut_pkey PRIMARY KEY (id);


--
-- Name: reservation reservation_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.reservation
    ADD CONSTRAINT reservation_pkey PRIMARY KEY (id);


--
-- Name: type_charge type_charge_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.type_charge
    ADD CONSTRAINT type_charge_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: charges trg_charges_before_insert; Type: TRIGGER; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TRIGGER trg_charges_before_insert BEFORE INSERT ON primmo_bash_prod.charges FOR EACH ROW EXECUTE FUNCTION primmo_bash_prod.f_trg_charges_insert();


--
-- Name: charges trg_charges_lo_insert; Type: TRIGGER; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TRIGGER trg_charges_lo_insert BEFORE INSERT ON primmo_bash_prod.charges FOR EACH ROW EXECUTE FUNCTION primmo_bash_prod.f_trg_charges_map_lo();


--
-- Name: actif actif_fk_bien_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.actif
    ADD CONSTRAINT actif_fk_bien_fkey FOREIGN KEY (fk_bien) REFERENCES primmo_bash_prod.bien(id) ON UPDATE CASCADE;


--
-- Name: assurance_resp_civ assurance_resp_civ_fk_locataire_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.assurance_resp_civ
    ADD CONSTRAINT assurance_resp_civ_fk_locataire_fkey FOREIGN KEY (fk_locataire) REFERENCES primmo_bash_prod.locataire(id) ON UPDATE CASCADE;


--
-- Name: assurance_resp_civ_relance assurance_resp_civ_relance_fk_locataire_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.assurance_resp_civ_relance
    ADD CONSTRAINT assurance_resp_civ_relance_fk_locataire_fkey FOREIGN KEY (fk_locataire) REFERENCES primmo_bash_prod.locataire(id) ON UPDATE CASCADE;


--
-- Name: bien bien_fk_compte_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.bien
    ADD CONSTRAINT bien_fk_compte_fkey FOREIGN KEY (fk_compte) REFERENCES primmo_bash_prod.compte(id) ON UPDATE CASCADE;


--
-- Name: charges charges_fk_bien_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.charges
    ADD CONSTRAINT charges_fk_bien_fkey FOREIGN KEY (fk_bien) REFERENCES primmo_bash_prod.bien(id) ON UPDATE CASCADE;


--
-- Name: charges charges_fk_locataire_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.charges
    ADD CONSTRAINT charges_fk_locataire_fkey FOREIGN KEY (fk_locataire) REFERENCES primmo_bash_prod.locataire(id) ON UPDATE CASCADE;


--
-- Name: charges charges_fk_type_charge_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.charges
    ADD CONSTRAINT charges_fk_type_charge_fkey FOREIGN KEY (fk_type_charge) REFERENCES primmo_bash_prod.type_charge(id) ON UPDATE CASCADE;


--
-- Name: compte compte_fk_created_by_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.compte
    ADD CONSTRAINT compte_fk_created_by_fkey FOREIGN KEY (fk_created_by) REFERENCES primmo_bash_prod.compte(id) ON UPDATE CASCADE;


--
-- Name: ligne_regularisation ligne_regularisation_fk_ligne_regularisation_type_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.ligne_regularisation
    ADD CONSTRAINT ligne_regularisation_fk_ligne_regularisation_type_fkey FOREIGN KEY (fk_ligne_regularisation_type) REFERENCES primmo_bash_prod.ligne_regularisation_type(id) ON UPDATE CASCADE;


--
-- Name: ligne_regularisation ligne_regularisation_fk_regularisation_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.ligne_regularisation
    ADD CONSTRAINT ligne_regularisation_fk_regularisation_fkey FOREIGN KEY (fk_regularisation) REFERENCES primmo_bash_prod.regularisation(id) ON UPDATE CASCADE;


--
-- Name: ligne_regularisation ligne_regularisation_fk_type_charge_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.ligne_regularisation
    ADD CONSTRAINT ligne_regularisation_fk_type_charge_fkey FOREIGN KEY (fk_type_charge) REFERENCES primmo_bash_prod.type_charge(id) ON UPDATE CASCADE;


--
-- Name: locataire locataire_fk_actif_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.locataire
    ADD CONSTRAINT locataire_fk_actif_fkey FOREIGN KEY (fk_actif) REFERENCES primmo_bash_prod.actif(id) ON UPDATE CASCADE;


--
-- Name: quittance quittance_fk_locataire_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.quittance
    ADD CONSTRAINT quittance_fk_locataire_fkey FOREIGN KEY (fk_locataire) REFERENCES primmo_bash_prod.locataire(id) ON UPDATE CASCADE;


--
-- Name: regularisation regularisation_fk_locataire_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.regularisation
    ADD CONSTRAINT regularisation_fk_locataire_fkey FOREIGN KEY (fk_locataire) REFERENCES primmo_bash_prod.locataire(id) ON UPDATE CASCADE;


--
-- Name: reservation reservation_fk_actif_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.reservation
    ADD CONSTRAINT reservation_fk_actif_fkey FOREIGN KEY (fk_actif) REFERENCES primmo_bash_prod.actif(id) ON UPDATE CASCADE;


--
-- Name: users users_fk_compte_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.users
    ADD CONSTRAINT users_fk_compte_fkey FOREIGN KEY (fk_compte) REFERENCES primmo_bash_prod.compte(id) ON UPDATE CASCADE;


--
-- PostgreSQL database dump complete
--

