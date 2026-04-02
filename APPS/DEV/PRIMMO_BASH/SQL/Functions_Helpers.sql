/* HELPERS *
 *
 * TODO :
 * 	
 * LISTE :
 * 		lire_dernier_jour_du_mois
 * 		num_to_words_lang
 * 		quittance_remplir
 * 		assurance_attestation_email_remplir
 * 		calcul_nb_jours_prorata
 * 		quittance_periode_arret
 * 		date_to_cron
 *  		
 */

DROP FUNCTION IF EXISTS primmo_bash_dev.lire_dernier_jour_du_mois( date ) CASCADE;
CREATE OR REPLACE FUNCTION primmo_bash_dev.lire_dernier_jour_du_mois( d date ) RETURNS TEXT 
SET search_path TO primmo_bash_dev security DEFINER STRICT
BEGIN ATOMIC 
 	select extract( 
 		day from ( 
 			extract ( year from d ) ||
			'-' || 
			extract( month from ( d + interval '1 month' )) || 
			'-01' )::date 
		- interval '1 day' );   
end;
-- SELECT primmo_bash_dev.lire_dernier_jour_du_mois( '2026-02-15' );

DROP FUNCTION IF EXISTS primmo_bash_dev.num_to_words_lang( numeric, TEXT, text ) CASCADE;
CREATE OR REPLACE FUNCTION primmo_bash_dev.num_to_words_lang( numeric, TEXT, text DEFAULT 'currency' )
RETURNS text AS $$
    from num2words import num2words
    return num2words(args[0], lang=args[1], to=args[2])
$$ LANGUAGE plpython3u SET search_path TO primmo_bash_dev security DEFINER STRICT;
 -- SELECT primmo_bash_dev.num_to_words_lang( 2024, 'fr', 'currency' );


DROP FUNCTION IF EXISTS primmo_bash_dev.quittance_remplir( TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT ) CASCADE;
CREATE OR REPLACE FUNCTION primmo_bash_dev.quittance_remplir( INOUT quittance_fmt TEXT, bailleur_denomination TEXT, adresse_bailleur TEXT, locataire_denomination TEXT, adresse_locataire TEXT, date_debut_quittance TEXT, 
	date_fin_quittance TEXT, date_paiement_quittance TEXT, date_emission_quittance TEXT, lieux_quittance TEXT, 
	loyer_hc TEXT, provision_charges TEXT, montant_total TEXT, montant_total_lettre TEXT, periode_couverte TEXT )
RETURNS text AS $$
begin
		notice 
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
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_dev security DEFINER STRICT;


DROP FUNCTION IF EXISTS primmo_bash_dev.assurance_attestation_email_remplir( TEXT, TEXT, TEXT, TEXT, TEXT, text, TEXT, text ) CASCADE;
CREATE OR REPLACE FUNCTION primmo_bash_dev.assurance_attestation_email_remplir( email_fmt TEXT, bailleur_denomination TEXT, locataire_denomination TEXT, actif_adresse text, 
	assurance_emetteur TEXT DEFAULT '', date_emission TEXT DEFAULT '', date_expiration TEXT DEFAULT '', statut_text TEXT DEFAULT '')
RETURNS text AS $$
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
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_dev security DEFINER STRICT;


DROP FUNCTION IF EXISTS primmo_bash_dev.calcul_nb_jours_prorata( date, date ) CASCADE;
CREATE OR REPLACE FUNCTION primmo_bash_dev.calcul_nb_jours_prorata( fin date, deb date )
RETURNS int AS $$
	declare 
		nb_jours int;
	BEGIN
		nb_jours = ( select fin - deb );
		if nb_jours = 0 then
			nb_jours = 1;
		end if;

		return nb_jours;
	END
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_dev security DEFINER STRICT;
COMMENT ON FUNCTION primmo_bash_dev.calcul_nb_jours_prorata IS 'HELPER FUNCTION. Renvoi le nombre de jours ''consommés'' dans le mois. Utile pour les mois d''arrivée et de sortie. En cas d''entrée le 01 et/ou de sortie le 30/31 ( dernier jour du mois ), force un nb jour mini à 1 au lieu de 0.';


