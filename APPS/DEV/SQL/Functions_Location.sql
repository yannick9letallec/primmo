/* FONCTIONS COLOCATAIRES */
/*
 * 		lister_locataires
 * 		lister_locataires_presents
 * 		lister_locataires_anciens
 * 		lister_demande_conge_active
 * 		enregistrer_demande_conge
 * 		locataire_existe
 * 		verbose_duration_bail
 * 		date_fin_bail
 * 		nb_locataires_present - ! - POLYPORPHE
 * 		total_loyer_payes_hc_a_date
 * 		total_provisions_payees_a_date
 * 		locataire_lire_basique_info
 * 		bilan_occupation
 * 		calcul_provisions_payees
 * 		location_ajouter_tiers
 * 		location_ajouter
 * 		location_obtenir_bien
 * 		regularisation_calcluer_TEOM
 * 		location_calculer_etat_impaye
 * 		location_loyers_sont_a_jour
 * 		location_rapport_etat_des_loyers
 * 		location_obtenir_cautions_a_restituer 
 */

SET search_path TO primmo;

DROP FUNCTION IF EXISTS lister_locataires( int, text, text, text, text, text ) RESTRICT;
CREATE OR REPLACE FUNCTION lister_locataires ( id_bien int ) 
RETURNS table( id int, nom TEXT, prenom TEXT, debut_bail text, fin_bail text, label_actif text ) 
SET search_path TO primmo SECURITY DEFINER STRICT
BEGIN ATOMIC 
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
END;
select lister_locataires( 1 );


DROP FUNCTION IF EXISTS lister_locataires_presents( int ) RESTRICT;
CREATE OR REPLACE FUNCTION lister_locataires_presents ( id_bien int DEFAULT 0 )
RETURNS setof type_locataire_info AS 
$$
declare
	w text = '';
