/* FONCTIONS QUITTANCE :
 * 
 * 
 * 		quittance_generer
 * 		quittance_remplir
 * 		quittance_statut_from_gum
 * 		quittance_periode_arret
*/


/*
 * l'algo choisi présuppose qu'il n'y a pas d'impayé. Donc, pour tout mois écoulé, une quittance est fournissable.
 * Ce qui est simpliste / Utilisation du Rasoir D'Ockham.
 * 
 * TODO : Prorata et debut de bail le 01 du mois ... 
 */

SET search_path TO primmo;

DROP FUNCTION IF EXISTS quittance_generer( integer ) CASCADE;
CREATE OR REPLACE FUNCTION quittance_generer( p_id_location integer )
RETURNS void as
$$
#variable_conflict use_variable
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
	v_loyer_hc numeric( 10, 2 );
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
	quittance_periode periode_locative;
	quittance_nom_fichier text;
 BEGIN
	raise notice '[ FONCTION ] quittance_generer';
	
	if not locataire_existe( p_id_location ) then
		raise exception E'[ ERROR ] Aucune location trouvée avec l''id : %.', p_id_location;
	end if;

	date_derniere_quittance = ( select concat( periode_couverte, '-01' )::date from quittance where fk_location = p_id_location order by id desc limit 1 );
	
	raise notice E'[ DATA INIT ] v_loyer_hc, provision_charges, montant_total, locataire_denomination, locataire_nom_prenom, adresse_locataire';
	select loyer_hc, loyer_charges, loyer_complet, 
		concat( denomination, ' ', nom, ' ', prenom ),
		concat( '_', nom, '_', prenom, '_'), 
		a.adresse
		into v_loyer_hc, provision_charges, montant_total, locataire_denomination, locataire_nom_prenom, adresse_locataire
	from location l
	inner join actif a on l.fk_actif = a.id 
	inner join personas p on l.fk_personas = p.id 
	where l.id = p_id_location;
	
	raise notice E'[ DATA INIT ] quittance_tpl';
	select contenu into quittance_tpl from document_gabarit where label = 'quittance_tpl';

	raise notice E'[ DATA INIT ] adresse_bailleur, bailleur_denomination, lieux_quittance';
	select
		get_infos_bailleur( 'adresse', a.id ) as bailleur_adresse,
		get_infos_bailleur( 'denomination_sociale', a.id ) as bailleur_denomination,
		config -> 'quittance_lieux' as bien_quittance_lieux
	into adresse_bailleur, bailleur_denomination, lieux_quittance
	from location l
	inner join actif a on l.fk_actif = a.id 
	inner join bien b on a.fk_bien = b.id
	where l.id = p_id_location; 
 
	
	raise notice E'[ IF date_derniere_quittance is null ]';
	if date_derniere_quittance is null then
		raise notice E'\t [ TRUE = date_derniere_quittance is null ]';

		quittance_fmt = quittance_tpl;

		date_debut_bail = ( select lower( periode_occupation ) from location where id = p_id_location );
		date_debut_premiere_quittance = date_debut_bail; 
		quittance_periode = extraire_periode_from_date( date_debut_bail );

		nb_jours_mois = lire_dernier_jour_du_mois( date_debut_bail );

		-- pour créer la 1ere quittance
		date_fin_premiere_quittance = ( select extract( year from date_debut_bail ) || '-' || extract( month from date_debut_bail ) || '-' || nb_jours_mois );
	
		-- PREMIERE QUITTANCE ( PRORATA EVENTUEL )
		prorata_loyer_hc = calculer_prorata( date_debut_bail, 'E', v_loyer_hc );
		prorata_provision_charges = calculer_prorata( date_debut_bail, 'E', provision_charges );
		prorata_loyer_total = calculer_prorata( date_debut_bail, 'E', montant_total );

