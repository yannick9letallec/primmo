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
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.regularisation DROP CONSTRAINT IF EXISTS regularisation_fk_location_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.quittance DROP CONSTRAINT IF EXISTS quittance_fk_location_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.location DROP CONSTRAINT IF EXISTS location_fk_reservation_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.location DROP CONSTRAINT IF EXISTS location_fk_personas_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.location DROP CONSTRAINT IF EXISTS location_fk_actif_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.ligne_regularisation DROP CONSTRAINT IF EXISTS ligne_regularisation_fk_type_charge_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.ligne_regularisation DROP CONSTRAINT IF EXISTS ligne_regularisation_fk_regularisation_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.ligne_regularisation DROP CONSTRAINT IF EXISTS ligne_regularisation_fk_ligne_regularisation_type_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.equipement_suivi_etat DROP CONSTRAINT IF EXISTS equipement_suivi_etat_fk_id_equipement_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.equipement_suivi_etat DROP CONSTRAINT IF EXISTS equipement_suivi_etat_fk_etat_equipement_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.equipement DROP CONSTRAINT IF EXISTS equipement_fk_piece_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.equipement DROP CONSTRAINT IF EXISTS equipement_fk_periodicite_entretient_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.equipement DROP CONSTRAINT IF EXISTS equipement_fk_categorie_equipement_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.equipement_association_actif DROP CONSTRAINT IF EXISTS equipement_association_actif_fk_id_equipement_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.equipement_association_actif DROP CONSTRAINT IF EXISTS equipement_association_actif_fk_id_bien_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.equipement_association_actif DROP CONSTRAINT IF EXISTS equipement_association_actif_fk_id_actif_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.entretient_equipement DROP CONSTRAINT IF EXISTS entretient_equipement_fk_id_equipement_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.entretient_bien DROP CONSTRAINT IF EXISTS entretient_bien_fk_id_bien_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.entretient_actif DROP CONSTRAINT IF EXISTS entretient_actif_fk_id_actif_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.compte DROP CONSTRAINT IF EXISTS compte_fk_created_by_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.charges DROP CONSTRAINT IF EXISTS charges_fk_type_charge_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.charges DROP CONSTRAINT IF EXISTS charges_fk_location_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.charges DROP CONSTRAINT IF EXISTS charges_fk_bien_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.bien DROP CONSTRAINT IF EXISTS bien_fk_compte_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.assurance_resp_civ_relance DROP CONSTRAINT IF EXISTS assurance_resp_civ_relance_fk_location_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.assurance_resp_civ DROP CONSTRAINT IF EXISTS assurance_resp_civ_fk_location_fkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.actif DROP CONSTRAINT IF EXISTS actif_fk_bien_fkey;
DROP TRIGGER IF EXISTS trg_charges_lo_insert ON primmo_bash_prod.charges;
DROP TRIGGER IF EXISTS trg_charges_before_insert ON primmo_bash_prod.charges;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.type_charge DROP CONSTRAINT IF EXISTS type_charge_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.suivi_equipement_etat DROP CONSTRAINT IF EXISTS suivi_equipement_etat_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.reservation DROP CONSTRAINT IF EXISTS reservation_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.regularisation_statut DROP CONSTRAINT IF EXISTS regularisation_statut_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.regularisation DROP CONSTRAINT IF EXISTS regularisation_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.quittance DROP CONSTRAINT IF EXISTS quittance_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.piece DROP CONSTRAINT IF EXISTS piece_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.personas DROP CONSTRAINT IF EXISTS personas_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.periodicite_entretient DROP CONSTRAINT IF EXISTS periodicite_entretient_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.location DROP CONSTRAINT IF EXISTS location_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.location DROP CONSTRAINT IF EXISTS location_fk_actif_periode_occupation_excl;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.locataire DROP CONSTRAINT IF EXISTS locataire_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.locataire_loue_actif DROP CONSTRAINT IF EXISTS locataire_loue_actif_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.locataire DROP CONSTRAINT IF EXISTS locataire_fk_actif_periode_occupation_excl;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.ligne_regularisation_type DROP CONSTRAINT IF EXISTS ligne_regularisation_type_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.ligne_regularisation DROP CONSTRAINT IF EXISTS ligne_regularisation_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.etat_equipement DROP CONSTRAINT IF EXISTS etat_equipement_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.equipement_suivi_etat DROP CONSTRAINT IF EXISTS equipement_suivi_etat_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.equipement DROP CONSTRAINT IF EXISTS equipement_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.equipement_association_actif DROP CONSTRAINT IF EXISTS equipement_association_actif_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.entretient DROP CONSTRAINT IF EXISTS entretient_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.compte DROP CONSTRAINT IF EXISTS compte_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.charges DROP CONSTRAINT IF EXISTS charges_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.charges DROP CONSTRAINT IF EXISTS charges_fk_type_charge_periode_excl;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.categories_equipement DROP CONSTRAINT IF EXISTS categories_equipement_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.bien DROP CONSTRAINT IF EXISTS bien_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.assurance_resp_civ_relance DROP CONSTRAINT IF EXISTS assurance_resp_civ_relance_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.assurance_resp_civ DROP CONSTRAINT IF EXISTS assurance_resp_civ_pkey;
ALTER TABLE IF EXISTS ONLY primmo_bash_prod.actif DROP CONSTRAINT IF EXISTS actif_pkey;
ALTER TABLE IF EXISTS primmo_bash_prod.regularisation ALTER COLUMN fk_location DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.quittance ALTER COLUMN numero_quittance DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.periodicite_entretient ALTER COLUMN id_periodicite DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.ligne_regularisation_type ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.ligne_regularisation ALTER COLUMN fk_ligne_regularisation_type DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.ligne_regularisation ALTER COLUMN fk_type_charge DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.ligne_regularisation ALTER COLUMN fk_regularisation DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.etat_equipement ALTER COLUMN id_etat DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_equipement ALTER COLUMN est_entretient_realise_par_professionnel DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_equipement ALTER COLUMN ts_date_creation DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_equipement ALTER COLUMN statut DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_equipement ALTER COLUMN realise_par DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_equipement ALTER COLUMN id_entretient DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_bien ALTER COLUMN est_entretient_realise_par_professionnel DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_bien ALTER COLUMN ts_date_creation DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_bien ALTER COLUMN statut DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_bien ALTER COLUMN realise_par DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_bien ALTER COLUMN id_entretient DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_actif ALTER COLUMN est_entretient_realise_par_professionnel DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_actif ALTER COLUMN ts_date_creation DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_actif ALTER COLUMN statut DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_actif ALTER COLUMN realise_par DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.entretient_actif ALTER COLUMN id_entretient DROP DEFAULT;
ALTER TABLE IF EXISTS primmo_bash_prod.charges ALTER COLUMN fk_type_charge DROP DEFAULT;
DROP TABLE IF EXISTS primmo_bash_prod.users;
DROP TABLE IF EXISTS primmo_bash_prod.type_charge;
DROP TABLE IF EXISTS primmo_bash_prod.suivi_equipement_etat;
DROP TABLE IF EXISTS primmo_bash_prod.reservation;
DROP TABLE IF EXISTS primmo_bash_prod.regularisation_statut;
DROP SEQUENCE IF EXISTS primmo_bash_prod.regularisation_fk_location_seq;
DROP TABLE IF EXISTS primmo_bash_prod.regularisation;
DROP SEQUENCE IF EXISTS primmo_bash_prod.quittance_numero_quittance_seq;
DROP TABLE IF EXISTS primmo_bash_prod.quittance;
DROP TABLE IF EXISTS primmo_bash_prod.piece;
DROP TABLE IF EXISTS primmo_bash_prod.personas;
DROP SEQUENCE IF EXISTS primmo_bash_prod.periodicite_entretient_id_periodicite_seq;
DROP TABLE IF EXISTS primmo_bash_prod.periodicite_entretient;
DROP TABLE IF EXISTS primmo_bash_prod.location;
DROP TABLE IF EXISTS primmo_bash_prod.locataire_loue_actif;
DROP TABLE IF EXISTS primmo_bash_prod.locataire;
DROP SEQUENCE IF EXISTS primmo_bash_prod.ligne_regularisation_type_id_seq;
DROP TABLE IF EXISTS primmo_bash_prod.ligne_regularisation_type;
DROP SEQUENCE IF EXISTS primmo_bash_prod.ligne_regularisation_fk_type_charge_seq;
DROP SEQUENCE IF EXISTS primmo_bash_prod.ligne_regularisation_fk_regularisation_seq;
DROP SEQUENCE IF EXISTS primmo_bash_prod.ligne_regularisation_fk_ligne_regularisation_type_seq;
DROP SEQUENCE IF EXISTS primmo_bash_prod.etat_equipement_id_etat_seq;
DROP TABLE IF EXISTS primmo_bash_prod.etat_equipement;
DROP TABLE IF EXISTS primmo_bash_prod.equipement_suivi_etat;
DROP TABLE IF EXISTS primmo_bash_prod.equipement_association_actif;
DROP TABLE IF EXISTS primmo_bash_prod.equipement;
DROP TABLE IF EXISTS primmo_bash_prod.entretient_equipement;
DROP TABLE IF EXISTS primmo_bash_prod.entretient_bien;
DROP TABLE IF EXISTS primmo_bash_prod.entretient_actif;
DROP TABLE IF EXISTS primmo_bash_prod.entretient;
DROP TABLE IF EXISTS primmo_bash_prod.compte;
DROP SEQUENCE IF EXISTS primmo_bash_prod.charges_fk_type_charge_seq;
DROP TABLE IF EXISTS primmo_bash_prod.charges;
DROP TABLE IF EXISTS primmo_bash_prod.categories_equipement;
DROP TABLE IF EXISTS primmo_bash_prod.bien;
DROP TABLE IF EXISTS primmo_bash_prod.assurance_resp_civ_relance;
DROP TABLE IF EXISTS primmo_bash_prod.assurance_resp_civ;
DROP TABLE IF EXISTS primmo_bash_prod.actif;
DROP FUNCTION IF EXISTS primmo_bash_prod.verifier_factures_sont_adjacentes();
DROP FUNCTION IF EXISTS primmo_bash_prod.verbose_duration_bail(location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.total_provisions_payees_a_date(location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.total_loyer_payes_hc_a_date(location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.remplir_quittance(quittance_fmt text, bailleur_denomination text, adresse_bailleur text, locataire_denomination text, adresse_locataire text, date_debut_quittance text, date_fin_quittance text, date_paiement_quittance text, date_emission_quittance text, lieux_quittance text, loyer_hc text, provision_charges text, montant_total text, montant_total_lettre text);
DROP FUNCTION IF EXISTS primmo_bash_prod.regularisations_pertinentes();
DROP FUNCTION IF EXISTS primmo_bash_prod.regularisation_precondition_calcul(location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.regularisation_moteur_de_calcul(location_id integer, algo_type text, d date);
DROP FUNCTION IF EXISTS primmo_bash_prod.regularisation_est_presente(location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.regularisation_est_pertinente(id_location integer, date_regul text);
DROP FUNCTION IF EXISTS primmo_bash_prod.regularisation_creer_pour_location(location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.quittance_statut_from_gum();
DROP FUNCTION IF EXISTS primmo_bash_prod.quittance_remplir(INOUT quittance_fmt text, bailleur_denomination text, adresse_bailleur text, locataire_denomination text, adresse_locataire text, date_debut_quittance text, date_fin_quittance text, date_paiement_quittance text, date_emission_quittance text, lieux_quittance text, loyer_hc text, provision_charges text, montant_total text, montant_total_lettre text, periode_couverte text);
DROP FUNCTION IF EXISTS primmo_bash_prod.quittance_periode_arret(location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.quittance_generer(location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.prepa_equipement_lister_par_actif(id_actif integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.prepa_equipement_lister_par_actif();
DROP FUNCTION IF EXISTS primmo_bash_prod.periode_arret_quittance(fin date, deb date);
DROP FUNCTION IF EXISTS primmo_bash_prod.num_to_words_lang(numeric, text, text);
DROP FUNCTION IF EXISTS primmo_bash_prod.nb_locataires_present(d date);
DROP FUNCTION IF EXISTS primmo_bash_prod.location_lire_regularisation(id_location integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.location_lire_lignes_regularisations(id_regularisation integer);
DROP TABLE IF EXISTS primmo_bash_prod.ligne_regularisation;
DROP FUNCTION IF EXISTS primmo_bash_prod.locataire_lire_regularisation(id_locataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.locataire_lire_basique_info(id_location integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.locataire_existe(id_locataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.lister_locataires_presents(id_bien integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.lister_locataires_anciens(id_bien integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.lister_locataires(id_bien integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.lister_demande_conge_active();
DROP FUNCTION IF EXISTS primmo_bash_prod.lire_derniere_date_regul(location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.lire_dernier_jour_du_mois(d date);
DROP FUNCTION IF EXISTS primmo_bash_prod.f_trg_locataire_update();
DROP FUNCTION IF EXISTS primmo_bash_prod.f_trg_locataire_insert_or_update();
DROP FUNCTION IF EXISTS primmo_bash_prod.f_trg_colocataire_update();
DROP FUNCTION IF EXISTS primmo_bash_prod.f_trg_colocataire_insert_or_update();
DROP FUNCTION IF EXISTS primmo_bash_prod.f_trg_charges_map_lo();
DROP FUNCTION IF EXISTS primmo_bash_prod.f_trg_charges_insert();
DROP FUNCTION IF EXISTS primmo_bash_prod.equipement_rechercher(txt text);
DROP FUNCTION IF EXISTS primmo_bash_prod.equipement_lister_par_categorie(id_cat integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.equipement_lister_par_caategorie(id_categorie integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.equipement_lister_par_actif(id_actif integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.equipement_lister_entretient(id_equip text);
DROP FUNCTION IF EXISTS primmo_bash_prod.equipement_lister_a_associer();
DROP FUNCTION IF EXISTS primmo_bash_prod.equipement_dissocier(id_equip text);
DROP FUNCTION IF EXISTS primmo_bash_prod.equipement_declarer_fin_de_vie(id_equip text);
DROP FUNCTION IF EXISTS primmo_bash_prod.equipement_associer_actif(id_equip text, id_act integer, msg text);
DROP FUNCTION IF EXISTS primmo_bash_prod.equipement_ajouter_entretient(label text, id_equip text, date_entretient date, est_professionnel boolean, statut text, note text, r text);
DROP FUNCTION IF EXISTS primmo_bash_prod.equipement_ajouter_entretient(label text, id_equip text, date_entretient date, est_professionnel boolean, note text, r text);
DROP FUNCTION IF EXISTS primmo_bash_prod.equipement_ajouter_entretient(id_equip text);
DROP FUNCTION IF EXISTS primmo_bash_prod.entretient_lister(ent_statut text);
DROP FUNCTION IF EXISTS primmo_bash_prod.entretient_ajouter(label text, id_equip text, id_bien text, id_actif text, date_entretient date, est_professionnel boolean, note text, r text);
DROP FUNCTION IF EXISTS primmo_bash_prod.enregistrer_demande_conge(id_locataire integer, date_conge text);
DROP FUNCTION IF EXISTS primmo_bash_prod.date_fin_bail(location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.colocation_calculer_taux_occupation_annuel(id_bien integer, net boolean);
DROP FUNCTION IF EXISTS primmo_bash_prod.colocataire_lire_regularisation(id_colocataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.colocataire_lire_basique_info(id_colocataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.colocataire_existe(id_colocataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.charges_sont_periodes_fusionnables(type_facture integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.charges_sont_facturees_sur_annee(arg_type_charge integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.charges_sont_cloturees(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.charges_sont_cloturables(id_locataire integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.charge_point_de_situation(locataire_id integer, est_forcee boolean, montant integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.charge_est_facturee_sur_annee(arg_type_charge integer, annee numeric);
DROP FUNCTION IF EXISTS primmo_bash_prod.calcul_provisions_payees(location_id integer, date_nouvelle_regul date);
DROP FUNCTION IF EXISTS primmo_bash_prod.calcul_nb_jours_prorata(fin date, deb date);
DROP FUNCTION IF EXISTS primmo_bash_prod.bilan_occupation_actif(locataire_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.bilan_occupation(location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.bien_nb_baux(id_bien integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.assurance_habitation_situation();
DROP PROCEDURE IF EXISTS primmo_bash_prod.assurance_habitation_generer_relance(IN location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.assurance_attestation_email_remplir(email_fmt text, bailleur_denomination text, locataire_denomination text, actif_adresse text, assurance_emetteur text, date_emission text, date_expiration text, statut_text text);
DROP FUNCTION IF EXISTS primmo_bash_prod.assurance_attestaion_generer_corp_email(location_id integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.associer_actif(id_equip text, id_act integer, msg text);
DROP FUNCTION IF EXISTS primmo_bash_prod.annuler_demande_conge(id_loc integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.actif_periodes_vacance(id_bien integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.actif_nb_baux(id_bien integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.actif_lister_statut_inventaire(id_bien integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.actif_lister_reservation();
DROP FUNCTION IF EXISTS primmo_bash_prod.actif_declarer_inventaire_incomplet(id_actif integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.actif_declarer_inventaire_complet(id_actif integer);
DROP FUNCTION IF EXISTS primmo_bash_prod.actif_ajouter_reservation(id_actif integer, denomination_reservataire text, montant_arrhes numeric, ts_date_creation timestamp without time zone, note text);
DROP PROCEDURE IF EXISTS primmo_bash_prod.a_virer();
DROP TYPE IF EXISTS primmo_bash_prod.type_assurance_relance;
DROP TYPE IF EXISTS primmo_bash_prod.regularisation_out_type;
DROP TYPE IF EXISTS primmo_bash_prod.entretient_statut;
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
    'tutorat',
    'curatorat',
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
-- Name: entretient_statut; Type: TYPE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TYPE primmo_bash_prod.entretient_statut AS ENUM (
    'A FAIRE',
    'EN COURS',
    'FAIT'
);


ALTER TYPE primmo_bash_prod.entretient_statut OWNER TO yannick;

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
-- Name: TYPE type_assurance_relance; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TYPE primmo_bash_prod.type_assurance_relance IS 'D = Defaut ( Absence de document ). A = Alerte ( 1 mois avant péremption ). P = Périmée.';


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
-- Name: actif_ajouter_reservation(integer, text, numeric, timestamp without time zone, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.actif_ajouter_reservation(id_actif integer, denomination_reservataire text, montant_arrhes numeric DEFAULT 100.00, ts_date_creation timestamp without time zone DEFAULT now(), note text DEFAULT ''::text) RETURNS void
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
		insert into reservation ( fk_actif, denomination_reservataire, montant_arrhes, ts_date_creation, note ) values 
		( id_actif, denomination_reservataire, montant_arrhes , ts_date_creation, note );
$$;


ALTER FUNCTION primmo_bash_prod.actif_ajouter_reservation(id_actif integer, denomination_reservataire text, montant_arrhes numeric, ts_date_creation timestamp without time zone, note text) OWNER TO yannick;

--
-- Name: actif_declarer_inventaire_complet(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.actif_declarer_inventaire_complet(id_actif integer) RETURNS text
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	update actif a
	set est_inventaire_complet = true 
	where 
		id = id_actif
	returning label;
$$;


ALTER FUNCTION primmo_bash_prod.actif_declarer_inventaire_complet(id_actif integer) OWNER TO yannick;

--
-- Name: actif_declarer_inventaire_incomplet(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.actif_declarer_inventaire_incomplet(id_actif integer) RETURNS text
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	update actif a
	set est_inventaire_complet = false 
	where 
		id = id_actif
	returning label;
$$;


ALTER FUNCTION primmo_bash_prod.actif_declarer_inventaire_incomplet(id_actif integer) OWNER TO yannick;

--
-- Name: actif_lister_reservation(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.actif_lister_reservation() RETURNS TABLE(bien text, actif text, denomination_reservataire text, date_creation date, date_peremption date, montant_arrhes numeric, note text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$

		select 
			b.label,
			a.label,
			denomination_reservataire,
			ts_date_creation as date_creation,
			ts_date_peremption as date_peremption,
			montant_arrhes as arrhes,
			r.note
		from reservation r
		inner join actif a on a.id = r.fk_actif
		inner join bien b on b.id = a.fk_bien
		order by ts_date_peremption desc;

$$;


ALTER FUNCTION primmo_bash_prod.actif_lister_reservation() OWNER TO yannick;

--
-- Name: actif_lister_statut_inventaire(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.actif_lister_statut_inventaire(id_bien integer) RETURNS TABLE(actif text, statut text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	select 
		a.label actif,
		case when est_inventaire_complet then 
			'OK : COMPLET'
		else
			'KO : INCOMPLET'
		end as statut
	from actif a
	inner join bien b on a.fk_bien = b.id
	where b.id = id_bien
	order by statut desc, actif;
$$;


ALTER FUNCTION primmo_bash_prod.actif_lister_statut_inventaire(id_bien integer) OWNER TO yannick;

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
			from location c
			right outer join actif a on c.fk_actif = a.id
			where a.fk_bien = id_bien
			order by a.id
		) select
				p.id,
				range_agg( p.po ) as baux_agg
			from location c 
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
-- Name: annuler_demande_conge(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.annuler_demande_conge(id_loc integer) RETURNS void
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	UPDATE location
	SET periode_occupation = daterange( lower( periode_occupation ), NULL )
	WHERE id = id_loc;
$$;


ALTER FUNCTION primmo_bash_prod.annuler_demande_conge(id_loc integer) OWNER TO yannick;

--
-- Name: associer_actif(text, integer, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.associer_actif(id_equip text, id_act integer, msg text DEFAULT ''::text) RETURNS void
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	
	 insert into association_equipement ( fk_id_equipement, fk_id_actif, note ) values
	( id_equip, id_act, msg ) ;

$$;


ALTER FUNCTION primmo_bash_prod.associer_actif(id_equip text, id_act integer, msg text) OWNER TO yannick;

--
-- Name: assurance_attestaion_generer_corp_email(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.assurance_attestaion_generer_corp_email(location_id integer DEFAULT 0) RETURNS text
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
	assurance_type_relance=( select type_relance from assurance_habitation_situation() where loc_id = location_id );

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
	from bien limit 1;

	select 
		concat_ws( ' ', denomination, nom, prenom ), 
		a.adresse
	into 
		locataire_denomination, 
		actif_adresse 
	from location l		
	inner join personas p on l.fk_personas = p.id
	inner join actif a on l.fk_actif = a.id
	where l.id = location_id;
	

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
	where fk_location = location_id;

	assurance_relance_fmt = ( select assurance_attestation_email_remplir( 
		assurance_relance_tpl, bailleur_denomination, locataire_denomination, actif_adresse, 
		coalesce( assurance_emetteur, '' ), coalesce( date_emission, '' ), coalesce( date_expiration, '' ), 
		'TMP STATUT TEXT' ) ); 


	raise notice 'Assurance Email TPL: %', assurance_relance_tpl;
	raise notice '	locataire_denomination : %. assurance_emetteur : %. date_emisison : %.', locataire_denomination , assurance_emetteur, date_emission;
 	return assurance_relance_fmt;
end
$$;


ALTER FUNCTION primmo_bash_prod.assurance_attestaion_generer_corp_email(location_id integer) OWNER TO yannick;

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

CREATE PROCEDURE primmo_bash_prod.assurance_habitation_generer_relance(IN location_id integer DEFAULT 0)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod', 'public'
    AS $$
 	declare
		msg text;
	begin
		msg=( select assurance_attestaion_generer_corp_email( location_id ) );

		insert into assurance_resp_civ_relance ( fk_location, email_corps ) values ( location_id, msg );
	end
$$;


ALTER PROCEDURE primmo_bash_prod.assurance_habitation_generer_relance(IN location_id integer) OWNER TO yannick;

--
-- Name: assurance_habitation_situation(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.assurance_habitation_situation() RETURNS TABLE(loc_id integer, denomination text, nom text, statut text, id_assurance integer, statut_relance text, info_location text, type_relance primmo_bash_prod.type_assurance_relance)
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
			from location l
			inner join assurance_resp_civ a on a.fk_location = l.id
			where upper( a.periode_assuree ) is null
			group by grouping sets ( l.id ) 
		), contrat_annuel_classique as (
			select 
				max( id ) as id,
				fk_location,
				-- max( ts_date_emission ) as date_emission,
				max( upper( periode_assuree ) )::date as periode
			from assurance_resp_civ
			where fk_location not in ( select id from contrat_reconduction_tacite )
			group by grouping sets ( fk_location )
			order by fk_location
		), relances as (
			select 
				l.id as loc_id,
				count( r.id ) as nb_relances,
				max( ts_date_relance )::date as d
			from location l
			left outer join assurance_resp_civ_relance r on r.fk_location = l.id
			group by l.id
		) select
			p.id,
			p.denomination,
			p.nom,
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
			end as info_location,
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
		from location l
		inner join actif act on act.id = l.fk_actif
		inner join personas p on p.id = l.fk_personas
		left outer join relances r on r.loc_id = l.id
		left outer join contrat_annuel_classique as c on l.id = c.fk_location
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
-- Name: FUNCTION assurance_habitation_situation(); Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON FUNCTION primmo_bash_prod.assurance_habitation_situation() IS 'FUNCTION. Par défault filtre sur les locataires présents, et les actifs assurables, Renvoi la situation en regard de l''assurance habitaiton ( multirisque ).';


--
-- Name: bien_nb_baux(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.bien_nb_baux(id_bien integer DEFAULT 1) RETURNS TABLE(id_bien integer, id_actif integer, label text, nb_baux integer)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	select 
		distinct id_bien as id_bien,
		a.id as id_actif, 
		a.label,
		count( periode_occupation ) over ( partition by a.id ) as nb_baux
	from primmo_bash_prod.location c
	right outer join primmo_bash_prod.actif a on c.fk_actif = a.id
	where a.fk_bien = id_bien
	order by a.id asc, nb_baux desc;
$$;


ALTER FUNCTION primmo_bash_prod.bien_nb_baux(id_bien integer) OWNER TO yannick;

--
-- Name: bilan_occupation(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.bilan_occupation(location_id integer) RETURNS SETOF record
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

	if not locataire_existe(locatione_id ) then
		raise exception 'Aucun locataire trouvé avec l''id fourni : %.', location_id;
	end if;

	effectif_max = ( select count( id ) from actif a where fk_bien = (
		select fk_bien from actif a inner join location c on c.fk_actif = a.id and c.id = location_id ) 
	);

	date_debut_bail = ( select lower( periode_occupation ) from location where id = location_id );

	date_fin_bail = ( select date_fin_bail( location_id ) );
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


ALTER FUNCTION primmo_bash_prod.bilan_occupation(location_id integer) OWNER TO yannick;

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

CREATE FUNCTION primmo_bash_prod.calcul_provisions_payees(location_id integer, date_nouvelle_regul date DEFAULT now()) RETURNS numeric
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
	 date_fin_bail = date_fin_bail( location_id );
	
	 IF regularisation_est_presente( location_id ) THEN
	 	raise notice 'Régularisation présente : date debut = dernière date de regul';
	 
	 	IF date_fin_bail IS NULL THEN
	 		date_debut_calcul = lire_derniere_date_regul( location_id ) + 1;
	 	ELSE	 	
	 		IF date_nouvelle_regul >= date_fin_bail THEN  
	 			date_debut_calcul = date_fin_bail;
	 		ELSE
	 			date_debut_calcul = lire_derniere_date_regul( location_id ) + 1;
	 		END IF;
	 	END IF;
	 ELSE
	 	raise notice 'Régularisation absente : date debut = date début de bail du (co)locataire';
	 	date_debut_calcul = ( select lower( periode_occupation ) from location where id = location_id );
	 END IF;
	
	select upper( periode_occupation ) INTO date_fin_bail from location where id = location_id;
	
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
	from location  
	where id = location_id;
       
   return m;
 end
$$;


ALTER FUNCTION primmo_bash_prod.calcul_provisions_payees(location_id integer, date_nouvelle_regul date) OWNER TO yannick;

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
  
	 est_cloture = ( SELECT est_charge_cloture FROM location AS c WHERE id = id_locataire );
	 if est_cloture then 
	 	raise notice '% Charges déjà cloturée pour le locataire id : %', tab_char,  id_locataire;
		return false;
	 end if;

    date_fin_bail = ( select upper( periode_occupation) from location where id = id_locataire );
   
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
 	select EST_CHARGE_CLOTURE from primmo_bash_prod.LOCATION C where id = locataire_id;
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

CREATE FUNCTION primmo_bash_prod.colocation_calculer_taux_occupation_annuel(id_bien integer, net boolean DEFAULT false) RETURNS TABLE(annee text, tx_occupation numeric)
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
	annee_min = ( select extract( year from ( min( lower( periode_occupation )))) from primmo_bash_prod.location );
	
	-- preferer today / current_date ?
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
			nb_colocataires_jour = ( select count(*) from location where jours_en_cours <@ periode_occupation::daterange );
			raise notice 'Jours en cours : %,  NB Colocataires Jours : %, NB Colocataires Réels : %, NB Colocaaires Max : %', jours_en_cours, nb_colocataires_jour, nb_colocataire_reel_sur_annee, nb_colocataire_max_sur_annee;

			nb_colocataire_reel_sur_annee = ( nb_colocataire_reel_sur_annee + primmo_bash_prod.nb_locataires_present( jours_en_cours ));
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


ALTER FUNCTION primmo_bash_prod.colocation_calculer_taux_occupation_annuel(id_bien integer, net boolean) OWNER TO yannick;

--
-- Name: date_fin_bail(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.date_fin_bail(location_id integer) RETURNS date
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
   select upper( periode_occupation ) from location where id = location_id;
$$;


ALTER FUNCTION primmo_bash_prod.date_fin_bail(location_id integer) OWNER TO yannick;

--
-- Name: enregistrer_demande_conge(integer, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.enregistrer_demande_conge(id_locataire integer, date_conge text) RETURNS void
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	-- TODO : gérer la location - cas ou un locataire change de location. Jamais au 1/07/2025
	UPDATE location
	SET periode_occupation = daterange( lower(periode_occupation), date_conge::date )
	WHERE fk_personas = id_locataire;
$$;


ALTER FUNCTION primmo_bash_prod.enregistrer_demande_conge(id_locataire integer, date_conge text) OWNER TO yannick;

--
-- Name: entretient_ajouter(text, text, text, text, date, boolean, text, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.entretient_ajouter(label text, id_equip text DEFAULT NULL::text, id_bien text DEFAULT NULL::text, id_actif text DEFAULT NULL::text, date_entretient date DEFAULT now(), est_professionnel boolean DEFAULT false, note text DEFAULT ''::text, r text DEFAULT 'YLT'::text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod', 'public'
    AS $$
	declare
		t text = '';
		id text = '';
		id_val text = '';
		sql text;
	begin
		case 
			when id_equip is not null then
				t = 'entretient_equipement';
				id = 'fk_id_equipement';
				id_val = id_equip;
			when id_bien is not null then
				t = 'entretient_bien';
				id = 'fk_id_bien';
				id_val = id_bien;
			when id_actif is not null then
				t = 'entretient_actif';
				id = 'fk_id_actif';
				id_val = id_actif;
		end case;
		
		sql = format( 'insert into %I ( label, realise_par, ts_date_entretient, est_entretient_realise_par_professionnel, note, %I ) 
					    values ( %L, %L, %L, %L, %L, %L ) 
     					returning id_entretient', t, id, label, r, date_entretient, est_professionnel, note, id_val ); 

		raise notice 'SQL: %.', sql;
		execute sql;
	end
$$;


ALTER FUNCTION primmo_bash_prod.entretient_ajouter(label text, id_equip text, id_bien text, id_actif text, date_entretient date, est_professionnel boolean, note text, r text) OWNER TO yannick;

--
-- Name: entretient_lister(text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.entretient_lister(ent_statut text DEFAULT 'TOUT'::text) RETURNS TABLE(cible_entretient text, statut text, label text, date_creation date, date_entretient date, realise_par text, est_entretient_professionnel boolean, note text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $_$
	declare
		where_clause text = '';
	begin
		-- TOUT est ajouté aux valeurs de l'enum de base ( entretient_statut ) pour enrichir les possibilitées de recherche au niveau applicatif
		if ent_statut <> 'TOUT'  then
			where_clause= format( ' and e.statut = %L::entretient_statut ', ent_statut );
		end if;

		 return query execute format ( 'select 
			case 
				when regexp_like( tableoid::regclass::text, ''equipement$'', ''i'' ) then
					''EQUIPEMENT''
				when regexp_like( tableoid::regclass::text, ''actif$'', ''i'' ) then
					''ACTIF''
				when regexp_like( tableoid::regclass::text, ''bien$'', ''i'' ) then
					''PROPRIETE''
			end as type_entretient,
			e.statut::text,
			e.label,
			e.ts_date_creation::date, 
			e.ts_date_entretient::date,
			e.realise_par,
			e.est_entretient_realise_par_professionnel,
			e.note
		from entretient e 
		WHERE 1=1 
		%s
		order by e.ts_date_creation desc', where_clause );
	end
$_$;


ALTER FUNCTION primmo_bash_prod.entretient_lister(ent_statut text) OWNER TO yannick;

--
-- Name: equipement_ajouter_entretient(text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.equipement_ajouter_entretient(id_equip text) RETURNS TABLE(label_equipemtn text, label_entretient text, date_entretient date, est_entretient_professionnel boolean, note text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	 select 
		eq.label,
		e.label, 
		e.ts_date_entretient::date,
		e.est_entretient_professionnel,
		e.note
	from entretient e 
	inner join equipement eq on eq.id_equipement = e.fk_id_equipement 
	WHERE e.fk_id_equipement = id_equip
	order by e.ts_date_entretient;
$$;


ALTER FUNCTION primmo_bash_prod.equipement_ajouter_entretient(id_equip text) OWNER TO yannick;

--
-- Name: equipement_ajouter_entretient(text, text, date, boolean, text, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.equipement_ajouter_entretient(label text, id_equip text, date_entretient date DEFAULT now(), est_professionnel boolean DEFAULT false, note text DEFAULT ''::text, r text DEFAULT 'YLT'::text) RETURNS text
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod', 'public'
    AS $$
	 insert into entretient_equipement ( label, realise_par, ts_date_entretient, est_entretient_realise_par_professionnel, note, fk_id_equipement ) 
	 values ( label, r, date_entretient, est_professionnel, note, id_equip )
     returning id_entretient;
$$;


ALTER FUNCTION primmo_bash_prod.equipement_ajouter_entretient(label text, id_equip text, date_entretient date, est_professionnel boolean, note text, r text) OWNER TO yannick;

--
-- Name: equipement_ajouter_entretient(text, text, date, boolean, text, text, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.equipement_ajouter_entretient(label text, id_equip text, date_entretient date DEFAULT now(), est_professionnel boolean DEFAULT false, statut text DEFAULT 'A FAIRE'::text, note text DEFAULT ''::text, r text DEFAULT 'YLT'::text) RETURNS text
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod', 'public'
    AS $$
	 insert into entretient_equipement ( label, realise_par, ts_date_entretient, est_entretient_realise_par_professionnel, note, fk_id_equipement ) 
	 values ( label, r, date_entretient, est_professionnel, note, id_equip )
     returning id_entretient;
$$;


ALTER FUNCTION primmo_bash_prod.equipement_ajouter_entretient(label text, id_equip text, date_entretient date, est_professionnel boolean, statut text, note text, r text) OWNER TO yannick;

--
-- Name: equipement_associer_actif(text, integer, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.equipement_associer_actif(id_equip text, id_act integer, msg text DEFAULT ''::text) RETURNS text
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod', 'public'
    AS $$
	with cte as (
		select equipement_dissocier( id_equip ) as dissociation
	) insert into equipement_association_actif ( fk_id_equipement, fk_id_actif, ts_date_debut, note )
			values ( id_equip, id_act, now(), replace( ( select dissociation from cte ), ( select dissociation from cte ), msg ) )
			returning id_association_equipement as id_ass_eq
$$;


ALTER FUNCTION primmo_bash_prod.equipement_associer_actif(id_equip text, id_act integer, msg text) OWNER TO yannick;

--
-- Name: equipement_declarer_fin_de_vie(text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.equipement_declarer_fin_de_vie(id_equip text) RETURNS text
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	select equipement_dissocier( id_equip );
	update equipement set est_fin_de_vie = true where id_equipement = id_equip returning id_equipement;
$$;


ALTER FUNCTION primmo_bash_prod.equipement_declarer_fin_de_vie(id_equip text) OWNER TO yannick;

--
-- Name: equipement_dissocier(text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.equipement_dissocier(id_equip text) RETURNS text
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	with cte as (
			select 
				DISTINCT ON ( fk_id_equipement, ts_date_debut ) id_association_equipement id,
				ts_date_debut as association_en_cour 
			from equipement_association_actif 
			where fk_id_equipement = id_equip
			ORDER BY ts_date_debut DESC, fk_id_equipement
			LIMIT 1
	) update equipement_association_actif 
			set ts_date_fin = now() - interval '1 day'
			from cte
			where id_association_equipement = id  
			returning id_association_equipement

$$;


ALTER FUNCTION primmo_bash_prod.equipement_dissocier(id_equip text) OWNER TO yannick;

--
-- Name: equipement_lister_a_associer(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.equipement_lister_a_associer() RETURNS TABLE(categorie text, id_equipement text, label text, marque text, reference text, numero_serie text, prix_achat integer, ts_date_achat date, ts_date_mise_en_service date, est_entretient_obligatoire boolean)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	 select
		c.label,
		e.id_equipement,
		e.label, 
		e.marque,
		e.reference,
		e.numero_serie,
		e.prix_achat,
		e.ts_date_achat,
		e.ts_date_mise_en_service,
		e.est_entretient_obligatoire 
	from equipement e 
	left outer join equipement_association_actif a on e.id_equipement = a.fk_id_equipement 
	inner join categories_equipement c on c.id_categorie = e.fk_categorie_equipement
	WHERE 
		a.id_association_equipement is null
		or (
			a.id_association_equipement is not null
			and
			a.id_association_equipement = ANY (
				select distinct on ( fk_id_equipement ) id_association_equipement from equipement_association_actif where ts_date_fin is not null order by fk_id_equipement desc
			)
		)
	order by c.id_categorie, e.label;
$$;


ALTER FUNCTION primmo_bash_prod.equipement_lister_a_associer() OWNER TO yannick;

--
-- Name: equipement_lister_entretient(text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.equipement_lister_entretient(id_equip text) RETURNS TABLE(label_equipement text, label_entretient text, date_entretient date, est_entretient_professionnel boolean, note text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	 select 
		eq.label,
		e.label, 
		e.ts_date_entretient::date,
		e.est_entretient_realise_par_professionnel,
		e.note
	from entretient_equipement e 
	inner join equipement eq on eq.id_equipement = e.fk_id_equipement 
	WHERE e.fk_id_equipement = id_equip
	order by e.ts_date_entretient desc;
$$;


ALTER FUNCTION primmo_bash_prod.equipement_lister_entretient(id_equip text) OWNER TO yannick;

--
-- Name: equipement_lister_par_actif(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.equipement_lister_par_actif(id_actif integer) RETURNS TABLE(categorie text, label text, marque text, reference text, numero_serie text, prix_achat integer, ts_date_achat date, ts_date_mise_en_service date, est_entretient_obligatoire boolean)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	 select 
		c.label,
		e.label, 
		e.marque,
		e.reference,
		e.numero_serie,
		e.prix_achat,
		e.ts_date_achat,
		e.ts_date_mise_en_service,
		e.est_entretient_obligatoire
	from equipement_association_actif a 
	inner join equipement e on e.id_equipement = a.fk_id_equipement 
	inner join actif actif on a.fk_id_actif = actif.id
	inner join categories_equipement c on c.id_categorie = e.fk_categorie_equipement
	inner join bien b ON actif.fk_bien = b.id
	WHERE 
		actif.id = id_actif
		and
		a.ts_date_fin is null
	order by c.id_categorie;
$$;


ALTER FUNCTION primmo_bash_prod.equipement_lister_par_actif(id_actif integer) OWNER TO yannick;

--
-- Name: equipement_lister_par_caategorie(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.equipement_lister_par_caategorie(id_categorie integer) RETURNS TABLE(label_categorie text, label text, marque text, reference text, numero_serie text, prix_achat integer, ts_date_achat date, ts_date_mise_en_service date, est_entretient_obligatoire boolean)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	 select 
		c.label,
		e.label, 
		e.marque,
		e.reference,
		e.numero_serie,
		e.prix_achat,
		e.ts_date_achat,
		e.ts_date_mise_en_service,
		e.est_entretient_obligatoire
	from equipement e
	inner join categories_equipement c on e.fk_categorie_equipement = c.id_categorie
	WHERE c.id_categorie = id_categorie;
$$;


ALTER FUNCTION primmo_bash_prod.equipement_lister_par_caategorie(id_categorie integer) OWNER TO yannick;

--
-- Name: equipement_lister_par_categorie(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.equipement_lister_par_categorie(id_cat integer) RETURNS TABLE(label_categorie text, label_actif text, label text, marque text, reference text, numero_serie text, prix_achat integer, ts_date_achat date, ts_date_mise_en_service date, est_entretient_obligatoire boolean)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$

	SELECT 
		e.id_equipement,
		e.LABEL,
		case
			-- quand un equipement est partagé entre plusieurs actifs ...
			when count( a.id ) > 1 then 
				concat_ws( ' ', 'Partagé par :', string_agg( a.LABEL, ', ' ))
			else
				 string_agg( a.LABEL, ', ' )
		END as actifs,
		e.marque,
		e.reference,
		e.numero_serie,
		e.prix_achat,
		e.ts_date_achat,
		e.ts_date_mise_en_service,
		e.est_entretient_obligatoire
	from primmo_bash_prod.equipement e
	inner join equipement_association_actif ass on ass.fk_id_equipement = e.id_equipement 
	inner join actif a on ass.fk_id_actif = a.id
	GROUP BY e.id_equipement HAVING e.fk_categorie_equipement = id_cat;

$$;


ALTER FUNCTION primmo_bash_prod.equipement_lister_par_categorie(id_cat integer) OWNER TO yannick;

--
-- Name: equipement_rechercher(text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.equipement_rechercher(txt text) RETURNS TABLE(id_eq text, label text, vendu_par text, marque text, reference text, numero_serie text, note text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	SELECT 
		e.id_equipement,
		e.label,
		e.vendu_par,
		e.marque,
		e.reference,
		e.numero_serie,
		e.note
 	FROM equipement e
	WHERE to_tsvector('french', label || ' ' || vendu_par || ' ' || marque || ' ' || reference || note ) 
    	@@ plainto_tsquery('french', txt );
$$;


ALTER FUNCTION primmo_bash_prod.equipement_rechercher(txt text) OWNER TO yannick;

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

CREATE FUNCTION primmo_bash_prod.lire_derniere_date_regul(location_id integer) RETURNS date
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
  d date;
 begin
 	raise notice 'FONCTION : lire_derniere_date_regul';

  d = ( select max( ts_date_regularisation ) from regularisation where fk_location = location_id );
  
  if d is null then
    raise warning 'Aucune Régularisation trouvée pour la location : %', location_id;
  end if;
 
  return d;
 end
$$;


ALTER FUNCTION primmo_bash_prod.lire_derniere_date_regul(location_id integer) OWNER TO yannick;

--
-- Name: lister_demande_conge_active(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.lister_demande_conge_active() RETURNS TABLE(location_id integer, label_bien text, label_actif text, nom text, prenom text, fin_bail date, delai_j integer)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	SELECT
		l.id as location_id, 
		b.label as label_bien,
		a.label as label_actif,
		nom,
		prenom,
		upper(periode_occupation),
		upper(periode_occupation) - current_date as delai_j
	FROM location l
	inner join personas p on p.id = l.fk_personas
	inner join actif a on a.id = l.fk_actif
	inner join bien b on b.id = a.fk_bien
	WHERE
		upper(periode_occupation) IS NOT NULL
		AND periode_occupation @> current_date
	ORDER BY l.id;

$$;


ALTER FUNCTION primmo_bash_prod.lister_demande_conge_active() OWNER TO yannick;

--
-- Name: lister_locataires(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.lister_locataires(id_bien integer) RETURNS TABLE(id integer, nom text, prenom text, debut_bail text, fin_bail text, label_actif text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	select 
		l.id, 
		p.nom, 
		p.prenom, 
		lower( periode_occupation ) as debut_bail, 
		case 
			when upper( periode_occupation ) is not null then 
				upper( periode_occupation )::text
			else
				'... bail en cours ...'
		end as fin_bail,
		a.label
	from location l
	inner join personas p on p.id = l.fk_personas
	inner join actif a on a.id = l.fk_actif
	inner join bien b on b.id = a.fk_bien
	where b.id = id_bien
	order by l.id;
$$;


ALTER FUNCTION primmo_bash_prod.lister_locataires(id_bien integer) OWNER TO yannick;

--
-- Name: lister_locataires_anciens(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.lister_locataires_anciens(id_bien integer) RETURNS TABLE(id integer, nom text, prenom text, debut_bail date, fin_bail date, label_actif text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
select 
	l.id, 
	nom, 
	prenom, 
	lower( periode_occupation ), 
	upper( periode_occupation ), 
	a.label
from location l
inner join actif a on a.id = l.fk_actif 
inner join personas p on p.id = l.fk_personas
inner join bien b on b.id =  a.fk_bien
where b.id = id_bien 
and current_date > upper( periode_occupation )  
order by l.id; 
$$;


ALTER FUNCTION primmo_bash_prod.lister_locataires_anciens(id_bien integer) OWNER TO yannick;

--
-- Name: lister_locataires_presents(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.lister_locataires_presents(id_bien integer DEFAULT 0) RETURNS TABLE(id integer, nom text, prenom text, debut_bail date, label_actif text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	declare
		w text = '';
	begin
		if id_bien <> 0 then
			w = format( ' and b.id = %s', id_bien );
		end if;

		return query execute format( 'select 
			l.id, 
			nom, 
			prenom, 
			lower( periode_occupation ), 
			a.label
		from location l
		inner join actif a on a.id = l.fk_actif
		inner join personas p on p.id = l.fk_personas
		inner join bien b on b.id = a.fk_bien
		where 1 = 1
		%s
		and ( 
			upper( periode_occupation ) is null
			or 
			( upper( periode_occupation ) is not null and periode_occupation @> current_date )
		) 
		order by l.id', w ); 
	end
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
		id_loc = ( select id from location where id = id_locataire );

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

CREATE FUNCTION primmo_bash_prod.locataire_lire_basique_info(id_location integer) RETURNS TABLE(lieu text, nom text, prenom text, id_actif integer, date_entree date, label_actif text, total_provisions_reglees numeric, nb_regul integer)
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
			primmo_bash_prod.total_provisions_payees_a_date( id_location )::numeric( 10, 2 ) as total_provisions_reglees,
			( select count( id ) from  primmo_bash_prod.regularisation where fk_location = id_location ) as nb_regul -- avoid the aggregate constraint ( group by all projected columns )
		from location l
		inner join actif a on a.id = l.fk_actif
		inner join personas p on p.id = l.fk_personas
		inner join bien b on b.id = a.fk_bien  
		where l.id = id_location;
$$;


ALTER FUNCTION primmo_bash_prod.locataire_lire_basique_info(id_location integer) OWNER TO yannick;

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
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
-- Name: location_lire_lignes_regularisations(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.location_lire_lignes_regularisations(id_regularisation integer) RETURNS SETOF primmo_bash_prod.ligne_regularisation
    LANGUAGE sql IMMUTABLE SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
		select
			l.*
		from primmo_bash_prod.ligne_regularisation l 
		inner join primmo_bash_prod.regularisation r on r.id = l.fk_regularisation
		where r.id = 5;
$$;


ALTER FUNCTION primmo_bash_prod.location_lire_lignes_regularisations(id_regularisation integer) OWNER TO yannick;

--
-- Name: location_lire_regularisation(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.location_lire_regularisation(id_location integer) RETURNS text
    LANGUAGE plpgsql IMMUTABLE SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	declare
		rec record;
	begin
			raise notice 'FO?CTION : location_lire_regularisation';
			return 'zoooom';
	end;
$$;


ALTER FUNCTION primmo_bash_prod.location_lire_regularisation(id_location integer) OWNER TO yannick;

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

    nb_locataires = ( select count(*) from location where d::date <@ periode_occupation::daterange );
   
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
-- Name: prepa_equipement_lister_par_actif(); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.prepa_equipement_lister_par_actif() RETURNS TABLE(label text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	SELECT
		concat_ws( ' ', b.label, '>', a.label, '(', count(ass.id_association_equipement), ')', ':', a.id )	
	FROM
		primmo_bash_prod.actif a
	left outer JOIN bien b ON a.fk_bien = b.id
	LEFT OUTER JOIN equipement_association_actif ass ON ass.fk_id_actif = a.id
	WHERE ass.ts_date_fin IS NULL
	GROUP BY b.label, a.id
	ORDER BY b.label, a.label
$$;


ALTER FUNCTION primmo_bash_prod.prepa_equipement_lister_par_actif() OWNER TO yannick;

--
-- Name: prepa_equipement_lister_par_actif(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.prepa_equipement_lister_par_actif(id_actif integer) RETURNS TABLE(label text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	SELECT
		concat_ws( ' ', b.label, '>', a.label, '(', count(a.id), ')', ':', a.id )
	FROM
		actif a
	INNER JOIN bien b ON
		a.fk_bien = b.id
	INNER JOIN association_equipement ass ON
		ass.fk_id_actif = a.id
	WHERE
		ass.ts_date_fin IS NULL
	GROUP BY
		b.label,
		a.id
	ORDER BY
		b.label,
		a.label
$$;


ALTER FUNCTION primmo_bash_prod.prepa_equipement_lister_par_actif(id_actif integer) OWNER TO yannick;

--
-- Name: quittance_generer(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.quittance_generer(location_id integer) RETURNS void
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
	
	if not locataire_existe( location_id ) then
		raise notice 'Aucune location trouvée avec l''id : %.', location_id;
		return;
	end if;

	date_derniere_quittance = ( select concat( periode_couverte, '-01' )::date from quittance where fk_location = location_id order by id desc limit 1 );
	
	-- DATA INIT
	select loyer_mensuel_hc, provision_charge_mensuelle, loyer_total, 
		concat( denomination, ' ', nom, ' ', prenom ),
		concat( '_', nom, '_', prenom, '_'), 
		a.adresse
		into loyer_hc, provision_charges, montant_total, locataire_denomination, locataire_nom_prenom, adresse_locataire
	from location l
	inner join actif a on l.fk_actif = a.id 
	inner join personas p on l.fk_personas = p.id 
	where l.id = location_id;
	

	select 	
		config -> 'bailleur_adresse',
		config -> 'bailleur_denomination_sociale',
		config -> 'quittance_lieux',
		config -> 'quittance_tpl'
	into adresse_bailleur, bailleur_denomination, lieux_quittance, quittance_tpl
	from location l 
	inner join actif a on l.fk_actif = a.id 
	inner join bien b on a.fk_bien = b.id 
	where l.id = location_id;  
	-- END DATA INIT
 
	-- si le locataire existe, on peut à minima, générer la première quittance
	if date_derniere_quittance is null then
		raise notice 'Aucune quittance trouvée.';
		raise notice 'Génération des quittances depuis le début du bail ...';

		quittance_fmt = quittance_tpl;

		date_debut_bail = ( select lower( periode_occupation ) from location where id = location_id );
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
		quittance_nom_fichier = 'quittance_loc_id_' || location_id || locataire_nom_prenom ||quittance_periode || '.pdf';
	
		quittance_fmt = ( select quittance_remplir( 
					quittance_fmt, bailleur_denomination, adresse_bailleur, locataire_denomination, adresse_locataire, 
					date_debut_premiere_quittance::text, date_fin_premiere_quittance::text,	date_paiement_quittance::text, date_emission_quittance::text, lieux_quittance, 
					prorata_loyer_hc::text, prorata_provision_charges::text, prorata_loyer_total::text, montant_total_lettre, quittance_periode ) );

		raise notice 'Quittance TPL >> %', quittance_fmt;

		insert into quittance ( fk_location, ts_date_emission, periode_couverte, contenu, nom_fichier ) values 
		( location_id, date_emission_quittance, quittance_periode, quittance_fmt, replace( quittance_nom_fichier, ' ', '_' ) );
	
		raise notice 'Quittance FMT >>  %', quittance_fmt;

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
	date_fin_bail = ( select date_fin_bail ( location_id ));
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

			-- on primmo_bash_prod si on arrive sur la fin de bail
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
			quittance_nom_fichier = 'quittance_loc_id_' || location_id || locataire_nom_prenom ||quittance_periode || '.pdf';

			insert into quittance ( fk_location, ts_date_emission, periode_couverte, contenu, nom_fichier) values 
			( location_id, date_emission_quittance, quittance_periode, quittance_fmt, replace( quittance_nom_fichier, ' ', '_' ) );
  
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


ALTER FUNCTION primmo_bash_prod.quittance_generer(location_id integer) OWNER TO yannick;

--
-- Name: quittance_periode_arret(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.quittance_periode_arret(location_id integer) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
	declare 
		date_fin_bail date;
		d date;
	BEGIN
		date_fin_bail = date_fin_bail( location_id );
		
		if date_fin_bail is not null then
			d = date_fin_bail; 
		else
			d = current_date;
		end if;

		return to_char( d, 'YYYY-MM' );
	END
$$;


ALTER FUNCTION primmo_bash_prod.quittance_periode_arret(location_id integer) OWNER TO yannick;

--
-- Name: FUNCTION quittance_periode_arret(location_id integer); Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON FUNCTION primmo_bash_prod.quittance_periode_arret(location_id integer) IS 'HELPER FUNCTION. Renvoi la période d''arret des quittances. Si fin de bail connu : la période d''arrêt est la date de fin de bail. Sinon, on s''arrete à la période courrante';


--
-- Name: quittance_remplir(text, text, text, text, text, text, text, text, text, text, text, text, text, text, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.quittance_remplir(INOUT quittance_fmt text, bailleur_denomination text, adresse_bailleur text, locataire_denomination text, adresse_locataire text, date_debut_quittance text, date_fin_quittance text, date_paiement_quittance text, date_emission_quittance text, lieux_quittance text, loyer_hc text, provision_charges text, montant_total text, montant_total_lettre text, periode_couverte text) RETURNS text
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

		-- returns from INOUT parameter ( quittance_fmt )
	END;
$$;


ALTER FUNCTION primmo_bash_prod.quittance_remplir(INOUT quittance_fmt text, bailleur_denomination text, adresse_bailleur text, locataire_denomination text, adresse_locataire text, date_debut_quittance text, date_fin_quittance text, date_paiement_quittance text, date_emission_quittance text, lieux_quittance text, loyer_hc text, provision_charges text, montant_total text, montant_total_lettre text, periode_couverte text) OWNER TO yannick;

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
			p.nom, 
			p.prenom,
			count( q.id ) nb_quittance,
			max( q.periode_couverte )  derniere_quittance
		from location l
		inner join personas p on l.fk_personas = p.id
		LEFT OUTER JOIN quittance q
		ON q.fk_location = l.id
		GROUP BY l.id, p.nom, p.prenom
		order by id
	) SELECT 
		concat( 
			'> ', l.nom, ' ', prenom, '. ',
			CASE WHEN nb_quittance = 0 THEN 
				'QUITTANCABLE ! Aucune Quittance trouvée'
			ELSE 
				CASE WHEN quittance_periode_arret( l.id ) = derniere_quittance THEN 
						concat( 'A jour. ', l.nb_quittance, ' Quittance(s)' )
					WHEN quittance_periode_arret( l.id ) > derniere_quittance THEN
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
-- Name: regularisation_creer_pour_location(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.regularisation_creer_pour_location(location_id integer) RETURNS primmo_bash_prod.regularisation_out_type
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
  montant_regul numeric := 0;
  oResult regularisation_out_type;
 begin
	raise notice 'FONCTION regularisation_creer_pour_location ( version standart - pas forfait, de moyenne ... ). ';
	-- PRE CONDITIONS & SORTIES ...


	if not regularisation_precondition_calcul( location_id ) then
		oResult.msg = 'KO - Les préconditions pour un appel de charge, réel ou fictif ne sont pas remplies pour le location : ' || location_id || '. ( voir notifications / logs ).';
		oResult.value = null; 
		return oResult;
	end if;
  

  -- regularisation_moteur_de_calcul = fonction en tronc commun avec est_pertinente
  PERFORM regularisation_moteur_de_calcul( location_id, 'calcul' );
  

  montant_regul = ( select credit_bailleur_sur_provision from regularisation where FK_COLOCATAIRE = location_id ORDER BY id DESC LIMIT 1 ); 

  raise notice 'A REGLER : %', montant_regul;
  
  oResult.msg = 'Nouvelle régularisation créee ';
  oResult.value = montant_regul;
  return oResult;
end
$$;


ALTER FUNCTION primmo_bash_prod.regularisation_creer_pour_location(location_id integer) OWNER TO yannick;

--
-- Name: regularisation_est_pertinente(integer, text); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.regularisation_est_pertinente(id_location integer, date_regul text DEFAULT now()) RETURNS boolean
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
	tab_char text = E'\t';
 	location_existe boolean;
   	est_pertinent boolean = false;
	est_cloture boolean;
    id_regul integer;
	date_debut_bail date;
	date_fin_bail date;
	periode_location_a_recouvrir daterange; 
	periode_charges daterange;
 BEGIN
	 RAISE notice 'FONCTION : Charges Sont Pertinentes.';
	
	-- PRECONDITIONS & SORTIES
	 SELECT EXISTS ( SELECT id FROM location AS c WHERE id = id_location ) INTO location_existe ;
	 IF NOT location_existe THEN 
	 	RAISE EXCEPTION '% [ KO ] - Location demandée inexistante.', tab_char;
	 END IF;
	
	 est_cloture = ( SELECT est_charge_cloture FROM location AS c WHERE id = id_location );
	 if est_cloture then 
	 	return false;
	 end if;
	
	 if charges_sont_cloturables( id_location) then 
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
	
	id_regul = ( select max(id) from TEST.REGULARISATION where FK_COLOCATAIRE = id_location );
	IF id_regul IS NOT NULL THEN
		-- contient au moin un type de charge
		-- pour ceux absents remonter dans les regul eventuellement jusqu'au début du bail
		raise notice '% Regularisation trouvée pour la location : %', id_location, tab_char; 
		raise notice '% Lancement de l''analyse de la situation : Appel de la fonction  regularisation_moteur_de_calcul...', tab_char;
	
		RETURN regularisation_moteur_de_calcul( id_location, 'est_pertinent' );
	else  
		-- pas de régul. On cherche des dates de facture supérieures à la date de début de bail du locataire
		date_debut_bail = ( select lower( PERIODE_OCCUPATION  ) from TEST.COLOCATAIRE C where id = id_location );

		raise notice '% Regularisation non trouvée pour la location : %', id_location, tab_char;
		raise notice '% Utilisation du début de bail pour la recherche de pertinence : %', date_debut_bail, tab_char;
	
		date_fin_bail = date_fin_bail( id_location );

		if date_fin_bail is not null then
			periode_location_a_recouvrir = daterange( date_debut_bail, date_fin_bail );
		else					
			periode_location_a_recouvrir = daterange( date_debut_bail, current_date );
		end if;

		est_pertinent = periode_location_a_recouvrir && periode_charges;
		raise notice '% periode_location_a_recouvrir : %, periode_charges : %, est_pertinent : %.', periode_location_a_recouvrir, periode_charges, est_pertinent, tab_char;

		RETURN est_pertinent;
	end if;
 end 
$$;


ALTER FUNCTION primmo_bash_prod.regularisation_est_pertinente(id_location integer, date_regul text) OWNER TO yannick;

--
-- Name: regularisation_est_presente(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.regularisation_est_presente(location_id integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER PARALLEL SAFE
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
   regularisation_existe boolean;
 begin
	RAISE notice 'FONCTION : regularisation_est_presente.';

	select exists( select count(*) from regularisation where fk_location = location_id having count(*) > 0 ) into regularisation_existe;
	raise notice 'regularisation_existe : %', regularisation_existe;
   
	return regularisation_existe;
 end
$$;


ALTER FUNCTION primmo_bash_prod.regularisation_est_presente(location_id integer) OWNER TO yannick;

--
-- Name: regularisation_moteur_de_calcul(integer, text, date); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.regularisation_moteur_de_calcul(location_id integer, algo_type text, d date DEFAULT NULL::date) RETURNS boolean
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

	regularisation_est_cloturable = charges_sont_cloturables( location_id );
	regularisation_existe := regularisation_est_presente( location_id );

	id_old_regularisation = ( select max(id) from TEST.REGULARISATION where fk_location = location_id );
	select lower ( periode_occupation ), upper ( periode_occupation ) INTO date_debut_bail, date_fin_bail from location where id = location_id;

	IF algo_type = 'calcul' THEN 
		provisions_payees = calcul_provisions_payees( location_id, current_date );

		insert into regularisation ( fk_location, ts_date_regularisation, total_charges_provisionnees ) values
		( location_id, date_regul, provisions_payees ) returning id into id_new_regularisation;
	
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
					WHERE r.fk_location = %s and lr.fk_type_charge = %s
					ORDER BY r.id DESC',  location_id, c )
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

					  montant_j = ( select max( montant_journalier ) from charges where fk_type_charge = c and periode && ( select periode_occupation from location where id = location_id ) );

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


ALTER FUNCTION primmo_bash_prod.regularisation_moteur_de_calcul(location_id integer, algo_type text, d date) OWNER TO yannick;

--
-- Name: regularisation_precondition_calcul(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.regularisation_precondition_calcul(location_id integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 begin
	raise notice 'FONCTION : regularisation_precondition_calcul ( commune a un appel de charge réel / fictif ).';

	if charges_sont_cloturees( location_id ) then
		raise notice 'CHARGES DEJA CLOTUREES. location : %', location_id; 
		return false;
	end if;

	if not regularisation_est_pertinente( location_id ) then
		raise notice 'Pas de nouvelles charges à impacter au location : %', location_id; 
		return false;
	end if;

	return true;
 end
$$;


ALTER FUNCTION primmo_bash_prod.regularisation_precondition_calcul(location_id integer) OWNER TO yannick;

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

CREATE FUNCTION primmo_bash_prod.total_loyer_payes_hc_a_date(location_id integer) RETURNS numeric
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

	select upper( periode_occupation ) into date_fin_calcul from primmo_bash_prod.location where id = location_id;

	if date_fin_calcul is null then
		 date_fin_calcul = current_date;
	end if;

	select loyer_mensuel_hc * ( extract( years from age (date_fin_calcul, lower( periode_occupation )  ) ) * 12 )
	    +
    ( loyer_mensuel_hc * extract( month from age ( date_fin_calcul, lower( periode_occupation )  ) ) )
    	+
    ( ( loyer_mensuel_hc / 30.5 ) * extract( day from age( date_fin_calcul, lower( periode_occupation )  ) ) )
		into m
	from location  
	where id = location_id;

   return m;
 end
$$;


ALTER FUNCTION primmo_bash_prod.total_loyer_payes_hc_a_date(location_id integer) OWNER TO yannick;

--
-- Name: total_provisions_payees_a_date(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.total_provisions_payees_a_date(location_id integer) RETURNS numeric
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

	select upper( periode_occupation ) into date_fin_calcul from location where id = location_id;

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
	from location  
	where id = location_id;

   return m;
 end
$$;


ALTER FUNCTION primmo_bash_prod.total_provisions_payees_a_date(location_id integer) OWNER TO yannick;

--
-- Name: verbose_duration_bail(integer); Type: FUNCTION; Schema: primmo_bash_prod; Owner: yannick
--

CREATE FUNCTION primmo_bash_prod.verbose_duration_bail(location_id integer) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'primmo_bash_prod'
    AS $$
 declare
  date_fin_calcul date;
  prefix text = '';
  msg text;
 BEGIN
	 raise notice 'FONCTION : verbose_duration_bail';

	select upper( periode_occupation ) into date_fin_calcul from location where id = location_id;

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
	from location  
	where id = location_id;

		--select upper( periode_occupation ) - lower( periode_occupation )as duration from primmo_bash_prod.locataire;

   return prefix || msg;
 end
$$;


ALTER FUNCTION primmo_bash_prod.verbose_duration_bail(location_id integer) OWNER TO yannick;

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
    est_inventaire_complet boolean DEFAULT false NOT NULL,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
    fk_location integer,
    ts_date_emission date DEFAULT CURRENT_DATE NOT NULL,
    jour_reconduction text,
    periode_assuree daterange NOT NULL,
    adresse_assuree text,
    emetteur text,
    est_reconduction_tacite boolean DEFAULT false,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text,
    CONSTRAINT tacite CHECK ((((upper(periode_assuree) IS NULL) AND (jour_reconduction IS NOT NULL)) OR ((upper(periode_assuree) IS NOT NULL) AND (jour_reconduction IS NULL))))
);


ALTER TABLE primmo_bash_prod.assurance_resp_civ OWNER TO yannick;

--
-- Name: TABLE assurance_resp_civ; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TABLE primmo_bash_prod.assurance_resp_civ IS 'La colonne jour_reconduction est valide uniquement dans le cas d''un contrat en reconduction tacite.';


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
    fk_location integer,
    ts_date_relance timestamp with time zone DEFAULT now() NOT NULL,
    email_corps text NOT NULL,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
-- Name: categories_equipement; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.categories_equipement (
    id_categorie integer NOT NULL,
    label text NOT NULL,
    description text,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
);


ALTER TABLE primmo_bash_prod.categories_equipement OWNER TO yannick;

--
-- Name: TABLE categories_equipement; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TABLE primmo_bash_prod.categories_equipement IS 'MASTER DATA. Cette table liste les catégories servant à classer les équipements.';


--
-- Name: categories_equipement_id_categorie_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.categories_equipement ALTER COLUMN id_categorie ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.categories_equipement_id_categorie_seq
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
    fk_location integer,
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
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text,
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
    note text NOT NULL,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
-- Name: entretient; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.entretient (
    id_entretient character(26) DEFAULT public.generate_ulid() NOT NULL,
    label text NOT NULL,
    realise_par text DEFAULT 'YLT'::text NOT NULL,
    statut primmo_bash_prod.entretient_statut DEFAULT 'A FAIRE'::primmo_bash_prod.entretient_statut NOT NULL,
    ts_date_creation timestamp with time zone DEFAULT now() NOT NULL,
    ts_date_entretient timestamp with time zone,
    est_entretient_realise_par_professionnel boolean DEFAULT false,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
);


ALTER TABLE primmo_bash_prod.entretient OWNER TO yannick;

--
-- Name: TABLE entretient; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TABLE primmo_bash_prod.entretient IS 'USER DATA. Cette table liste les entretients apportés au matériel.';


--
-- Name: entretient_actif; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.entretient_actif (
    fk_id_actif integer NOT NULL
)
INHERITS (primmo_bash_prod.entretient);


ALTER TABLE primmo_bash_prod.entretient_actif OWNER TO yannick;

--
-- Name: entretient_bien; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.entretient_bien (
    fk_id_bien integer NOT NULL
)
INHERITS (primmo_bash_prod.entretient);


ALTER TABLE primmo_bash_prod.entretient_bien OWNER TO yannick;

--
-- Name: entretient_equipement; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.entretient_equipement (
    fk_id_equipement character(26) NOT NULL
)
INHERITS (primmo_bash_prod.entretient);


ALTER TABLE primmo_bash_prod.entretient_equipement OWNER TO yannick;

--
-- Name: equipement; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.equipement (
    id_equipement character(26) DEFAULT public.generate_ulid() NOT NULL,
    fk_categorie_equipement smallint NOT NULL,
    fk_periodicite_entretient smallint,
    fk_piece smallint,
    label text NOT NULL,
    vendu_par text,
    marque text,
    reference text,
    numero_serie text,
    prix_achat real,
    puissance_watt integer,
    ts_date_achat timestamp with time zone,
    ts_date_mise_en_service timestamp with time zone,
    est_entretient_obligatoire boolean DEFAULT false,
    est_obligatoire boolean DEFAULT false,
    est_fin_de_vie boolean DEFAULT false,
    est_commun boolean DEFAULT false,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text,
    CONSTRAINT equipement_verifier_dates CHECK (
CASE
    WHEN ((ts_date_achat IS NOT NULL) AND (ts_date_mise_en_service IS NOT NULL)) THEN (ts_date_mise_en_service >= ts_date_achat)
    ELSE NULL::boolean
END)
);


ALTER TABLE primmo_bash_prod.equipement OWNER TO yannick;

--
-- Name: TABLE equipement; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TABLE primmo_bash_prod.equipement IS 'USER DATA. Cette table répertorie les équipements matériels du parc/patrimoine immobilier. Equipements qui pourrons, ou pas, faire partie d''un inventaire.';


--
-- Name: equipement_association_actif; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.equipement_association_actif (
    id_association_equipement character(26) DEFAULT public.generate_ulid() NOT NULL,
    fk_id_equipement character(26) NOT NULL,
    fk_id_actif integer,
    fk_id_bien integer,
    ts_date_debut timestamp with time zone DEFAULT '9999-12-31 00:00:00+01'::timestamp with time zone NOT NULL,
    ts_date_fin timestamp with time zone,
    quantite integer DEFAULT 1 NOT NULL,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
);


ALTER TABLE primmo_bash_prod.equipement_association_actif OWNER TO yannick;

--
-- Name: TABLE equipement_association_actif; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TABLE primmo_bash_prod.equipement_association_actif IS 'MAPPING DATA. Equipement > ( Actif / Bien ). Permet de lier plusieurs entité, ';


--
-- Name: equipement_suivi_etat; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.equipement_suivi_etat (
    id_suivi character(26) DEFAULT public.generate_ulid() NOT NULL,
    fk_id_equipement character(26) NOT NULL,
    fk_etat_equipement smallint DEFAULT 1 NOT NULL,
    ts_date_observation timestamp with time zone DEFAULT now() NOT NULL,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
);


ALTER TABLE primmo_bash_prod.equipement_suivi_etat OWNER TO yannick;

--
-- Name: TABLE equipement_suivi_etat; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TABLE primmo_bash_prod.equipement_suivi_etat IS 'MAPPING DATA. Equipement / Etat. Permet de suivre l''état d''un équipement.';


--
-- Name: etat_equipement; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.etat_equipement (
    id_etat smallint NOT NULL,
    label text NOT NULL,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
);


ALTER TABLE primmo_bash_prod.etat_equipement OWNER TO yannick;

--
-- Name: TABLE etat_equipement; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TABLE primmo_bash_prod.etat_equipement IS 'MASTER DATA. Liste les états possibles d''un équipement';


--
-- Name: etat_equipement_id_etat_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE SEQUENCE primmo_bash_prod.etat_equipement_id_etat_seq
    AS smallint
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE primmo_bash_prod.etat_equipement_id_etat_seq OWNER TO yannick;

--
-- Name: etat_equipement_id_etat_seq; Type: SEQUENCE OWNED BY; Schema: primmo_bash_prod; Owner: yannick
--

ALTER SEQUENCE primmo_bash_prod.etat_equipement_id_etat_seq OWNED BY primmo_bash_prod.etat_equipement.id_etat;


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
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
    prenom text NOT NULL,
    nom text NOT NULL,
    email text,
    fk_actif integer,
    fk_reservation integer,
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
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
    fk_personas integer,
    fk_actif integer,
    fk_reservation integer,
    periode_occupation daterange NOT NULL,
    loyer_mensuel_hc numeric NOT NULL,
    montant_caution numeric NOT NULL,
    montant_caution_restituee numeric,
    provision_charge_mensuelle numeric NOT NULL,
    loyer_total numeric GENERATED ALWAYS AS ((loyer_mensuel_hc + provision_charge_mensuelle)) STORED,
    date_depart_reelle date,
    date_cloturabilite_effective date,
    est_charge_cloturable boolean DEFAULT false NOT NULL,
    est_charge_cloture boolean DEFAULT false NOT NULL,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
-- Name: periodicite_entretient; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.periodicite_entretient (
    id_periodicite smallint NOT NULL,
    label text NOT NULL,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
);


ALTER TABLE primmo_bash_prod.periodicite_entretient OWNER TO yannick;

--
-- Name: TABLE periodicite_entretient; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TABLE primmo_bash_prod.periodicite_entretient IS 'MASTER DATA. Liste les periodicitées d''entretient possibles pour un équipement donné';


--
-- Name: periodicite_entretient_id_periodicite_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE SEQUENCE primmo_bash_prod.periodicite_entretient_id_periodicite_seq
    AS smallint
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE primmo_bash_prod.periodicite_entretient_id_periodicite_seq OWNER TO yannick;

--
-- Name: periodicite_entretient_id_periodicite_seq; Type: SEQUENCE OWNED BY; Schema: primmo_bash_prod; Owner: yannick
--

ALTER SEQUENCE primmo_bash_prod.periodicite_entretient_id_periodicite_seq OWNED BY primmo_bash_prod.periodicite_entretient.id_periodicite;


--
-- Name: personas; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.personas (
    id integer NOT NULL,
    denomination primmo_bash_prod.denomination DEFAULT 'Mr'::primmo_bash_prod.denomination NOT NULL,
    role primmo_bash_prod.app_role DEFAULT 'locataire'::primmo_bash_prod.app_role NOT NULL,
    activite text NOT NULL,
    prenom text NOT NULL,
    nom text NOT NULL,
    date_naissance date,
    email text,
    telephone text,
    adresse text,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
-- Name: piece; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.piece (
    id integer NOT NULL,
    label text,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
);


ALTER TABLE primmo_bash_prod.piece OWNER TO yannick;

--
-- Name: piece_id_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE primmo_bash_prod.piece ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME primmo_bash_prod.piece_id_seq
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
    fk_location integer,
    ts_date_emission date DEFAULT CURRENT_DATE NOT NULL,
    periode_couverte character(7) NOT NULL,
    numero_quittance smallint NOT NULL,
    contenu text,
    nom_fichier text,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
    fk_location integer NOT NULL,
    ts_date_regularisation timestamp with time zone NOT NULL,
    credit_bailleur_sur_provision numeric GENERATED ALWAYS AS ((total_charges_reelles_individuelles - total_charges_provisionnees)) STORED,
    montant_reel_demande numeric,
    total_charges_provisionnees numeric NOT NULL,
    total_charges_reelles_individuelles numeric,
    total_charges_reelles_globalles numeric,
    est_soldee boolean DEFAULT false NOT NULL,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
);


ALTER TABLE primmo_bash_prod.regularisation OWNER TO yannick;

--
-- Name: TABLE regularisation; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TABLE primmo_bash_prod.regularisation IS 'Les colonnes est_forcee_* enregistrent le fait qu''une régularisation soit forcée ( avec un calcul basée, sur une moyenne réelle, arbitraire, ou sur un forfait. Dans ce cas, un arrangement a été trouvé et le recouvrement factures / période_occupation n''est pas obligatoire. Si une régularisation est forcée, elle est à priori finale. Enfin, si une régularisation est forcée, aucune ligne_regularisation ne doit exister.';


--
-- Name: regularisation_fk_location_seq; Type: SEQUENCE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE SEQUENCE primmo_bash_prod.regularisation_fk_location_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE primmo_bash_prod.regularisation_fk_location_seq OWNER TO yannick;

--
-- Name: regularisation_fk_location_seq; Type: SEQUENCE OWNED BY; Schema: primmo_bash_prod; Owner: yannick
--

ALTER SEQUENCE primmo_bash_prod.regularisation_fk_location_seq OWNED BY primmo_bash_prod.regularisation.fk_location;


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
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
    ts_date_peremption date GENERATED ALWAYS AS ((ts_date_creation + '45 days'::interval)) STORED,
    montant_arrhes numeric DEFAULT 100.00 NOT NULL,
    est_confirme boolean DEFAULT false NOT NULL,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
-- Name: suivi_equipement_etat; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.suivi_equipement_etat (
    id_suivi character(26) DEFAULT public.generate_ulid() NOT NULL,
    fk_id_equipement character(26) NOT NULL,
    fk_etat_equipement smallint DEFAULT 1 NOT NULL,
    ts_date_observation timestamp with time zone DEFAULT now() NOT NULL,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
);


ALTER TABLE primmo_bash_prod.suivi_equipement_etat OWNER TO yannick;

--
-- Name: TABLE suivi_equipement_etat; Type: COMMENT; Schema: primmo_bash_prod; Owner: yannick
--

COMMENT ON TABLE primmo_bash_prod.suivi_equipement_etat IS 'MAPPING DATA. Equipement / Etat. Permet de suivre l''état d''un équipement.';


--
-- Name: type_charge; Type: TABLE; Schema: primmo_bash_prod; Owner: yannick
--

CREATE TABLE primmo_bash_prod.type_charge (
    id integer NOT NULL,
    label text NOT NULL,
    montant_forfaitaire_journalier_individuel numeric,
    note text,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
    note text NOT NULL,
    xtra_data jsonb,
    libre_1 text,
    libre_2 text,
    libre_3 text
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
-- Name: entretient_actif id_entretient; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_actif ALTER COLUMN id_entretient SET DEFAULT public.generate_ulid();


--
-- Name: entretient_actif realise_par; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_actif ALTER COLUMN realise_par SET DEFAULT 'YLT'::text;


--
-- Name: entretient_actif statut; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_actif ALTER COLUMN statut SET DEFAULT 'A FAIRE'::primmo_bash_prod.entretient_statut;


--
-- Name: entretient_actif ts_date_creation; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_actif ALTER COLUMN ts_date_creation SET DEFAULT now();


--
-- Name: entretient_actif est_entretient_realise_par_professionnel; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_actif ALTER COLUMN est_entretient_realise_par_professionnel SET DEFAULT false;


--
-- Name: entretient_bien id_entretient; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_bien ALTER COLUMN id_entretient SET DEFAULT public.generate_ulid();


--
-- Name: entretient_bien realise_par; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_bien ALTER COLUMN realise_par SET DEFAULT 'YLT'::text;


--
-- Name: entretient_bien statut; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_bien ALTER COLUMN statut SET DEFAULT 'A FAIRE'::primmo_bash_prod.entretient_statut;


--
-- Name: entretient_bien ts_date_creation; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_bien ALTER COLUMN ts_date_creation SET DEFAULT now();


--
-- Name: entretient_bien est_entretient_realise_par_professionnel; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_bien ALTER COLUMN est_entretient_realise_par_professionnel SET DEFAULT false;


--
-- Name: entretient_equipement id_entretient; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_equipement ALTER COLUMN id_entretient SET DEFAULT public.generate_ulid();


--
-- Name: entretient_equipement realise_par; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_equipement ALTER COLUMN realise_par SET DEFAULT 'YLT'::text;


--
-- Name: entretient_equipement statut; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_equipement ALTER COLUMN statut SET DEFAULT 'A FAIRE'::primmo_bash_prod.entretient_statut;


--
-- Name: entretient_equipement ts_date_creation; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_equipement ALTER COLUMN ts_date_creation SET DEFAULT now();


--
-- Name: entretient_equipement est_entretient_realise_par_professionnel; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_equipement ALTER COLUMN est_entretient_realise_par_professionnel SET DEFAULT false;


--
-- Name: etat_equipement id_etat; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.etat_equipement ALTER COLUMN id_etat SET DEFAULT nextval('primmo_bash_prod.etat_equipement_id_etat_seq'::regclass);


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
-- Name: periodicite_entretient id_periodicite; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.periodicite_entretient ALTER COLUMN id_periodicite SET DEFAULT nextval('primmo_bash_prod.periodicite_entretient_id_periodicite_seq'::regclass);


--
-- Name: quittance numero_quittance; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.quittance ALTER COLUMN numero_quittance SET DEFAULT nextval('primmo_bash_prod.quittance_numero_quittance_seq'::regclass);


--
-- Name: regularisation fk_location; Type: DEFAULT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.regularisation ALTER COLUMN fk_location SET DEFAULT nextval('primmo_bash_prod.regularisation_fk_location_seq'::regclass);


--
-- Data for Name: actif; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.actif VALUES
	(1, 1, 'Chambre 1', 20, '30 rue du Maréchal Foch, N°7, Chambre 1, 37 270 Montlouis sur Loire', true, false, 'La plus grande ( + confort, - prix ( non bloquant )). Au RDC ( facile d''accès ), proche porte entrée. Atout charme ( sol travertin, grande cheminée ornementale, mobilier qualitatif. Nég : prix, proche PE. ', NULL, NULL, NULL, NULL),
	(2, 1, 'Chambre 2', 16, '30 rue du Maréchal Foch, N°7, Chambre 2, 37 270 Montlouis sur Loire', true, false, 'Taille moyenne. 1er Et. Accès partagée avec 3 chambres. Charme : sol parquet rustique. Jolie Cheminée. Murs finition vynile. Nég : sous escalier.', NULL, NULL, NULL, NULL),
	(3, 1, 'Chambre 3', 14, '30 rue du Maréchal Foch, N°7, Chambre 3, 37 270 Montlouis sur Loire', true, false, 'Taille moyenne. 1er Et. Accès partagée avec 3 chambres. Charme : sol parquet rustique. Niche avec bureau intégré. Vue jardin. Nég : Collée SDB + cloison ch4 + odeur imprégnée.', NULL, NULL, NULL, NULL),
	(4, 1, 'Chambre 4', 14, '30 rue du Maréchal Foch, N°7, Chambre 4, 37 270 Montlouis sur Loire', true, false, 'Taille moyenne. 1er Et. Accès partagée avec 3 chambres. Charme : sol parquet rustique. Sous bassement mûr en pierre. Vue jardin. Nég : cloison ch3', NULL, NULL, NULL, NULL),
	(5, 1, 'Chambre 5', 10, '30 rue du Maréchal Foch, N°7, Chambre 5, 37 270 Montlouis sur Loire', true, false, 'La plus petite. 2nd Et. Accès partagée avec 3 chambres. Charme : sous rampant. Grand rangement. Idéal petit budget / étudiant ( calme, prix ) / pied à terre. Nég : ?', NULL, NULL, NULL, NULL),
	(6, 1, 'Chambre 6', 18, '30 rue du Maréchal Foch, N°7, Chambre 6, 37 270 Montlouis sur Loire', true, false, 'Taille moyenne. 2nd Et. Accès partagée avec 3 chambres. Charme : sous rampant partiel, volumes intéressant, rangement, belle vue dégagée en hauteur, Nég : ?', NULL, NULL, NULL, NULL),
	(7, 1, 'Chambre 7', 19, '30 rue du Maréchal Foch, N°7, Chambre 7, 37 270 Montlouis sur Loire', true, false, 'Grande chambre sous les combles. Rangement Nombreux. Velux.', NULL, NULL, NULL, NULL),
	(8, 2, 'Studio 1', 38, '28 bis rue du Maréchal Foch, Studio 1, 37 270 Montlouis sur Loire', true, false, 'RAS', NULL, NULL, NULL, NULL),
	(9, 2, 'Studio 2', 30, '28 bis rue du Maréchal Foch, Studio 2, 37 270 Montlouis sur Loire', true, false, '06/2025 : Fenetres à changer à la prochaîne relocation. Dont vasistas SDB. SDB sur vide sanitaire ( puisard ? ). S''y trouve une pompe eau grise, jamais servie ( raccordement passe par la SDB : tuyeau PVC 100mm. ). SDB : Pas d''humidité au plafond, mais équipements métallisés oxydés ( du à la nature froide de la matière. ). Inter SDB HS > Applique avec intérupteur.', NULL, NULL, NULL, NULL),
	(10, 2, 'Studio 3', 20, '30 rue du Maréchal Foch, Studio 3, 37 270 Montlouis sur Loire', true, false, 'PHOTOS A FAIRE !!! Refait à neuf, fenêtre, coffre, sdb, cuisine, au 01/05/2025. Suite locataire UDAF.', NULL, NULL, NULL, NULL),
	(11, 2, 'Studio 4', 20, '30 rue du Maréchal Foch, Studio 4, 37 270 Montlouis sur Loire', true, false, 'Changer les fenêtres ?', NULL, NULL, NULL, NULL),
	(12, 2, 'Studio 5', 28, '30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire', true, false, 'Changer les fenêtres ?', NULL, NULL, NULL, NULL),
	(13, 2, 'Studio 6', 22, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', true, false, '', NULL, NULL, NULL, NULL),
	(14, 1, 'Local Technique', 20, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(15, 1, 'Réserve Personnelle', 15, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(16, 1, 'Cave Maison', 35, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(17, 1, 'Cave Maison ( sous rue )', 35, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(18, 2, 'Cave ( sous Studio 5 )', 35, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(19, 1, 'Local Commun RDC', 35, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(20, 1, 'Local Commun 1er', 35, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(21, 2, 'Entrée Commune ( 28bis )', 6, '28 bis rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(22, 2, 'Extérieur ( arrière )', 500, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(23, 2, 'Extérieur ( côté rue )', 100, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(24, 2, 'Dépendance Cheminée', 20, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(25, 2, 'Dépendance Jardin', 20, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, 'Réserve Materiaux & stockage outillage jardin', NULL, NULL, NULL, NULL),
	(26, 3, 'Appt 1', 35, '38 rue Grande, Apt 1, 36 800 Saint Gaultier', true, false, 'T2 - 1er logement situé sous les combles, côté jardin. Combles ayant servies d''atelier', NULL, NULL, NULL, NULL),
	(27, 3, 'Appt 2', 43, '38 rue Grande, Apt 2, 36 800 Saint Gaultier', true, false, 'T2 - Dans la tour, au premier palier.', NULL, NULL, NULL, NULL),
	(28, 3, 'Appt B', 29, '38 rue Grande, Apt B, 36 800 Saint Gaultier', true, false, 'T1 - Ex projet Air B''n''B. Situé au dessus de l''ancienne bouquinerie', NULL, NULL, NULL, NULL),
	(29, 3, 'Appt 3', 36, '38 rue Grande, Apt 3, 36 800 Saint Gaultier', true, false, 'DUPLEX. Dans la tour, au premier palier.', NULL, NULL, NULL, NULL),
	(30, 3, 'Appt 4', 36, '38 rue Grande, Apt 4, 36 800 Saint Gaultier', true, false, 'Au RDC, dans le bâtiment côté jardin.', NULL, NULL, NULL, NULL),
	(31, 3, 'Appt 6', 40, '38 rue Grande, Apt 6, 36 800 Saint Gaultier', true, false, 'T3 - 1er logement situé sous les combles, côté jardin. Combles ayant servies d''atelier', NULL, NULL, NULL, NULL),
	(32, 3, 'Commerce 1', 36, '38 rue Grande, MMA, 36 800 Saint Gaultier', true, false, 'MMA ...', NULL, NULL, NULL, NULL),
	(33, 3, 'Commerce 2', 30, '36 rue Grande 36 800 Saint Gaultier', true, false, 'Ex bouquinerie. Située au 36 rue Grande ...', NULL, NULL, NULL, NULL),
	(34, 3, 'Garage 1', 20, 'rue du centre, Garage 1, 36 800 Saint Gaultier', false, false, '', NULL, NULL, NULL, NULL),
	(35, 3, 'Garage 2', 20, 'rue du centre, Garage 2, 36 800 Saint Gaultier', false, false, '', NULL, NULL, NULL, NULL),
	(36, 3, 'Grande Comble', 100, '', false, false, 'Potentiel.', NULL, NULL, NULL, NULL),
	(37, 3, 'Petite Comble', 100, '', false, false, 'Potentiel. Actuellement Atelier.', NULL, NULL, NULL, NULL),
	(38, 3, 'Petit Cellier', 30, '', false, false, 'Potentiel. Sous Appt 6. Réserve locataire Appt 4.', NULL, NULL, NULL, NULL),
	(39, 3, 'Grand Cellier', 50, '', false, false, 'Potentiel. Sous Appt 1. Réserve locataire Appt 4.', NULL, NULL, NULL, NULL),
	(40, 3, 'Local Commun Tour', 35, '', false, false, 'Code cadenas 364 ou 483', NULL, NULL, NULL, NULL),
	(41, 3, 'Entrée Principale ( couloir )', 20, '', false, false, '', NULL, NULL, NULL, NULL),
	(42, 3, 'Entrée Secondaire ( couloir )', 15, '', false, false, '', NULL, NULL, NULL, NULL),
	(43, 3, 'Cour', 35, '', false, false, '', NULL, NULL, NULL, NULL),
	(44, 3, 'Cave', 200, '', false, false, '', NULL, NULL, NULL, NULL),
	(45, 3, 'WC pied de Tour', 8, '', false, false, 'Sur fosse principale', NULL, NULL, NULL, NULL),
	(46, 3, 'Dégagement pied de Tour', 2, '', false, false, 'Sur fosse principale', NULL, NULL, NULL, NULL),
	(47, 4, 'Studio RDC', 29, '', true, false, 'RDC.', NULL, NULL, NULL, NULL),
	(48, 4, 'Duplex 1er', 60, '', true, false, 'Duplex...', NULL, NULL, NULL, NULL),
	(49, 4, 'Cave', 30, '', false, false, 'Emplacement Chauffe Eau, apprt RDC. Arrivée d''eau + compteurs divisionnaires. Dépot pour outillage. Espace stockage possible mais accès difficile.', NULL, NULL, NULL, NULL),
	(50, 1, 'Cuisine', 20, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(51, 1, 'WC RDC', 20, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(52, 1, 'Salon', 20, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(53, 1, 'Buanderie', 80, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(54, 1, 'SDB Douche', 5, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL),
	(55, 1, 'SDB Baignoire', 12, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', false, false, '', NULL, NULL, NULL, NULL);


--
-- Data for Name: assurance_resp_civ; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.assurance_resp_civ VALUES
	(1, 1, '2025-05-09', NULL, '[2025-05-09,2025-12-29)', '', 'Crédit Agricole', false, '', NULL, NULL, NULL, NULL),
	(2, 2, '2024-08-01', NULL, '[2024-01-13,2025-04-01)', '', 'Macif', false, '', NULL, NULL, NULL, NULL),
	(3, 2, '2025-05-22', '2025-04-04', '[2025-04-01,)', '', 'Macif', false, '', NULL, NULL, NULL, NULL),
	(4, 3, '2025-05-09', NULL, '[2025-05-09,2025-12-29)', '', 'Crédit Agricole', false, '', NULL, NULL, NULL, NULL),
	(5, 4, '2024-03-13', NULL, '[2024-03-15,2025-01-01)', '', 'MatMut', false, '', NULL, NULL, NULL, NULL),
	(6, 5, '2023-09-16', NULL, '[2023-09-17,2024-09-18)', '', 'Lemonade', false, '', NULL, NULL, NULL, NULL),
	(7, 5, '2025-05-22', NULL, '[2024-09-17,2025-09-17)', '', 'Lemonade', false, '', NULL, NULL, NULL, NULL),
	(8, 6, '2023-06-05', NULL, '[2023-06-05,2024-06-05)', '', 'Acheel', false, '', NULL, NULL, NULL, NULL),
	(9, 7, '2021-12-18', NULL, '[2021-12-15,2022-04-02)', '', 'Macif', false, '', NULL, NULL, NULL, NULL),
	(10, 9, '2022-02-25', NULL, '[2022-06-01,2023-01-01)', '', 'MatMut', false, '', NULL, NULL, NULL, NULL),
	(11, 9, '2023-10-22', NULL, '[2023-10-22,2024-01-01)', '', 'MatMut', false, '', NULL, NULL, NULL, NULL),
	(12, 10, '2021-07-06', NULL, '[2021-07-08,2022-07-02)', '', 'Banque Populaire ( Val de France )', false, '', NULL, NULL, NULL, NULL),
	(13, 11, '2022-12-06', NULL, '[2022-07-19,2023-07-20)', '', 'Crédit Mutuel', false, '', NULL, NULL, NULL, NULL),
	(14, 11, '2021-07-13', NULL, '[2021-07-19,2022-07-20)', '', 'Crédit Mutuel', false, '', NULL, NULL, NULL, NULL),
	(15, 13, '2021-08-18', NULL, '[2021-08-28,2022-08-28)', '', 'Allianz', false, '', NULL, NULL, NULL, NULL),
	(16, 14, '2023-12-15', NULL, '[2023-12-14,2024-12-15)', '', 'CIC', false, '', NULL, NULL, NULL, NULL),
	(17, 15, '2023-12-13', NULL, '[2023-12-14,2024-12-15)', '', 'Lemonade', false, '', NULL, NULL, NULL, NULL),
	(18, 16, '2024-02-19', NULL, '[2024-02-03,2025-03-03)', '', 'Crédit Mutuel', false, '', NULL, NULL, NULL, NULL),
	(19, 18, '2024-04-03', '2024-04-03', '[2024-04-06,)', '', 'MAIF', false, '', NULL, NULL, NULL, NULL),
	(20, 18, '2025-05-22', '2024-04-03', '[2025-01-01,)', '', 'MAIF', false, '', NULL, NULL, NULL, NULL),
	(21, 19, '2024-04-22', NULL, '[2024-04-23,2025-04-23)', '', 'Direct Assurance', false, '', NULL, NULL, NULL, NULL),
	(22, 19, '2024-11-26', NULL, '[2024-11-26,2026-01-01)', '', 'Banque Populaire', false, '', NULL, NULL, NULL, NULL),
	(23, 20, '2024-10-07', NULL, '[2024-10-23,2025-09-11)', '', 'GMF', false, '', NULL, NULL, NULL, NULL),
	(24, 21, '2024-10-07', NULL, '[2024-10-28,2025-10-28)', '', 'GMF', false, '', NULL, NULL, NULL, NULL),
	(25, 22, '2024-10-24', NULL, '[2024-10-28,2025-10-28)', '', 'Cardiff IARD', false, '', NULL, NULL, NULL, NULL),
	(26, 24, '2025-02-24', NULL, '[2025-02-24,2026-02-24)', '', 'Allianz', false, '', NULL, NULL, NULL, NULL),
	(27, 25, '2025-05-19', NULL, '[2025-05-30,2026-05-01)', '', 'Thélem', false, '', NULL, NULL, NULL, NULL),
	(28, 27, '2021-09-06', NULL, '[2021-09-06,2022-09-05)', '', 'Mutuelle de Poitiers Assurance', false, '', NULL, NULL, NULL, NULL),
	(29, 28, '2022-07-18', NULL, '[2022-07-21,2023-07-02)', '', 'AXA', false, '', NULL, NULL, NULL, NULL),
	(30, 29, '2022-07-18', NULL, '[2022-07-21,2023-07-02)', '', 'Macif', false, '', NULL, NULL, NULL, NULL),
	(31, 30, '2023-05-10', NULL, '[2023-05-10,2024-02-02)', '', 'GMF', false, '', NULL, NULL, NULL, NULL),
	(32, 30, '2025-02-27', NULL, '[2025-02-27,2026-03-06)', '', 'Crédit Agricole', false, '', NULL, NULL, NULL, NULL),
	(33, 31, '2024-09-07', '2024-09-07', '[2024-09-07,)', '', 'MACIF', false, '', NULL, NULL, NULL, NULL),
	(34, 32, '2025-05-22', NULL, '[2024-10-01,2025-10-01)', '', 'AXA', false, '', NULL, NULL, NULL, NULL),
	(35, 33, '2025-02-28', NULL, '[2025-02-28,2026-02-02)', '', 'AXA', false, '', NULL, NULL, NULL, NULL),
	(36, 38, '2021-07-06', NULL, '[2021-07-06,2022-07-02)', '', 'Filiassur', false, '', NULL, NULL, NULL, NULL),
	(37, 38, '2025-01-03', NULL, '[2025-02-01,2026-02-01)', '', 'La Banque Postale Assurance', false, '', NULL, NULL, NULL, NULL),
	(38, 39, '2023-11-20', NULL, '[2023-06-01,2024-06-02)', '', 'MMA', false, '', NULL, NULL, NULL, NULL),
	(39, 39, '2025-06-05', NULL, '[2025-06-01,2026-06-02)', '', 'MMA', false, '', NULL, NULL, NULL, NULL),
	(40, 40, '2025-06-23', NULL, '[2025-01-01,2027-01-01)', '', 'MMA', false, 'MMA Pro-PME', NULL, NULL, NULL, NULL);


--
-- Data for Name: assurance_resp_civ_relance; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.assurance_resp_civ_relance VALUES
	(28, 23, '2025-05-22 11:49:52.48847+02', 'Bonjour **Melle Beya Lucie**,   



après recherche, l''attestation d''assurance habitation ne figure pas dans votre dossier locatif.  


Pour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement,  


Lors de votre demande, merci de bien préciser l''adresse suivante :  

**30 rue du Maréchal Foch, N°7, Chambre 1, 37 270 Montlouis sur Loire**  

  
 
Pour rappel, l''absence d''attestation d''assurance habitation est un *motif de résiliation du bail*.  


Merci d''avance de votre compréhension et de votre réactivité,   

Cordialement    
Mr Yannick Le Tallec  ', NULL, NULL, NULL, NULL, NULL),
	(29, 32, '2025-05-22 11:49:54.018056+02', 'Bonjour **Mr Gaillard Vivien**,   



après recherche, l''attestation d''assurance habitation ne figure pas dans votre dossier locatif.  


Pour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement,  


Lors de votre demande, merci de bien préciser l''adresse suivante :  

**38 rue Grande, Apt 2, 36 800 Saint Gaultier**  

  
 
Pour rappel, l''absence d''attestation d''assurance habitation est un *motif de résiliation du bail*.  


Merci d''avance de votre compréhension et de votre réactivité,   

Cordialement    
Mr Yannick Le Tallec  ', NULL, NULL, NULL, NULL, NULL),
	(32, 5, '2025-05-22 11:49:57.751783+02', 'Bonjour **Mr Pigné Anthonin**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : **2023-09-16**, par  **Lemonade**.  
est arriveé à son terme depuis le **2024-09-18**.  


Pour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   


Pour votre demande, merci de bien indiquer l''adresse suivante :  

**30 rue du Maréchal Foch, Studio 1, 37 270 Montlouis sur Loire**  

  

En vous souhaitant une bonne réception   
Cordialement   
Mr Yannick Le Tallec  ', NULL, NULL, NULL, NULL, NULL),
	(33, 2, '2025-05-22 11:49:59.093485+02', 'Bonjour **Mr Renard Jerôme**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : **2024-08-01**, par  **Macif**.  
est arriveé à son terme depuis le **2025-04-01**.  


Pour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   


Pour votre demande, merci de bien indiquer l''adresse suivante :  

**30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire**  

  

En vous souhaitant une bonne réception   
Cordialement   
Mr Yannick Le Tallec  ', NULL, NULL, NULL, NULL, NULL),
	(34, 19, '2025-05-22 11:50:00.686728+02', 'Bonjour **Mr Rognat Denis**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : **2024-04-22**, par  **Direct Assurance**.  
est arriveé à son terme depuis le **2025-04-23**.  


Pour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   


Pour votre demande, merci de bien indiquer l''adresse suivante :  

**30 rue du Maréchal Foch, N°7, Chambre 6, 37 270 Montlouis sur Loire**  

  

En vous souhaitant une bonne réception   
Cordialement   
Mr Yannick Le Tallec  ', NULL, NULL, NULL, NULL, NULL),
	(35, 18, '2025-05-22 11:50:02.360077+02', 'Bonjour **Mr Marida Vincent**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : **2024-04-03**, par  **MAIF**.  
est arriveé à son terme depuis le **2025-04-06**.  


Pour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   


Pour votre demande, merci de bien indiquer l''adresse suivante :  

**30 rue du Maréchal Foch, N°7, Chambre 2, 37 270 Montlouis sur Loire**  

  

En vous souhaitant une bonne réception   
Cordialement   
Mr Yannick Le Tallec  ', NULL, NULL, NULL, NULL, NULL),
	(36, 39, '2025-05-22 15:31:24.416973+02', 'Bonjour **Mme Seve de Jardin Erika**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : **2023-11-20**, par  **MMA**.  
est arriveé à son terme depuis le **2024-06-02**.  


Pour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   


Pour votre demande, merci de bien indiquer l''adresse suivante :  

**38 rue Grande, Apt 1, 36 800 Saint Gaultier**  

  

En vous souhaitant une bonne réception   
Cordialement   
Mr Yannick Le Tallec  ', NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: bien; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.bien VALUES
	(1, NULL, 'Montlouis Maison', 200, '2023-12-01', 911, '"quittance_tpl"=>"# QUITTANCE DU LOYER  
## PERIODE COUVERTE : {{ periode_couverte }}  

*********

Nom / Prénom ou Dénomination sociale du Bailleur : **{{ bailleur_denomination }}**  

Adresse du bailleur : *{{ bailleur_adresse }}*  

Nom et Prénom du locataire : **{{ locataire_denomination }}**  

Adresse du locataire : *{{ locataire_adresse }}*  


> Je soussigné,  *{{ bailleur_denomination }}*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *{{ quittance_montant_total }}* euros ( *{{ quittance_montant_total_lettres }}* ), au titre du paiement du loyer et des charges pour la période de location du *{{ quittance_debut_periode }}* au *{{ quittance_fin_periode }}*.  
Ce paiement étant réputé à l''initiative du locataire ou de sa caution.   
Et lui en donne quittance, sous réserve de tous mes droits.  


Détails du règlement :

+ Loyer : **{{ quittance_montant_loyer_hc }}** euros

+ Provisions Charges : **{{ quittance_montant_provision_charges }}** euros

+ Total : **{{ quittance_montant_total }}** euros



Date de réception du paiement : **{{ quittance_date_paiement }}**  

*********

Fait à : *{{ quittance_lieux }}*

Le : *{{ quittance_date_emission }}*

Signature bailleur  :

![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}", "quittance_lieux"=>"Montlouis sur Loire", "bailleur_adresse"=>"30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire", "propriete_adresse"=>"30 rue du Maréchal Foch, N°7, 37 270 Montlouis sur Loire", "quittance_email_tpl"=>"Bonjour,  
  
  
  
  
vous trouverez en PJ les quittances demandées.  
Vous en souhaitant une bonne réception.  
  
  
  
  
Cordialement,  


", "charges_obligatoires"=>"1,2,3", "assurance_email_alerte_tpl"=>"Bonjour **{{ locataire_denomination }}**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : {{ date_emission }}, et émise par : **{{ assurance_emetteur }}**,  
arrive bientôt à son terme.  


Pour éviter toute situation délicate, merci d''anticiper et de mettre à jour votre situation rapidement ( à minima **avant le {{ date_expiration }}** ),  


Pour votre demande, merci d''indiquer l''adresse suivante :  

**{{ actif_adresse }}**  

  


En vous souhaitant une bonne réception  
Dans l''attente de votre attestation renouvellée,  


Cordialement  
{{ bailleur_denomination }}", "assurance_email_perime_tpl"=>"Bonjour **{{ locataire_denomination }}**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : **{{ date_emission }}**, par  **{{ assurance_emetteur }}**.  
est arriveé à son terme depuis le **{{ date_expiration }}**.  


Pour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   


Pour votre demande, merci de bien indiquer l''adresse suivante :  

**{{ actif_adresse }}**  

  

En vous souhaitant une bonne réception   
Cordialement   
{{ bailleur_denomination }}  ", "assurance_email_default_tpl"=>"Bonjour **{{ locataire_denomination }}**,   



sauf erreur de notre part, votre attestation d''assurance habitation semble absente de votre dossier.  



Pour éviter toute situation délicate, merci de mettre à jour votre situation rapidement,  



Lors de votre demande, merci de bien préciser l''adresse suivante :  



**{{ actif_adresse }}**  

  
 
*Pour rappel, l''absence d''attestation d''assurance habitation est un motif de résiliation du bail*.  



Merci d''avance de votre réactivité,   
En vous souhaitant bonne reception,

Cordialement    
{{ bailleur_denomination }}  ", "bailleur_denomination_sociale"=>"Mr Yannick Le Tallec"', 'Colocation de 7 chambres', NULL, NULL, NULL, NULL),
	(2, NULL, 'Montlouis Atelier', 180, '2022-07-01', NULL, '"quittance_tpl"=>"# QUITTANCE DU LOYER  
## PERIODE COUVERTE : {{ periode_couverte }}  

*********

Nom / Prénom ou Dénomination sociale du Bailleur : **{{ bailleur_denomination }}**  

Adresse du bailleur : *{{ bailleur_adresse }}*  

Nom et Prénom du locataire : **{{ locataire_denomination }}**  

Adresse du locataire : *{{ locataire_adresse }}*  


> Je soussigné,  *{{ bailleur_denomination }}*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *{{ quittance_montant_total }}* euros ( *{{ quittance_montant_total_lettres }}* ), au titre du paiement du loyer et des charges pour la période de location du *{{ quittance_debut_periode }}* au *{{ quittance_fin_periode }}*.  
Ce paiement étant réputé à l''initiative du locataire ou de sa caution.   
Et lui en donne quittance, sous réserve de tous mes droits.  


Détails du règlement :

+ Loyer : **{{ quittance_montant_loyer_hc }}** euros

+ Provisions Charges : **{{ quittance_montant_provision_charges }}** euros

+ Total : **{{ quittance_montant_total }}** euros



Date de réception du paiement : **{{ quittance_date_paiement }}**  

*********

Fait à : *{{ quittance_lieux }}*

Le : *{{ quittance_date_emission }}*

Signature bailleur  :

![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}", "quittance_lieux"=>"Montlouis sur Loire", "bailleur_adresse"=>"30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire", "propriete_adresse"=>"30 rue du Maréchal Foch, 37 270 Montlouis sur Loire", "quittance_email_tpl"=>"Bonjour,  
  
  
  
  
vous trouverez en PJ les quittances demandées.  
Vous en souhaitant une bonne réception.  
  
  
  
  
Cordialement,  


", "assurance_email_alerte_tpl"=>"Bonjour **{{ locataire_denomination }}**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : {{ date_emission }}, et émise par : **{{ assurance_emetteur }}**,  
arrive bientôt à son terme.  


Pour éviter toute situation délicate, merci d''anticiper et de mettre à jour votre situation rapidement ( à minima **avant le {{ date_expiration }}** ),  


Pour votre demande, merci d''indiquer l''adresse suivante :  

**{{ actif_adresse }}**  

  


En vous souhaitant une bonne réception  
Dans l''attente de votre attestation renouvellée,  


Cordialement  
{{ bailleur_denomination }}", "assurance_email_perime_tpl"=>"Bonjour **{{ locataire_denomination }}**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : **{{ date_emission }}**, par  **{{ assurance_emetteur }}**.  
est arriveé à son terme depuis le **{{ date_expiration }}**.  


Pour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   


Pour votre demande, merci de bien indiquer l''adresse suivante :  

**{{ actif_adresse }}**  

  

En vous souhaitant une bonne réception   
Cordialement   
{{ bailleur_denomination }}  ", "assurance_email_default_tpl"=>"Bonjour **{{ locataire_denomination }}**,   



sauf erreur de notre part, votre attestation d''assurance habitation semble absente de votre dossier.  



Pour éviter toute situation délicate, merci de mettre à jour votre situation rapidement,  



Lors de votre demande, merci de bien préciser l''adresse suivante :  



**{{ actif_adresse }}**  

  
 
*Pour rappel, l''absence d''attestation d''assurance habitation est un motif de résiliation du bail*.  



Merci d''avance de votre réactivité,   
En vous souhaitant bonne reception,

Cordialement    
{{ bailleur_denomination }}  ", "bailleur_denomination_sociale"=>"Mr Yannick Le Tallec"', 'Ensemble de 6 studios découpés dans ancien atelier', NULL, NULL, NULL, NULL),
	(3, NULL, 'Saint Gaultier', 180, '2022-07-01', NULL, '"quittance_tpl"=>"# QUITTANCE DU LOYER  
## PERIODE COUVERTE : {{ periode_couverte }}  

*********

Nom / Prénom ou Dénomination sociale du Bailleur : **{{ bailleur_denomination }}**  

Adresse du bailleur : *{{ bailleur_adresse }}*  

Nom et Prénom du locataire : **{{ locataire_denomination }}**  

Adresse du locataire : *{{ locataire_adresse }}*  


> Je soussigné,  *{{ bailleur_denomination }}*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *{{ quittance_montant_total }}* euros ( *{{ quittance_montant_total_lettres }}* ), au titre du paiement du loyer et des charges pour la période de location du *{{ quittance_debut_periode }}* au *{{ quittance_fin_periode }}*.  
Ce paiement étant réputé à l''initiative du locataire ou de sa caution.   
Et lui en donne quittance, sous réserve de tous mes droits.  


Détails du règlement :

+ Loyer : **{{ quittance_montant_loyer_hc }}** euros

+ Provisions Charges : **{{ quittance_montant_provision_charges }}** euros

+ Total : **{{ quittance_montant_total }}** euros



Date de réception du paiement : **{{ quittance_date_paiement }}**  

*********

Fait à : *{{ quittance_lieux }}*

Le : *{{ quittance_date_emission }}*

Signature bailleur  :

![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}", "quittance_lieux"=>"Saint Gaultier", "bailleur_adresse"=>"30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire", "propriete_adresse"=>"38 rue Grande, 36 800 Saint Gaultier", "quittance_email_tpl"=>"Bonjour,  
  
  
  
  
vous trouverez en PJ les quittances demandées.  
Vous en souhaitant une bonne réception.  
  
  
  
  
Cordialement,  


", "assurance_email_alerte_tpl"=>"Bonjour **{{ locataire_denomination }}**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : {{ date_emission }}, et émise par : **{{ assurance_emetteur }}**,  
arrive bientôt à son terme.  


Pour éviter toute situation délicate, merci d''anticiper et de mettre à jour votre situation rapidement ( à minima **avant le {{ date_expiration }}** ),  


Pour votre demande, merci d''indiquer l''adresse suivante :  

**{{ actif_adresse }}**  

  


En vous souhaitant une bonne réception  
Dans l''attente de votre attestation renouvellée,  


Cordialement  
{{ bailleur_denomination }}", "assurance_email_perime_tpl"=>"Bonjour **{{ locataire_denomination }}**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : **{{ date_emission }}**, par  **{{ assurance_emetteur }}**.  
est arriveé à son terme depuis le **{{ date_expiration }}**.  


Pour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   


Pour votre demande, merci de bien indiquer l''adresse suivante :  

**{{ actif_adresse }}**  

  

En vous souhaitant une bonne réception   
Cordialement   
{{ bailleur_denomination }}  ", "assurance_email_default_tpl"=>"Bonjour **{{ locataire_denomination }}**,   



sauf erreur de notre part, votre attestation d''assurance habitation semble absente de votre dossier.  



Pour éviter toute situation délicate, merci de mettre à jour votre situation rapidement,  



Lors de votre demande, merci de bien préciser l''adresse suivante :  



**{{ actif_adresse }}**  

  
 
*Pour rappel, l''absence d''attestation d''assurance habitation est un motif de résiliation du bail*.  



Merci d''avance de votre réactivité,   
En vous souhaitant bonne reception,

Cordialement    
{{ bailleur_denomination }}  ", "bailleur_denomination_sociale"=>"Mr Yannick Le Tallec"', 'Ensemble de logements ( 2 garages, 6 apartements, 2 commerces et réserve de croissance en comble de 125m2 environs.', NULL, NULL, NULL, NULL),
	(4, NULL, 'Thouars', 180, '2021-05-01', NULL, '"quittance_tpl"=>"# QUITTANCE DU LOYER  
## PERIODE COUVERTE : {{ periode_couverte }}  

*********

Nom / Prénom ou Dénomination sociale du Bailleur : **{{ bailleur_denomination }}**  

Adresse du bailleur : *{{ bailleur_adresse }}*  

Nom et Prénom du locataire : **{{ locataire_denomination }}**  

Adresse du locataire : *{{ locataire_adresse }}*  


> Je soussigné,  *{{ bailleur_denomination }}*, propriétaire et bailleur du logement désigné ci-dessus, déclare avoir perçu la somme de *{{ quittance_montant_total }}* euros ( *{{ quittance_montant_total_lettres }}* ), au titre du paiement du loyer et des charges pour la période de location du *{{ quittance_debut_periode }}* au *{{ quittance_fin_periode }}*.  
Ce paiement étant réputé à l''initiative du locataire ou de sa caution.   
Et lui en donne quittance, sous réserve de tous mes droits.  


Détails du règlement :

+ Loyer : **{{ quittance_montant_loyer_hc }}** euros

+ Provisions Charges : **{{ quittance_montant_provision_charges }}** euros

+ Total : **{{ quittance_montant_total }}** euros



Date de réception du paiement : **{{ quittance_date_paiement }}**  

*********

Fait à : *{{ quittance_lieux }}*

Le : *{{ quittance_date_emission }}*

Signature bailleur  :

![](../Files/IMG/YLT_signature_alpha_cropped.png){height=175px display=block}", "quittance_lieux"=>"Thouars", "bailleur_adresse"=>"30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire", "propriete_adresse"=>"25 bis rue de la Porte au µPRévost, 79 100 Thouars", "quittance_email_tpl"=>"Bonjour,  
  
  
  
  
vous trouverez en PJ les quittances demandées.  
Vous en souhaitant une bonne réception.  
  
  
  
  
Cordialement,  


", "assurance_email_alerte_tpl"=>"Bonjour **{{ locataire_denomination }}**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : {{ date_emission }}, et émise par : **{{ assurance_emetteur }}**,  
arrive bientôt à son terme.  


Pour éviter toute situation délicate, merci d''anticiper et de mettre à jour votre situation rapidement ( à minima **avant le {{ date_expiration }}** ),  


Pour votre demande, merci d''indiquer l''adresse suivante :  

**{{ actif_adresse }}**  

  


En vous souhaitant une bonne réception  
Dans l''attente de votre attestation renouvellée,  


Cordialement  
{{ bailleur_denomination }}", "assurance_email_perime_tpl"=>"Bonjour **{{ locataire_denomination }}**,  


pour information, l''attestation d''assurance habitation que vous nous avez fourni le : **{{ date_emission }}**, par  **{{ assurance_emetteur }}**.  
est arriveé à son terme depuis le **{{ date_expiration }}**.  


Pour éviter toute situation délicate, je compte sur vous pour mettre à jour votre situation rapidement et me transmettre votre attestation actualisée.   


Pour votre demande, merci de bien indiquer l''adresse suivante :  

**{{ actif_adresse }}**  

  

En vous souhaitant une bonne réception   
Cordialement   
{{ bailleur_denomination }}  ", "assurance_email_default_tpl"=>"Bonjour **{{ locataire_denomination }}**,   



sauf erreur de notre part, votre attestation d''assurance habitation semble absente de votre dossier.  



Pour éviter toute situation délicate, merci de mettre à jour votre situation rapidement,  



Lors de votre demande, merci de bien préciser l''adresse suivante :  



**{{ actif_adresse }}**  

  
 
*Pour rappel, l''absence d''attestation d''assurance habitation est un motif de résiliation du bail*.  



Merci d''avance de votre réactivité,   
En vous souhaitant bonne reception,

Cordialement    
{{ bailleur_denomination }}  ", "bailleur_denomination_sociale"=>"SCI Kolenmen. Gérant : Mr Yannick Le Tallec"', 'Ensemble de 2 apartements ( RDC : studio 29 m2, Et : Duplex : 63 m2 ). Cave en sous sol.', NULL, NULL, NULL, NULL);


--
-- Data for Name: categories_equipement; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.categories_equipement VALUES
	(1, 'Autres', '', NULL, NULL, NULL, NULL, NULL),
	(2, 'Mobilier', '', NULL, NULL, NULL, NULL, NULL),
	(3, 'Outillage', '', NULL, NULL, NULL, NULL, NULL),
	(4, 'Eléctroménager', '', NULL, NULL, NULL, NULL, NULL),
	(5, 'Thermie', 'Chauffe-eau, radiateur, sèche serviette, chaudière, pompe à chaleur ...', NULL, NULL, NULL, NULL, NULL),
	(6, 'Huisserie', 'Portes / Fenêtres / Velux ... ', NULL, NULL, NULL, NULL, NULL),
	(7, 'SDB / Hygiène', 'WC, éviers, douche ...', NULL, NULL, NULL, NULL, NULL),
	(8, 'Sol', 'Parquet, Sous Couche ...', NULL, NULL, NULL, NULL, NULL),
	(9, 'Mur', 'Papier peint / Sous Couche / Toile Verre / Peinture ...', NULL, NULL, NULL, NULL, NULL),
	(10, 'Luxe', 'Sauna / Hammam / Jacuzzy, Fauteuil Massant, Piscine ...', NULL, NULL, NULL, NULL, NULL),
	(11, 'Toiture', 'Couverture / Charpente', NULL, NULL, NULL, NULL, NULL),
	(12, 'Sécurité', 'Alarme, détecteur incendie, Extincteur ...', NULL, NULL, NULL, NULL, NULL),
	(13, 'Domotique', 'Caméra, Détecteur présence, objets Connectés ...', NULL, NULL, NULL, NULL, NULL),
	(14, 'Electricité', 'Tableau, disjoncteur ...', NULL, NULL, NULL, NULL, NULL),
	(15, 'Plomberie', '', NULL, NULL, NULL, NULL, NULL),
	(16, 'Humidité / Renouvellement Air', 'VMC, désumidificateurs ...', NULL, NULL, NULL, NULL, NULL),
	(17, 'Décoration', 'Rideaux, Vases ...', NULL, NULL, NULL, NULL, NULL),
	(18, 'Sport / Loisir', 'Home Cinema, Babyfoot, Banc musculation ...', NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: charges; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.charges VALUES
	(1, 1, NULL, 1, '2023-11-21 00:00:00+01', '[2022-10-04,2023-08-22)', 98.30, DEFAULT, DEFAULT, NULL, NULL, NULL, 'réelle', NULL, NULL, NULL, NULL),
	(2, 1, NULL, 1, '2024-05-10 00:00:00+02', '[2023-08-22,2024-09-16)', 527.80, DEFAULT, DEFAULT, NULL, NULL, NULL, 'relle', NULL, NULL, NULL, NULL),
	(3, 1, NULL, 1, '2025-05-09 00:00:00+02', '[2024-09-16,2025-04-01)', 155.05, DEFAULT, DEFAULT, NULL, NULL, NULL, 'estimative', NULL, NULL, NULL, NULL),
	(4, 2, NULL, 1, '2023-12-15 00:00:00+01', '[2023-11-04,2023-12-04)', 246.17, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4J3W000000mxaW.pdf', '', NULL, NULL, NULL, NULL),
	(5, 2, NULL, 1, '2024-01-15 00:00:00+01', '[2023-12-04,2024-01-04)', 395.72, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4J3W000000ndor.pdf', '', NULL, NULL, NULL, NULL),
	(6, 2, NULL, 1, '2024-02-15 00:00:00+01', '[2024-01-04,2024-02-04)', 532.75, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4J3W0000015CCJ.pdf', '', NULL, NULL, NULL, NULL),
	(7, 2, NULL, 1, '2024-03-15 00:00:00+01', '[2024-02-04,2024-03-04)', 373.25, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4J3W0000015w3z.pdf', '', NULL, NULL, NULL, NULL),
	(8, 2, NULL, 1, '2024-04-15 00:00:00+02', '[2024-03-04,2024-04-04)', 273.27, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4J3W0000016gLB.pdf', '', NULL, NULL, NULL, NULL),
	(9, 2, NULL, 1, '2024-05-15 00:00:00+02', '[2024-04-04,2024-05-04)', 197.25, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4J3W000000alry.pdf', '', NULL, NULL, NULL, NULL),
	(10, 2, NULL, 1, '2024-06-15 00:00:00+02', '[2024-05-04,2024-06-04)', 113.11, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4J3W000000bUh9.pdf', '', NULL, NULL, NULL, NULL),
	(11, 2, NULL, 1, '2024-07-15 00:00:00+02', '[2024-06-04,2024-07-04)', 65.65, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4JSm000000DfOo.pdf', '', NULL, NULL, NULL, NULL),
	(12, 2, NULL, 1, '2024-08-15 00:00:00+02', '[2024-07-04,2024-08-04)', 48.94, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4JSm000000PAig.pdf', '', NULL, NULL, NULL, NULL),
	(13, 2, NULL, 1, '2024-09-15 00:00:00+02', '[2024-08-04,2024-09-04)', 46.00, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4JSm000000c0H4.pdf', '', NULL, NULL, NULL, NULL),
	(14, 2, NULL, 1, '2024-10-15 00:00:00+02', '[2024-09-04,2024-10-04)', 83.49, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4JSm000000oku8.pdf', '', NULL, NULL, NULL, NULL),
	(15, 2, NULL, 1, '2024-11-15 00:00:00+01', '[2024-10-04,2024-11-04)', 196.94, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4JSm0000010dqT.pdf', '', NULL, NULL, NULL, NULL),
	(16, 2, NULL, 1, '2024-12-15 00:00:00+01', '[2024-11-04,2024-12-04)', 426.63, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4JSm000001ECyZ.pdf', '', NULL, NULL, NULL, NULL),
	(17, 2, NULL, 1, '2025-01-15 00:00:00+01', '[2024-12-04,2025-01-04)', 600.11, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4JSm000001UZpP.pdf', '', NULL, NULL, NULL, NULL),
	(18, 2, NULL, 1, '2025-02-15 00:00:00+01', '[2025-01-04,2025-02-04)', 731.59, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4JSm000001jNhi.pdf', '', NULL, NULL, NULL, NULL),
	(19, 2, NULL, 1, '2025-03-15 00:00:00+01', '[2025-02-04,2025-03-04)', 557.73, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4JSm000001wlr1.pdf', '', NULL, NULL, NULL, NULL),
	(20, 2, NULL, 1, '2025-04-15 00:00:00+02', '[2025-03-04,2025-04-04)', 372.41, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4JSm0000028Phh.pdf', '', NULL, NULL, NULL, NULL),
	(21, 2, NULL, 1, '2025-05-15 00:00:00+02', '[2025-04-04,2025-05-04)', 145.52, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4JSm000002KVJZ.pdf', '', NULL, NULL, NULL, NULL),
	(22, 2, NULL, 1, '2025-06-15 00:00:00+02', '[2025-05-04,2025-06-04)', 100.79, DEFAULT, DEFAULT, NULL, NULL, 'Energie - a4JSm000002U2o7.pdf', '', NULL, NULL, NULL, NULL),
	(23, 3, NULL, 1, '2023-12-07 00:00:00+01', '[2023-10-07,2023-12-06)', 75.03, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(24, 3, NULL, 1, '2024-02-07 00:00:00+01', '[2023-12-06,2024-02-06)', 124.08, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(25, 3, NULL, 1, '2024-04-07 00:00:00+02', '[2024-02-06,2024-04-06)', 188.48, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(26, 3, NULL, 1, '2024-06-07 00:00:00+02', '[2024-04-06,2024-06-06)', 167.86, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(27, 3, NULL, 1, '2024-08-07 00:00:00+02', '[2024-06-06,2024-08-06)', 199.29, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(28, 3, NULL, 1, '2024-10-07 00:00:00+02', '[2024-08-06,2024-10-06)', 190.94, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(29, 3, NULL, 1, '2024-12-08 00:00:00+01', '[2024-10-06,2024-12-06)', 246.24, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(30, 3, NULL, 1, '2025-02-10 00:00:00+01', '[2024-12-06,2025-02-06)', 324.93, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(31, 3, NULL, 1, '2025-04-07 00:00:00+02', '[2025-02-06,2025-04-06)', 228.99, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(32, 3, NULL, 1, '2025-06-08 00:00:00+02', '[2025-04-06,2025-06-06)', 165.05, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(33, 8888, NULL, 1, '2024-05-01 00:00:00+02', '[2023-01-01,2024-01-01)', 1000, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(34, 8888, NULL, 1, '2025-05-01 00:00:00+02', '[2024-01-01,2025-01-01)', 1000, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(35, 8888, NULL, 1, '2026-05-01 00:00:00+02', '[2025-01-01,2026-01-01)', 1000, DEFAULT, DEFAULT, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
	(36, 9999, 14, 1, '2024-03-05 00:00:00+01', NULL, 200, DEFAULT, DEFAULT, NULL, NULL, NULL, 'Parquet : reprises rayures', NULL, NULL, NULL, NULL),
	(37, 9999, 20, 1, '2025-03-10 00:00:00+01', NULL, 246, DEFAULT, DEFAULT, NULL, NULL, NULL, 'LRF : Ménage : couverture poussières / particules sur les murs et plafond. Parquet rayé', NULL, NULL, NULL, NULL);


--
-- Data for Name: compte; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--



--
-- Data for Name: entretient; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--



--
-- Data for Name: entretient_actif; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.entretient_actif VALUES
	('01JZ2KPXS2RBH7N22CRY1E8TW4', 'Maintenance départ location longue ( 3 ans ).', 'YLT', 'FAIT', '2025-07-01 11:04:58.145036+02', '2025-06-25 00:00:00+02', false, 'Nettoyage en profondeur. Vernissage PT Cuisine. Reprise globalle SDB ( jointoyage, détartrage des aprois de douche, chagement des accessoires ( miroir, lampe, poubelle, brosse WC, ajout dévidoir papier toilette ) ).', NULL, NULL, NULL, NULL, 9);


--
-- Data for Name: entretient_bien; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.entretient_bien VALUES
	('01JZ2KPXQGC95VCGXZDVRRJWMF', 'Maintenance Couverture S6 ( application produit anti dépôt vets ).', 'YLT', 'A FAIRE', '2025-07-01 11:04:58.095078+02', NULL, false, 'REF : Produit', NULL, NULL, NULL, NULL, 1),
	('01JZ2KPXQG7AE9BVYMQCHGKVSH', 'Maintenance Volets ( protection anti corrosion ).', 'YLT', 'A FAIRE', '2025-07-01 11:04:58.095078+02', NULL, false, 'REF : Produit = ?. + RAF : 10 volets', NULL, NULL, NULL, NULL, 1),
	('01JZ2KPXQG0TMWZS4NN29NVEFD', 'COMBLE ATELIER : Maintenance Couverture (renfort liteaux ).', 'YLT', 'EN COURS', '2025-07-01 11:04:58.095078+02', NULL, false, 'RAF : 50%', NULL, NULL, NULL, NULL, 3),
	('01JZ2KPXQGYQE67YCTAMXNRHYC', 'Nettoyage + Coup de blanc Entrée commun', 'YLT', 'A FAIRE', '2025-07-01 11:04:58.095078+02', '2025-06-15 00:00:00+02', false, '', NULL, NULL, NULL, NULL, 2);


--
-- Data for Name: entretient_equipement; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.entretient_equipement VALUES
	('01JZ2KPXP6T822MNET5Y9E05QB', 'Maintenance ( détartrage ).', 'YLT', 'FAIT', '2025-07-01 11:04:58.05334+02', '2023-08-23 00:00:00+02', false, '', NULL, NULL, NULL, NULL, '01JXX3P6ZFJJFPA36NYPZ8YWCX');


--
-- Data for Name: equipement; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.equipement VALUES
	('01JXPXGSPMBXCW299PQ88NN5PJ', 4, NULL, NULL, 'Plaque Vitro-Céramique 2 feux', NULL, 'NOVIDOM', 'NODV3000S ( YL-CD3002 )', 'AMS TAB GC4 20090 0 0 6 5', NULL, 3000, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQJSKF7YYNNXEP1ZJYR3SSB', 3, NULL, NULL, 'Radiateur Soufflant', 'Brico Marché', '?', 'IFH01-33H-13', '?', NULL, 3000, NULL, NULL, false, false, false, false, 'IPX4.', NULL, NULL, NULL, NULL),
	('01JXQJZQ9E27DGT8C2K6WRKXDG', 3, NULL, NULL, 'Aspirateur', 'Carrefour ?', 'Elsay', 'JL-C3801ZY', '?', NULL, 550, NULL, NULL, false, false, false, false, '.', NULL, NULL, NULL, NULL),
	('01JXQKWXTEDNBPR4JSXGXSH706', 3, NULL, NULL, 'VMC Autonome & Permanente', 'Leroy Merlin', 'Sauter', 'ZEMU', 'SDB & Cuisine', NULL, 4, NULL, NULL, false, false, false, false, 'N° Garantie : 09 77 42 42 42. www.confort-sauter.com. Débit M3 : 50. 18db. ', NULL, NULL, NULL, NULL),
	('01JXTH29GV6DXAGS388V7GSRV4', 5, 5, NULL, 'Chauffe Eau 100L', '?', 'CICE', 'A861173/861173', '100321390105328', NULL, 1200, NULL, NULL, true, false, false, false, 'UF : 416ED. ES-VM100GS-B12MMMW06WWW. 0.6MPa max. IP24', NULL, NULL, NULL, NULL),
	('01JXX39YNYMSMMQHTTH0EVW5GE', 5, 4, NULL, 'Chauffe Eau 150L', 'Leroy Merlin ?', 'ARISTON', 'APL 150 VERT 560 STEA MO EU', '30005190123160 0163687', NULL, 2400, NULL, NULL, true, false, false, false, 'IP25. 0.6MPa ( 6bar ). Isolation multicouche.', NULL, NULL, NULL, NULL),
	('01JXX3P6ZFJJFPA36NYPZ8YWCX', 5, 4, NULL, 'Chauffe Eau 150L', 'Leroy Merlin ?', 'EQUATION', '871191', '083730097', NULL, 1800, NULL, NULL, true, false, false, false, 'IP25. 0.6MPa ( 6bar )', NULL, NULL, NULL, NULL),
	('01JY65P785YH5JNDB0KDTYMPGF', 4, 4, NULL, 'Hotte Casquette Murale', 'CDiscount', 'EDISON', 'CEH90477B', '', NULL, 40, NULL, NULL, false, false, false, false, '90cm. LED : 1.5W. 477m3 / h max. 61db', NULL, NULL, NULL, NULL),
	('01JXWQEKX3NHVFGHJ7Z7METWZ5', 4, NULL, NULL, 'Plaque Induction 2 Feux', 'Electro Dépôt', 'VALBERG', '983047 - VH 2 T 007C', '', NULL, 3600, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQ15PZ1R86GRG2JMTM5T5C8', 2, NULL, NULL, 'Cuisinière Electrique Vitro Céramique', '', 'FAGOR', 'FACV1001B', '00305742008723', NULL, 8200, NULL, NULL, false, false, false, false, 'Type : 6020CE1 30eMsW. Code Produit : 57420.', NULL, NULL, NULL, NULL),
	('01JXWNF2Y02WN0J1XQ3V0VC9WT', 4, NULL, NULL, 'Frigo + Congélateur Externe', 'But Tours Sud', 'FAR', 'CB2623WDW', '', NULL, 1, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQ1P1KKR7ZCEGKC0BWW4C1K', 4, 4, NULL, 'Hotte', 'KLARSTEIN', 'KLARSTEIN', 'Monumenta', NULL, NULL, 1, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQ25CJ11DVEFV44W7QN90SW', 7, NULL, NULL, 'Sèche Serviette', 'CASTORAMA', 'GoodHome', 'Solna', NULL, NULL, 1500, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQ57GWCRMF4HTXM1J930Y62', 4, NULL, NULL, 'Plaque Vitro Céramique ( 4 feux )', NULL, 'COOKE & LEWIS', '?', '?', NULL, 6000, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXWQ6VPWN63RX78QEQRPXM69', 4, 4, NULL, 'Hotte', 'Electro Dépôt', 'VALBERG', '981892 - FIH 60 MK 302C', '', NULL, 300, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXTGHW5HEJYM88RCB9T1VZER', 4, NULL, NULL, 'Frigidaire avec Petit congélateur intégré', '?', 'Hisense', '', '', NULL, 1, NULL, NULL, false, false, false, false, 'Compresseur : NO100YVL, n°série : 31133174. R600a Cyclopentane. ', NULL, NULL, NULL, NULL),
	('01JXQ5K3S32GPT704K1FHTYW9B', 4, NULL, NULL, 'Frigo & Congelateur', NULL, 'Vedette', 'Annapurna', 'RF360-1C01A-00VEE1 A3054 053172', NULL, 1, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JY66R57Z6M7W8WNVCZ2HF4ME', 5, NULL, NULL, 'Radiateur Inertie Céramique', '?', 'CONCORDE', 'Belaroc', '421AA6128C00', NULL, 1, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JY67TE11YQEWAK5TSBDSRH3Y', 15, NULL, NULL, 'Pompe d''Evacuation', '?', 'SPID''O', 'CDW-400-STORM', '421AA6128C00', NULL, 400, NULL, NULL, false, false, false, false, '7000l/h max. Type raccord : M40/49. IP8.', NULL, NULL, NULL, NULL),
	('01JY683YZM6N3X12HP0WM6KN5N', 5, NULL, NULL, 'Luminaire Applique Murale', 'IKEA', 'IKEA', 'VAGLANGD', '10937', NULL, 10, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JY688TS6XTRD77K97XF1D4WF', 14, NULL, NULL, 'Radiateur Bain Huile', 'LIDL', 'Silver Crest', 'SOR 2400 D2', '', NULL, 2400, NULL, NULL, false, false, false, false, 'IAN 338590_2001', NULL, NULL, NULL, NULL),
	('01JY68GRDMJ7EV2N2NJJHZPEK9', 4, 4, NULL, 'Frigo Top', 'Brico Dépôt ( Tours SUD )', 'VALBERG', 'Réfrigirateur Compact', '( ref modèle : 977328 ) 977328_TT 4* 102 E W742C', NULL, 139000, NULL, NULL, false, false, false, false, 'C° Annuelle', NULL, NULL, NULL, NULL),
	('01JY6Z8A5S2A5CJ5GJM8NW601E', 2, NULL, NULL, 'Spot Extérieur ( PIR )', 'Leroy Merlin Tours Nord', 'STEINEL', 'XLED ONE Sensor ', '636831', NULL, 24, NULL, NULL, false, false, false, false, 'T° Lumière : 3000K. Durée de vie : 50000h. IP44. ', NULL, NULL, NULL, NULL),
	('01JY700DR5RPNR8W73A1A5MZBE', 2, NULL, NULL, 'Appliques Murales', 'IKEA', 'IKEA', 'SOLKLINT ', '', NULL, 10, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JY7065CSBNFXW1XYMGKCZ71S', 14, NULL, NULL, 'Plafonnier Suspendu ( 3 corps )', 'IKEA', 'IKEA', 'HOGVIND', '', NULL, 40, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JYBP2D5ZCCAFW4SZQHW6DC2W', 14, NULL, NULL, 'Sèche Serviette ( + Soufflerie )', '?', 'Worldsat', '?', 'DAW1500WT152DT', NULL, 1500, NULL, NULL, false, false, false, false, 'IP24. Norme Installation : C15-100.', NULL, NULL, NULL, NULL),
	('01JYXNHH990HMW8YT4A7Y7807B', 3, NULL, NULL, 'VMC Hygro A & B', 'Dupont VMC ( poseur )', 'NATHER', 'Infinity', 'N°73/01-CHY5-2283', NULL, 46, NULL, NULL, false, false, false, false, 'IPX2.', NULL, NULL, NULL, NULL),
	('01JYXNS1GJVS7DM30BGA23XE62', 5, NULL, NULL, 'CHAUFFE EAU 100L', 'Récup ( Origine : Thouars 1er )', 'OLYMPIC', '861137', '034450858', NULL, 1200, NULL, NULL, false, false, false, false, '0.6MPa max. N° Constructeur NF : 416.', NULL, NULL, NULL, NULL),
	('01JYXPETYP4WVYCDEBSJFTSDGR', 5, NULL, NULL, 'Luminaire ( Applique murale à détecction de présence )', 'Castorama ?', 'COLOURS', 'Ops ( GPCL-RYE30 )', '3663602802747', NULL, 13, NULL, NULL, false, false, false, false, '0.6MPa max. N° Constructeur NF : 416.', NULL, NULL, NULL, NULL),
	('01JXWWAZ8JCDA7JPDJB51AFK6G', 5, 4, NULL, 'Chaudière Gaz Haute Performance', 'Bonnargent SARL', 'VAILLANT', 'EcoCompact Senso COMFORT VRC72Of/2', '212226 / 0020260929 / 0953009714NS ( ou 5 )', NULL, NULL, NULL, NULL, true, false, false, true, '', NULL, NULL, NULL, NULL),
	('01JXQ03S82SMN9W2JR3F0PS8J5', 3, NULL, NULL, 'Multitool', 'Leroy Merlin', 'Ryobi', 'R18MT Type 2', NULL, NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQ0BWR7KXSG4VVP34DEJGT9', 7, NULL, NULL, 'WC', 'Castorama', 'GoodHome', 'Cavally / 3663602690467', NULL, NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQ0KR3NC9R8TPKYVM4MSD63', 7, NULL, NULL, 'Cabine de douche', 'Castorama', 'Aurlane', 'CAB266', NULL, NULL, NULL, NULL, NULL, false, false, false, false, '90*115*220', NULL, NULL, NULL, NULL),
	('01JXQ10C698DRKWA92HYMN7YJA', 2, NULL, NULL, 'Tête de Lit', 'IKEA', 'IKEA', 'MANDAL', NULL, NULL, NULL, NULL, NULL, false, false, false, false, 'Tablette enlevées, stockées dans la comble atelier', NULL, NULL, NULL, NULL),
	('01JXQ1G23E413BBTGS7NDGA919', 2, NULL, NULL, 'Meuble Haut Cuisine', 'IKEA', 'IKEA', 'GODMORGON', NULL, NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQ1YAX44N1RCE3BFSY8H7XY', 4, NULL, NULL, 'Aspirateur', 'LIDL ?', 'PHILIPS', '2000 series ( xb2142 / xb2140 / xb2125 / xb2123 / xb2122 )', NULL, NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQ2DVCB53ADVW3V7EN4TP72', 16, NULL, NULL, 'VMC Simple Flux Hygrovariable', 'Brico Dépôt', 'V*Til''air', 'Basse Conso Hygrovariable', NULL, NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQ2M1PZXKP4XN6G1T46B89R', 16, NULL, NULL, 'VMC Simple Flux Hygrovariable', 'Brico Dépôt', 'V*Til''air', 'Basse Conso Hygrovariable', NULL, NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQ2PSN70NBPV4W6X6X0MS9S', 16, NULL, NULL, 'VMC Simple Flux Hygrovariable', 'Brico Dépôt', 'V*Til''air', 'Basse Conso Hygrovariable', NULL, NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQ2SEH3ARHYHM57G6NG5SJ2', 16, NULL, NULL, 'VMC Simple Flux Hygrovariable', 'Brico Dépôt', 'V*Til''air', 'Basse Conso Hygrovariable', NULL, NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQ2WAJCXNH0067C72F7CZEW', 2, NULL, NULL, 'Plan de Travail Cuisine', 'Leroy Merlin', 'SO Panneaux', '3428350071568', NULL, NULL, NULL, NULL, NULL, false, false, false, false, 'Plan de Travail Acacia Huilé Teck. Lamellé collé abouté. Joints droits ( 36 * 650 * 2500 )', NULL, NULL, NULL, NULL),
	('01JXQ33Y9SP12QQG76C25ZVQ5T', 2, NULL, NULL, 'Snack Salon', 'Leroy Merlin', 'SO Panneaux', '3428350071568', NULL, NULL, NULL, NULL, NULL, false, false, false, false, 'Plan de Travail Acacia Huilé Teck. Lamellé collé abouté. Joints droits ( 36 * 650 * 2500 )', NULL, NULL, NULL, NULL),
	('01JXQ4SPSNHR8V9MXYB0PHF57C', 4, 4, NULL, 'Machine à Laver ( 4 kg / )', NULL, 'CANDY', 'Aqua 1142DRE/2-S', '3101125221430167', NULL, NULL, NULL, NULL, false, false, false, false, '80db. 35L / cycle. N° Garantie : 0805373086 ( gratuit )', NULL, NULL, NULL, NULL),
	('01JXQGW0QVTK3BNFXA5EEW7YS2', 2, NULL, NULL, 'Commode', 'IKEA Tours', 'IKEA', '?', '?', NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQH0CYDEVEW8ENDHPKARQT7', 2, NULL, NULL, 'Mezzanine', 'IKEA Tours', 'IKEA', 'STORA', '', NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQH1TVCTFS1XPTQAY4CKSCN', 2, NULL, NULL, 'Canapé Cuir 2 places', 'IKEA Tours', 'IKEA', 'LANDSKRONA', '?', NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQH5GGYS33WBE7P8QMM3B28', 2, NULL, NULL, 'Bureau Assis - Debout', 'IKEA Tours', 'IKEA', 'MITTZON', '?', NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQH7Z9YEQ6Z6GVASG5ZFK6P', 2, NULL, NULL, 'Etagère Métallique Noire', 'Maison du Monde ?', '', '', '', NULL, NULL, NULL, NULL, false, false, false, false, 'Achat à un particulier / LeBonCoin', NULL, NULL, NULL, NULL),
	('01JXQJ2DCRFW0406FARCGD0DTY', 2, NULL, NULL, 'Table basse rouge à roulettes', 'IKEA Tours', 'IKEA', '?', '?', NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXQHJHB9NWTNM18QKVZ8DDKK', 3, NULL, NULL, 'Nettoyeur Vapeur', 'LIDL', 'SilverCrest', 'SDR 1100 C3', '?', NULL, NULL, NULL, NULL, false, false, false, false, 'IAN 330186_1907', NULL, NULL, NULL, NULL),
	('01JXQJKVVJWE7DN2VMYY72YVDK', 15, NULL, NULL, 'MITIGEUR', 'LIDL', 'K & H Sanitary Gmbh', 'SDR 1100 C3', '?', NULL, NULL, NULL, NULL, false, false, false, false, 'IAN 336839_2001', NULL, NULL, NULL, NULL),
	('01JXTHC0152EJV5VT5SV4H49VD', 17, NULL, NULL, 'Rideaux + Tringles', '?', '?', '?', '', NULL, NULL, NULL, NULL, false, false, false, false, 'Rideaux Thermiques & Occultants ( *4, 1 paire par fenêtre ).', NULL, NULL, NULL, NULL),
	('01JXWMXEB3P0MAPEEXMEX6KWZK', 7, NULL, NULL, 'Parois de douche', 'Leroy Merlin ?', 'SENSEA', 'ESS-AE8090-W-P ou ESS-AE8090-C-C', '', NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JXWP7ERVKC5PXW3X6JM2SA64', 7, NULL, NULL, 'Paroi Baignoire', '?', 'KingFord', 'Pare Baignoire RElevable reversible ( 1142324 )', '', NULL, NULL, NULL, NULL, false, false, false, false, 'SAS Element de la maison, 24 rue Auguste Chabrières, 75015 Paris', NULL, NULL, NULL, NULL),
	('01JXWPN83TTDNKM95JBKEFDPPP', 7, NULL, NULL, 'Cabine de Douche', '?', 'GoodHome', '5059340060040 ou 5059340130545 ou 5059340130569 ou 3663602487425 ou 5059340060057', '', NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JY659CMWNG3S6KS59TQYFF9Y', 13, NULL, NULL, 'Passerelle Domotique', 'LIDL', 'SilverCrest', 'SGWZ 1 B2', '', NULL, NULL, NULL, NULL, false, false, false, false, 'IAN 410861_2110', NULL, NULL, NULL, NULL),
	('01JY65FP3W25QJTTFKTTEXDH99', 1, NULL, NULL, 'Lampe ( plafonnier )', 'ACTION', 'LSC', 'Smart Connect', '', NULL, NULL, NULL, NULL, false, false, false, false, 'App + www.lsc-smartconnect.com', NULL, NULL, NULL, NULL),
	('01JY667T6KV435YMS1RJ2MTS25', 15, NULL, NULL, 'Evier', '?', 'COOKE & LEWIS', '3663602901105', '3663602901105', NULL, NULL, NULL, NULL, false, false, false, false, 'Fixé avec aggrafes ( *6 ). Mousse de jonction.', NULL, NULL, NULL, NULL),
	('01JY66HR0Y79FS689C8AEXQWXK', 2, NULL, NULL, 'Table Extensible Cuisine', 'CONFORAMA Tours SUD', 'CONFORAMA', 'Orlando extd Dining Table', '636831', NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JY672CEQSBQ7P7XCYAEWQFNP', 2, NULL, NULL, 'Etagère Métallique', 'Mr Bricolage / Bricôt Marché ( Argenton )', 'ALTONA', 'Modulorack', 'R40*90/5/175 GC', NULL, NULL, NULL, NULL, false, false, false, false, '5 plateaux. 180*90*40cm. 5 plateau superposés ou mode établis ( côte à côte )', NULL, NULL, NULL, NULL),
	('01JY6YQBGH2QJF968WSX12YDPQ', 14, NULL, NULL, 'Caméra Extérieure Solaire Wifi.', '?', 'CloudEdge', 'battery camera', 'C1008460-BC0024WHIG-FX', NULL, NULL, NULL, NULL, false, false, false, false, 'Micro-SD. PIR.', NULL, NULL, NULL, NULL),
	('01JY6ZNN63M7TQ6BV1QEEK6JWD', 8, NULL, NULL, 'Revetement Sol', 'Castorama', 'TARKETT', 'Starfloor Click Ultimate', '', NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JY70EBMHT3GYJHX7RTEKPEWE', 2, NULL, NULL, 'Cuisine ( meubles )', '', 'DELINIA', '?', 'B100 AB', NULL, NULL, NULL, NULL, false, false, false, false, '', NULL, NULL, NULL, NULL),
	('01JY70MFHV6D6B2Q3BZNTFF0Q4', 2, NULL, NULL, 'DRONE', 'FNAC Tours', 'DJI', 'Mini 2( MT2PD )', '5DXCJBB1A31ECZ', NULL, NULL, NULL, NULL, false, false, false, false, 'Avec accessoires : Pochette transport, Télécommande, 2 batteries, Chargeur multiple.', NULL, NULL, NULL, NULL);


--
-- Data for Name: equipement_association_actif; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.equipement_association_actif VALUES
	('01JZ2KPXG704JX6X41W8H17ATM', '01JXPXGSPMBXCW299PQ88NN5PJ', 9, NULL, '2021-07-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG87F9PXZDPB2QJ8TBN', '01JXQ03S82SMN9W2JR3F0PS8J5', 37, NULL, '9999-12-31 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG8TE06JYTZFYZRY5DB', '01JXQ0BWR7KXSG4VVP34DEJGT9', 12, NULL, '2021-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG8J3QGRNBVCEFC0C71', '01JXQ0KR3NC9R8TPKYVM4MSD63', 28, NULL, '2025-02-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG8WDGAYGKCAFPYBRGX', '01JXQ10C698DRKWA92HYMN7YJA', 28, NULL, '2025-02-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG8K4PP8X5676SVT3AF', '01JXQ15PZ1R86GRG2JMTM5T5C8', 27, NULL, '2024-07-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG87Q4Z0S9WRFV6VD06', '01JXQ1G23E413BBTGS7NDGA919', 28, NULL, '2025-02-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG88PKRY23MF534YYVS', '01JXQ1P1KKR7ZCEGKC0BWW4C1K', 28, NULL, '2025-02-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG8H22HSSJCTFT69QAC', '01JXQ1YAX44N1RCE3BFSY8H7XY', 37, NULL, '2025-01-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG84B6YE5E67QK6VR2M', '01JXQ25CJ11DVEFV44W7QN90SW', 9, NULL, '2021-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG9V6ADWW2H735F0BFR', '01JXQ2DVCB53ADVW3V7EN4TP72', 28, NULL, '2025-02-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG9ZVHW5HDRSM29YSR3', '01JXQ2M1PZXKP4XN6G1T46B89R', 26, NULL, '2025-01-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG9JVPHW0ND6KCE82ZJ', '01JXQ2PSN70NBPV4W6X6X0MS9S', 27, NULL, '2024-07-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG9BCKDGEWE0NB8R6KF', '01JXQ2SEH3ARHYHM57G6NG5SJ2', 29, NULL, '2025-09-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG9DGYS78ZCNHVBKR7A', '01JXQ2WAJCXNH0067C72F7CZEW', 27, NULL, '2025-02-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG9HMXNG8JZZ0CSHCKH', '01JXQ33Y9SP12QQG76C25ZVQ5T', 28, NULL, '2025-02-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG9CW658WEH8X2E8BVQ', '01JXQ4SPSNHR8V9MXYB0PHF57C', 12, NULL, '2021-10-25 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG90ZA0T2PJWTQV3F84', '01JXQ57GWCRMF4HTXM1J930Y62', 12, NULL, '2021-10-25 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG9YZH8XX7574Q1S7GK', '01JXQ5K3S32GPT704K1FHTYW9B', 12, NULL, '2021-10-25 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG996HS4AK2CV0ZDPWD', '01JXQGW0QVTK3BNFXA5EEW7YS2', 12, NULL, '2022-04-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG9H33BY6JESHZAH9WE', '01JXQH0CYDEVEW8ENDHPKARQT7', 12, NULL, '2022-04-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG91T9NRXX5YPCKYNSV', '01JXQH1TVCTFS1XPTQAY4CKSCN', 12, NULL, '2022-04-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG969YF7Y77JDJ5HQG3', '01JXQH5GGYS33WBE7P8QMM3B28', 12, NULL, '2022-04-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG9RRP8GESX4GA9DS4K', '01JXQH7Z9YEQ6Z6GVASG5ZFK6P', 12, NULL, '2022-10-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG93A477FFZ2SA053N1', '01JXQJ2DCRFW0406FARCGD0DTY', 12, NULL, '2022-10-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXG9TZGKRWE3NTY5KY4N', '01JXQHJHB9NWTNM18QKVZ8DDKK', 14, NULL, '2022-10-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGADHSYMQHYRGN43SHT', '01JXQJKVVJWE7DN2VMYY72YVDK', 9, NULL, '2021-09-03 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGAPJAKVHYPN75MBA0H', '01JXQJSKF7YYNNXEP1ZJYR3SSB', 37, NULL, '2021-09-03 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGAAJ850R7DE0CGSY0P', '01JXQJZQ9E27DGT8C2K6WRKXDG', 20, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGA48A9D5SVPN26VKXV', '01JXQKWXTEDNBPR4JSXGXSH706', 10, NULL, '2025-05-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGAPS2YQP9B54EF91XT', '01JXTGHW5HEJYM88RCB9T1VZER', 9, NULL, '2021-07-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGA3Q7XPME16VQB93TQ', '01JXTH29GV6DXAGS388V7GSRV4', 9, NULL, '9999-12-31 00:00:00+01', NULL, 1, 'Présent à l''achat.', NULL, NULL, NULL, NULL),
	('01JZ2KPXGASJWXBVV1GYZ45B2H', '01JXTHC0152EJV5VT5SV4H49VD', 9, NULL, '2021-07-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGA20VHWBHFQK6P9SGR', '01JXWMXEB3P0MAPEEXMEX6KWZK', 9, NULL, '2021-07-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGA1BFTQEJDT1F8SDV0', '01JXWP7ERVKC5PXW3X6JM2SA64', 55, NULL, '2023-12-01 00:00:00+01', NULL, 1, '1er étage : SDB Baignoire', NULL, NULL, NULL, NULL),
	('01JZ2KPXGA47DCFN4CM4BYS4H0', '01JXWPN83TTDNKM95JBKEFDPPP', 12, NULL, '2021-07-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGA87D447KGJ7YFJ69G', '01JXWQ6VPWN63RX78QEQRPXM69', 10, NULL, '2025-05-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGACT0Y9GJNC2NSRDA2', '01JXWQEKX3NHVFGHJ7Z7METWZ5', 10, NULL, '2025-05-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGAEQGQ5KVSBW6W1AES', '01JXWNF2Y02WN0J1XQ3V0VC9WT', 50, NULL, '2023-12-01 00:00:00+01', NULL, 1, '1 en cuisine, 1 dans le renfoncement ( arrière cuisine )', NULL, NULL, NULL, NULL),
	('01JZ2KPXGAV05KN9H9Q1ZRMC3M', '01JXX39YNYMSMMQHTTH0EVW5GE', 12, NULL, '2022-04-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGAAH6DJSQYGN0DBH42', '01JXX3P6ZFJJFPA36NYPZ8YWCX', 11, NULL, '9999-12-31 00:00:00+01', NULL, 1, 'Présent à l''achat. Installé en cave.', NULL, NULL, NULL, NULL),
	('01JZ2KPXGASZ34HHFWK4YSBASG', '01JY65FP3W25QJTTFKTTEXDH99', 9, NULL, '2025-07-01 00:00:00+02', NULL, 1, 'Plafonniere Salon', NULL, NULL, NULL, NULL),
	('01JZ2KPXGA2E41263DNXENNPB6', '01JY65P785YH5JNDB0KDTYMPGF', 50, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGBCBXZE5Q8T7CY8BXR', '01JY667T6KV435YMS1RJ2MTS25', 10, NULL, '2025-05-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGB5RS8X9D04D2AY29C', '01JY66HR0Y79FS689C8AEXQWXK', 50, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGB57TXCJQ471KY1XK7', '01JY66R57Z6M7W8WNVCZ2HF4ME', 10, NULL, '2025-05-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGBZAHNJTRZCC3TVTVK', '01JY67TE11YQEWAK5TSBDSRH3Y', 21, NULL, '2025-05-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGBX2Z3WM2SSRFXV3DZ', '01JY683YZM6N3X12HP0WM6KN5N', 10, NULL, '2025-05-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGB29E3M28J7E8PXYT6', '01JY688TS6XTRD77K97XF1D4WF', 31, NULL, '2024-01-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGB1W0RT9MTV6G4X9DN', '01JY68GRDMJ7EV2N2NJJHZPEK9', 10, NULL, '2025-05-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGB9JZ8WHY89DTAKHAP', '01JY6Z8A5S2A5CJ5GJM8NW601E', 23, NULL, '2022-01-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGBSNCCFW42F1DCJ42M', '01JY6ZNN63M7TQ6BV1QEEK6JWD', 5, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGBNMRJC9HMK08VZGXZ', '01JY6ZNN63M7TQ6BV1QEEK6JWD', 6, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGBRHPPBDSMBCBAD60B', '01JY6ZNN63M7TQ6BV1QEEK6JWD', 7, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGBE15Y116N0QMS9G8B', '01JY70EBMHT3GYJHX7RTEKPEWE', 27, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGBN6P0ZQQCQ9WH6M91', '01JY70MFHV6D6B2Q3BZNTFF0Q4', 14, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGBVE61N97VHSAX6AZM', '01JYBP2D5ZCCAFW4SZQHW6DC2W', 12, NULL, '2021-10-25 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGBA5M2WVYRTZHX436M', '01JYXNHH990HMW8YT4A7Y7807B', 29, NULL, '2025-09-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGB3XNB8TS9CJCKKG8J', '01JYXNS1GJVS7DM30BGA23XE62', 29, NULL, '2025-09-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXGBNFDNRSQ58EKBMFGE', '01JYXPETYP4WVYCDEBSJFTSDGR', 9, NULL, '2025-09-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXK224GTS5GTAW8ZFV4P', '01JXWWAZ8JCDA7JPDJB51AFK6G', 1, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXK23XG88GDYMHCHNPJB', '01JXWWAZ8JCDA7JPDJB51AFK6G', 2, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXK3H22QVPE4660FK940', '01JXWWAZ8JCDA7JPDJB51AFK6G', 3, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXK3R80R9XSR90N8SX8G', '01JXWWAZ8JCDA7JPDJB51AFK6G', 4, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXK3CCFFFPKMNVWG5B3W', '01JXWWAZ8JCDA7JPDJB51AFK6G', 5, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXK39MVKTB5QZ29GZ1H0', '01JXWWAZ8JCDA7JPDJB51AFK6G', 6, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXK36GCXJ2TDQSEWNA4F', '01JXWWAZ8JCDA7JPDJB51AFK6G', 7, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXK3QYJRTXHGE43NRH00', '01JY7065CSBNFXW1XYMGKCZ71S', 28, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXMM3AT1MCG4ND0KXEGX', '01JY672CEQSBQ7P7XCYAEWQFNP', 37, NULL, '2023-12-01 00:00:00+01', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXMM1XCFE4PAQH2HT111', '01JY672CEQSBQ7P7XCYAEWQFNP', 31, NULL, '2023-12-01 00:00:00+01', NULL, 4, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXMNBVK5AXTNSDN4K64P', '01JY6YQBGH2QJF968WSX12YDPQ', 22, NULL, '2024-06-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXMNN22D8WERCKRQT3QF', '01JY6YQBGH2QJF968WSX12YDPQ', 23, NULL, '2024-06-01 00:00:00+02', NULL, 1, '', NULL, NULL, NULL, NULL),
	('01JZ2KPXMNW7DCJ9RFFF89YMDA', '01JY6YQBGH2QJF968WSX12YDPQ', 23, NULL, '2024-06-01 00:00:00+02', NULL, 2, 'en attente à St. Gaultier', NULL, NULL, NULL, NULL),
	('01JZ2KPXMNXADT1QC64HJEMFH7', '01JY700DR5RPNR8W73A1A5MZBE', 28, NULL, '2023-12-01 00:00:00+01', NULL, 4, '', NULL, NULL, NULL, NULL);


--
-- Data for Name: equipement_suivi_etat; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.equipement_suivi_etat VALUES
	('01JZ2KPXEE9MH66A8FK5Z22TN8', '01JXPXGSPMBXCW299PQ88NN5PJ', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXENV00SATMGTC9564PC', '01JXQ03S82SMN9W2JR3F0PS8J5', 3, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXENTA54315RS2RPNG7S', '01JXQ0BWR7KXSG4VVP34DEJGT9', 2, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXENFEET4S942K5B0R9V', '01JXQ0KR3NC9R8TPKYVM4MSD63', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEN6ECXJFJR6TZPCN7R', '01JXQ10C698DRKWA92HYMN7YJA', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEN53TFESGSR3RMQ6S9', '01JXQ15PZ1R86GRG2JMTM5T5C8', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXENPV1ATJHMDJXGKE0J', '01JXQ1G23E413BBTGS7NDGA919', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEN3MCZ0XS6GRSVZA0W', '01JXQ1P1KKR7ZCEGKC0BWW4C1K', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXENFZ2N847GJRKXQHHA', '01JXQ1YAX44N1RCE3BFSY8H7XY', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEN2ETWY9F691831NNR', '01JXQ25CJ11DVEFV44W7QN90SW', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXENTJBYSRS3E9KP8J1H', '01JXQ2DVCB53ADVW3V7EN4TP72', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXENKZD0YWM4DHFMW6H6', '01JXQ2M1PZXKP4XN6G1T46B89R', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXENP3DR142YGH1M3FCG', '01JXQ2PSN70NBPV4W6X6X0MS9S', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXENVAXQ34530XP26905', '01JXQ2SEH3ARHYHM57G6NG5SJ2', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEN8CFVW7ZPKWRJ06M8', '01JXQ2WAJCXNH0067C72F7CZEW', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEP6B02HP0MZMFN0X90', '01JXQ33Y9SP12QQG76C25ZVQ5T', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEPJEM1D1B90YAC36DM', '01JXQ4SPSNHR8V9MXYB0PHF57C', 1, '2025-07-01 11:04:57.80365+02', 'Servie uniquement avec Mr Bernardini', NULL, NULL, NULL, NULL),
	('01JZ2KPXEPB5T2K7E3YX8NCE2V', '01JXQ57GWCRMF4HTXM1J930Y62', 1, '2025-07-01 11:04:57.80365+02', 'Servie uniquement avec Mr Bernardini', NULL, NULL, NULL, NULL),
	('01JZ2KPXEPASXRBKF9HFCSRQF1', '01JXQ5K3S32GPT704K1FHTYW9B', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEP3XTJ0R05GQSGWVZS', '01JXQGW0QVTK3BNFXA5EEW7YS2', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEP8DMXWTCW8352DFVS', '01JXQH0CYDEVEW8ENDHPKARQT7', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEPNYX8GTM5E59T9DHT', '01JXQH1TVCTFS1XPTQAY4CKSCN', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEPNP6H98M72NC5PS6W', '01JXQH5GGYS33WBE7P8QMM3B28', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEP2M7SET43NNFPAJZR', '01JXQH7Z9YEQ6Z6GVASG5ZFK6P', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEP7X43W7408WZQ63GN', '01JXQJ2DCRFW0406FARCGD0DTY', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEPFRT6KC5CKA0CMJAK', '01JXQHJHB9NWTNM18QKVZ8DDKK', 2, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEP1B85A9R06SSY9VPQ', '01JXQJKVVJWE7DN2VMYY72YVDK', 2, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEPDYDQCZ1VCJY47BG9', '01JXQJSKF7YYNNXEP1ZJYR3SSB', 3, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEPX77X9CSHHKZKVYC2', '01JXQJZQ9E27DGT8C2K6WRKXDG', 3, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEPBDG2N8WH70K7D593', '01JXQKWXTEDNBPR4JSXGXSH706', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEPQZTSRXZ5SZW0PCYJ', '01JXTGHW5HEJYM88RCB9T1VZER', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEPGSR85Q59QRANWDNJ', '01JXTH29GV6DXAGS388V7GSRV4', 3, '2025-07-01 11:04:57.80365+02', 'Détartrage Réalisé par YLT 07/2021.', NULL, NULL, NULL, NULL),
	('01JZ2KPXEPF4P6NRKJFSHRN1PM', '01JXTHC0152EJV5VT5SV4H49VD', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQT318STVTHM4A9CRF', '01JXWMXEB3P0MAPEEXMEX6KWZK', 2, '2025-07-01 11:04:57.80365+02', 'Supports roulettes à changer / reblanchir ( esthétique )', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQ5Q6BHFTC0RF9FJ73', '01JXWNF2Y02WN0J1XQ3V0VC9WT', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQ6ZJN1FT8A151TX6Z', '01JXWP7ERVKC5PXW3X6JM2SA64', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQPGZSPH05AEFNM853', '01JXWPN83TTDNKM95JBKEFDPPP', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQXEJAQ74WW43CTTDG', '01JXWQ6VPWN63RX78QEQRPXM69', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQ497B6D2AQCB1ECAM', '01JXWQEKX3NHVFGHJ7Z7METWZ5', 3, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQCBG1Z2NXGAG53AXN', '01JXWWAZ8JCDA7JPDJB51AFK6G', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQKEQKEBWCYQF6KXMA', '01JXX39YNYMSMMQHTTH0EVW5GE', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQCPVRRVY2H80D6KX3', '01JXX3P6ZFJJFPA36NYPZ8YWCX', 3, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQ1JYV5MZ5T0RSPFVW', '01JY659CMWNG3S6KS59TQYFF9Y', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQ1GXB2JP335W2FQEF', '01JY65FP3W25QJTTFKTTEXDH99', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQ8KJ505GMTKTME273', '01JY65P785YH5JNDB0KDTYMPGF', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQXZSZSQM04949VR56', '01JY667T6KV435YMS1RJ2MTS25', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQH438090ADH0Z5H26', '01JY66HR0Y79FS689C8AEXQWXK', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQ6H57GGPH97N1FNVJ', '01JY66R57Z6M7W8WNVCZ2HF4ME', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQ2KJRX2NN3B40AETF', '01JY672CEQSBQ7P7XCYAEWQFNP', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXEQ9AJ0MMD2K81G0NET', '01JY67TE11YQEWAK5TSBDSRH3Y', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXERKN12CX238A4VFF7S', '01JY683YZM6N3X12HP0WM6KN5N', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXERAXSKFNYE1790ESFV', '01JY688TS6XTRD77K97XF1D4WF', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXERM55540SMAVC8QPSK', '01JY68GRDMJ7EV2N2NJJHZPEK9', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXER0R906HNZEF4TWX7W', '01JY6YQBGH2QJF968WSX12YDPQ', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXERYEVM8GT7P5CH8DGD', '01JY6Z8A5S2A5CJ5GJM8NW601E', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXERCGMCBVAVG48E1AFZ', '01JY6ZNN63M7TQ6BV1QEEK6JWD', 1, '2025-07-01 11:04:57.80365+02', 'Neuf. Achat pour toute la surface du 2ème étage de la maison de ML.', NULL, NULL, NULL, NULL),
	('01JZ2KPXER572E1P67XT0GKBCS', '01JY700DR5RPNR8W73A1A5MZBE', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXER51JHS2JPA026YPJY', '01JY7065CSBNFXW1XYMGKCZ71S', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXERK3H6121CAGWFJKVD', '01JY70EBMHT3GYJHX7RTEKPEWE', 4, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXERMGSYYVYZY6QVFGJ0', '01JY70MFHV6D6B2Q3BZNTFF0Q4', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXERVA2TBSZ5MHHACSYB', '01JYBP2D5ZCCAFW4SZQHW6DC2W', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXERDH3S1VXPEV5XQ5JC', '01JYXNHH990HMW8YT4A7Y7807B', 2, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXERNK0WMN2727P03CYN', '01JYXNS1GJVS7DM30BGA23XE62', 3, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL),
	('01JZ2KPXERFCAC9T6NS8V1G3BW', '01JYXPETYP4WVYCDEBSJFTSDGR', 1, '2025-07-01 11:04:57.80365+02', '', NULL, NULL, NULL, NULL);


--
-- Data for Name: etat_equipement; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.etat_equipement VALUES
	(1, 'Neuf', NULL, NULL, NULL, NULL, NULL),
	(2, 'Très Bon Etat', NULL, NULL, NULL, NULL, NULL),
	(3, 'Bon Etat', NULL, NULL, NULL, NULL, NULL),
	(4, 'Etat d''usage', NULL, NULL, NULL, NULL, NULL),
	(5, 'Dégradé', NULL, NULL, NULL, NULL, NULL),
	(6, 'Vétuste', NULL, NULL, NULL, NULL, NULL),
	(7, 'A remplacer', NULL, NULL, NULL, NULL, NULL),
	(8, 'Hors Service', NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: ligne_regularisation; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--



--
-- Data for Name: ligne_regularisation_type; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.ligne_regularisation_type VALUES
	(1, 'Naturelle', 'Ligne de régularisation basée intégrallement sur facture.', NULL, NULL, NULL, NULL),
	(2, 'Synthétique Arbitraire', 'Ligne de régularisation basée sur un montant journalier arbitraire.', NULL, NULL, NULL, NULL),
	(3, 'Synthétique Moyenne Facture', 'Ligne de régularisation dont le montant individuel de la zone aveugle repose sur une moyenne des factures connues sur la propriété à date.', NULL, NULL, NULL, NULL),
	(4, 'Synthétique Moyenne Bail', 'Ligne de régularisation dont le montant individuel de la zone aveugle repose sur une moyenne des factures connues sur le bien à date.', NULL, NULL, NULL, NULL);


--
-- Data for Name: locataire; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.locataire VALUES
	(2, 'Jerôme', 'Renard', 'fox037@gmail.com', 13, NULL, '[2024-01-11,)', 370, 370, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(4, 'Yohan', 'Dion', 'yohan.dion46@gmail.com', 11, NULL, '[2024-03-15,2025-02-19)', 355, 355, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(5, 'Anthonin', 'Pigné', 'pigne.antonin@gmail.com', 8, NULL, '[2023-09-16,)', 455, 455, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(6, 'Tavarez', 'El Farisse', 'el.rachid60@hotmail.fr', 11, NULL, '[2023-06-03,2024-02-29)', 335, 335, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(7, 'Stéphane', 'Bernardini', 's.bernardini99@gmail.com', 12, NULL, '[2021-12-15,2022-03-23)', 335, 335, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(8, 'Aldrick', 'Blot', 'aldrick.blot@hotmail.fr', 8, NULL, '[2022-08-20,2023-08-27)', 435, 435, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(9, 'Jessy', 'Vacher-Rouget', 'jessy.vacher@gmail.com', 9, NULL, '[2022-05-15,2025-06-01)', 385, 385, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(10, 'Didier', 'Launay', 'didping@orange.fr', 13, NULL, '[2021-07-08,2023-12-31)', 335, 335, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(11, 'Johny', 'Gallois', 'pbouchekioua@udaf37.fr', 10, NULL, '[2021-07-19,2024-06-01)', 310, 310, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(12, 'Yohan', 'Quantin', 'yohan85.quentin@gmail.com', 9, NULL, '[2021-07-10,2022-05-08)', 380, 380, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(13, 'Marie', 'Lucas', '', 8, NULL, '[2021-09-03,2022-07-08)', 435, 435, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(14, 'Lorada', 'Pichon', 'lorada1pichon@gmail.com', 2, NULL, '[2023-12-12,2024-02-25)', 340, 680, 30, DEFAULT, NULL, NULL, false, false, false, '', NULL, NULL, NULL, NULL),
	(15, 'Billy', 'Banc', 'darksopra@gmail.com', 1, NULL, '[2023-12-11,2024-04-01)', 450, 900, 30, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(16, 'Florentin', 'Hucault', 'florentinhucault95@gmail.com', 4, NULL, '[2024-02-03,2024-06-07)', 340, 680, 50, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(17, 'Gaetan', 'Abessolo', 'gaetan.abessolo@wabtec.com', 3, NULL, '[2024-02-03,2024-08-27)', 330, 660, 30, DEFAULT, NULL, NULL, false, false, false, '', NULL, NULL, NULL, NULL),
	(18, 'Vincent', 'Marida', 'vincentmaridat9@gmail.com', 2, NULL, '[2024-04-06,)', 340, 680, 50, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(19, 'Denis', 'Rognat', 'rognatdenis@gmail.com', 6, NULL, '[2024-05-01,)', 300, 600, 50, DEFAULT, NULL, NULL, false, false, false, '', NULL, NULL, NULL, NULL),
	(20, 'Remi', 'Nallet', 'r.nallet8@gmail.com', 4, NULL, '[2024-10-07,2025-03-14)', 340, 680, 50, DEFAULT, NULL, NULL, false, false, false, '', NULL, NULL, NULL, NULL),
	(21, 'Brice', 'Rostal', 'brice.rosta@yahoo.fr', 5, NULL, '[2024-10-26,2025-02-11)', 280, 560, 50, DEFAULT, NULL, NULL, false, false, false, '', NULL, NULL, NULL, NULL),
	(22, 'Bernardo', 'Perrini', 'parrinibernardo@gmail.com', 3, NULL, '[2024-11-01,2025-03-09)', 340, 680, 50, DEFAULT, NULL, NULL, false, false, false, '', NULL, NULL, NULL, NULL),
	(23, 'Lucie', 'Beya', 'luciebeya.athenza@gmail.com', 1, NULL, '[2025-02-01,)', 400, 800, 50, DEFAULT, NULL, NULL, true, false, false, 'Conflit de Valeur. Abus de confiance envers sa caution. Pas d''attestation d''assurance, malgrè moultes relances ... Abandon, mais motif légitime et sérieux pour une fin de bail / congé prématuré ( Autre option, activer l''engagement de la caution ( première à ce jour )). Ne fonctionne qu''hors cadre. Toxicomane et menteuse. Personne dangereuse, pour elle même principalement.   ', NULL, NULL, NULL, NULL),
	(24, 'Chris', 'Boulou', 'wilmailkrisboulou@gmail.com', 5, NULL, '[2025-02-14,)', 280, 560, 50, DEFAULT, NULL, NULL, false, false, false, '', NULL, NULL, NULL, NULL),
	(25, 'Noémie', 'Bourdeau-Venault', 'noemiebourdeau.v@gmail.com', 4, NULL, '[2025-06-01,)', 340, 680, 50, DEFAULT, NULL, NULL, false, false, false, '', NULL, NULL, NULL, NULL),
	(26, 'Adrien', 'Thomas', 'annunaki49300@free.fr ', 48, NULL, '[2019-08-01,2022-07-01)', 405, 405, 10, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(27, 'Etienne', 'Du Fay de Choisinet', 'edufaydechoisinet@gmail.com', 47, NULL, '[2021-09-05,2022-07-10)', 275, 290, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(28, 'Chloé', 'Guérin', 'c.guerin338@laposte.net', 47, NULL, '[2022-07-19,2024-07-18)', 295, 295, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(29, 'Laurene', 'Devaux', 'marc.devaux0412@orange.fr', 47, NULL, '[2020-08-31,2021-09-05)', 275, 275, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(30, 'Johny', 'Dubien', 'dubienjohnny4@gmail.com', 48, NULL, '[2023-05-11,)', 435, 450, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(31, 'Mathilde', 'Champagne', 'm.champagne2002@gmail.com', 47, NULL, '[2024-09-07,)', 335, 335, 15, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(32, 'Vivien', 'Gaillard', 'vivien.gaillard07@gmail.com', 27, NULL, '[2024-07-27,)', 360, 360, 30, DEFAULT, NULL, NULL, true, false, false, 'Elec Fournie : +50€ ( total : 440 € )', NULL, NULL, NULL, NULL),
	(33, 'Selma', 'Pirot', 'selmapirot53@gmail.com', 28, NULL, '[2025-02-27,)', 320, 320, 15, DEFAULT, NULL, NULL, true, false, false, 'Elec Fournie : +65€ ( total : 400 € )', NULL, NULL, NULL, NULL),
	(34, 'Laurence', 'Leva', '', 34, NULL, '[2024-12-01,)', 41.25, 50, 0, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(35, 'Bruno', 'Chartier', '', 35, NULL, '[2024-11-21,)', 41.60, 50, 0, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(36, '', 'CORTE', 'contact@events37.fr', 35, NULL, '[2023-12-01,2024-11-02)', 45.80, 50, 0, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(37, 'Abdelaziz', 'Zimmaro', '', 34, NULL, '[2023-11-02,2024-11-21)', 45.80, 50, 0, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(38, 'Gérard', 'Lecroq', '', 30, NULL, '[2014-10-08,)', 250, 250, 10, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(39, 'Erika', 'Santax Seve de Jardin', 'boem@live.fr', 26, NULL, '[2016-06-01,)', 259, 259, 20, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(40, 'Guy Meunier', 'MMA', 'murielle.marechal@mma.fr', 32, NULL, '[1991-12-17,)', 250, 250, 17.14, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(3, 'Mathéo', 'Menguy', 'math.menguy49@gmail.com', 11, NULL, '[2025-02-26,)', 360, 360, 20, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL),
	(1, 'Celena', 'Silvera', 'soojinren11@gmail.com', 10, NULL, '[2025-05-07,2025-10-01)', 360, 360, 20, DEFAULT, NULL, NULL, true, false, false, '', NULL, NULL, NULL, NULL);


--
-- Data for Name: locataire_loue_actif; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--



--
-- Data for Name: location; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.location VALUES
	(2, 2, 13, NULL, '[2024-01-11,)', 370, 370, NULL, 15, DEFAULT, NULL, NULL, false, false, '', NULL, NULL, NULL, NULL),
	(4, 4, 11, NULL, '[2024-03-15,2025-02-19)', 355, 355, 80, 15, DEFAULT, NULL, NULL, false, false, 'Caution en partie conservée.Insuffisances Ménage. Détecteur fumé changé. Nettoyage tapis.', NULL, NULL, NULL, NULL),
	(5, 5, 8, NULL, '[2023-09-16,)', 455, 455, NULL, 15, DEFAULT, NULL, NULL, false, false, '', NULL, NULL, NULL, NULL),
	(6, 6, 11, NULL, '[2023-06-03,2024-02-29)', 335, 335, 335, 15, DEFAULT, NULL, NULL, false, false, '', NULL, NULL, NULL, NULL),
	(7, 7, 12, NULL, '[2021-12-15,2022-03-23)', 415, 415, 415, 15, DEFAULT, NULL, NULL, false, false, '', NULL, NULL, NULL, NULL),
	(8, 8, 8, NULL, '[2022-08-20,2023-08-27)', 435, 435, 435, 15, DEFAULT, NULL, NULL, false, false, 'Reprise divers meuble SDB & entrée.', NULL, NULL, NULL, NULL),
	(9, 9, 9, NULL, '[2022-05-15,2025-06-01)', 385, 385, 100, 15, DEFAULT, NULL, NULL, false, false, '', NULL, NULL, NULL, NULL),
	(10, 10, 13, NULL, '[2021-07-08,2023-12-31)', 335, 335, 0, 15, DEFAULT, NULL, NULL, false, false, 'Clash serieux au mment de l''EDLS. Mais pas d''adresse pour le retour de caution ( 150 € prévu ). Insuffisances Ménage. Rideau Velux & Store fenêtre à changer.', NULL, NULL, NULL, NULL),
	(11, 11, 10, NULL, '[2021-07-19,2024-06-01)', 310, 310, 0, 15, DEFAULT, NULL, NULL, false, false, 'Logement rendu détruit. Refait intégralement ( 9000 € avance trésorerie ! ). UDAF = MAFIA Institutionnelle.', NULL, NULL, NULL, NULL),
	(12, 12, 9, NULL, '[2021-07-10,2022-05-08)', 380, 380, 280, 15, DEFAULT, NULL, NULL, false, false, 'Sortie houleuse. Insuffisance ménage classiques + siphon douche bouché par le ménage du locataire.', NULL, NULL, NULL, NULL),
	(13, 13, 8, NULL, '[2021-09-03,2022-07-08)', 435, 435, 0, 15, DEFAULT, NULL, NULL, false, false, 'Situation OK jusqu''à arrivée petit ami. Gitan sorti de prison, pour des faits assez sérieux. Traffic de drogue. Fête. ... Dialogue impossible.', NULL, NULL, NULL, NULL),
	(14, 14, 2, NULL, '[2023-12-12,2024-02-25)', 340, 680, 0, 30, DEFAULT, NULL, NULL, false, false, '+200 € Facturé virtuellement pour parquet rayé. Régul de charges.', NULL, NULL, NULL, NULL),
	(15, 15, 1, NULL, '[2023-12-11,2024-04-01)', 450, 900, 0, 30, DEFAULT, NULL, NULL, false, false, 'Parti sans prévenir. Clef déposé ds BAL. 1 mois pris sur la caution & le reste déduits pour la régul de charges.', NULL, NULL, NULL, NULL),
	(16, 16, 4, NULL, '[2024-02-03,2024-06-07)', 340, 680, 0, 340, DEFAULT, NULL, NULL, false, false, 'PB humidité. Conditions météo spécifiques ( vent & pluie orienté sur le pignon de la chambre. Fissue présente et bouchée depuis. Régul de charges.', NULL, NULL, NULL, NULL),
	(17, 17, 3, NULL, '[2024-02-03,2024-08-27)', 330, 660, 0, 30, DEFAULT, NULL, NULL, false, false, 'Parti sans prévenir. Pertes ( 1 mois de loyer + charges hiver ).', NULL, NULL, NULL, NULL),
	(18, 18, 2, NULL, '[2024-04-06,)', 340, 680, NULL, 50, DEFAULT, NULL, NULL, false, false, 'Locataire exemplaire. 1 régul de charge déjà effectuée. Minorée.', NULL, NULL, NULL, NULL),
	(20, 20, 4, NULL, '[2024-10-07,2025-03-14)', 340, 680, 0, 50, DEFAULT, NULL, NULL, false, false, 'PB relationnel. Invente des pb ( bruit dans les murs ). Déni des remarques des autres. Plusieurs départ à cause de son attitude. Caution réglée en plusieurs fois. Locataire compliqué. Déformation pro. Remarques techniques. Se plaint souvent. Gros nettoyage au départ : murs noirs et odeurs. + charges.', NULL, NULL, NULL, NULL),
	(21, 21, 5, NULL, '[2024-10-26,2025-02-11)', 280, 560, 100, 50, DEFAULT, NULL, NULL, false, false, 'Locataire exemplaire. Absent la plupart du temps.', NULL, NULL, NULL, NULL),
	(22, 22, 3, NULL, '[2024-11-01,2025-03-09)', 340, 680, 150, 50, DEFAULT, NULL, NULL, false, false, 'Locataire exemplaire. Déménagé pour une autre coloc à ML, à cause de Mr Nallet.', NULL, NULL, NULL, NULL),
	(23, 23, 1, NULL, '[2025-02-01,)', 400, 800, NULL, 50, DEFAULT, NULL, NULL, false, false, 'Locataire menteuese. Pas d''attestation d''assurance. Absente la plupart du temps.', NULL, NULL, NULL, NULL),
	(24, 24, 5, NULL, '[2025-02-14,)', 280, 560, NULL, 50, DEFAULT, NULL, NULL, false, false, 'Locataire exemplaire.', NULL, NULL, NULL, NULL),
	(25, 25, 4, NULL, '[2025-06-01,)', 280, 560, NULL, 50, DEFAULT, NULL, NULL, false, false, 'Locataire exemplaire. PB odeur detecté dans la chambre. 1ere solution : achat deodorant... Efficacité à voir dans la durée.', NULL, NULL, NULL, NULL),
	(26, 26, 48, NULL, '[2019-08-01,2022-07-01)', 405, 405, 0, 10, DEFAULT, NULL, NULL, false, false, 'Impayés. Huissier. Jugement Tribunal Bressuire. Ordonnace d''expulsion. Dette annulée. Pas de dégradation.', NULL, NULL, NULL, NULL),
	(27, 27, 47, NULL, '[2021-09-05,2022-07-10)', 275, 290, 200, 15, DEFAULT, NULL, NULL, false, false, 'Bon locataire.  Maman caution', NULL, NULL, NULL, NULL),
	(28, 28, 47, NULL, '[2022-07-19,2024-07-18)', 295, 295, 150, 15, DEFAULT, NULL, NULL, false, false, 'Bon locataire.  Papa caution', NULL, NULL, NULL, NULL),
	(29, 29, 47, NULL, '[2020-08-31,2021-09-05)', 275, 275, 275, 15, DEFAULT, NULL, NULL, false, false, 'Bonne locataire.  Maman caution', NULL, NULL, NULL, NULL),
	(30, 30, 48, NULL, '[2023-05-11,)', 435, 450, NULL, 15, DEFAULT, NULL, NULL, false, false, 'Bon locataire. Beau Père Garant.', NULL, NULL, NULL, NULL),
	(32, 32, 27, NULL, '[2024-07-27,)', 360, 360, NULL, 30, DEFAULT, NULL, NULL, false, false, 'Elec Fournie : +50€ ( total : 440 € )', NULL, NULL, NULL, NULL),
	(33, 33, 28, NULL, '[2025-02-27,)', 320, 320, NULL, 15, DEFAULT, NULL, NULL, false, false, 'Elec Fournie : +65€ ( total : 400 € )', NULL, NULL, NULL, NULL),
	(34, 34, 34, NULL, '[2024-12-01,)', 41.25, 50, NULL, 0, DEFAULT, NULL, NULL, false, false, 'Paiement annuel.', NULL, NULL, NULL, NULL),
	(35, 35, 35, NULL, '[2024-11-21,)', 41.60, 50, NULL, 0, DEFAULT, NULL, NULL, false, false, '', NULL, NULL, NULL, NULL),
	(36, 36, 35, NULL, '[2023-12-01,2024-11-02)', 45.80, 50, NULL, 0, DEFAULT, NULL, NULL, false, false, 'Garage pour stockage matériels de construction. Projet maison bois au lac d''Eguzon.', NULL, NULL, NULL, NULL),
	(37, 37, 34, NULL, '[2023-11-02,2024-11-21)', 45.80, 50, NULL, 0, DEFAULT, NULL, NULL, false, false, 'Garage pour stockage matériel recup de chantier. Niveau déchets. Rien à récupérer.', NULL, NULL, NULL, NULL),
	(38, 38, 30, NULL, '[2014-10-08,)', 250, 250, NULL, 10, DEFAULT, NULL, NULL, false, false, 'Appartement ravagé.', NULL, NULL, NULL, NULL),
	(39, 39, 26, NULL, '[2016-06-01,)', 259, 259, NULL, 20, DEFAULT, NULL, NULL, false, false, 'SDB refaite à neuf 11/2023. VMC ajoutée 02/2024 - cuisine & sdb.', NULL, NULL, NULL, NULL),
	(40, 40, 32, NULL, '[1991-12-17,)', 250, 250, NULL, 17.14, DEFAULT, NULL, NULL, false, false, 'Bail Commercial. Rénov des WC RDC Tourelle pour eux.', NULL, NULL, NULL, NULL),
	(1, 1, 10, NULL, '[2025-05-07,)', 360, 360, NULL, 20, DEFAULT, NULL, NULL, false, false, 'Logement nueuf à l''entrée.', NULL, NULL, NULL, NULL),
	(3, 3, 11, NULL, '[2025-02-26,2025-07-30)', 360, 360, NULL, 20, DEFAULT, NULL, NULL, false, false, 'Fume à l''intérieur ?', NULL, NULL, NULL, NULL),
	(19, 19, 6, NULL, '[2024-05-01,2025-07-10)', 300, 600, NULL, 50, DEFAULT, NULL, NULL, false, false, 'Locataire exemplaire.1 régul de charge déjà effectuée. Minorée.', NULL, NULL, NULL, NULL),
	(31, 31, 47, NULL, '[2024-09-07,2025-08-31)', 335, 335, NULL, 15, DEFAULT, NULL, NULL, false, false, 'Bonne locataire. Père Garant.', NULL, NULL, NULL, NULL);


--
-- Data for Name: periodicite_entretient; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.periodicite_entretient VALUES
	(1, 'Mensuel', NULL, NULL, NULL, NULL, NULL),
	(2, 'Trimestre', NULL, NULL, NULL, NULL, NULL),
	(3, 'Semestre', NULL, NULL, NULL, NULL, NULL),
	(4, 'Annuel', NULL, NULL, NULL, NULL, NULL),
	(5, '2 ans', NULL, NULL, NULL, NULL, NULL),
	(6, '3 ans', NULL, NULL, NULL, NULL, NULL),
	(7, '4 ans', NULL, NULL, NULL, NULL, NULL),
	(8, '5 ans', NULL, NULL, NULL, NULL, NULL),
	(9, '10 ans', NULL, NULL, NULL, NULL, NULL),
	(10, '20 ans', NULL, NULL, NULL, NULL, NULL),
	(11, '50 ans', NULL, NULL, NULL, NULL, NULL),
	(12, '100 ans', NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: personas; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.personas VALUES
	(1, 'Melle', 'locataire', 'Slasheuse. Travail dans un restaurant et pour l''église. Niveau Master en réseau info & étude en cours de théologie.', 'Celena', 'Silvera', NULL, 'soojinren11@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(2, 'Mr', 'locataire', 'Employé de vigne. Aides avec le FSL ( ou FSA )', 'Jerôme', 'Renard', NULL, 'fox037@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(3, 'Mr', 'locataire', 'Origine Thouarsais. Salarié automobile ( Assistance Pneumatique Mobile )', 'Mathéo', 'Menguy', NULL, 'math.menguy49@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(4, 'Mr', 'locataire', 'Employé Mc Do. Matrixé Mc Do', 'Yohan', 'Dion', NULL, 'yohan.dion46@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(5, 'Mr', 'locataire', 'Apprenti Veto. Père Syndicaliste ( caricature ). Mère Infirmière Fonction Publique. Ennui DPE ? Clause de renoncement signée.', 'Anthonin', 'Pigné', NULL, 'pigne.antonin@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(6, 'Mr', 'locataire', 'Gérant Pizzeria Crousty ( à Montlouis ). Pour salarié ...', 'Tavarez', 'El Farisse', NULL, 'el.rachid60@hotmail.fr', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(7, 'Mr', 'locataire', 'Salarié Menuiserie. Départ pour logement social ( Touraine Habitat ).', 'Stéphane', 'Bernardini', NULL, 's.bernardini99@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(8, 'Mr', 'locataire', 'Chti. Apprenti Industrie Pharmaceutique ( terme Galénique ! ). Cadeaux au proprio, à l''ancienne. Départ & reconversion dans la gendarmerie.', 'Aldrick', 'Blot', NULL, 'aldrick.blot@hotmail.fr', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(9, 'Mr', 'locataire', 'Premier logement. Arrivé en formation dév web. Arrêt puis travail en restauration. Volonté ouverture de bar, mais financement KO. Bifurcation vers back-office assurance à Amboise.', 'Jessy', 'Vacher-Rouget', NULL, 'jessy.vacher@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(10, 'Mr', 'locataire', 'Aide à emménager ( erreur ). Personne sale et malodorante. Coach Pongiste ( club la ville aux dame ). FDP.', 'Didier', 'Launay', NULL, 'didping@orange.fr', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(11, 'Mr', 'locataire', 'Sous tutelle de l''UDAF 37', 'Johny', 'Gallois', NULL, 'pbouchekioua@udaf37.fr', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(12, 'Mr', 'locataire', 'Cavalier. Près de ses sous.', 'Yohan', 'Quantin', NULL, 'yohan85.quentin@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(13, 'Melle', 'locataire', 'Arrivée employée LIDL. Dossier fragile. Chèques avance. Forcage cammion devant la porte....', 'Marie', 'Lucas', NULL, '', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(14, 'Melle', 'locataire', 'Educatrice spé avec la mairie. Ultra égoiste. Obèse. Boulet( te )!', 'Lorada', 'Pichon', NULL, 'lorada1pichon@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(15, 'Mr', 'locataire', 'Petit Homme. Salarié menuiserie. PB alccolémie. ', 'Billy', 'Banc', NULL, 'darksopra@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(16, 'Mr', 'locataire', 'Grand, Costaud, Golgoth, voix très douce et genre signe astrologique poisson.', 'Florentin', 'Hucault', NULL, 'florentinhucault95@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(17, 'Mr', 'locataire', 'Africain. Religieux catholique pratiquant. Démon incarné. Ingénieur Informatique ( CapGemini )', 'Gaetan', 'Abessolo', NULL, 'gaetan.abessolo@wabtec.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(18, 'Mr', 'locataire', 'Salarié Auchan. Gay. Exigent, maniaque.', 'Vincent', 'Marida', NULL, 'vincentmaridat9@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(19, 'Mr', 'locataire', 'Bon gars. Costaud. Très gentil. Travailleur. Equilibré. Force Tranquille.', 'Denis', 'Rognat', NULL, 'rognatdenis@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(20, 'Mr', 'locataire', 'Technicien de maintenance electro / info. Alcoolique, à la rue à l''entrée.', 'Remi', 'Nallet', NULL, 'r.nallet8@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(21, 'Mr', 'locataire', 'Guadeloupéen adopté. Education remarquable. DJ, sportif, beau spécimen. Employé de vigne.', 'Brice', 'Rostal', NULL, 'brice.rosta@yahoo.fr', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(22, 'Mr', 'locataire', 'Italien, gentil, rêveur, ancien employé CAF. Arrivée de PAris pour calme et emploi en centre d''appel.', 'Bernardo', 'Perrini', NULL, 'parrinibernardo@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(23, 'Melle', 'locataire', 'Black. Toxicomane. Religieuse pratiquante catholique. Arrivée en situation d''urgence : pb ancien job, et ancienne coloc.', 'Lucie', 'Beya', NULL, 'luciebeya.athenza@gmail.com', NULL, NULL, 'Conflit de Valeur. Abus de confiance envers sa caution. Pas d''attestation d''assurance, malgrè moultes relances ... Abandon, mais motif légitime et sérieux pour une fin de bail / congé prématuré ( Autre option, activer l''engagement de la caution ( première à ce jour )). Ne fonctionne qu''hors cadre. Toxicomane et menteuse. Personne dangereuse, pour elle même principalement.   ', NULL, NULL, NULL, NULL),
	(24, 'Mr', 'locataire', 'Africain. Bonne personne. Slasheur. Serveur Restau Geuleton / Etude Logistique. Honnête, aime régler en éspèce.', 'Chris', 'Boulou', NULL, 'wilmailkrisboulou@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(25, 'Melle', 'locataire', 'Jeune femme du crue. Intègre la coloc suite séparation ( lesbos ) et vente maison. Parcours commercial difficile. Horaire, RDV, retours difficiles à cadrer. Gentille. Aime l''équipe, sa bande de copain. Fille simpl & saine.', 'Noémie', 'Bourdeau-Venault', NULL, 'noemiebourdeau.v@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(26, 'Mr', 'locataire', 'Présent dans les murs. Toxicoman, kassos.', 'Adrien', 'Thomas', NULL, 'annunaki49300@free.fr', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(27, 'Mr', 'locataire', 'Origine aristo / particule. Apprenti, étudiant ?', 'Etienne', 'Du Fay de Choisinet', NULL, 'edufaydechoisinet@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(28, 'Melle', 'locataire', 'Fille simplette. Employée Burger King. Parent simple. 2h pour remplir l''acte de cautionnement.', 'Chloé', 'Guérin', NULL, 'c.guerin338@laposte.net', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(29, 'Melle', 'locataire', 'Etudiante IFSI. Fille Jeune, simple et très sexy.', 'Laurene', 'Devaux', NULL, 'marc.devaux0412@orange.fr', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(30, 'Mr', 'locataire', 'Père de 3 garçons. Employé en menuiserie ( aimait son ancien employeur ).', 'Johny', 'Dubien', NULL, 'dubienjohnny4@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(31, 'Melle', 'locataire', 'Etudiante en criminologie ( Forensic ) ou Biologie criminelle.', 'Mathilde', 'Champagne', NULL, 'm.champagne2002@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(32, 'Mr', 'locataire', 'Apprenti Metallurgie à St G. Originaire de Descartes ?', 'Vivien', 'Gaillard', NULL, 'vivien.gaillard07@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(33, 'Melle', 'locataire', 'Salariée EHPAD Argenton. Souhaite intégrer celui de St Gaultier.', 'Selma', 'Pirot', NULL, 'selmapirot53@gmail.com', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(34, 'Mme', 'locataire', 'Voisine Rue du centre. En départ vers Tunisie ( maghreb ). Mignonne.', 'Laurence', 'Leva', NULL, '', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(35, 'Mr', 'locataire', 'Maire de St. G. Voisin rue du centre. Vendeur important de pièces détachées moto.', 'Bruno', 'Chartier', NULL, '', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(36, 'Sté', 'locataire', 'Entrepreneur. Dirige la sté Event37. Ex patron de la guinguette de Montbazon. Constructeur de maison.', '', 'CORTE', NULL, 'contact@events37.fr', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(37, 'Mr', 'locataire', 'Black. Gorille. Entrepreneur bâtiment. Chef Equipe Alpha. Décédé dau pays dans un investissement sur optimisé, sous qualitatif qui s''est effondré.', 'Abdelaziz', 'Zimmaro', NULL, '', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(38, 'Mr', 'locataire', 'Kassos. Toxicomane. Ancien maître chien. Dans les murs. Ecorchés de la vie. Gentil bougre.', 'Gérard', 'Lecroq', NULL, '', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(39, 'Mme', 'locataire', 'Salariée EHPAD ST. Gaultier. Gauchiste de base.', 'Erika', 'Santax Seve de Jardin', NULL, 'boem@live.fr', NULL, NULL, '', NULL, NULL, NULL, NULL),
	(40, 'Sté', 'locataire', 'Antenne du groupe MMA détenu par Mme Murielle Maréchal. Tenu par sa fille Charlotte.', 'Guy Meunier', 'MMA', NULL, 'murielle.marechal@mma.fr', NULL, NULL, '', NULL, NULL, NULL, NULL);


--
-- Data for Name: piece; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.piece VALUES
	(1, 'Entrée', '', NULL, NULL, NULL, NULL),
	(2, 'Chambre', '', NULL, NULL, NULL, NULL),
	(3, 'SDB', '', NULL, NULL, NULL, NULL),
	(4, 'WC', '', NULL, NULL, NULL, NULL),
	(5, 'SDB & WC', '', NULL, NULL, NULL, NULL),
	(6, 'Salon', '', NULL, NULL, NULL, NULL),
	(7, 'Salle à Manger', '', NULL, NULL, NULL, NULL),
	(8, 'Salon &Salle à Manger', '', NULL, NULL, NULL, NULL),
	(9, 'Cuisine', '', NULL, NULL, NULL, NULL),
	(10, 'Cuisine & Salon', '', NULL, NULL, NULL, NULL),
	(11, 'Cuisine & Salle à manger', '', NULL, NULL, NULL, NULL),
	(12, 'Arrière Cuisine', '', NULL, NULL, NULL, NULL),
	(13, 'Grenier', '', NULL, NULL, NULL, NULL),
	(14, 'Cellier', '', NULL, NULL, NULL, NULL),
	(15, 'Cave', '', NULL, NULL, NULL, NULL),
	(16, 'Local Technique', '', NULL, NULL, NULL, NULL),
	(17, 'Réserve', '', NULL, NULL, NULL, NULL),
	(18, 'Débarras', '', NULL, NULL, NULL, NULL),
	(19, 'Couloir', '', NULL, NULL, NULL, NULL),
	(20, 'Escalier', '', NULL, NULL, NULL, NULL),
	(21, 'Coursive', '', NULL, NULL, NULL, NULL),
	(22, 'Balcon', '', NULL, NULL, NULL, NULL),
	(23, 'Jardin', '', NULL, NULL, NULL, NULL),
	(24, 'Dépendance', '', NULL, NULL, NULL, NULL),
	(25, 'Garage', '', NULL, NULL, NULL, NULL),
	(26, 'Bureau', '', NULL, NULL, NULL, NULL),
	(27, 'Mezzanine', '', NULL, NULL, NULL, NULL),
	(28, 'Atelier', '', NULL, NULL, NULL, NULL),
	(29, 'Comble Perdue', '', NULL, NULL, NULL, NULL),
	(30, 'Comble Aménagée', '', NULL, NULL, NULL, NULL),
	(31, 'Salle Cinéma', '', NULL, NULL, NULL, NULL),
	(32, 'Salle de Sport', '', NULL, NULL, NULL, NULL),
	(33, 'Salle de Jeux', '', NULL, NULL, NULL, NULL),
	(34, 'Bibliothèque', '', NULL, NULL, NULL, NULL),
	(35, 'Buanderie', '', NULL, NULL, NULL, NULL),
	(36, 'Exposition / Show Room', '', NULL, NULL, NULL, NULL);


--
-- Data for Name: quittance; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--



--
-- Data for Name: regularisation; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--



--
-- Data for Name: regularisation_statut; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.regularisation_statut VALUES
	(1, 'Naturelle', 'Régularisation basée uniquement sur des factures ( requises )', NULL, NULL, NULL, NULL),
	(2, 'Hybride', 'Régularisation dont une partie est naturelle et une autre est synthétique', NULL, NULL, NULL, NULL),
	(3, 'Synthétique', 'Régularisation intégralement non basée sur des factures. Forfait. Négociation. Moyenne ...', NULL, NULL, NULL, NULL);


--
-- Data for Name: reservation; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.reservation VALUES
	(3, 7, 'Chichery Brandon, 22 ans', '2025-06-10', DEFAULT, 100.00, false, 'Caution parentale, Décolleteur. Intéressé de travailler à Auchan ? Demander les documents ?', NULL, NULL, NULL, NULL);


--
-- Data for Name: suivi_equipement_etat; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.suivi_equipement_etat VALUES
	('01JY7H4S1T2CCAVV964RYG8CNS', '01JXPXGSPMBXCW299PQ88NN5PJ', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XHBXEB0NR10QAR5QQ', '01JXQ03S82SMN9W2JR3F0PS8J5', 3, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1X864383DK0KV331SQ', '01JXQ0BWR7KXSG4VVP34DEJGT9', 2, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1X7C0NJWCY98ED44VT', '01JXQ0KR3NC9R8TPKYVM4MSD63', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XFKPGW4WPM3ZY9QEM', '01JXQ10C698DRKWA92HYMN7YJA', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XEQNKCHRMZ32459X1', '01JXQ15PZ1R86GRG2JMTM5T5C8', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1X9H1KFZYM57TEGCT2', '01JXQ1G23E413BBTGS7NDGA919', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XQCZ6YT6YT1E2GGYY', '01JXQ1P1KKR7ZCEGKC0BWW4C1K', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1X94N15SYGK9N5D45K', '01JXQ1YAX44N1RCE3BFSY8H7XY', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XT3R0BMQ0JQE9JJMM', '01JXQ25CJ11DVEFV44W7QN90SW', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XF00Q8CBNHTYYTK99', '01JXQ2DVCB53ADVW3V7EN4TP72', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1X2H1CCZEWF7VDGQDP', '01JXQ2M1PZXKP4XN6G1T46B89R', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XJ9KX56QXMQ4JMW3Q', '01JXQ2PSN70NBPV4W6X6X0MS9S', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XMVBCYQTP10G54KB6', '01JXQ2SEH3ARHYHM57G6NG5SJ2', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1X9EFPWZQV5GHSN5VZ', '01JXQ2WAJCXNH0067C72F7CZEW', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XJC3AMXJMKVNZB5HX', '01JXQ33Y9SP12QQG76C25ZVQ5T', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1X7XBDSRF7GS394C6J', '01JXQ4SPSNHR8V9MXYB0PHF57C', 1, '2025-06-20 22:40:31.296633+02', 'Servie uniquement avec Mr Bernardini', NULL, NULL, NULL, NULL),
	('01JY7H4S1XS9W0M9HK27PW41XV', '01JXQ57GWCRMF4HTXM1J930Y62', 1, '2025-06-20 22:40:31.296633+02', 'Servie uniquement avec Mr Bernardini', NULL, NULL, NULL, NULL),
	('01JY7H4S1XMKCKBY9B54Q4MHWC', '01JXQ5K3S32GPT704K1FHTYW9B', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XFBGFDRMZQVNDSZ6R', '01JXQGW0QVTK3BNFXA5EEW7YS2', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XZCMF9TPA50F9CYA0', '01JXQH0CYDEVEW8ENDHPKARQT7', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1X7Y1F6QS7ZJS1ZFS2', '01JXQH1TVCTFS1XPTQAY4CKSCN', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XZFYHPA3QDN5MMPTR', '01JXQH5GGYS33WBE7P8QMM3B28', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1X4RWK91S7Q7KAQJ03', '01JXQH7Z9YEQ6Z6GVASG5ZFK6P', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XEHA04PS0TX61VJ4K', '01JXQJ2DCRFW0406FARCGD0DTY', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1X3W75EH6TP437JX92', '01JXQHJHB9NWTNM18QKVZ8DDKK', 2, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XRCY2KTDMRWQN2J9Y', '01JXQJKVVJWE7DN2VMYY72YVDK', 2, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1XKFTSZS83CAFPWBKV', '01JXQJSKF7YYNNXEP1ZJYR3SSB', 3, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YRZEYSAXE1T0WEQ8P', '01JXQJZQ9E27DGT8C2K6WRKXDG', 3, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YWBV396FY59P0ET0B', '01JXQKWXTEDNBPR4JSXGXSH706', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YNHB2J5V32XJSFVK6', '01JXTGHW5HEJYM88RCB9T1VZER', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1Y28AD8YGJ7C1H1YVH', '01JXTH29GV6DXAGS388V7GSRV4', 3, '2025-06-20 22:40:31.296633+02', 'Détartrage Réalisé par YLT 07/2021.', NULL, NULL, NULL, NULL),
	('01JY7H4S1YTB9SQHDMKWZKQJ9M', '01JXTHC0152EJV5VT5SV4H49VD', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1Y8EY5PZ8K1C1X1M82', '01JXWMXEB3P0MAPEEXMEX6KWZK', 2, '2025-06-20 22:40:31.296633+02', 'Supports roulettes à changer / reblanchir ( esthétique )', NULL, NULL, NULL, NULL),
	('01JY7H4S1YH7N0859XGXQHAFAS', '01JXWNF2Y02WN0J1XQ3V0VC9WT', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YETC4P5G3AHNCTGNF', '01JXWP7ERVKC5PXW3X6JM2SA64', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YBHDCF77TD2QV3ESZ', '01JXWPN83TTDNKM95JBKEFDPPP', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YHP67KQZDWGENC3AA', '01JXWQ6VPWN63RX78QEQRPXM69', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1Y4V13E5TBW0DXEMGC', '01JXWQEKX3NHVFGHJ7Z7METWZ5', 3, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YBJM8M3M1DADPWAHT', '01JXWWAZ8JCDA7JPDJB51AFK6G', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YGJXFMGCGHYRQ77S8', '01JXX39YNYMSMMQHTTH0EVW5GE', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YG5YMA1JX1Z9PCVT5', '01JXX3P6ZFJJFPA36NYPZ8YWCX', 3, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YF9C73M0JR2PFBXJT', '01JY659CMWNG3S6KS59TQYFF9Y', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YS12K56C3PFW0FNC8', '01JY65FP3W25QJTTFKTTEXDH99', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YQ6FA0MGRC4X1P4P7', '01JY65P785YH5JNDB0KDTYMPGF', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YTR0ZGZBP2QAQQ8N1', '01JY667T6KV435YMS1RJ2MTS25', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1Y64CJM6E1B47AEQME', '01JY66HR0Y79FS689C8AEXQWXK', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YNTZS7MGWT637AQJQ', '01JY66R57Z6M7W8WNVCZ2HF4ME', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YD223ZADSEV05EWTC', '01JY672CEQSBQ7P7XCYAEWQFNP', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YREQ2ATZP66H9R0FG', '01JY67TE11YQEWAK5TSBDSRH3Y', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YPEWQTGZ3GM0E8MC4', '01JY683YZM6N3X12HP0WM6KN5N', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YAA5T175VPZ88AYGV', '01JY688TS6XTRD77K97XF1D4WF', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1Y7Y3NP8XF4BA8M0T1', '01JY68GRDMJ7EV2N2NJJHZPEK9', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YR7WFK3HK0TWNH4CE', '01JY6YQBGH2QJF968WSX12YDPQ', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1Y1BX4YGPZ2DTPFFS0', '01JY6Z8A5S2A5CJ5GJM8NW601E', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YJVEGSE5QB40EKV6M', '01JY6ZNN63M7TQ6BV1QEEK6JWD', 1, '2025-06-20 22:40:31.296633+02', 'Neuf. Achat pour toute la surface du 2ème étage de la maison de ML.', NULL, NULL, NULL, NULL),
	('01JY7H4S1Y5M8B6C41PBNZVSJ0', '01JY700DR5RPNR8W73A1A5MZBE', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YCDYFVJ1SGVQVW78Y', '01JY7065CSBNFXW1XYMGKCZ71S', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YA32C1TW4BYDQNBHC', '01JY70EBMHT3GYJHX7RTEKPEWE', 4, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL),
	('01JY7H4S1YD086N9SHTR0499HW', '01JY70MFHV6D6B2Q3BZNTFF0Q4', 1, '2025-06-20 22:40:31.296633+02', '', NULL, NULL, NULL, NULL);


--
-- Data for Name: type_charge; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--

INSERT INTO primmo_bash_prod.type_charge VALUES
	(9999, 'exception', NULL, 'utilisé pour les facturations individuelles', NULL, NULL, NULL, NULL),
	(8888, 'TEOM', NULL, 'périodicité annuelle', NULL, NULL, NULL, NULL),
	(1, 'eau', 0.65, NULL, NULL, NULL, NULL, NULL),
	(2, 'gaz', NULL, NULL, NULL, NULL, NULL, NULL),
	(3, 'electricité', NULL, NULL, NULL, NULL, NULL, NULL),
	(4, 'pétrole', NULL, NULL, NULL, NULL, NULL, NULL),
	(5, 'pellet', NULL, NULL, NULL, NULL, NULL, NULL),
	(6, 'bois', NULL, NULL, NULL, NULL, NULL, NULL),
	(7, 'fioul', NULL, NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: users; Type: TABLE DATA; Schema: primmo_bash_prod; Owner: yannick
--



--
-- Name: actif_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.actif_id_seq', 55, true);


--
-- Name: assurance_resp_civ_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.assurance_resp_civ_id_seq', 40, true);


--
-- Name: assurance_resp_civ_relance_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.assurance_resp_civ_relance_id_seq', 1, false);


--
-- Name: bien_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.bien_id_seq', 4, true);


--
-- Name: categories_equipement_id_categorie_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.categories_equipement_id_categorie_seq', 18, true);


--
-- Name: charges_fk_type_charge_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.charges_fk_type_charge_seq', 1, false);


--
-- Name: charges_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.charges_id_seq', 37, true);


--
-- Name: compte_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.compte_id_seq', 1, false);


--
-- Name: etat_equipement_id_etat_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.etat_equipement_id_etat_seq', 8, true);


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

SELECT pg_catalog.setval('primmo_bash_prod.location_id_seq', 40, true);


--
-- Name: periodicite_entretient_id_periodicite_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.periodicite_entretient_id_periodicite_seq', 12, true);


--
-- Name: personas_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.personas_id_seq', 40, true);


--
-- Name: piece_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.piece_id_seq', 36, true);


--
-- Name: quittance_id_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.quittance_id_seq', 1, false);


--
-- Name: quittance_numero_quittance_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.quittance_numero_quittance_seq', 1, false);


--
-- Name: regularisation_fk_location_seq; Type: SEQUENCE SET; Schema: primmo_bash_prod; Owner: yannick
--

SELECT pg_catalog.setval('primmo_bash_prod.regularisation_fk_location_seq', 1, false);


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

SELECT pg_catalog.setval('primmo_bash_prod.reservation_id_seq', 1, false);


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
-- Name: categories_equipement categories_equipement_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.categories_equipement
    ADD CONSTRAINT categories_equipement_pkey PRIMARY KEY (id_categorie);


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
-- Name: entretient entretient_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient
    ADD CONSTRAINT entretient_pkey PRIMARY KEY (id_entretient);


--
-- Name: equipement_association_actif equipement_association_actif_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.equipement_association_actif
    ADD CONSTRAINT equipement_association_actif_pkey PRIMARY KEY (id_association_equipement);


--
-- Name: equipement equipement_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.equipement
    ADD CONSTRAINT equipement_pkey PRIMARY KEY (id_equipement);


--
-- Name: equipement_suivi_etat equipement_suivi_etat_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.equipement_suivi_etat
    ADD CONSTRAINT equipement_suivi_etat_pkey PRIMARY KEY (id_suivi);


--
-- Name: etat_equipement etat_equipement_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.etat_equipement
    ADD CONSTRAINT etat_equipement_pkey PRIMARY KEY (id_etat);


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
-- Name: location location_fk_actif_periode_occupation_excl; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.location
    ADD CONSTRAINT location_fk_actif_periode_occupation_excl EXCLUDE USING gist (fk_actif WITH =, periode_occupation WITH &&);


--
-- Name: location location_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.location
    ADD CONSTRAINT location_pkey PRIMARY KEY (id);


--
-- Name: periodicite_entretient periodicite_entretient_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.periodicite_entretient
    ADD CONSTRAINT periodicite_entretient_pkey PRIMARY KEY (id_periodicite);


--
-- Name: personas personas_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.personas
    ADD CONSTRAINT personas_pkey PRIMARY KEY (id);


--
-- Name: piece piece_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.piece
    ADD CONSTRAINT piece_pkey PRIMARY KEY (id);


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
-- Name: suivi_equipement_etat suivi_equipement_etat_pkey; Type: CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.suivi_equipement_etat
    ADD CONSTRAINT suivi_equipement_etat_pkey PRIMARY KEY (id_suivi);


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
-- Name: assurance_resp_civ assurance_resp_civ_fk_location_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.assurance_resp_civ
    ADD CONSTRAINT assurance_resp_civ_fk_location_fkey FOREIGN KEY (fk_location) REFERENCES primmo_bash_prod.location(id) ON UPDATE CASCADE;


--
-- Name: assurance_resp_civ_relance assurance_resp_civ_relance_fk_location_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.assurance_resp_civ_relance
    ADD CONSTRAINT assurance_resp_civ_relance_fk_location_fkey FOREIGN KEY (fk_location) REFERENCES primmo_bash_prod.location(id) ON UPDATE CASCADE;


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
-- Name: charges charges_fk_location_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.charges
    ADD CONSTRAINT charges_fk_location_fkey FOREIGN KEY (fk_location) REFERENCES primmo_bash_prod.location(id) ON UPDATE CASCADE;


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
-- Name: entretient_actif entretient_actif_fk_id_actif_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_actif
    ADD CONSTRAINT entretient_actif_fk_id_actif_fkey FOREIGN KEY (fk_id_actif) REFERENCES primmo_bash_prod.actif(id) ON UPDATE CASCADE;


--
-- Name: entretient_bien entretient_bien_fk_id_bien_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_bien
    ADD CONSTRAINT entretient_bien_fk_id_bien_fkey FOREIGN KEY (fk_id_bien) REFERENCES primmo_bash_prod.bien(id) ON UPDATE CASCADE;


--
-- Name: entretient_equipement entretient_equipement_fk_id_equipement_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.entretient_equipement
    ADD CONSTRAINT entretient_equipement_fk_id_equipement_fkey FOREIGN KEY (fk_id_equipement) REFERENCES primmo_bash_prod.equipement(id_equipement) ON UPDATE CASCADE;


--
-- Name: equipement_association_actif equipement_association_actif_fk_id_actif_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.equipement_association_actif
    ADD CONSTRAINT equipement_association_actif_fk_id_actif_fkey FOREIGN KEY (fk_id_actif) REFERENCES primmo_bash_prod.actif(id) ON UPDATE CASCADE;


--
-- Name: equipement_association_actif equipement_association_actif_fk_id_bien_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.equipement_association_actif
    ADD CONSTRAINT equipement_association_actif_fk_id_bien_fkey FOREIGN KEY (fk_id_bien) REFERENCES primmo_bash_prod.bien(id) ON UPDATE CASCADE;


--
-- Name: equipement_association_actif equipement_association_actif_fk_id_equipement_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.equipement_association_actif
    ADD CONSTRAINT equipement_association_actif_fk_id_equipement_fkey FOREIGN KEY (fk_id_equipement) REFERENCES primmo_bash_prod.equipement(id_equipement) ON UPDATE CASCADE;


--
-- Name: equipement equipement_fk_categorie_equipement_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.equipement
    ADD CONSTRAINT equipement_fk_categorie_equipement_fkey FOREIGN KEY (fk_categorie_equipement) REFERENCES primmo_bash_prod.categories_equipement(id_categorie) ON UPDATE CASCADE;


--
-- Name: equipement equipement_fk_periodicite_entretient_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.equipement
    ADD CONSTRAINT equipement_fk_periodicite_entretient_fkey FOREIGN KEY (fk_periodicite_entretient) REFERENCES primmo_bash_prod.periodicite_entretient(id_periodicite) ON UPDATE CASCADE;


--
-- Name: equipement equipement_fk_piece_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.equipement
    ADD CONSTRAINT equipement_fk_piece_fkey FOREIGN KEY (fk_piece) REFERENCES primmo_bash_prod.piece(id) ON UPDATE CASCADE;


--
-- Name: equipement_suivi_etat equipement_suivi_etat_fk_etat_equipement_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.equipement_suivi_etat
    ADD CONSTRAINT equipement_suivi_etat_fk_etat_equipement_fkey FOREIGN KEY (fk_etat_equipement) REFERENCES primmo_bash_prod.etat_equipement(id_etat) ON UPDATE CASCADE;


--
-- Name: equipement_suivi_etat equipement_suivi_etat_fk_id_equipement_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.equipement_suivi_etat
    ADD CONSTRAINT equipement_suivi_etat_fk_id_equipement_fkey FOREIGN KEY (fk_id_equipement) REFERENCES primmo_bash_prod.equipement(id_equipement) ON UPDATE CASCADE;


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
-- Name: location location_fk_actif_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.location
    ADD CONSTRAINT location_fk_actif_fkey FOREIGN KEY (fk_actif) REFERENCES primmo_bash_prod.actif(id) ON UPDATE CASCADE;


--
-- Name: location location_fk_personas_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.location
    ADD CONSTRAINT location_fk_personas_fkey FOREIGN KEY (fk_personas) REFERENCES primmo_bash_prod.personas(id) ON UPDATE CASCADE;


--
-- Name: location location_fk_reservation_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.location
    ADD CONSTRAINT location_fk_reservation_fkey FOREIGN KEY (fk_reservation) REFERENCES primmo_bash_prod.reservation(id) ON UPDATE CASCADE;


--
-- Name: quittance quittance_fk_location_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.quittance
    ADD CONSTRAINT quittance_fk_location_fkey FOREIGN KEY (fk_location) REFERENCES primmo_bash_prod.location(id) ON UPDATE CASCADE;


--
-- Name: regularisation regularisation_fk_location_fkey; Type: FK CONSTRAINT; Schema: primmo_bash_prod; Owner: yannick
--

ALTER TABLE ONLY primmo_bash_prod.regularisation
    ADD CONSTRAINT regularisation_fk_location_fkey FOREIGN KEY (fk_location) REFERENCES primmo_bash_prod.location(id) ON UPDATE CASCADE;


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