BEGIN
	raise notice 'FONCTION : lister_locataires_presents';

	if id_bien <> 0 then
		w = format( ' and b.id = %s', id_bien );
	end if;

	return query execute format( 'select 
		l.id as id_location, 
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
$$ LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER STRICT;
--select lister_locataires_presents( );


DROP FUNCTION IF EXISTS lister_locataires_anciens( int ) RESTRICT;
CREATE OR REPLACE FUNCTION lister_locataires_anciens ( id_bien int ) RETURNS table( id int, nom TEXT, prenom TEXT, debut_bail date, fin_bail date, label_actif text ) 
SET search_path TO primmo SECURITY DEFINER STRICT
BEGIN ATOMIC 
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
end;
-- SELECT * from lister_locataires_anciens( 4 );


DROP FUNCTION IF EXISTS lister_demande_conge_active(  ) RESTRICT;
CREATE OR REPLACE FUNCTION lister_demande_conge_active () RETURNS table( 
	location_id int, label_bien text, label_actif text, nom TEXT, prenom TEXT, fin_bail date, delai_j int )  
SET search_path TO primmo SECURITY DEFINER STRICT
BEGIN ATOMIC 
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

END;
--SELECT * from lister_demande_conge_active( );


DROP FUNCTION IF EXISTS enregistrer_demande_conge( int, text ) RESTRICT;
CREATE OR REPLACE FUNCTION enregistrer_demande_conge ( id_locataire int, date_conge text ) RETURNS void 
SET search_path TO primmo SECURITY DEFINER STRICT
BEGIN ATOMIC 
	-- TODO : gérer la location - cas ou un locataire change de location. Jamais au 1/07/2025
	UPDATE location
	SET periode_occupation = daterange( lower(periode_occupation), date_conge::date )
	WHERE fk_personas = id_locataire;
END;
--SELECT * from enregistrer_demande_conge( 3, '2025-07-30' );


DROP FUNCTION IF EXISTS annuler_demande_conge( int ) RESTRICT;
CREATE OR REPLACE FUNCTION annuler_demande_conge ( id_loc int ) RETURNS void 
SET search_path TO primmo SECURITY DEFINER STRICT
BEGIN ATOMIC
	UPDATE location
	SET periode_occupation = daterange( lower( periode_occupation ), NULL )
	WHERE id = id_loc;
END;
--SELECT * from annuler_demande_conge(  );


DROP FUNCTION IF EXISTS locataire_existe ( int ) RESTRICT;
CREATE OR REPLACE FUNCTION locataire_existe ( id_locataire int )
RETURNS boolean  
AS 
$$
	declare 
		id_loc int;
	BEGIN
		raise notice 'FONCTION : locataire_existe';
		id_loc = ( select id from location where id = id_locataire );

		if id_loc is not null then
			return true;
		else
			return false;
		end if;
 end
$$ LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER STRICT;


DROP FUNCTION IF EXISTS verbose_duration_bail;
CREATE OR REPLACE FUNCTION verbose_duration_bail( location_id integer )
RETURNS text AS
$$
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

		--select upper( periode_occupation ) - lower( periode_occupation )as duration from locataire;

   return prefix || msg;
 end
$$ LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER STRICT;


DROP FUNCTION IF EXISTS date_fin_bail;
CREATE OR REPLACE FUNCTION date_fin_bail( location_id integer ) RETURNS date 
SET search_path TO primmo SECURITY DEFINER STRICT
BEGIN ATOMIC 
   select upper( periode_occupation ) from location where id = location_id;
end;
SELECT date_fin_bail( 10 ) IS NOT null;


-- retourne le nombre de locataires en cours ... GLOBAL
DROP FUNCTION IF EXISTS nb_locataires_present( date );
CREATE OR REPLACE FUNCTION nb_locataires_present( d date default current_date ) RETURNS integer 
SET search_path TO primmo SECURITY definer volatile
BEGIN ATOMIC 
	select 
		case when count(*) = 0 then
			1
		else 
			count( id )
		end 
	from location 
	where d::date <@ periode_occupation::daterange;
END;
SELECT nb_locataires_present( '2025-01-01'::date );


-- retourne le nombre de locataires en cours ... Pour un bien donné
DROP FUNCTION IF EXISTS nb_locataires_present( int, date );
CREATE OR REPLACE FUNCTION nb_locataires_present( id_bien int, d date default current_date ) RETURNS integer 
SET search_path TO primmo SECURITY definer volatile
BEGIN ATOMIC 
	select 
		case when count(*) = 0 then
			null
		else 
			count( l.id )
		end 
	from location l 
	inner join actif a on a.id = l.fk_actif  
	where 
		d::date <@ periode_occupation::daterange
	and
		a.fk_bien = id_bien;
END;
SELECT nb_locataires_present( 4, current_date );



DROP FUNCTION IF EXISTS total_loyer_payes_hc_a_date;
CREATE OR REPLACE FUNCTION total_loyer_payes_hc_a_date ( location_id integer )
RETURNS numeric AS
$$
 declare
  date_debut_calcul date;
  date_fin_calcul date;
  date_fin_bail date;
  m numeric;
 BEGIN
	 raise notice 'FONCTION : calcul du total des loyer hc payésà date';

	select upper( periode_occupation ) into date_fin_calcul from location where id = location_id;

	if date_fin_calcul is null then
		 date_fin_calcul = current_date;
	end if;

	select loyer_hc * ( extract( years from age (date_fin_calcul, lower( periode_occupation )  ) ) * 12 )
	    +
    ( loyer_hc * extract( month from age ( date_fin_calcul, lower( periode_occupation )  ) ) )
    	+
    ( ( loyer_hc / 30.5 ) * extract( day from age( date_fin_calcul, lower( periode_occupation )  ) ) )
		into m
	from location  
	where id = location_id;

   return m;
 end
$$ LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER STRICT;


DROP FUNCTION IF EXISTS total_provisions_payees_a_date;
CREATE OR REPLACE FUNCTION total_provisions_payees_a_date ( location_id integer )
RETURNS numeric AS
$$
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

	select loyer_charges * ( extract( years from age (date_fin_calcul, lower( periode_occupation )  ) ) * 12 )
	    +
    ( loyer_charges * extract( month from age ( date_fin_calcul, lower( periode_occupation )  ) ) )
    	+
    ( ( loyer_charges / 30.5 ) * extract( day from age( date_fin_calcul, lower( periode_occupation )  ) ) )
		into m
	from location  
	where id = location_id;

   return m;
 end
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER STRICT;


DROP FUNCTION IF EXISTS locataire_lire_basique_info( int );
CREATE OR REPLACE FUNCTION locataire_lire_basique_info( id_location int ) 
RETURNS table( id_personas integer, lieu TEXT, nom TEXT, prenom TEXT, id_actif int, date_entree date, label_actif TEXT, total_provisions_reglees NUMERIC, nb_regul int ) 
SET search_path TO primmo SECURITY DEFINER STRICT
BEGIN ATOMIC 
		SELECT
			p.id as id_personas,
			b.label as lieu,
			nom,
			prenom, 
			fk_actif as id_actif,
			lower( periode_occupation ) as date_entree,
			a.label as label_,
			total_provisions_payees_a_date( id_location )::numeric( 10, 2 ) as total_provisions_reglees,
			( select count( id ) from  regularisation where fk_location = id_location ) as nb_regul -- avoid the aggregate constraint ( group by all projected columns )
		from location l
		inner join actif a on a.id = l.fk_actif
		inner join personas p on p.id = l.fk_personas
		inner join bien b on b.id = a.fk_bien  
		where l.id = id_location;
end;
-- select * from locataire_lire_basique_info( 27 )

DROP FUNCTION IF EXISTS bilan_occupation( integer );
CREATE OR REPLACE FUNCTION bilan_occupation( location_id integer )
RETURNS SETOF record AS 
$$
 declare
  n int = 1;
  id_bien int;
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

	if not locataire_existe(location_id ) then
		raise exception 'Aucun locataire trouvé avec l''id fourni : %.', location_id;
	end if;

	id_bien = ( select location_obtenir_bien( location_id ) );

	effectif_max = ( select count( id ) from actif a where fk_bien = 1 );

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

			if( nb_locataires_present( id_bien, d_current ) = effectif ) then 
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
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER STRICT;
-- SELECT bilan_occupation( 18 );


DROP FUNCTION IF EXISTS calcul_provisions_payees( integer, date );
CREATE OR REPLACE FUNCTION calcul_provisions_payees ( location_id integer, date_nouvelle_regul date DEFAULT now() )
RETURNS numeric AS
$$
 /*  
  * On cherche les dates limites, les bornes de la période à calculer.... RECHERCHE DE BORNES
  *  ANALYSE DES CAS :
  * 	date_debut =
  * 		régul absente  : date_debut_bail
  * 		regul presente : date_dernière_regul
  * 	date_fin =
  * 		date_nouvelle_regul : si nouvelle régul et bail en cours
  * 		date_fin_bail 		: si nouvelle régul et bail terminé 
  */
 declare
  date_debut_calcul date;
  date_fin_calcul date;
  date_fin_bail date;
  m numeric( 10,2 );
 BEGIN
	 raise notice 'FONCTION : calcul charges provisionnées';
 
	 date_fin_bail = date_fin_bail( location_id );
	
	 IF regularisation_est_presente( location_id ) THEN
	 	raise notice 'Régularisation présente : date debut = dernière date de regul';
		date_debut_calcul = regularisation_obtenir_derniere_date( location_id ) + 1;
	 ELSE
	 	raise notice 'Régularisation absente : date debut = date début de bail du (co)locataire';
	 	date_debut_calcul = ( select lower( periode_occupation ) from location where id = location_id );
	 END IF;

	
	IF date_fin_bail IS NULL THEN
		raise notice 'Bail en cours : date fin = date nouvelle regul ( default to now() )';
		date_fin_calcul = date_nouvelle_regul;
 	ELSE
 		raise notice 'Bail terminé : ';
		date_fin_calcul = date_fin_bail;
	 END IF;
     	
 	raise notice 'date debut calcul : %, date fin calcul : %', date_debut_calcul, date_fin_calcul;
 	raise notice '%', pg_typeof( date_debut_calcul );


 	-- calcul effectif des provisions réglées par un locataire pour une location donnée.
	EXECUTE format( 'select loyer_charges * ( extract( years from age ( %1$L, %2$L ) ) * 12 )
		    +
	    ( loyer_charges * extract( month from age ( %1$L, %2$L ) ) )
	    	+
	    ( ( loyer_charges / 30.5 ) * extract( day from age( %1$L, %2$L ) ) ) 
		from location  
		where id = %s', 
	date_fin_calcul, date_debut_calcul, location_id )
	into m;
       
   return m;
 end
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER STRICT;
select calcul_provisions_payees( 10 );


DROP procedure IF EXISTS assurance_habitation_generer_relance ( integer ) CASCADE;
CREATE OR REPLACE procedure assurance_habitation_generer_relance( location_id integer default 0 ) 
AS $$
 	declare
		msg text;
	begin
		raise notice 'FONCTION : calcul assurance_habitation_generer_relance provisionnées';
		msg=( select assurance_attestaion_generer_corp_email( location_id ) );

		insert into assurance_resp_civ_relance ( fk_location, email_corps ) values ( location_id, msg );
	end
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER;
COMMENT ON procedure assurance_habitation_generer_relance IS 'FUNCTION. Gère l''émission d''une relance d''attestation d''assurance habitation, si besoin. ( Défault, périmée, alerte )';


DROP function IF EXISTS location_ajouter ( location_small ) CASCADE;
CREATE OR REPLACE function location_ajouter ( l location_small ) returns int 
SET search_path TO primmo,public security DEFINER STRICT
BEGIN ATOMIC 
		-- type can't expand to to the datarenga -- composite system type in composite user type ... Manual work is required
		-- TODO : LIP : on neat trick suggested by ChatGPT, is to convert the type to jsonb, modify the daterange inside, then convert it back...
		insert into location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, loyer_charges, caution_nb_versement_initial, note ) values 
		( l.id_personas, l.id_actif, l.id_resa, l.type_bail, daterange( l.date_debut_bail, null ), l.loyer_hc, l.caution, l.charges, l.caution_n_fois, l.note ) returning id;