DROP FUNCTION IF EXISTS primmo_bash_dev.quittance_periode_arret( int ) CASCADE;
CREATE OR REPLACE FUNCTION primmo_bash_dev.quittance_periode_arret( location_id int )
RETURNS text AS $$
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
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_dev security DEFINER STRICT;
COMMENT ON FUNCTION primmo_bash_dev.quittance_periode_arret IS 'HELPER FUNCTION. Renvoi la période d''arret des quittances. Si fin de bail connu : la période d''arrêt est la date de fin de bail. Sinon, on s''arrete à la période courrante';
-- SELECT primmo_bash_dev.quittance_peeriode_arret( 3 );


DROP function IF EXISTS primmo_bash_dev.personas_ajouter ( ) CASCADE;
CREATE OR REPLACE function primmo_bash_dev.personas_ajouter ( denom denomination, role app_role, nom text, prenom text, email text, note text ) returns int 
SET search_path TO primmo_bash_dev,public security DEFINER STRICT
BEGIN ATOMIC  
	insert into personas ( denomination, role, nom, prenom, email, note ) values ( denom, role, nom, prenom, email, note ) returning id;
END;
COMMENT ON FUNCTION primmo_bash_dev.personas_ajouter IS 'FUNCTION. Permet d''ajouter une personas.';


DROP function IF EXISTS primmo_bash_dev.date_to_cron ( ) CASCADE;
CREATE OR REPLACE function primmo_bash_dev.date_to_cron ( d date ) 
returns text 
AS $$
declare
	h int = 8;
	mi int = 0;
	dom int;
	moy int;
begin
	raise notice 'FUNCTION : date_to_cron. In schema : % .', current_schema;

	dom = ( select extract( day from d )) ;
	moy = ( select extract( month from d ) );
	
	return concat_ws( ' ', mi, h, dom, moy, '*' ) ;
end
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_dev security DEFINER STRICT;
COMMENT ON FUNCTION primmo_bash_dev.date_to_cron IS 'FUNCTION. Convertir une date en "cron template" ( 2025-12-31 -> 0 8 31 12 * ';
SELECT primmo_bash_dev.date_to_cron( '2025-12-31' );


-- cron.schedule_in_database( 'regularisation_a_creer_pour_location_id_26', '0 8 17 11 *', 'select primmo_bash_dev.regularisation_creer_depuis_cron( 26, '' regularisation_a_creer_pour_location_id_26'' )', 'primmo_bash' )


DROP function IF EXISTS primmo_bash_dev.dblink_to_pg_cron ( text ) CASCADE;
CREATE OR REPLACE function primmo_bash_dev.dblink_to_pg_cron ( cron_cmd text ) 
returns bigint
AS $$
declare
	 -- [ TODO ] : refacto BIG security issue
		-- get sensitive infos from table only accessible by function definer. Accessible by transitivity, but maskde to the caller
	pg_cron_cx_string text = 'dbname=postgres user=yannick password=Freedom4What';
	cron_job_id bigint = 0;
begin
	raise notice 'FUNCTION : dblink_to_pg_cron.';
	raise notice E'\t ARGS : cron_cmd : %', cron_cmd;

	perform dblink_connect( '__dblink__', pg_cron_cx_string );

	case
		when regexp_like( cron_cmd, 'alter_job' ) then -- cron.alter_job returns VOID
			raise notice E'\t branch : cron.alter_job';
	
			-- LIP : dblink is KO ( as it has to return a setof record ... but here cron.alter_job() returns void ... ). Specific type mismatch -> generic composite & void.
			-- Maybe away exist to 'void' another type
			perform dblink_send_query( '__dblink__', cron_cmd );

		when regexp_like( cron_cmd, 'schedule_in_database' ) then -- cron.schedule returns BIGINT ( aka job id )
			raise notice E'\t branch : cron.schedule_in_database';
			cron_job_id = ( select id from dblink( '__dblink__', cron_cmd ) as t( id bigint ) );
	
		when regexp_like( cron_cmd, 'unschedule' ) then -- cron.alter_job returns BOOLEAN
			raise notice E'\t branch : cron.unschedule';
			perform dblink_send_query( '__dblink__', cron_cmd );			
	end case;

	perform dblink_disconnect( '__dblink__' );
	return cron_job_id ;

-- select dblink_disconnect( '__dblink__' );
end
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_dev,public security definer strict;
COMMENT ON FUNCTION primmo_bash_dev.date_to_cron IS 'FUNCTION. Convertir une date en "cron template" ( 2025-12-31 -> 0 8 31 12 * ';




