/* HELPERS *
 *
 * TODO :
 * 	
 * LISTE :
 * 		lire_dernier_jour_du_mois( date )
 * 		lire_dernier_jour_du_mois( periode_locative  )
 * 		num_to_words_lang
 * 		assurance_attestation_email_remplir
 * 		date_to_cron
 * 		dblink_to_pg_cron
 * 		get_adresse_bailleur
 *  	extraire_periode_from_date
 *  		
 */

SET search_path TO primmo;

DROP FUNCTION IF EXISTS lire_dernier_jour_du_mois( date ) CASCADE;
CREATE OR REPLACE FUNCTION lire_dernier_jour_du_mois( d date ) 
RETURNS int 
language sql 
SET search_path TO primmo 
security DEFINER 
strict
return extract( day from 
		date_trunc( 'month', d ) + interval '1 month' - interval '1 day' 
	)::int;
 SELECT lire_dernier_jour_du_mois( DATE'2026-02-15' );


DROP FUNCTION IF EXISTS lire_dernier_jour_du_mois( periode_locative ) CASCADE;
CREATE OR REPLACE FUNCTION lire_dernier_jour_du_mois( d periode_locative ) 
RETURNS int 
language sql 
SET search_path TO primmo 
security DEFINER 
strict
return extract( day from 
		to_date( d, 'YYYY-MM-DD' ) + interval '1 month' - interval '1 day' 
	)::int;
 SELECT lire_dernier_jour_du_mois( '2026_07'::periode_locative );


DROP FUNCTION IF EXISTS num_to_words_lang( numeric, TEXT, text ) CASCADE;
CREATE OR REPLACE FUNCTION num_to_words_lang( numeric, TEXT, text DEFAULT 'currency' )
RETURNS text AS $$
    from num2words import num2words
    return num2words(args[0], lang=args[1], to=args[2])
$$ LANGUAGE plpython3u SET search_path TO primmo security DEFINER STRICT;
 -- SELECT num_to_words_lang( 2024, 'fr', 'currency' );


DROP FUNCTION IF EXISTS assurance_attestation_email_remplir( TEXT, TEXT, TEXT, TEXT, TEXT, text, TEXT, text ) CASCADE;
CREATE OR REPLACE FUNCTION assurance_attestation_email_remplir( email_fmt TEXT, bailleur_denomination TEXT, locataire_denomination TEXT, actif_adresse text, 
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
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER STRICT;


DROP function IF EXISTS date_to_cron ( ) CASCADE;
CREATE OR REPLACE function date_to_cron ( d date ) 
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
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER STRICT;
COMMENT ON FUNCTION date_to_cron IS 'FUNCTION. Convertir une date en "cron template" ( 2025-12-31 -> 0 8 31 12 * ';
SELECT date_to_cron( '2025-12-31' );


-- cron.schedule_in_database( 'regularisation_a_creer_pour_location_id_26', '0 8 17 11 *', 'select regularisation_creer_depuis_cron( 26, '' regularisation_a_creer_pour_location_id_26'' )', 'primmo_bash' )


DROP function IF EXISTS dblink_to_pg_cron ( text ) CASCADE;
CREATE OR REPLACE function dblink_to_pg_cron ( cron_cmd text ) 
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
$$ LANGUAGE plpgsql SET search_path TO primmo,public security definer strict;
COMMENT ON FUNCTION date_to_cron IS 'FUNCTION. Convertir une date en "cron template" ( 2025-12-31 -> 0 8 31 12 * ';


DROP FUNCTION IF EXISTS get_infos_bailleur( text, int ) CASCADE;
CREATE OR REPLACE FUNCTION get_infos_bailleur( p_type_info text, p_id_actif int )
RETURNS text AS $$
DECLARE
	type_compte text = ( SELECT value from compte_parametres where label ='type_compte' );
	id_gestionnaire int;
	adresse text = null;
	denomination_sociale text = null;
BEGIN 
	raise notice '[ FUNCTION ] : get_adresse_bailleur';
	raise notice 'TYPE COMPTE : %', type_compte;

	CASE 
		WHEN type_compte = 'Propriétaire' THEN
			raise info '[ INFO ] : type_compte = propriétaire';
 
			-- si gestion locative : interroger la table map_actif_gestionnaire
			select fk_gestionnaire 
				into id_gestionnaire 
			from map_actif_gestionnaire
			where fk_actif = p_id_actif and ts_fin is null
			order by ts_debut desc limit 1;

			if found then
				raise info '[ INFO ] : GESTION LOCATIVE EN COURS POUR L''ACTIF : %', p_id_actif;
				-- sous gestion
				select 
					p.adresse, concat_ws( ' ', p.denomination, p.intitule )
				into adresse, denomination_sociale
				from personas p
				where id = id_gestionnaire;				
			else
				raise info '[ INFO ] : PAS DE GESTION LOCATIVE POUR L''ACTIF : % ( GESTION EN DIRECT )', p_id_actif;

				-- pas de gestion locative / gestion en direct
				select 
					p.adresse, concat_ws( ' ', p.denomination, coalesce( p.intitule, concat_ws( ' ', p.prenom, p.nom  )))
				into adresse, denomination_sociale
				from personas p
				inner join bien b on b.fk_proprietaire = p.id
				inner join actif a on a.fk_bien = b.id
				where a.id = p_id_actif;
			end if;

		WHEN type_compte = 'Gestionnaire' THEN
			raise info '[ INFO ] : type_compte = gestionnaire';

			-- TO BE WORKED --
				-- adresse = ( SELECT adresse FROM personas WHERE app_role ='proprietaire' LIMIT 1 );
				-- denomination_sociale = 'blah';
		else  
			raise exception 'NE DEVRAIT JAMAIS APPARAITRE';
			null;
	END CASE;

	case 
		when p_type_info = 'adresse' then 
			return adresse;
		when p_type_info = 'denomination_sociale' then 
			return denomination_sociale;
	end case;
	-- si compte propriétaire alors un et un seul personas propriétaire = on recupère son adresse
	-- si compte = getionnaire, alors on a n propriétaire et n sous gestionnaire	
END;
$$ LANGUAGE plpgsql SET search_path TO primmo security definer STRICT;
COMMENT ON FUNCTION get_infos_bailleur IS 'FUNCTION. A partir de l''id de l''actif cible, permet de récupérer des infos du bailleur. Qu''il soit en nom propre, en SCI, ou en délégation à une agence.';
-- select get_infos_bailleur( 'adresse', 47 );
-- select get_infos_bailleur( 'adresse', 10 );
-- select get_infos_bailleur( 'denomination_sociale', 1);
-- select get_infos_bailleur( 'denomination_sociale', 10)

DROP FUNCTION IF EXISTS extraire_periode_from_date( date ) CASCADE;
CREATE OR REPLACE FUNCTION extraire_periode_from_date( p_date date )
RETURNS periode_locative AS $$
	BEGIN
		raise notice 'FONCTION : extraire_periode_from_date';

		return to_char( p_date, 'YYYY_MM' );
	END
$$ LANGUAGE plpgsql SET search_path TO primmo set client_min_messages = WARNING security DEFINER STRICT;
COMMENT ON FUNCTION extraire_periode_from_date IS 'HELPER FUNCTION. Renvoila valeur textuelle d''une periode locative ( YYYY_MM ) à partir d''une date.';
select extraire_periode_from_date( '2024-05-14' );