end;
COMMENT ON FUNCTION location_ajouter IS 'FUNCTION. Permet d''ajouter une location.';


DROP FUNCTION IF EXISTS location_ajouter_tiers ( integer, personas_small ) CASCADE;
CREATE OR REPLACE FUNCTION location_ajouter_tiers( id_loc integer, p personas_small ) 
RETURNS int AS $$
 	declare
		id_pers int;
	begin
		raise notice 'FONCTION : location_ajouter_tiers';

		id_pers=( select personas_ajouter( p ) );
		insert into location_tiers  ( fk_location, fk_personas ) values ( id_loc, id_pers ) returning id;
	end
$$ LANGUAGE plpgsql SET search_path TO primmo,public security DEFINER STRICT;
COMMENT ON FUNCTION location_ajouter_tiers IS 'FUNCTION. Permet d''ajouter un tiers à une location ... garant ... ( tout profil hors locataire ).';



DROP FUNCTION IF EXISTS assurance_attestaion_generer_corp_email ( integer ) CASCADE;
CREATE OR REPLACE FUNCTION assurance_attestaion_generer_corp_email( location_id integer default 0 )
RETURNS text AS
$$
 declare
	assurance_type_relance char;
	assurance_relance_tpl text;
	assurance_relance_fmt text;
	bailleur_denomination text;
	actif_id int;
	actif_adresse text;
	locataire_denomination text;
	assurance_emetteur text = '';
	date_emission text = '';
	date_expiration text = '';
	statut_text text;
 begin
	raise notice 'FONCTION : assurance_attestaion_generer_corp_email';
	-- 0 - on recupere le type de relance à effectuer
	assurance_type_relance = ( select type_relance from assurance_habitation_situation() where loc_id = location_id );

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

	select assurance_relance_tpl 
	into
		assurance_relance_tpl
	from document.document_gabarit
	where label = 'assurance_relance_tpl ';

	select  
		concat_ws( ' ', denomination, nom, prenom ),
		a.id,
		a.adresse
	into 
		locataire_denomination, 
		actif_id,
		actif_adresse 
	from location l		
	inner join personas p on l.fk_personas = p.id
	inner join actif a on l.fk_actif = a.id
	where l.id = location_id;
	
	bailleur_denomination = ( select get_infos_bailleur( 'denomination_sociale', actif_id ) );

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
		assurance_resp_civ
	where fk_location = location_id;

	assurance_relance_fmt = ( select assurance_attestation_email_remplir( 
		assurance_relance_tpl, bailleur_denomination, locataire_denomination, actif_adresse, 
		coalesce( assurance_emetteur, '' ), coalesce( date_emission, '' ), coalesce( date_expiration, '' ), 
		'TMP STATUT TEXT' ) ); 

	raise notice 'Assurance Email TPL: %', assurance_relance_tpl;
	raise notice '	locataire_denomination : %. assurance_emetteur : %. date_emisison : %.', locataire_denomination , assurance_emetteur, date_emission;
 	return assurance_relance_fmt;
