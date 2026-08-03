/* FONCTIONS COLOCATAIRES */
/*
 * LISTE :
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
 * 		quittance_generer
 * 		quittance_remplir
 * 		quittance_statut_from_gum
 * 		location_ajouter_tiers
 * 		location_ajouter
 * 		location_obtenir_bien
 * 		regularisation_calcluer_TEOM
 */

DROP FUNCTION IF EXISTS primmo.lister_locataires( int, text, text, text, text, text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo.lister_locataires ( id_bien int ) 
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
select primmo.lister_locataires( 1 );


DROP FUNCTION IF EXISTS primmo.lister_locataires_presents( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo.lister_locataires_presents ( id_bien int DEFAULT 0 )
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
--select primmo.lister_locataires_presents( );


DROP FUNCTION IF EXISTS primmo.lister_locataires_anciens( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo.lister_locataires_anciens ( id_bien int ) RETURNS table( id int, nom TEXT, prenom TEXT, debut_bail date, fin_bail date, label_actif text ) 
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
-- SELECT * from primmo.lister_locataires_anciens( 4 );


DROP FUNCTION IF EXISTS primmo.lister_demande_conge_active(  ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo.lister_demande_conge_active () RETURNS table( 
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
--SELECT * from primmo.lister_demande_conge_active( );


DROP FUNCTION IF EXISTS primmo.enregistrer_demande_conge( int, text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo.enregistrer_demande_conge ( id_locataire int, date_conge text ) RETURNS void 
SET search_path TO primmo SECURITY DEFINER STRICT
BEGIN ATOMIC 
	-- TODO : gérer la location - cas ou un locataire change de location. Jamais au 1/07/2025
	UPDATE location
	SET periode_occupation = daterange( lower(periode_occupation), date_conge::date )
	WHERE fk_personas = id_locataire;
END;
--SELECT * from primmo.enregistrer_demande_conge( 3, '2025-07-30' );


DROP FUNCTION IF EXISTS primmo.annuler_demande_conge( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo.annuler_demande_conge ( id_loc int ) RETURNS void 
SET search_path TO primmo SECURITY DEFINER STRICT
BEGIN ATOMIC
	UPDATE location
	SET periode_occupation = daterange( lower( periode_occupation ), NULL )
	WHERE id = id_loc;
END;
--SELECT * from primmo.annuler_demande_conge(  );


DROP FUNCTION IF EXISTS primmo.locataire_existe ( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo.locataire_existe ( id_locataire int )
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


DROP FUNCTION IF EXISTS primmo.verbose_duration_bail;
CREATE OR REPLACE FUNCTION primmo.verbose_duration_bail( location_id integer )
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

		--select upper( periode_occupation ) - lower( periode_occupation )as duration from primmo.locataire;

   return prefix || msg;
 end
$$ LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER STRICT;


DROP FUNCTION IF EXISTS primmo.date_fin_bail;
CREATE OR REPLACE FUNCTION primmo.date_fin_bail( location_id integer ) RETURNS date 
SET search_path TO primmo SECURITY DEFINER STRICT
BEGIN ATOMIC 
   select upper( periode_occupation ) from location where id = location_id;
end;
SELECT date_fin_bail( 10 ) IS NOT null;


-- retourne le nombre de locataires en cours ... GLOBAL
DROP FUNCTION IF EXISTS primmo.nb_locataires_present( date );
CREATE OR REPLACE FUNCTION primmo.nb_locataires_present( d date default current_date ) RETURNS integer 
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
DROP FUNCTION IF EXISTS primmo.nb_locataires_present( int, date );
CREATE OR REPLACE FUNCTION primmo.nb_locataires_present( id_bien int, d date default current_date ) RETURNS integer 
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



DROP FUNCTION IF EXISTS primmo.total_loyer_payes_hc_a_date;
CREATE OR REPLACE FUNCTION primmo.total_loyer_payes_hc_a_date ( location_id integer )
RETURNS numeric AS
$$
 declare
  date_debut_calcul date;
  date_fin_calcul date;
  date_fin_bail date;
  m numeric;
 BEGIN
	 raise notice 'FONCTION : calcul du total des loyer hc payésà date';

	select upper( periode_occupation ) into date_fin_calcul from primmo.location where id = location_id;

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
$$ LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER STRICT;


DROP FUNCTION IF EXISTS primmo.total_provisions_payees_a_date;
CREATE OR REPLACE FUNCTION primmo.total_provisions_payees_a_date ( location_id integer )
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
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER STRICT;


DROP FUNCTION IF EXISTS primmo.locataire_lire_basique_info( int );
CREATE OR REPLACE FUNCTION primmo.locataire_lire_basique_info( id_location int ) 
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
			primmo.total_provisions_payees_a_date( id_location )::numeric( 10, 2 ) as total_provisions_reglees,
			( select count( id ) from  primmo.regularisation where fk_location = id_location ) as nb_regul -- avoid the aggregate constraint ( group by all projected columns )
		from location l
		inner join actif a on a.id = l.fk_actif
		inner join personas p on p.id = l.fk_personas
		inner join bien b on b.id = a.fk_bien  
		where l.id = id_location;
end;
-- select * from primmo.locataire_lire_basique_info( 27 )

DROP FUNCTION IF EXISTS primmo.bilan_occupation( integer );
CREATE OR REPLACE FUNCTION primmo.bilan_occupation( location_id integer )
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


DROP FUNCTION IF EXISTS primmo.calcul_provisions_payees( integer, date );
CREATE OR REPLACE FUNCTION primmo.calcul_provisions_payees ( location_id integer, date_nouvelle_regul date DEFAULT now() )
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
	EXECUTE format( 'select provision_charge_mensuelle * ( extract( years from age ( %1$L, %2$L ) ) * 12 )
		    +
	    ( provision_charge_mensuelle * extract( month from age ( %1$L, %2$L ) ) )
	    	+
	    ( ( provision_charge_mensuelle / 30.5 ) * extract( day from age( %1$L, %2$L ) ) ) 
		from location  
		where id = %s', 
	date_fin_calcul, date_debut_calcul, location_id )
	into m;
       
   return m;
 end
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER STRICT;
select primmo.calcul_provisions_payees( 10 );


/*
 * l'algo choisi présuppose qu'il n'y a pas d'impayé. Donc, pour tout mois écoulé, une quittance est fournissable.
 * Ce qui est simpliste / Utilisation du Rasoir D'Ockham.
 * 
 * TODO : Prorata et debut de bail le 01 du mois ... 
 */
DROP FUNCTION IF EXISTS primmo.quittance_generer( integer ) CASCADE;
CREATE OR REPLACE FUNCTION primmo.quittance_generer( location_id integer )
RETURNS void AS
$$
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
		raise exception 'Aucune location trouvée avec l''id : %.', location_id;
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
		config ->> 'quittance_tpl'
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

		-- pour créer la 1ere quittance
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
		-- quittance_nom_fichier = 'quittance_loc_id_' || location_id || locataire_nom_prenom ||quittance_periode || '.pdf';
		quittance_nom_fichier = 'PRIMMO_' || locataire_nom_prenom ||quittance_periode || '.pdf';

		quittance_fmt = ( select quittance_remplir( 
					quittance_fmt, bailleur_denomination, adresse_bailleur, locataire_denomination, adresse_locataire, 
					date_debut_premiere_quittance::text, date_fin_premiere_quittance::text,	date_paiement_quittance::text, date_emission_quittance::text, lieux_quittance, 
					prorata_loyer_hc::text, prorata_provision_charges::text, prorata_loyer_total::text, montant_total_lettre, quittance_periode ) 
		);

		raise notice 'Quittance TPL >> %', quittance_fmt;

		insert into quittance ( fk_location, ts_date_emission, periode_couverte, contenu, nom_fichier ) values 
		( location_id, date_emission_quittance, quittance_periode, quittance_fmt, replace( quittance_nom_fichier, ' ', '_' ) );
	
		raise notice 'Quittance FMT >>  %', quittance_fmt;

	-- quittance trouvée
	else
		raise notice 'Dernière Quittance en date >>  %', date_derniere_quittance;

		--  and current_date >= date_derniere_quittance TO_CHAR( date_derniere_quittance, 'YYYY-MM') >= TO_CHAR( current_date, 'YYYY-MM') ) 
		if ( TO_CHAR( date_derniere_quittance, 'YYYY-MM') = TO_CHAR( current_date, 'YYYY-MM') ) then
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

			-- on primmo si on arrive sur la fin de bail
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
			quittance_nom_fichier = 'PRIMMO_' || locataire_nom_prenom ||quittance_periode || '.pdf';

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
$$ LANGUAGE plpgsql SET search_path TO primmo,public security DEFINER STRICT;
-- select primmo.quittance_generer( 1000 );
-- select concat( periode_couverte, '-01' )::date from quittance where fk_location = 47 order by id desc limit 1;
-- select TO_CHAR( '2026-04-01'::date, 'YYYY-MM'); 
-- select TO_CHAR( current_date, 'YYYY-MM'); 
-- select TO_CHAR( '2025-04-26'::date, 'YYYY-MM') = TO_CHAR( current_date, 'YYYY-MM');

DROP FUNCTION IF EXISTS primmo.quittance_statut_from_gum( ) CASCADE;
CREATE OR REPLACE FUNCTION primmo.quittance_statut_from_gum( ) RETURNS TABLE( statut TEXT )
SET search_path TO primmo,public security DEFINER STRICT
BEGIN ATOMIC 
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
		concat_ws (
			' ', 
			'> ', 
			l.nom, 
			l.prenom, 
			'.',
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
			':', 
			l.id
		)
	FROM loc l;
END;
COMMENT ON FUNCTION primmo.quittance_statut_from_gum IS 'FUNCTION. Renvoi un statut simple des quittances par locataire. Formattage spécialisé pour GUM CHOOSE ';
-- SELECT * FROM primmo.quittance_statut_from_gum( );

/*
DROP FUNCTION IF EXISTS primmo.quittance_statut_from_gum_2( ) CASCADE;
CREATE OR REPLACE FUNCTION primmo.quittance_statut_from_gum_2( ) RETURNS TABLE( location_id TEXT, nom text, prenom text, statut text )
SET search_path TO primmo,public security DEFINER STRICT
BEGIN ATOMIC 
		select 
			l.id,
			p.nom, 
			p.prenom,
			case 
				when count( q.id ) = 0 then
					'QUITTANCABLE ! Aucune Quittance trouvée'
			ELSE 
				CASE 
					WHEN quittance_periode_arret( l.id ) = max( q.periode_couverte ) THEN 
						concat( 'A jour. ', count( q.id ), ' Quittance(s)' )
					WHEN quittance_periode_arret( l.id ) > max( q.periode_couverte ) THEN
						concat( 'QUITTANCABLE !. ', count( q.id ), ' Quittance(s). Dernière ( ', max( q.periode_couverte ), ' )' )
					ELSE
						'Functionnal Error. Improvable Business Rule  Design'
					END 
			END
		from location l
		inner join personas p on l.fk_personas = p.id
		LEFT OUTER JOIN quittance q
		ON q.fk_location = l.id
		GROUP BY l.id, p.nom, p.prenom
		order by l.id;
end; 
SELECT * FROM primmo.quittance_statut_from_gum_2( );
*/


DROP FUNCTION IF EXISTS primmo.quittance_remplir( TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT ) CASCADE;
CREATE OR REPLACE FUNCTION primmo.quittance_remplir( INOUT quittance_fmt TEXT, bailleur_denomination TEXT, adresse_bailleur TEXT, locataire_denomination TEXT, adresse_locataire TEXT, date_debut_quittance TEXT, 
	date_fin_quittance TEXT, date_paiement_quittance TEXT, date_emission_quittance TEXT, lieux_quittance TEXT, 
	loyer_hc TEXT, provision_charges TEXT, montant_total TEXT, montant_total_lettre TEXT, periode_couverte TEXT )
RETURNS text AS $$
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
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER STRICT;


DROP procedure IF EXISTS primmo.assurance_habitation_generer_relance ( integer ) CASCADE;
CREATE OR REPLACE procedure primmo.assurance_habitation_generer_relance( location_id integer default 0 ) 
AS $$
 	declare
		msg text;
	begin
		msg=( select assurance_attestaion_generer_corp_email( location_id ) );

		insert into assurance_resp_civ_relance ( fk_location, email_corps ) values ( location_id, msg );
	end
$$ LANGUAGE plpgsql SET search_path TO primmo,public security DEFINER;
COMMENT ON FUNCTION primmo.quittance_statut_from_gum IS 'FUNCTION. Gère l''émission d''une relance d''attestation d''assurance habitation, si besoin. ( Défault, périmée, alerte )';


DROP function IF EXISTS primmo.location_ajouter ( location_small ) CASCADE;
CREATE OR REPLACE function primmo.location_ajouter ( l location_small ) returns int 
SET search_path TO primmo,public security DEFINER STRICT
BEGIN ATOMIC 
		-- type can't expand to to the datarenga -- composite system type in composite user type ... Manual work is required
		-- TODO : LIP : on neat trick suggested by ChatGPT, is to convert the type to jsonb, modify the daterange inside, then convert it back...
		insert into location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_mensuel_hc, montant_caution, provision_charge_mensuelle, caution_nb_versement, note ) values 
		( l.id_personas, l.id_actif, l.id_resa, l.type_bail, daterange( l.date_debut_bail, null ), l.loyer_hc, l.caution, l.charges, l.caution_n_fois, l.note ) returning id;

end;
COMMENT ON FUNCTION primmo.location_ajouter IS 'FUNCTION. Permet d''ajouter une location.';


DROP FUNCTION IF EXISTS primmo.location_ajouter_tiers ( integer, personas_small ) CASCADE;
CREATE OR REPLACE FUNCTION primmo.location_ajouter_tiers( id_loc integer, p personas_small ) 
RETURNS int AS $$
 	declare
		id_pers int;
	begin
		id_pers=( select personas_ajouter( p ) );
		insert into location_tiers  ( fk_location, fk_personas ) values ( id_loc, id_pers ) returning id;
	end
$$ LANGUAGE plpgsql SET search_path TO primmo,public security DEFINER STRICT;
COMMENT ON FUNCTION primmo.location_ajouter_tiers IS 'FUNCTION. Permet d''ajouter un tiers à une location ... garant ... ( tout profil hors locataire ).';



DROP FUNCTION IF EXISTS primmo.assurance_attestaion_generer_corp_email ( integer ) CASCADE;
CREATE OR REPLACE FUNCTION primmo.assurance_attestaion_generer_corp_email( location_id integer default 0 )
RETURNS text AS
$$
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
		config ->> assurance_relance_tpl,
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
		primmo.assurance_resp_civ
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
COMMENT ON FUNCTION primmo.quittance_statut_from_gum IS 'FUNCTION. Attestation Assurance Resp. Civile. Cette fonction génère l''email de relance en cas de defaut / alerte / péremption. Elle gère aussi le template à utiliser.';


DROP FUNCTION IF EXISTS primmo.assurance_habitation_situation( ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo.assurance_habitation_situation( ) RETURNS table( 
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
COMMENT ON FUNCTION primmo.assurance_habitation_situation IS 'FUNCTION. Par défault filtre sur les locataires présents, et les actifs assurables, Renvoi la situation en regard de l''assurance habitaiton ( multirisque ).';
select * from primmo.assurance_habitation_situation() order by nb_jours_restant;

DROP FUNCTION IF EXISTS primmo.location_obtenir_bien( integer ) CASCADE;
CREATE OR REPLACE FUNCTION primmo.location_obtenir_bien( id_loc integer ) RETURNS int
SET search_path TO primmo,public security DEFINER STRICT
BEGIN ATOMIC 
	select b.id
	from location l 
	inner join actif a on a.id = l.fk_actif
	inner join bien b on b.id = a.fk_bien
	where l.id = id_loc;
END;
COMMENT ON FUNCTION primmo.location_obtenir_bien IS 'FUNCTION. Permet d''obtenir le bien associé à une location ).';


\q
				case 
					when ( count( fk_location ) = 1 ) then
					when ( count( fk_location ) > 1 ) then
						max( upper( periode_assuree ) )::date
				end as periode

---------------------
---------------------
---------------------
select * from primmo.assurance_attestaion_generer_corp_email( 23 );

call primmo.assurance_habitation_generer_relance( 23 );
SELECT * FROM primmo.assurance_resp_civ_relance  WHERE fk_location = 18;

select * from primmo.assurance_habitation_situation( ) order by loc_id;
select type_relance from primmo.assurance_habitation_situation( ) WHERE loc_id = 23;

select concat( nom, ' | ', statut, ' | ', statut_relance, ' | ', type_relance, ':', loc_id ) from ${SCHEMA}.assurance_habitation_situation() where statut ~ '^KO'


TABLE primmo.location;
TABLE primmo.actif;
table primmo.assurance_resp_civ order by fk_location; 
table primmo.assurance_resp_civ_relance order by fk_location; 

update primmo.assurance_resp_civ set periode_assuree = daterange( '2024-05-29'::date, '2025-05-29'::date ) where fk_location = 9;

delete from  primmo.assurance_resp_civ where id > 16;
delete from  primmo.assurance_resp_civ_relance;



select 
	distinct ( fk_location, max( id ), periode_assuree)
from primmo.assurance_resp_civ
group by fk_location, periode_assuree 
order by ( fk_location, max( id ) );


select concat ( max( periode_assuree ) ) from primmo.assurance_resp_civ;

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
from primmo.assurance_resp_civ
group by grouping sets( fk_location )
order by fk_location;





TRUNCATE TABLE primmo.quittance RESTART IDENTITY;
SELECT primmo.quittance_generer( 1 );
SELECT primmo.quittance_statut_from_gum();

TABLE primmo.quittance;

DELETE FROM primmo.quittance WHERE id > 7 AND fk_location = 5;

select primmo.nb_locataires_present();

 select primmo.date_fin_bail ( 10 );