/* -- DEAD CODE
		if ( extract( day from date_debut_bail ) = '01' ) then
		else 
			-- calcul pro rata
			prorata_nb_jours = ( select calcul_nb_jours_prorata( date_fin_premiere_quittance, date_debut_bail ) );

			prorata_loyer_hc = ( loyer_hc / nb_jours_mois ) * prorata_nb_jours;
			prorata_provision_charges = ( provision_charges / nb_jours_mois ) * prorata_nb_jours;
			prorata_loyer_total = ( montant_total / nb_jours_mois ) * prorata_nb_jours;
		end if;
 */
		raise notice 'Première Quittance. Début : %, Fin : %.', date_debut_bail, date_fin_premiere_quittance; 

		montant_total_lettre = ( select concat( num_to_words_lang( prorata_loyer_total, 'fr' ), ' euros' ) );
		date_paiement_quittance = date_debut_bail;
		date_debut_generation_quittances = date_debut_bail;
		-- quittance_nom_fichier = 'quittance_loc_id_' || p_id_location || locataire_nom_prenom ||quittance_periode || '.pdf';
		quittance_nom_fichier = 'PRIMMO_' || locataire_nom_prenom ||quittance_periode || '.pdf';

		raise notice '[ INFO VARS ] : quittance_fmt : %, bailleur_denomination : %, adresse_bailleur : %, locataire_denomination : %, adresse_locataire : %, date_debut_quittance : %, date_fin_quittance : %, date_paiement_quittance : %, 
		date_emission_quittance : %, lieux_quittance : %, loyer_hc : %, provision_charges : %, montant_total : %, montant_total_lettre : %, periode_couverte : %', 
		quittance_fmt, bailleur_denomination, adresse_bailleur, locataire_denomination, adresse_locataire, date_debut_premiere_quittance, date_fin_premiere_quittance, date_paiement_quittance,
		date_emission_quittance, lieux_quittance, v_loyer_hc, provision_charges, montant_total, montant_total_lettre, quittance_periode;

		quittance_fmt = ( select quittance_remplir( 
					quittance_fmt, bailleur_denomination, adresse_bailleur, locataire_denomination, adresse_locataire, 
					date_debut_premiere_quittance::text, date_fin_premiere_quittance::text,	date_paiement_quittance::text, date_emission_quittance::text, lieux_quittance, 
					prorata_loyer_hc::text, prorata_provision_charges::text, prorata_loyer_total::text, montant_total_lettre, quittance_periode ) 
		);

		raise notice 'Quittance TPL >> %', quittance_fmt;

		insert into quittance ( fk_location, ts_date_emission, periode_couverte, contenu, nom_fichier ) values 
		( p_id_location, date_emission_quittance, quittance_periode, quittance_fmt, replace( quittance_nom_fichier, ' ', '_' ) );
	
		raise notice 'Quittance FMT >>  %', quittance_fmt;

		if( extraire_periode_from_date( current_date ) = quittance_periode ) then 
			raise notice E'\t [ EXITING ] quittance_periode = extraire_periode_from_date( current_date )';
			return;
		end if;

	-- quittance trouvée
	else
		raise notice E'\t [ FALSE = date_derniere_quittance <> null ]';
		raise notice E'\t Dernière Quittance en date :  %, génération des quittances depuis cette date.', date_derniere_quittance;

		--  and current_date >= date_derniere_quittance TO_CHAR( date_derniere_quittance, 'YYYY-MM') >= TO_CHAR( current_date, 'YYYY-MM') ) 
		if (extraire_periode_from_date( date_derniere_quittance ) = extraire_periode_from_date( current_date ) ) then
			raise notice 'Pas de nouvelle Quittance à générer >> date dernière quittance : %, date d''appel : %.', date_derniere_quittance, current_date;
			return;
		else
			date_debut_generation_quittances = date_derniere_quittance; 
		end if;
	end if;

	-- OK : on démarre après :
		--  soit le mois de début du bail si aucune quittance n'existe au moment t
		-- soit le mois suivant la dernière date de quittance trouvée
	if ( current_date > date_debut_generation_quittances and extraire_periode_from_date( date_debut_generation_quittances ) > extraire_periode_from_date( current_date ) ) then   
		raise notice 'Pas de nouvelle Quittance à générer >> date dernière quittance : %, date d''appel : %.', date_derniere_quittance, current_date;
		return;
	end if;

	--	sortie / terminaison spécifique si fin de bil connu ou pas.
	-- si absent, s'arrete t-on au mois en cours ? ( dépens si payé ou non )  

	mois_quittance_en_cours = date_debut_generation_quittances + interval '1 month';

	-- la fin de bail sert uniquement pour le calcul du prorata final
	raise notice E'[ IF date_fin_bail is not null ]';
	date_fin_bail = ( select date_fin_bail ( p_id_location ));
	if date_fin_bail is not null then
		raise notice E'\t [ TRUE : date_fin_bail is not null ]';
		raise notice E'\t Date fin de bail trouvée : %.', date_fin_bail;

		if ( TO_CHAR( date_fin_bail, 'YYYY-MM') = TO_CHAR( date_derniere_quittance, 'YYYY-MM') ) then   
			raise notice 'Bail Achevé. Toutes Quittance Générées. ';
			return;
		end if;

		date_fin_generation_quittances = date_fin_bail;
	else
		raise notice E'\t [ FALSE : date_fin_bail is  null ]';
		date_fin_generation_quittances = current_date;
	end if;


	raise notice '[ LOOP START ] <<generation_quittances>>';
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

				-- DERNIERE QUITTANCE ( pro rata eventuel )
				prorata_loyer_hc = calculer_prorata( date_fin_bail, 'S', v_loyer_hc );
				prorata_provision_charges = calculer_prorata( date_fin_bail, 'S', provision_charges );
				prorata_loyer_total = calculer_prorata( date_fin_bail, 'S', montant_total );