end
$$ LANGUAGE plpgsql SET search_path TO primmo,public security definer volatile;
COMMENT ON FUNCTION assurance_attestaion_generer_corp_email IS 'FUNCTION. Attestation Assurance Resp. Civile. Cette fonction génère l''email de relance en cas de defaut / alerte / péremption. Elle gère aussi le template à utiliser.';
-- select assurance_attestaion_generer_corp_email( 1 );

DROP FUNCTION IF EXISTS assurance_habitation_situation( ) RESTRICT;
CREATE OR REPLACE FUNCTION assurance_habitation_situation( ) RETURNS table( 
	loc_id int, denomination text, nom TEXT, statut text, nb_jours_restant int, id_assurance int, statut_relance text, info_location text, type_relance type_assurance_relance ) 
language sql SET search_path TO primmo SECURITY definer volatile
 begin atomic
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
			l.id,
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
									E'\t [ OK ] Expir dans ' || age( c.periode, current_date ) || ' jour(s)' 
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
			CASE 
				when c.periode is not null then
					 c.periode - current_date
				else 
					null
			end as nb_jours_restant,
			CASE 	
				when c.id is not null then
					c.id
				else
					rt.id
			end as id_assurance,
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
		order by nb_jours_restant, statut;

end;
COMMENT ON FUNCTION assurance_habitation_situation IS 'FUNCTION. Par défault filtre sur les locataires présents, et les actifs assurables, Renvoi la situation en regard de l''assurance habitaiton ( multirisque ).';
-- select * from assurance_habitation_situation() order by nb_jours_restant;

DROP FUNCTION IF EXISTS location_obtenir_bien( integer ) CASCADE;
CREATE OR REPLACE FUNCTION location_obtenir_bien( id_loc integer ) RETURNS int
SET search_path TO primmo,public security DEFINER STRICT
BEGIN ATOMIC 
	select b.id
	from location l 
	inner join actif a on a.id = l.fk_actif
	inner join bien b on b.id = a.fk_bien
	where l.id = id_loc;
END;
COMMENT ON FUNCTION location_obtenir_bien IS 'FUNCTION. Permet d''obtenir le bien associé à une location ).';

/*
DROP FUNCTION IF EXISTS location_loyers_sont_a_jour ( integer ) CASCADE;
CREATE OR REPLACE FUNCTION location_loyers_sont_a_jour ( id_location integer ) RETURNS boolean as
$$
declare
	sont_loyer_a_jour boolean;
	date_debut_bail date;
	date_fin_bail date;
	work_date date;
	end_date date;
	v_periode text;
	v_periode_initiale text;
	v_montant_percu numeric( 10, 2 ); 
	v_loyer_total numeric( 10, 2 );
	v_prorata numeric( 10, 2 );
BEGIN 
	raise notice 'FONCTION : location_loyers_sont_a_jour';

	select lower( periode_occupation ), upper( periode_occupation ), loyer_complet
	into date_debut_bail, date_fin_bail, v_loyer_total
	from location l 
	where l.id = id_location;

	raise notice 'id_location : %, date_debut_bail : %, , date_fin_bail : %, , v_loyer_total : %.', id_location, date_debut_bail, date_fin_bail, v_loyer_total;

	if date_fin_bail is null then
		end_date = date_add( current_date, interval '- 1 month' );
	else 
		end_date = date_fin_bail;
	end if;

	for v_montant_percu, v_periode in ( 
		select montant_percu, periode
		from loyers_percus where fk_location = id_location order by periode ) 
	loop
	
-- on compare au montant attendu
			-- si ok next
			-- sinon return false
		-- si debut de bail :
		v_periode_initiale = ( select to_char( date_debut_bail, 'YYYY_MM' ) );

		raise notice 'v_montant_percu : %, v_periode : %, v_periode_initiale : %.', v_montant_percu, v_periode, v_periode_initiale;

		if v_periode = v_periode_initiale then	
			raise notice 'CAS PERIODE INITIALE : MOIS D''ENTREE';

			v_prorata = ( select calculer_prorata( date_debut_bail, v_loyer_total ) );

			if v_prorata <> v_montant_percu then
				return false;
			end if;
		end if; 

		work_date = date_add( work_date, interval '1 month' );
		exit when work_date < end_date;
	end loop;

	if not found then
		return false;
	end if;

	return true;
end
$$ language plpgsql SET search_path TO primmo security DEFINER strict;
COMMENT ON FUNCTION location_loyers_sont_a_jour IS 'FUNCTION. Permet de savoir si, pour une location donnée, les paiements de loyers sont à jour ).';
select location_loyers_sont_a_jour( 2 );


DROP FUNCTION IF EXISTS location_rapport_etat_des_loyers () CASCADE;
CREATE OR REPLACE FUNCTION location_rapport_etat_des_loyers ()
RETURNS table( id_location int, intitule text, label_bien text, label_actif text, est_bail_termine boolean, sont_loyers_a_jour boolean ) as
$$
declare
BEGIN 
	raise notice 'FONCTION : location_rapport_etat_des_loyers';
	-- pour toutes locations :
		-- chercher : location_loyers_sont_a_jour : returns boolean
			-- OK : next
			-- KO ( IMPAYE ): 
				-- la date du dernier paiement
				-- IMPAYE matérialisé ?
				-- montant impayé en cours
				-- nb imayés
	
	
	for id_location, intitule, label_bien, label_actif, est_bail_termine in ( 
		select 
			l.id, 
			concat_ws( ' ', p.denomination, p.nom, p.prenom ), 	
			a.label, 
			b.label,
			case when upper( periode_occupation ) is not null then 
				true
			else
				false
			end as bail_termine
		from location l 
		inner join personas p on  p.id = l.fk_personas 
		inner join actif a on a.id = l.fk_actif 
		inner join bien b on b.id = a.fk_bien 
		order by 
			bail_termine , lower( periode_occupation ) asc
	) loop	
		raise notice 'id_location : %, intitule : %, label_bien : %, label_actif : %, est_bail_termine : %', id_location, intitule, label_bien, label_actif, est_bail_termine;

		sont_loyers_a_jour = ( select location_loyers_sont_a_jour( id_location ) );
		
		if not sont_loyers_a_jour then
			raise notice 'LOYERS NON A JOUR. MAJ ...';

			if id_location = 33 then
				-- Johny DUBIEN
				perform location_regulariser_loyer( id_location, jsonb_pretty( jsonb_build_object ( 'historique_impaye', jsonb_build_array( 
						jsonb_build_object( 'periode', '2026_7', 'montant_percu', 0 ), 
						jsonb_build_object( 'periode', '2026_7', 'montant_percu', 280 ) 
					) ))::jsonb
				);

			elsif id_location = 58 then
			-- Abdallah ATTOUMANE
				perform location_regulariser_loyer( id_location, jsonb_pretty( jsonb_build_object ( 'historique_impaye', jsonb_build_array( 
						jsonb_build_object( 'periode', '2026_7', 'montant_percu', 0 ), 
						jsonb_build_object( 'periode', '2026_8', 'montant_percu', 700 ) 
					) ))::jsonb 
				);

			else
	
				perform location_regulariser_loyer( id_location );
		
			end if;
		end if;

		raise notice E'--------------------------------------------------------------- \n --------------------------------------------------------------- \n ---------------------------------------------------------------';
		return next;
	end loop;
end
$$ language plpgsql SET search_path TO primmo security DEFINER strict;
COMMENT ON FUNCTION location_rapport_etat_des_loyers IS 'FUNCTION. Permet de savoir si, pour l''ensemble des locations, si les paiements de loyers sont à jour ).';
select * from location_rapport_etat_des_loyers();
 select location_loyers_sont_a_jour( 20 );

*/