/* -- DEAD CODE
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
*/		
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
					v_loyer_hc::text, provision_charges::text, montant_total::text, montant_total_lettre, quittance_periode ) );
				
			end if;
			
			-- WRITE
			quittance_nom_fichier = 'PRIMMO_' || locataire_nom_prenom ||quittance_periode || '.pdf';

			insert into quittance ( fk_location, ts_date_emission, periode_couverte, contenu, nom_fichier) values 
			( p_id_location, date_emission_quittance, quittance_periode, quittance_fmt, replace( quittance_nom_fichier, ' ', '_' ) );
  
		raise notice 'Quittance >> Début période : %, Fin Période : %.', date_debut_quittance , date_fin_quittance ; 
		raise notice 'Quittance >> Date Paiement : %.', date_paiement_quittance; 
		raise notice 'Quittance Periode >> %.', quittance_periode; 
		raise notice 'Quittance >> Loyer HC : %, provision charges : %, Loyer Total : %.',  v_loyer_hc, provision_charges, montant_total;

		mois_quittance_en_cours = ( select mois_quittance_en_cours + interval '1 month' ); 

		if extraire_periode_from_date( mois_quittance_en_cours )> extraire_periode_from_date( date_fin_generation_quittances ) then
			exit generation_quittances;
		end if;

	end loop;
	raise notice '[ LOOP END ] <<generation_quittances>>';

 end
$$ LANGUAGE plpgsql SET search_path TO primmo,document security DEFINER STRICT;
 -- select quittance_generer( 62 );
-- select quittance_generer( 1000 );
-- select concat( periode_couverte, '-01' )::date from quittance where fk_location = 47 order by id desc limit 1;
-- select TO_CHAR( '2026-04-01'::date, 'YYYY-MM'); 
-- select TO_CHAR( current_date, 'YYYY-MM'); 
-- select TO_CHAR( '2025-04-26'::date, 'YYYY-MM') = TO_CHAR( current_date, 'YYYY-MM');


DROP FUNCTION IF EXISTS quittance_periode_arret( int ) CASCADE;
CREATE OR REPLACE FUNCTION quittance_periode_arret( p_id_location int )
RETURNS text AS $$
	declare 
		date_fin_bail date;
		d date;
	BEGIN
		date_fin_bail = date_fin_bail( p_id_location );
		
		if date_fin_bail is not null then
			d = date_fin_bail; 
		else
			d = current_date;
		end if;

		return to_char( d, 'YYYY-MM' );
	END
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER STRICT;
COMMENT ON FUNCTION quittance_periode_arret IS 'HELPER FUNCTION. Renvoi la période d''arret des quittances. Si fin de bail connu : la période d''arrêt est la date de fin de bail. Sinon, on s''arrete à la période courrante';
-- SELECT quittance_periode_arret( 3 );


DROP FUNCTION IF EXISTS quittance_statut_from_gum( ) CASCADE;
CREATE OR REPLACE FUNCTION quittance_statut_from_gum( ) RETURNS TABLE( statut TEXT )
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
COMMENT ON FUNCTION quittance_statut_from_gum IS 'FUNCTION. Renvoi un statut simple des quittances par locataire. Formattage spécialisé pour GUM CHOOSE ';
-- SELECT * FROM quittance_statut_from_gum( );

/*
DROP FUNCTION IF EXISTS quittance_statut_from_gum_2( ) CASCADE;
CREATE OR REPLACE FUNCTION quittance_statut_from_gum_2( ) RETURNS TABLE( p_id_location TEXT, nom text, prenom text, statut text )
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
SELECT * FROM quittance_statut_from_gum_2( );
*/


DROP FUNCTION IF EXISTS quittance_remplir( TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT ) CASCADE;
CREATE OR REPLACE FUNCTION quittance_remplir( INOUT quittance_fmt TEXT, bailleur_denomination TEXT, adresse_bailleur TEXT, locataire_denomination TEXT, adresse_locataire TEXT, date_debut_quittance TEXT, 
	date_fin_quittance TEXT, date_paiement_quittance TEXT, date_emission_quittance TEXT, lieux_quittance TEXT, 
	loyer_hc TEXT, provision_charges TEXT, montant_total TEXT, montant_total_lettre TEXT, periode_couverte TEXT )
RETURNS text AS $$
begin
		raise notice 'FONCTION : quittance_remplir';

		raise notice 'quittance_fmt : %, bailleur_denomination : %, adresse_bailleur : %, locataire_denomination : %, adresse_locataire : %, date_debut_quittance : %, date_fin_quittance : %, date_paiement_quittance : %, 
		date_emission_quittance : %, lieux_quittance : %, loyer_hc : %, provision_charges : %, montant_total : %, montant_total_lettre : %, periode_couverte : %', 
		quittance_fmt, bailleur_denomination, adresse_bailleur, locataire_denomination, adresse_locataire, date_debut_quittance, date_fin_quittance, date_paiement_quittance,
		date_emission_quittance, lieux_quittance, loyer_hc, provision_charges, montant_total, montant_total_lettre, periode_couverte;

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