select jsonb_pretty( jsonb_build_object ( 'historique_impaye', jsonb_build_array( 
		jsonb_build_object( 'periode', '2026_7', 'montant_percu', 0 ), 
		jsonb_build_object( 'periode', '2026_7', 'montant_percu', 280 ) 
	) 
));


DROP FUNCTION IF EXISTS location_calculer_etat_impaye ( integer ) CASCADE;
CREATE OR REPLACE FUNCTION location_calculer_etat_impaye ( id_location integer ) RETURNS boolean as
$$
declare 
	date_debut_bail date;
	date_fin_bail date;
BEGIN 
	select lower( periode_occupation ), upper( periode_occupation )
	into date_debut_bail, date_fin_bail
	from location l 
	where l.id = id_location;

	
end
$$ language plpgsql SET search_path TO primmo,public security DEFINER strict;
COMMENT ON FUNCTION location_calculer_etat_impaye IS 'FUNCTION. Permet d''obtenir le bien associé à une location ).';



DROP FUNCTION IF EXISTS location_obtenir_cautions_a_restituer ( int ) CASCADE;
CREATE OR REPLACE FUNCTION location_obtenir_cautions_a_restituer ( p_delay int default 4 ) 
RETURNS table( location_id int, locataire text, occupation daterange, preavis_court boolean, date_rcp_conge date, caution_date_rbst_max text ) as
$$
BEGIN 
	return query select 
		l.id,
		concat_ws( ' ', p.denomination, p.nom, p.prenom ),
		l.periode_occupation,
		l.est_preavis_court,
		l.date_rcp_dde_conge,
		case when l.est_preavis_court then
			case when current_date > ( upper( l.periode_occupation ) + interval '1 month' )::date then
				U&'\26A0' || ' ' || ( upper( l.periode_occupation ) + interval '1 month' )::date::text
			else
				( upper( l.periode_occupation ) + interval '1 month' )::date::text
			end
		else
			case when current_date > ( upper( l.periode_occupation ) + interval '2 month' )::date then
				U&'\26A0' || ' ' || ( upper( l.periode_occupation ) + interval '2 month' )::date::text
			else
				( upper( l.periode_occupation ) + interval '2 month' )::date::text
			end
		end as "Date limite de rbst de la caution"
	from location as l
	inner join personas as p on p.id = l.fk_personas 
	where l.est_caution_restituee = false 
	and 
		upper( l.periode_occupation ) + make_interval( months => p_delay ) >= current_date
	order by upper( l.periode_occupation );
 
end
$$ language plpgsql SET search_path TO primmo,public security DEFINER strict;
COMMENT ON FUNCTION location_obtenir_cautions_a_restituer IS 'FUNCTION. Permet d''obtenir la liste des cautions à restituer.';
select * from location_obtenir_cautions_a_restituer();



\q
				case 
					when ( count( fk_location ) = 1 ) then
					when ( count( fk_location ) > 1 ) then
						max( upper( periode_assuree ) )::date
				end as periode

---------------------
---------------------
---------------------
select * from assurance_attestaion_generer_corp_email( 23 );

call assurance_habitation_generer_relance( 23 );
SELECT * FROM assurance_resp_civ_relance  WHERE fk_location = 18;

select * from assurance_habitation_situation( ) order by loc_id;
select type_relance from assurance_habitation_situation( ) WHERE loc_id = 23;

select concat( nom, ' | ', statut, ' | ', statut_relance, ' | ', type_relance, ':', loc_id ) from ${SCHEMA}.assurance_habitation_situation() where statut ~ '^KO'


TABLE location;
TABLE actif;
table assurance_resp_civ order by fk_location; 
table assurance_resp_civ_relance order by fk_location; 

update assurance_resp_civ set periode_assuree = daterange( '2024-05-29'::date, '2025-05-29'::date ) where fk_location = 9;

delete from  assurance_resp_civ where id > 16;
delete from  assurance_resp_civ_relance;



select 
	distinct ( fk_location, max( id ), periode_assuree)
from assurance_resp_civ
group by fk_location, periode_assuree 
order by ( fk_location, max( id ) );


select concat ( max( periode_assuree ) ) from assurance_resp_civ;

select 
	max( id ),
	fk_location,
	count( fk_location ),
	case 
		when ( count( fk_location ) = 1 ) then
			concat( max( upper( periode_assuree ) ) )
		when ( count( fk_location ) > 1 ) then
			concat( max( upper( periode_assuree ) ) )
	end
from assurance_resp_civ
group by grouping sets( fk_location )
order by fk_location;





TRUNCATE TABLE quittance RESTART IDENTITY;
SELECT quittance_generer( 1 );
SELECT quittance_statut_from_gum();

TABLE quittance;

DELETE FROM quittance WHERE id > 7 AND fk_location = 5;

select nb_locataires_present();

 select date_fin_bail ( 10 );
